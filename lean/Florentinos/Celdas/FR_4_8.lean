-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_8.txt. No editar a mano.
import Florentinos.Check

/-!
# F(8) ≥ 4

Certificado `FR_4_8.txt` (4 filas, 8 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 8 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_8`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7
  7 6 5 4 3 2 1 0
  5 0 4 1 7 2 6 3
  3 6 2 7 1 4 0 5
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 8. -/
def packed_4_8 : List Nat :=
  [16434824,
    342391,
    7959301,
    10624691]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_8 : List (List Nat) := unpackRows 8 8 packed_4_8

theorem check_4_8 : check 4 8 rows_4_8 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_8 : IsFlorentine 8 rows_4_8 := (check_correct check_4_8).2

/-- **F(8) ≥ 4.** -/
theorem florentine_4_8 : HasFlorentine 4 8 := hasFlorentine_of_check rows_4_8 check_4_8

end Florentinos
