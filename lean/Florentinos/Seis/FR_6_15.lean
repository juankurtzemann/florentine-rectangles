-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_15.txt. No editar a mano.
import Florentinos.Check

/-!
# F(15) ≥ 6

Certificado `FR_6_15.txt` (6 filas, 15 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=15 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_15`), no el archivo. Filas:

```
  6 4 10 0 2 3 1 13 7 11 9 14 5 12 8
  8 12 5 14 9 11 7 13 1 3 2 0 10 4 6
  8 3 9 2 1 5 0 12 6 10 11 13 4 14 7
  7 14 4 13 11 10 6 12 0 5 1 2 9 3 8
  7 5 11 1 0 4 2 14 8 9 10 12 3 13 6
  6 13 3 12 10 9 8 14 2 4 0 1 11 5 7
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 16. -/
def packed_6_15 : List Nat :=
  [632168298413427270,
    453177125600093640,
    568820962193123640,
    592541456790181095,
    491959542293207895,
    530035260702507990]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_15 : List (List Nat) := unpackRows 16 15 packed_6_15

theorem check_6_15 : check 6 15 rows_6_15 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_15 : IsFlorentine 15 rows_6_15 := (check_correct check_6_15).2

/-- **F(15) ≥ 6.** -/
theorem florentine_6_15 : HasFlorentine 6 15 := hasFlorentine_of_check rows_6_15 check_6_15

end Florentinos.Seis
