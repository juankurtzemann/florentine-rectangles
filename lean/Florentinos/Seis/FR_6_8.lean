-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_8.txt. No editar a mano.
import Florentinos.Check

/-!
# F(8) ≥ 6

Certificado `FR_6_8.txt` (6 filas, 8 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=8 6 filas, metodo=previo (6 filas de certificados/FR_7_8.txt) (seis/campania.py)

Cada fila va empaquetada en un natural en base 8 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_8`), no el archivo. Filas:

```
  2 7 0 6 3 1 4 5
  1 7 6 5 2 0 3 4
  0 7 5 4 1 6 2 3
  6 7 4 3 0 5 1 2
  5 7 3 2 6 4 0 1
  4 7 2 1 5 3 6 0
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 8. -/
def packed_6_8 : List Nat :=
  [11582522,
    9186233,
    7018872,
    4622142,
    2254077,
    1692348]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_8 : List (List Nat) := unpackRows 8 8 packed_6_8

theorem check_6_8 : check 6 8 rows_6_8 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_8 : IsFlorentine 8 rows_6_8 := (check_correct check_6_8).2

/-- **F(8) ≥ 6.** -/
theorem florentine_6_8 : HasFlorentine 6 8 := hasFlorentine_of_check rows_6_8 check_6_8

end Florentinos.Seis
