-- GENERADO POR gen.py desde florentinos/certificados/FR_7_27.txt. No editar a mano.
import Florentinos.Check

/-!
# F(27) ≥ 7

Certificado `FR_7_27.txt` (7 filas, 27 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=27 estructura=G:26:1:0:0,0-6,+ (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_7_27`), no el archivo. Filas:

```
  0 1 16 9 12 20 4 11 18 10 21 15 19 26 6 2 8 23 5 24 17 7 25 22 3 14 13
  25 0 15 8 11 19 3 10 17 9 20 14 18 26 5 1 7 22 4 23 16 6 24 21 2 13 12
  24 25 14 7 10 18 2 9 16 8 19 13 17 26 4 0 6 21 3 22 15 5 23 20 1 12 11
  23 24 13 6 9 17 1 8 15 7 18 12 16 26 3 25 5 20 2 21 14 4 22 19 0 11 10
  22 23 12 5 8 16 0 7 14 6 17 11 15 26 2 24 4 19 1 20 13 3 21 18 25 10 9
  21 22 11 4 7 15 25 6 13 5 16 10 14 26 1 23 3 18 0 19 12 2 20 17 24 9 8
  20 21 10 3 6 14 24 5 12 4 15 9 13 26 0 22 2 17 25 18 11 1 19 16 23 8 7
```
-/

namespace Florentinos

/-- Las 7 filas del certificado, empaquetadas en base 32. -/
def packed_7_27 : List Nat :=
  [18295111508551886960914188349413272109088,
    16890074638684786208586180232681132145689,
    15485037768817685456258172115948992183096,
    14080000898950585686182392436103056668439,
    12709523956973892746549883302938205663990,
    11304487087106791994221875186233982987989,
    9899450217271877682915286956649220254388]

/-- Las 7 filas del certificado. -/
noncomputable def rows_7_27 : List (List Nat) := unpackRows 32 27 packed_7_27

theorem check_7_27 : check 7 27 rows_7_27 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_7_27 : IsFlorentine 27 rows_7_27 := (check_correct check_7_27).2

/-- **F(27) ≥ 7.** -/
theorem florentine_7_27 : HasFlorentine 7 27 := hasFlorentine_of_check rows_7_27 check_7_27

end Florentinos
