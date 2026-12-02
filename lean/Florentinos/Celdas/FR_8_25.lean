-- GENERADO POR gen.py desde florentinos/certificados/FR_8_25.txt. No editar a mano.
import Florentinos.Check

/-!
# F(25) ≥ 8

Certificado `FR_8_25.txt` (8 filas, 25 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=25 estructura=S1:8 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_25`), no el archivo. Filas:

```
  17 13 20 3 4 0 6 18 15 10 16 9 14 23 7 11 24 19 5 12 1 22 21 2 8
  16 12 19 2 3 7 5 17 14 9 23 8 13 22 6 10 24 18 4 11 0 21 20 1 15
  23 11 18 1 2 6 4 16 13 8 22 15 12 21 5 9 24 17 3 10 7 20 19 0 14
  22 10 17 0 1 5 3 23 12 15 21 14 11 20 4 8 24 16 2 9 6 19 18 7 13
  21 9 16 7 0 4 2 22 11 14 20 13 10 19 3 15 24 23 1 8 5 18 17 6 12
  20 8 23 6 7 3 1 21 10 13 19 12 9 18 2 14 24 22 0 15 4 17 16 5 11
  19 15 22 5 6 2 0 20 9 12 18 11 8 17 1 13 24 21 7 14 3 16 23 4 10
  18 14 21 4 5 1 7 19 8 11 17 10 15 16 0 12 24 20 6 13 2 23 22 3 9
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 32. -/
def packed_8_25 : List Nat :=
  [10745054450519494069499765817962779057,
    20006772098570439400077494905388223888,
    18634675921546859573539202660825090423,
    17594876602264706889103701581409305942,
    16222770284346112477718215713087537461,
    14850664283030380882113831492931247380,
    13488942568422589198992200090442193395,
    12117160768747865982280620697566991826]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_25 : List (List Nat) := unpackRows 32 25 packed_8_25

theorem check_8_25 : check 8 25 rows_8_25 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_25 : IsFlorentine 25 rows_8_25 := (check_correct check_8_25).2

/-- **F(25) ≥ 8.** -/
theorem florentine_8_25 : HasFlorentine 8 25 := hasFlorentine_of_check rows_8_25 check_8_25

end Florentinos
