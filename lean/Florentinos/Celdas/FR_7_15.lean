-- GENERADO POR gen.py desde florentinos/certificados/FR_7_15.txt. No editar a mano.
import Florentinos.Check

/-!
# F(15) ≥ 7

Certificado `FR_7_15.txt` (7 filas, 15 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=15 estructura=S1:7 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_7_15`), no el archivo. Filas:

```
  0 1 7 2 4 8 12 14 3 6 13 11 5 10 9
  6 0 13 1 3 7 11 14 2 5 12 10 4 9 8
  5 6 12 0 2 13 10 14 1 4 11 9 3 8 7
  4 5 11 6 1 12 9 14 0 3 10 8 2 7 13
  3 4 10 5 0 11 8 14 6 2 9 7 1 13 12
  2 3 9 4 6 10 7 14 5 1 8 13 0 12 11
  1 2 8 3 5 9 13 14 4 0 7 12 6 11 10
```
-/

namespace Florentinos

/-- Las 7 filas del certificado, empaquetadas en base 16. -/
def packed_7_15 : List Nat :=
  [695169954366105360,
    618308520994086150,
    541447087629405285,
    968988812522908500,
    923652606607252035,
    846914318538000690,
    772023210120394785]

/-- Las 7 filas del certificado. -/
noncomputable def rows_7_15 : List (List Nat) := unpackRows 16 15 packed_7_15

theorem check_7_15 : check 7 15 rows_7_15 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_7_15 : IsFlorentine 15 rows_7_15 := (check_correct check_7_15).2

/-- **F(15) ≥ 7.** -/
theorem florentine_7_15 : HasFlorentine 7 15 := hasFlorentine_of_check rows_7_15 check_7_15

end Florentinos
