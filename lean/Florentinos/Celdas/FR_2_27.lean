-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_27.txt. No editar a mano.
import Florentinos.Check

/-!
# F(27) ≥ 2

Certificado `FR_2_27.txt` (2 filas, 27 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_27`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 1 3 5 7 9 11 13 15 17 19 21 23 25
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 32. -/
def packed_2_27 : List Nat :=
  [36485634846548906633991799739614356408352,
    35035274206686092955159513365524814958656]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_27 : List (List Nat) := unpackRows 32 27 packed_2_27

theorem check_2_27 : check 2 27 rows_2_27 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_27 : IsFlorentine 27 rows_2_27 := (check_correct check_2_27).2

/-- **F(27) ≥ 2.** -/
theorem florentine_2_27 : HasFlorentine 2 27 := hasFlorentine_of_check rows_2_27 check_2_27

end Florentinos
