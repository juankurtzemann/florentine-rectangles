-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_47.txt. No editar a mano.
import Florentinos.Check

/-!
# F(47) ≥ 6

Certificado `FR_6_47.txt` (6 filas, 47 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=47 6 filas, metodo=clasico (tabla de multiplicar modulo 47) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_47`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46
  0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45
  0 3 6 9 12 15 18 21 24 27 30 33 36 39 42 45 1 4 7 10 13 16 19 22 25 28 31 34 37 40 43 46 2 5 8 11 14 17 20 23 26 29 32 35 38 41 44
  0 4 8 12 16 20 24 28 32 36 40 44 1 5 9 13 17 21 25 29 33 37 41 45 2 6 10 14 18 22 26 30 34 38 42 46 3 7 11 15 19 23 27 31 35 39 43
  0 5 10 15 20 25 30 35 40 45 3 8 13 18 23 28 33 38 43 1 6 11 16 21 26 31 36 41 46 4 9 14 19 24 29 34 39 44 2 7 12 17 22 27 32 37 42
  0 6 12 18 24 30 36 42 1 7 13 19 25 31 37 43 2 8 14 20 26 32 38 44 3 9 15 21 27 33 39 45 4 10 16 22 28 34 40 46 5 11 17 23 29 35 41
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_47 : List Nat :=
  [5671868763696585657297738618360024462124517624322547939598388058466722816063984902208,
    5546566864878297261692955990960976631411393381870843513227679595470664820293233033344,
    5421264966060008866088173368244845968367664371645066722030125748942281440565729190080,
    5295963067241720470561957048994979188632764754603686223032497040085840955384179753216,
    5170661168423432396686225469038154583970496468575988581431260001584559387798771900736,
    5045359269606461803274533169595169380712939595086703123308124958898775703647173525888]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_47 : List (List Nat) := unpackRows 64 47 packed_6_47

theorem check_6_47 : check 6 47 rows_6_47 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_47 : IsFlorentine 47 rows_6_47 := (check_correct check_6_47).2

/-- **F(47) ≥ 6.** -/
theorem florentine_6_47 : HasFlorentine 6 47 := hasFlorentine_of_check rows_6_47 check_6_47

end Florentinos.Seis
