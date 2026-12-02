-- GENERADO POR gen.py desde florentinos/certificados/FR_1_1.txt. No editar a mano.
import Florentinos.Check

/-!
# F(1) ≥ 1

Certificado `FR_1_1.txt` (1 filas, 1 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: fila identidad y su reversa (trivial)

Cada fila va empaquetada en un natural en base 2 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_1_1`), no el archivo. Filas:

```
  0
```
-/

namespace Florentinos

/-- Las 1 filas del certificado, empaquetadas en base 2. -/
def packed_1_1 : List Nat :=
  [0]

/-- Las 1 filas del certificado. -/
noncomputable def rows_1_1 : List (List Nat) := unpackRows 2 1 packed_1_1

theorem check_1_1 : check 1 1 rows_1_1 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_1_1 : IsFlorentine 1 rows_1_1 := (check_correct check_1_1).2

/-- **F(1) ≥ 1.** -/
theorem florentine_1_1 : HasFlorentine 1 1 := hasFlorentine_of_check rows_1_1 check_1_1

end Florentinos
