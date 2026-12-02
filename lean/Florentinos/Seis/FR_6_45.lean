-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_45.txt. No editar a mano.
import Florentinos.Check

/-!
# F(45) ≥ 6

Certificado `FR_6_45.txt` (6 filas, 45 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=45 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_45`), no el archivo. Filas:

```
  2 16 13 15 18 12 11 29 34 32 25 1 7 26 24 43 23 35 8 17 9 37 44 38 41 22 27 14 0 30 4 20 33 42 40 3 36 31 21 19 39 10 5 28 6
  6 28 5 10 39 19 21 31 36 3 40 42 33 20 4 30 0 14 27 22 41 38 44 37 9 17 8 35 23 43 24 26 7 1 25 32 34 29 11 12 18 15 13 16 2
  1 15 12 17 20 14 10 28 33 31 24 0 6 25 26 42 22 34 7 16 11 36 43 37 40 21 29 13 2 32 3 19 35 44 39 5 38 30 23 18 41 9 4 27 8
  8 27 4 9 41 18 23 30 38 5 39 44 35 19 3 32 2 13 29 21 40 37 43 36 11 16 7 34 22 42 26 25 6 0 24 31 33 28 10 14 20 17 12 15 1
  0 17 14 16 19 13 9 27 35 30 26 2 8 24 25 44 21 33 6 15 10 38 42 36 39 23 28 12 1 31 5 18 34 43 41 4 37 32 22 20 40 11 3 29 7
  7 29 3 11 40 20 22 32 37 4 41 43 34 18 5 31 1 12 28 23 39 36 42 38 10 15 6 33 21 44 25 24 8 2 26 30 35 27 9 13 19 16 14 17 0
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_45 : List Nat :=
  [190862748313944737139526567173390409028585982602366210029108224414123193238606850,
    66792052785856670022621332835199285287252887343808289086567978498242566039295750,
    249677783069655222702875364581202289118233671778806945233103379549170430244078529,
    36679102323471312797309720539481612338606186173047679858181596108433767394461384,
    220954332377596685524627004459973906537241205830052536034351794426427630925440064,
    7977023330667474772523907540068743594096608590254077432821104409013984267351879]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_45 : List (List Nat) := unpackRows 64 45 packed_6_45

theorem check_6_45 : check 6 45 rows_6_45 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_45 : IsFlorentine 45 rows_6_45 := (check_correct check_6_45).2

/-- **F(45) ≥ 6.** -/
theorem florentine_6_45 : HasFlorentine 6 45 := hasFlorentine_of_check rows_6_45 check_6_45

end Florentinos.Seis
