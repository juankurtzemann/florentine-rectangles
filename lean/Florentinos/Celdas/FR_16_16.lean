-- GENERADO POR gen.py desde florentinos/certificados/FR_16_16.txt. No editar a mano.
import Florentinos.Check

/-!
# F(16) ≥ 16

Certificado `FR_16_16.txt` (16 filas, 16 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: clásico p=17: filas a*j mod p, j=1..p-1, símbolo x -> x-1

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_16_16`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
  1 3 5 7 9 11 13 15 0 2 4 6 8 10 12 14
  2 5 8 11 14 0 3 6 9 12 15 1 4 7 10 13
  3 7 11 15 2 6 10 14 1 5 9 13 0 4 8 12
  4 9 14 2 7 12 0 5 10 15 3 8 13 1 6 11
  5 11 0 6 12 1 7 13 2 8 14 3 9 15 4 10
  6 13 3 10 0 7 14 4 11 1 8 15 5 12 2 9
  7 15 6 14 5 13 4 12 3 11 2 10 1 9 0 8
  8 0 9 1 10 2 11 3 12 4 13 5 14 6 15 7
  9 2 12 5 15 8 1 11 4 14 7 0 10 3 13 6
  10 4 15 9 3 14 8 2 13 7 1 12 6 0 11 5
  11 6 1 13 8 3 15 10 5 0 12 7 2 14 9 4
  12 8 4 0 13 9 5 1 14 10 6 2 15 11 7 3
  13 10 7 4 1 15 12 9 6 3 0 14 11 8 5 2
  14 12 10 8 6 4 2 0 15 13 11 9 7 5 3 1
  15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
```
-/

namespace Florentinos

/-- Las 16 filas del certificado, empaquetadas en base 16. -/
def packed_16_16 : List Nat :=
  [18364758544493064720,
    17052990081896903985,
    15741241547377522770,
    14429772151943002995,
    13122790000347786900,
    11887601423096766645,
    10576132096113288150,
    9264364801463019255,
    9182379272246532360,
    7870611977596263465,
    6559142650612784970,
    5323954073361764715,
    4016971921766548620,
    2705502526332028845,
    1393753991812647630,
    81985529216486895]

/-- Las 16 filas del certificado. -/
noncomputable def rows_16_16 : List (List Nat) := unpackRows 16 16 packed_16_16

theorem check_16_16 : check 16 16 rows_16_16 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_16_16 : IsFlorentine 16 rows_16_16 := (check_correct check_16_16).2

/-- **F(16) ≥ 16.** -/
theorem florentine_16_16 : HasFlorentine 16 16 := hasFlorentine_of_check rows_16_16 check_16_16

end Florentinos
