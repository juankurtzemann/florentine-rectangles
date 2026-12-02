-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_52.txt. No editar a mano.
import Florentinos.Check

/-!
# F(52) ≥ 6

Certificado `FR_6_52.txt` (6 filas, 52 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=52 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_52`), no el archivo. Filas:

```
  35 18 39 32 5 38 50 8 9 45 21 34 48 30 49 6 20 12 15 22 4 29 36 23 2 24 47 37 31 16 1 11 26 7 40 46 19 25 14 44 42 41 17 43 0 33 51 3 13 28 10 27
  27 10 28 13 3 51 33 0 43 17 41 42 44 14 25 19 46 40 7 26 11 1 16 31 37 47 24 2 23 36 29 4 22 15 12 20 6 49 30 48 34 21 45 9 8 50 38 5 32 39 18 35
  34 20 41 31 4 37 49 7 11 47 23 33 50 32 48 8 19 14 17 21 3 28 38 22 1 26 46 36 30 15 0 10 25 6 39 45 18 24 13 43 44 40 16 42 2 35 51 5 12 27 9 29
  29 9 27 12 5 51 35 2 42 16 40 44 43 13 24 18 45 39 6 25 10 0 15 30 36 46 26 1 22 38 28 3 21 17 14 19 8 48 32 50 33 23 47 11 7 49 37 4 31 41 20 34
  33 19 40 30 3 36 48 6 10 46 22 35 49 31 50 7 18 13 16 23 5 27 37 21 0 25 45 38 32 17 2 9 24 8 41 47 20 26 12 42 43 39 15 44 1 34 51 4 14 29 11 28
  28 11 29 14 4 51 34 1 44 15 39 43 42 12 26 20 47 41 8 24 9 2 17 32 38 45 25 0 21 37 27 5 23 16 13 18 7 50 31 49 35 22 46 10 6 48 36 3 30 40 19 33
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_52 : List Nat :=
  [3541266224877965867954106382710441470211424188398613777219208293924449105085949507810304881827,
    4600884511267228505294691769030745754688707046852693982876556823906832100292036447173250237083,
    3799937483407283192799174245826886494789421214057088692626751384558539922373788792703684613410,
    4474651432891496196852839278371771668093128725934467006272830796228378761583396868715281756765,
    3673705897122676897431020825004181788676663046260339407228487608536883873417769193437251929313,
    4342211760525368339566781847092022190607437504277354900194307741370963334162713141314126992092]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_52 : List (List Nat) := unpackRows 64 52 packed_6_52

theorem check_6_52 : check 6 52 rows_6_52 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_52 : IsFlorentine 52 rows_6_52 := (check_correct check_6_52).2

/-- **F(52) ≥ 6.** -/
theorem florentine_6_52 : HasFlorentine 6 52 := hasFlorentine_of_check rows_6_52 check_6_52

end Florentinos.Seis
