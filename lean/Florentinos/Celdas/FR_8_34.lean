-- GENERADO POR gen.py desde florentinos/certificados/FR_8_34.txt. No editar a mano.
import Florentinos.Check

/-!
# F(34) ≥ 8

Certificado `FR_8_34.txt` (8 filas, 34 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=34 estructura=G:2:4:0:0,0-1,+;1,0-1,+;2,0-1,+;3,0-1,+ (orbsa -m dfs -y -s 7 + filas.py, sesión madre, 393 s)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_34`), no el archivo. Filas:

```
  24 3 23 33 20 10 26 28 6 19 0 9 13 15 31 17 4 5 16 30 14 12 8 1 18 7 29 27 11 21 32 22 2 25
  25 2 22 32 21 11 27 29 7 18 1 8 12 14 30 16 5 4 17 31 15 13 9 0 19 6 28 26 10 20 33 23 3 24
  31 20 0 8 5 3 25 32 28 22 7 12 16 26 19 15 11 10 14 18 27 17 13 6 23 29 33 24 2 4 9 1 21 30
  30 21 1 9 4 2 24 33 29 23 6 13 17 27 18 14 10 11 15 19 26 16 12 7 22 28 32 25 3 5 8 0 20 31
  16 15 30 5 33 22 21 13 18 11 28 25 27 9 3 1 7 6 0 2 8 26 24 29 10 19 12 20 23 32 4 31 14 17
  17 14 31 4 32 23 20 12 19 10 29 24 26 8 2 0 6 7 1 3 9 27 25 28 11 18 13 21 22 33 5 30 15 16
  13 5 29 6 15 9 19 17 26 2 33 21 25 31 0 10 22 23 11 1 30 24 20 32 3 27 16 18 8 14 7 28 4 12
  12 4 28 7 14 8 18 16 27 3 32 20 24 30 1 11 23 22 10 0 31 25 21 33 2 26 17 19 9 15 6 29 5 13
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 64. -/
def packed_8_34 : List Nat :=
  [10058124280794498962054282605446835283476594565329464255148248,
    9662766459349968355830674099949874470907087725102656789766297,
    12183966437232651124497349140090601452181512595273036182062367,
    12579324258676996188520905912990434148604760685085459222893918,
    6920413488502499270512241816770687887379782619747751050994640,
    6524859555531098183377103852772984121424551675061459076903825,
    4848679837529818434780732165103929442502685206293366148026701,
    5256788021874350381821558541317958031711414016682641307058444]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_34 : List (List Nat) := unpackRows 64 34 packed_8_34

theorem check_8_34 : check 8 34 rows_8_34 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_34 : IsFlorentine 34 rows_8_34 := (check_correct check_8_34).2

/-- **F(34) ≥ 8.** -/
theorem florentine_8_34 : HasFlorentine 8 34 := hasFlorentine_of_check rows_8_34 check_8_34

end Florentinos
