-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_25.txt. No editar a mano.
import Florentinos.Check

/-!
# F(25) ≥ 4

Certificado `FR_4_25.txt` (4 filas, 25 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_25`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24
  0 2 4 6 8 10 12 14 16 18 20 22 24 1 3 5 7 9 11 13 15 17 19 21 23
  0 3 6 9 12 15 18 21 24 2 5 8 11 14 17 20 23 1 4 7 10 13 16 19 22
  0 4 8 12 16 20 24 3 7 11 15 19 23 2 6 10 14 18 22 1 5 9 13 17 21
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 32. -/
def packed_4_25 : List Nat :=
  [32886290143373735477794918486186756128,
    31469922331007706523308919406605832256,
    30053554518672875594984796958576908384,
    28637186738222488278324979744454877312]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_25 : List (List Nat) := unpackRows 32 25 packed_4_25

theorem check_4_25 : check 4 25 rows_4_25 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_25 : IsFlorentine 25 rows_4_25 := (check_correct check_4_25).2

/-- **F(25) ≥ 4.** -/
theorem florentine_4_25 : HasFlorentine 4 25 := hasFlorentine_of_check rows_4_25 check_4_25

end Florentinos
