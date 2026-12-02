-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_40.txt. No editar a mano.
import Florentinos.Check

/-!
# F(40) ≥ 6

Certificado `FR_6_40.txt` (6 filas, 40 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=40 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_40`), no el archivo. Filas:

```
  1 27 31 10 8 32 26 15 33 39 38 4 5 6 25 29 24 37 28 30 3 22 21 19 12 0 13 23 34 2 16 11 35 18 7 17 36 14 9 20
  20 9 14 36 17 7 18 35 11 16 2 34 23 13 0 12 19 21 22 3 30 28 37 24 29 25 6 5 4 38 39 33 15 26 32 8 10 31 27 1
  0 29 30 9 7 31 25 17 35 39 37 3 4 8 24 28 26 36 27 32 5 21 23 18 14 2 12 22 33 1 15 10 34 20 6 16 38 13 11 19
  19 11 13 38 16 6 20 34 10 15 1 33 22 12 2 14 18 23 21 5 32 27 36 26 28 24 8 4 3 37 39 35 17 25 31 7 9 30 29 0
  2 28 32 11 6 30 24 16 34 39 36 5 3 7 26 27 25 38 29 31 4 23 22 20 13 1 14 21 35 0 17 9 33 19 8 15 37 12 10 18
  18 10 12 37 15 8 19 33 9 17 0 35 21 14 1 13 20 22 23 4 31 29 38 25 27 26 7 3 5 36 39 34 16 24 30 6 11 32 28 2
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_40 : List Nat :=
  [556120119280156449058165061556768669140748955088468988707679713563899585,
    39463689054289722924630439858644040411842014652639167843301751925039700,
    529369321153841090090788855586490935853132762171983708718975476167993152,
    12712574989913281829345714270408654781328402506508154168285410990019283,
    501324129726555321931555155196388577532393213402006832979089524505052930,
    67508875543856618581312293534394085171233074615096501559969988708975250]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_40 : List (List Nat) := unpackRows 64 40 packed_6_40

theorem check_6_40 : check 6 40 rows_6_40 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_40 : IsFlorentine 40 rows_6_40 := (check_correct check_6_40).2

/-- **F(40) ≥ 6.** -/
theorem florentine_6_40 : HasFlorentine 6 40 := hasFlorentine_of_check rows_6_40 check_6_40

end Florentinos.Seis
