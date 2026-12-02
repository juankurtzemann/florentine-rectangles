-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_25.txt. No editar a mano.
import Florentinos.Check

/-!
# F(25) ≥ 6

Certificado `FR_6_25.txt` (6 filas, 25 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=25 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_25`), no el archivo. Filas:

```
  24 18 13 6 3 1 20 7 9 14 23 12 15 19 5 21 2 0 17 11 16 8 4 10 22
  22 10 4 8 16 11 17 0 2 21 5 19 15 12 23 14 9 7 20 1 3 6 13 18 24
  24 20 12 8 5 0 19 6 11 13 22 14 17 18 4 23 1 2 16 10 15 7 3 9 21
  21 9 3 7 15 10 16 2 1 23 4 18 17 14 22 13 11 6 19 0 5 8 12 20 24
  24 19 14 7 4 2 18 8 10 12 21 13 16 20 3 22 0 1 15 9 17 6 5 11 23
  23 11 5 6 17 9 15 1 0 22 3 20 16 13 21 12 10 8 18 2 4 7 14 19 24
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_25 : List Nat :=
  [29663937210575824647392550386679363160,
    32666284867779397100895715752019235158,
    28291830892462404287956648638836650648,
    32748147167352607744711832174100450613,
    31035921711788099107361519415857494648,
    32709163186510134810043285065260275063]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_25 : List (List Nat) := unpackRows 32 25 packed_6_25

theorem check_6_25 : check 6 25 rows_6_25 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_25 : IsFlorentine 25 rows_6_25 := (check_correct check_6_25).2

/-- **F(25) ≥ 6.** -/
theorem florentine_6_25 : HasFlorentine 6 25 := hasFlorentine_of_check rows_6_25 check_6_25

end Florentinos.Seis
