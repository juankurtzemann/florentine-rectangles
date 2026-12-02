-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_33.txt. No editar a mano.
import Florentinos.Check

/-!
# F(33) ≥ 2

Certificado `FR_2_33.txt` (2 filas, 33 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_33`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 64. -/
def packed_2_33 : List Nat :=
  [203954406600016717385805846313142015878195958205613981048896,
    197476450261356136783973799584264006493248290733283897524352]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_33 : List (List Nat) := unpackRows 64 33 packed_2_33

theorem check_2_33 : check 2 33 rows_2_33 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_33 : IsFlorentine 33 rows_2_33 := (check_correct check_2_33).2

/-- **F(33) ≥ 2.** -/
theorem florentine_2_33 : HasFlorentine 2 33 := hasFlorentine_of_check rows_2_33 check_2_33

end Florentinos
