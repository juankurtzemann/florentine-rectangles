-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_13.txt. No editar a mano.
import Florentinos.Check

/-!
# F(13) ≥ 6

Certificado `FR_6_13.txt` (6 filas, 13 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=13 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_13`), no el archivo. Filas:

```
  0 10 2 4 9 11 6 7 1 5 8 3 12
  12 3 8 5 1 7 6 11 9 4 2 10 0
  2 9 1 3 11 10 8 6 0 4 7 5 12
  12 5 7 4 0 6 8 10 11 3 1 9 2
  1 11 0 5 10 9 7 8 2 3 6 4 12
  12 4 6 3 2 8 7 9 10 5 0 11 1
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 16. -/
def packed_6_13 : List Nat :=
  [3439622255887008,
    178437477193788,
    3473633866101138,
    722635367401308,
    3454882557874353,
    475378112149068]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_13 : List (List Nat) := unpackRows 16 13 packed_6_13

theorem check_6_13 : check 6 13 rows_6_13 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_13 : IsFlorentine 13 rows_6_13 := (check_correct check_6_13).2

/-- **F(13) ≥ 6.** -/
theorem florentine_6_13 : HasFlorentine 6 13 := hasFlorentine_of_check rows_6_13 check_6_13

end Florentinos.Seis
