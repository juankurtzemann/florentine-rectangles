import Florentinos.Defs

/-!
# La reformulación implica la definición literal

`MARCO.md`: sea `P_X(s)` la posición del símbolo `s` en la fila `X`; las filas `X`, `Y` son
compatibles si `s ↦ P_X(s) − P_Y(s)` es inyectiva (como función a los enteros). Acá `P_X(s)` es
`X.idxOf s` (la posición de la primera aparición; en una permutación, la única) y la resta es en
`Int`.

`isFlorentine_of_compatible`: si todas las filas son permutaciones de `0, …, N−1` y cada par de
filas `i < j` es compatible, el arreglo es florentino (definición literal). Es la dirección que
usa el verificador (`Florentinos.Check`, que la vuelve a probar sobre sus propias estructuras de
datos); este enunciado queda como versión limpia, independiente del verificador.
-/

namespace Florentinos

/-- `s ↦ P_X(s) − P_Y(s)` es inyectiva en `s < N`. -/
def Compatible (N : Nat) (X Y : List Nat) : Prop :=
  ∀ s t : Nat, s < N → t < N →
    ((X.idxOf s : Int) - Y.idxOf s = (X.idxOf t : Int) - Y.idxOf t) → s = t

/-- Dos filas compatibles no comparten ninguna terna `(a, b, m)` con `a ≠ b`. -/
theorem eq_of_compatible {N : Nat} {X Y : List Nat} (hX : X.Perm (List.range N))
    (hY : Y.Perm (List.range N)) (hc : Compatible N X Y) {a b m : Nat}
    (hx : AtDist X a b m) (hy : AtDist Y a b m) : a = b := by
  obtain ⟨p, hpa, hpb⟩ := hx
  obtain ⟨q, hqa, hqb⟩ := hy
  have nX : X.Nodup := hX.symm.nodup List.nodup_range
  have nY : Y.Nodup := hY.symm.nodup List.nodup_range
  obtain ⟨hp1, hp2⟩ := List.getElem?_eq_some_iff.1 hpa
  obtain ⟨hp3, hp4⟩ := List.getElem?_eq_some_iff.1 hpb
  obtain ⟨hq1, hq2⟩ := List.getElem?_eq_some_iff.1 hqa
  obtain ⟨hq3, hq4⟩ := List.getElem?_eq_some_iff.1 hqb
  have e1 : X.idxOf a = p := by rw [← hp2]; exact nX.idxOf_getElem p hp1
  have e2 : X.idxOf b = p + m := by rw [← hp4]; exact nX.idxOf_getElem _ hp3
  have e3 : Y.idxOf a = q := by rw [← hq2]; exact nY.idxOf_getElem q hq1
  have e4 : Y.idxOf b = q + m := by rw [← hq4]; exact nY.idxOf_getElem _ hq3
  have ha : a < N := List.mem_range.1 (hX.mem_iff.1 (List.mem_of_getElem? hpa))
  have hb : b < N := List.mem_range.1 (hX.mem_iff.1 (List.mem_of_getElem? hpb))
  exact hc a b ha hb (by rw [e1, e2, e3, e4]; omega)

/-- **Reformulación ⇒ definición literal.** -/
theorem isFlorentine_of_compatible {N : Nat} {rows : List (List Nat)}
    (hperm : ∀ X ∈ rows, X.Perm (List.range N))
    (hcomp : ∀ (i j : Nat) (hi : i < rows.length) (hj : j < rows.length), i < j →
      Compatible N rows[i] rows[j]) :
    IsFlorentine N rows := by
  refine ⟨hperm, ?_⟩
  intro a b m hab _ i j hi hj hxi hxj
  have pi := hperm _ (List.getElem_mem hi)
  have pj := hperm _ (List.getElem_mem hj)
  rcases Nat.lt_trichotomy i j with h | h | h
  · exact absurd (eq_of_compatible pi pj (hcomp i j hi hj h) hxi hxj) hab
  · exact h
  · exact absurd (eq_of_compatible pj pi (hcomp j i hj hi h) hxj hxi) hab

end Florentinos
