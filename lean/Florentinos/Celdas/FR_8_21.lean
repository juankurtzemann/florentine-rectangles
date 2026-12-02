-- GENERADO POR gen.py desde florentinos/certificados/FR_8_21.txt. No editar a mano.
import Florentinos.Check

/-!
# F(21) ≥ 8

Certificado `FR_8_21.txt` (8 filas, 21 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=21 estructura=G:4:2:0:0,0-3,+;1,0-3,+ (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_21`), no el archivo. Filas:

```
  8 1 2 16 15 17 7 11 14 6 20 4 12 9 5 19 13 18 0 3 10
  11 0 1 19 14 16 6 10 13 5 20 7 15 8 4 18 12 17 3 2 9
  10 3 0 18 13 19 5 9 12 4 20 6 14 11 7 17 15 16 2 1 8
  9 2 3 17 12 18 4 8 15 7 20 5 13 10 6 16 14 19 1 0 11
  0 9 15 6 8 7 1 18 19 12 20 14 17 16 3 5 10 4 13 11 2
  3 8 14 5 11 6 0 17 18 15 20 13 16 19 2 4 9 7 12 10 1
  2 11 13 4 10 5 3 16 17 14 20 12 19 18 1 7 8 6 15 9 0
  1 10 12 7 9 4 2 19 16 13 20 15 18 17 0 6 11 5 14 8 3
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 32. -/
def packed_8_21 : List Nat :=
  [12796061027410150349168101034024,
    11492470232497747479700091536395,
    10183932517996666181902136836202,
    13946147106340194413784737549385,
    2987316339605586439912141569312,
    1678928527183771013999563553027,
    375337883386951481176419874146,
    4137402564928991469231337091393]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_21 : List (List Nat) := unpackRows 32 21 packed_8_21

theorem check_8_21 : check 8 21 rows_8_21 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_21 : IsFlorentine 21 rows_8_21 := (check_correct check_8_21).2

/-- **F(21) ≥ 8.** -/
theorem florentine_8_21 : HasFlorentine 8 21 := hasFlorentine_of_check rows_8_21 check_8_21

end Florentinos
