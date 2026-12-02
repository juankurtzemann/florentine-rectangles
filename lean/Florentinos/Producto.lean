import Florentinos.Defs
import Florentinos.Reformulacion

/-!
# Teorema producto

> **Teorema (`producto`).** Si existe un rectángulo florentino de `r` filas sobre `N1` símbolos y
> todo `d` con `1 ≤ d ≤ r` es coprimo con `N2`, existe uno de `r` filas sobre `N1·N2` símbolos.

La hipótesis sobre `N2` equivale (`coprimos_iff_divisores`) a «todo divisor `p ≥ 2` de `N2` es
mayor que `r`», o sea, para `N2 ≥ 2`, a que `r` sea menor que el menor factor primo de `N2` (para
`N2 = 1` no pide nada). No hace falta pedir `N2 ≥ 1`: con `N2 = 0` la hipótesis obliga a `r ≤ 1`
(`2` no es coprimo con `0`) y la construcción da la lista de filas vacías, que es florentina.

**Construcción.** Sean `A_i(c)` = posición del símbolo `c` en la fila `i` del rectángulo viejo
(`rows[i].idxOf c`). Los símbolos nuevos son `s = c·N2 + x` (`c < N1`, `x < N2`). La fila nueva `i`
(desde 0) usa el multiplicador `k = i + 1` y pone `s` en la posición
`posProd N2 rows[i] k s = N2·A_i(c) + (k·x mod N2)`.
Para no tener que calcular el inverso de `k` módulo `N2`, la fila se arma como la «lista inversa»
de esa función de posición (`invList`): la posición `q` tiene el `s` con `posProd … s = q`.

**Prueba.**
1. `posProd` es inyectiva y manda `0..N1·N2−1` en sí mismo (`A_i` es biyección y `x ↦ k·x mod N2`
   es inyectiva porque `k ≤ r` es coprimo con `N2`); por palomar (`perm_range_of_nodup`),
   `invList` es una permutación y la posición de `s` en ella es `posProd … s` (`idxOf_invList`).
2. Para filas `i < j` (multiplicadores `k` y `k + e`, `e = j − i ≤ r`), si las diferencias de
   posiciones de `s = (c, x)` y `t = (d, z)` coinciden, módulo `N2` queda `e·x ≡ e·z`, así que
   `x = z` (`eq_of_add_mul_mod`, cancelación de `e` coprimo con `N2`), y entonces
   `A_i(c) − A_j(c) = A_i(d) − A_j(d)`, que da `c = d` porque las filas viejas son compatibles
   (`posProd_compat`).
3. Las filas viejas son compatibles por la recíproca de la reformulación
   (`compatible_of_isFlorentine`: definición literal ⇒ diferencia de posiciones inyectiva), y las
   nuevas, compatibles de a pares, son florentinas por `isFlorentine_of_compatible`.

También: `hasFlorentine_of_le` (sacar filas) y `producto_min` («F(N1·N2) ≥ min(F(N1), p − 1)», con
`p` el menor factor primo de `N2`).

Sin Mathlib: solo lemas del núcleo de Lean (`List.perm_ext_iff_of_nodup`,
`List.Nodup.length_le_of_subset`, `Nat.Coprime.dvd_of_dvd_mul_left`, …).
-/

namespace Florentinos

/-! ## 1. Palomar y lista inversa -/

/-- Palomar: una lista sin repetidos, de largo `n` y con todos sus elementos `< n` es una
permutación de `0, …, n−1`. -/
theorem perm_range_of_nodup {l : List Nat} {n : Nat} (hnd : l.Nodup) (hlt : ∀ x ∈ l, x < n)
    (hlen : l.length = n) : l.Perm (List.range n) := by
  rw [List.perm_ext_iff_of_nodup hnd List.nodup_range]
  intro a
  constructor
  · intro ha
    exact List.mem_range.2 (hlt a ha)
  · intro ha
    by_cases hna : a ∈ l
    · exact hna
    · have h1 : (a :: l).Nodup := List.nodup_cons.2 ⟨hna, hnd⟩
      have h2 : (a :: l) ⊆ List.range n := by
        intro x hx
        rcases List.mem_cons.1 hx with hx | hx
        · rw [hx]; exact ha
        · exact List.mem_range.2 (hlt x hx)
      have h3 := h1.length_le_of_subset h2
      simp only [List.length_cons, List.length_range] at h3
      omega

/-- En una lista, `idxOf` es inyectiva sobre los elementos de la lista. -/
theorem idxOf_inj {X : List Nat} {u v : Nat} (hu : u ∈ X) (hv : v ∈ X)
    (h : X.idxOf u = X.idxOf v) : u = v := by
  have e1 : X[X.idxOf u]? = some u := by
    rw [List.getElem?_eq_getElem (List.idxOf_lt_length_of_mem hu), List.getElem_idxOf]
  have e2 : X[X.idxOf v]? = some v := by
    rw [List.getElem?_eq_getElem (List.idxOf_lt_length_of_mem hv), List.getElem_idxOf]
  rw [h, e2] at e1
  exact (Option.some.inj e1).symm

/-- La lista de largo `n` cuya posición `q` tiene el `s < n` con `P s = q` (cuando `P` es una
biyección de `0..n−1`): `[(P 0, …, P (n−1)).idxOf q | q < n]`. -/
def invList (n : Nat) (P : Nat → Nat) : List Nat :=
  (List.range n).map (fun q => ((List.range n).map P).idxOf q)

section inversa

variable {n : Nat} {P : Nat → Nat}

theorem fwd_nodup (hinj : ∀ s t, s < n → t < n → P s = P t → s = t) :
    ((List.range n).map P).Nodup := by
  unfold List.Nodup
  rw [List.pairwise_map]
  refine List.Pairwise.imp_of_mem ?_ List.pairwise_lt_range
  intro a b ha hb hab heq
  have := hinj a b (List.mem_range.1 ha) (List.mem_range.1 hb) heq
  omega

theorem fwd_perm (hlt : ∀ s, s < n → P s < n)
    (hinj : ∀ s t, s < n → t < n → P s = P t → s = t) :
    ((List.range n).map P).Perm (List.range n) := by
  apply perm_range_of_nodup (fwd_nodup hinj)
  · intro x hx
    obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hx
    exact hlt s (List.mem_range.1 hs)
  · simp

theorem invList_nodup (hlt : ∀ s, s < n → P s < n)
    (hinj : ∀ s t, s < n → t < n → P s = P t → s = t) : (invList n P).Nodup := by
  have hp := fwd_perm hlt hinj
  unfold invList List.Nodup
  rw [List.pairwise_map]
  refine List.Pairwise.imp_of_mem ?_ List.pairwise_lt_range
  intro a b ha hb hab heq
  have ha' : a ∈ (List.range n).map P := hp.mem_iff.2 ha
  have hb' : b ∈ (List.range n).map P := hp.mem_iff.2 hb
  have := idxOf_inj ha' hb' heq
  omega

theorem invList_perm (hlt : ∀ s, s < n → P s < n)
    (hinj : ∀ s t, s < n → t < n → P s = P t → s = t) : (invList n P).Perm (List.range n) := by
  have hp := fwd_perm hlt hinj
  apply perm_range_of_nodup (invList_nodup hlt hinj)
  · intro x hx
    unfold invList at hx
    obtain ⟨q, hq, rfl⟩ := List.mem_map.1 hx
    have hq' : q ∈ (List.range n).map P := hp.mem_iff.2 hq
    have := List.idxOf_lt_length_of_mem hq'
    simpa using this
  · simp [invList]

/-- La posición de `s` en `invList n P` es `P s`. -/
theorem idxOf_invList (hlt : ∀ s, s < n → P s < n)
    (hinj : ∀ s t, s < n → t < n → P s = P t → s = t) {s : Nat} (hs : s < n) :
    (invList n P).idxOf s = P s := by
  have hnd := invList_nodup hlt hinj
  have hlen : (invList n P).length = n := by simp [invList]
  have hPs : P s < (invList n P).length := by rw [hlen]; exact hlt s hs
  have hget : (invList n P)[P s]'hPs = s := by
    simp only [invList, List.getElem_map, List.getElem_range]
    have hs' : s < ((List.range n).map P).length := by simpa using hs
    have := (fwd_nodup hinj).idxOf_getElem s hs'
    simpa using this
  rw [← hnd.idxOf_getElem (P s) hPs, hget]

end inversa

/-! ## 2. Aritmética modular -/

theorem eq_of_add_mul_mod_le {n e T x z : Nat} (he : Nat.Coprime e n) (hz : z < n) (hxz : x ≤ z)
    (h : (T + e * z) % n = (T + e * x) % n) : x = z := by
  have h1 := Nat.sub_mod_eq_zero_of_mod_eq h
  have h2 : (T + e * z) - (T + e * x) = e * (z - x) := by rw [Nat.mul_sub]; omega
  rw [h2] at h1
  have h3 : n ∣ e * (z - x) := Nat.dvd_of_mod_eq_zero h1
  have h4 : n ∣ z - x := Nat.Coprime.dvd_of_dvd_mul_left (Nat.Coprime.symm he) h3
  have h5 : z - x = 0 := Nat.eq_zero_of_dvd_of_lt h4 (by omega)
  omega

/-- Cancelación de un factor coprimo con el módulo: `T + e·x ≡ T + e·z (mod n)`, con `x, z < n` y
`e` coprimo con `n`, implica `x = z`. -/
theorem eq_of_add_mul_mod {n e T x z : Nat} (he : Nat.Coprime e n) (hx : x < n) (hz : z < n)
    (h : (T + e * x) % n = (T + e * z) % n) : x = z := by
  rcases Nat.le_total x z with hxz | hzx
  · exact eq_of_add_mul_mod_le he hz hxz h.symm
  · exact (eq_of_add_mul_mod_le he hx hzx h).symm

theorem mul_add_lt {N1 N2 a y : Nat} (ha : a < N1) (hy : y < N2) : N2 * a + y < N1 * N2 := by
  have h : N2 * (a + 1) ≤ N2 * N1 := Nat.mul_le_mul_left N2 ha
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm N2 N1] at h
  omega

/-! ## 3. La recíproca de la reformulación -/

/-- **Definición literal ⇒ reformulación**: en un rectángulo florentino, dos filas distintas son
compatibles (la diferencia de posiciones es inyectiva). -/
theorem compatible_of_isFlorentine {N : Nat} {rows : List (List Nat)} (h : IsFlorentine N rows)
    {i j : Nat} (hi : i < rows.length) (hj : j < rows.length) (hij : i ≠ j) :
    Compatible N rows[i] rows[j] := by
  intro c d hc hd heq
  by_cases hcd : c = d
  · exact hcd
  · exfalso
    have pX := h.perm _ (List.getElem_mem hi)
    have pY := h.perm _ (List.getElem_mem hj)
    have cX : c ∈ rows[i] := pX.mem_iff.2 (List.mem_range.2 hc)
    have dX : d ∈ rows[i] := pX.mem_iff.2 (List.mem_range.2 hd)
    have cY : c ∈ rows[j] := pY.mem_iff.2 (List.mem_range.2 hc)
    have dY : d ∈ rows[j] := pY.mem_iff.2 (List.mem_range.2 hd)
    have gcX : rows[i][rows[i].idxOf c]? = some c := by
      rw [List.getElem?_eq_getElem (List.idxOf_lt_length_of_mem cX), List.getElem_idxOf]
    have gdX : rows[i][rows[i].idxOf d]? = some d := by
      rw [List.getElem?_eq_getElem (List.idxOf_lt_length_of_mem dX), List.getElem_idxOf]
    have gcY : rows[j][rows[j].idxOf c]? = some c := by
      rw [List.getElem?_eq_getElem (List.idxOf_lt_length_of_mem cY), List.getElem_idxOf]
    have gdY : rows[j][rows[j].idxOf d]? = some d := by
      rw [List.getElem?_eq_getElem (List.idxOf_lt_length_of_mem dY), List.getElem_idxOf]
    have hne : rows[i].idxOf c ≠ rows[i].idxOf d := fun e => hcd (idxOf_inj cX dX e)
    generalize rows[i].idxOf c = p at gcX hne heq
    generalize rows[i].idxOf d = p' at gdX hne heq
    generalize rows[j].idxOf c = q at gcY heq
    generalize rows[j].idxOf d = q' at gdY heq
    rcases Nat.lt_or_gt_of_ne hne with hlt | hlt
    · -- d está `p' − p` lugares a la derecha de c en las dos filas
      have e1 : p + (p' - p) = p' := by omega
      have e2 : q + (p' - p) = q' := by omega
      have aX : AtDist rows[i] c d (p' - p) := ⟨p, gcX, by rw [e1]; exact gdX⟩
      have aY : AtDist rows[j] c d (p' - p) := ⟨q, gcY, by rw [e2]; exact gdY⟩
      exact hij (h.atMostOne c d (p' - p) hcd (by omega) i j hi hj aX aY)
    · -- c está `p − p'` lugares a la derecha de d en las dos filas
      have e1 : p' + (p - p') = p := by omega
      have e2 : q' + (p - p') = q := by omega
      have aX : AtDist rows[i] d c (p - p') := ⟨p', gdX, by rw [e1]; exact gcX⟩
      have aY : AtDist rows[j] d c (p - p') := ⟨q', gdY, by rw [e2]; exact gcY⟩
      exact hij (h.atMostOne d c (p - p') (Ne.symm hcd) (by omega) i j hi hj aX aY)

/-! ## 4. La construcción producto -/

/-- Posición del símbolo `s = c·N2 + x` (`c = s / N2`, `x = s % N2`) en la fila nueva hecha con la
fila `X` (sobre `N1` símbolos) y el multiplicador `k`: `N2·P_X(c) + (k·x mod N2)`. -/
def posProd (N2 : Nat) (X : List Nat) (k s : Nat) : Nat :=
  N2 * X.idxOf (s / N2) + (k * (s % N2)) % N2

/-- La fila nueva: el símbolo `s` va en la posición `posProd N2 X k s`. -/
def filaProd (N1 N2 : Nat) (X : List Nat) (k : Nat) : List Nat :=
  invList (N1 * N2) (posProd N2 X k)

/-- Las filas nuevas: la fila `i` (desde 0) usa la fila `i` vieja y el multiplicador `i + 1`. -/
def filasProd (N1 N2 : Nat) (rows : List (List Nat)) : List (List Nat) :=
  rows.mapIdx (fun i X => filaProd N1 N2 X (i + 1))

section construccion

variable {N1 N2 : Nat} {X Y : List Nat}

theorem pos_of_lt_mul {s : Nat} (hs : s < N1 * N2) : 0 < N2 := by
  rcases Nat.eq_zero_or_pos N2 with h | h
  · rw [h, Nat.mul_zero] at hs; omega
  · exact h

theorem div_mem (hX : X.Perm (List.range N1)) {s : Nat} (hs : s < N1 * N2) : s / N2 ∈ X :=
  hX.mem_iff.2 (List.mem_range.2 ((Nat.div_lt_iff_lt_mul (pos_of_lt_mul hs)).2 hs))

theorem idxOf_div_lt (hX : X.Perm (List.range N1)) {s : Nat} (hs : s < N1 * N2) :
    X.idxOf (s / N2) < N1 := by
  have := List.idxOf_lt_length_of_mem (div_mem hX hs)
  rwa [hX.length_eq, List.length_range] at this

theorem posProd_lt (hX : X.Perm (List.range N1)) (k : Nat) {s : Nat} (hs : s < N1 * N2) :
    posProd N2 X k s < N1 * N2 :=
  mul_add_lt (idxOf_div_lt hX hs) (Nat.mod_lt _ (pos_of_lt_mul hs))

theorem posProd_inj (hX : X.Perm (List.range N1)) {k : Nat} (hk : Nat.Coprime k N2) {s t : Nat}
    (hs : s < N1 * N2) (ht : t < N1 * N2) (h : posProd N2 X k s = posProd N2 X k t) : s = t := by
  have hN2 := pos_of_lt_mul hs
  unfold posProd at h
  have hy : (k * (s % N2)) % N2 = (k * (t % N2)) % N2 := by
    have := congrArg (· % N2) h
    simpa [Nat.mul_add_mod, Nat.mod_mod] using this
  have ha : X.idxOf (s / N2) = X.idxOf (t / N2) := by
    rw [hy] at h
    exact Nat.eq_of_mul_eq_mul_left hN2 (Nat.add_right_cancel h)
  have hc : s / N2 = t / N2 := idxOf_inj (div_mem hX hs) (div_mem hX ht) ha
  have hx : s % N2 = t % N2 := by
    have hy' : (0 + k * (s % N2)) % N2 = (0 + k * (t % N2)) % N2 := by
      simpa only [Nat.zero_add] using hy
    exact eq_of_add_mul_mod hk (Nat.mod_lt _ hN2) (Nat.mod_lt _ hN2) hy'
  rw [← Nat.div_add_mod s N2, ← Nat.div_add_mod t N2, hc, hx]

theorem filaProd_perm (hX : X.Perm (List.range N1)) {k : Nat} (hk : Nat.Coprime k N2) :
    (filaProd N1 N2 X k).Perm (List.range (N1 * N2)) :=
  invList_perm (fun _ hs => posProd_lt hX k hs) (fun _ _ hs ht => posProd_inj hX hk hs ht)

theorem idxOf_filaProd (hX : X.Perm (List.range N1)) {k : Nat} (hk : Nat.Coprime k N2) {s : Nat}
    (hs : s < N1 * N2) : (filaProd N1 N2 X k).idxOf s = posProd N2 X k s :=
  idxOf_invList (fun _ hs => posProd_lt hX k hs) (fun _ _ hs ht => posProd_inj hX hk hs ht) hs

/-- El corazón de la prueba: si `X`, `Y` son compatibles y `e` es coprimo con `N2`, las filas
nuevas con multiplicadores `k` y `k + e` son compatibles. -/
theorem posProd_compat (hX : X.Perm (List.range N1))
    (hc : Compatible N1 X Y) {k e : Nat} (he : Nat.Coprime e N2) {s t : Nat}
    (hs : s < N1 * N2) (ht : t < N1 * N2)
    (h : (posProd N2 X k s : Int) - posProd N2 Y (k + e) s =
      (posProd N2 X k t : Int) - posProd N2 Y (k + e) t) : s = t := by
  have hN2 := pos_of_lt_mul hs
  have hcs := idxOf_div_lt hX hs
  have hct := idxOf_div_lt hX ht
  have hc_lt : s / N2 < N1 := (Nat.div_lt_iff_lt_mul hN2).2 hs
  have hd_lt : t / N2 < N1 := (Nat.div_lt_iff_lt_mul hN2).2 ht
  have hcomp := hc (s / N2) (t / N2) hc_lt hd_lt
  unfold posProd at h
  have es := Nat.div_add_mod s N2
  have et := Nat.div_add_mod t N2
  generalize s / N2 = c at h hcomp hcs es
  generalize t / N2 = d at h hcomp hct et
  have hx := Nat.mod_lt s hN2
  have hz := Nat.mod_lt t hN2
  generalize s % N2 = x at h hx es
  generalize t % N2 = z at h hz et
  generalize X.idxOf c = a at h hcomp
  generalize Y.idxOf c = b at h hcomp
  generalize X.idxOf d = a' at h hcomp
  generalize Y.idxOf d = b' at h hcomp
  -- la igualdad en `Nat`, reordenada
  have hnat : N2 * (a + b') + ((k * x) % N2 + ((k + e) * z) % N2) =
      N2 * (a' + b) + ((k * z) % N2 + ((k + e) * x) % N2) := by
    rw [Nat.mul_add, Nat.mul_add]; omega
  -- módulo `N2`
  have hmod : (k * x + (k + e) * z) % N2 = (k * z + (k + e) * x) % N2 := by
    have := congrArg (· % N2) hnat
    simp only [Nat.mul_add_mod] at this
    rw [Nat.add_mod (k * x), Nat.add_mod (k * z)]
    simpa only [Nat.mod_mod] using this
  have hmod' : ((k * x + k * z) + e * z) % N2 = ((k * x + k * z) + e * x) % N2 := by
    have e1 : k * x + (k + e) * z = (k * x + k * z) + e * z := by rw [Nat.add_mul]; omega
    have e2 : k * z + (k + e) * x = (k * x + k * z) + e * x := by rw [Nat.add_mul]; omega
    rw [← e1, ← e2]; exact hmod
  have hxz : z = x := eq_of_add_mul_mod he hz hx hmod'
  subst hxz
  have hab : a + b' = a' + b := Nat.eq_of_mul_eq_mul_left hN2 (by omega)
  have hcd : c = d := hcomp (by omega)
  rw [← es, ← et, hcd]

/-- Las filas nuevas `k` y `k + e` (`k`, `k + e` y `e` coprimos con `N2`) son compatibles. -/
theorem filaProd_compatible (hX : X.Perm (List.range N1)) (hY : Y.Perm (List.range N1))
    (hc : Compatible N1 X Y) {k e : Nat} (hk : Nat.Coprime k N2) (hke : Nat.Coprime (k + e) N2)
    (he : Nat.Coprime e N2) :
    Compatible (N1 * N2) (filaProd N1 N2 X k) (filaProd N1 N2 Y (k + e)) := by
  intro s t hs ht h
  rw [idxOf_filaProd hX hk hs, idxOf_filaProd hX hk ht, idxOf_filaProd hY hke hs,
    idxOf_filaProd hY hke ht] at h
  exact posProd_compat hX hc he hs ht h

end construccion

theorem length_filasProd (N1 N2 : Nat) (rows : List (List Nat)) :
    (filasProd N1 N2 rows).length = rows.length := by
  simp [filasProd]

theorem getElem_filasProd {N1 N2 : Nat} {rows : List (List Nat)} {i : Nat}
    (hi : i < (filasProd N1 N2 rows).length) :
    (filasProd N1 N2 rows)[i] =
      filaProd N1 N2 (rows[i]'(by rwa [length_filasProd] at hi)) (i + 1) := by
  simp [filasProd]

/-- Las filas de `filasProd` forman un rectángulo florentino sobre `N1·N2` símbolos. -/
theorem isFlorentine_filasProd {r N1 N2 : Nat} {rows : List (List Nat)}
    (h : IsFlorentine N1 rows) (hlen : rows.length = r)
    (hN2 : ∀ d, 1 ≤ d → d ≤ r → Nat.Coprime d N2) :
    IsFlorentine (N1 * N2) (filasProd N1 N2 rows) := by
  apply isFlorentine_of_compatible
  · intro F hF
    obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hF
    have hi' : i < rows.length := by rwa [length_filasProd] at hi
    rw [getElem_filasProd]
    exact filaProd_perm (h.perm _ (List.getElem_mem hi')) (hN2 (i + 1) (by omega) (by omega))
  · intro i j hi hj hij
    have hi' : i < rows.length := by rwa [length_filasProd] at hi
    have hj' : j < rows.length := by rwa [length_filasProd] at hj
    rw [getElem_filasProd, getElem_filasProd]
    have hje : j + 1 = (i + 1) + (j - i) := by omega
    rw [hje]
    exact filaProd_compatible (h.perm _ (List.getElem_mem hi')) (h.perm _ (List.getElem_mem hj'))
      (compatible_of_isFlorentine h hi' hj' (by omega))
      (hN2 (i + 1) (by omega) (by omega)) (by rw [← hje]; exact hN2 (j + 1) (by omega) (by omega))
      (hN2 (j - i) (by omega) (by omega))

/-- **Teorema producto.** Si hay un rectángulo florentino de `r` filas sobre `N1` símbolos y todo
`d` con `1 ≤ d ≤ r` es coprimo con `N2`, hay uno de `r` filas sobre `N1·N2` símbolos. -/
theorem producto {r N1 N2 : Nat} (h : HasFlorentine r N1)
    (hN2 : ∀ d, 1 ≤ d → d ≤ r → Nat.Coprime d N2) : HasFlorentine r (N1 * N2) := by
  obtain ⟨rows, hlen, hf⟩ := h
  exact ⟨filasProd N1 N2 rows, by rw [length_filasProd, hlen], isFlorentine_filasProd hf hlen hN2⟩

/-- La hipótesis de `producto` dicha con divisores: todo divisor `p ≥ 2` de `N2` es mayor que `r`
(para `N2 ≥ 2`: `r` es menor que el menor factor primo de `N2`). -/
theorem coprimos_iff_divisores {r N2 : Nat} :
    (∀ d, 1 ≤ d → d ≤ r → Nat.Coprime d N2) ↔ (∀ p, 2 ≤ p → p ∣ N2 → r < p) := by
  constructor
  · intro h p hp hpN
    by_cases hr : p ≤ r
    · have h1 : Nat.gcd p N2 = 1 := h p (by omega) hr
      have h2 : Nat.gcd p N2 = p := Nat.gcd_eq_left hpN
      omega
    · omega
  · intro h d hd hdr
    have hg1 : Nat.gcd d N2 ∣ d := Nat.gcd_dvd_left d N2
    have hg2 : Nat.gcd d N2 ∣ N2 := Nat.gcd_dvd_right d N2
    have hpos : 0 < Nat.gcd d N2 := Nat.gcd_pos_of_pos_left N2 (by omega)
    have hle : Nat.gcd d N2 ≤ d := Nat.le_of_dvd (by omega) hg1
    by_cases h2 : 2 ≤ Nat.gcd d N2
    · have := h _ h2 hg2
      omega
    · show Nat.gcd d N2 = 1
      omega

/-- `producto` con la hipótesis en términos de divisores. -/
theorem producto' {r N1 N2 : Nat} (h : HasFlorentine r N1)
    (hN2 : ∀ p, 2 ≤ p → p ∣ N2 → r < p) : HasFlorentine r (N1 * N2) :=
  producto h (coprimos_iff_divisores.2 hN2)

/-- Sacar filas: un rectángulo florentino de `r` filas da uno de `r' ≤ r` filas (las primeras). -/
theorem hasFlorentine_of_le {r r' N : Nat} (h : HasFlorentine r N) (hle : r' ≤ r) :
    HasFlorentine r' N := by
  obtain ⟨rows, hlen, hf⟩ := h
  refine ⟨rows.take r', by rw [List.length_take, hlen]; omega, ⟨?_, ?_⟩⟩
  · intro row hrow
    exact hf.perm row (List.mem_of_mem_take hrow)
  · intro a b m hab hm i j hi hj hxi hxj
    have hi' : i < rows.length := by rw [List.length_take] at hi; omega
    have hj' : j < rows.length := by rw [List.length_take] at hj; omega
    rw [List.getElem_take] at hxi hxj
    exact hf.atMostOne a b m hab hm i j hi' hj' hxi hxj

/-- «`F(N1·N2) ≥ min(F(N1), p − 1)`»: con `s ≤ r` filas y todo `d ≤ s` coprimo con `N2`. -/
theorem producto_min {r s N1 N2 : Nat} (h : HasFlorentine r N1) (hs : s ≤ r)
    (hN2 : ∀ d, 1 ≤ d → d ≤ s → Nat.Coprime d N2) : HasFlorentine s (N1 * N2) :=
  producto (hasFlorentine_of_le h hs) hN2

end Florentinos
