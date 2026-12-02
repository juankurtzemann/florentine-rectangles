-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_20.txt. No editar a mano.
import Florentinos.Check

/-!
# F(20) ≥ 4

Certificado `FR_4_20.txt` (4 filas, 20 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_20`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19
  19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  11 0 10 1 19 2 12 3 13 4 14 5 15 6 16 7 17 8 18 9
  9 18 8 17 7 16 6 15 5 14 4 13 3 12 2 19 1 10 0 11
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 32. -/
def packed_4_20 : List Nat :=
  [775628046757751184266453157920,
    1319095317615223102493967955,
    379139972350920943247138269195,
    436143679624092789195341865545]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_20 : List (List Nat) := unpackRows 32 20 packed_4_20

theorem check_4_20 : check 4 20 rows_4_20 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_20 : IsFlorentine 20 rows_4_20 := (check_correct check_4_20).2

/-- **F(20) ≥ 4.** -/
theorem florentine_4_20 : HasFlorentine 4 20 := hasFlorentine_of_check rows_4_20 check_4_20

end Florentinos
