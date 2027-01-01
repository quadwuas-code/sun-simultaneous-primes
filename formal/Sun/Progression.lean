import Sun.Compare

/-!
# An unconditional progression estimate for the actual square sequence

Over one full period in k we know exactly how many positive terms of
the divisibility indicator occur. Summation by parts handles variable
coefficients. Averaging over a set of distinct parents costs at most
2X+d roots for each modulus d, without any sieve bound on the parents.
All finite estimates here include composite and nonsquarefree moduli.
-/
namespace Sun.Progression
open Sun.Chain Sun.Compare Sun.Endpoint
open Classical
noncomputable section

def hit (d p k : Nat) : Prop := d ∣ sunRule.Q p k ∧ sunRule.Q p k % 2 = 1

def roots (d p : Nat) := tally (List.range d) (hit d p)

private theorem period (d p k : Nat) : hit d p (d+k) ↔ hit d p k := by
  rw [hit,hit,sun_eval,sun_eval]
  have he : p+(d+k)*(d+k+1) = p+k*(k+1)+d*(d+2*k+1) := by grind only
  have hd : d ∣ d*(d+2*k+1) := Nat.dvd_mul_right _ _
  have even (a : Nat) : 2 ∣ a*(a+1) := by
    rcases (show a%2 = 0 ∨ a%2 = 1 by omega) with hh|hh
    · exact Nat.dvd_trans (Nat.dvd_of_mod_eq_zero hh) (Nat.dvd_mul_right _ _)
    · exact Nat.dvd_trans (Nat.dvd_of_mod_eq_zero (show (a+1)%2=0 by omega))
        (Nat.dvd_mul_left _ _)
  have odd (a : Nat) : (p+a*(a+1))%2 = p%2 := by
    rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd (even a),Nat.add_zero,Nat.mod_mod]
  rw [odd,odd,he,← Nat.dvd_add_iff_left hd]

private theorem clash {d p q k : Nat} (h : hit d p k) (h' : hit d q k)
    (hdiv : p/d = q/d) (hd : 0 < d) : p = q := by
  have e := Nat.mod_eq_zero_of_dvd h.1
  have e' := Nat.mod_eq_zero_of_dvd h'.1
  rw [sun_eval] at e e'
  have hp := Nat.mod_add_div p d
  have hq := Nat.mod_add_div q d
  rw [hdiv] at hp
  have hp' := Nat.mod_lt p hd
  have hq' := Nat.mod_lt q hd
  have h₁ : ¬p < q := fun lt => by
    have := mod_spacing (show p+k*(k+1) < q+k*(k+1) by omega) (e.trans e'.symm)
    omega
  have h₂ : ¬q < p := fun lt => by
    have := mod_spacing (show q+k*(k+1) < p+k*(k+1) by omega) (e'.trans e.symm)
    omega
  omega

/-- Inject a pair (p,k) satisfying the local test into the single
integer d·⌊p/d⌋ + k, with k in [0,d). -/
theorem root_mean {s : List Nat} {X d : Nat} (hd : 0 < d)
    (hn : s.Nodup) (hx : ∀ p ∈ s, p ≤ 2*X) :
    total s (roots d) ≤ 2*X+d := by
  let P := fun z : Nat × Nat => hit d z.1 z.2
  let L := fun z : Nat × Nat => d*(z.1/d) + z.2
  have hh : total s (roots d) = tally (pairs s (fun _ => List.range d)) P :=
    (tally_pairs s _ P).symm
  rw [hh]
  apply tally_labels (pairs_nodup hn fun _ _ => List.nodup_range) _ L
  · rintro ⟨p,k⟩ h _
    obtain ⟨hp,hk⟩ := mem_pairs.mp h
    change d*(p/d)+k < _
    exact Nat.add_lt_add_of_le_of_lt (Nat.le_trans (Nat.mul_div_le _ _) (hx p hp))
      (List.mem_range.mp hk)
  · rintro ⟨p,k⟩ h hu ⟨q,l⟩ h' hv eq
    have hk := List.mem_range.mp (mem_pairs.mp h).2
    have hl := List.mem_range.mp (mem_pairs.mp h').2
    change d*(p/d)+k = d*(q/d)+l at eq
    have ht := congrArg (fun n => n%d) eq
    simp only [Nat.mul_add_mod, Nat.mod_eq_of_lt hk, Nat.mod_eq_of_lt hl] at ht
    subst l
    have hv' : p/d = q/d := Nat.eq_of_mul_eq_mul_left hd (Nat.add_right_cancel eq)
    have hpq : p = q := clash (k := k) hu hv hv' hd
    rw [hpq]


def delta (d p k : Nat) : Int :=
  (d : Int)*(if hit d p k then 1 else 0) - (roots d p : Int)

def partialSum (d p n : Nat) := sum (List.range n) (delta d p)

theorem partial_formula (d p n : Nat) :
    partialSum d p n = (d:Int)*tally (List.range n) (hit d p) - (n:Int)*roots d p := by
  have nh : sum (List.range n) (fun _ => (roots d p:Int)) = (n:Int)*roots d p := by
    induction n with
    | zero => simp
    | succ n ih => rw [List.range_succ,sum_append,ih]; simp [Int.add_mul]
  have sel : (select (List.range n) (hit d p)).length = tally (List.range n) (hit d p) :=
    (tally_filter _ _).symm
  unfold partialSum delta
  rw [sum_sub,nh,mul_sum,sum_indicator,sel]

theorem partial_period (d p n : Nat) :
    partialSum d p (d+n) = partialSum d p n := by
  have zero : sum (List.range d) (delta d p) = 0 := by
    change partialSum d p d = 0
    rw [partial_formula]
    unfold roots
    omega
  unfold partialSum
  rw [List.range_add,sum_append,zero,Int.zero_add,sum_map]
  apply sum_congr
  intro k _
  simp [delta, period]

theorem partial_bound {d : Nat} (hd : 0 < d) (p n : Nat) :
    (partialSum d p n).natAbs ≤ d * roots d p := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : d ≤ n
    · rw [← Nat.add_sub_of_le h, partial_period]
      exact ih (n-d) (by omega)
    have h1 : tally (List.range n) (hit d p) ≤ roots d p := by
      unfold roots
      rw [show d = n+(d-n) by omega, List.range_add]
      simp only [tally_filter,List.filter_append,List.length_append]
      omega
    have h2 := Nat.mul_le_mul_left d h1
    have h3 := Nat.mul_le_mul_right (roots d p) (show n ≤ d by omega)
    rw [partial_formula,← Int.natCast_mul,← Int.natCast_mul]
    omega


/-- Variation including the right endpoint term. -/
def variation (w : Nat → Int) (n : Nat) :=
  (w n).natAbs + total (List.range n) (fun i => (w i - w (i+1)).natAbs)

private theorem triangle {α : Type} (s : List α) (f : α → Int) {g : α → Nat}
    (h : ∀ x ∈ s, (f x).natAbs ≤ g x) :
    (sum s f).natAbs ≤ total s g := by
  induction s with
  | nil => simp
  | cons a s ih =>
    rw [sum_cons,total_cons]
    exact Nat.le_trans (Int.natAbs_add_le _ _)
      (Nat.add_le_add (h a (by simp)) (ih fun x hx => h x (by simp [hx])))

theorem summation_by_parts (d p n : Nat) (w : Nat → Int) :
    sum (List.range n) (fun k => w k * delta d p k) =
    w n * partialSum d p n + sum (List.range n)
      (fun k => (w k - w (k+1))*partialSum d p (k+1)) := by
  induction n with
  | zero => simp [partialSum]
  | succ n ih =>
    have step : partialSum d p (n+1) = partialSum d p n + delta d p n := by
      unfold partialSum
      rw [List.range_succ,sum_append]
      simp
    rw [List.range_succ,sum_append,sum_append,ih]
    simp only [sum_cons,sum_nil,Int.add_zero,step]
    grind only

theorem weighted_bound {d : Nat} (hd : 0 < d) (p n : Nat) (w : Nat → Int) :
    (sum (List.range n) (fun k => w k * delta d p k)).natAbs ≤
       d * roots d p * variation w n := by
  rw [summation_by_parts]
  unfold variation
  rw [Nat.mul_add,← total_scale]
  apply Nat.le_trans (Int.natAbs_add_le _ _)
  apply Nat.add_le_add
  · rw [Int.natAbs_mul,Nat.mul_comm]
    exact Nat.mul_le_mul_right _ (partial_bound hd p n)
  · apply triangle
    intro k _
    rw [Int.natAbs_mul,Nat.mul_comm]
    exact Nat.mul_le_mul_right _ (partial_bound hd p (k+1))

theorem average_bound {s : List Nat} {d X W n : Nat}
    (hd : 0 < d) (hn : s.Nodup) (hx : ∀ p ∈ s, p ≤ 2*X)
    (w : Nat → Nat → Int) (hw : ∀ p ∈ s, variation (w p) n ≤ W)
    (γ : Nat → Int) (hg : ∀ p ∈ s, (γ p).natAbs ≤ 1) :
    (sum s fun p => γ p * sum (List.range n) (fun k => w p k * delta d p k)).natAbs ≤
       d * ((2*X+d)*W) := by
  have h := root_mean hd hn hx
  apply Nat.le_trans _ (Nat.mul_le_mul_left d (Nat.mul_le_mul_right W h))
  rw [Nat.mul_comm (total _ _), ← total_scale, ← total_scale]
  apply triangle
  intro p hp
  rw [Int.natAbs_mul]
  apply Nat.le_trans (Nat.mul_le_mul (hg _ hp)
    (Nat.le_trans (weighted_bound hd p n (w p))
     (Nat.mul_le_mul_left _ (hw p hp))))
  rw [Nat.one_mul]
  exact Nat.le_of_eq (by ac_rfl)


/-- Row-average prediction, multiplied by d to avoid division. -/
def main (t : Test) (X p d : Nat) : Int :=
  sum (upto (2*X)) fun k => amplitude t X p k * (roots d p : Int)

theorem progression_square {t : Test} {X p Y : Nat}
    (hc : ∀ k, support t X p k → sunRule.Q p k ≤ Y) (d : Nat) :
    progression Y (square t X p) d =
      sum (upto (2*X)) (fun k => amplitude t X p k * residue (sunRule.Q p k) d) := by
  let F := fun q k : Nat => residue q d *
    (if 4*q+1 = (2*k+1)^2+4*p then amplitude t X p k else 0)
  have ht : progression Y (square t X p) d =
      sum (upto Y) fun q => sum (upto (2*X)) (F q) := by
    simp only [progression,square,F,mul_sum]
  rw [ht,swap]
  apply sum_congr
  intro k _
  have hr (q) : F q k = if q = sunRule.Q p k then
      residue q d * amplitude t X p k else 0 := by
    simp only [F,square_iff]
    split <;> simp
  simp only [hr]
  rw [sum_single (s := upto Y) List.nodup_range (sunRule.Q p k)
      (fun q => residue q d * amplitude t X p k)]
  by_cases hs : support t X p k
  · simp [mem_upto,hc k hs,Int.mul_comm]
  · simp [amplitude,hs]

theorem exact_error {t : Test} {X p Y : Nat}
    (hc : ∀ k, support t X p k → sunRule.Q p k ≤ Y) (d : Nat) :
    (d:Int)*progression Y (square t X p) d - main t X p d =
      sum (upto (2*X)) (fun k => amplitude t X p k * delta d p k) := by
  rw [progression_square hc, main, ← mul_sum, ← sum_sub]
  apply sum_congr
  intro k _
  have he : delta d p k = (d:Int)*residue (sunRule.Q p k) d - (roots d p : Int) := by
    unfold delta hit residue
    split <;> simp_all
  rw [he]
  grind only

/-- Only the *model* and the exact period mean appear in this error. -/
def modelError (t : Test) (X Y : Nat) (s : List Nat) (M : Nat → Nat → Int)
    (γ : Nat → Int) (d : Nat) : Int :=
  sum s fun p => γ p * ((d:Int)*progression Y (M p) d - main t X p d)

theorem signed_progression {t : Test} {X Y : Nat} {s : List Nat}
    (hc : ∀ p ∈ s, ∀ k, support t X p k → sunRule.Q p k ≤ Y)
    (M : Nat → Nat → Int) (γ : Nat → Int) (d : Nat) :
    (d:Int)*progression Y (signed t X s M γ) d =
    modelError t X Y s M γ d -
      sum s fun p => γ p * sum (upto (2*X)) (fun k => amplitude t X p k * delta d p k) := by
  let F := fun q p => residue q d * (γ p * (M p q - square t X p q))
  have hh : progression Y (signed t X s M γ) d = sum (upto Y) (fun q => sum s (F q)) := by
    simp only [progression,signed,F,mul_sum]
  rw [hh, swap, ← mul_sum, modelError, ← sum_sub]
  apply sum_congr
  intro p hp
  rw [← exact_error (hc p hp) d]
  have equ : sum (upto Y) (fun q => F q p) =
      γ p * (progression Y (M p) d - progression Y (square t X p) d) := by
    rw [progression,progression,← sum_sub,← mul_sum]
    apply sum_congr
    intro q _
    unfold F
    grind only
  rw [equ]
  grind only


variable {t : Test} {s : List Nat} {X Y W N : Nat}
  {M : Nat → Nat → Int} {γ : Nat → Int}

theorem progression_error (hn : s.Nodup) (hx : ∀ p ∈ s, p ≤ 2*X)
    (hc : ∀ p ∈ s, ∀ k, support t X p k → sunRule.Q p k ≤ Y)
    (hw : ∀ p ∈ s, variation (amplitude t X p) (2*X+1) ≤ W)
    (hg : ∀ p ∈ s, (γ p).natAbs ≤ 1) (M : Nat → Nat → Int)
    (d : Nat) (hd : 0 < d) :
    (progression Y (signed t X s M γ) d).natAbs ≤
      (modelError t X Y s M γ d).natAbs / d + (2*X+d)*W := by
  have h := congrArg Int.natAbs (signed_progression hc M γ d)
  rw [Int.natAbs_mul, Int.natAbs_natCast] at h
  have h₁ := Nat.le_trans (Nat.le_of_eq h) (Int.natAbs_sub_le _ _)
  have h₂ := Nat.le_trans h₁ (Nat.add_le_add_left
    (average_bound hd hn hx _ hw γ hg) _)
  have h₃ := (Nat.le_div_iff_mul_le hd).mpr (Nat.le_trans (Nat.le_of_eq (Nat.mul_comm _ _)) h₂)
  rw [Nat.add_mul_div_left _ _ hd] at h₃
  exact h₃

def RootBudget (t : Test) (N X Y : Nat) (s : List Nat) (M : Nat → Nat → Int)
    (γ : Nat → Int) (E : Nat) : Prop :=
  ∀ ds : List Nat, ds.Nodup → (∀ d ∈ ds, SieveMod N d) →
    total ds (fun d => (modelError t X Y s M γ d).natAbs / d) ≤ E

private theorem cast_total (s : List Nat) (f : Nat → Nat) :
    sum s (fun i => (f i:Int)) = (total s f : Int) := by
  induction s <;> simp_all

/-- Type I for the signed sequence follows from the model-side root
budget alone, with an explicit unconditional error (N+1)(2X+N)W for
the integer square sequence. -/
theorem linear {E : Nat} (hn : s.Nodup) (hx : ∀ p ∈ s, p ≤ 2*X)
    (hc : ∀ p ∈ s, ∀ k, support t X p k → sunRule.Q p k ≤ Y)
    (hw : ∀ p ∈ s, variation (amplitude t X p) (2*X+1) ≤ W)
    (hg : ∀ p ∈ s, (γ p).natAbs ≤ 1)
    (he : RootBudget t N X Y s M γ E) :
    Linear N Y (signed t X s M γ) ((E + (N+1)*((2*X+N)*W) : Nat) : Int) := by
  intro ds hnd hs
  rw [cast_total]
  apply Int.ofNat_le.mpr
  have hl : ds.length ≤ N+1 := by
    have hh := hnd.length_le_of_subset (l₂ := List.range (N+1))
      (fun d hd => List.mem_range.mpr (Nat.lt_succ_of_le (hs d hd).2.2))
    simpa using hh
  apply Nat.le_trans _ (Nat.add_le_add (he ds hnd hs) (Nat.mul_le_mul_right _ hl))
  rw [← total_const, ← total_add]
  apply total_mono
  intro d hd
  obtain ⟨ho,_,hN⟩ := hs d hd
  exact Nat.le_trans (progression_error hn hx hc hw hg M d (by omega))
    (Nat.add_le_add_left (Nat.mul_le_mul_right _ (Nat.add_le_add_left hN _)) _)

end
end Sun.Progression
