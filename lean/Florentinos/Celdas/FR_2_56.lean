-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_56.txt. No editar a mano.
import Florentinos.Check

/-!
# F(56) ≥ 2

Certificado `FR_2_56.txt` (2 filas, 56 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_56`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 64. -/
def packed_2_56 : List Nat :=
  [122173025115015019295965294467893219000588624376745181231002176961113867500757078527326776843865694272,
    119915786775707582449850462237539533661085832240454615701400069464483463240220755263681356749906661569]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_56 : List (List Nat) := unpackRows 64 56 packed_2_56

theorem check_2_56 : check 2 56 rows_2_56 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_56 : IsFlorentine 56 rows_2_56 := (check_correct check_2_56).2

/-- **F(56) ≥ 2.** -/
theorem florentine_2_56 : HasFlorentine 2 56 := hasFlorentine_of_check rows_2_56 check_2_56

end Florentinos
