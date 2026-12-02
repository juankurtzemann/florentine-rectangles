-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_21.txt. No editar a mano.
import Florentinos.Check

/-!
# F(21) ≥ 6

Certificado `FR_6_21.txt` (6 filas, 21 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=21 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_21`), no el archivo. Filas:

```
  19 17 8 10 9 18 3 1 6 2 16 11 15 13 5 7 14 12 0 20 4
  4 20 0 12 14 7 5 13 15 11 16 2 6 1 3 18 9 10 8 17 19
  18 16 7 9 11 20 5 0 8 1 15 10 17 12 4 6 13 14 2 19 3
  3 19 2 14 13 6 4 12 17 10 15 1 8 0 5 20 11 9 7 16 18
  20 15 6 11 10 19 4 2 7 0 17 9 16 14 3 8 12 13 1 18 5
  5 18 1 13 12 8 3 14 16 9 17 0 7 2 4 19 10 11 6 15 20
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_21 : List Nat :=
  [5863365449384572325276251660851,
    24769102726222991641701970739844,
    4558652771310268920643385073170,
    23460563914808178386751553210979,
    7053062130368135238576020756980,
    25955089217407932120213576123973]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_21 : List (List Nat) := unpackRows 32 21 packed_6_21

theorem check_6_21 : check 6 21 rows_6_21 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_21 : IsFlorentine 21 rows_6_21 := (check_correct check_6_21).2

/-- **F(21) ≥ 6.** -/
theorem florentine_6_21 : HasFlorentine 6 21 := hasFlorentine_of_check rows_6_21 check_6_21

end Florentinos.Seis
