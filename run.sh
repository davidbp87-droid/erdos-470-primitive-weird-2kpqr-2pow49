#!/bin/sh
set -e
cd "$(dirname "$0")"
gcc -O2 -o code/census470pqr code/census470pqr.c -lm
nice -n 10 ./code/census470pqr 68719476736 /tmp/terms_2pow36_check.txt
diff data/terms_2pow36.txt /tmp/terms_2pow36_check.txt
echo "census at 2^36 reproduces the 61 known terms: OK"
python3 code/verify_terms.py data/terms_2pow49.txt
python3 code/verify_terms.py --controls
echo "ALL CHECKS PASS"
