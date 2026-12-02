-- GENERADO POR gen.py desde florentinos/madre/z8/FR_8_17.txt. No editar a mano.
import Florentinos.Check

/-!
# F(17) ≥ 8

Certificado `FR_8_17.txt` (8 filas, 17 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_17`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
  0 2 4 6 8 10 12 14 16 1 3 5 7 9 11 13 15
  0 3 6 9 12 15 1 4 7 10 13 16 2 5 8 11 14
  0 4 8 12 16 3 7 11 15 2 6 10 14 1 5 9 13
  0 5 10 15 3 8 13 1 6 11 16 4 9 14 2 7 12
  0 6 12 1 7 13 2 8 14 3 9 15 4 10 16 5 11
  0 7 14 4 11 1 8 15 5 12 2 9 16 6 13 3 10
  0 8 16 7 15 6 14 5 13 4 12 3 11 2 10 1 9
```
-/

namespace Florentinos.Z8

/-- Las 8 filas del certificado, empaquetadas en base 32. -/
def packed_8_17 : List Nat :=
  [19926519232773908561233952,
    18638340211684586905866304,
    17350161822803953247885408,
    16062002401380209338491008,
    14774450589308550718662816,
    13506342238260956123672768,
    12218182817416654842116320,
    10930003815467047487521024]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_17 : List (List Nat) := unpackRows 32 17 packed_8_17

theorem check_8_17 : check 8 17 rows_8_17 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_17 : IsFlorentine 17 rows_8_17 := (check_correct check_8_17).2

/-- **F(17) ≥ 8.** -/
theorem florentine_8_17 : HasFlorentine 8 17 := hasFlorentine_of_check rows_8_17 check_8_17

end Florentinos.Z8
