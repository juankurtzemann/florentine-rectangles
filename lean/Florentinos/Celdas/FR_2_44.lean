-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_44.txt. No editar a mano.
import Florentinos.Check

/-!
# F(44) ≥ 2

Certificado `FR_2_44.txt` (2 filas, 44 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_44`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 64. -/
def packed_2_44 : List Nat :=
  [20224901556964217144116840064324231479834646089565631075642703753670385814216768,
    19746912746164471982660607507412580514288528624058369490225778990709301483163841]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_44 : List (List Nat) := unpackRows 64 44 packed_2_44

theorem check_2_44 : check 2 44 rows_2_44 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_44 : IsFlorentine 44 rows_2_44 := (check_correct check_2_44).2

/-- **F(44) ≥ 2.** -/
theorem florentine_2_44 : HasFlorentine 2 44 := hasFlorentine_of_check rows_2_44 check_2_44

end Florentinos
