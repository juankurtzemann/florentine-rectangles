import Florentinos.Defs

/-!
# Verificador booleano y su corrección

Reformulación (fase 1, `factibilidad/florentinos/INFORME.md` §1): sea `P_X(s)` la posición del
símbolo `s` en la fila `X`. Si `X` e `Y` tienen las dos a `b` exactamente `m` lugares a la
derecha de `a`, entonces `P_X(b) − P_X(a) = m = P_Y(b) − P_Y(a)`, o sea
`P_X(a) − P_Y(a) = P_X(b) − P_Y(b)`. Por lo tanto, si para cada par de filas distintas la función
`s ↦ P_X(s) − P_Y(s)` es inyectiva, el arreglo es florentino. Esa es la dirección que se usa (y se
prueba abajo, `check_correct`); la recíproca también vale pero no hace falta.

`check r N rows` hace:
1. `rows` tiene `r` filas;
2. cada fila tiene largo `N`, símbolos `< N`, sin repetir, y la máscara de bits de sus símbolos
   es exactamente `2^N − 1` (o sea, aparecen todos los `s < N`);
3. calcula una vez por fila la inversa `inv N X = [P_X(0), …, P_X(N−1)]` en una pasada: arma el
   natural `E = Σ_p p · 2^(w·X[p])` con `w = log₂ N + 1` (con `|||` y `<<<`, que el kernel hace
   con GMP) y lee sus `N` bloques de `w` bits (`enc`, `digs`; corrección: `inv_getElem?`);
4. para cada par de filas `i < j`, los `N` números `P_X(s) + N − P_Y(s)` (todos en `1..2N−1`)
   son distintos (máscara de bits de `2N` bits).

Costo: unos `2·r·N` pasos para las inversas más `r(r−1)/2 · N` para los pares.

Las funciones que evalúa el kernel están escritas con recursores crudos (`List.rec`, `Nat.rec`) y
son `noncomputable` (no se compilan): el kernel las reduce más rápido que la recursión compilada con
`brecOn`. `force` obliga a evaluar la máscara a un literal en cada paso.
-/

namespace Florentinos

/-- `force v k = k v`, pero el kernel evalúa `v` a un literal antes de pasárselo a `k`. -/
noncomputable def force (v : Nat) (k : Nat → Bool) : Bool :=
  Nat.rec (motive := fun _ => Bool) (k 0) (fun m _ => k (m + 1)) v

theorem force_eq (v : Nat) (k : Nat → Bool) : force v k = k v := by
  cases v <;> rfl

/-- `force` para resultados en `Nat`. -/
noncomputable def forceN (v : Nat) (k : Nat → Nat) : Nat :=
  Nat.rec (motive := fun _ => Nat) (k 0) (fun m _ => k (m + 1)) v

theorem forceN_eq (v : Nat) (k : Nat → Nat) : forceN v k = k v := by
  cases v <;> rfl

/-- `force` para resultados en `List Nat`. -/
noncomputable def forceL (v : Nat) (k : Nat → List Nat) : List Nat :=
  Nat.rec (motive := fun _ => List Nat) (k 0) (fun m _ => k (m + 1)) v

theorem forceL_eq (v : Nat) (k : Nat → List Nat) : forceL v k = k v := by
  cases v <;> rfl

/-- Todos los elementos son `< N`. -/
noncomputable def allLt (N : Nat) (l : List Nat) : Bool :=
  List.rec true (fun x _ ih => Nat.blt x N && ih) l

/-- Sin repetidos y sin tocar los bits ya prendidos en `m`. -/
noncomputable def nodupMask (l : List Nat) (m : Nat) : Bool :=
  List.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun c _ ih m => !Nat.testBit m c && force (m ||| (1 <<< c)) ih) l m

/-- Largo de una lista. -/
noncomputable def len (l : List Nat) : Nat :=
  List.rec 0 (fun _ _ ih => ih + 1) l

/-- Sin repetidos, sin tocar los bits de `m`, y al final la máscara es exactamente `t`. -/
noncomputable def fullMask (l : List Nat) (m t : Nat) : Bool :=
  List.rec (motive := fun _ => Nat → Bool) (fun m => Nat.beq m t)
    (fun c _ ih m => !Nat.testBit m c && force (m ||| (1 <<< c)) ih) l m

/-- `enc w X p E = E ||| Σ_k (p + k) <<< (w·X[k])`: guarda la posición de cada símbolo `x` en el
bloque `x` de `w` bits. -/
noncomputable def enc (w : Nat) (X : List Nat) (p E : Nat) : Nat :=
  List.rec (motive := fun _ => Nat → Nat → Nat) (fun _ E => E)
    (fun x _ ih p E => forceN (Nat.lor E (Nat.shiftLeft p (Nat.mul w x))) (ih (Nat.add p 1))) X p E

/-- Los primeros `k` bloques de `w` bits de `E` (el menos significativo primero). -/
noncomputable def digs (w k E : Nat) : List Nat :=
  Nat.rec (motive := fun _ => Nat → List Nat) (fun _ => [])
    (fun _ ih E => Nat.mod E (Nat.pow 2 w) :: forceL (Nat.shiftRight E w) ih) k E

/-- La inversa de la fila: `[P_X(0), …, P_X(N−1)]`, en bloques de `w = log₂ N + 1` bits
(`N < 2^w`). -/
noncomputable def inv (N : Nat) (X : List Nat) : List Nat :=
  digs (Nat.log2 N + 1) N (enc (Nat.log2 N + 1) X 0 0)

/-- `P_X(s) + N − P_Y(s)` para cada `s`, a partir de las inversas `Q = P_X`, `R = P_Y`. -/
noncomputable def diffs (N : Nat) (Q R : List Nat) : List Nat :=
  List.rec (motive := fun _ => List Nat → List Nat) (fun _ => [])
    (fun q _ ih R => List.rec (motive := fun _ => List Nat) [] (fun r R' _ => (q + N - r) :: ih R') R)
    Q R

/-- Diferencias y máscara en una sola pasada (es `nodupMask (diffs N Q R) m`, ver `pairOK_eq`),
con las operaciones de `Nat` escritas directo para que el kernel no desarme instancias. Acá no se
usa `force`: medido, sin `force` es 1,6 veces más rápido (la máscara se evalúa igual al hacer el
`testBit` del paso siguiente, y el kernel guarda el resultado). `Bool.rec false x b` es `b && x`
escrito con el recursor crudo (otro 15 % menos). -/
noncomputable def pairOK (N : Nat) (Q R : List Nat) (m : Nat) : Bool :=
  List.rec (motive := fun _ => List Nat → Nat → Bool) (fun _ _ => true)
    (fun q _ ih R m => List.rec (motive := fun _ => Bool) true
      (fun r R' _ => Bool.rec (motive := fun _ => Bool) false
        (ih R' (Nat.lor m (Nat.shiftLeft 1 (Nat.sub (Nat.add q N) r))))
        (Nat.beq (Nat.land (Nat.shiftRight m (Nat.sub (Nat.add q N) r)) 1) 0)) R) Q R m

/-- Una fila empaquetada en un natural, `k` dígitos en base `B` (el menos significativo primero).
Solo sirve para que el certificado se elabore rápido (un literal de 10.000 números no se elabora);
el verificador no confía en el empaquetado: chequea las filas que salen. -/
noncomputable def unpack (B k n : Nat) : List Nat :=
  Nat.rec (motive := fun _ => Nat → List Nat) (fun _ => [])
    (fun _ ih n => Nat.mod n B :: ih (Nat.div n B)) k n

/-- Todas las filas empaquetadas. -/
noncomputable def unpackRows (B N : Nat) (ns : List Nat) : List (List Nat) :=
  List.rec [] (fun n _ ih => unpack B N n :: ih) ns

/-- Una fila: largo `N`, símbolos `< N` y distintos, y cada `s < N` presente. -/
noncomputable def rowOK (N : Nat) (X : List Nat) : Bool :=
  Nat.beq (len X) N && allLt N X && fullMask X 0 (Nat.sub (Nat.pow 2 N) 1)

/-- Todas las filas cumplen `rowOK`. -/
noncomputable def allRows (N : Nat) (rows : List (List Nat)) : Bool :=
  List.rec true (fun X _ ih => rowOK N X && ih) rows

/-- Para cada par `Q` antes que `R` en la lista de inversas, las diferencias son distintas. -/
noncomputable def allPairs (N : Nat) (Qs : List (List Nat)) : Bool :=
  List.rec (motive := fun _ => Bool) true
    (fun Q rest ih =>
      Bool.rec (motive := fun _ => Bool) false ih
        (List.rec (motive := fun _ => Bool) true
          (fun R _ ih2 => Bool.rec (motive := fun _ => Bool) false ih2 (pairOK N Q R 0)) rest)) Qs

/-- Las inversas de todas las filas. -/
noncomputable def invs (N : Nat) (rows : List (List Nat)) : List (List Nat) :=
  List.rec [] (fun X _ ih => inv N X :: ih) rows

/-- **El verificador.** -/
noncomputable def check (r N : Nat) (rows : List (List Nat)) : Bool :=
  Nat.beq (List.rec 0 (fun _ _ ih => ih + 1) rows) r && allRows N rows && allPairs N (invs N rows)

/-! ### Especificaciones -/

theorem allLt_spec (N : Nat) : ∀ l : List Nat, allLt N l = true → ∀ x ∈ l, x < N
  | [], _ => by simp
  | x :: xs, h => by
    have h' : (Nat.blt x N && allLt N xs) = true := h
    rw [Bool.and_eq_true, Nat.blt_eq] at h'
    intro y hy
    rcases List.mem_cons.1 hy with rfl | hy
    · exact h'.1
    · exact allLt_spec N xs h'.2 y hy

theorem nodupMask_spec : ∀ (l : List Nat) (m : Nat), nodupMask l m = true →
    l.Nodup ∧ ∀ x ∈ l, Nat.testBit m x = false
  | [], _, _ => by simp
  | c :: cs, m, h => by
    have h' : (!Nat.testBit m c && force (m ||| (1 <<< c)) (nodupMask cs)) = true := h
    rw [force_eq, Bool.and_eq_true, Bool.not_eq_true'] at h'
    obtain ⟨hc, hrest⟩ := h'
    obtain ⟨hnd, hbits⟩ := nodupMask_spec cs _ hrest
    have hb : ∀ d, Nat.testBit (m ||| (1 <<< c)) d = (Nat.testBit m d || decide (c = d)) := by
      intro d
      rw [Nat.testBit_or, Nat.one_shiftLeft, Nat.testBit_two_pow]
    refine ⟨List.nodup_cons.2 ⟨fun hx => ?_, hnd⟩, ?_⟩
    · have := hbits c hx; rw [hb] at this; simp at this
    · intro y hy
      rcases List.mem_cons.1 hy with rfl | hy
      · exact hc
      · have := hbits y hy; rw [hb] at this
        simp only [Bool.or_eq_false_iff] at this
        exact this.1

theorem len_eq : ∀ l : List Nat, len l = l.length
  | [] => rfl
  | _ :: xs => by
    show len xs + 1 = _
    rw [len_eq xs]; rfl

theorem invs_eq (N : Nat) : ∀ rows : List (List Nat), invs N rows = rows.map (inv N)
  | [] => rfl
  | X :: xs => by
    show inv N X :: invs N xs = _
    rw [invs_eq N xs]; rfl

theorem diffs_eq (N : Nat) : ∀ Q R : List Nat,
    diffs N Q R = List.zipWith (fun q r => q + N - r) Q R
  | [], _ => rfl
  | _ :: _, [] => rfl
  | q :: Q, r :: R => by
    show (q + N - r) :: diffs N Q R = _
    rw [diffs_eq N Q R]; rfl

theorem fullMask_spec : ∀ (l : List Nat) (m t : Nat), fullMask l m t = true →
    l.Nodup ∧ (∀ x ∈ l, Nat.testBit m x = false) ∧
      ∀ i, Nat.testBit t i = true → Nat.testBit m i = true ∨ i ∈ l
  | [], m, t, h => by
    have h' : Nat.beq m t = true := h
    rw [Nat.beq_eq] at h'
    subst h'
    exact ⟨List.nodup_nil, by simp, fun i hi => Or.inl hi⟩
  | c :: cs, m, t, h => by
    have h' : (!Nat.testBit m c && force (m ||| (1 <<< c)) (fun m' => fullMask cs m' t)) = true := h
    rw [force_eq, Bool.and_eq_true, Bool.not_eq_true'] at h'
    obtain ⟨hc, hrest⟩ := h'
    obtain ⟨hnd, hbits, hfull⟩ := fullMask_spec cs _ t hrest
    have hb : ∀ d, Nat.testBit (m ||| (1 <<< c)) d = (Nat.testBit m d || decide (c = d)) := by
      intro d
      rw [Nat.testBit_or, Nat.one_shiftLeft, Nat.testBit_two_pow]
    refine ⟨List.nodup_cons.2 ⟨fun hx => ?_, hnd⟩, ?_, ?_⟩
    · have := hbits c hx; rw [hb] at this; simp at this
    · intro y hy
      rcases List.mem_cons.1 hy with rfl | hy
      · exact hc
      · have := hbits y hy; rw [hb] at this
        simp only [Bool.or_eq_false_iff] at this
        exact this.1
    · intro i hi
      rcases hfull i hi with h1 | h1
      · rw [hb, Bool.or_eq_true] at h1
        rcases h1 with h1 | h1
        · exact Or.inl h1
        · exact Or.inr (List.mem_cons.2 (Or.inl (of_decide_eq_true h1).symm))
      · exact Or.inr (List.mem_cons_of_mem _ h1)

theorem enc_cons (w x : Nat) (xs : List Nat) (p E : Nat) :
    enc w (x :: xs) p E = enc w xs (p + 1) (E ||| (p <<< (w * x))) := by
  show forceN (Nat.lor E (Nat.shiftLeft p (Nat.mul w x))) (enc w xs (Nat.add p 1)) = _
  rw [forceN_eq]; rfl

/-- Qué bits prende `enc`. -/
theorem enc_testBit (w : Nat) : ∀ (X : List Nat) (p E i : Nat),
    Nat.testBit (enc w X p E) i = true ↔
      Nat.testBit E i = true ∨ ∃ k, ∃ hk : k < X.length, Nat.testBit ((p + k) <<< (w * X[k])) i = true
  | [], p, E, i => by
    show Nat.testBit E i = true ↔ _
    simp
  | x :: xs, p, E, i => by
    rw [enc_cons, enc_testBit w xs, Nat.testBit_or, Bool.or_eq_true]
    constructor
    · rintro ((h | h) | ⟨k, hk, h⟩)
      · exact Or.inl h
      · exact Or.inr ⟨0, by simp, by simpa using h⟩
      · refine Or.inr ⟨k + 1, by simp; omega, ?_⟩
        have e : p + (k + 1) = p + 1 + k := by omega
        simpa [e] using h
    · rintro (h | ⟨k, hk, h⟩)
      · exact Or.inl (Or.inl h)
      · cases k with
        | zero => exact Or.inl (Or.inr (by simpa using h))
        | succ k =>
          refine Or.inr ⟨k, by simp at hk; omega, ?_⟩
          have e : p + 1 + k = p + (k + 1) := by omega
          rw [e]; simpa using h

/-- El bloque `a` de `enc w X 0 0` es la posición de `a` en `X`. -/
theorem dig_enc {w : Nat} {X : List Nat} (hnd : X.Nodup) (hlen : X.length ≤ 2 ^ w) {q a : Nat}
    (hq : X[q]? = some a) : (enc w X 0 0 >>> (w * a)) % 2 ^ w = q := by
  obtain ⟨hql, hqa⟩ := List.getElem?_eq_some_iff.1 hq
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]
  by_cases hi : i < w
  · simp only [hi, decide_true, Bool.true_and]
    apply Bool.eq_iff_iff.2
    rw [enc_testBit]
    simp only [Nat.zero_testBit, Bool.false_eq_true, false_or, Nat.zero_add]
    constructor
    · rintro ⟨k, hk, h⟩
      rw [Nat.testBit_shiftLeft] at h
      simp only [Bool.and_eq_true, decide_eq_true_eq] at h
      obtain ⟨h1, h2⟩ := h
      have hk2 : k < 2 ^ w := by omega
      have hxa : X[k] = a := by
        rcases Nat.lt_trichotomy X[k] a with hlt | heq | hgt
        · exfalso
          have hm : w * X[k] + w ≤ w * a := by
            have := Nat.mul_le_mul_left w (Nat.succ_le_of_lt hlt)
            rw [Nat.mul_succ] at this; exact this
          have hz := Nat.testBit_lt_two_pow (x := k) (i := w * a + i - w * X[k])
            (Nat.lt_of_lt_of_le hk2 (Nat.pow_le_pow_right (by decide) (by omega)))
          rw [hz] at h2; exact absurd h2 (by simp)
        · exact heq
        · exfalso
          have hm : w * a + w ≤ w * X[k] := by
            have := Nat.mul_le_mul_left w (Nat.succ_le_of_lt hgt)
            rw [Nat.mul_succ] at this; exact this
          omega
      have hkq : k = q := hnd.getElem_inj.1 (hxa.trans hqa.symm)
      subst hkq
      have e : w * a + i - w * X[k] = i := by rw [hxa]; omega
      rw [e] at h2; exact h2
    · intro h
      refine ⟨q, hql, ?_⟩
      rw [Nat.testBit_shiftLeft, hqa]
      simp only [Bool.and_eq_true, decide_eq_true_eq]
      refine ⟨by omega, ?_⟩
      have e : w * a + i - w * a = i := by omega
      rw [e]; exact h
  · simp only [hi, decide_false, Bool.false_and]
    have hq2 : q < 2 ^ i :=
      Nat.lt_of_lt_of_le (by omega : q < 2 ^ w) (Nat.pow_le_pow_right (by decide) (by omega))
    exact (Nat.testBit_lt_two_pow hq2).symm

theorem digs_succ (w k E : Nat) : digs w (k + 1) E = (E % 2 ^ w) :: digs w k (E >>> w) := by
  show Nat.mod E (Nat.pow 2 w) :: forceL (Nat.shiftRight E w) (digs w k) = _
  rw [forceL_eq]; rfl

theorem length_digs (w : Nat) : ∀ k E, (digs w k E).length = k
  | 0, _ => rfl
  | k + 1, E => by rw [digs_succ, List.length_cons, length_digs w k]

theorem digs_getElem? (w : Nat) : ∀ (k E s : Nat), s < k →
    (digs w k E)[s]? = some ((E >>> (w * s)) % 2 ^ w)
  | 0, _, _, h => absurd h (Nat.not_lt_zero _)
  | k + 1, E, 0, _ => by rw [digs_succ]; simp
  | k + 1, E, s + 1, h => by
    rw [digs_succ, List.getElem?_cons_succ, digs_getElem? w k _ s (by omega), Nat.mul_succ,
      Nat.add_comm, Nat.shiftRight_add]

theorem length_inv (N : Nat) (X : List Nat) : (inv N X).length = N := length_digs _ _ _

/-- **La inversa es la inversa:** si `a < N` está en la posición `q` de una fila sin repetidos de
largo `≤ N`, el lugar `a` de `inv N X` es `q`. -/
theorem inv_getElem? {N : Nat} {X : List Nat} (hnd : X.Nodup) (hlen : X.length ≤ N) {q a : Nat}
    (hq : X[q]? = some a) (ha : a < N) : (inv N X)[a]? = some q := by
  unfold inv
  rw [digs_getElem? _ _ _ _ ha, dig_enc hnd (Nat.le_trans hlen (Nat.le_of_lt Nat.lt_log2_self)) hq]

/-- Lo que garantiza `rowOK`. -/
theorem rowOK_spec (N : Nat) (X : List Nat) (h : rowOK N X = true) :
    X.length = N ∧ X.Nodup ∧ (∀ x ∈ X, x < N) ∧ X.Perm (List.range N) := by
  unfold rowOK at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨hlen, hlt⟩, hfull⟩ := h
  rw [Nat.beq_eq, len_eq] at hlen
  have hlt' := allLt_spec N X hlt
  obtain ⟨hnd', -, hall⟩ := fullMask_spec X 0 _ hfull
  refine ⟨hlen, hnd', hlt', ?_⟩
  rw [List.perm_ext_iff_of_nodup hnd' List.nodup_range]
  intro a
  rw [List.mem_range]
  refine ⟨hlt' a, fun ha => ?_⟩
  have hbit : Nat.testBit (Nat.sub (Nat.pow 2 N) 1) a = true := by
    show Nat.testBit (2 ^ N - 1) a = true
    rw [Nat.testBit_two_pow_sub_one]; exact decide_eq_true ha
  rcases hall a hbit with h0 | h0
  · simp at h0
  · exact h0

theorem allRows_spec (N : Nat) : ∀ rows : List (List Nat), allRows N rows = true →
    ∀ X ∈ rows, rowOK N X = true
  | [], _ => by simp
  | X :: xs, h => by
    have h' : (rowOK N X && allRows N xs) = true := h
    rw [Bool.and_eq_true] at h'
    intro Y hY
    rcases List.mem_cons.1 hY with rfl | hY
    · exact h'.1
    · exact allRows_spec N xs h'.2 Y hY

theorem testBit_eq_beq (m v : Nat) :
    Nat.testBit m v = !Nat.beq (Nat.land (Nat.shiftRight m v) 1) 0 := by
  have e : Nat.testBit m v = (1 &&& (m >>> v) != 0) := rfl
  have e2 : Nat.land (Nat.shiftRight m v) 1 = (m >>> v) % 2 := Nat.and_one_is_mod _
  rw [e, e2, Nat.one_and_eq_mod_two]
  rcases Nat.mod_two_eq_zero_or_one (m >>> v) with h | h <;> rw [h] <;> rfl

theorem pairOK_eq (N : Nat) : ∀ (Q R : List Nat) (m : Nat), pairOK N Q R m = nodupMask (diffs N Q R) m
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | q :: Q, r :: R, m => by
    show (Nat.beq (Nat.land (Nat.shiftRight m (q + N - r)) 1) 0 &&
        pairOK N Q R (Nat.lor m (Nat.shiftLeft 1 (q + N - r)))) =
      (!Nat.testBit m (q + N - r) && force (m ||| (1 <<< (q + N - r))) (nodupMask (diffs N Q R)))
    rw [force_eq, testBit_eq_beq, Bool.not_not, pairOK_eq N Q R]
    rfl

theorem allPairs_spec (N : Nat) : ∀ Qs : List (List Nat), allPairs N Qs = true →
    Qs.Pairwise (fun Q R => (diffs N Q R).Nodup)
  | [], _ => List.Pairwise.nil
  | Q :: rest, h => by
    have h' : (List.rec (motive := fun _ => Bool) true
        (fun R _ ih2 => Bool.rec (motive := fun _ => Bool) false ih2 (pairOK N Q R 0)) rest && allPairs N rest) = true := h
    rw [Bool.and_eq_true] at h'
    refine List.Pairwise.cons ?_ (allPairs_spec N rest h'.2)
    have key : ∀ l : List (List Nat), List.rec (motive := fun _ => Bool) true
        (fun R _ ih2 => Bool.rec (motive := fun _ => Bool) false ih2 (pairOK N Q R 0)) l = true →
        ∀ R ∈ l, (diffs N Q R).Nodup := by
      intro l
      induction l with
      | nil => simp
      | cons R l ih =>
        intro hl
        have hl' : (pairOK N Q R 0 && List.rec (motive := fun _ => Bool) true
            (fun R _ ih2 => Bool.rec (motive := fun _ => Bool) false ih2 (pairOK N Q R 0)) l) = true := hl
        rw [Bool.and_eq_true, pairOK_eq] at hl'
        intro R' hR'
        rcases List.mem_cons.1 hR' with rfl | hR'
        · exact (nodupMask_spec _ 0 hl'.1).1
        · exact ih hl'.2 R' hR'
    exact key rest h'.1

theorem length_rec_eq : ∀ rows : List (List Nat),
    List.rec (motive := fun _ => Nat) 0 (fun _ _ ih => ih + 1) rows = rows.length
  | [] => rfl
  | _ :: xs => by
    show List.rec (motive := fun _ => Nat) 0 (fun _ _ ih => ih + 1) xs + 1 = _
    rw [length_rec_eq xs]; rfl

theorem nodup_getElem?_inj {l : List Nat} (hnd : l.Nodup) {i j v : Nat}
    (hi : l[i]? = some v) (hj : l[j]? = some v) : i = j := by
  obtain ⟨hi1, hi2⟩ := List.getElem?_eq_some_iff.1 hi
  obtain ⟨hj1, hj2⟩ := List.getElem?_eq_some_iff.1 hj
  exact hnd.getElem_inj.1 (hi2.trans hj2.symm)

/-- El paso clave: dos filas distintas (`i < j`) que pasan el chequeo no comparten
`(a, b, m)` con `a ≠ b`. -/
theorem no_common_of_pairwise {N : Nat} {X Y : List Nat}
    (hX : X.length = N ∧ X.Nodup ∧ (∀ x ∈ X, x < N))
    (hY : Y.length = N ∧ Y.Nodup ∧ (∀ x ∈ Y, x < N))
    (hd : (diffs N (inv N X) (inv N Y)).Nodup) {a b m : Nat}
    (hx : AtDist X a b m) (hy : AtDist Y a b m) : a = b := by
  obtain ⟨p, hpa, hpb⟩ := hx
  obtain ⟨q, hqa, hqb⟩ := hy
  have ha : a < N := hX.2.2 a (List.mem_of_getElem? hpa)
  have hb : b < N := hX.2.2 b (List.mem_of_getElem? hpb)
  have hqm : q + m < N := by
    have := (List.getElem?_eq_some_iff.1 hqb).1; omega
  have e1 := inv_getElem? hX.2.1 (Nat.le_of_eq hX.1) hpa ha
  have e2 := inv_getElem? hX.2.1 (Nat.le_of_eq hX.1) hpb hb
  have e3 := inv_getElem? hY.2.1 (Nat.le_of_eq hY.1) hqa ha
  have e4 := inv_getElem? hY.2.1 (Nat.le_of_eq hY.1) hqb hb
  rw [diffs_eq] at hd
  have g1 : (List.zipWith (fun q r => q + N - r) (inv N X) (inv N Y))[a]? = some (p + N - q) := by
    rw [List.getElem?_zipWith, e1, e3]
  have g2 : (List.zipWith (fun q r => q + N - r) (inv N X) (inv N Y))[b]? = some (p + N - q) := by
    rw [List.getElem?_zipWith, e2, e4]
    show some (p + m + N - (q + m)) = some (p + N - q)
    congr 1; omega
  exact nodup_getElem?_inj hd g1 g2

/-- **Corrección del verificador:** si `check r N rows = true`, `rows` es un rectángulo
florentino de `r` filas sobre `N` símbolos (definición literal). -/
theorem check_correct {r N : Nat} {rows : List (List Nat)} (h : check r N rows = true) :
    rows.length = r ∧ IsFlorentine N rows := by
  unfold check at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨hlen, hrows⟩, hpairs⟩ := h
  rw [Nat.beq_eq, length_rec_eq] at hlen
  have hrow := allRows_spec N rows hrows
  have hpw := allPairs_spec N _ hpairs
  rw [invs_eq, List.pairwise_map, List.pairwise_iff_getElem] at hpw
  refine ⟨hlen, ⟨fun X hX => (rowOK_spec N X (hrow X hX)).2.2.2, ?_⟩⟩
  intro a b m hab _ i j hi hj hxi hxj
  have spec : ∀ k (hk : k < rows.length),
      rows[k].length = N ∧ rows[k].Nodup ∧ (∀ x ∈ rows[k], x < N) := by
    intro k hk
    obtain ⟨h1, h2, h3, _⟩ := rowOK_spec N _ (hrow _ (List.getElem_mem hk))
    exact ⟨h1, h2, h3⟩
  rcases Nat.lt_trichotomy i j with hij | hij | hij
  · exact absurd (no_common_of_pairwise (spec i hi) (spec j hj) (hpw i j hi hj hij) hxi hxj) hab
  · exact hij
  · exact absurd (no_common_of_pairwise (spec j hj) (spec i hi) (hpw j i hj hi hij) hxj hxi) hab

/-- Forma para las celdas: el verificador da `true` ⇒ `F(N) ≥ r`. -/
theorem hasFlorentine_of_check {r N : Nat} (rows : List (List Nat)) (h : check r N rows = true) :
    HasFlorentine r N :=
  ⟨rows, check_correct h⟩

/-- Forma para las celdas con filas empaquetadas. -/
theorem hasFlorentine_of_check_packed {r N B : Nat} (ns : List Nat)
    (h : check r N (unpackRows B N ns) = true) : HasFlorentine r N :=
  hasFlorentine_of_check _ h

end Florentinos
