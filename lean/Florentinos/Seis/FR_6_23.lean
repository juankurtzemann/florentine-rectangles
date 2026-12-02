-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_23.txt. No editar a mano.
import Florentinos.Check

/-!
# F(23) ≥ 6

Certificado `FR_6_23.txt` (6 filas, 23 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=23 6 filas, metodo=clasico (tabla de multiplicar modulo 23) (seis/campania.py)

Cada fila va empaquetada en un natural en base 32 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_23`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22
  0 2 4 6 8 10 12 14 16 18 20 22 1 3 5 7 9 11 13 15 17 19 21
  0 3 6 9 12 15 18 21 1 4 7 10 13 16 19 22 2 5 8 11 14 17 20
  0 4 8 12 16 20 1 5 9 13 17 21 2 6 10 14 18 22 3 7 11 15 19
  0 5 10 15 20 2 7 12 17 22 4 9 14 19 1 6 11 16 21 3 8 13 18
  0 6 12 18 1 7 13 19 2 8 14 20 3 9 15 21 4 10 16 22 5 11 17
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 32. -/
def packed_6_23 : List Nat :=
  [29435622565346244453937714881988640,
    28052450873582545129410374324654144,
    26669279182715789057036986924439648,
    25286108408526786820012374999048320,
    23902965189384865272095323653122208,
    22520704622386149026740294680916160]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_23 : List (List Nat) := unpackRows 32 23 packed_6_23

theorem check_6_23 : check 6 23 rows_6_23 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_23 : IsFlorentine 23 rows_6_23 := (check_correct check_6_23).2

/-- **F(23) ≥ 6.** -/
theorem florentine_6_23 : HasFlorentine 6 23 := hasFlorentine_of_check rows_6_23 check_6_23

end Florentinos.Seis
