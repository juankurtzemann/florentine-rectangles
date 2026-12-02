-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_54.txt. No editar a mano.
import Florentinos.Check

/-!
# F(54) ≥ 6

Certificado `FR_6_54.txt` (6 filas, 54 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=54 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_54`), no el archivo. Filas:

```
  8 44 9 6 26 11 25 51 37 5 50 14 12 53 46 48 39 1 45 10 35 38 16 28 3 43 0 7 41 52 42 49 33 27 24 40 18 15 31 30 34 36 23 19 21 4 13 47 17 2 22 29 32 20
  20 32 29 22 2 17 47 13 4 21 19 23 36 34 30 31 15 18 40 24 27 33 49 42 52 41 7 0 43 3 28 16 38 35 10 45 1 39 48 46 53 12 14 50 5 37 51 25 11 26 6 9 44 8
  7 43 11 8 25 10 24 53 36 4 49 13 14 52 45 50 41 0 47 9 34 37 15 27 5 42 2 6 40 51 44 48 35 29 26 39 20 17 30 32 33 38 22 18 23 3 12 46 16 1 21 28 31 19
  19 31 28 21 1 16 46 12 3 23 18 22 38 33 32 30 17 20 39 26 29 35 48 44 51 40 6 2 42 5 27 15 37 34 9 47 0 41 50 45 52 14 13 49 4 36 53 24 10 25 8 11 43 7
  6 42 10 7 24 9 26 52 38 3 48 12 13 51 47 49 40 2 46 11 33 36 17 29 4 44 1 8 39 53 43 50 34 28 25 41 19 16 32 31 35 37 21 20 22 5 14 45 15 0 23 27 30 18
  18 30 27 23 0 15 45 14 5 22 20 21 37 35 31 32 16 19 41 25 28 34 50 43 53 39 8 1 44 4 29 17 36 33 11 46 2 40 49 47 51 13 12 48 3 38 52 26 9 24 7 10 42 6
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_54 : List Nat :=
  [10950759185136898006796345604858125935369055940080046927601949701346347272696847241895172592147208,
    4640283231795903754378958428865023123210522430848620061138315739883996812560170237346722042468372,
    10408286287125238392259607118520086720933746170374715002616186825191084485995274610884654315649735,
    4098207555799993526118009997850993251139696685122148129063682645464536180119367132542671839938515,
    9865819500221877635472036475231850978061545525919170768452158850557946235308065637058135105251974,
    3555734657811651540772086684014129542629424231551992516290472765900032872694171972423979326355346]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_54 : List (List Nat) := unpackRows 64 54 packed_6_54

theorem check_6_54 : check 6 54 rows_6_54 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_54 : IsFlorentine 54 rows_6_54 := (check_correct check_6_54).2

/-- **F(54) ≥ 6.** -/
theorem florentine_6_54 : HasFlorentine 6 54 := hasFlorentine_of_check rows_6_54 check_6_54

end Florentinos.Seis
