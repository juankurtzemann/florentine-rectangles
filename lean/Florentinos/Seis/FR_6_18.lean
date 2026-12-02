-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_18.txt. No editar a mano.
import Florentinos.Check

/-!
# F(18) ≥ 6

Certificado `FR_6_18.txt` (6 filas, 18 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=18 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_18`), no el archivo. Filas:

```
  7 4 11 15 3 16 8 12 17 2 9 14 13 5 10 6 0 1
  1 0 6 10 5 13 14 9 2 17 12 8 16 3 15 11 4 7
  6 3 10 17 5 15 7 14 16 1 11 13 12 4 9 8 2 0
  0 2 8 9 4 12 13 11 1 16 14 7 15 5 17 10 3 6
  8 5 9 16 4 17 6 13 15 0 10 12 14 3 11 7 1 2
  2 1 7 11 3 14 12 10 0 15 13 6 17 4 16 9 5 8
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_18 : List Nat :=
  [38924305705099086974659719,
    276068493426489090842630145,
    2730870308542543144986726,
    236138596230826382491689024,
    78857744570806504429986984,
    315888706177072079066995746]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_18 : List (List Nat) := unpackRows 32 18 packed_6_18

theorem check_6_18 : check 6 18 rows_6_18 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_18 : IsFlorentine 18 rows_6_18 := (check_correct check_6_18).2

/-- **F(18) ≥ 6.** -/
theorem florentine_6_18 : HasFlorentine 6 18 := hasFlorentine_of_check rows_6_18 check_6_18

end Florentinos.Seis
