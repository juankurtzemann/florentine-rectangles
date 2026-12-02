-- GENERADO POR gen.py desde florentinos/certificados/FR_12_12.txt. No editar a mano.
import Florentinos.Check

/-!
# F(12) ≥ 12

Certificado `FR_12_12.txt` (12 filas, 12 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: clásico p=13: filas a*j mod p, j=1..p-1, símbolo x -> x-1

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_12_12`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11
  1 3 5 7 9 11 0 2 4 6 8 10
  2 5 8 11 1 4 7 10 0 3 6 9
  3 7 11 2 6 10 1 5 9 0 4 8
  4 9 1 6 11 3 8 0 5 10 2 7
  5 11 4 10 3 9 2 8 1 7 0 6
  6 0 7 1 8 2 9 3 10 4 11 5
  7 2 10 5 0 8 3 11 6 1 9 4
  8 4 0 9 5 1 10 6 2 11 7 3
  9 6 3 0 10 7 4 1 11 8 5 2
  10 8 6 4 2 0 11 9 7 5 3 1
  11 10 9 8 7 6 5 4 3 2 1 0
```
-/

namespace Florentinos

/-- Las 12 filas del certificado, empaquetadas en base 16. -/
def packed_12_12 : List Nat :=
  [205163983024656,
    185147999221041,
    165135708698706,
    145175559416691,
    126053133279636,
    106040638284981,
    100374344636166,
    80361849641511,
    61239423504456,
    41279274222441,
    21266983700106,
    1250999896491]

/-- Las 12 filas del certificado. -/
noncomputable def rows_12_12 : List (List Nat) := unpackRows 16 12 packed_12_12

theorem check_12_12 : check 12 12 rows_12_12 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_12_12 : IsFlorentine 12 rows_12_12 := (check_correct check_12_12).2

/-- **F(12) ≥ 12.** -/
theorem florentine_12_12 : HasFlorentine 12 12 := hasFlorentine_of_check rows_12_12 check_12_12

end Florentinos
