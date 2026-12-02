-- GENERADO POR gen.py desde florentinos/madre/clasicos/FR_2_92.txt. No editar a mano.
import Florentinos.Check

/-!
# F(92) ≥ 2

Certificado `FR_2_92.txt` (2 filas, 92 símbolos). Técnica: `decide +kernel` sobre el
verificador `check` (corrección: `check_correct`). Sin `native_decide`.

Cada fila va empaquetada en un natural en base 128 (dígito k = símbolo en la posición k), porque un
literal con miles de números no se elabora; `gen.py` comprueba la ida y vuelta, y de todos modos el
verificador chequea las filas que salen de desempaquetar (`rows_2_92`), no el archivo. Filas:

```
  0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 91
  1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59 61 63 65 67 69 71 73 75 77 79 81 83 85 87 89 91 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38 40 42 44 46 48 50 52 54 56 58 60 62 64 66 68 70 72 74 76 78 80 82 84 86 88 90
```
-/

namespace Florentinos

/-- Las 2 filas del certificado, empaquetadas en base 128. -/
def packed_2_92 : List Nat :=
  [52301879870783892810830061702992192002446424333574910839132641812232896107397582866600363020728917002509259623716244747604755331896796638609022510222044671991508513070278104545261523135323209856,
    51722558252277459937882134401332188491169759197308245160056060109916713111400101851809358653590354431105258482757053931325580913585104989601150526051958013387514456889215109813063343364420747649]

/-- Las 2 filas del certificado. -/
noncomputable def rows_2_92 : List (List Nat) := unpackRows 128 92 packed_2_92

theorem check_2_92 : check 2 92 rows_2_92 = true := by decide +kernel

/-- Las filas del certificado forman un rectángulo florentino (definición literal). -/
theorem isFlorentine_2_92 : IsFlorentine 92 rows_2_92 := (check_correct check_2_92).2

/-- **F(92) ≥ 2.** -/
theorem florentine_2_92 : HasFlorentine 2 92 := hasFlorentine_of_check rows_2_92 check_2_92

end Florentinos
