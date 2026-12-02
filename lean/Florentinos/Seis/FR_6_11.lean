-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_11.txt. No editar a mano.
import Florentinos.Check

/-!
# F(11) ≥ 6

Certificado `FR_6_11.txt` (6 filas, 11 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=11 6 filas, metodo=clasico (tabla de multiplicar modulo 11) (seis/campania.py)

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_11`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10
  0 2 4 6 8 10 1 3 5 7 9
  0 3 6 9 1 4 7 10 2 5 8
  0 4 8 1 5 9 2 6 10 3 7
  0 5 10 4 9 3 8 2 7 1 6
  0 6 1 7 2 8 3 9 4 10 5
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 16. -/
def packed_6_11 : List Nat :=
  [11649936536080,
    10398948942880,
    9151086433840,
    7947343435840,
    6696528857680,
    6204407574880]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_11 : List (List Nat) := unpackRows 16 11 packed_6_11

theorem check_6_11 : check 6 11 rows_6_11 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_11 : IsFlorentine 11 rows_6_11 := (check_correct check_6_11).2

/-- **F(11) ≥ 6.** -/
theorem florentine_6_11 : HasFlorentine 6 11 := hasFlorentine_of_check rows_6_11 check_6_11

end Florentinos.Seis
