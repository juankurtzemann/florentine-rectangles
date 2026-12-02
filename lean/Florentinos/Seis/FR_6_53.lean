-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_53.txt. No editar a mano.
import Florentinos.Check

/-!
# F(53) ≥ 6

Certificado `FR_6_53.txt` (6 filas, 53 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=53 6 filas, metodo=clasico (tabla de multiplicar modulo 53) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_53`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51
  0 3 6 9 12 15 18 21 24 27 30 33 36 39 42 45 48 51 1 4 7 10 13 16 19 22 25 28 31 34 37 40 43 46 49 52 2 5 8 11 14 17 20 23 26 29 32 35 38 41 44 47 50
  0 4 8 12 16 20 24 28 32 36 40 44 48 52 3 7 11 15 19 23 27 31 35 39 43 47 51 2 6 10 14 18 22 26 30 34 38 42 46 50 1 5 9 13 17 21 25 29 33 37 41 45 49
  0 5 10 15 20 25 30 35 40 45 50 2 7 12 17 22 27 32 37 42 47 52 4 9 14 19 24 29 34 39 44 49 1 6 11 16 21 26 31 36 41 46 51 3 8 13 18 23 28 33 38 43 48
  0 6 12 18 24 30 36 42 48 1 7 13 19 25 31 37 43 49 2 8 14 20 26 32 38 44 50 3 9 15 21 27 33 39 45 51 4 10 16 22 28 34 40 46 52 5 11 17 23 29 35 41 47
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_53 : List Nat :=
  [440624687745085696639184686804313629083135381123585148751358104410290350335827525908616832622656,
    432014006824265701346083062390427805491892430169141553777570972550973872385025920267436999327872,
    423403325903445706052981437976630577955545249536528323267893867878864099432337673706727518003392,
    414792644982625710759881299957805892505747288802283930186394105964534139719965113397777225777408,
    406181964061805715856427759280691500275778421949905644367455408100929787346841373572654838882624,
    397571283140987316178315825084067209542323924665935371814301068189751211960889767796060314976640]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_53 : List (List Nat) := unpackRows 64 53 packed_6_53

theorem check_6_53 : check 6 53 rows_6_53 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_53 : IsFlorentine 53 rows_6_53 := (check_correct check_6_53).2

/-- **F(53) ≥ 6.** -/
theorem florentine_6_53 : HasFlorentine 6 53 := hasFlorentine_of_check rows_6_53 check_6_53

end Florentinos.Seis
