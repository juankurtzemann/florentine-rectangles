-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_6_48.txt. No editar a mano.
import Florentinos.Check

/-!
# F(48) ≥ 6

Certificado `FR_6_48.txt` (6 filas, 48 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_48`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46
  2 5 8 11 14 17 20 23 26 29 32 35 38 41 44 47 1 4 7 10 13 16 19 22 25 28 31 34 37 40 43 46 0 3 6 9 12 15 18 21 24 27 30 33 36 39 42 45
  3 7 11 15 19 23 27 31 35 39 43 47 2 6 10 14 18 22 26 30 34 38 42 46 1 5 9 13 17 21 25 29 33 37 41 45 0 4 8 12 16 20 24 28 32 36 40 44
  4 9 14 19 24 29 34 39 44 0 5 10 15 20 25 30 35 40 45 1 6 11 16 21 26 31 36 41 46 2 7 12 17 22 27 32 37 42 47 3 8 13 18 23 28 33 38 43
  5 11 17 23 29 35 41 47 4 10 16 22 28 34 40 46 3 9 15 21 27 33 39 45 2 8 14 20 26 32 38 44 1 7 13 19 25 31 37 43 0 6 12 18 24 30 36 42
```
-/

namespace Florentinos

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_48 : List Nat :=
  [370893620502133650990156577101181578910897003366124777934939121089380728434643182559296,
    362874298977763193671450488947642517745256004422151528740644322248262083903700837617857,
    354854977453392736352744400798985646818249055826669140272381110134950163972463155511618,
    346835655929022279034120222200751051003627908087910909640666756143891971739794659914179,
    338816334404651843187431970057668247113873374428280796502440080315011994049855399715396,
    330797012880282738611009852859513694774937713241324727462669396704111012172599765308101]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_48 : List (List Nat) := unpackRows 64 48 packed_6_48

theorem check_6_48 : check 6 48 rows_6_48 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_48 : IsFlorentine 48 rows_6_48 := (check_correct check_6_48).2

/-- **F(48) ≥ 6.** -/
theorem florentine_6_48 : HasFlorentine 6 48 := hasFlorentine_of_check rows_6_48 check_6_48

end Florentinos
