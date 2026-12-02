-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_39.txt. No editar a mano.
import Florentinos.Check

/-!
# F(39) ≥ 4

Certificado `FR_4_39.txt` (4 filas, 39 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_39`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38
  38 37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  37 18 38 0 19 1 20 2 21 3 22 4 23 5 24 6 25 7 26 8 27 9 28 10 29 11 30 12 31 13 32 14 33 15 34 16 35 17 36
  36 17 35 16 34 15 33 14 32 13 31 12 30 11 29 10 28 9 27 8 26 7 25 6 24 5 23 4 22 3 21 2 20 1 19 0 38 18 37
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_39 : List Nat :=
  [16644876803093796062818211920815240017853871272767684582014533099069504,
    6955652654865773532310159599170597583724977548168693933144393271654,
    15647222192304355960637787029383432613652825646897273296803684199589029,
    16085610543075432233046907658838696373427793052415577248226473494590564]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_39 : List (List Nat) := unpackRows 64 39 packed_4_39

theorem check_4_39 : check 4 39 rows_4_39 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_39 : IsFlorentine 39 rows_4_39 := (check_correct check_4_39).2

/-- **F(39) ≥ 4.** -/
theorem florentine_4_39 : HasFlorentine 4 39 := hasFlorentine_of_check rows_4_39 check_4_39

end Florentinos
