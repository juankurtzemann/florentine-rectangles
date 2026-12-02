-- GENERADO POR gen.py desde florentinos/certificados/FR_8_24.txt. No editar a mano.
import Florentinos.Check

/-!
# F(24) ≥ 8

Certificado `FR_8_24.txt` (8 filas, 24 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=24 estructura=S1:8 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_24`), no el archivo. Filas:

```
  0 8 16 11 1 2 22 3 14 9 19 21 17 23 13 10 7 18 6 5 15 20 12 4
  7 15 23 10 0 1 21 2 13 8 18 20 16 22 12 9 6 17 5 4 14 19 11 3
  6 14 22 9 7 0 20 1 12 15 17 19 23 21 11 8 5 16 4 3 13 18 10 2
  5 13 21 8 6 7 19 0 11 14 16 18 22 20 10 15 4 23 3 2 12 17 9 1
  4 12 20 15 5 6 18 7 10 13 23 17 21 19 9 14 3 22 2 1 11 16 8 0
  3 11 19 14 4 5 17 6 9 12 22 16 20 18 8 13 2 21 1 0 10 23 15 7
  2 10 18 13 3 4 16 5 8 11 21 23 19 17 15 12 1 20 0 7 9 22 14 6
  1 9 17 12 2 3 23 4 15 10 20 22 18 16 14 11 0 19 7 6 8 21 13 5
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 32. -/
def packed_8_24 : List Nat :=
  [182560907395112737402923036060270848,
    139682584950438031825380872825429479,
    96804262505763335471492221430454726,
    53925940370875871170198784482497957,
    11047617926201165601664095380558212,
    311185406698483510233917845894810979,
    268307401166468306734922172277901634,
    225429088625313915440431012919002401]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_24 : List (List Nat) := unpackRows 32 24 packed_8_24

theorem check_8_24 : check 8 24 rows_8_24 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_24 : IsFlorentine 24 rows_8_24 := (check_correct check_8_24).2

/-- **F(24) ≥ 8.** -/
theorem florentine_8_24 : HasFlorentine 8 24 := hasFlorentine_of_check rows_8_24 check_8_24

end Florentinos
