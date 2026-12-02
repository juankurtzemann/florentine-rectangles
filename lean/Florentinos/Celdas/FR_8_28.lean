-- GENERADO POR gen.py desde florentinos/certificados/FR_8_28.txt. No editar a mano.
import Florentinos.Check

/-!
# F(28) ≥ 8

Certificado `FR_8_28.txt` (8 filas, 28 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=28 estructura=Tc:4 (tc4.c -z: Z_4 con dos bases y media vuelta, semilla 1)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_8_28`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
  27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  12 4 6 19 26 14 25 18 3 7 16 10 27 5 22 0 17 11 20 24 9 2 13 1 8 21 23 15
  15 23 21 8 1 13 2 9 24 20 11 17 0 22 5 27 10 16 7 3 18 25 14 26 19 6 4 12
  16 20 9 21 19 27 3 13 17 26 5 15 25 23 4 2 12 22 1 10 14 24 0 8 6 18 7 11
  11 7 18 6 8 0 24 14 10 1 22 12 2 4 23 25 15 5 26 17 13 3 27 19 21 9 20 16
  17 9 7 2 24 15 19 5 11 23 14 0 21 1 26 6 27 13 4 16 22 8 12 3 25 20 18 10
  10 18 20 25 3 12 8 22 16 4 13 27 6 26 1 21 0 14 23 11 5 19 15 24 2 7 9 17
```
-/

namespace Florentinos

/-- Las 8 filas del certificado, empaquetadas en base 32. -/
def packed_8_28 : List Nat :=
  [1212501494925312236363414443023805295200288,
    1450360639862813679860543592133738391387,
    685552055788916026486129174215585474123916,
    528399799776259023557145812400353559467759,
    489419422890714414603535171515201791633040,
    724532432674460635439739815100737241958635,
    460945837239367131833596685125160211127601,
    753006018325807918209678301490778822464074]

/-- Las 8 filas del certificado. -/
noncomputable def rows_8_28 : List (List Nat) := unpackRows 32 28 packed_8_28

theorem check_8_28 : check 8 28 rows_8_28 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_8_28 : IsFlorentine 28 rows_8_28 := (check_correct check_8_28).2

/-- **F(28) ≥ 8.** -/
theorem florentine_8_28 : HasFlorentine 8 28 := hasFlorentine_of_check rows_8_28 check_8_28

end Florentinos
