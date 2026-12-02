-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_9.txt. No editar a mano.
import Florentinos.Check

/-!
# F(9) ≥ 4

Certificado `FR_4_9.txt` (4 filas, 9 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_9`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8
  8 7 6 5 4 3 2 1 0
  7 3 8 0 4 1 5 2 6
  6 2 5 1 4 0 8 3 7
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 16. -/
def packed_4_9 : List Nat :=
  [36344967696,
    305419896,
    26391873591,
    31004562726]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_9 : List (List Nat) := unpackRows 16 9 packed_4_9

theorem check_4_9 : check 4 9 rows_4_9 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_9 : IsFlorentine 9 rows_4_9 := (check_correct check_4_9).2

/-- **F(9) ≥ 4.** -/
theorem florentine_4_9 : HasFlorentine 4 9 := hasFlorentine_of_check rows_4_9 check_4_9

end Florentinos
