-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_69.txt. No editar a mano.
import Florentinos.Check

/-!
# F(69) ≥ 4

Certificado `FR_4_69.txt` (4 filas, 69 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_69`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68
  68 67 66 65 64 63 62 61 60 59 58 57 56 55 54 53 52 51 50 49 48 47 46 45 44 43 42 41 40 39 38 37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  67 33 68 0 34 1 35 2 36 3 37 4 38 5 39 6 40 7 41 8 42 9 43 10 44 11 45 12 46 13 47 14 48 15 49 16 50 17 51 18 52 19 53 20 54 21 55 22 56 23 57 24 58 25 59 26 60 27 61 28 62 29 63 30 64 31 65 32 66
  66 32 65 31 64 30 63 29 62 28 61 27 60 26 59 25 58 24 57 23 56 22 55 21 54 20 53 19 52 18 51 17 50 16 49 15 48 14 47 13 46 12 45 11 44 10 43 9 42 8 41 7 40 6 39 5 38 4 37 3 36 2 35 1 34 0 68 33 67
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 128. -/
def packed_4_69 : List Nat :=
  [13370350911763205613729353130021199603268222437553239946763628419053920250336004032358530944238702050202792758501256712109712081339527233489895552,
    1548390377737487621740515707008824505300315279392384475595093042160268702992009731599135025389542796780867719571656828269798735534398058308036,
    12926767076106875438930574072128035894602498007590255755445083779782021876787378360723045409368190859521910995365674155942745553661936422305730755,
    13123433471295789794618124357148125208864054596987665337595646006658991295940235405505679795498184596737519689749493740300803775774079225909235778]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_69 : List (List Nat) := unpackRows 128 69 packed_4_69

theorem check_4_69 : check 4 69 rows_4_69 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_69 : IsFlorentine 69 rows_4_69 := (check_correct check_4_69).2

/-- **F(69) ≥ 4.** -/
theorem florentine_4_69 : HasFlorentine 4 69 := hasFlorentine_of_check rows_4_69 check_4_69

end Florentinos
