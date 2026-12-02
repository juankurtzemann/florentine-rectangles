-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_33.txt. No editar a mano.
import Florentinos.Check

/-!
# F(33) ≥ 4

Certificado `FR_4_33.txt` (4 filas, 33 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_33`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32
  32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  31 15 32 0 16 1 17 2 18 3 19 4 20 5 21 6 22 7 23 8 24 9 25 10 26 11 27 12 28 13 29 14 30
  30 14 29 13 28 12 27 11 26 10 25 9 24 8 23 7 22 6 21 5 20 4 19 3 18 2 17 1 16 0 32 15 31
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_33 : List Nat :=
  [203954406600016717385805846313142015878195958205613981048896,
    101218067791571571903625730180219362718707671566061529056,
    189730932273736490650917886013663190354000944788930811790303,
    196110395367238881030726235171976093030149469503988568544158]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_33 : List (List Nat) := unpackRows 64 33 packed_4_33

theorem check_4_33 : check 4 33 rows_4_33 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_33 : IsFlorentine 33 rows_4_33 := (check_correct check_4_33).2

/-- **F(33) ≥ 4.** -/
theorem florentine_4_33 : HasFlorentine 4 33 := hasFlorentine_of_check rows_4_33 check_4_33

end Florentinos
