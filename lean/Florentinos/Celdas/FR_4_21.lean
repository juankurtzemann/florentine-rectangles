-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_21.txt. No editar a mano.
import Florentinos.Check

/-!
# F(21) ≥ 4

Certificado `FR_4_21.txt` (4 filas, 21 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_21`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
  20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  19 9 20 0 10 1 11 2 12 3 13 4 14 5 15 6 16 7 17 8 18
  18 8 17 7 16 6 15 5 14 4 13 3 12 2 11 1 10 0 20 9 19
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 32. -/
def packed_4_21 : List Nat :=
  [26128640051322339214200517265440,
    42211050163687139279806974580,
    23155958821612978254010474582323,
    24466659076547636504005464802578]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_21 : List (List Nat) := unpackRows 32 21 packed_4_21

theorem check_4_21 : check 4 21 rows_4_21 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_21 : IsFlorentine 21 rows_4_21 := (check_correct check_4_21).2

/-- **F(21) ≥ 4.** -/
theorem florentine_4_21 : HasFlorentine 4 21 := hasFlorentine_of_check rows_4_21 check_4_21

end Florentinos
