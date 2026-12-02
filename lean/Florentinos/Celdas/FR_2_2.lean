-- GENERADO POR gen.py desde florentinos/certificados/FR_2_2.txt. No editar a mano.
import Florentinos.Check

/-!
# F(2) ≥ 2

Certificado `FR_2_2.txt` (2 filas, 2 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: fila identidad y su reversa (trivial)

Cada fila va empaquetada en un natural en base 2 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_2`), no el archivo. Filas:

```
  0 1
  1 0
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 2. -/
def packed_2_2 : List Nat :=
  [2,
    1]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_2 : List (List Nat) := unpackRows 2 2 packed_2_2

theorem check_2_2 : check 2 2 rows_2_2 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_2 : IsFlorentine 2 rows_2_2 := (check_correct check_2_2).2

/-- **F(2) ≥ 2.** -/
theorem florentine_2_2 : HasFlorentine 2 2 := hasFlorentine_of_check rows_2_2 check_2_2

end Florentinos
