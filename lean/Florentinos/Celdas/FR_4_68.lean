-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_68.txt. No editar a mano.
import Florentinos.Check

/-!
# F(68) ≥ 4

Certificado `FR_4_68.txt` (4 filas, 68 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_68`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67
  67 66 65 64 63 62 61 60 59 58 57 56 55 54 53 52 51 50 49 48 47 46 45 44 43 42 41 40 39 38 37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  35 0 34 1 67 2 36 3 37 4 38 5 39 6 40 7 41 8 42 9 43 10 44 11 45 12 46 13 47 14 48 15 49 16 50 17 51 18 52 19 53 20 54 21 55 22 56 23 57 24 58 25 59 26 60 27 61 28 62 29 63 30 64 31 65 32 66 33
  33 66 32 65 31 64 30 63 29 62 28 61 27 60 26 59 25 58 24 57 23 56 22 55 21 54 20 53 19 52 18 51 17 50 16 49 15 48 14 47 13 46 12 45 11 44 10 43 9 42 8 41 7 40 6 39 5 38 4 37 3 36 2 67 1 34 0 35
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 128. -/
def packed_4_68 : List Nat :=
  [102919572920238630357564903400242803836680331227112555612211340646090360352000146847230006218861172773528301235278564804058184702552020938162304,
    12096799826074122044847778961006441447658713120253003715586664391877099242125076028118242385855803099850529059153568970857802621362484830531,
    51090599631318897981181167159272701453383325663521889622940827705131845759595062382353751014290165481305921680384339758321594917785289580118051,
    53353359261212035236093229773934131703350756672545388582447003766338701971748324277081573924273880158167872771054754412146387051608022232604961]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_68 : List (List Nat) := unpackRows 128 68 packed_4_68

theorem check_4_68 : check 4 68 rows_4_68 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_68 : IsFlorentine 68 rows_4_68 := (check_correct check_4_68).2

/-- **F(68) ≥ 4.** -/
theorem florentine_4_68 : HasFlorentine 4 68 := hasFlorentine_of_check rows_4_68 check_4_68

end Florentinos
