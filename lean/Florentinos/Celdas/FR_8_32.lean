-- GENERADO POR gen.py desde florentinos/certificados/FR_8_32.txt. No editar a mano.
import Florentinos.Check

/-!
# F(32) ≥ 8

Certificado `FR_8_32.txt` (8 filas, 32 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=32 estructura=S1:8 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_32`), no el archivo. Filas:

```
  4 12 10 1 19 25 30 21 22 11 7 13 28 20 27 6 2 31 16 24 9 3 15 18 17 26 29 23 5 14 8 0
  3 11 9 0 18 24 29 20 21 10 6 12 27 19 26 5 1 30 23 31 8 2 14 17 16 25 28 22 4 13 15 7
  2 10 8 7 17 31 28 19 20 9 5 11 26 18 25 4 0 29 22 30 15 1 13 16 23 24 27 21 3 12 14 6
  1 9 15 6 16 30 27 18 19 8 4 10 25 17 24 3 7 28 21 29 14 0 12 23 22 31 26 20 2 11 13 5
  0 8 14 5 23 29 26 17 18 15 3 9 24 16 31 2 6 27 20 28 13 7 11 22 21 30 25 19 1 10 12 4
  7 15 13 4 22 28 25 16 17 14 2 8 31 23 30 1 5 26 19 27 12 6 10 21 20 29 24 18 0 9 11 3
  6 14 12 3 21 27 24 23 16 13 1 15 30 22 29 0 4 25 18 26 11 5 9 20 19 28 31 17 7 8 10 2
  5 13 11 2 20 26 31 22 23 12 0 14 29 21 28 7 3 24 17 25 10 4 8 19 18 27 30 16 6 15 9 1
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 32. -/
def packed_8_32 : List Nat :=
  [12050413783405719745161258931652037945007843716,
    341698590550330647438987995150037113631294891363,
    294553376453516000314095193871480749195305132354,
    247408162686682193001612627622016192533414231329,
    200262948579234036287789365405854190011583478016,
    153117734471785555055412435622603434335664223719,
    105983681625972080604637104222393394091902742982,
    59195279441700089342525047858588647445848206757]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_32 : List (List Nat) := unpackRows 32 32 packed_8_32

theorem check_8_32 : check 8 32 rows_8_32 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_32 : IsFlorentine 32 rows_8_32 := (check_correct check_8_32).2

/-- **F(32) ≥ 8.** -/
theorem florentine_8_32 : HasFlorentine 8 32 := hasFlorentine_of_check rows_8_32 check_8_32

end Florentinos
