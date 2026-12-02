-- GENERADO POR gen.py desde florentinos/certificados/FR_7_35.txt. No editar a mano.
import Florentinos.Check

/-!
# F(35) ≥ 7

Certificado `FR_7_35.txt` (7 filas, 35 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=35 estructura=S1:7 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_7_35`), no el archivo. Filas:

```
  34 7 10 14 27 19 5 23 22 13 6 3 30 12 32 20 4 26 0 16 28 24 18 9 25 15 29 2 11 1 33 17 21 31 8
  33 13 9 20 26 18 4 22 21 12 5 2 29 11 31 19 3 25 6 15 34 23 17 8 24 14 28 1 10 0 32 16 27 30 7
  32 12 8 19 25 17 3 21 27 11 4 1 28 10 30 18 2 24 5 14 33 22 16 7 23 20 34 0 9 6 31 15 26 29 13
  31 11 7 18 24 16 2 27 26 10 3 0 34 9 29 17 1 23 4 20 32 21 15 13 22 19 33 6 8 5 30 14 25 28 12
  30 10 13 17 23 15 1 26 25 9 2 6 33 8 28 16 0 22 3 19 31 27 14 12 21 18 32 5 7 4 29 20 24 34 11
  29 9 12 16 22 14 0 25 24 8 1 5 32 7 34 15 6 21 2 18 30 26 20 11 27 17 31 4 13 3 28 19 23 33 10
  28 8 11 15 21 20 6 24 23 7 0 4 31 13 33 14 5 27 1 17 29 25 19 10 26 16 30 3 12 2 34 18 22 32 9
```
-/

namespace Florentinos

/-- Las 7 filas del certificado, empaquetadas en base 64. -/
def packed_7_35 : List Nat :=
  [218275376600177555253311914247518220310001580826960476012847586,
    192200196354845801032071961658803028234097317496924192912741217,
    346058137521990600086091678674158081220428142048874915492037408,
    319939017564552061147789275685796137230020820091481921753215711,
    296632725742528141061610036959458200654423436707846571480634014,
    270513605787667691165263530582144019595009156158563468103959133,
    244394496557657016239898726669063457755258374865026275237212700]

/-- Las 7 filas del certificado. -/
noncomputable def rows_7_35 : List (List Nat) := unpackRows 64 35 packed_7_35

theorem check_7_35 : check 7 35 rows_7_35 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_7_35 : IsFlorentine 35 rows_7_35 := (check_correct check_7_35).2

/-- **F(35) ≥ 7.** -/
theorem florentine_7_35 : HasFlorentine 7 35 := hasFlorentine_of_check rows_7_35 check_7_35

end Florentinos
