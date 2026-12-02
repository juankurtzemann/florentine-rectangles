-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_20.txt. No editar a mano.
import Florentinos.Check

/-!
# F(20) ≥ 2

Certificado `FR_2_20.txt` (2 filas, 20 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_20`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19
  1 3 5 7 9 11 13 15 17 19 0 2 4 6 8 10 12 14 16 18
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 32. -/
def packed_2_20 : List Nat :=
  [775628046757751184266453157920,
    733416996594064807693034689633]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_20 : List (List Nat) := unpackRows 32 20 packed_2_20

theorem check_2_20 : check 2 20 rows_2_20 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_20 : IsFlorentine 20 rows_2_20 := (check_correct check_2_20).2

/-- **F(20) ≥ 2.** -/
theorem florentine_2_20 : HasFlorentine 2 20 := hasFlorentine_of_check rows_2_20 check_2_20

end Florentinos
