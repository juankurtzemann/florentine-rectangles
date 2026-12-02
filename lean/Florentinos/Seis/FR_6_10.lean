-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_10.txt. No editar a mano.
import Florentinos.Check

/-!
# F(10) ≥ 6

Certificado `FR_6_10.txt` (6 filas, 10 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=10 6 filas, metodo=clasico (tabla de multiplicar modulo 11, sin el cero) (seis/campania.py)

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_10`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9
  1 3 5 7 9 0 2 4 6 8
  2 5 8 0 3 6 9 1 4 7
  3 7 0 4 8 1 5 9 2 6
  4 9 3 8 2 7 1 6 0 5
  5 0 6 1 7 2 8 3 9 4
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 16. -/
def packed_6_10 : List Nat :=
  [654820258320,
    576633533745,
    498642126930,
    423408189555,
    345232278420,
    314474698245]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_10 : List (List Nat) := unpackRows 16 10 packed_6_10

theorem check_6_10 : check 6 10 rows_6_10 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_10 : IsFlorentine 10 rows_6_10 := (check_correct check_6_10).2

/-- **F(10) ≥ 6.** -/
theorem florentine_6_10 : HasFlorentine 6 10 := hasFlorentine_of_check rows_6_10 check_6_10

end Florentinos.Seis
