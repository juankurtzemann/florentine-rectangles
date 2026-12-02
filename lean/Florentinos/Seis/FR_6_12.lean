-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_12.txt. No editar a mano.
import Florentinos.Check

/-!
# F(12) ≥ 6

Certificado `FR_6_12.txt` (6 filas, 12 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=12 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_12`), no el archivo. Filas:

```
  11 1 9 8 0 2 5 3 10 7 4 6
  6 4 7 10 3 5 2 0 8 9 1 11
  10 0 11 7 2 1 4 5 9 6 3 8
  8 3 6 9 5 4 1 2 7 11 0 10
  9 2 10 6 1 0 3 4 11 8 5 7
  7 5 8 11 4 3 0 1 6 10 2 9
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 16. -/
def packed_6_12 : List Nat :=
  [110476040112411,
    195266432182086,
    144488405302026,
    176708397667896,
    129240985070121,
    161241934116951]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_12 : List (List Nat) := unpackRows 16 12 packed_6_12

theorem check_6_12 : check 6 12 rows_6_12 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_12 : IsFlorentine 12 rows_6_12 := (check_correct check_6_12).2

/-- **F(12) ≥ 6.** -/
theorem florentine_6_12 : HasFlorentine 6 12 := hasFlorentine_of_check rows_6_12 check_6_12

end Florentinos.Seis
