-- GENERADO POR gen.py desde florentinos/certificados/FR_4_44.txt. No editar a mano.
import Florentinos.Check

/-!
# F(44) ≥ 4

Certificado `FR_4_44.txt` (4 filas, 44 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=44 estructura=S1:4 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_44`), no el archivo. Filas:

```
  30 0 37 6 29 26 32 41 33 9 10 17 3 5 22 12 42 21 36 18 25 15 13 27 16 38 23 40 14 20 7 1 19 8 11 35 43 34 24 31 4 39 2 28
  29 3 36 5 28 25 35 40 32 8 9 16 2 4 21 15 41 20 39 17 24 14 12 26 19 37 22 43 13 23 6 0 18 11 10 34 42 33 27 30 7 38 1 31
  28 2 39 4 31 24 34 43 35 11 8 19 1 7 20 14 40 23 38 16 27 13 15 25 18 36 21 42 12 22 5 3 17 10 9 33 41 32 26 29 6 37 0 30
  31 1 38 7 30 27 33 42 34 10 11 18 0 6 23 13 43 22 37 19 26 12 14 24 17 39 20 41 15 21 4 2 16 9 8 32 40 35 25 28 5 36 3 29
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_44 : List Nat :=
  [12987605989798936748933991003041896827611983324793220009684218619353186057211934,
    14369766251078692434244545260083034566354626177604945088251945448337735050215645,
    13899246015447693290936458655731589814710861746122529998682223868928305535283356,
    13457673802152983143151023120065105773165526811383170331679788350506788450099295]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_44 : List (List Nat) := unpackRows 64 44 packed_4_44

theorem check_4_44 : check 4 44 rows_4_44 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_44 : IsFlorentine 44 rows_4_44 := (check_correct check_4_44).2

/-- **F(44) ≥ 4.** -/
theorem florentine_4_44 : HasFlorentine 4 44 := hasFlorentine_of_check rows_4_44 check_4_44

end Florentinos
