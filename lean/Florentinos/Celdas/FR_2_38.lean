-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_38.txt. No editar a mano.
import Florentinos.Check

/-!
# F(38) ≥ 2

Certificado `FR_2_38.txt` (2 filas, 38 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_38`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 64. -/
def packed_2_38 : List Nat :=
  [253229229466207067660666747907304568282487463863016513503538067546176,
    246273576811341294128356588308133983555878516972516233074479822819521]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_38 : List (List Nat) := unpackRows 64 38 packed_2_38

theorem check_2_38 : check 2 38 rows_2_38 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_38 : IsFlorentine 38 rows_2_38 := (check_correct check_2_38).2

/-- **F(38) ≥ 2.** -/
theorem florentine_2_38 : HasFlorentine 2 38 := hasFlorentine_of_check rows_2_38 check_2_38

end Florentinos
