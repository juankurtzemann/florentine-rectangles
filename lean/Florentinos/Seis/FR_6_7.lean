-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_7.txt. No editar a mano.
import Florentinos.Check

/-!
# F(7) ≥ 6

Certificado `FR_6_7.txt` (6 filas, 7 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=7 6 filas, metodo=clasico (tabla de multiplicar modulo 7) (seis/campania.py)

Cada fila va empaquetada en un natural en base 8 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_7`), no el archivo. Filas:

```
  0 1 2 3 4 5 6
  0 2 4 6 1 3 5
  0 3 6 2 5 1 4
  0 4 1 5 2 6 3
  0 5 3 1 6 4 2
  0 6 5 4 3 2 1
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 8. -/
def packed_6_7 : List Nat :=
  [1754760,
    1416464,
    1103256,
    993888,
    680680,
    342384]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_7 : List (List Nat) := unpackRows 8 7 packed_6_7

theorem check_6_7 : check 6 7 rows_6_7 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_7 : IsFlorentine 7 rows_6_7 := (check_correct check_6_7).2

/-- **F(7) ≥ 6.** -/
theorem florentine_6_7 : HasFlorentine 6 7 := hasFlorentine_of_check rows_6_7 check_6_7

end Florentinos.Seis
