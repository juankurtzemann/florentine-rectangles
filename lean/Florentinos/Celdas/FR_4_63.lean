-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_63.txt. No editar a mano.
import Florentinos.Check

/-!
# F(63) ≥ 4

Certificado `FR_4_63.txt` (4 filas, 63 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_63`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62
  62 61 60 59 58 57 56 55 54 53 52 51 50 49 48 47 46 45 44 43 42 41 40 39 38 37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  61 30 62 0 31 1 32 2 33 3 34 4 35 5 36 6 37 7 38 8 39 9 40 10 41 11 42 12 43 13 44 14 45 15 46 16 47 17 48 18 49 19 50 20 51 21 52 22 53 23 54 24 55 25 56 26 57 27 58 28 59 29 60
  60 29 59 28 58 27 57 26 56 25 55 24 54 23 53 22 52 21 51 20 50 19 49 18 48 17 47 16 46 15 45 14 44 13 43 12 42 11 41 10 40 9 39 8 38 7 37 6 36 5 35 4 34 3 33 2 32 1 31 0 62 30 61
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_63 : List Nat :=
  [605728907615742478127163846336690649049022037395941866804996873203182254337115014162779941914389627335876016873536,
    155116237545644680698377425438333072739826386016886521588987675596205442852014088133874504971674680495742898046,
    581676345181549359100103137552183586892949573631877262941990615013426028821646552711990385981935641109466899015613,
    591452284748654859010225596762056715204183307196025247752978613068911639108968061198364124574258761930890923980668]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_63 : List (List Nat) := unpackRows 64 63 packed_4_63

theorem check_4_63 : check 4 63 rows_4_63 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_63 : IsFlorentine 63 rows_4_63 := (check_correct check_4_63).2

/-- **F(63) ≥ 4.** -/
theorem florentine_4_63 : HasFlorentine 4 63 := hasFlorentine_of_check rows_4_63 check_4_63

end Florentinos
