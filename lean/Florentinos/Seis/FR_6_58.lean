-- GENERADO POR gen.py desde florentinos/seis/certificados/FR_6_58.txt. No editar a mano.
import Florentinos.Check

/-!
# F(58) ≥ 6

Certificado `FR_6_58.txt` (6 filas, 58 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Comentario del certificado: N=58 6 filas, metodo=z3 (Z_3 con reversas, orbas semilla 1) (seis/campania.py)

Cada fila va empaquetada en un natural en base 64 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_6_58`), no el archivo. Filas:

```
  49 12 3 52 0 51 29 47 46 56 19 32 4 45 57 21 26 24 41 22 39 36 53 11 44 2 31 16 25 5 8 14 43 37 34 50 18 10 13 35 17 7 28 54 23 6 55 15 42 48 40 30 27 1 20 38 9 33
  33 9 38 20 1 27 30 40 48 42 15 55 6 23 54 28 7 17 35 13 10 18 50 34 37 43 14 8 5 25 16 31 2 44 11 53 36 39 22 41 24 26 21 57 45 4 32 19 56 46 47 29 51 0 52 3 12 49
  48 14 5 51 2 53 28 46 45 55 18 31 3 47 57 23 25 26 40 21 41 38 52 10 43 1 30 15 24 4 7 13 42 36 33 49 20 9 12 34 16 6 27 56 22 8 54 17 44 50 39 32 29 0 19 37 11 35
  35 11 37 19 0 29 32 39 50 44 17 54 8 22 56 27 6 16 34 12 9 20 49 33 36 42 13 7 4 24 15 30 1 43 10 52 38 41 21 40 26 25 23 57 47 3 31 18 55 45 46 28 53 2 51 5 14 48
  50 13 4 53 1 52 27 45 47 54 20 30 5 46 57 22 24 25 39 23 40 37 51 9 42 0 32 17 26 3 6 12 44 38 35 48 19 11 14 33 15 8 29 55 21 7 56 16 43 49 41 31 28 2 18 36 10 34
  34 10 36 18 2 28 31 41 49 43 16 56 7 21 55 29 8 15 33 14 11 19 48 35 38 44 12 6 3 26 17 32 0 42 9 51 37 40 23 39 25 24 22 57 46 5 30 20 54 47 45 27 52 1 53 4 13 50
```
-/

namespace Florentinos.Seis

/-- Las 6 filas del certificado, empaquetadas en base 64. -/
def packed_6_58 : List Nat :=
  [296989962191609200782808390139957525629368362684265497414449584411726644718979797106292367598909414978353,
    440678117346277852556718123350203027358571006456240013004061878545916115804473166340374753118282574881377,
    315185666278235910221445420155608815735769371569068874240851044679250513045165140235444171004873443922864,
    432003447880544329536316573969247052984108027063845487418614814414620603494733941818082716074572826694371,
    306084482896144712906886232296690418294652541683439111885790182328924885189827271000178764573175044129650,
    449779302329968214412533942006006814664598884217305661702857530757786243282631190412232763338211839328930]

/-- Las 6 filas del certificado. -/
noncomputable def rows_6_58 : List (List Nat) := unpackRows 64 58 packed_6_58

theorem check_6_58 : check 6 58 rows_6_58 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_6_58 : IsFlorentine 58 rows_6_58 := (check_correct check_6_58).2

/-- **F(58) ≥ 6.** -/
theorem florentine_6_58 : HasFlorentine 6 58 := hasFlorentine_of_check rows_6_58 check_6_58

end Florentinos.Seis
