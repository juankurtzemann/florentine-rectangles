-- GENERADO POR gen.py desde florentinos/certificados/FR_4_5.txt. No editar a mano.
import Florentinos.Check

/-!
# F(5) ≥ 4

Certificado `FR_4_5.txt` (4 filas, 5 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: clásico p=5: filas a*j mod p, j=0..p-1

Cada fila va empaquetada en un natural en base 8 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_5`), no el archivo. Filas:

```
  0 1 2 3 4
  0 2 4 1 3
  0 3 1 4 2
  0 4 3 2 1
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 8. -/
def packed_4_5 : List Nat :=
  [18056,
    13072,
    10328,
    5344]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_5 : List (List Nat) := unpackRows 8 5 packed_4_5

theorem check_4_5 : check 4 5 rows_4_5 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_5 : IsFlorentine 5 rows_4_5 := (check_correct check_4_5).2

/-- **F(5) ≥ 4.** -/
theorem florentine_4_5 : HasFlorentine 4 5 := hasFlorentine_of_check rows_4_5 check_4_5

end Florentinos
