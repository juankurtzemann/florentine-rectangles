-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_17.txt. No editar a mano.
import Florentinos.Check

/-!
# F(17) ≥ 6

Certificado `FR_6_17.txt` (6 filas, 17 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=17 6 filas, metodo=clasico (tabla de multiplicar modulo 17) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_17`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
  0 2 4 6 8 10 12 14 16 1 3 5 7 9 11 13 15
  0 3 6 9 12 15 1 4 7 10 13 16 2 5 8 11 14
  0 4 8 12 16 3 7 11 15 2 6 10 14 1 5 9 13
  0 5 10 15 3 8 13 1 6 11 16 4 9 14 2 7 12
  0 6 12 1 7 13 2 8 14 3 9 15 4 10 16 5 11
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_17 : List Nat :=
  [19926519232773908561233952,
    18638340211684586905866304,
    17350161822803953247885408,
    16062002401380209338491008,
    14774450589308550718662816,
    13506342238260956123672768]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_17 : List (List Nat) := unpackRows 32 17 packed_6_17

theorem check_6_17 : check 6 17 rows_6_17 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_17 : IsFlorentine 17 rows_6_17 := (check_correct check_6_17).2

/-- **F(17) ≥ 6.** -/
theorem florentine_6_17 : HasFlorentine 6 17 := hasFlorentine_of_check rows_6_17 check_6_17

end Florentinos.Seis
