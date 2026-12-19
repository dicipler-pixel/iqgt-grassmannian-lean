#!/usr/bin/env bash
# Reproduce all E6 checks from research/palomar-einstein/e6; no network or Lake mutation.
set -u -o pipefail
cd "$(dirname "$0")/.."
mkdir -p logs
result=0

{
  lean --version
  printf '%s\n' 'COMMAND lean -j 1 PalomarEinstein/E6/Cosmology.lean'
  sha256sum PalomarEinstein/E6/Cosmology.lean
  /usr/bin/time -f 'TIME %E MEM %MKB' lean -j 1 PalomarEinstein/E6/Cosmology.lean
  status=$?
  printf 'EXIT %s\n' "$status"
} > logs/cosmology-final.log 2>&1
if ! tail -n 1 logs/cosmology-final.log | grep -q '^EXIT 0$'; then result=1; fi

{
  python3 --version
  printf '%s\n' 'COMMAND python3 scripts/verify.py'
  sha256sum scripts/verify.py
  /usr/bin/time -f 'TIME %E MEM %MKB' python3 scripts/verify.py
  status=$?
  printf 'EXIT %s\n' "$status"
} > logs/symbolic-verification.log 2>&1
if ! tail -n 1 logs/symbolic-verification.log | grep -q '^EXIT 0$'; then result=1; fi

{
  python3 --version
  printf '%s\n' 'COMMAND python3 scripts/verify_desitter.py'
  sha256sum scripts/verify_desitter.py
  /usr/bin/time -f 'TIME %E MEM %MKB' python3 scripts/verify_desitter.py
  status=$?
  printf 'EXIT %s\n' "$status"
} > logs/de-sitter-verification.log 2>&1
if ! tail -n 1 logs/de-sitter-verification.log | grep -q '^EXIT 0$'; then result=1; fi

{
  printf '%s\n' 'COMMAND python3 scripts/check_receipt.py'
  python3 scripts/check_receipt.py
  status=$?
  printf 'EXIT %s\n' "$status"
} > logs/receipt-audit.log 2>&1
if ! tail -n 1 logs/receipt-audit.log | grep -q '^EXIT 0$'; then result=1; fi

{
  printf '%s\n' 'COMMAND python3 scripts/check_manifest.py'
  python3 scripts/check_manifest.py
  status=$?
  printf 'EXIT %s\n' "$status"
} > logs/manifest-audit.log 2>&1
if ! tail -n 1 logs/manifest-audit.log | grep -q '^EXIT 0$'; then result=1; fi

cat logs/cosmology-final.log logs/symbolic-verification.log \
  logs/de-sitter-verification.log logs/receipt-audit.log logs/manifest-audit.log
exit "$result"
