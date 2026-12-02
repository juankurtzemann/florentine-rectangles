-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_19.txt. No editar a mano.
import Florentinos.Check

/-!
# F(19) ≥ 6

Certificado `FR_6_19.txt` (6 filas, 19 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=19 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_19`), no el archivo. Filas:

```
  14 1 3 13 7 12 18 17 0 4 6 5 10 11 8 16 15 9 2
  2 9 15 16 8 11 10 5 6 4 0 17 18 12 7 13 3 1 14
  13 0 5 12 6 14 18 16 2 3 8 4 9 10 7 15 17 11 1
  1 11 17 15 7 10 9 4 8 3 2 16 18 14 6 12 5 0 13
  12 2 4 14 8 13 18 15 1 5 7 3 11 9 6 17 16 10 0
  0 10 16 17 6 9 11 3 7 5 1 15 18 13 8 14 4 2 12
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_19 : List Nat :=
  [2842798927101391637168163886,
    17373972808024481253430934818,
    1684608994306873544352863245,
    16099726108380344705533592929,
    406848745621585103310753868,
    14938026277847079810427830592]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_19 : List (List Nat) := unpackRows 32 19 packed_6_19

theorem check_6_19 : check 6 19 rows_6_19 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_19 : IsFlorentine 19 rows_6_19 := (check_correct check_6_19).2

/-- **F(19) ≥ 6.** -/
theorem florentine_6_19 : HasFlorentine 6 19 := hasFlorentine_of_check rows_6_19 check_6_19

end Florentinos.Seis
