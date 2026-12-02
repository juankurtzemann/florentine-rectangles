-- GENERADO POR gen.py desde florentinos/certificados/FR_4_4.txt. No editar a mano.
import Florentinos.Check

/-!
# F(4) ≥ 4

Certificado `FR_4_4.txt` (4 filas, 4 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: clásico p=5: filas a*j mod p, j=1..p-1, símbolo x -> x-1

Cada fila va empaquetada en un natural en base 4 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_4`), no el archivo. Filas:

```
  0 1 2 3
  1 3 0 2
  2 0 3 1
  3 2 1 0
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 4. -/
def packed_4_4 : List Nat :=
  [228,
    141,
    114,
    27]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_4 : List (List Nat) := unpackRows 4 4 packed_4_4

theorem check_4_4 : check 4 4 rows_4_4 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_4 : IsFlorentine 4 rows_4_4 := (check_correct check_4_4).2

/-- **F(4) ≥ 4.** -/
theorem florentine_4_4 : HasFlorentine 4 4 := hasFlorentine_of_check rows_4_4 check_4_4

end Florentinos
