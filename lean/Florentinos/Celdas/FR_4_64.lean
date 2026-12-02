-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_64.txt. No editar a mano.
import Florentinos.Check

/-!
# F(64) ≥ 4

Certificado `FR_4_64.txt` (4 filas, 64 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_64`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 63 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62
  2 5 8 11 14 17 20 23 26 29 32 35 38 41 44 47 50 53 56 59 62 0 3 6 9 12 15 18 21 24 27 30 33 36 39 42 45 48 51 54 57 60 63 1 4 7 10 13 16 19 22 25 28 31 34 37 40 43 46 49 52 55 58 61
  3 7 11 15 19 23 27 31 35 39 43 47 51 55 59 63 2 6 10 14 18 22 26 30 34 38 42 46 50 54 58 62 1 5 9 13 17 21 25 29 33 37 41 45 49 53 57 61 0 4 8 12 16 20 24 28 32 36 40 44 48 52 56 60
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_64 : List Nat :=
  [39392078757191557952714343944915560488424390381760365930566598193007564623154681709773698286566728461254900444831808,
    38756722648204597340573790010320148222482061504635198738144581048571858466528853057356848287489203781117197252579521,
    38121366539217636728433236075724735957017604741822765050632285060908510842324565245837014403748138552910412400853314,
    37486010430230676116292682141642434966258294730386449212486694876858055380301464784405978633691701853857313491562947]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_64 : List (List Nat) := unpackRows 64 64 packed_4_64

theorem check_4_64 : check 4 64 rows_4_64 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_64 : IsFlorentine 64 rows_4_64 := (check_correct check_4_64).2

/-- **F(64) ≥ 4.** -/
theorem florentine_4_64 : HasFlorentine 4 64 := hasFlorentine_of_check rows_4_64 check_4_64

end Florentinos
