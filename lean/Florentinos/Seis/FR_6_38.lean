-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_38.txt. No editar a mano.
import Florentinos.Check

/-!
# F(38) ≥ 6

Certificado `FR_6_38.txt` (6 filas, 38 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=38 6 filas, metodo=previo (6 filas de certificados/FR_6_38.txt) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_38`), no el archivo. Filas:

```
  0 26 31 8 10 32 23 35 21 11 18 36 9 25 3 20 33 34 5 24 15 14 1 22 6 28 17 37 30 2 16 4 13 29 27 12 7 19
  37 25 30 7 9 31 22 34 20 10 17 35 8 24 2 19 32 33 4 23 14 13 0 21 5 27 16 36 29 1 15 3 12 28 26 11 6 18
  36 24 29 6 8 30 21 33 19 9 16 34 7 23 1 18 31 32 3 22 13 12 37 20 4 26 15 35 28 0 14 2 11 27 25 10 5 17
  19 7 12 27 29 13 4 16 2 30 37 17 28 6 22 1 14 15 24 5 34 33 20 3 25 9 36 18 11 21 35 23 32 10 8 31 26 0
  18 6 11 26 28 12 3 15 1 29 36 16 27 5 21 0 13 14 23 4 33 32 19 2 24 8 35 17 10 20 34 22 31 9 7 30 25 37
  17 5 10 25 27 11 2 14 0 28 35 15 26 4 20 37 12 13 22 3 32 31 18 1 23 7 34 16 9 19 33 21 30 8 6 29 24 36
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_38 : List Nat :=
  [128817384694888455245393929980910437316543366934958262112835183179392,
    121970414112754959424526116625476880320064092160979704022396171052645,
    115123443530621463603658303476935002411515403172732907250472231491108,
    2789340133251453426360167763157598801882693862394229739405802521043,
    252061862889049035654828997734410533204956291102551110219451087761810,
    245214892306915539833961184378976976208524058050065396579458242355537]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_38 : List (List Nat) := unpackRows 64 38 packed_6_38

theorem check_6_38 : check 6 38 rows_6_38 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_38 : IsFlorentine 38 rows_6_38 := (check_correct check_6_38).2

/-- **F(38) ≥ 6.** -/
theorem florentine_6_38 : HasFlorentine 6 38 := hasFlorentine_of_check rows_6_38 check_6_38

end Florentinos.Seis
