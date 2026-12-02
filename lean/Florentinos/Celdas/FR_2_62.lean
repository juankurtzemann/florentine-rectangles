-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_62.txt. No editar a mano.
import Florentinos.Check

/-!
# F(62) ≥ 2

Certificado `FR_2_62.txt` (2 filas, 62 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_62`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 64. -/
def packed_2_62 : List Nat :=
  [9311821635161982238174469820844932272912702735576218999138916400634707991209970728286653876580845663510065848384,
    9156705397616337557476092395406599200172876349559332477648008439653919435292890849890399159360770286834073489601]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_62 : List (List Nat) := unpackRows 64 62 packed_2_62

theorem check_2_62 : check 2 62 rows_2_62 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_62 : IsFlorentine 62 rows_2_62 := (check_correct check_2_62).2

/-- **F(62) ≥ 2.** -/
theorem florentine_2_62 : HasFlorentine 2 62 := hasFlorentine_of_check rows_2_62 check_2_62

end Florentinos
