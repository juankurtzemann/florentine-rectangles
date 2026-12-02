-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_56.txt. No editar a mano.
import Florentinos.Check

/-!
# F(56) ≥ 6

Certificado `FR_6_56.txt` (6 filas, 56 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=56 6 filas, metodo=producto (8 x 7) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_56`), no el archivo. Filas:

```
  14 15 16 17 18 19 20 49 50 51 52 53 54 55 0 1 2 3 4 5 6 42 43 44 45 46 47 48 21 22 23 24 25 26 27 7 8 9 10 11 12 13 28 29 30 31 32 33 34 35 36 37 38 39 40 41
  7 11 8 12 9 13 10 49 53 50 54 51 55 52 42 46 43 47 44 48 45 35 39 36 40 37 41 38 14 18 15 19 16 20 17 0 4 1 5 2 6 3 21 25 22 26 23 27 24 28 32 29 33 30 34 31
  0 5 3 1 6 4 2 49 54 52 50 55 53 51 35 40 38 36 41 39 37 28 33 31 29 34 32 30 7 12 10 8 13 11 9 42 47 45 43 48 46 44 14 19 17 15 20 18 16 21 26 24 22 27 25 23
  42 44 46 48 43 45 47 49 51 53 55 50 52 54 28 30 32 34 29 31 33 21 23 25 27 22 24 26 0 2 4 6 1 3 5 35 37 39 41 36 38 40 7 9 11 13 8 10 12 14 16 18 20 15 17 19
  35 38 41 37 40 36 39 49 52 55 51 54 50 53 21 24 27 23 26 22 25 14 17 20 16 19 15 18 42 45 48 44 47 43 46 28 31 34 30 33 29 32 0 3 6 2 5 1 4 7 10 13 9 12 8 11
  28 34 33 32 31 30 29 49 55 54 53 52 51 50 14 20 19 18 17 16 15 7 13 12 11 10 9 8 35 41 40 39 38 37 36 21 27 26 25 24 23 22 42 48 47 46 45 44 43 0 6 5 4 3 2 1
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_56 : List Nat :=
  [91065459251434405260445261185108031286722668662440825314963778593078897093491295098615396318237230030,
    68983048507489875713449978539257833219429655856913396240843198818169098333981196756913090944295797447,
    51175766140782700855242761842409599083490352584298149490062775962235231716483303180164383308150747456,
    42146931449729267399821209796089674333041056922195777546191781003311681931404892398132538144209431338,
    24339649083022092541613987470459324496790816537379233492997556566506170297106032963273373974038747555,
    2257238339102318640164430797569856420757167945636144758276701833407582041195318712999944928121460892]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_56 : List (List Nat) := unpackRows 64 56 packed_6_56

theorem check_6_56 : check 6 56 rows_6_56 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_56 : IsFlorentine 56 rows_6_56 := (check_correct check_6_56).2

/-- **F(56) ≥ 6.** -/
theorem florentine_6_56 : HasFlorentine 6 56 := hasFlorentine_of_check rows_6_56 check_6_56

end Florentinos.Seis
