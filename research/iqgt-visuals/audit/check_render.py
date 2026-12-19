#!/usr/bin/env python3
"""Rasterize every delivered PDF page and compare it with its PNG counterpart.

Run from the project root:
  python3 research/iqgt-visuals/audit/check_render.py
Uses pdftoppm, Pillow and NumPy. Temporary rasters are deleted; only the JSON
receipt remains. Pixel agreement is a rendering check, not mathematical proof,
screen-reader testing or a perceptual/publication-quality certificate.
"""
from __future__ import annotations
import argparse
import datetime as dt
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile
import numpy as np
from PIL import Image

VIS = Path(__file__).resolve().parent.parent
ROOT = VIS.parents[1]
PANELS = ["01-carriers", "02-residual", "03-momentum", "04-layers",
          "05-topology", "06-higher-information", "07-method", "08-open-work"]

def sha256(path: Path) -> str:
    with path.open("rb") as f: return hashlib.file_digest(f, "sha256").hexdigest()

def pixel_compare(original: Path, rendered: Path) -> dict[str, object]:
    with Image.open(original) as im: a = np.asarray(im.convert("RGB"), dtype=np.float32)
    with Image.open(rendered) as im: b = np.asarray(im.convert("RGB"), dtype=np.float32)
    shape_note = {}
    if a.shape != b.shape:
        shape_note = {"original_shape": list(a.shape), "rendered_shape": list(b.shape)}
        compatible = a.ndim == b.ndim == 3 and a.shape[2] == b.shape[2] and all(abs(a.shape[i]-b.shape[i]) <= 1 for i in (0,1))
        if not compatible:
            return {"dimensions_match": False, "one_pixel_rounding_compatible": False, **shape_note}
        # Poppler can ceil an exact page height to one extra pixel. Crop only
        # that rounding row/column, record it, and compare the common geometry.
        h,w = min(a.shape[0],b.shape[0]),min(a.shape[1],b.shape[1])
        a,b = a[:h,:w],b[:h,:w]
        shape_note["comparison_crop_to_common_px"] = [w,h]
    mae = float(np.mean(np.abs(a-b)))
    # Remove each image's dominant background before comparing ink/geometry.
    def ink(arr: np.ndarray) -> np.ndarray:
        bg = np.median(np.concatenate([arr[:8,:,:].reshape(-1,3),arr[-8:,:,:].reshape(-1,3)],axis=0),axis=0)
        return np.clip(np.linalg.norm(bg-arr,axis=2)-4,0,None)
    x,y=ink(a).ravel(),ink(b).ravel()
    den=float(np.linalg.norm(x)*np.linalg.norm(y))
    correlation=float(np.dot(x,y)/den) if den else 1.0
    xc=(a-a.mean(axis=(0,1),keepdims=True)).ravel()
    yc=(b-b.mean(axis=(0,1),keepdims=True)).ravel()
    pixel_den=float(np.linalg.norm(xc)*np.linalg.norm(yc))
    pixel_correlation=float(np.dot(xc,yc)/pixel_den) if pixel_den else (1.0 if mae == 0 else 0.0)
    nonzero=ink(b)>8
    if nonzero.any():
        yy,xx=np.nonzero(nonzero); bbox=[int(xx.min()),int(yy.min()),int(xx.max()+1),int(yy.max()+1)]
    else: bbox=None
    h,w=b.shape[:2]
    quadrants=[b[:h//2,:w//2],b[:h//2,w//2:],b[h//2:,:w//2],b[h//2:,w//2:]]
    quadrant_nonbackground=[round(float(np.mean(ink(q)>8)),6) for q in quadrants]
    return {"dimensions_match":not shape_note,"one_pixel_rounding_compatible":bool(shape_note),
            **shape_note,"dimensions_px":[w,h],"mean_absolute_channel_error_0_255":round(mae,4),
            "pixel_pearson_correlation":round(pixel_correlation,6),
            "background_subtracted_ink_correlation":round(correlation,6),"rendered_ink_bbox":bbox,
            "rendered_quadrant_nonbackground_fraction":quadrant_nonbackground}

def main() -> int:
    ap=argparse.ArgumentParser()
    ap.add_argument("--output",type=Path,default=Path(__file__).with_name("render-checks.json"))
    ap.add_argument("--allow-incomplete",action="store_true")
    ap.add_argument("--correlation-floor",type=float,default=0.0,help="optional diagnostic minimum; 0 leaves correlation informational")
    ap.add_argument("--mae-ceiling",type=float,default=12.0)
    args=ap.parse_args()
    jobs=[{"name":"design/overview","pdf":VIS/"design/overview.pdf","png":VIS/"design/overview.png","dpi":72},
          {"name":"figures/overview","pdf":VIS/"figures/overview.pdf","png":VIS/"figures/overview.png","dpi":120},
          {"name":"figures/atlas-page-01","pdf":VIS/"figures/atlas.pdf","page":1,"png":VIS/"figures/overview.png","dpi":120}]
    for i,name in enumerate(PANELS,start=2):
        jobs.append({"name":f"figures/atlas-page-{i:02d}","pdf":VIS/"figures/atlas.pdf","page":i,
                     "png":VIS/f"figures/panel-{name}.png","dpi":100})
    watched={p for j in jobs for p in (j["pdf"],j["png"])}
    initial={str(p.relative_to(VIS)):sha256(p) for p in watched if p.is_file()}
    errors=[];records=[]
    with tempfile.TemporaryDirectory(prefix=".render-",dir=Path(__file__).parent) as tmp:
        tmp=Path(tmp)
        for job in jobs:
            rec=dict(job);rec["pdf"]=str(job["pdf"].relative_to(VIS));rec["png"]=str(job["png"].relative_to(VIS))
            if not job["pdf"].is_file() or not job["png"].is_file():
                rec["error"]="missing PDF or PNG";errors.append(f"{job['name']}: missing PDF or PNG");records.append(rec);continue
            out=tmp/(job["name"].replace("/","-")+".png")
            cmd=["pdftoppm","-r",str(job["dpi"]),"-singlefile","-png"]
            if "page" in job:cmd += ["-f",str(job["page"]),"-l",str(job["page"])]
            cmd += [str(job["pdf"]),str(out.with_suffix(""))]
            try: run=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True,timeout=30,check=False)
            except (OSError,subprocess.TimeoutExpired) as e:
                rec["error"]=str(e);errors.append(f"{job['name']}: {e}");records.append(rec);continue
            rec["pdftoppm_exit"]=run.returncode
            if run.returncode or not out.is_file():
                rec["error"]=run.stderr.strip();errors.append(f"{job['name']}: pdftoppm: {run.stderr.strip()}");records.append(rec);continue
            try:
                rec.update(pixel_compare(job["png"],out))
            except Exception as e:
                rec["error"] = f"pixel comparison failed (possibly a concurrent rewrite): {e}"
                errors.append(f"{job['name']}: {rec['error']}")
                records.append(rec)
                continue
            if not rec.get("dimensions_match") and not rec.get("one_pixel_rounding_compatible"):errors.append(f"{job['name']}: raster dimensions differ by more than rounding")
            if rec.get("rendered_ink_bbox") is None:errors.append(f"{job['name']}: rendered page appears blank")
            if rec.get("pixel_pearson_correlation",0)<args.correlation_floor:
                errors.append(f"{job['name']}: PNG/PDF direct pixel correlation below {args.correlation_floor}")
            if rec.get("mean_absolute_channel_error_0_255",255)>args.mae_ceiling:
                errors.append(f"{job['name']}: mean absolute channel error above {args.mae_ceiling}")
            records.append(rec)
    final={str(p.relative_to(VIS)):sha256(p) for p in watched if p.is_file()}
    if initial!=final:errors.append("Artifacts changed while the rendering audit was running; rerun on a quiet snapshot")
    result={"generated_utc":dt.datetime.now(dt.timezone.utc).isoformat(),
            "script":str(Path(__file__).resolve().relative_to(ROOT)),"script_sha256":sha256(Path(__file__).resolve()),
            "status":"PASS" if not errors else "FAIL","comparison_count":len(records),
            "correlation_floor":args.correlation_floor,"mae_ceiling":args.mae_ceiling,"errors":errors,"records":records,
            "scope":"PDF raster/PNG geometry and pixel-comparison checks, not assistive-technology or manual print inspection. Correlation is diagnostic only when floor=0; flat palette regions make it calibration-sensitive."}
    args.output.write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    summary={"status":result["status"],"comparison_count":len(records),"errors":len(errors),
             "minimum_pixel_correlation":min((r.get("pixel_pearson_correlation",0) for r in records),default=0),
             "maximum_channel_MAE":max((r.get("mean_absolute_channel_error_0_255",255) for r in records),default=255)}
    print(json.dumps(summary,indent=2))
    for e in errors:print("ERROR:",e)
    return 0 if args.allow_incomplete or not errors else 1
if __name__=="__main__":raise SystemExit(main())
