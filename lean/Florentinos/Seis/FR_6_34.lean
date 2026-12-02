-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_34.txt. No editar a mano.
import Florentinos.Check

/-!
# F(34) ≥ 6

Certificado `FR_6_34.txt` (6 filas, 34 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=34 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_34`), no el archivo. Filas:

```
  22 25 3 30 17 33 11 6 19 16 24 29 9 13 8 15 23 20 14 18 5 0 10 21 4 1 28 31 7 27 32 26 12 2
  2 12 26 32 27 7 31 28 1 4 21 10 0 5 18 14 20 23 15 8 13 9 29 24 16 19 6 11 33 17 30 3 25 22
  21 24 5 32 16 33 10 8 18 15 26 28 11 12 7 17 22 19 13 20 4 2 9 23 3 0 27 30 6 29 31 25 14 1
  1 14 25 31 29 6 30 27 0 3 23 9 2 4 20 13 19 22 17 7 12 11 28 26 15 18 8 10 33 16 32 5 24 21
  23 26 4 31 15 33 9 7 20 17 25 27 10 14 6 16 21 18 12 19 3 1 11 22 5 2 29 32 8 28 30 24 13 0
  0 13 24 30 28 8 32 29 2 5 22 11 1 3 19 12 18 21 16 6 14 10 27 25 17 20 7 9 33 15 31 4 26 23
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_34 : List Nat :=
  [881394004715796446051545188809338900385262348951209102554710,
    8995427420299961254772534611769591100835484913858597695365890,
    492114132422068389561776553803714006681787347377701863314965,
    8587615007969231976943808880640416831350938397381924656878465,
    84002884226701468983108697296824543242792641206966602712727,
    9403538597408166915778397722294910583397340124011553032340288]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_34 : List (List Nat) := unpackRows 64 34 packed_6_34

theorem check_6_34 : check 6 34 rows_6_34 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_34 : IsFlorentine 34 rows_6_34 := (check_correct check_6_34).2

/-- **F(34) ≥ 6.** -/
theorem florentine_6_34 : HasFlorentine 6 34 := hasFlorentine_of_check rows_6_34 check_6_34

end Florentinos.Seis
