#!/usr/bin/env python3
"""Check the actual Lake roots/import DAG and write source/hash manifests."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import sys
import tomllib

ROOT = Path(__file__).resolve().parents[1]
CONFIG = tomllib.loads((ROOT / "lakefile.toml").read_text())
ENV = json.loads((ROOT / "ENVIRONMENT.json").read_text())
EXTERNAL = {"Mathlib", "Init", "Lean", "Std", "Batteries", "Aesop", "ProofWidgets",
            "ImportGraph", "LeanSearchClient", "Plausible", "Qq", "Cli", "Cslib"}


def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def sanitize(text: str) -> str:
    """Blank comments and strings while preserving positions/newlines."""
    out = []
    i = 0
    depth = 0
    line_comment = False
    string = False
    escaped = False
    while i < len(text):
        two = text[i:i+2]
        c = text[i]
        if line_comment:
            if c == "\n":
                line_comment = False
                out.append(c)
            else:
                out.append(" ")
            i += 1
            continue
        if depth:
            if two == "/-":
                out.extend("  "); depth += 1; i += 2
            elif two == "-/":
                out.extend("  "); depth -= 1; i += 2
            else:
                out.append("\n" if c == "\n" else " "); i += 1
            continue
        if string:
            out.append("\n" if c == "\n" else " ")
            if escaped:
                escaped = False
            elif c == "\\":
                escaped = True
            elif c == '"':
                string = False
            i += 1
            continue
        if two == "--":
            out.extend("  "); line_comment = True; i += 2
        elif two == "/-":
            out.extend("  "); depth = 1; i += 2
        elif c == '"':
            out.append(" "); string = True; i += 1
        else:
            out.append(c); i += 1
    if depth or string:
        raise ValueError("unterminated block comment or string")
    return "".join(out)


def modules_from_config():
    modules = {}
    errors = []
    for lib in CONFIG.get("lean_lib", []):
        src_dir = ROOT / lib.get("srcDir", ".")
        for name in lib.get("roots", []):
            path = src_dir / (name.replace(".", "/") + ".lean")
            if name in modules:
                errors.append(f"duplicate Lake root {name}")
                continue
            if not path.is_file():
                errors.append(f"missing Lake root source {name}: {path.relative_to(ROOT)}")
                continue
            modules[name] = {"module": name, "library": lib["name"], "path": path,
                             "source": path.relative_to(ROOT).as_posix(), "sha256": sha(path)}
    return modules, errors


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--require-complete", action="store_true",
                        help="fail if any project Lean source is absent from Lake roots")
    parser.add_argument("--check", action="store_true",
                        help="compare instead of rewriting generated manifests")
    args = parser.parse_args()
    modules, errors = modules_from_config()
    all_actual = {p for p in ROOT.rglob("*.lean") if ".lake" not in p.parts and "provenance" not in p.relative_to(ROOT).parts}
    listed = {m["path"] for m in modules.values()}
    quarantined = set()
    quarantine_file = ROOT / "checks/UNINTEGRATED_SOURCES.tsv"
    if quarantine_file.is_file():
        for line in quarantine_file.read_text().splitlines()[1:]:
            if not line.strip():
                continue
            source, reason, evidence = line.split("	")
            path = ROOT / source
            if not path.is_file():
                errors.append(f"quarantined source is missing: {source}")
            if not (ROOT / evidence).is_file():
                errors.append(f"quarantine evidence is missing for {source}: {evidence}")
            quarantined.add(path)
    extra = sorted(all_actual - listed)
    quarantined_extra = sorted(p for p in extra if p in quarantined)
    unexpected_extra = sorted(p for p in extra if p not in quarantined)
    if args.require_complete:
        errors.extend(f"unlisted Lean source: {p.relative_to(ROOT)}" for p in unexpected_extra)

    for name, mod in modules.items():
        text = mod["path"].read_text()
        try:
            code = sanitize(text)
        except ValueError as exc:
            errors.append(f"{mod['source']}: {exc}")
            continue
        forbidden = [
            (r"\bsorryAx\b", "sorryAx"), (r"\bnative_decide\b", "native_decide"),
            (r"\bsorry\b", "sorry"), (r"\badmit\b", "admit"),
            (r"(?m)^\s*(?:(?:private|protected)\s+)*axiom\b", "custom axiom")]
        for pattern, label in forbidden:
            match = re.search(pattern, code)
            if match:
                line = code[:match.start()].count("\n") + 1
                errors.append(f"{mod['source']}:{line}: forbidden {label}")
        imports = re.findall(r"(?m)^\s*(?:public\s+)?import\s+([A-Za-z0-9_'.]+)", code)
        mod["imports"] = imports
        mod["axiomDeclarations"] = re.findall(
            r"(?m)^\s*#print\s+axioms\s+([A-Za-z0-9_'.]+)", code)
        mod["printAxioms"] = len(mod["axiomDeclarations"])
        local = []
        for target in imports:
            if target in modules:
                local.append(target)
            elif target.split(".")[0] not in EXTERNAL:
                errors.append(f"{mod['source']}: unresolved project import {target}")
            elif target.startswith(("PalomarEinstein.", "Historical.")):
                errors.append(f"{mod['source']}: local project module absent from roots: {target}")
        mod["localImports"] = local

    state = {}
    def visit(name: str, stack: list[str]):
        if state.get(name) == "done":
            return
        if state.get(name) == "active":
            cycle = stack[stack.index(name):] + [name] if name in stack else stack + [name]
            errors.append("import cycle: " + " -> ".join(cycle))
            return
        state[name] = "active"
        for dst in modules[name].get("localImports", []):
            visit(dst, stack + [name])
        state[name] = "done"
    for name in sorted(modules):
        visit(name, [])

    ordered = [modules[k] for k in sorted(modules)]
    records = []
    for mod in ordered:
        rec = dict(mod)
        rec["path"] = str(mod["path"])
        records.append(rec)
    dag_lines = ["module\tsource\tsha256\tlocal_imports"]
    dag_lines += [f"{m['module']}\t{m['source']}\t{m['sha256']}\t{','.join(m.get('localImports', []))}"
                  for m in ordered]
    dag_text = "\n".join(dag_lines) + "\n"
    sources_obj = {
        "schema": "palomar-einstein-integrated-sources-v1",
        "mathlibHead": ENV["mathlibHead"],
        "lakefileSha256": sha(ROOT / "lakefile.toml"),
        "moduleCount": len(records),
        "unintegratedUnexpectedLeanSources": [p.relative_to(ROOT).as_posix() for p in unexpected_extra],
        "quarantinedLeanSources": [p.relative_to(ROOT).as_posix() for p in quarantined_extra],
        "modules": records,
    }
    sources_text = json.dumps(sources_obj, indent=2) + "\n"
    axiom_lines = ["module\tsource\tsha256\tdeclaration"]
    for mod in ordered:
        for declaration in mod.get("axiomDeclarations", []):
            axiom_lines.append(f"{mod['module']}\t{mod['source']}\t{mod['sha256']}\t{declaration}")
    axiom_text = "\n".join(axiom_lines) + "\n"
    outputs = {ROOT / "manifests/DAG.tsv": dag_text,
               ROOT / "manifests/sources.json": sources_text,
               ROOT / "manifests/AXIOM_DECLARATIONS.tsv": axiom_text}
    for path, text in outputs.items():
        if args.check:
            if not path.is_file() or path.read_text() != text:
                errors.append(f"stale generated manifest: {path.relative_to(ROOT)}; run audit_integration.py")
        else:
            tmp = path.with_suffix(path.suffix + ".tmp")
            tmp.write_text(text)
            tmp.replace(path)
    if errors:
        for error in errors:
            print(f"FAIL: {error}", file=sys.stderr)
        return 1
    print(f"PASS: {len(records)} explicit Lake roots exist with unique module names")
    print("PASS: local import graph is resolved and acyclic")
    print("PASS: no forbidden proof constructs in integrated Lean roots")
    print(f"PASS: source SHA-256 manifests {'verified' if args.check else 'written'}")
    print(f"PASS: {sum(len(m.get('axiomDeclarations', [])) for m in ordered)} exact #print axioms declarations registered")
    if unexpected_extra:
        print(f"NOTE: {len(unexpected_extra)} Lean sources are present but not integrated")
        for path in unexpected_extra:
            print(f"  UNINTEGRATED {path.relative_to(ROOT)}")
    if quarantined_extra:
        print(f"NOTICE: {len(quarantined_extra)} explicitly quarantined/non-API Lean sources")
        for path in quarantined_extra:
            print(f"  QUARANTINED {path.relative_to(ROOT)} (see checks/UNINTEGRATED_SOURCES.tsv)")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
