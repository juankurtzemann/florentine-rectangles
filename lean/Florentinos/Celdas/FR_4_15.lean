-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_15.txt. No editar a mano.
import Florentinos.Check

/-!
# F(15) ≥ 4

Certificado `FR_4_15.txt` (4 filas, 15 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_15`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14
  14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  13 6 14 0 7 1 8 2 9 3 10 4 11 5 12
  12 5 11 4 10 3 9 2 8 1 7 0 14 6 13
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 16. -/
def packed_4_15 : List Nat :=
  [1070935975390360080,
    5124095576030430,
    890386960681995885,
    967718770283531100]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_15 : List (List Nat) := unpackRows 16 15 packed_4_15

theorem check_4_15 : check 4 15 rows_4_15 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_15 : IsFlorentine 15 rows_4_15 := (check_correct check_4_15).2

/-- **F(15) ≥ 4.** -/
theorem florentine_4_15 : HasFlorentine 4 15 := hasFlorentine_of_check rows_4_15 check_4_15

end Florentinos
