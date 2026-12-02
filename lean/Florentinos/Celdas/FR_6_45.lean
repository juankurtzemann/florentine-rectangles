-- GENERADO POR gen.py desde florentinos/certificados/FR_6_45.txt. No editar a mano.
import Florentinos.Check

/-!
# F(45) ≥ 6

Certificado `FR_6_45.txt` (6 filas, 45 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=45 estructura=G:44:1:0:0,0-2,+;0,22-24,+ (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_45`), no el archivo. Filas:

```
  28 9 20 15 35 2 39 10 5 21 12 22 26 8 23 36 25 33 29 16 41 40 44 18 19 38 7 11 3 14 1 30 4 0 34 43 27 32 17 24 13 37 42 31 6
  27 8 19 14 34 1 38 9 4 20 11 21 25 7 22 35 24 32 28 15 40 39 44 17 18 37 6 10 2 13 0 29 3 43 33 42 26 31 16 23 12 36 41 30 5
  26 7 18 13 33 0 37 8 3 19 10 20 24 6 21 34 23 31 27 14 39 38 44 16 17 36 5 9 1 12 43 28 2 42 32 41 25 30 15 22 11 35 40 29 4
  6 31 42 37 13 24 17 32 27 43 34 0 4 30 1 14 3 11 7 38 19 18 44 40 41 16 29 33 25 36 23 8 26 22 12 21 5 10 39 2 35 15 20 9 28
  5 30 41 36 12 23 16 31 26 42 33 43 3 29 0 13 2 10 6 37 18 17 44 39 40 15 28 32 24 35 22 7 25 21 11 20 4 9 38 1 34 14 19 8 27
  4 29 40 35 11 22 15 30 25 41 32 42 2 28 43 12 1 9 5 36 17 16 44 38 39 14 27 31 23 34 21 6 24 20 10 19 3 8 37 0 33 13 18 7 26
```
-/

namespace Florentinos

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_45 : List Nat :=
  [192523029901173426170673114117750078093824866202820077899774356886786044822635100,
    162409734820789481016606781519164960295141490105303045967974114028216488333750811,
    132296439740405535844864197863534747564606298759302420022033717462557586735047130,
    834312709062106910363975496919922033496656846367654736232812771681922937131542470,
    804199413981722965192232845834488022667011887254384915673271542518699632335427461,
    774086118901339020020490194749054011837366928141115095964810843737218293651375940]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_45 : List (List Nat) := unpackRows 64 45 packed_6_45

theorem check_6_45 : check 6 45 rows_6_45 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_45 : IsFlorentine 45 rows_6_45 := (check_correct check_6_45).2

/-- **F(45) ≥ 6.** -/
theorem florentine_6_45 : HasFlorentine 6 45 := hasFlorentine_of_check rows_6_45 check_6_45

end Florentinos
