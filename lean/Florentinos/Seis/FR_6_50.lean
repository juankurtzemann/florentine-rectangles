-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_50.txt. No editar a mano.
import Florentinos.Check

/-!
# F(50) ≥ 6

Certificado `FR_6_50.txt` (6 filas, 50 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=50 6 filas, metodo=previo (6 filas de certificados/FR_6_50.txt) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_50`), no el archivo. Filas:

```
  14 23 18 40 8 47 41 2 3 19 4 12 6 0 21 26 11 30 7 24 10 34 42 13 20 45 38 17 9 35 49 32 5 36 1 46 25 31 37 29 44 28 27 16 22 33 15 43 48 39
  13 22 17 39 7 46 40 1 2 18 3 11 5 49 20 25 10 29 6 23 9 33 41 12 19 44 37 16 8 34 48 31 4 35 0 45 24 30 36 28 43 27 26 15 21 32 14 42 47 38
  12 21 16 38 6 45 39 0 1 17 2 10 4 48 19 24 9 28 5 22 8 32 40 11 18 43 36 15 7 33 47 30 3 34 49 44 23 29 35 27 42 26 25 14 20 31 13 41 46 37
  39 48 43 15 33 22 16 27 28 44 29 37 31 25 46 1 36 5 32 49 35 9 17 38 45 20 13 42 34 10 24 7 30 11 26 21 0 6 12 4 19 3 2 41 47 8 40 18 23 14
  38 47 42 14 32 21 15 26 27 43 28 36 30 24 45 0 35 4 31 48 34 8 16 37 44 19 12 41 33 9 23 6 29 10 25 20 49 5 11 3 18 2 1 40 46 7 39 17 22 13
  37 46 41 13 31 20 14 25 26 42 27 35 29 23 44 49 34 3 30 47 33 7 15 36 43 18 11 40 32 8 22 5 28 9 24 19 48 4 10 2 17 1 0 39 45 6 38 16 21 12
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_50 : List Nat :=
  [1265526336993337360977043051890100235078969493680740303374637579908999807541003814443230670,
    1233192432607075677068020104455030740459104916003503220031206779140708502512165461568591245,
    1200858528220813993158997158305511681246432558759835810560706060375068019764378512251225420,
    457184799682380628739926531124108788704842188253218044287909430346945090079567522352249895,
    424850895296118944830908849303622721944312506477365144466094574318312239761109020342660070,
    392516990909857260921885901868553227324447928800128061122663835431911326256101547740404645]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_50 : List (List Nat) := unpackRows 64 50 packed_6_50

theorem check_6_50 : check 6 50 rows_6_50 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_50 : IsFlorentine 50 rows_6_50 := (check_correct check_6_50).2

/-- **F(50) ≥ 6.** -/
theorem florentine_6_50 : HasFlorentine 6 50 := hasFlorentine_of_check rows_6_50 check_6_50

end Florentinos.Seis
