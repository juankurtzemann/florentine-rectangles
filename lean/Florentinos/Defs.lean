/-!
# Rectángulos florentinos: definición literal

Definición de `MARCO.md` (fase 2):

> Un rectángulo florentino r × N: r filas, cada una una permutación de N símbolos, tal que para
> cada par ordenado de símbolos distintos (a, b) y cada m en 1..N−1 hay a lo sumo UNA fila con b
> exactamente m lugares a la derecha de a. F(N) = máximo r.

Correspondencia con lo que sigue:
* los símbolos son los naturales `0, …, N−1`; una fila es una `List Nat` y «ser una permutación
  de los N símbolos» es `row.Perm (List.range N)` (`List.range N = [0, 1, …, N−1]`);
* el arreglo es una lista de filas `rows`; las filas se identifican por su índice `i < rows.length`
  (si dos filas fueran iguales cuentan como dos filas distintas, como en la definición);
* «b está exactamente m lugares a la derecha de a en la fila» es `AtDist row a b m`: hay una
  posición `p` con `row[p] = a` y `row[p + m] = b` (posiciones desde 0);
* «hay a lo sumo una fila» es: si las filas `i` y `j` tienen las dos esa propiedad, `i = j`.
* La definición pide `m ∈ 1..N−1`. Acá se cuantifica sobre todo `m ≥ 1`: para `m ≥ N` no hay
  ninguna fila con `b` a distancia `m` (las filas tienen largo `N`), así que es lo mismo.

`HasFlorentine r N` dice que existe un rectángulo florentino de `r` filas sobre `N` símbolos, es
decir `F(N) ≥ r`. (Observación: para `N = 1` no hay pares de símbolos distintos y la definición
literal no acota `r`; nada de lo que sigue usa ese caso.)
-/

namespace Florentinos

/-- En la fila `row`, el símbolo `b` está exactamente `m` lugares a la derecha de `a`. -/
def AtDist (row : List Nat) (a b m : Nat) : Prop :=
  ∃ p : Nat, row[p]? = some a ∧ row[p + m]? = some b

/-- Rectángulo florentino sobre los símbolos `0, …, N−1` (definición literal). -/
structure IsFlorentine (N : Nat) (rows : List (List Nat)) : Prop where
  /-- cada fila es una permutación de `0, …, N−1` -/
  perm : ∀ row ∈ rows, row.Perm (List.range N)
  /-- para `a ≠ b` y `m ≥ 1`, a lo sumo una fila tiene a `b` exactamente `m` lugares a la
  derecha de `a` -/
  atMostOne : ∀ a b m : Nat, a ≠ b → 1 ≤ m →
    ∀ (i j : Nat) (hi : i < rows.length) (hj : j < rows.length),
      AtDist rows[i] a b m → AtDist rows[j] a b m → i = j

/-- Existe un rectángulo florentino de `r` filas sobre `N` símbolos («F(N) ≥ r»). -/
def HasFlorentine (r N : Nat) : Prop :=
  ∃ rows : List (List Nat), rows.length = r ∧ IsFlorentine N rows

end Florentinos
