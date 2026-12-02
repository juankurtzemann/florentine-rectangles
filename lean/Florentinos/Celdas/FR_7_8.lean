-- GENERADO POR gen.py desde florentinos/certificados/FR_7_8.txt. No editar a mano.
import Florentinos.Check

/-!
# F(8) ≥ 7

Certificado `FR_7_8.txt` (7 filas, 8 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=8 estructura=S1:7 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 8 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_7_8`), no el archivo. Filas:

```
  2 7 0 6 3 1 4 5
  1 7 6 5 2 0 3 4
  0 7 5 4 1 6 2 3
  6 7 4 3 0 5 1 2
  5 7 3 2 6 4 0 1
  4 7 2 1 5 3 6 0
  3 7 1 0 4 2 5 6
```
-/

namespace Florentinos

/-- Las 7 filas del certificado, empaquetadas en base 8. -/
def packed_7_8 : List Nat :=
  [11582522,
    9186233,
    7018872,
    4622142,
    2254077,
    1692348,
    13975675]

/-- Las 7 filas del certificado. -/
noncomputable def rows_7_8 : List (List Nat) := unpackRows 8 8 packed_7_8

theorem check_7_8 : check 7 8 rows_7_8 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_7_8 : IsFlorentine 8 rows_7_8 := (check_correct check_7_8).2

/-- **F(8) ≥ 7.** -/
theorem florentine_7_8 : HasFlorentine 7 8 := hasFlorentine_of_check rows_7_8 check_7_8

end Florentinos
