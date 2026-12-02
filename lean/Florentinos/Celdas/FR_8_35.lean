-- GENERADO POR gen.py desde florentinos/certificados/FR_8_35.txt. No editar a mano.
import Florentinos.Check

/-!
# F(35) ≥ 8

Certificado `FR_8_35.txt` (8 filas, 35 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=35 estructura=G:2:4:0:0,0-1,+;1,0-1,+;2,0-1,+;3,0-1,+ (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_35`), no el archivo. Filas:

```
  3 1 23 29 25 30 9 11 4 27 20 18 7 12 15 33 17 34 16 32 14 13 6 19 21 26 5 10 8 31 24 28 22 0 2
  2 0 22 28 24 31 8 10 5 26 21 19 6 13 14 32 16 34 17 33 15 12 7 18 20 27 4 11 9 30 25 29 23 1 3
  33 8 18 6 5 29 3 14 21 0 13 31 23 27 11 16 25 34 24 17 10 26 22 30 12 1 20 15 2 28 4 7 19 9 32
  32 9 19 7 4 28 2 15 20 1 12 30 22 26 10 17 24 34 25 16 11 27 23 31 13 0 21 14 3 29 5 6 18 8 33
  9 25 11 17 15 6 4 26 31 28 18 33 3 23 13 21 1 34 0 20 12 22 2 32 19 29 30 27 5 7 14 16 10 24 8
  8 24 10 16 14 7 5 27 30 29 19 32 2 22 12 20 0 34 1 21 13 23 3 33 18 28 31 26 4 6 15 17 11 25 9
  21 33 12 14 1 25 31 7 16 2 23 11 26 8 5 28 19 34 18 29 4 9 27 10 22 3 17 6 30 24 0 15 13 32 20
  20 32 13 15 0 24 30 6 17 3 22 10 27 9 4 29 18 34 19 28 5 8 26 11 23 2 16 7 31 25 1 14 12 33 21
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 64. -/
def packed_8_35 : List Nat :=
  [51562897411723045576647445607127350382855923841281329173196867,
    77682017321311838178172006016405456135864499107763292705218562,
    826487847552447174161589293869975908181881667456853925537849889,
    851790748124885440947509551121275686857512019894272466307854944,
    215394059848078028718348533607780041183860509554747552066483785,
    241513179756907020302367373879174786609688880722434468417152520,
    527158752621174862541184455080013885091373397382365694601513045,
    553265122215754133790258615061040168586873840014041097529251860]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_35 : List (List Nat) := unpackRows 64 35 packed_8_35

theorem check_8_35 : check 8 35 rows_8_35 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_35 : IsFlorentine 35 rows_8_35 := (check_correct check_8_35).2

/-- **F(35) ≥ 8.** -/
theorem florentine_8_35 : HasFlorentine 8 35 := hasFlorentine_of_check rows_8_35 check_8_35

end Florentinos
