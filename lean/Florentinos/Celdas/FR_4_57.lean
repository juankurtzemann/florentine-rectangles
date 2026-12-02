-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_57.txt. No editar a mano.
import Florentinos.Check

/-!
# F(57) ≥ 4

Certificado `FR_4_57.txt` (4 filas, 57 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_57`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56
  56 55 54 53 52 51 50 49 48 47 46 45 44 43 42 41 40 39 38 37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  55 27 56 0 28 1 29 2 30 3 31 4 32 5 33 6 34 7 35 8 36 9 37 10 38 11 39 12 40 13 41 14 42 15 43 16 44 17 45 18 46 19 47 20 48 21 49 22 50 23 51 24 52 25 53 26 54
  54 26 53 25 52 24 51 23 50 22 49 21 48 20 47 19 46 18 45 17 44 16 43 15 42 14 41 13 40 12 39 11 38 10 37 9 36 8 35 7 34 6 33 5 32 4 31 3 30 2 29 1 28 0 56 27 55
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_57 : List Nat :=
  [7961279622737329756247013276457448192426347864698018553380964030334385416631320387360398003294490599488,
    2257238339307436846114832230353685339502792136290904041219439759096792009251862882721972782334701048,
    7617832127725782826892002649408248992308153799653141000032344657757965832454383096435470144566949283575,
    7760092399002633434987578913255963063271278126073462892473879612252702480587735290764941609230643189430]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_57 : List (List Nat) := unpackRows 64 57 packed_4_57

theorem check_4_57 : check 4 57 rows_4_57 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_57 : IsFlorentine 57 rows_4_57 := (check_correct check_4_57).2

/-- **F(57) ≥ 4.** -/
theorem florentine_4_57 : HasFlorentine 4 57 := hasFlorentine_of_check rows_4_57 check_4_57

end Florentinos
