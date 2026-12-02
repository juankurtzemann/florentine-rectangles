-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_6.txt. No editar a mano.
import Florentinos.Check

/-!
# F(6) ≥ 6

Certificado `FR_6_6.txt` (6 filas, 6 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=6 6 filas, metodo=clasico (tabla de multiplicar modulo 7, sin el cero) (seis/campania.py)

Cada fila va empaquetada en un natural en base 8 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_6`), no el archivo. Filas:

```
  0 1 2 3 4 5
  1 3 5 0 2 4
  2 5 1 4 0 3
  3 0 4 1 5 2
  4 2 0 5 3 1
  5 4 3 2 1 0
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 8. -/
def packed_6_6 : List Nat :=
  [181896,
    139609,
    100458,
    86787,
    47636,
    5349]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_6 : List (List Nat) := unpackRows 8 6 packed_6_6

theorem check_6_6 : check 6 6 rows_6_6 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_6 : IsFlorentine 6 rows_6_6 := (check_correct check_6_6).2

/-- **F(6) ≥ 6.** -/
theorem florentine_6_6 : HasFlorentine 6 6 := hasFlorentine_of_check rows_6_6 check_6_6

end Florentinos.Seis
