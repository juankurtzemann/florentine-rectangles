-- GENERADO POR gen.py desde florentinos/certificados/FR_5_20.txt. No editar a mano.
import Florentinos.Check

/-!
# F(20) ≥ 5

Certificado `FR_5_20.txt` (5 filas, 20 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=20 estructura=S1:5 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_5_20`), no el archivo. Filas:

```
  7 1 17 10 9 8 15 14 12 16 11 2 3 0 19 5 13 18 4 6
  6 0 16 14 8 7 19 13 11 15 10 1 2 4 18 9 12 17 3 5
  5 4 15 13 7 6 18 12 10 19 14 0 1 3 17 8 11 16 2 9
  9 3 19 12 6 5 17 11 14 18 13 4 0 2 16 7 10 15 1 8
  8 2 18 11 5 9 16 10 13 17 12 3 4 1 15 6 14 19 0 7
```
-/

namespace Florentinos

/-- Las 5 filas del certificado, empaquetadas en base 32. -/
def packed_5_20 : List Nat :=
  [243348516337131442529100973095,
    202456750570186281880060903430,
    359635202009781015108002430085,
    318743247163889248413342387305,
    278050765083818353573057906760]

/-- Las 5 filas del certificado. -/
noncomputable def rows_5_20 : List (List Nat) := unpackRows 32 20 packed_5_20

theorem check_5_20 : check 5 20 rows_5_20 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_5_20 : IsFlorentine 20 rows_5_20 := (check_correct check_5_20).2

/-- **F(20) ≥ 5.** -/
theorem florentine_5_20 : HasFlorentine 5 20 := hasFlorentine_of_check rows_5_20 check_5_20

end Florentinos
