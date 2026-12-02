-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_36.txt. No editar a mano.
import Florentinos.Check

/-!
# F(36) ≥ 6

Certificado `FR_6_36.txt` (6 filas, 36 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=36 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_36`), no el archivo. Filas:

```
  21 7 9 15 1 10 34 26 28 17 25 18 12 6 4 2 20 0 11 32 19 8 27 35 23 22 13 30 31 29 5 14 16 33 3 24
  24 3 33 16 14 5 29 31 30 13 22 23 35 27 8 19 32 11 0 20 2 4 6 12 18 25 17 28 26 34 10 1 15 9 7 21
  23 6 11 17 0 9 33 25 27 16 24 20 14 8 3 1 19 2 10 31 18 7 29 34 22 21 12 32 30 28 4 13 15 35 5 26
  26 5 35 15 13 4 28 30 32 12 21 22 34 29 7 18 31 10 2 19 1 3 8 14 20 24 16 27 25 33 9 0 17 11 6 23
  22 8 10 16 2 11 35 24 29 15 26 19 13 7 5 0 18 1 9 30 20 6 28 33 21 23 14 31 32 27 3 12 17 34 4 25
  25 4 34 17 12 3 27 32 31 14 23 21 33 28 6 20 30 9 1 18 0 5 7 13 19 26 15 29 24 35 11 2 16 10 8 22
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_36 : List Nat :=
  [39582601455810948840316562284381870269628298123622358583995044309,
    34739282646056648636621023860561753686370241332238726742044446936,
    42925829680153524777592248793465303571428252832559449437798445463,
    38005396675579981662761287308773793698268510803724314976232288602,
    41254224834181168146063754520945718667063994406283103801339585046,
    36410906323334211432473552718505164845114483375840925928034541849]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_36 : List (List Nat) := unpackRows 64 36 packed_6_36

theorem check_6_36 : check 6 36 rows_6_36 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_36 : IsFlorentine 36 rows_6_36 := (check_correct check_6_36).2

/-- **F(36) ≥ 6.** -/
theorem florentine_6_36 : HasFlorentine 6 36 := hasFlorentine_of_check rows_6_36 check_6_36

end Florentinos.Seis
