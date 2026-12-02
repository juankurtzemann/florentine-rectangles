-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_74.txt. No editar a mano.
import Florentinos.Check

/-!
# F(74) ≥ 2

Certificado `FR_2_74.txt` (2 filas, 74 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_74`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 63 65 67 69 71 73 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62 64 66 68 70 72
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 128. -/
def packed_2_74 : List Nat :=
  [493185212268357865164317536793078578368836143222831864538150817368172122497491099906814804613829776525509461270065003673539283501436645856396562420629274752,
    486375319369722503056331275227866705873559872852548965006232445779916887149090475350006504610327265720711948779291535104144874052802777691408045992321302913]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_74 : List (List Nat) := unpackRows 128 74 packed_2_74

theorem check_2_74 : check 2 74 rows_2_74 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_74 : IsFlorentine 74 rows_2_74 := (check_correct check_2_74).2

/-- **F(74) ≥ 2.** -/
theorem florentine_2_74 : HasFlorentine 2 74 := hasFlorentine_of_check rows_2_74 check_2_74

end Florentinos
