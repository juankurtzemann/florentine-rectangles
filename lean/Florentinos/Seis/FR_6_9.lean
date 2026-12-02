-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_9.txt. No editar a mano.
import Florentinos.Check

/-!
# F(9) ≥ 6

Certificado `FR_6_9.txt` (6 filas, 9 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=9 6 filas, metodo=previo (6 filas de certificados/FR_8_9.txt) (seis/campania.py)

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_9`), no el archivo. Filas:

```
  0 1 8 5 4 2 7 3 6
  7 0 8 4 3 1 6 2 5
  6 7 8 3 2 0 5 1 4
  5 6 8 2 1 7 4 0 3
  4 5 8 1 0 6 3 7 2
  3 4 8 0 7 5 2 6 1
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 16. -/
def packed_6_9 : List Nat :=
  [26694932496,
    22113634311,
    17532336246,
    12959426661,
    10525612116,
    5944838211]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_9 : List (List Nat) := unpackRows 16 9 packed_6_9

theorem check_6_9 : check 6 9 rows_6_9 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_9 : IsFlorentine 9 rows_6_9 := (check_correct check_6_9).2

/-- **F(9) ≥ 6.** -/
theorem florentine_6_9 : HasFlorentine 6 9 := hasFlorentine_of_check rows_6_9 check_6_9

end Florentinos.Seis
