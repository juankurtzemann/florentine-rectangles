#!/usr/bin/env python3
"""Fast checker for Florentine rectangles (works for N in the thousands).

Uses an equivalent form of the definition: rows R_0..R_{r-1} (permutations of
0..N-1) form a Florentine rectangle iff for every pair of rows i < j the map
    s -> pos_i(s) - pos_j(s)
is injective. Proof: if d(a) = d(b) for a != b, then pos_i(b) - pos_i(a) =
pos_j(b) - pos_j(a) = m != 0, so the triple (a, b, m) (or (b, a, -m)) occurs in
rows i and j; conversely a repeated triple gives d(a) = d(b). Inside a single
row no triple can repeat. Cost O(r^2 N). Requires numpy.

Usage: python3 check_pairs.py FILE [FILE ...]   (exit code 0 iff all pass)
"""
import sys
import numpy as np

def read_rows(path):
    with open(path) as f:
        return [[int(t) for t in l.split()] for l in f if l.strip() and not l.startswith('#')]

def check(rows):
    if not rows:
        return False, "no rows"
    r, N = len(rows), len(rows[0])
    pos = np.empty((r, N), dtype=np.int64)
    for i, row in enumerate(rows):
        a = np.asarray(row, dtype=np.int64)
        if a.size != N or not np.array_equal(np.sort(a), np.arange(N)):
            return False, f"row {i} is not a permutation of 0..{N-1}"
        pos[i, a] = np.arange(N)
    for i in range(r):
        for j in range(i + 1, r):
            if np.unique(pos[i] - pos[j]).size != N:
                return False, f"rows {i} and {j} repeat a triple"
    return True, f"{r} x {N}"

if __name__ == "__main__":
    good = [[(a * j) % 7 - 1 for j in range(1, 7)] for a in range(1, 7)]
    bad = [list(range(6)), [0, 1, 3, 2, 5, 4]]
    assert check(good)[0] and not check(bad)[0], "self-test failed"
    ok_all = True
    for p in sys.argv[1:]:
        ok, msg = check(read_rows(p))
        ok_all &= ok
        print("OK  " if ok else "FAIL", p, msg)
    sys.exit(0 if ok_all else 1)
