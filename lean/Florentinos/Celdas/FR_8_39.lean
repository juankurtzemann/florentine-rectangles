-- GENERADO POR gen.py desde florentinos/certificados/FR_8_39.txt. No editar a mano.
import Florentinos.Check

/-!
# F(39) ≥ 8

Certificado `FR_8_39.txt` (8 filas, 39 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=39 estructura=G:2:4:0:0,0-1,+;1,0-1,+;2,0-1,+;3,0-1,+ (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_39`), no el archivo. Filas:

```
  35 36 29 4 23 18 2 14 7 0 30 8 12 17 33 11 20 24 26 38 27 25 21 10 32 16 13 9 31 1 6 15 3 19 22 5 28 37 34
  34 37 28 5 22 19 3 15 6 1 31 9 13 16 32 10 21 25 27 38 26 24 20 11 33 17 12 8 30 0 7 14 2 18 23 4 29 36 35
  25 6 31 27 32 11 17 8 29 3 14 20 4 12 35 37 22 18 1 38 0 19 23 36 34 13 5 21 15 2 28 9 16 10 33 26 30 7 24
  24 7 30 26 33 10 16 9 28 2 15 21 5 13 34 36 23 19 0 38 1 18 22 37 35 12 4 20 14 3 29 8 17 11 32 27 31 6 25
  20 23 9 24 34 14 12 27 16 37 4 19 28 32 30 6 2 0 10 38 11 1 3 7 31 33 29 18 5 36 17 26 13 15 35 25 8 22 21
  21 22 8 25 35 15 13 26 17 36 5 18 29 33 31 7 3 1 11 38 10 0 2 6 30 32 28 19 4 37 16 27 12 14 34 24 9 23 20
  6 26 36 12 21 1 23 30 33 18 11 28 16 3 25 34 9 14 4 38 5 15 8 35 24 2 17 29 10 19 32 31 22 0 20 13 37 27 7
  7 27 37 13 20 0 22 31 32 19 10 29 17 2 24 35 8 15 5 38 4 14 9 34 25 3 16 28 11 18 33 30 23 1 21 12 36 26 6
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 64. -/
def packed_8_39 : List Nat :=
  [14918548038586056694548240769138046450277723938967030188814788166015267,
    15343270890683691031094214482144572114398948921882344547853916662253922,
    10403002431303898155843939825273298121301846783431743317198285034090905,
    10827728523804652992005060327737698639809412030196177667049605321843160,
    9207706328774726740100801831954196702374888539156212644534734630720980,
    8783190809435291649167399619736870147693647350470684841243476937180565,
    3205412127436480638141008128879702502415942383193823036381023211505286,
    2767206062417980613232798859972298311540656300053965619306258702423751]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_39 : List (List Nat) := unpackRows 64 39 packed_8_39

theorem check_8_39 : check 8 39 rows_8_39 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_39 : IsFlorentine 39 rows_8_39 := (check_correct check_8_39).2

/-- **F(39) ≥ 8.** -/
theorem florentine_8_39 : HasFlorentine 8 39 := hasFlorentine_of_check rows_8_39 check_8_39

end Florentinos
