-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_48.txt. No editar a mano.
import Florentinos.Check

/-!
# F(48) ≥ 6

Certificado `FR_6_48.txt` (6 filas, 48 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=48 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_48`), no el archivo. Filas:

```
  8 19 25 27 14 34 47 16 2 39 29 10 11 38 7 12 40 6 45 37 3 1 46 23 26 5 30 42 21 13 9 17 24 28 22 4 18 43 20 44 15 35 0 32 33 41 36 31
  31 36 41 33 32 0 35 15 44 20 43 18 4 22 28 24 17 9 13 21 42 30 5 26 23 46 1 3 37 45 6 40 12 7 38 11 10 29 39 2 16 47 34 14 27 25 19 8
  7 18 24 29 13 33 46 15 1 41 28 9 10 37 6 14 39 8 47 36 5 0 45 22 25 4 32 44 23 12 11 16 26 27 21 3 20 42 19 43 17 34 2 31 35 40 38 30
  30 38 40 35 31 2 34 17 43 19 42 20 3 21 27 26 16 11 12 23 44 32 4 25 22 45 0 5 36 47 8 39 14 6 37 10 9 28 41 1 15 46 33 13 29 24 18 7
  6 20 26 28 12 35 45 17 0 40 27 11 9 36 8 13 41 7 46 38 4 2 47 21 24 3 31 43 22 14 10 15 25 29 23 5 19 44 18 42 16 33 1 30 34 39 37 32
  32 37 39 34 30 1 33 16 42 18 44 19 5 23 29 25 15 10 14 22 43 31 3 24 21 47 2 4 38 46 7 41 13 8 36 9 11 27 40 0 17 45 35 12 28 26 20 6
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_48 : List Nat :=
  [245340723321633689914990061822854520801717020095721532817646206074249406541336924755144,
    64520559391172001260730908978435825298133715272461962984692609114519700155954318711071,
    237811043063414696725031299395510288908850741474187190742147083103912345840599931651207,
    56626628693944367890545128796878983325584933046123524389207886227803284678266852379038,
    253229050144571276673188511603517175379262885131924615127658918853884538131796655711494,
    49102550920171033007385741614735281416224806493824468403135749496401825796861056416096]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_48 : List (List Nat) := unpackRows 64 48 packed_6_48

theorem check_6_48 : check 6 48 rows_6_48 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_48 : IsFlorentine 48 rows_6_48 := (check_correct check_6_48).2

/-- **F(48) ≥ 6.** -/
theorem florentine_6_48 : HasFlorentine 6 48 := hasFlorentine_of_check rows_6_48 check_6_48

end Florentinos.Seis
