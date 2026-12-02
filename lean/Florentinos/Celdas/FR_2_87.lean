-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_87.txt. No editar a mano.
import Florentinos.Check

/-!
# F(87) ≥ 2

Certificado `FR_2_87.txt` (2 filas, 87 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_87`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62 64 66 68 70 72 74 76 78 80 82 84 86 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 63 65 67 69 71 73 75 77 79 81 83 85
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 128. -/
def packed_2_87 : List Nat :=
  [1438541265931406407040484296300951051910592457981751040550841201137480879717370535793761221957609034357973927043039999401971602193937681384237427661506578329860147884876515430602145920,
    1421680787766474622396112719528995943894425821719351614381945708623462241075870359199896060112612351016327282843222046196959431107837267842594691713228492797864603061708292907610472704]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_87 : List (List Nat) := unpackRows 128 87 packed_2_87

theorem check_2_87 : check 2 87 rows_2_87 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_87 : IsFlorentine 87 rows_2_87 := (check_correct check_2_87).2

/-- **F(87) ≥ 2.** -/
theorem florentine_2_87 : HasFlorentine 2 87 := hasFlorentine_of_check rows_2_87 check_2_87

end Florentinos
