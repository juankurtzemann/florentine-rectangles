# Lean 4 formalization

Lean v4.36.0, core library only (no Mathlib). Build with `lake build` (roughly 20 minutes from scratch on one core).

- `Florentinos/Defs.lean`: the literal definition. `IsFlorentine N rows` says every row is a permutation of `0..N-1` and, for `a ≠ b` and `m ≥ 1`, at most one row has `b` exactly `m` places to the right of `a`. `HasFlorentine r N` means F(N) ≥ r.
- `Florentinos/Check.lean`: a Boolean checker together with its correctness theorem.
- `Florentinos/Celdas/`, `Seis/` and `Z8/`: one theorem `HasFlorentine r N` per certificate (1424 in total), each proved by `decide +kernel`.
- `Florentinos/Producto.lean`: the product theorem `producto`, stated for arbitrary r, N1, N2.
- `Florentinos/Reformulacion.lean` and `Negativos.lean`: helper lemmas and negative controls.
- `Florentinos/Resumen.lean`: the summary theorems `tabla_100`, `seis_filas_1000`, `clase_mod8`, `seis_filas_familia_coprimo_30` and `ocho_filas_familia_mod8_coprimo_210`.
- `Axiomas*.lean` and `*.out`: the `#print axioms` checks. Only `propext`, `Classical.choice` and `Quot.sound` appear.

Identifiers and comments are in Spanish.
