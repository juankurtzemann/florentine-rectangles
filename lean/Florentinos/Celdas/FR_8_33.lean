-- GENERADO POR gen.py desde florentinos/certificados/FR_8_33.txt. No editar a mano.
import Florentinos.Check

/-!
# F(33) ≥ 8

Certificado `FR_8_33.txt` (8 filas, 33 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=33 estructura=S1:8 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_33`), no el archivo. Filas:

```
  19 13 12 30 11 4 27 2 14 21 16 25 1 3 18 24 32 28 22 7 5 29 20 17 10 6 31 0 15 26 8 9 23
  18 12 11 29 10 3 26 1 13 20 23 24 0 2 17 31 32 27 21 6 4 28 19 16 9 5 30 7 14 25 15 8 22
  17 11 10 28 9 2 25 0 12 19 22 31 7 1 16 30 32 26 20 5 3 27 18 23 8 4 29 6 13 24 14 15 21
  16 10 9 27 8 1 24 7 11 18 21 30 6 0 23 29 32 25 19 4 2 26 17 22 15 3 28 5 12 31 13 14 20
  23 9 8 26 15 0 31 6 10 17 20 29 5 7 22 28 32 24 18 3 1 25 16 21 14 2 27 4 11 30 12 13 19
  22 8 15 25 14 7 30 5 9 16 19 28 4 6 21 27 32 31 17 2 0 24 23 20 13 1 26 3 10 29 11 12 18
  21 15 14 24 13 6 29 4 8 23 18 27 3 5 20 26 32 30 16 1 7 31 22 19 12 0 25 2 9 28 10 11 17
  20 14 13 31 12 5 28 3 15 22 17 26 2 4 19 25 32 29 23 0 6 30 21 18 11 7 24 1 8 27 9 10 16
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 64. -/
def packed_8_33 : List Nat :=
  [145268945501079552730456837590614306263225279348876970083155,
    138904467241305523205984176748084735215174473334011995665170,
    133312366687359852059128379241038994558756960547862723207889,
    126935819978433629671268841278128083686891685813795446100624,
    120559081707564620641340420276853494415979006072535353164375,
    114182343436695611654968142282023845257829977700636444389910,
    107805605165826602625730919838557409822975782516101967045589,
    101428866894969011577344149112479713689380876023172677030804]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_33 : List (List Nat) := unpackRows 64 33 packed_8_33

theorem check_8_33 : check 8 33 rows_8_33 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_33 : IsFlorentine 33 rows_8_33 := (check_correct check_8_33).2

/-- **F(33) ≥ 8.** -/
theorem florentine_8_33 : HasFlorentine 8 33 := hasFlorentine_of_check rows_8_33 check_8_33

end Florentinos
