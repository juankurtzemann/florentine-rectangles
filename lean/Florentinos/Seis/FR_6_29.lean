-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_29.txt. No editar a mano.
import Florentinos.Check

/-!
# F(29) ≥ 6

Certificado `FR_6_29.txt` (6 filas, 29 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=29 6 filas, metodo=clasico (tabla de multiplicar modulo 29) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_29`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 1 3 5 7 9 11 13 15 17 19 21 23 25 27
  0 3 6 9 12 15 18 21 24 27 1 4 7 10 13 16 19 22 25 28 2 5 8 11 14 17 20 23 26
  0 4 8 12 16 20 24 28 3 7 11 15 19 23 27 2 6 10 14 18 22 26 1 5 9 13 17 21 25
  0 5 10 15 20 25 1 6 11 16 21 26 2 7 12 17 22 27 3 8 13 18 23 28 4 9 14 19 24
  0 6 12 18 24 1 7 13 19 25 2 8 14 20 26 3 9 15 21 27 4 10 16 22 28 5 11 17 23
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_29 : List Nat :=
  [40238805592353902734050921420158437930666016,
    38753636297134381525909066363233675549806656,
    37268467001916046184387064230090944985471072,
    35783297707909666600663624709346294944374912,
    34298129654947169954981537670686915961530528,
    32812998907340711218017591855603768351076544]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_29 : List (List Nat) := unpackRows 32 29 packed_6_29

theorem check_6_29 : check 6 29 rows_6_29 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_29 : IsFlorentine 29 rows_6_29 := (check_correct check_6_29).2

/-- **F(29) ≥ 6.** -/
theorem florentine_6_29 : HasFlorentine 6 29 := hasFlorentine_of_check rows_6_29 check_6_29

end Florentinos.Seis
