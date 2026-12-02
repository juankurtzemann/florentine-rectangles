-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_37.txt. No editar a mano.
import Florentinos.Check

/-!
# F(37) ≥ 6

Certificado `FR_6_37.txt` (6 filas, 37 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=37 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_37`), no el archivo. Filas:

```
  19 35 10 12 25 20 7 32 23 18 33 26 1 2 22 9 11 28 4 30 29 6 17 0 5 16 3 14 34 13 24 27 21 8 36 15 31
  31 15 36 8 21 27 24 13 34 14 3 16 5 0 17 6 29 30 4 28 11 9 22 2 1 26 33 18 23 32 7 20 25 12 10 35 19
  18 34 9 14 24 19 6 31 22 20 35 25 0 1 21 11 10 27 3 32 28 8 16 2 4 15 5 13 33 12 26 29 23 7 36 17 30
  30 17 36 7 23 29 26 12 33 13 5 15 4 2 16 8 28 32 3 27 10 11 21 1 0 25 35 20 22 31 6 19 24 14 9 34 18
  20 33 11 13 26 18 8 30 21 19 34 24 2 0 23 10 9 29 5 31 27 7 15 1 3 17 4 12 35 14 25 28 22 6 36 16 32
  32 16 36 6 22 28 25 14 35 12 4 17 3 1 15 7 27 31 5 29 9 10 23 0 2 24 34 19 21 30 8 18 26 13 11 33 20
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_37 : List Nat :=
  [3290292554779065296572440489716068023579554675182745589895245375699,
    2058788291010683081283867965621858152696530787962579324603604288479,
    3188270883244043023245177706468063706586334860068391712866709313682,
    1951805580868380421137566243640369186512128687153072383645892625502,
    3397249553912659813148298178985698730432222108556588429157621610580,
    2160835692390243233346193633844819327100630793442812475797453554720]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_37 : List (List Nat) := unpackRows 64 37 packed_6_37

theorem check_6_37 : check 6 37 rows_6_37 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_37 : IsFlorentine 37 rows_6_37 := (check_correct check_6_37).2

/-- **F(37) ≥ 6.** -/
theorem florentine_6_37 : HasFlorentine 6 37 := hasFlorentine_of_check rows_6_37 check_6_37

end Florentinos.Seis
