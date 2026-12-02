-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_35.txt. No editar a mano.
import Florentinos.Check

/-!
# F(35) ≥ 4

Certificado `FR_4_35.txt` (4 filas, 35 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_35`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33
  0 3 6 9 12 15 18 21 24 27 30 33 1 4 7 10 13 16 19 22 25 28 31 34 2 5 8 11 14 17 20 23 26 29 32
  0 4 8 12 16 20 24 28 32 1 5 9 13 17 21 25 29 33 2 6 10 14 18 22 26 30 34 3 7 11 15 19 23 27 31
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_35 : List Nat :=
  [887635489348627396385434371341720189258764799274752957276233792,
    861101780185473658240330307929537052723597688045729966036893824,
    834568071022319920107615547405065908429665903030909707636465856,
    808034361859169429731538472000183989448826805419087711446270208]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_35 : List (List Nat) := unpackRows 64 35 packed_4_35

theorem check_4_35 : check 4 35 rows_4_35 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_35 : IsFlorentine 35 rows_4_35 := (check_correct check_4_35).2

/-- **F(35) ≥ 4.** -/
theorem florentine_4_35 : HasFlorentine 4 35 := hasFlorentine_of_check rows_4_35 check_4_35

end Florentinos
