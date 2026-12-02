-- GENERADO POR gen.py desde florentinos/certificados/FR_8_26.txt. No editar a mano.
import Florentinos.Check

/-!
# F(26) ≥ 8

Certificado `FR_8_26.txt` (8 filas, 26 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=26 estructura=G:2:4:0:0,0-1,+;1,0-1,+;2,0-1,+;3,0-1,+ (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_26`), no el archivo. Filas:

```
  24 14 22 4 17 11 19 0 21 7 13 3 9 8 2 12 6 20 1 18 10 16 5 23 15 25
  25 15 23 5 16 10 18 1 20 6 12 2 8 9 3 13 7 21 0 19 11 17 4 22 14 24
  0 10 20 16 6 4 9 12 25 2 19 15 22 23 14 18 3 24 13 8 5 7 17 21 11 1
  1 11 21 17 7 5 8 13 24 3 18 14 23 22 15 19 2 25 12 9 4 6 16 20 10 0
  13 5 2 6 10 15 24 22 0 8 21 18 16 17 19 20 9 1 23 25 14 11 7 3 4 12
  12 4 3 7 11 14 25 23 1 9 20 19 17 16 18 21 8 0 22 24 15 10 6 2 5 13
  9 21 15 18 4 13 2 7 23 11 0 16 25 24 17 1 10 22 6 3 12 5 19 14 20 8
  8 20 14 19 5 12 3 6 22 10 1 17 24 25 16 0 11 23 7 2 13 4 18 15 21 9
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 32. -/
def packed_8_26 : List Nat :=
  [1084283351986436157131683867048757320152,
    1040376033547336903294614037510460988921,
    58051467578560108656633843468189847872,
    14144065474518821833303222972321420641,
    515874628987649310976731453356209539245,
    559696277061408136093680046331844070540,
    367473345657907077108685416405867773609,
    411378070483958053163975409932726549128]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_26 : List (List Nat) := unpackRows 32 26 packed_8_26

theorem check_8_26 : check 8 26 rows_8_26 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_26 : IsFlorentine 26 rows_8_26 := (check_correct check_8_26).2

/-- **F(26) ≥ 8.** -/
theorem florentine_8_26 : HasFlorentine 8 26 := hasFlorentine_of_check rows_8_26 check_8_26

end Florentinos
