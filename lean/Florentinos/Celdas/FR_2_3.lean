-- GENERADO POR gen.py desde florentinos/certificados/FR_2_3.txt. No editar a mano.
import Florentinos.Check

/-!
# F(3) ≥ 2

Certificado `FR_2_3.txt` (2 filas, 3 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: fila identidad y su reversa (trivial)

Cada fila va empaquetada en un natural en base 4 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_3`), no el archivo. Filas:

```
  0 1 2
  2 1 0
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 4. -/
def packed_2_3 : List Nat :=
  [36,
    6]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_3 : List (List Nat) := unpackRows 4 3 packed_2_3

theorem check_2_3 : check 2 3 rows_2_3 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_3 : IsFlorentine 3 rows_2_3 := (check_correct check_2_3).2

/-- **F(3) ≥ 2.** -/
theorem florentine_2_3 : HasFlorentine 2 3 := hasFlorentine_of_check rows_2_3 check_2_3

end Florentinos
