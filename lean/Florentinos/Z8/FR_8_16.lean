-- GENERADO POR gen.py desde florentinos/madre/z8/FR_8_16.txt. No editar a mano.
import Florentinos.Check

/-!
# F(16) ≥ 8

Certificado `FR_8_16.txt` (8 filas, 16 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_16`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15
  1 3 5 7 9 11 13 15 0 2 4 6 8 10 12 14
  2 5 8 11 14 0 3 6 9 12 15 1 4 7 10 13
  3 7 11 15 2 6 10 14 1 5 9 13 0 4 8 12
  4 9 14 2 7 12 0 5 10 15 3 8 13 1 6 11
  5 11 0 6 12 1 7 13 2 8 14 3 9 15 4 10
  6 13 3 10 0 7 14 4 11 1 8 15 5 12 2 9
  7 15 6 14 5 13 4 12 3 11 2 10 1 9 0 8
```
-/

namespace Florentinos.Z8

/-- Las 8 filas del certificado, empaquetadas en base 16. -/
def packed_8_16 : List Nat :=
  [18364758544493064720,
    17052990081896903985,
    15741241547377522770,
    14429772151943002995,
    13122790000347786900,
    11887601423096766645,
    10576132096113288150,
    9264364801463019255]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_16 : List (List Nat) := unpackRows 16 16 packed_8_16

theorem check_8_16 : check 8 16 rows_8_16 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_16 : IsFlorentine 16 rows_8_16 := (check_correct check_8_16).2

/-- **F(16) ≥ 8.** -/
theorem florentine_8_16 : HasFlorentine 8 16 := hasFlorentine_of_check rows_8_16 check_8_16

end Florentinos.Z8
