-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_38.txt. No editar a mano.
import Florentinos.Check

/-!
# F(38) ≥ 4

Certificado `FR_4_38.txt` (4 filas, 38 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_38`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37
  37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  20 0 19 1 37 2 21 3 22 4 23 5 24 6 25 7 26 8 27 9 28 10 29 11 30 12 31 13 32 14 33 15 34 16 35 17 36 18
  18 36 17 35 16 34 15 33 14 32 13 31 12 30 11 29 10 28 9 27 8 26 7 25 6 24 5 23 4 22 3 21 2 37 1 19 0 20
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_38 : List Nat :=
  [253229229466207067660666747907304568282487463863016513503538067546176,
    108682072732277711442346243737040587245702774190135842705381144869,
    125139882607720934730454152615558902634309734287882105778443993296916,
    134831038512146922818829306776897857025703790505978995294782083635474]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_38 : List (List Nat) := unpackRows 64 38 packed_4_38

theorem check_4_38 : check 4 38 rows_4_38 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_38 : IsFlorentine 38 rows_4_38 := (check_correct check_4_38).2

/-- **F(38) ≥ 4.** -/
theorem florentine_4_38 : HasFlorentine 4 38 := hasFlorentine_of_check rows_4_38 check_4_38

end Florentinos
