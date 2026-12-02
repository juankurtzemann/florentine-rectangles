-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_16.txt. No editar a mano.
import Florentinos.Check

/-!
# F(16) ≥ 6

Certificado `FR_6_16.txt` (6 filas, 16 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=16 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_16`), no el archivo. Filas:

```
  9 1 7 0 15 5 4 10 6 11 13 14 8 3 2 12
  12 2 3 8 14 13 11 6 10 4 5 15 0 7 1 9
  11 0 6 2 15 4 3 9 8 10 12 13 7 5 1 14
  14 1 5 7 13 12 10 8 9 3 4 15 2 6 0 11
  10 2 8 1 15 3 5 11 7 9 14 12 6 4 0 13
  13 0 4 6 12 14 9 7 11 5 3 15 1 8 2 10
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 16. -/
def packed_6_16 : List Nat :=
  [13995197210751338265,
    10480146032877273900,
    16237689598091666955,
    12709989626371994910,
    15007909959234951210,
    11709908080353109005]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_16 : List (List Nat) := unpackRows 16 16 packed_6_16

theorem check_6_16 : check 6 16 rows_6_16 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_16 : IsFlorentine 16 rows_6_16 := (check_correct check_6_16).2

/-- **F(16) ≥ 6.** -/
theorem florentine_6_16 : HasFlorentine 6 16 := hasFlorentine_of_check rows_6_16 check_6_16

end Florentinos.Seis
