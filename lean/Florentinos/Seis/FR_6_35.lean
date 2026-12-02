-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_35.txt. No editar a mano.
import Florentinos.Check

/-!
# F(35) ≥ 6

Certificado `FR_6_35.txt` (6 filas, 35 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=35 6 filas, metodo=previo (6 filas de certificados/FR_6_35.txt) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_35`), no el archivo. Filas:

```
  10 28 6 9 33 13 22 20 1 4 12 7 0 31 2 32 25 34 8 15 19 14 17 24 29 21 18 3 5 30 16 26 23 11 27
  9 27 5 8 32 12 21 19 0 3 11 6 33 30 1 31 24 34 7 14 18 13 16 23 28 20 17 2 4 29 15 25 22 10 26
  8 26 4 7 31 11 20 18 33 2 10 5 32 29 0 30 23 34 6 13 17 12 15 22 27 19 16 1 3 28 14 24 21 9 25
  27 11 23 26 16 30 5 3 18 21 29 24 17 14 19 15 8 34 25 32 2 31 0 7 12 4 1 20 22 13 33 9 6 28 10
  26 10 22 25 15 29 4 2 17 20 28 23 16 13 18 14 7 34 24 31 1 30 33 6 11 3 0 19 21 12 32 8 5 27 9
  25 9 21 24 14 28 3 1 16 19 27 22 15 12 17 13 6 34 23 30 0 29 32 5 10 2 33 18 20 11 31 7 4 26 8
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_35 : List Nat :=
  [698763263394265790355756921410358715475430642291528148487268106,
    672644143436786329369170108988818539967155038437272657787377353,
    646525023479306868382583296567278364458718874132169748358383240,
    268397249611084434840117047127099943205060019104427219337442011,
    242278129653604973853715348313164758220747930576197042607317658,
    216159009696128618558107864060325765542581288362940752826815065]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_35 : List (List Nat) := unpackRows 64 35 packed_6_35

theorem check_6_35 : check 6 35 rows_6_35 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_35 : IsFlorentine 35 rows_6_35 := (check_correct check_6_35).2

/-- **F(35) ≥ 6.** -/
theorem florentine_6_35 : HasFlorentine 6 35 := hasFlorentine_of_check rows_6_35 check_6_35

end Florentinos.Seis
