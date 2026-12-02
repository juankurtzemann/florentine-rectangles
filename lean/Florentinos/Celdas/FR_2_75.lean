-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_75.txt. No editar a mano.
import Florentinos.Check

/-!
# F(75) ≥ 2

Certificado `FR_2_75.txt` (2 filas, 75 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_75`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62 64 66 68 70 72 74 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 63 65 67 69 71 73
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 128. -/
def packed_2_75 : List Nat :=
  [63992563568476497728746899928295965838111112669548406901436937814834446568925809582040491480732284410065500341641262940516917672498815601122706324113443553408,
    63120897277451171378924658447948846158715750062152195761351386251537776444330529638769029080283963027051418742822258963634433263073680476004176221290023158016]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_75 : List (List Nat) := unpackRows 128 75 packed_2_75

theorem check_2_75 : check 2 75 rows_2_75 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_75 : IsFlorentine 75 rows_2_75 := (check_correct check_2_75).2

/-- **F(75) ≥ 2.** -/
theorem florentine_2_75 : HasFlorentine 2 75 := hasFlorentine_of_check rows_2_75 check_2_75

end Florentinos
