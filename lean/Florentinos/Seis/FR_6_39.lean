-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_39.txt. No editar a mano.
import Florentinos.Check

/-!
# F(39) ≥ 6

Certificado `FR_6_39.txt` (6 filas, 39 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=39 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_39`), no el archivo. Filas:

```
  1 33 20 31 27 7 23 5 21 36 34 4 8 13 11 6 12 3 15 25 19 2 38 32 16 14 29 22 28 17 10 9 26 24 37 18 0 30 35
  35 30 0 18 37 24 26 9 10 17 28 22 29 14 16 32 38 2 19 25 15 3 12 6 11 13 8 4 34 36 21 5 23 7 27 31 20 33 1
  0 35 19 30 29 6 22 4 23 38 33 3 7 12 10 8 14 5 17 24 18 1 37 31 15 13 28 21 27 16 9 11 25 26 36 20 2 32 34
  34 32 2 20 36 26 25 11 9 16 27 21 28 13 15 31 37 1 18 24 17 5 14 8 10 12 7 3 33 38 23 4 22 6 29 30 19 35 0
  2 34 18 32 28 8 21 3 22 37 35 5 6 14 9 7 13 4 16 26 20 0 36 30 17 12 27 23 29 15 11 10 24 25 38 19 1 31 33
  33 31 1 19 38 25 24 10 11 15 29 23 27 12 17 30 36 0 20 26 16 4 13 7 9 14 6 5 35 37 22 3 21 8 28 32 18 34 2
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_39 : List Nat :=
  [15299800313803073437241928980482489272346387244716882048588199734626369,
    655936660307324609146086789544668474892714974331719922705517527959459,
    14882135031141068092068698363357881403799506828733544988691491861379264,
    237950580184174650210431298943421477340178581378980191775136305653794,
    14443928991017555082591285476311233185224012867390536840163039861876866,
    1093826840669737125771252698797817800567110194024034087729181739456481]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_39 : List (List Nat) := unpackRows 64 39 packed_6_39

theorem check_6_39 : check 6 39 rows_6_39 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_39 : IsFlorentine 39 rows_6_39 := (check_correct check_6_39).2

/-- **F(39) ≥ 6.** -/
theorem florentine_6_39 : HasFlorentine 6 39 := hasFlorentine_of_check rows_6_39 check_6_39

end Florentinos.Seis
