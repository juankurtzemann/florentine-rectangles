#!/usr/bin/env python3
"""Literal checker for Florentine rectangles.

Definition: an r x N Florentine rectangle has r rows, each a permutation of the
symbols 0..N-1, such that for every ordered pair of distinct symbols (a, b) and
every distance m >= 1, at most ONE row has b exactly m positions to the right of a.

This script enumerates every triple (a, b, m) in every row and checks that no
triple appears twice. Pure Python, no reformulation. Fine up to N ~ 300.

Usage: python3 check_literal.py FILE [FILE ...]
File format: one row per line, symbols separated by spaces; lines starting
with '#' are comments. Exit code 0 iff every file passes.
"""
import sys

def read_rows(path):
    rows = []
    with open(path) as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith('#'):
                rows.append([int(t) for t in line.split()])
    return rows

def check(rows):
    if not rows:
        return False, "no rows"
    N = len(rows[0])
    seen = {}
    for i, row in enumerate(rows):
        if sorted(row) != list(range(N)):
            return False, f"row {i} is not a permutation of 0..{N-1}"
        for x in range(N):
            for y in range(x + 1, N):
                t = (row[x], row[y], y - x)
                if t in seen:
                    return False, f"triple (a,b,m)={t} appears in rows {seen[t]} and {i}"
                seen[t] = i
    return True, f"{len(rows)} x {N}"

if __name__ == "__main__":
    # built-in controls: multiplication table mod 7 (6 x 6, valid) and a broken pair
    good = [[(a * j) % 7 - 1 for j in range(1, 7)] for a in range(1, 7)]
    bad = [list(range(6)), [0, 1, 3, 2, 5, 4]]
    assert check(good)[0] and not check(bad)[0], "self-test failed"
    ok_all = True
    for p in sys.argv[1:]:
        ok, msg = check(read_rows(p))
        ok_all &= ok
        print("OK  " if ok else "FAIL", p, msg)
    sys.exit(0 if ok_all else 1)
