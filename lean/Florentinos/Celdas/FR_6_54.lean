-- GENERADO POR gen.py desde florentinos/certificados/FR_6_54.txt. No editar a mano.
import Florentinos.Check

/-!
# F(54) ≥ 6

Certificado `FR_6_54.txt` (6 filas, 54 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=54 estructura=S1pm:3 (orbsa + filas.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_54`), no el archivo. Filas:

```
  3 47 33 38 15 49 17 16 28 5 18 36 1 31 8 20 46 22 24 51 45 6 10 37 29 53 35 32 50 26 40 7 9 42 48 27 19 43 23 11 34 4 39 21 2 25 13 14 52 12 41 30 44 0
  0 44 30 41 12 52 14 13 25 2 21 39 4 34 11 23 43 19 27 48 42 9 7 40 26 50 32 35 53 29 37 10 6 45 51 24 22 46 20 8 31 1 36 18 5 28 16 17 49 15 38 33 47 3
  5 46 35 37 17 48 16 15 27 4 20 38 0 30 7 19 45 21 26 53 47 8 9 36 28 52 34 31 49 25 39 6 11 44 50 29 18 42 22 10 33 3 41 23 1 24 12 13 51 14 40 32 43 2
  2 43 32 40 14 51 13 12 24 1 23 41 3 33 10 22 42 18 29 50 44 11 6 39 25 49 31 34 52 28 36 9 8 47 53 26 21 45 19 7 30 0 38 20 4 27 15 16 48 17 37 35 46 5
  4 45 34 36 16 50 15 17 29 3 19 37 2 32 6 18 47 23 25 52 46 7 11 38 27 51 33 30 48 24 41 8 10 43 49 28 20 44 21 9 35 5 40 22 0 26 14 12 53 13 39 31 42 1
  1 42 31 39 13 53 12 14 26 0 22 40 5 35 9 21 44 20 28 49 43 10 8 41 24 48 30 33 51 27 38 11 7 46 52 25 23 47 18 6 32 2 37 19 3 29 17 15 50 16 36 34 45 4
```
-/

namespace Florentinos

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_54 : List Nat :=
  [371117807263967577826030285206725567361333474546656693843984329027708852400042379862141021330371,
    1998524276099149260023878422079799371533271559496305679514930432989836546840275708827647852538624,
    1431026392586508049575709149744445158457083443336972570524102939439219172628189627738121907354501,
    3058432861421689731773557286617518962629021528286621556195049043401346867068422956703628738562754,
    888553496067187997170073790100387556937760841070806181559976883830877288324928394781688377518916,
    2515959964902369679367921926973461361109698926020455167230922987793004982765161723747195208727169]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_54 : List (List Nat) := unpackRows 64 54 packed_6_54

theorem check_6_54 : check 6 54 rows_6_54 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_54 : IsFlorentine 54 rows_6_54 := (check_correct check_6_54).2

/-- **F(54) ≥ 6.** -/
theorem florentine_6_54 : HasFlorentine 6 54 := hasFlorentine_of_check rows_6_54 check_6_54

end Florentinos
