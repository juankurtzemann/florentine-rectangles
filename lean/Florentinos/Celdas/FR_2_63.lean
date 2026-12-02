-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_63.txt. No editar a mano.
import Florentinos.Check

/-!
# F(63) ≥ 2

Certificado `FR_2_63.txt` (2 filas, 63 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_63`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 64. -/
def packed_2_63 : List Nat :=
  [605728907615742478127163846336690649049022037395941866804996873203182254337115014162779941914389627335876016873536,
    595801468412821218562467691108637332393673148690861129429578763700411786758421901945419640012304803228612505911424]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_63 : List (List Nat) := unpackRows 64 63 packed_2_63

theorem check_2_63 : check 2 63 rows_2_63 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_63 : IsFlorentine 63 rows_2_63 := (check_correct check_2_63).2

/-- **F(63) ≥ 2.** -/
theorem florentine_2_63 : HasFlorentine 2 63 := hasFlorentine_of_check rows_2_63 check_2_63

end Florentinos
