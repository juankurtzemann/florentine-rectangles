-- GENERADO POR gen.py desde florentinos/certificados/FR_8_27.txt. No editar a mano.
import Florentinos.Check

/-!
# F(27) ≥ 8

Certificado `FR_8_27.txt` (8 filas, 27 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=27 estructura=G:2:4:0:0,0-1,+;1,0-1,+;2,0-1,+;3,0-1,+ (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_27`), no el archivo. Filas:

```
  15 8 17 23 2 25 18 0 20 5 12 7 10 26 11 6 13 4 21 1 19 24 3 22 16 9 14
  14 9 16 22 3 24 19 1 21 4 13 6 11 26 10 7 12 5 20 0 18 25 2 23 17 8 15
  16 23 19 21 5 7 25 13 10 9 0 3 14 26 15 2 1 8 11 12 24 6 4 20 18 22 17
  17 22 18 20 4 6 24 12 11 8 1 2 15 26 14 3 0 9 10 13 25 7 5 21 19 23 16
  25 14 4 11 13 21 0 16 8 6 18 23 3 26 2 22 19 7 9 17 1 20 12 10 5 15 24
  24 15 5 10 12 20 1 17 9 7 19 22 2 26 3 23 18 6 8 16 0 21 13 11 4 14 25
  3 4 0 19 15 23 11 20 7 13 8 25 17 26 16 24 9 12 6 21 10 22 14 18 1 5 2
  2 5 1 18 14 22 10 21 6 12 9 24 16 26 17 25 8 13 7 20 11 23 15 19 0 4 3
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 32. -/
def packed_8_27 : List Nat :=
  [19460816594467718310965432745742880720143,
    20780780273839147516751594445576144109870,
    24099739797676575635987350348454765973232,
    22782517732173690380316896246456071637713,
    33312214576253945272990727606998121419225,
    34629522395782156545551318090486158530040,
    2937031412417840994321678281440811909251,
    4254339234483906718669753592169319957666]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_27 : List (List Nat) := unpackRows 32 27 packed_8_27

theorem check_8_27 : check 8 27 rows_8_27 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_27 : IsFlorentine 27 rows_8_27 := (check_correct check_8_27).2

/-- **F(27) ≥ 8.** -/
theorem florentine_8_27 : HasFlorentine 8 27 := hasFlorentine_of_check rows_8_27 check_8_27

end Florentinos
