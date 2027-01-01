import Std

/-!
Finite counting behind the factorials in `generalization/scales.md` §6 and
`generalization/audits/mass.md` §3. A bit is attached to each *position*,
so equal factor sizes do not identify distinct choices. All identities are
cross-multiplied over the naturals. No statement here evaluates an integral.
-/
namespace Sun.Short.Factorials

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => exact Nat.zero_lt_one
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos _) ih

/-- Each word assigns the labelled positions to a specified first side
and a specified second side. The first side is coded by `true`. -/
def masks : Nat → Nat → List (List Bool)
  | 0, 0 => [[]]
  | 0, b+1 => (masks 0 b).map (false :: ·)
  | a+1, 0 => (masks a 0).map (true :: ·)
  | a+1, b+1 =>
    (masks a (b+1)).map (true :: ·) ++ (masks (a+1) b).map (false :: ·)
termination_by a b => a + b
decreasing_by all_goals omega

theorem mem_masks (w : List Bool) (a b : Nat) :
    w ∈ masks a b ↔ w.count true = a ∧ w.count false = b := by
  induction w generalizing a b with
  | nil => cases a <;> cases b <;> simp [masks]
  | cons x w ih =>
    cases x <;> cases a <;> cases b <;>
      simp [masks, ih]

private theorem prepend_nodup (x : Bool) (ws : List (List Bool))
    (hw : ws.Nodup) : (ws.map (x :: ·)).Nodup := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    rw [List.nodup_cons] at hw
    simp [hw.1, ih hw.2]

private theorem branches_nodup (us vs : List (List Bool))
    (hu : us.Nodup) (hv : vs.Nodup) :
    (us.map (true :: ·) ++ vs.map (false :: ·)).Nodup := by
  induction us with
  | nil => simpa using prepend_nodup false vs hv
  | cons u us ih =>
    rw [List.nodup_cons] at hu
    simp [hu.1, ih hu.2]

theorem masks_nodup (a b : Nat) : (masks a b).Nodup := by
  induction a generalizing b with
  | zero =>
    induction b with
    | zero => simp [masks]
    | succ b ih =>
      rw [masks]
      exact prepend_nodup _ _ ih
  | succ a ha =>
    induction b with
    | zero =>
      rw [masks]
      exact prepend_nodup _ _ (ha 0)
    | succ b hb =>
      rw [masks]
      exact branches_nodup _ _ (ha (b+1)) hb

/-- Label assignments cancel the binomial coefficient, even with both
sides of equal cardinality. There is no quotient by swapping sides. -/
theorem masks_factorial (a b : Nat) :
    (masks a b).length * (fact a * fact b) = fact (a+b) := by
  induction a generalizing b with
  | zero =>
    have h (m : Nat) : (masks 0 m).length = 1 := by
      induction m with
      | zero => simp [masks]
      | succ m ih => rw [masks, List.length_map, ih]
    simp [h, fact]
  | succ a ha =>
    induction b with
    | zero =>
      rw [masks, List.length_map]
      have h := ha 0
      simp [fact] at h ⊢
      rw [← Nat.mul_assoc, Nat.mul_comm (masks a 0).length, Nat.mul_assoc, h]
    | succ b hb =>
      rw [masks, List.length_append, List.length_map, List.length_map, Nat.add_mul]
      calc
        _ = (a+1) * ((masks a (b+1)).length * (fact a * fact (b+1))) +
            (b+1) * ((masks (a+1) b).length * (fact (a+1) * fact b)) := by
              simp only [fact, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
        _ = (a+1 + (b+1)) * fact (a + (b+1)) := by
              rw [ha (b+1), hb, Nat.add_mul (a+1) (b+1), show a+1+b = a+(b+1) by omega]
        _ = fact (a+1 + (b+1)) := by
              rw [show a+1 + (b+1) = (a+(b+1))+1 by omega]
              rfl

/-- There are exactly `n+1` choices of a singled-out position. -/
theorem singleton_choices (n : Nat) : (masks 1 n).length = n+1 := by
  apply Nat.eq_of_mul_eq_mul_right (fact_pos n)
  have h := masks_factorial 1 n
  rw [Nat.add_comm 1 n] at h
  simpa [fact] using h

/-- Product of the factorials of the band counts. -/
def denominator : List Nat → Nat
  | [] => 1
  | n :: ns => fact n * denominator ns

theorem denominator_pos (ns : List Nat) : 0 < denominator ns := by
  induction ns with
  | nil => exact Nat.zero_lt_one
  | cons n ns ih => exact Nat.mul_pos (fact_pos n) ih

/-- Pick the positions of the first band, then use the unchosen positions
in their original order for all remaining bands. -/
def assignments : List Nat → Nat
  | [] => 1
  | n :: ns => (masks n ns.sum).length * assignments ns

theorem assignments_factorial (ns : List Nat) :
    assignments ns * denominator ns = fact ns.sum := by
  induction ns with
  | nil => rfl
  | cons n ns ih =>
    rw [assignments, denominator, List.sum_cons]
    calc
      _ = (masks n ns.sum).length * (fact n * (assignments ns * denominator ns)) := by
            ac_rfl
      _ = fact (n + ns.sum) := by rw [ih, masks_factorial]

/-! A band assignment is a word of natural numbers, one per position.
The first band has number zero. Peeling it off gives a mask and the
remaining word, with all remaining band numbers decreased by one. -/

def peel : List Nat → List Bool × List Nat
  | [] => ([], [])
  | 0 :: w => (true :: (peel w).1, (peel w).2)
  | (a+1) :: w => (false :: (peel w).1, a :: (peel w).2)

def paint : List Bool → List Nat → List Nat
  | [], _ => []
  | true :: m, w => 0 :: paint m w
  | false :: m, a :: w => (a+1) :: paint m w
  | false :: _, [] => []  -- Unreachable for masks of the required counts.

theorem paint_peel (w : List Nat) : paint (peel w).1 (peel w).2 = w := by
  induction w with
  | nil => rfl
  | cons a w ih => cases a <;> simp [peel, paint, ih]

theorem peel_paint (m : List Bool) (w : List Nat) (h : m.count false = w.length) :
    peel (paint m w) = (m, w) := by
  induction m generalizing w with
  | nil => cases w <;> simp_all [paint, peel]
  | cons b m ih =>
    cases b with
    | false =>
      cases w with
      | nil => simp at h
      | cons a w =>
        simp at h
        simp [paint, peel, ih w h]
    | true =>
      simp at h
      simp [paint, peel, ih w h]

theorem peel_counts (w : List Nat) :
    (peel w).1.count true = w.count 0 ∧
    (peel w).1.count false = (peel w).2.length ∧
    w.length = w.count 0 + (peel w).2.length := by
  induction w with
  | nil => simp [peel]
  | cons a w ih =>
    cases a <;> simp [peel, ih.1, ih.2.1, ih.2.2] <;> omega

/-- Exactly the specified number of occurrences of each band, with no
out-of-range labels. -/
def Fits : List Nat → List Nat → Prop
  | [], w => w = []
  | n :: ns, w => w.count 0 = n ∧ Fits ns (peel w).2

theorem peel_count_succ (w : List Nat) (i : Nat) :
    (peel w).2.count i = w.count (i+1) := by
  induction w with
  | nil => rfl
  | cons a w ih => cases a <;> simp [peel, List.count_cons, ih]

theorem fits_iff_counts (ns w : List Nat) :
    Fits ns w ↔ ∀ i : Nat, w.count i = ns[i]?.getD 0 := by
  induction ns generalizing w with
  | nil =>
    cases w with
    | nil => simp [Fits]
    | cons a w =>
      constructor
      · simp [Fits]
      · intro h
        have h' := h a
        simp at h'
  | cons n ns ih =>
    rw [Fits, ih]
    constructor
    · rintro ⟨h0, hr⟩ i
      cases i with
      | zero => simpa using h0
      | succ i => simpa [peel_count_succ] using hr i
    · intro h
      exact ⟨by simpa using h 0, fun i => by simpa [peel_count_succ] using h (i+1)⟩

theorem fits_length {ns w : List Nat} (h : Fits ns w) : w.length = ns.sum := by
  induction ns generalizing w with
  | nil => rw [Fits] at h; simp [h]
  | cons n ns ih =>
    rw [Fits] at h
    rw [(peel_counts w).2.2, h.1, ih h.2, List.sum_cons]

def words : List Nat → List (List Nat)
  | [] => [[]]
  | n :: ns => (masks n ns.sum).flatMap fun m => (words ns).map (paint m)

theorem mem_words (ns w : List Nat) : w ∈ words ns ↔ Fits ns w := by
  induction ns generalizing w with
  | nil => simp [words, Fits]
  | cons n ns ih =>
    rw [words, List.mem_flatMap, Fits]
    constructor
    · rintro ⟨m, hm, hw⟩
      obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hw
      obtain ⟨ht, hf⟩ := (mem_masks m _ _).mp hm
      have hu' := (ih u).mp hu
      have hp := peel_paint m u (hf.trans (fits_length hu').symm)
      rw [← (peel_counts (paint m u)).1, hp]
      exact ⟨ht, hu'⟩
    · rintro ⟨h0, hr⟩
      refine ⟨(peel w).1, (mem_masks _ _ _).mpr ?_, List.mem_map.mpr ?_⟩
      · exact ⟨(peel_counts w).1.trans h0, (peel_counts w).2.1.trans (fits_length hr)⟩
      · exact ⟨(peel w).2, (ih _).mpr hr, paint_peel w⟩

private theorem map_nodup {α β : Type} (f : α → β) (xs : List α) (hn : xs.Nodup)
    (hinj : ∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x = y) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro h
      obtain ⟨x, hx, hxa⟩ := List.mem_map.mp h
      have he := hinj x (by simp [hx]) a (by simp) hxa
      exact hn.1 (he ▸ hx)
    · exact ih hn.2 (fun x hx y hy => hinj x (by simp [hx]) y (by simp [hy]))

private theorem painted_nodup (ms : List (List Bool)) (ws : List (List Nat))
    (hm : ms.Nodup) (hw : ws.Nodup)
    (h : ∀ m ∈ ms, ∀ w ∈ ws, m.count false = w.length) :
    (ms.flatMap fun m => ws.map (paint m)).Nodup := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    rw [List.nodup_cons] at hm
    rw [List.flatMap_cons, List.nodup_append]
    have hc (w) (hw' : w ∈ ws) := peel_paint m w (h m (by simp) w hw')
    refine ⟨map_nodup _ _ hw ?_, ih hm.2 (fun b hb => h b (by simp [hb])), ?_⟩
    · intro x hx y hy he
      have hp := congrArg peel he
      rw [hc x hx, hc y hy] at hp
      exact congrArg Prod.snd hp
    · intro x hx y hy he
      obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hx
      obtain ⟨b, hb, hy⟩ := List.mem_flatMap.mp hy
      obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hy
      have hp := congrArg peel he
      rw [hc u hu, peel_paint b v (h b (by simp [hb]) v hv)] at hp
      have hmb : m = b := congrArg Prod.fst hp
      exact hm.1 (hmb.symm ▸ hb)

theorem words_nodup (ns : List Nat) : (words ns).Nodup := by
  induction ns with
  | nil => simp [words]
  | cons n ns ih =>
    rw [words]
    apply painted_nodup _ _ (masks_nodup _ _) ih
    intro m hm w hw
    exact ((mem_masks m _ _).mp hm).2.trans (fits_length ((mem_words ns w).mp hw)).symm

theorem words_length (ns : List Nat) : (words ns).length = assignments ns := by
  induction ns with
  | nil => rfl
  | cons n ns ih =>
    rw [words, assignments]
    generalize masks n ns.sum = ms
    induction ms with
    | nil => simp
    | cons m ms ih' =>
      rw [List.flatMap_cons, List.length_append, List.length_map, ih, ih',
          List.length_cons, Nat.succ_mul, Nat.add_comm]

theorem words_factorial (ns : List Nat) :
    (words ns).length * denominator ns = fact ns.sum := by
  rw [words_length, assignments_factorial]

/-- The exact multinomial normalization used for the five bands, and
equally valid for any number of bands. -/
theorem band_assignments (ns : List Nat) :
    (words ns).Nodup ∧
    (∀ w, w ∈ words ns ↔ ∀ i : Nat, w.count i = ns[i]?.getD 0) ∧
    (words ns).length * denominator ns = fact ns.sum := by
  exact ⟨words_nodup ns, fun w => (mem_words ns w).trans (fits_iff_counts ns w),
    words_factorial ns⟩

/-- Deleting one coordinate in a specified nonempty band. The number
of choices of that coordinate cancels the factorial ratio. -/
theorem remove_coordinate (before after : List Nat) (n : Nat) :
    (n+1) * denominator (before ++ n :: after) =
    denominator (before ++ (n+1) :: after) := by
  induction before with
  | nil => simp [denominator, fact, Nat.mul_assoc]
  | cons x xs ih =>
    simp only [List.cons_append, denominator]
    rw [Nat.mul_left_comm, ih]

/-- A pair of counts per band gives the number of labelled splits by
choosing independently in each band. -/
def splitChoices : List (Nat × Nat) → Nat
  | [] => 1
  | (a,b) :: ps => (masks a b).length * splitChoices ps

theorem split_factorial (ps : List (Nat × Nat)) :
    splitChoices ps * (denominator (ps.map Prod.fst) * denominator (ps.map Prod.snd)) =
    denominator (ps.map (fun p => p.1 + p.2)) := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    obtain ⟨a,b⟩ := p
    simp only [splitChoices, List.map_cons, denominator]
    calc
      _ = ((masks a b).length * (fact a * fact b)) *
          (splitChoices ps * (denominator (ps.map Prod.fst) *
             denominator (ps.map Prod.snd))) := by ac_rfl
      _ = _ := by rw [masks_factorial, ih]

private theorem total_count (ps : List (Nat × Nat)) :
    (ps.map Prod.fst).sum + (ps.map Prod.snd).sum =
    (ps.map (fun p => p.1+p.2)).sum := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [← ih]
    ac_rfl

/-- Choosing positions for each band and then splitting each band
gives the same total as choosing a side first and assigning bands to
the two sides separately. This holds for every finite list of bands. -/
theorem split_assignments (ps : List (Nat × Nat)) :
    (masks (ps.map Prod.fst).sum (ps.map Prod.snd).sum).length *
      (assignments (ps.map Prod.fst) * assignments (ps.map Prod.snd)) =
    assignments (ps.map (fun p => p.1+p.2)) * splitChoices ps := by
  apply Nat.eq_of_mul_eq_mul_right
    (Nat.mul_pos (denominator_pos (ps.map Prod.fst)) (denominator_pos (ps.map Prod.snd)))
  calc
    _ = (masks (ps.map Prod.fst).sum (ps.map Prod.snd).sum).length *
        ((assignments (ps.map Prod.fst) * denominator (ps.map Prod.fst)) *
         (assignments (ps.map Prod.snd) * denominator (ps.map Prod.snd))) := by ac_rfl
    _ = fact (ps.map (fun p => p.1+p.2)).sum := by
          rw [assignments_factorial, assignments_factorial, masks_factorial, total_count]
    _ = _ := by rw [Nat.mul_assoc, split_factorial, assignments_factorial]

end Sun.Short.Factorials
