-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_28.txt. No editar a mano.
import Florentinos.Check

/-!
# F(28) ≥ 6

Certificado `FR_6_28.txt` (6 filas, 28 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=28 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_28`), no el archivo. Filas:

```
  0 10 16 9 25 7 17 24 5 18 6 15 1 20 2 23 12 14 11 4 8 21 22 13 26 19 27 3
  3 27 19 26 13 22 21 8 4 11 14 12 23 2 20 1 15 6 18 5 24 17 7 25 9 16 10 0
  2 9 15 11 24 6 16 26 4 20 8 17 0 19 1 22 14 13 10 3 7 23 21 12 25 18 27 5
  5 27 18 25 12 21 23 7 3 10 13 14 22 1 19 0 17 8 20 4 26 16 6 24 11 15 9 2
  1 11 17 10 26 8 15 25 3 19 7 16 2 18 0 21 13 12 9 5 6 22 23 14 24 20 27 4
  4 27 20 24 14 23 22 6 5 9 12 13 21 0 18 2 16 7 19 3 25 15 8 26 10 17 11 1
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_28 : List Nat :=
  [168262224493110409049576514828301931692352,
    14304870728778833675555198718703262584675,
    255330603144381770046376604113000112438562,
    100016107478466119621891702317534587702117,
    211858287173379742729110678065056596706657,
    59266050442712757881894713450311101207396]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_28 : List (List Nat) := unpackRows 32 28 packed_6_28

theorem check_6_28 : check 6 28 rows_6_28 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_28 : IsFlorentine 28 rows_6_28 := (check_correct check_6_28).2

/-- **F(28) ≥ 6.** -/
theorem florentine_6_28 : HasFlorentine 6 28 := hasFlorentine_of_check rows_6_28 check_6_28

end Florentinos.Seis
