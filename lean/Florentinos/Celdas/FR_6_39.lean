-- GENERADO POR gen.py desde florentinos/certificados/FR_6_39.txt. No editar a mano.
import Florentinos.Check

/-!
# F(39) ≥ 6

Certificado `FR_6_39.txt` (6 filas, 39 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=39 estructura=S1pm:3 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_39`), no el archivo. Filas:

```
  38 21 3 14 27 17 15 32 9 2 1 28 37 35 4 11 22 34 5 0 18 23 12 8 26 20 7 36 10 16 13 30 6 31 33 24 19 29 25
  25 29 19 24 33 31 6 30 13 16 10 36 7 20 26 8 12 23 18 0 5 34 22 11 4 35 37 28 1 2 9 32 15 17 27 14 3 21 38
  37 23 5 13 29 16 17 31 11 1 0 27 36 34 3 10 21 33 4 2 20 22 14 7 25 19 6 38 9 15 12 32 8 30 35 26 18 28 24
  24 28 18 26 35 30 8 32 12 15 9 38 6 19 25 7 14 22 20 2 4 33 21 10 3 34 36 27 0 1 11 31 17 16 29 13 5 23 37
  36 22 4 12 28 15 16 30 10 0 2 29 38 33 5 9 23 35 3 1 19 21 13 6 24 18 8 37 11 17 14 31 7 32 34 25 20 27 26
  26 27 20 25 34 32 7 31 14 17 11 37 8 18 24 6 13 21 19 1 3 35 23 9 5 33 38 29 2 0 10 30 16 15 28 12 4 22 36
```
-/

namespace Florentinos

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_39 : List Nat :=
  [10981479566805858874993722203736973646791172616268965831046116798903654,
    16533526968692968748298847999747509409512477102114857134774746374813529,
    10543278463215138774875386152527574712964853680023628211840881513485797,
    16115856825463655694293717826370340435007853079305913994476544496051992,
    11399465724062039627683257647478540214159232704712448172799268899276196,
    15677650708207111962898423147216520968708482028911286278244390245058266]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_39 : List (List Nat) := unpackRows 64 39 packed_6_39

theorem check_6_39 : check 6 39 rows_6_39 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_39 : IsFlorentine 39 rows_6_39 := (check_correct check_6_39).2

/-- **F(39) ≥ 6.** -/
theorem florentine_6_39 : HasFlorentine 6 39 := hasFlorentine_of_check rows_6_39 check_6_39

end Florentinos
