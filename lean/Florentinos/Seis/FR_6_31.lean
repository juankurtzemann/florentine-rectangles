-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_31.txt. No editar a mano.
import Florentinos.Check

/-!
# F(31) ≥ 6

Certificado `FR_6_31.txt` (6 filas, 31 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=31 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_31`), no el archivo. Filas:

```
  14 22 7 17 0 5 1 19 23 11 30 3 4 21 28 15 25 6 24 27 2 18 12 8 16 20 26 10 9 29 13
  13 29 9 10 26 20 16 8 12 18 2 27 24 6 25 15 28 21 4 3 30 11 23 19 1 5 0 17 7 22 14
  13 21 6 16 2 4 0 18 22 10 30 5 3 23 27 17 24 8 26 29 1 20 14 7 15 19 25 9 11 28 12
  12 28 11 9 25 19 15 7 14 20 1 29 26 8 24 17 27 23 3 5 30 10 22 18 0 4 2 16 6 21 13
  12 23 8 15 1 3 2 20 21 9 30 4 5 22 29 16 26 7 25 28 0 19 13 6 17 18 24 11 10 27 14
  14 27 10 11 24 18 17 6 13 19 0 28 25 7 26 16 29 22 5 4 30 9 21 20 2 3 1 15 8 23 12
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_31 : List Nat :=
  [19860679218984429576344606715579728462994775758,
    20973197731898839380739953586767960568016218029,
    18391572667855405069445622843782520279147223725,
    19499913874429478780098750411376986579417739148,
    21200158477532101301837049564147088700036588268,
    18164611798599922355602857750066211245479275374]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_31 : List (List Nat) := unpackRows 32 31 packed_6_31

theorem check_6_31 : check 6 31 rows_6_31 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_31 : IsFlorentine 31 rows_6_31 := (check_correct check_6_31).2

/-- **F(31) ≥ 6.** -/
theorem florentine_6_31 : HasFlorentine 6 31 := hasFlorentine_of_check rows_6_31 check_6_31

end Florentinos.Seis
