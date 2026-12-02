-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_43.txt. No editar a mano.
import Florentinos.Check

/-!
# F(43) ≥ 6

Certificado `FR_6_43.txt` (6 filas, 43 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=43 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_43`), no el archivo. Filas:

```
  17 22 34 23 7 9 33 8 14 10 40 5 42 19 36 29 15 4 3 35 2 11 28 12 38 1 24 16 26 6 31 32 13 0 18 37 41 20 21 30 25 39 27
  27 39 25 30 21 20 41 37 18 0 13 32 31 6 26 16 24 1 38 12 28 11 2 35 3 4 15 29 36 19 42 5 40 10 14 8 33 9 7 23 34 22 17
  16 21 33 22 6 11 35 7 13 9 39 4 42 18 38 28 17 3 5 34 1 10 27 14 37 0 26 15 25 8 30 31 12 2 20 36 40 19 23 32 24 41 29
  29 41 24 32 23 19 40 36 20 2 12 31 30 8 25 15 26 0 37 14 27 10 1 34 5 3 17 28 38 18 42 4 39 9 13 7 35 11 6 22 33 21 16
  15 23 35 21 8 10 34 6 12 11 41 3 42 20 37 27 16 5 4 33 0 9 29 13 36 2 25 17 24 7 32 30 14 1 19 38 39 18 22 31 26 40 28
  28 40 26 31 22 18 39 38 19 1 14 30 32 7 24 17 25 2 36 13 29 9 0 33 4 5 16 27 37 20 42 3 41 11 12 6 34 10 8 21 35 23 15
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_43 : List Nat :=
  [199854209445559965548155202505492612451332583701750085276850857197334274385297,
    125577526326385533179259609977697541032177138725670786787404506128200804964827,
    214552666247293520215385660962474962591438880039912808289621409274610495133008,
    118225647665187068440434811826884990448512256678136110850340494804496538503773,
    207206088106758430286687294008273809819791366305318156039937378239307387909583,
    111218305455161933017775724540068170604292907297485913890643884894646915934748]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_43 : List (List Nat) := unpackRows 64 43 packed_6_43

theorem check_6_43 : check 6 43 rows_6_43 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_43 : IsFlorentine 43 rows_6_43 := (check_correct check_6_43).2

/-- **F(43) ≥ 6.** -/
theorem florentine_6_43 : HasFlorentine 6 43 := hasFlorentine_of_check rows_6_43 check_6_43

end Florentinos.Seis
