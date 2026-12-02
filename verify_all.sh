#!/bin/sh
# Re-checks every certificate in this repository with two independent checkers.
# Needs python3 + numpy and a C compiler. Takes a few minutes.
set -e
cd "$(dirname "$0")"
cc -O2 -o checkers/check_literal checkers/check_literal.c
echo "== check_pairs.py on all certificates"
python3 checkers/check_pairs.py certificates/*/*.txt > /tmp/fr_pairs.log || { grep FAIL /tmp/fr_pairs.log; exit 1; }
echo "   $(grep -c '^OK' /tmp/fr_pairs.log) files OK"
echo "== check_literal (C) on all certificates"
n=0; for f in certificates/*/*.txt; do out=$(sh checkers/run_c.sh "$f"); case "$out" in OK*) n=$((n+1));; *) echo "$f $out"; exit 1;; esac; done
echo "   $n files OK"
echo "== check_literal.py (pure Python) on the N <= 100 table"
python3 checkers/check_literal.py certificates/table_N1-100/*.txt > /tmp/fr_lit.log || { grep FAIL /tmp/fr_lit.log; exit 1; }
echo "   $(grep -c '^OK' /tmp/fr_lit.log) files OK"
echo "ALL OK"
