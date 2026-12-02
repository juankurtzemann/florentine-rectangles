-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_51.txt. No editar a mano.
import Florentinos.Check

/-!
# F(51) ≥ 6

Certificado `FR_6_51.txt` (6 filas, 51 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=51 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_51`), no el archivo. Filas:

```
  0 36 44 17 19 38 5 11 48 1 41 32 22 15 49 18 33 6 43 21 16 3 7 26 14 20 2 12 45 10 47 25 34 37 39 40 46 23 27 42 4 29 28 9 31 50 35 13 8 30 24
  24 30 8 13 35 50 31 9 28 29 4 42 27 23 46 40 39 37 34 25 47 10 45 12 2 20 14 26 7 3 16 21 43 6 33 18 49 15 22 32 41 1 48 11 5 38 19 17 44 36 0
  2 38 43 16 18 37 4 10 50 0 40 31 21 17 48 20 35 8 42 23 15 5 6 25 13 19 1 14 47 9 46 24 33 36 41 39 45 22 29 44 3 28 27 11 30 49 34 12 7 32 26
  26 32 7 12 34 49 30 11 27 28 3 44 29 22 45 39 41 36 33 24 46 9 47 14 1 19 13 25 6 5 15 23 42 8 35 20 48 17 21 31 40 0 50 10 4 37 18 16 43 38 2
  1 37 42 15 20 36 3 9 49 2 39 30 23 16 50 19 34 7 44 22 17 4 8 24 12 18 0 13 46 11 45 26 35 38 40 41 47 21 28 43 5 27 29 10 32 48 33 14 6 31 25
  25 31 6 14 33 48 32 10 29 27 5 43 28 21 47 41 40 38 35 26 45 11 46 13 0 18 12 24 8 4 17 22 44 7 34 19 50 16 23 30 39 2 49 9 3 36 20 15 42 37 1
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_51 : List Nat :=
  [49847807995976512160484621750754893947743693389764267506858729391938572634936718920086112512,
    1167849439739044614679976617317304176712771818039161844505890544680451914544471546581518232,
    53985032105651291189561286399806496250631090026840866714036557036097486124562669920363657602,
    5305073549412455849618430660106675083966890215018315002725093248902079214106173642323818522,
    51915685537046200168984201147586640908767448906519255649760349703585216014064336904266885441,
    3235704032942125711001093652488043309983991708142467494341784631863524043033574222083942361]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_51 : List (List Nat) := unpackRows 64 51 packed_6_51

theorem check_6_51 : check 6 51 rows_6_51 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_51 : IsFlorentine 51 rows_6_51 := (check_correct check_6_51).2

/-- **F(51) ≥ 6.** -/
theorem florentine_6_51 : HasFlorentine 6 51 := hasFlorentine_of_check rows_6_51 check_6_51

end Florentinos.Seis
