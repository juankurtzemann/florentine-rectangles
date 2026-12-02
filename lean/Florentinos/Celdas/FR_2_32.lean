-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_32.txt. No editar a mano.
import Florentinos.Check

/-!
# F(32) ≥ 2

Certificado `FR_2_32.txt` (2 filas, 32 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_32`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 32. -/
def packed_2_32 : List Nat :=
  [1459980823972598128486511383358617792788444579872,
    1411314796506844857536962290834364316343757673569]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_32 : List (List Nat) := unpackRows 32 32 packed_2_32

theorem check_2_32 : check 2 32 rows_2_32 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_32 : IsFlorentine 32 rows_2_32 := (check_correct check_2_32).2

/-- **F(32) ≥ 2.** -/
theorem florentine_2_32 : HasFlorentine 2 32 := hasFlorentine_of_check rows_2_32 check_2_32

end Florentinos
