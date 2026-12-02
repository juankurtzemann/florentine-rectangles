-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_98.txt. No editar a mano.
import Florentinos.Check

/-!
# F(98) ≥ 2

Certificado `FR_2_98.txt` (2 filas, 98 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_98`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 91 92 93 94 95 96 97
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 63 65 67 69 71 73 75 77 79 81 83 85 87 89 91 93 95 97 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62 64 66 68 70 72 74 76 78 80 82 84 86 88 90 92 94 96
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 128. -/
def packed_2_98 : List Nat :=
  [245193968792900819533088030372452367459632582403159377075626044450821802397459127019167182402954572853558947171786250537766965958759882238461530279102011563105426235340967458958388661315676110865378651963520,
    242646085369821479956839023399918360069241855779713655345988105362519708656033995645693128226336762711889561471554265909633277909897220909897447046279030111662565879385895915040440427415354882677304335614337]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_98 : List (List Nat) := unpackRows 128 98 packed_2_98

theorem check_2_98 : check 2 98 rows_2_98 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_98 : IsFlorentine 98 rows_2_98 := (check_correct check_2_98).2

/-- **F(98) ≥ 2.** -/
theorem florentine_2_98 : HasFlorentine 2 98 := hasFlorentine_of_check rows_2_98 check_2_98

end Florentinos
