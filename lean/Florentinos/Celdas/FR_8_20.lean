-- GENERADO POR gen.py desde florentinos/certificados/FR_8_20.txt. No editar a mano.
import Florentinos.Check

/-!
# F(20) ≥ 8

Certificado `FR_8_20.txt` (8 filas, 20 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=20 estructura=G:4:2:0:0,0-3,+;1,0-3,+ (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_20`), no el archivo. Filas:

```
  0 4 1 8 12 16 17 9 5 15 13 7 11 19 18 14 10 3 6 2
  3 7 0 11 15 19 16 8 4 14 12 6 10 18 17 13 9 2 5 1
  2 6 3 10 14 18 19 11 7 13 15 5 9 17 16 12 8 1 4 0
  1 5 2 9 13 17 18 10 6 12 14 4 8 16 19 15 11 0 7 3
  11 17 12 13 0 6 8 3 18 5 7 16 1 10 4 2 15 14 19 9
  10 16 15 12 3 5 11 2 17 4 6 19 0 9 7 1 14 13 18 8
  9 19 14 15 2 4 10 1 16 7 5 18 3 8 6 0 13 12 17 11
  8 18 13 14 1 7 9 0 19 6 4 17 2 11 5 3 12 15 16 10
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 32. -/
def packed_8_20 : List Nat :=
  [86784499756476807469865370752,
    45892544910404891292690907363,
    5000590064337483254785707202,
    127521711945308156579147974817,
    380607405365995867341278589483,
    339715455242434549225985818122,
    457279825429503134991676586601,
    416542764351643300165229950536]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_20 : List (List Nat) := unpackRows 32 20 packed_8_20

theorem check_8_20 : check 8 20 rows_8_20 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_20 : IsFlorentine 20 rows_8_20 := (check_correct check_8_20).2

/-- **F(20) ≥ 8.** -/
theorem florentine_8_20 : HasFlorentine 8 20 := hasFlorentine_of_check rows_8_20 check_8_20

end Florentinos
