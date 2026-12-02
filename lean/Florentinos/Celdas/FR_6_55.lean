-- GENERADO POR gen.py desde florentinos/certificados/FR_6_55.txt. No editar a mano.
import Florentinos.Check

/-!
# F(55) ≥ 6

Certificado `FR_6_55.txt` (6 filas, 55 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=55 estructura=S1pm:3 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_55`), no el archivo. Filas:

```
  0 15 2 46 25 6 8 23 52 10 44 14 22 37 26 21 30 53 34 41 36 51 4 27 35 16 42 54 45 13 32 24 1 48 39 38 31 50 33 18 29 40 19 17 47 7 49 20 11 9 28 43 5 12 3
  3 12 5 43 28 9 11 20 49 7 47 17 19 40 29 18 33 50 31 38 39 48 1 24 32 13 45 54 42 16 35 27 4 51 36 41 34 53 30 21 26 37 22 14 44 10 52 23 8 6 25 46 2 15 0
  2 17 1 45 24 8 7 22 51 9 43 13 21 36 25 23 32 52 33 40 38 53 3 29 34 15 44 54 47 12 31 26 0 50 41 37 30 49 35 20 28 39 18 16 46 6 48 19 10 11 27 42 4 14 5
  5 14 4 42 27 11 10 19 48 6 46 16 18 39 28 20 35 49 30 37 41 50 0 26 31 12 47 54 44 15 34 29 3 53 38 40 33 52 32 23 25 36 21 13 43 9 51 22 7 8 24 45 1 17 2
  1 16 0 47 26 7 6 21 53 11 42 12 23 38 24 22 31 51 35 39 37 52 5 28 33 17 43 54 46 14 30 25 2 49 40 36 32 48 34 19 27 41 20 15 45 8 50 18 9 10 29 44 3 13 4
  4 13 3 44 29 10 9 18 50 8 45 15 20 41 27 19 34 48 32 36 40 49 2 25 30 14 46 54 43 17 33 28 5 52 37 39 35 51 31 22 24 38 23 12 42 11 53 21 6 7 26 47 0 16 1
```
-/

namespace Florentinos

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_55 : List Nat :=
  [108982720580866071737107457832888913405147871971469068334778156810508281289067321985652916779230144,
    8032686938371050175116833295306592986776090023446155889122302535531241140277712001717418765079299,
    178393823204750278622758051749815363596176260524756505224626558223258672205506275635417140555945026,
    77443789562255257060767427212233043177804478576733592778970703948281632056716665651481642541794181,
    143675954954019812767611237228072147736821708451187187373637995279705222713312889233950800193782785,
    42725921311524791205620612690489827318449926503164274927982141004728182564523279250015302179631940]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_55 : List (List Nat) := unpackRows 64 55 packed_6_55

theorem check_6_55 : check 6 55 rows_6_55 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_55 : IsFlorentine 55 rows_6_55 := (check_correct check_6_55).2

/-- **F(55) ≥ 6.** -/
theorem florentine_6_55 : HasFlorentine 6 55 := hasFlorentine_of_check rows_6_55 check_6_55

end Florentinos
