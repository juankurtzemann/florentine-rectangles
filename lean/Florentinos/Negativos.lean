import Florentinos.Check

/-!
# Controles negativos

El verificador tiene que dar `false` en arreglos que no son florentinos. Los tres salen del
certificado `FR_8_24.txt` (fase 1). Archivo escrito a mano (con un script de una vez), no lo toca
`gen.py`.

1. `rows_8_24_canje`: en la fila 3 se cambian de lugar los símbolos de las posiciones 5 y 6
   (10 y 23). Sigue siendo un arreglo de permutaciones pero no es florentino: además de
   `check … = false` se prueba `¬ IsFlorentine` con la definición literal, exhibiendo la terna
   `(a, b, m) = (14, 10, 5)` en las filas 1 y 3 (índices 0 y 2; posiciones 18 y 1).
2. `rows_8_24_rep`: las 8 filas más una copia de la primera (9 filas).
3. `rows_8_24_noperm`: en la fila 1 la posición 1 repite el símbolo de la posición 0.
-/

namespace Florentinos

def rows_8_24_canje : List (List Nat) :=
  [[0, 8, 11, 9, 3, 12, 17, 6, 19, 5, 23, 13, 15, 22, 2, 1, 20, 7, 14, 16, 21, 4, 18, 10],
    [7, 15, 10, 8, 2, 11, 16, 5, 18, 4, 22, 12, 14, 21, 1, 0, 19, 6, 13, 23, 20, 3, 17, 9],
    [6, 14, 9, 15, 1, 23, 10, 4, 17, 3, 21, 11, 13, 20, 0, 7, 18, 5, 12, 22, 19, 2, 16, 8],
    [5, 13, 8, 14, 0, 9, 22, 3, 16, 2, 20, 10, 12, 19, 7, 6, 17, 4, 11, 21, 18, 1, 23, 15],
    [4, 12, 15, 13, 7, 8, 21, 2, 23, 1, 19, 9, 11, 18, 6, 5, 16, 3, 10, 20, 17, 0, 22, 14],
    [3, 11, 14, 12, 6, 15, 20, 1, 22, 0, 18, 8, 10, 17, 5, 4, 23, 2, 9, 19, 16, 7, 21, 13],
    [2, 10, 13, 11, 5, 14, 19, 0, 21, 7, 17, 15, 9, 16, 4, 3, 22, 1, 8, 18, 23, 6, 20, 12],
    [1, 9, 12, 10, 4, 13, 18, 7, 20, 6, 16, 14, 8, 23, 3, 2, 21, 0, 15, 17, 22, 5, 19, 11]]

theorem negativo_8_24_canje : check 8 24 rows_8_24_canje = false := by decide +kernel

/-- Con la definición literal: el arreglo con el canje **no** es florentino. -/
theorem no_florentino_8_24_canje : ¬ IsFlorentine 24 rows_8_24_canje := by
  intro h
  have := h.atMostOne 14 10 5 (by decide) (by decide) 0 2 (by decide) (by decide)
    ⟨18, by decide, by decide⟩ ⟨1, by decide, by decide⟩
  exact absurd this (by decide)

def rows_8_24_rep : List (List Nat) :=
  [[0, 8, 11, 9, 3, 12, 17, 6, 19, 5, 23, 13, 15, 22, 2, 1, 20, 7, 14, 16, 21, 4, 18, 10],
    [7, 15, 10, 8, 2, 11, 16, 5, 18, 4, 22, 12, 14, 21, 1, 0, 19, 6, 13, 23, 20, 3, 17, 9],
    [6, 14, 9, 15, 1, 10, 23, 4, 17, 3, 21, 11, 13, 20, 0, 7, 18, 5, 12, 22, 19, 2, 16, 8],
    [5, 13, 8, 14, 0, 9, 22, 3, 16, 2, 20, 10, 12, 19, 7, 6, 17, 4, 11, 21, 18, 1, 23, 15],
    [4, 12, 15, 13, 7, 8, 21, 2, 23, 1, 19, 9, 11, 18, 6, 5, 16, 3, 10, 20, 17, 0, 22, 14],
    [3, 11, 14, 12, 6, 15, 20, 1, 22, 0, 18, 8, 10, 17, 5, 4, 23, 2, 9, 19, 16, 7, 21, 13],
    [2, 10, 13, 11, 5, 14, 19, 0, 21, 7, 17, 15, 9, 16, 4, 3, 22, 1, 8, 18, 23, 6, 20, 12],
    [1, 9, 12, 10, 4, 13, 18, 7, 20, 6, 16, 14, 8, 23, 3, 2, 21, 0, 15, 17, 22, 5, 19, 11],
    [0, 8, 11, 9, 3, 12, 17, 6, 19, 5, 23, 13, 15, 22, 2, 1, 20, 7, 14, 16, 21, 4, 18, 10]]

theorem negativo_fila_repetida : check 9 24 rows_8_24_rep = false := by decide +kernel

def rows_8_24_noperm : List (List Nat) :=
  [[0, 0, 11, 9, 3, 12, 17, 6, 19, 5, 23, 13, 15, 22, 2, 1, 20, 7, 14, 16, 21, 4, 18, 10],
    [7, 15, 10, 8, 2, 11, 16, 5, 18, 4, 22, 12, 14, 21, 1, 0, 19, 6, 13, 23, 20, 3, 17, 9],
    [6, 14, 9, 15, 1, 10, 23, 4, 17, 3, 21, 11, 13, 20, 0, 7, 18, 5, 12, 22, 19, 2, 16, 8],
    [5, 13, 8, 14, 0, 9, 22, 3, 16, 2, 20, 10, 12, 19, 7, 6, 17, 4, 11, 21, 18, 1, 23, 15],
    [4, 12, 15, 13, 7, 8, 21, 2, 23, 1, 19, 9, 11, 18, 6, 5, 16, 3, 10, 20, 17, 0, 22, 14],
    [3, 11, 14, 12, 6, 15, 20, 1, 22, 0, 18, 8, 10, 17, 5, 4, 23, 2, 9, 19, 16, 7, 21, 13],
    [2, 10, 13, 11, 5, 14, 19, 0, 21, 7, 17, 15, 9, 16, 4, 3, 22, 1, 8, 18, 23, 6, 20, 12],
    [1, 9, 12, 10, 4, 13, 18, 7, 20, 6, 16, 14, 8, 23, 3, 2, 21, 0, 15, 17, 22, 5, 19, 11]]

theorem negativo_no_permutacion : check 8 24 rows_8_24_noperm = false := by decide +kernel

end Florentinos
