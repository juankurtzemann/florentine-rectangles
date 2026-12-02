-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_62.txt. No editar a mano.
import Florentinos.Check

/-!
# F(62) ≥ 4

Certificado `FR_4_62.txt` (4 filas, 62 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_62`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61
  61 60 59 58 57 56 55 54 53 52 51 50 49 48 47 46 45 44 43 42 41 40 39 38 37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  32 0 31 1 61 2 33 3 34 4 35 5 36 6 37 7 38 8 39 9 40 10 41 11 42 12 43 13 44 14 45 15 46 16 47 17 48 18 49 19 50 20 51 21 52 22 53 23 54 24 55 25 56 26 57 27 58 28 59 29 60 30
  30 60 29 59 28 58 27 57 26 56 25 55 24 54 23 53 22 52 21 51 20 50 19 49 18 48 17 47 16 46 15 45 14 44 13 43 12 42 11 41 10 40 9 39 8 38 7 37 6 36 5 35 4 34 3 33 2 61 1 31 0 32
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_62 : List Nat :=
  [9311821635161982238174469820844932272912702735576218999138916400634707991209970728286653876580845663510065848384,
    2423691211650698135912147272473954261559787281513851899827932431190710044562720127091789140182416882745982781,
    4651212585386098996546851363401978163580097010903944186655945592835353542287833014358502854726376915952042635296,
    4810953905058980702996207267601908630559522541589558617363518289820388893173776003710483231138198514322771926814]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_62 : List (List Nat) := unpackRows 64 62 packed_4_62

theorem check_4_62 : check 4 62 rows_4_62 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_62 : IsFlorentine 62 rows_4_62 := (check_correct check_4_62).2

/-- **F(62) ≥ 4.** -/
theorem florentine_4_62 : HasFlorentine 4 62 := hasFlorentine_of_check rows_4_62 check_4_62

end Florentinos
