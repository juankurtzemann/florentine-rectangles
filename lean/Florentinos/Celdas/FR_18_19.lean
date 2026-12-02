-- GENERADO POR gen.py desde florentinos/certificados/FR_18_19.txt. No editar a mano.
import Florentinos.Check

/-!
# F(19) ≥ 18

Certificado `FR_18_19.txt` (18 filas, 19 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: clásico p=19: filas a*j mod p, j=0..p-1

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_18_19`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18
  0 2 4 6 8 10 12 14 16 18 1 3 5 7 9 11 13 15 17
  0 3 6 9 12 15 18 2 5 8 11 14 17 1 4 7 10 13 16
  0 4 8 12 16 1 5 9 13 17 2 6 10 14 18 3 7 11 15
  0 5 10 15 1 6 11 16 2 7 12 17 3 8 13 18 4 9 14
  0 6 12 18 5 11 17 4 10 16 3 9 15 2 8 14 1 7 13
  0 7 14 2 9 16 4 11 18 6 13 1 8 15 3 10 17 5 12
  0 8 16 5 13 2 10 18 7 15 4 12 1 9 17 6 14 3 11
  0 9 18 8 17 7 16 6 15 5 14 4 13 3 12 2 11 1 10
  0 10 1 11 2 12 3 13 4 14 5 15 6 16 7 17 8 18 9
  0 11 3 14 6 17 9 1 12 4 15 7 18 10 2 13 5 16 8
  0 12 5 17 10 3 15 8 1 13 6 18 11 4 16 9 2 14 7
  0 13 7 1 14 8 2 15 9 3 16 10 4 17 11 5 18 12 6
  0 14 9 4 18 13 8 3 17 12 7 2 16 11 6 1 15 10 5
  0 15 11 7 3 18 14 10 6 2 17 13 9 5 1 16 12 8 4
  0 16 13 10 7 4 1 17 14 11 8 5 2 18 15 12 9 6 3
  0 17 15 13 11 9 7 5 3 1 18 16 14 12 10 8 6 4 2
  0 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1
```
-/

namespace Florentinos

/-- Las 18 filas del certificado, empaquetadas en base 32. -/
def packed_18_19 : List Nat :=
  [22960502872239977127785629728,
    21641407554625444092976500800,
    20322312259621668840662145120,
    19003240074224204216592113792,
    17684862557020317215635253408,
    16365767261311292115521188032,
    15069642235266435410753042656,
    13750569349577222258760532224,
    12431474053888920753806788896,
    11848124135966279476472808768,
    10529028840277977971519065440,
    9209955954588764819526555008,
    7913830928543908114758409632,
    6594735632834883014644344256,
    5276358115630996013687483872,
    3957285930233531389617452544,
    2638190635229756137303096864,
    1319095317615223102493967936]

/-- Las 18 filas del certificado. -/
noncomputable def rows_18_19 : List (List Nat) := unpackRows 32 19 packed_18_19

theorem check_18_19 : check 18 19 rows_18_19 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_18_19 : IsFlorentine 19 rows_18_19 := (check_correct check_18_19).2

/-- **F(19) ≥ 18.** -/
theorem florentine_18_19 : HasFlorentine 18 19 := hasFlorentine_of_check rows_18_19 check_18_19

end Florentinos
