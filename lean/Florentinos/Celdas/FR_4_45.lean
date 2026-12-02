-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_45.txt. No editar a mano.
import Florentinos.Check

/-!
# F(45) ≥ 4

Certificado `FR_4_45.txt` (4 filas, 45 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_45`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44
  44 43 42 41 40 39 38 37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  43 21 44 0 22 1 23 2 24 3 25 4 26 5 27 6 28 7 29 8 30 9 31 10 32 11 33 12 34 13 35 14 36 15 37 16 38 17 39 18 40 19 41 20 42
  42 20 41 19 40 18 39 17 38 16 37 15 36 14 35 13 34 12 33 11 32 10 31 9 30 8 29 7 28 6 27 5 26 4 25 3 24 2 23 1 22 0 44 21 43
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_45 : List Nat :=
  [1324506994726093842395220415202184825539067753363340944416092930018803878078455872,
    477988810799745161456232556911650965550006406843500882142220472760304539183852,
    1254558847521060365844886813950744456549657585026488938401680604835788235359831403,
    1284684320973893543110186312330976795461579215513065085645310492371066686442214698]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_45 : List (List Nat) := unpackRows 64 45 packed_4_45

theorem check_4_45 : check 4 45 rows_4_45 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_45 : IsFlorentine 45 rows_4_45 := (check_correct check_4_45).2

/-- **F(45) ≥ 4.** -/
theorem florentine_4_45 : HasFlorentine 4 45 := hasFlorentine_of_check rows_4_45 check_4_45

end Florentinos
