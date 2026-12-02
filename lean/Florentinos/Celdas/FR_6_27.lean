-- GENERADO POR gen.py desde florentinos/certificados/FR_6_27.txt. No editar a mano.
import Florentinos.Check

/-!
# F(27) ≥ 6

Certificado `FR_6_27.txt` (6 filas, 27 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=27 estructura=S1pm:3 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_27`), no el archivo. Filas:

```
  23 7 26 12 19 18 10 5 9 15 22 1 6 2 13 11 21 24 25 16 4 8 14 17 3 20 0
  0 20 3 17 14 8 4 16 25 24 21 11 13 2 6 1 22 15 9 5 10 18 19 12 26 7 23
  22 6 25 14 18 20 9 4 11 17 21 0 8 1 12 10 23 26 24 15 3 7 13 16 5 19 2
  2 19 5 16 13 7 3 15 24 26 23 10 12 1 8 0 21 17 11 4 9 20 18 14 25 6 22
  21 8 24 13 20 19 11 3 10 16 23 2 7 0 14 9 22 25 26 17 5 6 12 15 4 18 1
  1 18 4 15 12 6 5 17 26 25 22 9 14 0 7 2 23 16 10 3 11 19 20 13 24 8 21
```
-/

namespace Florentinos

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_27 : List Nat :=
  [855418256956350648635604886797614999799,
    31638808622634135516834772559918327697024,
    3537757474127985889109510713933983868118,
    30233896489589927102781295721264717502050,
    2132720608186393004860436287005783417109,
    28956469405343777716138282397212093157953]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_27 : List (List Nat) := unpackRows 32 27 packed_6_27

theorem check_6_27 : check 6 27 rows_6_27 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_27 : IsFlorentine 27 rows_6_27 := (check_correct check_6_27).2

/-- **F(27) ≥ 6.** -/
theorem florentine_6_27 : HasFlorentine 6 27 := hasFlorentine_of_check rows_6_27 check_6_27

end Florentinos
