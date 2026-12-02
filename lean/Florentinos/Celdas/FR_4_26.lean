-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_26.txt. No editar a mano.
import Florentinos.Check

/-!
# F(26) ≥ 4

Certificado `FR_4_26.txt` (4 filas, 26 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_26`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25
  25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  14 0 13 1 25 2 15 3 16 4 17 5 18 6 19 7 20 8 21 9 22 10 23 11 24 12
  12 24 11 23 10 22 9 21 8 20 7 19 6 18 5 17 4 16 3 15 2 25 1 13 0 14
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 32. -/
def packed_4_26 : List Nat :=
  [1096268686771306433800840566710462416928,
    1416367812366028984238812101693103897,
    542812234030096017080856262124638352398,
    596036456313475443395412920232512827148]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_26 : List (List Nat) := unpackRows 32 26 packed_4_26

theorem check_4_26 : check 4 26 rows_4_26 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_26 : IsFlorentine 26 rows_4_26 := (check_correct check_4_26).2

/-- **F(26) ≥ 4.** -/
theorem florentine_4_26 : HasFlorentine 4 26 := hasFlorentine_of_check rows_4_26 check_4_26

end Florentinos
