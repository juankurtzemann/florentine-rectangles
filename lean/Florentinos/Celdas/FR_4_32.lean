-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_32.txt. No editar a mano.
import Florentinos.Check

/-!
# F(32) ≥ 4

Certificado `FR_4_32.txt` (4 filas, 32 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_32`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31
  31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  17 0 16 1 31 2 18 3 19 4 20 5 21 6 22 7 23 8 24 9 25 10 26 11 27 12 28 13 29 14 30 15
  15 30 14 29 13 28 12 27 11 26 10 25 9 24 8 23 7 22 6 21 5 20 4 19 3 18 2 31 1 16 0 17
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 32. -/
def packed_4_32 : List Nat :=
  [1459980823972598128486511383358617792788444579872,
    1520813358304789717173449357665226867487963103,
    728561769134558201175607905919077925700536156177,
    777139116208079190505156825121647267520414923727]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_32 : List (List Nat) := unpackRows 32 32 packed_4_32

theorem check_4_32 : check 4 32 rows_4_32 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_32 : IsFlorentine 32 rows_4_32 := (check_correct check_4_32).2

/-- **F(32) ≥ 4.** -/
theorem florentine_4_32 : HasFlorentine 4 32 := hasFlorentine_of_check rows_4_32 check_4_32

end Florentinos
