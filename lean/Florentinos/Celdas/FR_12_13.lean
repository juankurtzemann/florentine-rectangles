-- GENERADO POR gen.py desde florentinos/certificados/FR_12_13.txt. No editar a mano.
import Florentinos.Check

/-!
# F(13) ≥ 12

Certificado `FR_12_13.txt` (12 filas, 13 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: clásico p=13: filas a*j mod p, j=0..p-1

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_12_13`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12
  0 2 4 6 8 10 12 1 3 5 7 9 11
  0 3 6 9 12 2 5 8 11 1 4 7 10
  0 4 8 12 3 7 11 2 6 10 1 5 9
  0 5 10 2 7 12 4 9 1 6 11 3 8
  0 6 12 5 11 4 10 3 9 2 8 1 7
  0 7 1 8 2 9 3 10 4 11 5 12 6
  0 8 3 11 6 1 9 4 12 7 2 10 5
  0 9 5 1 10 6 2 11 7 3 12 8 4
  0 10 7 4 1 11 8 5 2 12 9 6 3
  0 11 9 7 5 3 1 12 10 8 6 4 2
  0 12 11 10 9 8 7 6 5 4 3 2 1
```
-/

namespace Florentinos

/-- Las 12 filas del certificado, empaquetadas en base 16. -/
def packed_12_13 : List Nat :=
  [3582863703552528,
    3262607962694688,
    2942411314337328,
    2623048925825088,
    2317090107632208,
    1996890187717728,
    1906229489336688,
    1586029569422208,
    1280070751229328,
    960708362717088,
    640511714359728,
    320255973501888]

/-- Las 12 filas del certificado. -/
noncomputable def rows_12_13 : List (List Nat) := unpackRows 16 13 packed_12_13

theorem check_12_13 : check 12 13 rows_12_13 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_12_13 : IsFlorentine 13 rows_12_13 := (check_correct check_12_13).2

/-- **F(13) ≥ 12.** -/
theorem florentine_12_13 : HasFlorentine 12 13 := hasFlorentine_of_check rows_12_13 check_12_13

end Florentinos
