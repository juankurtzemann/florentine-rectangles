# Florentine rectangles: new lower bounds and certificates

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24761448.svg)](https://doi.org/10.5281/zenodo.24761448)

A **Florentine rectangle** r × N has r rows, each a permutation of N symbols, such that for any two distinct symbols a, b and any distance m ≥ 1, **at most one row** has b exactly m positions to the right of a. F(N) is the largest r for which one exists (so F(N) ≤ N). They are used, for example, to build sequence families with good correlation properties (see arXiv:2010.11070).

This repository contains new lower bounds for F(N), a certificate (the actual rows) for every claim, two independent checkers, and a Lean 4 formalization.

## Main results

All results are lower bounds. "Previous" is the best lower bound we found in the literature (see [Status and caveats](#status-and-caveats)).

1. **N ≤ 100.** For 42 values of N ≤ 100 we have more rows than the previous bound. In particular **8 rows for N = 20, 21, 24, 25, 26, 27** (previously 7, from Rosin 2025 and the Handbook) and for **N = 32, 33** (previously 6 and 4). The full table is in [`table.csv`](table.csv).
2. **Six rows for every N from 6 to 1000** (995 certificates). For many of these N the general bound max(p(N) − 1, p(N+1) − 1, 4), where p(n) is the smallest prime factor of n, gives only 4. For example, it gives 4 for every N ≡ 2 (mod 6).
3. **Eight rows for every N ≡ 0, 1 (mod 8) with 16 ≤ N ≤ 319**, and for 219 of the 247 such N up to 1000.
4. **Product theorem.** F(N1·N2) ≥ min(F(N1), p(N2) − 1). The proof is below, and it is formalized in Lean.
5. **Infinite families.**
   - **Theorem A:** F(N1·m) ≥ 6 for every 6 ≤ N1 ≤ 1000 and every m coprime to 30.
   - **Theorem B:** F(N1·m) ≥ 8 for every N1 with an 8-row certificate here and every m coprime to 210.

   Both follow from items 2, 3 and 4. For example, the 8 × 24 rectangle gives F(24·11^k) ≥ 8 for all k, while the general bound gives 4 there for k ≥ 1.

**Conjectures** (supported by the data above): F(N) ≥ 6 for all N ≥ 6, and F(N) ≥ 8 for all N ≡ 0, 1 (mod 8) with N ≥ 16.

### Improved cells, N ≤ 100 (previous → this work)

| N | prev → new | N | prev → new | N | prev → new | N | prev → new |
|---|---|---|---|---|---|---|---|
| 20 | 7 → 8 | 39 | 4 → 8 | 56 | 7 → 8 | 80 | 4 → 8 |
| 21 | 7 → 8 | 44 | 4 → 8 | 57 | 7 → 8 | 81 | 4 → 8 |
| 24 | 7 → 8 | 45 | 4 → 8 | 64 | 4 → 8 | 84 | 4 → 8 |
| 25 | 7 → 8 | 48 | 6 → 8 | 65 | 4 → 8 | 85 | 4 → 8 |
| 26 | 7 → 8 | 49 | 6 → 8 | 68 | 4 → 8 | 86 | 4 → 6 |
| 27 | 7 → 8 | 50 | 4 → 7 | 69 | 4 → 8 | 87 | 4 → 6 |
| 32 | 6 → 8 | 51 | 4 → 8 | 74 | 4 → 6 | 92 | 4 → 8 |
| 33 | 4 → 8 | 54 | 4 → 9 | 75 | 4 → 6 | 93 | 4 → 8 |
| 34 | 4 → 8 | 55 | 4 → 9 | 76 | 6 → 8 | 94 | 4 → 6 |
| 35 | 4 → 8 |  |  | 77 | 6 → 8 | 95 | 4 → 6 |
| 38 | 4 → 6 |  |  |  |  | 98 | 4 → 7 |
|  |  |  |  |  |  | 99 | 4 → 8 |

For the other 58 values of N ≤ 100, our rows match the previous value. In 26 of those cells the value was already known to be exact (F(N) = N).

## The product theorem

**Theorem.** Suppose there is an r × N1 Florentine rectangle, and every d with 1 ≤ d ≤ r is coprime to N2 (that is, r < p(N2)). Then there is an r × (N1·N2) Florentine rectangle.

**Construction.** Let A_i(c) be the position of symbol c in row i (i = 1, …, r) of the given rectangle. The new symbols are the pairs (c, x), where c is an old symbol and x ∈ Z_{N2}. In the new row i, put (c, x) at position

  P_i(c, x) = N2 · A_i(c) + (i·x mod N2).

**Proof.**
- *Each new row is a permutation.* Since gcd(i, N2) = 1, the map x ↦ i·x mod N2 is a bijection of Z_{N2}.
- *A reformulation of the definition.* Rows R_i, R_j (i ≠ j) repeat a triple (a, b, m) if and only if the difference map s ↦ pos_i(s) − pos_j(s) takes the same value at two different symbols. So it is enough to show that this map is injective for every pair of new rows.
- *Injectivity.* Suppose P_i(c, x) − P_j(c, x) = P_i(c′, x′) − P_j(c′, x′).
  - Reducing mod N2 gives (i − j)·x ≡ (i − j)·x′. Since 1 ≤ |i − j| < r, we have gcd(i − j, N2) = 1, so x = x′.
  - The remainders (i·x mod N2) and (j·x mod N2) then cancel, which leaves A_i(c) − A_j(c) = A_i(c′) − A_j(c′).
  - The old rectangle is Florentine, so c = c′. ∎

In Lean this is `Florentinos.producto` in [`lean/Florentinos/Producto.lean`](lean/Florentinos/Producto.lean), stated for arbitrary r, N1, N2.

## How the rectangles were found

Each certificate's header comment says how it was found. These comments are in Spanish.

- **Most 8-row rectangles** use one of two structures:
  - one base row moved by a cyclic group of order 8 with a half-turn symmetry (this is equivalent to an N-queens solution π with π² also a queens solution and π⁴ the reversal);
  - or a few centrally symmetric rows together with their reverses.
- **Most 6-row rectangles** come from an order-3 permutation that is an N-queens solution, together with its powers and their reverses.
- **The rest** come from multiplication tables mod a prime and from the product theorem.

A general remark that we use: the rows id, π, …, π^(k−1) together with their reverses form a 2k × N Florentine rectangle if and only if π, …, π^(k−1) are all N-queens solutions.

## Verifying

```sh
sh verify_all.sh        # about 1 minute; needs python3 + numpy and a C compiler
```

`verify_all.sh` runs three checks:
- `checkers/check_literal.c` applies the literal definition, on all 1314 certificates.
- `checkers/check_pairs.py` checks that the difference map is injective for every pair of rows, also on all 1314 certificates.
- `checkers/check_literal.py`, a pure-Python literal check, runs on the N ≤ 100 table.

Both Python checkers start with a self-test: a valid 6 × 6 rectangle must pass, and a broken one must fail.

**Lean 4** (v4.36.0, core only, no Mathlib):

```sh
cd lean && lake build   # roughly 20 minutes from scratch on one core
```

- Every certificate is a theorem `HasFlorentine r N`, proved by `decide +kernel` against a Boolean checker that has a correctness proof. There are 1424 such cells.
- Summary theorems are in `lean/Florentinos/Resumen.lean`:
  - `tabla_100`: the table;
  - `seis_filas_1000`: six rows for all 6 ≤ N ≤ 1000;
  - `clase_mod8`: eight rows for N ≡ 0, 1 (mod 8), 16 ≤ N ≤ 319;
  - `seis_filas_familia_coprimo_30` and `ocho_filas_familia_mod8_coprimo_210`: Theorems A and B.
- Axioms used: only `propext`, `Classical.choice` and `Quot.sound`, with no `sorry` and no `native_decide`. See `lean/Axiomas*.out`.
- Identifiers and comments in the Lean files are in Spanish (*filas* = rows, *seis* = six, *ocho* = eight, *tabla* = table, *producto* = product).

**File format.** Each certificate `FR_<r>_<N>.txt` has one row per line, with the symbols 0..N−1 separated by spaces. Lines starting with `#` are comments.

## Status and caveats

- **How this was made.** These results were obtained with AI assistance (Claude, by Anthropic) and computer search.
  - Every rectangle is checked by independent programs that apply the definition, and in Lean.
  - The written proofs (the product theorem and the reformulations) were reviewed by independent AI referees, and the product theorem is formalized in Lean.
  - **No human expert has reviewed this work yet.** Corrections are very welcome: please open an issue.
- **Novelty.** "Previous" means the best lower bound we found in open-access sources:
  - the general bound F(N) ≥ max(p(N) − 1, p(N+1) − 1, 4);
  - the Handbook tables, as reproduced in arXiv:2010.11070 and arXiv:2308.04837;
  - Rosin 2025;
  - circular-array bounds.

  We could not access Taylor (1991), Song (2000), Song–Song (2021) or the Handbook chapter directly. If any value here is already known, please tell us and we will credit it.

## References

- C. D. Rosin, arXiv:2501.17725 and arXiv:2505.23881 (CPro1). These give 7 rows for N = 20, 24, 25, 26, 27.
- Adhikary, Feng, Zhou, Fan, *Asymptotically Optimal and Near-optimal Aperiodic Quasi-Complementary Sequence Sets Based on Florentine Rectangles*, arXiv:2010.11070. This gives the general bound and reproduces the Handbook table.
- Zhang, Vinterbo, arXiv:2308.04837 (ISIT 2023). This gives the Handbook 2nd-edition table and the circular bounds.
- C. J. Colbourn and J. H. Dinitz (eds.), *Handbook of Combinatorial Designs*, 1996 and 2nd ed. 2006 (chapter on Tuscan squares).
- OEIS A004079.

## How to cite

Juan Kurtzemann, *Florentine rectangles: new lower bounds and certificates*, Zenodo, 2026. DOI [10.5281/zenodo.24761448](https://doi.org/10.5281/zenodo.24761448). This DOI always points to the latest version; v1.0.0 is [10.5281/zenodo.24761449](https://doi.org/10.5281/zenodo.24761449). See also [`CITATION.cff`](CITATION.cff).

## License

The certificates, table and text are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The code (the checkers and the Lean files) is MIT-licensed; see `LICENSE` and `LICENSE-CODE`.

Juan Kurtzemann, Rosario, Argentina. December 2026.
