-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_54.txt. No editar a mano.
import Florentinos.Check

/-!
# F(54) ≥ 4

Certificado `FR_4_54.txt` (4 filas, 54 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_54`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52
  2 5 8 11 14 17 20 23 26 29 32 35 38 41 44 47 50 53 1 4 7 10 13 16 19 22 25 28 31 34 37 40 43 46 49 52 0 3 6 9 12 15 18 21 24 27 30 33 36 39 42 45 48 51
  3 7 11 15 19 23 27 31 35 39 43 47 51 0 4 8 12 16 20 24 28 32 36 40 44 48 52 1 5 9 13 17 21 25 29 33 37 41 45 49 53 2 6 10 14 18 22 26 30 34 38 42 46 50
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_54 : List Nat :=
  [28742452913697144288373222293550879147568970302349234350549659408054701716929314813712864484532288,
    28191369334764664589614718331062186437729421440955191512622633887277767998759012913846126779322561,
    27640285755832184890856214368573585667192122907253614147252703677732841238605621103591197929931074,
    27089202176899705192097809125158896572222389324620432096336044995871636766687617900539335350727107]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_54 : List (List Nat) := unpackRows 64 54 packed_4_54

theorem check_4_54 : check 4 54 rows_4_54 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_54 : IsFlorentine 54 rows_4_54 := (check_correct check_4_54).2

/-- **F(54) ≥ 4.** -/
theorem florentine_4_54 : HasFlorentine 4 54 := hasFlorentine_of_check rows_4_54 check_4_54

end Florentinos
