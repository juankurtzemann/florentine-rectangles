-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_26.txt. No editar a mano.
import Florentinos.Check

/-!
# F(26) ≥ 6

Certificado `FR_6_26.txt` (6 filas, 26 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=26 6 filas, metodo=previo (6 filas de certificados/FR_6_26.txt) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_26`), no el archivo. Filas:

```
  0 1 20 2 24 8 10 6 17 3 9 18 12 25 5 22 16 4 19 23 21 11 15 7 14 13
  25 0 19 1 23 7 9 5 16 2 8 17 11 24 4 21 15 3 18 22 20 10 14 6 13 12
  24 25 18 0 22 6 8 4 15 1 7 16 10 23 3 20 14 2 17 21 19 9 13 5 12 11
  13 14 7 15 11 21 23 19 4 16 22 5 25 12 18 9 3 17 6 10 8 24 2 20 1 0
  12 13 6 14 10 20 22 18 3 15 21 4 24 11 17 8 2 16 5 9 7 23 1 19 0 25
  11 12 5 13 9 19 21 17 2 14 20 3 23 10 16 7 1 15 4 8 6 22 0 18 25 24
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_26 : List Nat :=
  [571878751693304819383785231789391433760,
    527971349509957920872382056636905212953,
    484063947326611022360978881484418992952,
    2163575742675629776448001659838635469,
    1064173866052378737521012300660599101868,
    1054826391759439651705108109075401840011]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_26 : List (List Nat) := unpackRows 32 26 packed_6_26

theorem check_6_26 : check 6 26 rows_6_26 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_26 : IsFlorentine 26 rows_6_26 := (check_correct check_6_26).2

/-- **F(26) ≥ 6.** -/
theorem florentine_6_26 : HasFlorentine 6 26 := hasFlorentine_of_check rows_6_26 check_6_26

end Florentinos.Seis
