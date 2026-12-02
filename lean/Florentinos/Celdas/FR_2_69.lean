-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_69.txt. No editar a mano.
import Florentinos.Check

/-!
# F(69) ≥ 2

Certificado `FR_2_69.txt` (2 filas, 69 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_69`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62 64 66 68 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 63 65 67
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 128. -/
def packed_2_69 : List Nat :=
  [13370350911763205613729353130021199603268222437553239946763628419053920250336004032358530944238702050202792758501256712109712081339527233489895552,
    13172156943412807198146567119524070066589782081791014733887456509657405887071123786955358194216564049698023445884938530227923193840781702924927232]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_69 : List (List Nat) := unpackRows 128 69 packed_2_69

theorem check_2_69 : check 2 69 rows_2_69 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_69 : IsFlorentine 69 rows_2_69 := (check_correct check_2_69).2

/-- **F(69) ≥ 2.** -/
theorem florentine_2_69 : HasFlorentine 2 69 := hasFlorentine_of_check rows_2_69 check_2_69

end Florentinos
