-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_50.txt. No editar a mano.
import Florentinos.Check

/-!
# F(50) ≥ 2

Certificado `FR_2_50.txt` (2 filas, 50 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_50`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 64. -/
def packed_2_50 : List Nat :=
  [1583848078349262802273727234676578736458763281142121257108372241548909219216340910879809600,
    1551000937385441409096307097599682741924297679577779336378600538117715572619307482812797121]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_50 : List (List Nat) := unpackRows 64 50 packed_2_50

theorem check_2_50 : check 2 50 rows_2_50 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_50 : IsFlorentine 50 rows_2_50 := (check_correct check_2_50).2

/-- **F(50) ≥ 2.** -/
theorem florentine_2_50 : HasFlorentine 2 50 := hasFlorentine_of_check rows_2_50 check_2_50

end Florentinos
