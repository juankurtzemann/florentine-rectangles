-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_8.txt. No editar a mano.
import Florentinos.Check

/-!
# F(8) ≥ 2

Certificado `FR_2_8.txt` (2 filas, 8 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 8 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_8`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7
  1 3 5 7 0 2 4 6
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 8. -/
def packed_2_8 : List Nat :=
  [16434824,
    13700953]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_8 : List (List Nat) := unpackRows 8 8 packed_2_8

theorem check_2_8 : check 2 8 rows_2_8 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_8 : IsFlorentine 8 rows_2_8 := (check_correct check_2_8).2

/-- **F(8) ≥ 2.** -/
theorem florentine_2_8 : HasFlorentine 2 8 := hasFlorentine_of_check rows_2_8 check_2_8

end Florentinos
