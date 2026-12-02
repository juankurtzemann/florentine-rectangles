-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_45.txt. No editar a mano.
import Florentinos.Check

/-!
# F(45) ≥ 2

Certificado `FR_2_45.txt` (2 filas, 45 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_45`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 64. -/
def packed_2_45 : List Nat :=
  [1324506994726093842395220415202184825539067753363340944416092930018803878078455872,
    1293915710834910152062021531559839163744116235570876202949409745189294480891068544]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_45 : List (List Nat) := unpackRows 64 45 packed_2_45

theorem check_2_45 : check 2 45 rows_2_45 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_45 : IsFlorentine 45 rows_2_45 := (check_correct check_2_45).2

/-- **F(45) ≥ 2.** -/
theorem florentine_2_45 : HasFlorentine 2 45 := hasFlorentine_of_check rows_2_45 check_2_45

end Florentinos
