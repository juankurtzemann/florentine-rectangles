-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_24.txt. No editar a mano.
import Florentinos.Check

/-!
# F(24) ≥ 6

Certificado `FR_6_24.txt` (6 filas, 24 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=24 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_24`), no el archivo. Filas:

```
  8 19 20 0 7 12 1 9 15 13 16 18 10 5 4 23 6 22 11 14 2 3 21 17
  17 21 3 2 14 11 22 6 23 4 5 10 18 16 13 15 9 1 12 7 0 20 19 8
  7 18 19 2 6 14 0 11 17 12 15 20 9 4 3 22 8 21 10 13 1 5 23 16
  16 23 5 1 13 10 21 8 22 3 4 9 20 15 12 17 11 0 14 6 2 19 18 7
  6 20 18 1 8 13 2 10 16 14 17 19 11 3 5 21 7 23 9 12 0 4 22 15
  15 22 4 0 12 9 23 7 21 5 3 11 19 17 14 16 10 2 13 8 1 18 20 6
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_24 : List Nat :=
  [733536730100555967390205788768195176,
    357781997612413339315869036587323057,
    694674324761031070123538861583846983,
    314907481837099553995869564068468464,
    651796002432416788466111021236406918,
    275923500994630271782754606053855951]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_24 : List (List Nat) := unpackRows 32 24 packed_6_24

theorem check_6_24 : check 6 24 rows_6_24 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_24 : IsFlorentine 24 rows_6_24 := (check_correct check_6_24).2

/-- **F(24) ≥ 6.** -/
theorem florentine_6_24 : HasFlorentine 6 24 := hasFlorentine_of_check rows_6_24 check_6_24

end Florentinos.Seis
