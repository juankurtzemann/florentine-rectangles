-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_27.txt. No editar a mano.
import Florentinos.Check

/-!
# F(27) ≥ 4

Certificado `FR_4_27.txt` (4 filas, 27 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_27`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26
  26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  25 12 26 0 13 1 14 2 15 3 16 4 17 5 18 6 19 7 20 8 21 9 22 10 23 11 24
  24 11 23 10 22 9 21 8 20 7 19 6 18 5 17 4 16 3 15 2 14 1 13 0 26 12 25
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 32. -/
def packed_4_27 : List Nat :=
  [36485634846548906633991799739614356408352,
    45323769995712927495641987254179324730,
    33166012056256841611053415400421888911769,
    34573237103740312537102951576341368364408]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_27 : List (List Nat) := unpackRows 32 27 packed_4_27

theorem check_4_27 : check 4 27 rows_4_27 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_27 : IsFlorentine 27 rows_4_27 := (check_correct check_4_27).2

/-- **F(27) ≥ 4.** -/
theorem florentine_4_27 : HasFlorentine 4 27 := hasFlorentine_of_check rows_4_27 check_4_27

end Florentinos
