-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_30.txt. No editar a mano.
import Florentinos.Check

/-!
# F(30) ≥ 6

Certificado `FR_6_30.txt` (6 filas, 30 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=30 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_30`), no el archivo. Filas:

```
  9 26 19 14 21 28 22 15 11 0 24 27 5 23 25 13 29 12 17 16 18 8 3 10 6 7 2 20 4 1
  1 4 20 2 7 6 10 3 8 18 16 17 12 29 13 25 23 5 27 24 0 11 15 22 28 21 14 19 26 9
  11 25 18 13 23 27 21 17 10 2 26 29 4 22 24 12 28 14 16 15 20 7 5 9 8 6 1 19 3 0
  0 3 19 1 6 8 9 5 7 20 15 16 14 28 12 24 22 4 29 26 2 10 17 21 27 23 13 18 25 11
  10 24 20 12 22 29 23 16 9 1 25 28 3 21 26 14 27 13 15 17 19 6 4 11 7 8 0 18 5 2
  2 5 18 0 8 7 11 4 6 19 17 15 13 27 14 26 21 3 28 25 1 9 16 23 29 22 12 20 24 10
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_30 : List Nat :=
  [51050827957011865534518587527205448630882121,
    438499678443422381208287544998439531060482177,
    5010583796788721147531794654109748080069419,
    526264029092586706107698255732233842999741536,
    96956324291394633181411267494595209573323530,
    480354453481978300983875456162776069902977186]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_30 : List (List Nat) := unpackRows 32 30 packed_6_30

theorem check_6_30 : check 6 30 rows_6_30 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_30 : IsFlorentine 30 rows_6_30 := (check_correct check_6_30).2

/-- **F(30) ≥ 6.** -/
theorem florentine_6_30 : HasFlorentine 6 30 := hasFlorentine_of_check rows_6_30 check_6_30

end Florentinos.Seis
