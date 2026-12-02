-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_42.txt. No editar a mano.
import Florentinos.Check

/-!
# F(42) ≥ 6

Certificado `FR_6_42.txt` (6 filas, 42 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=42 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_42`), no el archivo. Filas:

```
  38 40 25 27 2 37 26 29 6 18 41 7 34 15 5 33 24 20 11 21 1 3 12 4 31 28 17 22 16 9 39 30 0 36 8 10 35 14 13 23 19 32
  32 19 23 13 14 35 10 8 36 0 30 39 9 16 22 17 28 31 4 12 3 1 21 11 20 24 33 5 15 34 7 41 18 6 29 26 37 2 27 25 40 38
  37 39 24 29 1 36 25 28 8 20 40 6 33 17 4 35 26 19 10 23 0 5 14 3 30 27 16 21 15 11 41 32 2 38 7 9 34 13 12 22 18 31
  31 18 22 12 13 34 9 7 38 2 32 41 11 15 21 16 27 30 3 14 5 0 23 10 19 26 35 4 17 33 6 40 20 8 28 25 36 1 29 24 39 37
  36 41 26 28 0 38 24 27 7 19 39 8 35 16 3 34 25 18 9 22 2 4 13 5 32 29 15 23 17 10 40 31 1 37 6 11 33 12 14 21 20 30
  30 20 21 14 12 33 11 6 37 1 31 40 10 17 23 15 29 32 5 13 4 2 22 9 18 25 34 3 16 35 8 39 19 7 27 24 38 0 28 26 41 36
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_42 : List Nat :=
  [3652713549292150650964593968423125211960905662310318817050131109669115894310,
    4368347782883864718667582703478871886072287521169998209845397103010272081120,
    3537840444890052475076544222911407033070540068409540196232359426552629660133,
    4253475972559206565711335758498122238163960309832512899632564646032826262687,
    3428269175764664764746172405420658122499131409288741599457148827632661539428,
    4143986230623540680254079138403734597060162792175365685482197602336918557982]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_42 : List (List Nat) := unpackRows 64 42 packed_6_42

theorem check_6_42 : check 6 42 rows_6_42 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_42 : IsFlorentine 42 rows_6_42 := (check_correct check_6_42).2

/-- **F(42) ≥ 6.** -/
theorem florentine_6_42 : HasFlorentine 6 42 := hasFlorentine_of_check rows_6_42 check_6_42

end Florentinos.Seis
