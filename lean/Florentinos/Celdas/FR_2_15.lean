-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_15.txt. No editar a mano.
import Florentinos.Check

/-!
# F(15) ≥ 2

Certificado `FR_2_15.txt` (2 filas, 15 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_15`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14
  0 2 4 6 8 10 12 14 1 3 5 7 9 11 13
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 16. -/
def packed_2_15 : List Nat :=
  [1070935975390360080,
    988950450468840480]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_15 : List (List Nat) := unpackRows 16 15 packed_2_15

theorem check_2_15 : check 2 15 rows_2_15 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_15 : IsFlorentine 15 rows_2_15 := (check_correct check_2_15).2

/-- **F(15) ≥ 2.** -/
theorem florentine_2_15 : HasFlorentine 2 15 := hasFlorentine_of_check rows_2_15 check_2_15

end Florentinos
