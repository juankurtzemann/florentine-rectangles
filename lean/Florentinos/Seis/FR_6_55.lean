-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_55.txt. No editar a mano.
import Florentinos.Check

/-!
# F(55) ≥ 6

Certificado `FR_6_55.txt` (6 filas, 55 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=55 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_55`), no el archivo. Filas:

```
  41 30 19 52 25 43 12 51 27 4 15 22 39 53 11 29 33 49 16 40 47 34 36 14 38 9 28 8 54 46 48 20 2 5 18 44 35 31 13 26 17 24 3 7 6 0 1 45 10 21 37 50 23 32 42
  42 32 23 50 37 21 10 45 1 0 6 7 3 24 17 26 13 31 35 44 18 5 2 20 48 46 54 8 28 9 38 14 36 34 47 40 16 49 33 29 11 53 39 22 15 4 27 51 12 43 25 52 19 30 41
  40 32 18 51 24 42 14 53 29 3 17 21 41 52 10 28 35 48 15 39 46 33 38 13 37 11 27 7 54 45 50 19 1 4 20 43 34 30 12 25 16 26 5 6 8 2 0 47 9 23 36 49 22 31 44
  44 31 22 49 36 23 9 47 0 2 8 6 5 26 16 25 12 30 34 43 20 4 1 19 50 45 54 7 27 11 37 13 38 33 46 39 15 48 35 28 10 52 41 21 17 3 29 53 14 42 24 51 18 32 40
  39 31 20 53 26 44 13 52 28 5 16 23 40 51 9 27 34 50 17 41 45 35 37 12 36 10 29 6 54 47 49 18 0 3 19 42 33 32 14 24 15 25 4 8 7 1 2 46 11 22 38 48 21 30 43
  43 30 21 48 38 22 11 46 2 1 7 8 4 25 15 24 14 32 33 42 19 3 0 18 49 47 54 6 29 10 36 12 37 35 45 41 17 50 34 27 9 51 40 23 16 5 28 52 13 44 26 53 20 31 39
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_55 : List Nat :=
  [1452669684070658234122671980925610604001993071728295846504395926691666776101536547956979160031770537,
    1417392760177975760434211817619076154253586431250088657605450130996799024389012586516758579376650282,
    1520478796417625076253596162205838799828332595968238176330309944672784873512578660692946197756586024,
    1384276484983685868049525730813718567618063253664233429688383395840647430797684139977029569363666924,
    1485760537057479118196304828697217260225229938366897910890711608572040054752570621638854912540755943,
    1349583647926518297501036180741726705448983833291806207142268847897164342422980684950297015719385003]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_55 : List (List Nat) := unpackRows 64 55 packed_6_55

theorem check_6_55 : check 6 55 rows_6_55 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_55 : IsFlorentine 55 rows_6_55 := (check_correct check_6_55).2

/-- **F(55) ≥ 6.** -/
theorem florentine_6_55 : HasFlorentine 6 55 := hasFlorentine_of_check rows_6_55 check_6_55

end Florentinos.Seis
