-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_9.txt. No editar a mano.
import Florentinos.Check

/-!
# F(9) ≥ 2

Certificado `FR_2_9.txt` (2 filas, 9 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_9`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8
  0 2 4 6 8 1 3 5 7
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 16. -/
def packed_2_9 : List Nat :=
  [36344967696,
    31458878496]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_9 : List (List Nat) := unpackRows 16 9 packed_2_9

theorem check_2_9 : check 2 9 rows_2_9 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_9 : IsFlorentine 9 rows_2_9 := (check_correct check_2_9).2

/-- **F(9) ≥ 2.** -/
theorem florentine_2_9 : HasFlorentine 2 9 := hasFlorentine_of_check rows_2_9 check_2_9

end Florentinos
