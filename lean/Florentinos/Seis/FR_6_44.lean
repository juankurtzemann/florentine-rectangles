-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_44.txt. No editar a mano.
import Florentinos.Check

/-!
# F(44) ≥ 6

Certificado `FR_6_44.txt` (6 filas, 44 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=44 6 filas, metodo=previo (6 filas de certificados/FR_6_44.txt) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_44`), no el archivo. Filas:

```
  14 21 7 33 25 32 19 40 0 34 2 15 16 31 39 27 42 8 35 28 26 23 1 4 6 13 30 20 5 17 9 38 37 24 12 22 18 41 10 3 11 29 43 36
  13 20 6 32 24 31 18 39 43 33 1 14 15 30 38 26 41 7 34 27 25 22 0 3 5 12 29 19 4 16 8 37 36 23 11 21 17 40 9 2 10 28 42 35
  12 19 5 31 23 30 17 38 42 32 0 13 14 29 37 25 40 6 33 26 24 21 43 2 4 11 28 18 3 15 7 36 35 22 10 20 16 39 8 1 9 27 41 34
  36 43 29 11 3 10 41 18 22 12 24 37 38 9 17 5 20 30 13 6 4 1 23 26 28 35 8 42 27 39 31 16 15 2 34 0 40 19 32 25 33 7 21 14
  35 42 28 10 2 9 40 17 21 11 23 36 37 8 16 4 19 29 12 5 3 0 22 25 27 34 7 41 26 38 30 15 14 1 33 43 39 18 31 24 32 6 20 13
  34 41 27 9 1 8 39 16 20 10 22 35 36 7 15 3 18 28 11 4 2 43 21 24 26 33 6 40 25 37 29 14 13 0 32 42 38 17 30 23 31 5 19 12
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_44 : List Nat :=
  [16988550880881579882067584608212578766346442537554324980732796318918332366746958,
    16518030645250580738759105685002672347133154980817753799874048053429806561256717,
    16047510409619581595450626761792765928159426210393523297293515499188346601362636,
    6637184671962243339122695141305267960022983012467819516165072461119188504533732,
    6166664436331316598014738351161216359453727979153467575684412060759751062571683,
    5696144200700317454706259427951309940244183528453026717923760903568075732138594]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_44 : List (List Nat) := unpackRows 64 44 packed_6_44

theorem check_6_44 : check 6 44 rows_6_44 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_44 : IsFlorentine 44 rows_6_44 := (check_correct check_6_44).2

/-- **F(44) ≥ 6.** -/
theorem florentine_6_44 : HasFlorentine 6 44 := hasFlorentine_of_check rows_6_44 check_6_44

end Florentinos.Seis
