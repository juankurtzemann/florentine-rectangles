-- GENERADO POR gen.py desde florentinos/certificados/FR_10_10.txt. No editar a mano.
import Florentinos.Check

/-!
# F(10) ≥ 10

Certificado `FR_10_10.txt` (10 filas, 10 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: clásico p=11: filas a*j mod p, j=1..p-1, símbolo x -> x-1

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_10_10`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9
  1 3 5 7 9 0 2 4 6 8
  2 5 8 0 3 6 9 1 4 7
  3 7 0 4 8 1 5 9 2 6
  4 9 3 8 2 7 1 6 0 5
  5 0 6 1 7 2 8 3 9 4
  6 2 9 5 1 8 4 0 7 3
  7 4 1 9 6 3 0 8 5 2
  8 6 4 2 0 9 7 5 3 1
  9 8 7 6 5 4 3 2 1 0
```
-/

namespace Florentinos

/-- Las 10 filas del certificado, empaquetadas en base 16. -/
def packed_10_10 : List Nat :=
  [654820258320,
    576633533745,
    498642126930,
    423408189555,
    345232278420,
    314474698245,
    236298787110,
    161064849735,
    83073442920,
    4886718345]

/-- Las 10 filas del certificado. -/
noncomputable def rows_10_10 : List (List Nat) := unpackRows 16 10 packed_10_10

theorem check_10_10 : check 10 10 rows_10_10 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_10_10 : IsFlorentine 10 rows_10_10 := (check_correct check_10_10).2

/-- **F(10) ≥ 10.** -/
theorem florentine_10_10 : HasFlorentine 10 10 := hasFlorentine_of_check rows_10_10 check_10_10

end Florentinos
