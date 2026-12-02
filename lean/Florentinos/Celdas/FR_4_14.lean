-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_14.txt. No editar a mano.
import Florentinos.Check

/-!
# F(14) ≥ 4

Certificado `FR_4_14.txt` (4 filas, 14 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_14`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13
  13 12 11 10 9 8 7 6 5 4 3 2 1 0
  8 0 7 1 13 2 9 3 10 4 11 5 12 6
  6 12 5 11 4 10 3 9 2 13 1 7 0 8
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 16. -/
def packed_4_14 : List Nat :=
  [62129658859368976,
    320255973501901,
    30499671829714696,
    36153946253080006]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_14 : List (List Nat) := unpackRows 16 14 packed_4_14

theorem check_4_14 : check 4 14 rows_4_14 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_14 : IsFlorentine 14 rows_4_14 := (check_correct check_4_14).2

/-- **F(14) ≥ 4.** -/
theorem florentine_4_14 : HasFlorentine 4 14 := hasFlorentine_of_check rows_4_14 check_4_14

end Florentinos
