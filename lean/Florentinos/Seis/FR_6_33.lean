-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_33.txt. No editar a mano.
import Florentinos.Check

/-!
# F(33) ≥ 6

Certificado `FR_6_33.txt` (6 filas, 33 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=33 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_33`), no el archivo. Filas:

```
  27 22 12 30 24 32 31 10 15 6 7 9 4 17 20 28 21 11 1 23 14 26 18 8 19 2 29 13 5 16 25 0 3
  3 0 25 16 5 13 29 2 19 8 18 26 14 23 1 11 21 28 20 17 4 9 7 6 15 10 31 32 24 30 12 22 27
  29 21 14 32 26 31 30 9 17 8 6 11 3 16 19 27 23 10 0 22 13 25 20 7 18 1 28 12 4 15 24 2 5
  5 2 24 15 4 12 28 1 18 7 20 25 13 22 0 10 23 27 19 16 3 11 6 8 17 9 30 31 26 32 14 21 29
  28 23 13 31 25 30 32 11 16 7 8 10 5 15 18 29 22 9 2 21 12 24 19 6 20 0 27 14 3 17 26 1 4
  4 1 26 17 3 14 27 0 20 6 19 24 12 21 2 9 22 29 18 15 5 10 8 7 16 11 32 30 25 31 13 23 28
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_33 : List Nat :=
  [18870002667939339724975443260002996267584951787412361102747,
    171658618050139261567272087021176059549266992135590205558787,
    31618808747076623663692746769927765761874422709612370257245,
    184117855430214696001938024606894311772480067310184271020165,
    25246739816096776939086067941045311918208486644484918793692,
    178035356303470250949229609722963983273537721207070973599812]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_33 : List (List Nat) := unpackRows 64 33 packed_6_33

theorem check_6_33 : check 6 33 rows_6_33 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_33 : IsFlorentine 33 rows_6_33 := (check_correct check_6_33).2

/-- **F(33) ≥ 6.** -/
theorem florentine_6_33 : HasFlorentine 6 33 := hasFlorentine_of_check rows_6_33 check_6_33

end Florentinos.Seis
