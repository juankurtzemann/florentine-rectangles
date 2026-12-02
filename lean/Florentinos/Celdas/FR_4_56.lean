-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_56.txt. No editar a mano.
import Florentinos.Check

/-!
# F(56) ≥ 4

Certificado `FR_4_56.txt` (4 filas, 56 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_56`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55
  55 54 53 52 51 50 49 48 47 46 45 44 43 42 41 40 39 38 37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  29 0 28 1 55 2 30 3 31 4 32 5 33 6 34 7 35 8 36 9 37 10 38 11 39 12 40 13 41 14 42 15 43 16 44 17 45 18 46 19 47 20 48 21 49 22 50 23 51 24 52 25 53 26 54 27
  27 54 26 53 25 52 24 51 23 50 22 49 21 48 20 47 19 46 18 45 17 44 16 43 15 42 14 41 13 40 12 39 11 38 10 37 9 36 8 35 7 34 6 33 5 32 4 31 3 30 2 55 1 28 0 29
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_56 : List Nat :=
  [122173025115015019295965294467893219000588624376745181231002176961113867500757078527326776843865694272,
    35269349051678700720544253599276333429731127129545375644053746235887375144560357542530824723979703,
    60915591865949374406029240466503962653673307495360178410456828018029171855447208300188046733322076189,
    63445238447055453914592162283162991918183585850783021463583478947817292110436362712141124421312425371]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_56 : List (List Nat) := unpackRows 64 56 packed_4_56

theorem check_4_56 : check 4 56 rows_4_56 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_56 : IsFlorentine 56 rows_4_56 := (check_correct check_4_56).2

/-- **F(56) ≥ 4.** -/
theorem florentine_4_56 : HasFlorentine 4 56 := hasFlorentine_of_check rows_4_56 check_4_56

end Florentinos
