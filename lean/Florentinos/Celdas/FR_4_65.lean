-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_65.txt. No editar a mano.
import Florentinos.Check

/-!
# F(65) ≥ 4

Certificado `FR_4_65.txt` (4 filas, 65 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_65`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62 64 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 63
  0 3 6 9 12 15 18 21 24 27 30 33 36 39 42 45 48 51 54 57 60 63 1 4 7 10 13 16 19 22 25 28 31 34 37 40 43 46 49 52 55 58 61 64 2 5 8 11 14 17 20 23 26 29 32 35 38 41 44 47 50 53 56 59 62
  0 4 8 12 16 20 24 28 32 36 40 44 48 52 56 60 64 3 7 11 15 19 23 27 31 35 39 43 47 51 55 59 63 2 6 10 14 18 22 26 30 34 38 42 46 50 54 58 62 1 5 9 13 17 21 25 29 33 37 41 45 49 53 57 61
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 128. -/
def packed_4_65 : List Nat :=
  [46878191083194918565024328048753428289948635830066757772718821293251602907538649025209882674145751854174256164427306664543801261812646016,
    46139861015685511701935474352402937478934310078098190651406158671678839119430053729547183361102615030093870449149581338190239503839461632,
    45401530948176104838846620656052446667919984593029455389982066723385505580293987672075435331165531783534477107685487202098978286458732928,
    44663200880666697975757766959701965027514051743123178376261037330821311619930321212013712993782361024142261234842243195716066118761316864]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_65 : List (List Nat) := unpackRows 128 65 packed_4_65

theorem check_4_65 : check 4 65 rows_4_65 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_65 : IsFlorentine 65 rows_4_65 := (check_correct check_4_65).2

/-- **F(65) ≥ 4.** -/
theorem florentine_4_65 : HasFlorentine 4 65 := hasFlorentine_of_check rows_4_65 check_4_65

end Florentinos
