-- GENERADO POR gen.py desde florentinos/certificados/FR_10_11.txt. No editar a mano.
import Florentinos.Check

/-!
# F(11) ≥ 10

Certificado `FR_10_11.txt` (10 filas, 11 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: clásico p=11: filas a*j mod p, j=0..p-1

Cada fila va empaquetada en un natural en base 16 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_10_11`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10
  0 2 4 6 8 10 1 3 5 7 9
  0 3 6 9 1 4 7 10 2 5 8
  0 4 8 1 5 9 2 6 10 3 7
  0 5 10 4 9 3 8 2 7 1 6
  0 6 1 7 2 8 3 9 4 10 5
  0 7 3 10 6 2 9 5 1 8 4
  0 8 5 2 10 7 4 1 9 6 3
  0 9 7 5 3 1 10 8 6 4 2
  0 10 9 8 7 6 5 4 3 2 1
```
-/

namespace Florentinos

/-- Las 10 filas del certificado, empaquetadas en base 16. -/
def packed_10_11 : List Nat :=
  [11649936536080,
    10398948942880,
    9151086433840,
    7947343435840,
    6696528857680,
    6204407574880,
    4953592996720,
    3749849998720,
    2501987489680,
    1250999896480]

/-- Las 10 filas del certificado. -/
noncomputable def rows_10_11 : List (List Nat) := unpackRows 16 11 packed_10_11

theorem check_10_11 : check 10 11 rows_10_11 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_10_11 : IsFlorentine 11 rows_10_11 := (check_correct check_10_11).2

/-- **F(11) ≥ 10.** -/
theorem florentine_10_11 : HasFlorentine 10 11 := hasFlorentine_of_check rows_10_11 check_10_11

end Florentinos
