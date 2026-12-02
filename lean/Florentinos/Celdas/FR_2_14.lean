-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_14.txt. No editar a mano.
import Florentinos.Check

/-!
# F(14) ≥ 2

Certificado `FR_2_14.txt` (2 filas, 14 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_14`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13
  1 3 5 7 9 11 13 0 2 4 6 8 10 12
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 16. -/
def packed_2_14 : List Nat :=
  [62129658859368976,
    57005563551774001]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_14 : List (List Nat) := unpackRows 16 14 packed_2_14

theorem check_2_14 : check 2 14 rows_2_14 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_14 : IsFlorentine 14 rows_2_14 := (check_correct check_2_14).2

/-- **F(14) ≥ 2.** -/
theorem florentine_2_14 : HasFlorentine 2 14 := hasFlorentine_of_check rows_2_14 check_2_14

end Florentinos
