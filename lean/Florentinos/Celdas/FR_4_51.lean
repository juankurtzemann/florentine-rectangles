-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_4_51.txt. No editar a mano.
import Florentinos.Check

/-!
# F(51) ≥ 4

Certificado `FR_4_51.txt` (4 filas, 51 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_4_51`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50
  50 49 48 47 46 45 44 43 42 41 40 39 38 37 36 35 34 33 32 31 30 29 28 27 26 25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
  49 24 50 0 25 1 26 2 27 3 28 4 29 5 30 6 31 7 32 8 33 9 34 10 35 11 36 12 37 13 38 14 39 15 40 16 41 17 42 18 43 19 44 20 45 21 46 22 47 23 48
  48 23 47 22 46 21 45 20 44 19 43 18 42 17 41 16 40 15 39 14 38 13 37 12 36 11 35 10 34 9 33 8 32 7 31 6 30 5 29 4 28 3 27 2 26 1 25 0 50 24 49
```
-/

namespace Florentinos

/-- Las 4 filas del certificado, empaquetadas en base 64. -/
def packed_4_51 : List Nat :=
  [103435646895073567115696011655145486789032182964438933788915394709267974207383176220049678400,
    32847140963821393177420137076895994534465602719732910063167797621234669484719967043521650,
    98533337441380777343170584735407516897049862780067719011641690021212627612440585446369732145,
    100603520531424855805035528410503784373142524035718948477313422675031448979480490949251626480]

/-- Las 4 filas del certificado. -/
noncomputable def rows_4_51 : List (List Nat) := unpackRows 64 51 packed_4_51

theorem check_4_51 : check 4 51 rows_4_51 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_4_51 : IsFlorentine 51 rows_4_51 := (check_correct check_4_51).2

/-- **F(51) ≥ 4.** -/
theorem florentine_4_51 : HasFlorentine 4 51 := hasFlorentine_of_check rows_4_51 check_4_51

end Florentinos
