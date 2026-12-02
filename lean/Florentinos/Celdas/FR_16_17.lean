-- GENERADO POR gen.py desde florentinos/certificados/FR_16_17.txt. No editar a mano.
import Florentinos.Check

/-!
# F(17) ≥ 16

Certificado `FR_16_17.txt` (16 filas, 17 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: clásico p=17: filas a*j mod p, j=0..p-1

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_16_17`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
  0 2 4 6 8 10 12 14 16 1 3 5 7 9 11 13 15
  0 3 6 9 12 15 1 4 7 10 13 16 2 5 8 11 14
  0 4 8 12 16 3 7 11 15 2 6 10 14 1 5 9 13
  0 5 10 15 3 8 13 1 6 11 16 4 9 14 2 7 12
  0 6 12 1 7 13 2 8 14 3 9 15 4 10 16 5 11
  0 7 14 4 11 1 8 15 5 12 2 9 16 6 13 3 10
  0 8 16 7 15 6 14 5 13 4 12 3 11 2 10 1 9
  0 9 1 10 2 11 3 12 4 13 5 14 6 15 7 16 8
  0 10 3 13 6 16 9 2 12 5 15 8 1 11 4 14 7
  0 11 5 16 10 4 15 9 3 14 8 2 13 7 1 12 6
  0 12 7 2 14 9 4 16 11 6 1 13 8 3 15 10 5
  0 13 9 5 1 14 10 6 2 15 11 7 3 16 12 8 4
  0 14 11 8 5 2 16 13 10 7 4 1 15 12 9 6 3
  0 15 13 11 9 7 5 3 1 16 14 12 10 8 6 4 2
  0 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1
```
-/

namespace Florentinos

/-- Las 16 filas del certificado, empaquetadas en base 32. -/
def packed_16_17 : List Nat :=
  [19926519232773908561233952,
    18638340211684586905866304,
    17350161822803953247885408,
    16062002401380209338491008,
    14774450589308550718662816,
    13506342238260956123672768,
    12218182817416654842116320,
    10930003815467047487521024,
    10284694438415477384742176,
    8996515436465870030146880,
    7708356015621568748590432,
    6440247664573974153600384,
    5152695852502315533772192,
    3864536431078571624377792,
    2576358042197937966396896,
    1288179021108616311029248]

/-- Las 16 filas del certificado. -/
noncomputable def rows_16_17 : List (List Nat) := unpackRows 32 17 packed_16_17

theorem check_16_17 : check 16 17 rows_16_17 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_16_17 : IsFlorentine 17 rows_16_17 := (check_correct check_16_17).2

/-- **F(17) ≥ 16.** -/
theorem florentine_16_17 : HasFlorentine 16 17 := hasFlorentine_of_check rows_16_17 check_16_17

end Florentinos
