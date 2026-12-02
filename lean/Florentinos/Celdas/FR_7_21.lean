-- GENERADO POR gen.py desde florentinos/certificados/FR_7_21.txt. No editar a mano.
import Florentinos.Check

/-!
# F(21) ≥ 7

Certificado `FR_7_21.txt` (7 filas, 21 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=21 estructura=S1:7 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_7_21`), no el archivo. Filas:

```
  17 10 0 5 20 12 13 18 2 9 3 6 11 4 8 16 15 19 7 14 1
  16 9 6 4 19 11 12 17 1 8 2 5 10 3 7 15 14 18 13 20 0
  15 8 5 3 18 10 11 16 0 7 1 4 9 2 13 14 20 17 12 19 6
  14 7 4 2 17 9 10 15 6 13 0 3 8 1 12 20 19 16 11 18 5
  20 13 3 1 16 8 9 14 5 12 6 2 7 0 11 19 18 15 10 17 4
  19 12 2 0 15 7 8 20 4 11 5 1 13 6 10 18 17 14 9 16 3
  18 11 1 6 14 13 7 19 3 10 4 0 12 5 9 17 16 20 8 15 2
```
-/

namespace Florentinos

/-- Las 7 filas del certificado, empaquetadas en base 32. -/
def packed_7_21 : List Nat :=
  [1831667092956816072718940275025,
    809088686957437598546621765936,
    8374108804225620738775630058767,
    7065566513603842715788931829998,
    5757023958529549279414263516596,
    4448481403721572829544947124627,
    3140209648030865188806300206450]

/-- Las 7 filas del certificado. -/
noncomputable def rows_7_21 : List (List Nat) := unpackRows 32 21 packed_7_21

theorem check_7_21 : check 7 21 rows_7_21 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_7_21 : IsFlorentine 21 rows_7_21 := (check_correct check_7_21).2

/-- **F(21) ≥ 7.** -/
theorem florentine_7_21 : HasFlorentine 7 21 := hasFlorentine_of_check rows_7_21 check_7_21

end Florentinos
