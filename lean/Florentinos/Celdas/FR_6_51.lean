-- GENERADO POR gen.py desde florentinos/certificados/FR_6_51.txt. No editar a mano.
import Florentinos.Check

/-!
# F(51) ≥ 6

Certificado `FR_6_51.txt` (6 filas, 51 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=51 estructura=G:50:1:0:0,0-2,+;0,25-27,+ (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_51`), no el archivo. Filas:

```
  42 35 20 1 28 31 14 18 24 21 15 11 4 16 47 37 2 23 25 34 33 13 7 44 5 50 30 19 32 38 8 9 0 48 27 12 22 41 29 36 40 46 49 43 39 6 3 26 45 10 17
  41 34 19 0 27 30 13 17 23 20 14 10 3 15 46 36 1 22 24 33 32 12 6 43 4 50 29 18 31 37 7 8 49 47 26 11 21 40 28 35 39 45 48 42 38 5 2 25 44 9 16
  40 33 18 49 26 29 12 16 22 19 13 9 2 14 45 35 0 21 23 32 31 11 5 42 3 50 28 17 30 36 6 7 48 46 25 10 20 39 27 34 38 44 47 41 37 4 1 24 43 8 15
  17 10 45 26 3 6 39 43 49 46 40 36 29 41 22 12 27 48 0 9 8 38 32 19 30 50 5 44 7 13 33 34 25 23 2 37 47 16 4 11 15 21 24 18 14 31 28 1 20 35 42
  16 9 44 25 2 5 38 42 48 45 39 35 28 40 21 11 26 47 49 8 7 37 31 18 29 50 4 43 6 12 32 33 24 22 1 36 46 15 3 10 14 20 23 17 13 30 27 0 19 34 41
  15 8 43 24 1 4 37 41 47 44 38 34 27 39 20 10 25 46 48 7 6 36 30 17 28 50 3 42 5 11 31 32 23 21 0 35 45 14 2 9 13 19 22 16 12 29 26 49 18 33 40
```
-/

namespace Florentinos

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_51 : List Nat :=
  [34970480429001345969818474665539941545439681589612234800291906379915792373434978988215060714,
    32901110548280598199641006029695807744855117953734500948489455394157099283119339402581588137,
    30831740667559850429463537393851360089183784983818575307215844025077601075031476615235577960,
    86679472749915440992314045646165424766782160531752167157518575783548576951193904586974483089,
    84610102869194693222136577010320977111110827561836241516261190342152000079445199600644178512,
    82541121522252390597773292266857894159220823073288126302891829335554449652214377854984696335]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_51 : List (List Nat) := unpackRows 64 51 packed_6_51

theorem check_6_51 : check 6 51 rows_6_51 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_51 : IsFlorentine 51 rows_6_51 := (check_correct check_6_51).2

/-- **F(51) ≥ 6.** -/
theorem florentine_6_51 : HasFlorentine 6 51 := hasFlorentine_of_check rows_6_51 check_6_51

end Florentinos
