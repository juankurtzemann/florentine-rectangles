-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_50.txt. No editar a mano.
import Florentinos.Check

/-!
# F(50) ≥ 4

Certificado `FR_4_50.txt` (4 filas, 50 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_50`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49
  49 48 47 46 45 44 43 42 41 40 39 38 37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  26 0 25 1 49 2 27 3 28 4 29 5 30 6 31 7 32 8 33 9 34 10 35 11 36 12 37 13 38 14 39 15 40 16 41 17 42 18 43 19 44 20 45 21 46 22 47 23 48 24
  24 48 23 47 22 46 21 45 20 44 19 43 18 42 17 41 16 40 15 39 14 38 13 37 12 36 11 35 10 34 9 33 8 32 7 31 6 30 5 29 4 28 3 27 2 49 1 25 0 26
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_50 : List Nat :=
  [1583848078349262802273727234676578736458763281142121257108372241548909219216340910879809600,
    513236577559709268397189641826499914601025042495826719736996837831791710698749485055025,
    787944481711706886194214639192434661199244461780016064450379252985728101574444767510892570,
    827740346723471203111112319308795570880995346192859305389343601776814744066098416225975320]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_50 : List (List Nat) := unpackRows 64 50 packed_4_50

theorem check_4_50 : check 4 50 rows_4_50 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_50 : IsFlorentine 50 rows_4_50 := (check_correct check_4_50).2

/-- **F(50) ≥ 4.** -/
theorem florentine_4_50 : HasFlorentine 4 50 := hasFlorentine_of_check rows_4_50 check_4_50

end Florentinos
