-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_49.txt. No editar a mano.
import Florentinos.Check

/-!
# F(49) ≥ 6

Certificado `FR_6_49.txt` (6 filas, 49 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=49 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_49`), no el archivo. Filas:

```
  27 19 46 10 15 7 41 5 44 26 29 37 40 43 48 47 3 45 0 4 32 39 25 12 23 33 16 30 35 38 36 22 17 13 9 11 34 42 20 1 24 6 18 8 28 14 31 2 21
  21 2 31 14 28 8 18 6 24 1 20 42 34 11 9 13 17 22 36 38 35 30 16 33 23 12 25 39 32 4 0 45 3 47 48 43 40 37 29 26 44 5 41 7 15 10 46 19 27
  29 18 45 9 17 6 40 4 43 25 28 36 39 42 48 46 5 47 2 3 31 41 24 14 22 35 15 32 34 37 38 21 16 12 11 10 33 44 19 0 26 8 20 7 27 13 30 1 23
  23 1 30 13 27 7 20 8 26 0 19 44 33 10 11 12 16 21 38 37 34 32 15 35 22 14 24 41 31 3 2 47 5 46 48 42 39 36 28 25 43 4 40 6 17 9 45 18 29
  28 20 47 11 16 8 39 3 42 24 27 38 41 44 48 45 4 46 1 5 30 40 26 13 21 34 17 31 33 36 37 23 15 14 10 9 35 43 18 2 25 7 19 6 29 12 32 0 22
  22 0 32 12 29 6 19 7 25 2 18 43 35 9 10 14 15 23 37 36 33 31 17 34 21 13 26 40 30 5 1 46 4 45 48 44 41 38 27 24 42 3 39 8 16 11 47 20 28
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_49 : List Nat :=
  [10463120630482303085736794907022587792990641604152900907564922107784956948370844147180763,
    13580974811495606622035496764620056829544332681291130938805309190089191701624264259661973,
    11449873083698379753054306706509671464340098269603860941395426586454160381273870963233949,
    14567727353617952271681998066420213833080645940514625207324023766187314319852593997013079,
    10945020167008657883256730736814025400487550016288667986338787943763692096729558136321308,
    14086192067508889797089318118280620978456335344463400049335266191609092322411318984441878]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_49 : List (List Nat) := unpackRows 64 49 packed_6_49

theorem check_6_49 : check 6 49 rows_6_49 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_49 : IsFlorentine 49 rows_6_49 := (check_correct check_6_49).2

/-- **F(49) ≥ 6.** -/
theorem florentine_6_49 : HasFlorentine 6 49 := hasFlorentine_of_check rows_6_49 check_6_49

end Florentinos.Seis
