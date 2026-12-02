-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_46.txt. No editar a mano.
import Florentinos.Check

/-!
# F(46) ≥ 6

Certificado `FR_6_46.txt` (6 filas, 46 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=46 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_46`), no el archivo. Filas:

```
  12 8 34 38 2 42 18 7 44 43 31 32 26 27 35 14 41 20 0 9 22 4 10 28 39 17 6 1 30 37 29 23 33 3 36 24 21 25 19 16 5 15 13 11 40 45
  45 40 11 13 15 5 16 19 25 21 24 36 3 33 23 29 37 30 1 6 17 39 28 10 4 22 9 0 20 41 14 35 27 26 32 31 43 44 7 18 42 2 38 34 8 12
  14 7 33 37 1 44 20 6 43 42 30 31 25 29 34 13 40 19 2 11 21 3 9 27 41 16 8 0 32 36 28 22 35 5 38 26 23 24 18 15 4 17 12 10 39 45
  45 39 10 12 17 4 15 18 24 23 26 38 5 35 22 28 36 32 0 8 16 41 27 9 3 21 11 2 19 40 13 34 29 25 31 30 42 43 6 20 44 1 37 33 7 14
  13 6 35 36 0 43 19 8 42 44 32 30 24 28 33 12 39 18 1 10 23 5 11 29 40 15 7 2 31 38 27 21 34 4 37 25 22 26 20 17 3 16 14 9 41 45
  45 41 9 14 16 3 17 20 26 22 25 37 4 34 21 27 38 31 2 7 15 40 29 11 5 23 10 1 18 39 12 33 28 24 30 32 44 42 8 19 43 0 36 35 6 13
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_46 : List Nat :=
  [86562093185135045487801404482700812384811158076495878572322804119571457700099924492,
    23018816310740747149613523721332848828063355723899022989490302889975941512165636653,
    86531980229289298301031198850207631380171744838439246568903722991264800689588933070,
    26782978201172102446578013692516433726439232763725140629875727016919779766529206765,
    86590816969844040444292910994379619165387743234833014359753731702775133405099209101,
    24857116821099672148244978783214083529528720706803054448363476922701330832774699629]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_46 : List (List Nat) := unpackRows 64 46 packed_6_46

theorem check_6_46 : check 6 46 rows_6_46 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_46 : IsFlorentine 46 rows_6_46 := (check_correct check_6_46).2

/-- **F(46) ≥ 6.** -/
theorem florentine_6_46 : HasFlorentine 6 46 := hasFlorentine_of_check rows_6_46 check_6_46

end Florentinos.Seis
