-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_68.txt. No editar a mano.
import Florentinos.Check

/-!
# F(68) ≥ 2

Certificado `FR_2_68.txt` (2 filas, 68 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_68`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 63 65 67 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62 64 66
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 128. -/
def packed_2_68 : List Nat :=
  [102919572920238630357564903400242803836680331227112555612211340646090360352000146847230006218861172773528301235278564804058184702552020938162304,
    101371182542501142735824387693233979331380015947720171136616247603930091888993269930017719109313219644584790980463579008106709018968071480623489]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_68 : List (List Nat) := unpackRows 128 68 packed_2_68

theorem check_2_68 : check 2 68 rows_2_68 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_68 : IsFlorentine 68 rows_2_68 := (check_correct check_2_68).2

/-- **F(68) ≥ 2.** -/
theorem florentine_2_68 : HasFlorentine 2 68 := hasFlorentine_of_check rows_2_68 check_2_68

end Florentinos
