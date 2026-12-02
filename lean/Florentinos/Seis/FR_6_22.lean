-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_22.txt. No editar a mano.
import Florentinos.Check

/-!
# F(22) ≥ 6

Certificado `FR_6_22.txt` (6 filas, 22 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=22 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_22`), no el archivo. Filas:

```
  4 13 6 12 20 16 18 21 14 2 8 15 10 3 17 11 9 0 19 7 5 1
  1 5 7 19 0 9 11 17 3 10 15 8 2 14 21 18 16 20 12 6 13 4
  3 12 8 14 19 15 20 21 13 1 7 17 9 5 16 10 11 2 18 6 4 0
  0 4 6 18 2 11 10 16 5 9 17 7 1 13 21 20 15 19 14 8 12 3
  5 14 7 13 18 17 19 21 12 0 6 16 11 4 15 9 10 1 20 8 3 2
  2 3 8 20 1 10 9 15 4 11 16 6 0 12 21 19 17 18 13 7 14 5
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_22 : List Nat :=
  [47203902954084279043712061151652,
    178992068160864548103834049289377,
    5330660875473567277302733545859,
    137241262576893549176067799455872,
    85274312798898659067181016718789,
    220865313865068668328830949793890]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_22 : List (List Nat) := unpackRows 32 22 packed_6_22

theorem check_6_22 : check 6 22 rows_6_22 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_22 : IsFlorentine 22 rows_6_22 := (check_correct check_6_22).2

/-- **F(22) ≥ 6.** -/
theorem florentine_6_22 : HasFlorentine 6 22 := hasFlorentine_of_check rows_6_22 check_6_22

end Florentinos.Seis
