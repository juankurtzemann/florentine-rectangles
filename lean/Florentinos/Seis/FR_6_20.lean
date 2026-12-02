-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_20.txt. No editar a mano.
import Florentinos.Check

/-!
# F(20) ≥ 6

Certificado `FR_6_20.txt` (6 filas, 20 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=20 6 filas, metodo=previo (6 filas de certificados/FR_6_20.txt) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_20`), no el archivo. Filas:

```
  0 6 14 1 8 9 12 17 13 15 5 3 7 2 19 18 11 4 16 10
  19 5 13 0 7 8 11 16 12 14 4 2 6 1 18 17 10 3 15 9
  18 4 12 19 6 7 10 15 11 13 3 1 5 0 17 16 9 2 14 8
  17 3 11 18 5 6 9 14 10 12 2 0 4 19 16 15 8 1 13 7
  16 2 10 17 4 5 8 13 9 11 1 19 3 18 15 14 7 0 12 6
  15 1 9 16 3 4 7 12 8 10 0 18 2 17 14 13 6 19 11 5
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_20 : List Nat :=
  [416116596422800218055336048832,
    375224641576728301878023042227,
    334332686730656385700710690962,
    293440732622454232471779748977,
    252548777777102892234846021712,
    212430535455584338729344967727]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_20 : List (List Nat) := unpackRows 32 20 packed_6_20

theorem check_6_20 : check 6 20 rows_6_20 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_20 : IsFlorentine 20 rows_6_20 := (check_correct check_6_20).2

/-- **F(20) ≥ 6.** -/
theorem florentine_6_20 : HasFlorentine 6 20 := hasFlorentine_of_check rows_6_20 check_6_20

end Florentinos.Seis
