-- GENERADO POR gen.py desde florentinos/certificados/FR_6_34.txt. No editar a mano.
import Florentinos.Check

/-!
# F(34) ≥ 6

Certificado `FR_6_34.txt` (6 filas, 34 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=34 estructura=S1pm:3 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_34`), no el archivo. Filas:

```
  22 24 30 21 29 33 3 27 15 8 19 10 25 14 6 28 18 20 23 0 11 16 17 32 9 13 5 26 7 2 4 1 31 12
  12 31 1 4 2 7 26 5 13 9 32 17 16 11 0 23 20 18 28 6 14 25 10 19 8 15 27 3 33 29 21 30 24 22
  21 26 32 23 28 33 5 29 17 7 18 9 24 13 8 27 20 19 22 2 10 15 16 31 11 12 4 25 6 1 3 0 30 14
  14 30 0 3 1 6 25 4 12 11 31 16 15 10 2 22 19 20 27 8 13 24 9 18 7 17 29 5 33 28 23 32 26 21
  23 25 31 22 27 33 4 28 16 6 20 11 26 12 7 29 19 18 21 1 9 17 15 30 10 14 3 24 8 0 5 2 32 13
  13 32 2 5 0 8 24 3 14 10 30 15 17 9 1 21 18 19 29 7 12 26 11 20 6 16 28 4 33 27 22 31 25 23
```
-/

namespace Florentinos

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_34 : List Nat :=
  [5015508546932705052618265906379547304390514227620886290490902,
    8991784965697381228573724130860770888255327945455561396459468,
    5812600830791331248261554189448444255341405636887468620777109,
    8602803858590354293381952139292211795893727525712116077823886,
    5423619724414781100178489262136984638464810039414898650904151,
    9399896142823124842341652109063656965321692479111965145573389]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_34 : List (List Nat) := unpackRows 64 34 packed_6_34

theorem check_6_34 : check 6 34 rows_6_34 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_34 : IsFlorentine 34 rows_6_34 := (check_correct check_6_34).2

/-- **F(34) ≥ 6.** -/
theorem florentine_6_34 : HasFlorentine 6 34 := hasFlorentine_of_check rows_6_34 check_6_34

end Florentinos
