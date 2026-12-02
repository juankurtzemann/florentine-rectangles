-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_27.txt. No editar a mano.
import Florentinos.Check

/-!
# F(27) ≥ 6

Certificado `FR_6_27.txt` (6 filas, 27 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=27 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_27`), no el archivo. Filas:

```
  2 15 23 7 18 3 20 17 5 24 26 0 4 8 16 9 22 10 19 13 14 25 6 11 12 21 1
  1 21 12 11 6 25 14 13 19 10 22 9 16 8 4 0 26 24 5 17 20 3 18 7 23 15 2
  1 17 22 6 20 5 19 16 4 26 25 2 3 7 15 11 21 9 18 12 13 24 8 10 14 23 0
  0 23 14 10 8 24 13 12 18 9 21 11 15 7 3 2 25 26 4 16 19 5 20 6 22 17 1
  0 16 21 8 19 4 18 15 3 25 24 1 5 6 17 10 23 11 20 14 12 26 7 9 13 22 2
  2 22 13 9 7 26 12 14 20 11 23 10 17 6 5 1 24 25 3 15 18 4 19 8 21 16 0
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_27 : List Nat :=
  [2270787159775981492690279792672164273634,
    3391174898935320349028506800195809686177,
    997347755714231426200480265448368331297,
    2113747932580789213708701294322235292384,
    3675699410715525608396724615602899277312,
    708835677838293300752121534675183515330]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_27 : List (List Nat) := unpackRows 32 27 packed_6_27

theorem check_6_27 : check 6 27 rows_6_27 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_27 : IsFlorentine 27 rows_6_27 := (check_correct check_6_27).2

/-- **F(27) ≥ 6.** -/
theorem florentine_6_27 : HasFlorentine 6 27 := hasFlorentine_of_check rows_6_27 check_6_27

end Florentinos.Seis
