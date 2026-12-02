-- GENERADO POR gen.py desde florentinos/madre/z8/FR_8_40.txt. No editar a mano.
import Florentinos.Check

/-!
# F(40) ≥ 8

Certificado `FR_8_40.txt` (8 filas, 40 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_40`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38
  2 5 8 11 14 17 20 23 26 29 32 35 38 0 3 6 9 12 15 18 21 24 27 30 33 36 39 1 4 7 10 13 16 19 22 25 28 31 34 37
  3 7 11 15 19 23 27 31 35 39 2 6 10 14 18 22 26 30 34 38 1 5 9 13 17 21 25 29 33 37 0 4 8 12 16 20 24 28 32 36
  4 9 14 19 24 29 34 39 3 8 13 18 23 28 33 38 2 7 12 17 22 27 32 37 1 6 11 16 21 26 31 36 0 5 10 15 20 25 30 35
  5 11 17 23 29 35 0 6 12 18 24 30 36 1 7 13 19 25 31 37 2 8 14 20 26 32 38 3 9 15 21 27 33 39 4 10 16 22 28 34
  6 13 20 27 34 0 7 14 21 28 35 1 8 15 22 29 36 2 9 16 23 30 37 3 10 17 24 31 38 4 11 18 25 32 39 5 12 19 26 33
  7 15 23 31 39 6 14 22 30 38 5 13 21 29 37 4 12 20 28 36 3 11 19 27 35 2 10 18 26 34 1 9 17 25 33 0 8 16 24 32
```
-/

namespace Florentinos.Z8

/-- Las 8 filas del certificado, empaquetadas en base 64. -/
def packed_8_40 : List Nat :=
  [1093317306902421746902640126436031210600226870931347987187368312011759680,
    1064826953628091538514297712717828443762342503008041886504765852909064385,
    1036336600353761330125959103543570473100361146988892220456355371250647362,
    1007846247079431122734951253146525181256344123650311827957432470503993795,
    979355893805104998447225247036643121066351605631051911034368471958610500,
    950865540547503266183692142083494347564154186280743181675362850680148677,
    922375188327324414844826956574992905170382828163249785501313577503245126,
    893884835052994207438239499652617156250875454650916531463249751837602759]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_40 : List (List Nat) := unpackRows 64 40 packed_8_40

theorem check_8_40 : check 8 40 rows_8_40 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_40 : IsFlorentine 40 rows_8_40 := (check_correct check_8_40).2

/-- **F(40) ≥ 8.** -/
theorem florentine_8_40 : HasFlorentine 8 40 := hasFlorentine_of_check rows_8_40 check_8_40

end Florentinos.Z8
