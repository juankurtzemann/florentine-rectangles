-- GENERADO POR gen.py desde florentinos/certificados/FR_18_18.txt. No editar a mano.
import Florentinos.Check

/-!
# F(18) ≥ 18

Certificado `FR_18_18.txt` (18 filas, 18 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: clásico p=19: filas a*j mod p, j=1..p-1, símbolo x -> x-1

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_18_18`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17
  1 3 5 7 9 11 13 15 17 0 2 4 6 8 10 12 14 16
  2 5 8 11 14 17 1 4 7 10 13 16 0 3 6 9 12 15
  3 7 11 15 0 4 8 12 16 1 5 9 13 17 2 6 10 14
  4 9 14 0 5 10 15 1 6 11 16 2 7 12 17 3 8 13
  5 11 17 4 10 16 3 9 15 2 8 14 1 7 13 0 6 12
  6 13 1 8 15 3 10 17 5 12 0 7 14 2 9 16 4 11
  7 15 4 12 1 9 17 6 14 3 11 0 8 16 5 13 2 10
  8 17 7 16 6 15 5 14 4 13 3 12 2 11 1 10 0 9
  9 0 10 1 11 2 12 3 13 4 14 5 15 6 16 7 17 8
  10 2 13 5 16 8 0 11 3 14 6 17 9 1 12 4 15 7
  11 4 16 9 2 14 7 0 12 5 17 10 3 15 8 1 13 6
  12 6 0 13 7 1 14 8 2 15 9 3 16 10 4 17 11 5
  13 8 3 17 12 7 2 16 11 6 1 15 10 5 0 14 9 4
  14 10 6 2 17 13 9 5 1 16 12 8 4 0 15 11 7 3
  15 12 9 6 3 0 16 13 10 7 4 1 17 14 11 8 5 2
  16 14 12 10 8 6 4 2 0 17 15 13 11 9 7 5 3 1
  17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
```
-/

namespace Florentinos

/-- Las 18 filas del certificado, empaquetadas en base 32. -/
def packed_18_18 : List Nat :=
  [677582165103132179601393696,
    636360436427678022263608417,
    595138708458810045628784802,
    553917702665139276126596323,
    512718405252517807346694436,
    471496677261610772968129893,
    430992770197709000944125350,
    389771742519921089944359399,
    348550014529661667914554920,
    330320329594579127997868041,
    289098601604319705968063562,
    247877573926531794968297611,
    207373666862630022944293068,
    166151938871722988565728525,
    124952641459101519785826638,
    83731635665430750283638159,
    42509907696562773648814544,
    1288179021108616311029265]

/-- Las 18 filas del certificado. -/
noncomputable def rows_18_18 : List (List Nat) := unpackRows 32 18 packed_18_18

theorem check_18_18 : check 18 18 rows_18_18 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_18_18 : IsFlorentine 18 rows_18_18 := (check_correct check_18_18).2

/-- **F(18) ≥ 18.** -/
theorem florentine_18_18 : HasFlorentine 18 18 := hasFlorentine_of_check rows_18_18 check_18_18

end Florentinos
