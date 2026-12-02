-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_14.txt. No editar a mano.
import Florentinos.Check

/-!
# F(14) ≥ 6

Certificado `FR_6_14.txt` (6 filas, 14 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=14 6 filas, metodo=previo (6 filas de certificados/FR_7_14.txt) (seis/campania.py)

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_14`), no el archivo. Filas:

```
  2 8 11 1 6 13 4 12 5 7 9 3 0 10
  1 7 10 0 5 12 3 11 4 13 8 2 6 9
  0 13 9 6 4 11 2 10 3 12 7 1 5 8
  6 12 8 5 3 10 1 9 2 11 13 0 4 7
  5 11 7 4 2 9 0 8 1 10 12 6 3 13
  4 10 13 3 1 8 6 7 0 9 11 5 2 12
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 16. -/
def packed_6_14 : List Nat :=
  [45099174250027906,
    42266140520811121,
    37462300918311376,
    32666157897177286,
    59510660988553141,
    54706821503466916]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_14 : List (List Nat) := unpackRows 16 14 packed_6_14

theorem check_6_14 : check 6 14 rows_6_14 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_14 : IsFlorentine 14 rows_6_14 := (check_correct check_6_14).2

/-- **F(14) ≥ 6.** -/
theorem florentine_6_14 : HasFlorentine 6 14 := hasFlorentine_of_check rows_6_14 check_6_14

end Florentinos.Seis
