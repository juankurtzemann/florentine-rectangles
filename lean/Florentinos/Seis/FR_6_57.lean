-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_57.txt. No editar a mano.
import Florentinos.Check

/-!
# F(57) ≥ 6

Certificado `FR_6_57.txt` (6 filas, 57 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=57 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_57`), no el archivo. Filas:

```
  53 26 33 40 47 1 36 30 3 16 54 18 45 23 32 17 49 52 0 37 4 8 5 14 27 15 6 2 39 51 12 13 46 10 9 35 21 19 41 42 20 34 44 48 7 28 55 50 31 11 56 25 38 43 29 22 24
  24 22 29 43 38 25 56 11 31 50 55 28 7 48 44 34 20 42 41 19 21 35 9 10 46 13 12 51 39 2 6 15 27 14 5 8 4 37 0 52 49 17 32 23 45 18 54 16 3 30 36 1 47 40 33 26 53
  52 25 35 39 46 0 38 32 5 15 56 20 47 22 31 16 48 51 2 36 3 7 4 13 29 17 8 1 41 53 14 12 45 9 11 34 23 18 40 44 19 33 43 50 6 27 54 49 30 10 55 24 37 42 28 21 26
  26 21 28 42 37 24 55 10 30 49 54 27 6 50 43 33 19 44 40 18 23 34 11 9 45 12 14 53 41 1 8 17 29 13 4 7 3 36 2 51 48 16 31 22 47 20 56 15 5 32 38 0 46 39 35 25 52
  51 24 34 41 45 2 37 31 4 17 55 19 46 21 30 15 50 53 1 38 5 6 3 12 28 16 7 0 40 52 13 14 47 11 10 33 22 20 39 43 18 35 42 49 8 29 56 48 32 9 54 26 36 44 27 23 25
  25 23 27 44 36 26 54 9 32 48 56 29 8 49 42 35 18 43 39 20 22 33 10 11 47 14 13 52 40 0 7 16 28 12 3 6 5 38 1 53 50 15 30 21 46 19 55 17 4 31 37 2 45 41 34 24 51
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_57 : List Nat :=
  [3408751009491509179397788682465843703693838865517294631830518752868036552629147075096083874105467737781,
    7477172530692190164374001103681069444809483199301438947877337477278673933573707966965593119651349255576,
    3686497133273478947572076069065298498519492069316200223042377092814349216908352246087300359372886914676,
    7335069042699753933082855759251761362876308802541055722990283529237225834494611284710505027420920857946,
    3550854472452848802518482258150402533642661459508440911944107111305153345982350302089411387431860971059,
    7192864629704773283228431160283432619546255853910079862846719282273000153258740366612227746992000972249]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_57 : List (List Nat) := unpackRows 64 57 packed_6_57

theorem check_6_57 : check 6 57 rows_6_57 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_57 : IsFlorentine 57 rows_6_57 := (check_correct check_6_57).2

/-- **F(57) ≥ 6.** -/
theorem florentine_6_57 : HasFlorentine 6 57 := hasFlorentine_of_check rows_6_57 check_6_57

end Florentinos.Seis
