-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_80.txt. No editar a mano.
import Florentinos.Check

/-!
# F(80) ≥ 2

Certificado `FR_2_80.txt` (2 filas, 80 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_80`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 63 65 67 69 71 73 75 77 79 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62 64 66 68 70 72 74 76 78
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 128. -/
def packed_2_80 : List Nat :=
  [2347348939538080652593916272333952105752281832923165129733405766263506826034970381556700558434017778906070477916090451487041881394221930664632420386283886583786393075840,
    2317398713834245492752207611761908059745873133300541013245579217411659848988272194871410708726756681051723683485658048166653748485839451019158400340081439022767040184705]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_80 : List (List Nat) := unpackRows 128 80 packed_2_80

theorem check_2_80 : check 2 80 rows_2_80 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_80 : IsFlorentine 80 rows_2_80 := (check_correct check_2_80).2

/-- **F(80) ≥ 2.** -/
theorem florentine_2_80 : HasFlorentine 2 80 := hasFlorentine_of_check rows_2_80 check_2_80

end Florentinos
