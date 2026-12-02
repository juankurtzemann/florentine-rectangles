-- GENERADO POR gen.py desde florentinos/madre/z8/FR_8_41.txt. No editar a mano.
import Florentinos.Check

/-!
# F(41) ≥ 8

Certificado `FR_8_41.txt` (8 filas, 41 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_41`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39
  0 3 6 9 12 15 18 21 24 27 30 33 36 39 1 4 7 10 13 16 19 22 25 28 31 34 37 40 2 5 8 11 14 17 20 23 26 29 32 35 38
  0 4 8 12 16 20 24 28 32 36 40 3 7 11 15 19 23 27 31 35 39 2 6 10 14 18 22 26 30 34 38 1 5 9 13 17 21 25 29 33 37
  0 5 10 15 20 25 30 35 40 4 9 14 19 24 29 34 39 3 8 13 18 23 28 33 38 2 7 12 17 22 27 32 37 1 6 11 16 21 26 31 36
  0 6 12 18 24 30 36 1 7 13 19 25 31 37 2 8 14 20 26 32 38 3 9 15 21 27 33 39 4 10 16 22 28 34 40 5 11 17 23 29 35
  0 7 14 21 28 35 1 8 15 22 29 36 2 9 16 23 30 37 3 10 17 24 31 38 4 11 18 25 32 39 5 12 19 26 33 40 6 13 20 27 34
  0 8 16 24 32 40 7 15 23 31 39 6 14 22 30 38 5 13 21 29 37 4 12 20 28 36 3 11 19 27 35 2 10 18 26 34 1 9 17 25 33
```
-/

namespace Florentinos.Z8

/-- Las 8 filas del certificado, empaquetadas en base 64. -/
def packed_8_41 : List Nat :=
  [71767199898037794930234540156152771843699582745956106312051616363716550720,
    69943817288480661593380625678187794766074983198864515868365058981144051840,
    68120434678923528256526954691035284643708176413638937241266788155005362368,
    66297052069366394983502452265624385965691086919969792121335722507219534080,
    64473669459809523029087987874591934113531565766737157438259626600315003200,
    62650286851323012164221869157590412609390930928317398759283266838493446528,
    60826904309231565678534497285046320296189564008797821404144113355171619264,
    59003521699674432404512900042014272365341092104008493145708028512570507776]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_41 : List (List Nat) := unpackRows 64 41 packed_8_41

theorem check_8_41 : check 8 41 rows_8_41 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_41 : IsFlorentine 41 rows_8_41 := (check_correct check_8_41).2

/-- **F(41) ≥ 8.** -/
theorem florentine_8_41 : HasFlorentine 8 41 := hasFlorentine_of_check rows_8_41 check_8_41

end Florentinos.Z8
