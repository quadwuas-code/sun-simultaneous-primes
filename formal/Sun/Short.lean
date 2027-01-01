import Std

/-!
# The pointwise short-shift sieve inequality

Natural cutoffs allow exact rounding of the factor bands. All arithmetic of
the weight takes place in an arbitrary linearly ordered commutative ring.
We count only pairs of S labels avoiding a fixed label. This is enough,
since the omitted pairs number at most c - 1 when s is positive. It avoids
a special argument for products of four factors.

No analytic comparison or distribution statement is used in this file.
-/
namespace Sun.Short

open Lean.Grind
attribute [local instance] Semiring.natCast
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

/-- Recursive binomial coefficients, built by adjoining a new label. -/
def pairs : Nat → Nat
  | 0 => 0
  | n + 1 => pairs n + n

def triples : Nat → Nat
  | 0 => 0
  | n + 1 => triples n + pairs n

theorem ordered_pairs (n : Nat) : 2 * pairs n + n = n * n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pairs]; grind

theorem ordered_triples (n : Nat) :
    6 * triples n + 3 * n * n = n * n * n + 2 * n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [triples]
    have := ordered_pairs n
    grind

theorem pair_split (g h : Nat) :
    pairs (g + h) = pairs g + pairs h + g * h := by
  induction h with
  | zero => simp [pairs]
  | succ h ih => rw [← Nat.add_assoc, pairs, pairs, ih]; grind

theorem triple_split (g h : Nat) :
    triples (g + h) = triples g + triples h + pairs g * h + g * pairs h := by
  induction h with
  | zero => simp [pairs, triples]
  | succ h ih =>
    rw [← Nat.add_assoc, triples, triples, ih, pair_split, pairs]
    grind

private theorem cast_mono {a b : Nat} (h : a ≤ b) : (a : R) ≤ b := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  grind

/-- The gap coefficient A of the draft. -/
def gapCoeff (g : Nat) : R := 1 - (g : R) + pairs g

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem gapCoeff_succ (n : Nat) : gapCoeff (R := R) (n+1) = (pairs n : R) := by
  rw [gapCoeff, pairs]
  grind

theorem gapCoeff_nonneg (n : Nat) : (0 : R) ≤ gapCoeff n := by
  cases n with
  | zero => simp only [gapCoeff, pairs]; grind
  | succ n => rw [gapCoeff_succ]; grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem gapCoeff_split (g h : Nat) :
    gapCoeff (R := R) (g+h) = 1 - (g : R) - h + pairs g + pairs h + (g : R) * h := by
  rw [gapCoeff, pair_split]
  grind

/-- Formula (2) of the short-shift draft. -/
def weight (g c s : Nat) (D : R) : R :=
  gapCoeff g * (1 - (c : R) - D) - triples g + (1 - (g : R)) * pairs s

theorem marked_nonpos (g c s : Nat) {D : R} (hD : 0 ≤ D) :
    weight (g+1) c s D ≤ 0 := by
  rw [weight, gapCoeff_succ, triples]
  have h₁ := OrderedRing.mul_nonneg (show (0 : R) ≤ pairs g by grind)
    (show 0 ≤ (c : R) + D by grind)
  have h₂ := OrderedRing.mul_nonneg (show (0 : R) ≤ g by grind)
    (show (0 : R) ≤ pairs s by grind)
  grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem weight_zero (c s : Nat) (D : R) :
    weight 0 c s D = 1 - (c : R) - D + pairs s := by
  simp only [weight, gapCoeff, pairs, triples]
  grind

/-- We use the elementary divisor definition of a prime. -/
def Prime (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

def Squarefree (n : Nat) : Prop :=
  ∀ d : Nat, d * d ∣ n → d = 1

/-- The literal sum of a cutoff over all positive divisors of q, for q > 0. -/
def divisorSum (ψ : Nat → R) (q : Nat) : R :=
  (((List.range (q+1)).filter (fun d => decide (d ∣ q))).map ψ).sum

/-- Subset products, with multiplicity until squarefreeness is imposed. -/
def choices : List Nat → List Nat
  | [] => [1]
  | x :: xs => choices xs ++ (choices xs).map (x * ·)

theorem choice_dvd {xs : List Nat} {d : Nat} (hd : d ∈ choices xs) : d ∣ xs.prod := by
  induction xs generalizing d with
  | nil => simp [choices] at hd; simp [hd]
  | cons x xs ih =>
    rw [List.prod_cons]
    simp only [choices, List.mem_append, List.mem_map] at hd
    rcases hd with h | ⟨y,hy,rfl⟩
    · exact Nat.dvd_trans (ih h) (Nat.dvd_mul_left _ _)
    · exact Nat.mul_dvd_mul_left x (ih hy)

theorem choice_nodup {xs : List Nat} (hp : ∀ x ∈ xs, Prime x)
    (hsq : Squarefree xs.prod) : (choices xs).Nodup := by
  induction xs with
  | nil => simp [choices]
  | cons x xs ih =>
    have hx := (hp x (by simp)).1
    rw [List.prod_cons] at hsq
    have hn := ih (fun y hy => hp y (by simp [hy]))
      (fun d hd => hsq d (Nat.dvd_trans hd (Nat.dvd_mul_left _ _)))
    rw [choices, List.nodup_append]
    refine ⟨hn, ?_, ?_⟩
    · exact List.Pairwise.map (x * ·)
        (fun a b hneq hab => hneq (Nat.mul_left_cancel (by omega) hab)) hn
    · intro a ha b hb he
      obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hb
      have hd : x ∣ xs.prod := Nat.dvd_trans
        (show x ∣ a from he.symm ▸ Nat.dvd_mul_right x y) (choice_dvd ha)
      have := hsq x (Nat.mul_dvd_mul_left x hd)
      omega

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
private theorem perm_sum {l k : List R} (h : l.Perm k) : l.sum = k.sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp only [List.sum_cons, ih]
  | swap x y xs => simp only [List.sum_cons]; grind
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

private theorem nonneg_sum {ψ : Nat → R} (h : ∀ d, 0 ≤ ψ d) (xs : List Nat) :
    0 ≤ (xs.map ψ).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.map_cons, List.sum_cons]
    have := h x
    grind

private theorem subset_sum {ψ : Nat → R} (h : ∀ d, 0 ≤ ψ d) {l k : List Nat}
    (hn : l.Nodup) (hsub : ∀ x ∈ l, x ∈ k) :
    (l.map ψ).sum ≤ (k.map ψ).sum := by
  induction l generalizing k with
  | nil => simpa using nonneg_sum h k
  | cons x xs ih =>
    obtain ⟨hx, hn⟩ := List.nodup_cons.mp hn
    have hmem := hsub x (by simp)
    have hs : ∀ y ∈ xs, y ∈ k.erase x := by
      intro y hy
      have hne : y ≠ x := by intro he; exact hx (he ▸ hy)
      exact (List.mem_erase_of_ne hne).mpr (hsub y (by simp [hy]))
    rw [perm_sum ((List.perm_cons_erase hmem).map ψ)]
    simp only [List.map_cons, List.sum_cons]
    have := ih hn hs
    grind


/-- One side of every labelled split, multiplied by an initial factor a. -/
def mass (ψ : Nat → R) (a : Nat) (xs : List Nat) : R :=
  ((choices xs).map (fun d => ψ (a * d))).sum

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
private theorem sum_append_ring (l k : List R) :
    (l ++ k).sum = l.sum + k.sum := by
  induction l with
  | nil => simp only [List.nil_append, List.sum_nil]; grind
  | cons x xs ih => rw [List.cons_append, List.sum_cons, List.sum_cons, ih]; grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem mass_cons (ψ : Nat → R) (a x : Nat) (xs : List Nat) :
    mass ψ a (x::xs) = mass ψ a xs + mass ψ (a*x) xs := by
  simp only [mass, choices, List.map_append, sum_append_ring, List.map_map,
    Function.comp_def, Nat.mul_assoc]

theorem mass_le_divisorSum {ψ : Nat → R} (hn : ∀ d, 0 ≤ ψ d) {xs : List Nat}
    (hp : ∀ x ∈ xs, Prime x) (hsq : Squarefree xs.prod) (hpos : 0 < xs.prod) :
    mass ψ 1 xs ≤ divisorSum ψ xs.prod := by
  simp only [mass, Nat.one_mul, divisorSum]
  apply subset_sum hn (choice_nodup hp hsq)
  intro d hd
  have h := choice_dvd hd
  have := Nat.le_of_dvd hpos h
  exact List.mem_filter.mpr ⟨List.mem_range.mpr (by omega), decide_eq_true h⟩

/-- Both orientations of every split, with a and b on opposite sides. -/
def both (ψ : Nat → R) (a b : Nat) (xs : List Nat) : R :=
  mass ψ a xs + mass ψ b xs

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem both_cons (ψ : Nat → R) (a b x : Nat) (xs : List Nat) :
    both ψ a b (x::xs) = both ψ (a*x) b xs + both ψ a (b*x) xs := by
  simp only [both, mass_cons]
  grind

theorem both_nonneg {ψ : Nat → R} (hn : ∀ d, 0 ≤ ψ d) (a b : Nat) (xs : List Nat) :
    0 ≤ both ψ a b xs := by
  have ha : 0 ≤ mass ψ a xs := nonneg_sum (ψ := fun d => ψ (a*d)) (fun _ => hn _) _
  have hb : 0 ≤ mass ψ b xs := nonneg_sum (ψ := fun d => ψ (b*d)) (fun _ => hn _) _
  rw [both]
  grind

/-- Integer versions of the lower endpoints W, U, upper endpoint B and
upper plateau endpoint T. W is excluded, B is excluded and U,T included. -/
structure Bands where
  W : Nat
  B : Nat
  U : Nat
  T : Nat
  wb : W < B
  bu : B ≤ U
  pair : U ≤ (W+1)*(W+1)

/-- Only the lower bound on the plateau and global nonnegativity are needed. -/
structure Cutoff (t : Bands) (ψ : Nat → R) : Prop where
  nonneg : ∀ d, 0 ≤ ψ d
  plateau : ∀ d, t.U ≤ d → d ≤ t.T → 1 ≤ ψ d

def InRange (t : Bands) (q : Nat) : Prop :=
  t.B*t.B*t.U ≤ q ∧ q < (t.T+1)*(t.T+1)

def gap (t : Bands) : List Nat → Nat
  | [] => 0
  | x :: xs => if x ≤ t.W then gap t xs + 1 else gap t xs

def marks (W b : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => if W < x ∧ x < b then marks W b xs + 1 else marks W b xs

theorem marks_mono {W b u : Nat} (h : b ≤ u) (xs : List Nat) :
    marks W b xs ≤ marks W u xs := by
  induction xs with
  | nil => simp [marks]
  | cons x xs ih => simp only [marks]; split <;> split <;> omega

theorem prod_pos {xs : List Nat} (hp : ∀ x ∈ xs, Prime x) : 0 < xs.prod := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have := (hp x (by simp)).1
    exact Nat.mul_pos (by omega) (ih (fun y hy => hp y (by simp [hy])))

/-- The split with all remaining factors on the b side contributes at
least one when both final factors are large enough. -/
theorem completion {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    {a b : Nat} {xs : List Nat} (ha : t.U ≤ a) (hb : t.U ≤ b * xs.prod)
    (hi : a * (b * xs.prod) < (t.T+1)*(t.T+1)) : 1 ≤ both ψ a b xs := by
  induction xs generalizing b with
  | nil =>
    simp only [List.prod_nil, Nat.mul_one] at hb hi
    have h : a ≤ t.T ∨ b ≤ t.T := by
      by_cases h : a ≤ t.T
      · exact Or.inl h
      · right
        apply Nat.le_of_not_lt
        intro h'
        exact (Nat.not_le_of_lt hi) (Nat.mul_le_mul (by omega) (by omega))
    have hn := hψ.nonneg a
    have hm := hψ.nonneg b
    simp only [both, mass, choices, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Nat.mul_one]
    rcases h with h | h
    · have := hψ.plateau _ ha h; grind
    · have := hψ.plateau _ hb h; grind
  | cons x xs ih =>
    rw [List.prod_cons, ← Nat.mul_assoc b x xs.prod] at hb hi
    have h := ih hb hi
    have hh := both_nonneg hψ.nonneg (a*x) b xs
    rw [both_cons]
    grind

/-- With one S label fixed, each choice of a second S label gives a
different completed split. -/
theorem one_selected {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    {a b : Nat} {xs : List Nat} (ha : t.W < a ∧ a < t.B)
    (hr : InRange t (a * (b * xs.prod))) :
    (marks t.W t.B xs : R) ≤ both ψ a b xs := by
  induction xs generalizing b with
  | nil =>
    rw [marks]
    have := both_nonneg hψ.nonneg a b []
    grind
  | cons x xs ih =>
    rw [List.prod_cons, ← Nat.mul_assoc b x xs.prod] at hr
    have h := ih hr
    rw [marks, both_cons]
    split
    next hx =>
      have hsmall := Nat.le_trans t.pair (Nat.mul_le_mul
        (show t.W+1 ≤ a by omega) (show t.W+1 ≤ x by omega))
      have hq : InRange t ((a*x) * (b * xs.prod)) := by
        rw [show a*x*(b*xs.prod) = a*(b*x*xs.prod) by ac_rfl]
        exact hr
      have hb : t.U ≤ b * xs.prod := by
        have h1 : a*x ≤ t.B*t.B := Nat.mul_le_mul (by omega) (by omega)
        have h2 := Nat.le_trans (Nat.mul_le_mul_right t.U h1) hq.1
        exact Nat.le_of_mul_le_mul_left h2 (Nat.mul_pos (by omega) (by omega))
      have h' := completion hψ hsmall hb hq.2
      grind
    next =>
      have h' := both_nonneg hψ.nonneg (a*x) b xs
      grind

/-- Count all pairs avoiding the distinguished label already placed on
the b side. This estimate also holds for repeated labels if D is computed
with labelled multiplicity. -/
theorem pair_bound {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    {b : Nat} {xs : List Nat} (hr : InRange t (b * xs.prod)) :
    (pairs (marks t.W t.B xs) : R) ≤ both ψ 1 b xs := by
  induction xs generalizing b with
  | nil =>
    rw [marks, pairs]
    have := both_nonneg hψ.nonneg 1 b []
    grind
  | cons x xs ih =>
    rw [List.prod_cons, ← Nat.mul_assoc b x xs.prod] at hr
    have h := ih hr
    rw [marks, both_cons, Nat.one_mul]
    split
    next hx =>
      have hq : InRange t (x * (b * xs.prod)) := by
        rw [show x*(b*xs.prod) = b*x*xs.prod by ac_rfl]
        exact hr
      have h' := one_selected hψ hx hq
      rw [pairs]
      grind
    next =>
      have h' := both_nonneg hψ.nonneg x b xs
      grind


/-- At most s - 1 pairs are omitted. If c > 0 the term 1 - c pays
for every omitted pair. -/
theorem count_omissions {t : Bands} {x : Nat} {xs : List Nat}
    (hc : 0 < marks t.W t.U (x::xs)) :
    1 + pairs (marks t.W t.B (x::xs)) ≤
      marks t.W t.U (x::xs) + pairs (marks t.W t.B xs) := by
  have hm := marks_mono (W := t.W) t.bu (x::xs)
  by_cases hx : t.W < x ∧ x < t.B
  · rw [marks, ite_eq_left hx] at hm ⊢
    rw [pairs]
    omega
  · rw [marks, ite_eq_right hx]
    omega

theorem no_small_factor {t : Bands} {x : Nat} {xs : List Nat}
    (hg : gap t (x::xs) = 0) (hc : marks t.W t.U (x::xs) = 0) :
    t.U ≤ x ∧ gap t xs = 0 ∧ marks t.W t.U xs = 0 := by
  rw [gap] at hg
  rw [marks] at hc
  split at hg <;> split at hc <;> omega

/-- With no gap labels the composite case always supplies enough
penalties, whether or not a C label is present. -/
theorem composite_penalty {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    {x y : Nat} {xs : List Nat}
    (hp : ∀ d ∈ (x::y::xs), Prime d) (hsq : Squarefree (x::y::xs).prod)
    (hr : InRange t (x::y::xs).prod) (hg : gap t (x::y::xs) = 0) :
    (1 : R) + pairs (marks t.W t.B (x::y::xs)) ≤
      (marks t.W t.U (x::y::xs) : R) + divisorSum ψ (x::y::xs).prod := by
  have hmass := mass_le_divisorSum hψ.nonneg hp hsq (prod_pos hp)
  rw [mass_cons, Nat.one_mul] at hmass
  change both ψ 1 x (y::xs) ≤ _ at hmass
  rw [List.prod_cons] at hr
  by_cases hc : 0 < marks t.W t.U (x::y::xs)
  · have hcnt := cast_mono (R := R) (count_omissions hc)
    have hpair := pair_bound hψ hr
    grind
  · have hcz : marks t.W t.U (x::y::xs) = 0 := by omega
    have hsz : marks t.W t.B (x::y::xs) = 0 := by
      have := marks_mono (W := t.W) t.bu (x::y::xs)
      omega
    have ⟨hxu, hg', hc'⟩ := no_small_factor hg hcz
    have hyu := (no_small_factor hg' hc').1
    have hp' : 0 < xs.prod := prod_pos (fun d hd => hp d (by simp [hd]))
    have htail : t.U ≤ 1 * (y::xs).prod := by
      rw [Nat.one_mul, List.prod_cons]
      exact Nat.le_trans hyu (Nat.le_of_dvd (Nat.mul_pos
        (show 0 < y from Nat.lt_of_lt_of_le (by decide : 0 < 2) (hp y (by simp)).1) hp')
        (Nat.dvd_mul_right _ _))
    have hhi : x * (1 * (y::xs).prod) < (t.T+1)*(t.T+1) := by
      rw [Nat.one_mul]; exact hr.2
    have h := completion hψ hxu htail hhi
    rw [both] at h hmass
    rw [hcz, hsz, pairs]
    grind

open Classical in
noncomputable def primeIndicator (n : Nat) : R := if Prime n then 1 else 0

theorem indicator_nonneg (n : Nat) : (0 : R) ≤ primeIndicator n := by
  rw [primeIndicator]
  split <;> grind

/-- The actual prime indicator dominates formula (2) on every nonempty
squarefree product of primes in range. On the intended support, gap counts
exactly G. No bound on the number of labels is necessary. -/
theorem pointwise {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    {xs : List Nat} (hne : xs ≠ []) (hp : ∀ d ∈ xs, Prime d)
    (hsq : Squarefree xs.prod) (hr : InRange t xs.prod) :
    weight (gap t xs) (marks t.W t.U xs) (marks t.W t.B xs)
      (divisorSum ψ xs.prod) ≤ primeIndicator xs.prod := by
  have hn : 0 ≤ divisorSum ψ xs.prod := nonneg_sum hψ.nonneg _
  have hi := indicator_nonneg (R := R) xs.prod
  cases h : gap t xs with
  | succ g =>
    have := marked_nonpos g (marks t.W t.U xs) (marks t.W t.B xs) hn
    grind
  | zero =>
    rw [weight_zero]
    match xs with
    | [] => exact False.elim (hne rfl)
    | [x] =>
      have hx := hp x (by simp)
      have he : primeIndicator (R := R) [x].prod = 1 := by
        simp [primeIndicator, hx]
      have hs : pairs (marks t.W t.B [x]) = 0 := by
        simp only [marks]; split <;> rfl
      rw [he, hs]
      grind
    | x::y::ys =>
      have := composite_penalty hψ hp hsq hr h
      grind

/-- The excluded patterns are assigned weight zero. Z and V are the
first integer cutoffs for the lower and upper endpoints of G.
J ends immediately before Jend. -/
def Supported (t : Bands) (Z V Jend : Nat) (xs : List Nat) : Prop :=
  xs ≠ [] ∧ Squarefree xs.prod ∧
  (∀ p ∈ xs, (Z ≤ p ∧ p < V) ∨ t.W < p) ∧
  (xs.filter (fun p => decide (Z ≤ p ∧ p < Jend))).length ≤ 1

open Classical in
noncomputable def minorant (t : Bands) (ψ : Nat → R) (Z V Jend : Nat)
    (xs : List Nat) : R :=
  if Supported t Z V Jend xs then
    weight (gap t xs) (marks t.W t.U xs) (marks t.W t.B xs) (divisorSum ψ xs.prod)
  else 0

theorem minorant_le_prime {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    (Z V Jend : Nat) {xs : List Nat} (hp : ∀ d ∈ xs, Prime d)
    (hr : InRange t xs.prod) :
    minorant t ψ Z V Jend xs ≤ primeIndicator xs.prod := by
  rw [minorant]
  split
  next hs => exact pointwise hψ hs.1 hp hs.2.1 hr
  next => exact indicator_nonneg _


/-- Existence of a labelled prime factorization, including 1 as the
empty product. The inequality above holds for every such factorization. -/
theorem factorization (q : Nat) (h : 0 < q) :
    ∃ xs : List Nat, xs.prod = q ∧ ∀ p ∈ xs, Prime p := by
  induction q using Nat.strongRecOn with
  | ind q ih =>
    by_cases hone : q = 1
    · exact ⟨[], by simp [hone]⟩
    by_cases hp : Prime q
    · exact ⟨[q], by simp [hp]⟩
    have hbad : ¬ ∀ d : Nat, d ∣ q → d = 1 ∨ d = q :=
      fun hh => hp ⟨by omega, hh⟩
    obtain ⟨d, hd⟩ := Classical.not_forall.mp hbad
    have hdiv : d ∣ q := Classical.byContradiction (fun he => hd (fun hv => (he hv).elim))
    have hne : ¬(d = 1 ∨ d = q) := fun he => hd (fun _ => he)
    have hdq : d < q := Nat.lt_of_le_of_ne (Nat.le_of_dvd h hdiv) (fun he => hne (.inr he))
    have hd1 : d ≠ 1 := fun he => hne (.inl he)
    obtain ⟨e, rfl⟩ := hdiv
    have hdp : 0 < d := by
      by_cases hd0 : d = 0
      · simp [hd0] at h
      · omega
    have hep : 0 < e := by
      by_cases he0 : e = 0
      · simp [he0] at h
      · omega
    have heq : e < d*e := by
      have hv := Nat.mul_lt_mul_of_pos_right (show 1 < d by omega) hep
      simpa using hv
    obtain ⟨l,hl,hpl⟩ := ih d hdq hdp
    obtain ⟨k,hk,hpk⟩ := ih e heq hep
    refine ⟨l ++ k, by rw [List.prod_append, hl, hk], ?_⟩
    intro p hpm
    exact (List.mem_append.mp hpm).elim (hpl p) (hpk p)

open Classical in
/-- The number-theoretic minorant, extended by zero outside the range. -/
noncomputable def sieve (t : Bands) (ψ : Nat → R) (Z V Jend q : Nat) : R :=
  if h : 0 < q ∧ InRange t q then
    minorant t ψ Z V Jend (Classical.choose (factorization q h.1))
  else 0

theorem sieve_le_prime {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    (Z V Jend q : Nat) : sieve t ψ Z V Jend q ≤ primeIndicator q := by
  rw [sieve]
  split
  next h =>
    obtain ⟨he,hp⟩ := Classical.choose_spec (factorization q h.1)
    have hr : InRange t (Classical.choose (factorization q h.1)).prod := by
      rw [he]
      exact h.2
    have hm := minorant_le_prime hψ Z V Jend hp hr
    rw [he] at hm
    exact hm
  next => exact indicator_nonneg _

/-- Finite weighted form. Repeated outputs in qs are counted with their
multiplicity. -/
theorem finite_sieve {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    (Z V Jend : Nat) (qs : List Nat) (f : Nat → R) (hf : ∀ q, 0 ≤ f q) :
    (qs.map (fun q => f q * sieve t ψ Z V Jend q)).sum ≤
      (qs.map (fun q => f q * primeIndicator q)).sum := by
  induction qs with
  | nil => exact Std.le_refl _
  | cons q qs ih =>
    rw [List.map_cons, List.map_cons, List.sum_cons, List.sum_cons]
    exact OrderedAdd.add_le_add
      (OrderedRing.mul_le_mul_of_nonneg_left (sieve_le_prime hψ Z V Jend q) (hf q)) ih


/-- The eleven moments in scales_certificate.py, in the same order.
The terms count choices of distinct labels within each category. -/
structure Moments where
  unit : Nat
  g : Nat
  s : Nat
  c : Nat
  gg : Nat
  ss : Nat
  gc : Nat
  ggg : Nat
  ggc : Nat
  gss : Nat
  gs : Nat

def moments (g c s : Nat) : Moments :=
  ⟨1, g, s, c, pairs g, pairs s, g*c, triples g, pairs g*c, g*pairs s, g*s⟩

/-- Arithmetic for removing a label. One ordinary copy of each moment
is retained. Marked copies are added according to the label category. -/
def extend (p : Moments) (G C S : Nat) : Moments :=
  ⟨p.unit, p.g + G*p.unit, p.s + S*p.unit, p.c + C*p.unit,
    p.gg + G*p.g, p.ss + S*p.s, p.gc + G*p.c + C*p.g,
    p.ggg + G*p.gg, p.ggc + C*p.gg + G*p.gc,
    p.gss + G*p.ss + S*p.gs, p.gs + G*p.s + S*p.g⟩

/-- All four possible membership classes for a new label. The S band
is contained in C and neither intersects G. -/
theorem eleven_transitions (g c s : Nat) :
    moments g c s = extend (moments g c s) 0 0 0 ∧
    moments (g+1) c s = extend (moments g c s) 1 0 0 ∧
    moments g (c+1) s = extend (moments g c s) 0 1 0 ∧
    moments g (c+1) (s+1) = extend (moments g c s) 0 1 1 := by
  simp [moments, extend, pairs, triples, Nat.add_mul, Nat.mul_add]

theorem label_transition (t : Bands) (x : Nat) (xs : List Nat) :
    moments (gap t (x::xs)) (marks t.W t.U (x::xs)) (marks t.W t.B (x::xs)) =
    extend (moments (gap t xs) (marks t.W t.U xs) (marks t.W t.B xs))
      (if x ≤ t.W then 1 else 0) (if t.W < x ∧ x < t.U then 1 else 0)
      (if t.W < x ∧ x < t.B then 1 else 0) := by
  have ⟨h₀,hG,hC,hS⟩ := eleven_transitions
    (gap t xs) (marks t.W t.U xs) (marks t.W t.B xs)
  have := t.bu
  simp only [gap, marks]
  split <;> split <;> split <;> first | assumption | omega

/-- The signed coefficient vector of the non-divisor part. -/
def linearWeight (p : Moments) : R :=
  (p.unit : R) - p.g - p.c + p.gg + p.ss + p.gc - p.ggg - p.ggc - p.gss

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem weight_expansion (g c s : Nat) (D : R) :
    weight g c s D = linearWeight (moments g c s) - gapCoeff g * D := by
  simp only [weight, gapCoeff, linearWeight, moments]
  grind

/-- Once the allowed factor condition holds, the gap count really is
the count of the prescribed G band. -/
theorem gap_is_G {t : Bands} {Z V : Nat} {xs : List Nat} (hv : V ≤ t.W + 1)
    (hs : ∀ p ∈ xs, (Z ≤ p ∧ p < V) ∨ t.W < p) :
    gap t xs = (xs.filter (fun p => decide (Z ≤ p ∧ p < V))).length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := hs x (by simp)
    have ht := ih (fun p hp => hs p (by simp [hp]))
    by_cases h : x ≤ t.W
    · have hg : Z ≤ x ∧ x < V := by omega
      simp [gap, h, hg, ht]
    · have hg : ¬(Z ≤ x ∧ x < V) := by omega
      simp [gap, h, hg, ht]


/-! Relate the integer cutoffs used above to genuine rational powers of
an arbitrary positive integer Y. No perfect-power hypothesis is needed. -/

private theorem least_witness (p : Nat → Prop) (n : Nat) (hn : p n) :
    ∃ k, p k ∧ ∀ j, p j → k ≤ j := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ j, j < n ∧ p j
    · obtain ⟨j,hj,hp⟩ := h
      exact ih j hj hp
    · refine ⟨n,hn,?_⟩
      intro j hj
      exact Nat.le_of_not_lt (fun hlt => h ⟨j,hlt,hj⟩)

/-- The first integer at least y^(1/m), specified using integer powers. -/
theorem ceil_root_exists (y : Nat) {m : Nat} (hm : m ≠ 0) :
    ∃ n, ∀ a : Nat, a < n ↔ a^m < y := by
  obtain ⟨k,hk,hmin⟩ := least_witness (fun a => y ≤ a^m) y (Nat.le_self_pow hm y)
  refine ⟨k, fun a => ⟨?_, ?_⟩⟩
  · intro ha
    exact Nat.lt_of_not_ge (fun h => Nat.not_le_of_gt ha (hmin a h))
  · intro ha
    exact Nat.lt_of_not_ge (fun h => Nat.not_le_of_gt ha (Nat.le_trans hk
      (Nat.pow_le_pow_left h m)))

private theorem ceil_root_upper {y m n : Nat} (hy : 1 < y)
    (h : ∀ a : Nat, a < n ↔ a^m < y) : n^m ≤ 2^m*y := by
  have hn := (h 1).mpr (by simpa using hy)
  have hp := (h (n-1)).mp (by omega)
  calc
    _ ≤ (2*(n-1))^m := Nat.pow_le_pow_left (by omega) _
    _ = 2^m*(n-1)^m := Nat.mul_pow _ _ _
    _ ≤ _ := Nat.mul_le_mul_left _ (Nat.le_of_lt hp)

/-- Rounding up both B factors and U costs at most 8. Another factor
of 8 covers the lower edge of the output interval. -/
theorem complement_size {Y m b u δ B U : Nat} (hY : 1 < Y) (hm : m ≠ 0)
    (hb : 0 < b) (hu : 0 < u) (hslack : b+b+u+δ ≤ m) (hlarge : 64^m ≤ Y^δ)
    (hB : ∀ x : Nat, x < B ↔ x^m < Y^b) (hU : ∀ x : Nat, x < U ↔ x^m < Y^u) :
    8*(B*B*U) ≤ Y := by
  have hb' : 1 < Y^b := by simpa using Nat.pow_lt_pow_right hY hb
  have hu' : 1 < Y^u := by simpa using Nat.pow_lt_pow_right hY hu
  have hB' := ceil_root_upper hb' hB
  have hU' := ceil_root_upper hu' hU
  apply (Nat.pow_le_pow_iff_left hm).mp
  calc
    _ = 8^m*(B^m*B^m*U^m) := by simp only [Nat.mul_pow]
    _ ≤ 8^m*((2^m*Y^b)*(2^m*Y^b)*(2^m*Y^u)) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul (Nat.mul_le_mul hB' hB') hU')
    _ = Y^(b+b+u) * 64^m := by
      rw [show (64 : Nat) = 8*2*2*2 by decide]
      simp only [Nat.mul_pow, Nat.pow_add]
      ac_rfl
    _ ≤ Y^(b+b+u) * Y^δ := Nat.mul_le_mul_left _ hlarge
    _ = Y^(b+b+u+δ) := (Nat.pow_add _ _ _).symm
    _ ≤ Y^m := Nat.pow_le_pow_right (by omega) hslack

/-- Exact conventions for W, B, U, and the square-root endpoint. -/
def Realizes (Y m w b u : Nat) (t : Bands) : Prop :=
  (∀ x : Nat, x ≤ t.W ↔ x^m ≤ Y^w) ∧
  (∀ x : Nat, x < t.B ↔ x^m < Y^b) ∧
  (∀ x : Nat, x < t.U ↔ x^m < Y^u) ∧ t.T = Y.sqrt

/-- Existence of bands for every sufficiently large integer scale.
For the four rows one can take m = 10^6 and δ = 600. -/
theorem realize_bands {Y m w b u δ : Nat} (hY : 1 < Y) (hm : m ≠ 0)
    (hwb : w < b) (hbu : b ≤ u) (hpair : u ≤ w+w)
    (hslack : b+b+u+δ ≤ m) (hlarge : 64^m ≤ Y^δ) :
    ∃ t : Bands, Realizes Y m w b u t ∧
      ∀ q : Nat, Y ≤ 8*q → q ≤ Y → InRange t q := by
  obtain ⟨k,hk⟩ := ceil_root_exists (Y^w+1) hm
  obtain ⟨B,hB⟩ := ceil_root_exists (Y^b) hm
  obtain ⟨U,hU⟩ := ceil_root_exists (Y^u) hm
  have hkpos : 0 < k := (hk 0).mpr (by simp [Nat.zero_pow (show 0 < m by omega)])
  have hW (x : Nat) : x ≤ k-1 ↔ x^m ≤ Y^w := by
    have := hk x
    omega
  have hWb : k-1 < B := (hB _).mpr (Nat.lt_of_le_of_lt
    ((hW _).mp (Nat.le_refl _)) (Nat.pow_lt_pow_right hY hwb))
  have hBu : B ≤ U := by
    apply Nat.le_of_not_lt
    intro hu
    have hu' := Nat.lt_of_lt_of_le ((hB _).mp hu) (Nat.pow_le_pow_right (by omega) hbu)
    exact Nat.lt_irrefl _ ((hU _).mpr hu')
  have hUw : U ≤ (k-1+1)*(k-1+1) := by
    rw [Nat.sub_add_cancel hkpos]
    have hk' : Y^w ≤ k^m :=
      Nat.le_of_not_lt (fun h => Nat.lt_irrefl _ ((hk k).mpr (by omega)))
    apply Nat.le_of_not_lt
    intro h
    have hlt := (hU _).mp h
    rw [Nat.mul_pow] at hlt
    have he := Nat.pow_le_pow_right (show 0 < Y by omega) hpair
    rw [Nat.pow_add] at he
    exact Nat.not_le_of_gt hlt (Nat.le_trans he (Nat.mul_le_mul hk' hk'))
  have hsize := complement_size hY hm (by omega : 0 < b) (by omega : 0 < u)
    hslack hlarge hB hU
  refine ⟨⟨k-1,B,U,Y.sqrt,hWb,hBu,hUw⟩, ⟨hW,hB,hU,rfl⟩, ?_⟩
  intro q hq hlo
  exact ⟨Nat.le_of_mul_le_mul_left (Nat.le_trans hsize hq) (by decide),
    Nat.lt_of_le_of_lt hlo (Nat.lt_succ_sqrt _)⟩


/-- Quantified pointwise sieve bound at a rational exponent scale. All
cutoffs are required to realize the indicated powers of Y exactly. -/
def PointwiseAt (R : Type) [CommRing R] [LE R] (Y m z v w b u j : Nat) : Prop :=
  ∃ (t : Bands) (Z V Jend : Nat), Realizes Y m w b u t ∧
    (∀ x : Nat, x < Z ↔ x^m < Y^z) ∧
    (∀ x : Nat, x < V ↔ x^m < Y^v) ∧
    (∀ x : Nat, x < Jend ↔ x^m < Y^j) ∧ V ≤ t.W + 1 ∧
    ∀ (ψ : Nat → R), Cutoff t ψ → ∀ (xs : List Nat), (∀ p ∈ xs, Prime p) →
      Y ≤ 8 * xs.prod → xs.prod ≤ Y →
      minorant t ψ Z V Jend xs ≤ primeIndicator xs.prod

theorem pointwise_at {Y m z v w b u j δ : Nat} (hY : 1 < Y) (hm : m ≠ 0)
    (hvw : v ≤ w) (hwb : w < b) (hbu : b ≤ u) (hpair : u ≤ w+w)
    (hslack : b+b+u+δ ≤ m) (hlarge : 64^m ≤ Y^δ) :
    PointwiseAt R Y m z v w b u j := by
  obtain ⟨t,ht,hr⟩ := realize_bands hY hm hwb hbu hpair hslack hlarge
  obtain ⟨Z,hZ⟩ := ceil_root_exists (Y^z) hm
  obtain ⟨V,hV⟩ := ceil_root_exists (Y^v) hm
  obtain ⟨J,hJ⟩ := ceil_root_exists (Y^j) hm
  have hVW : V ≤ t.W + 1 := by
    apply Nat.le_of_not_lt
    intro hl
    have hx := Nat.le_trans (Nat.le_of_lt ((hV _).mp hl))
      (Nat.pow_le_pow_right (by omega) hvw)
    have := (ht.1 _).mpr hx
    omega
  exact ⟨t,Z,V,J,ht,hZ,hV,hJ,hVW,fun _ hψ _ hp hl hu =>
    minorant_le_prime hψ Z V J hp (hr _ hl hu)⟩

/-- All four actual rows, at every integer scale above a sufficient
threshold. The last exponent is w/2, the right endpoint of J. -/
theorem all_four_pointwise {Y : Nat} (hY : 1 < Y) (hlarge : 64^1000000 ≤ Y^600) :
    PointwiseAt R Y 1000000 77350 115100 192450 269800 384800 96225 ∧
    PointwiseAt R Y 1000000 80350 113100 193450 273800 386800 96725 ∧
    PointwiseAt R Y 1000000 84850 110100 194950 279800 389800 97475 ∧
    PointwiseAt R Y 1000000 99850 100100 199950 299800 399800 99975 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    exact pointwise_at hY (by decide) (by decide) (by decide) (by decide)
      (by decide) (by decide) hlarge


/-- A divisor of p·n either divides n or is p times a divisor of n.
The coprime case uses gcd(p·n, d·n) = gcd(p,d)·n. -/
theorem peel_divisor {p d n : Nat} (hp : Prime p) (h : d ∣ p*n) :
    d ∣ n ∨ ∃ e, e ∣ n ∧ d = p*e := by
  rcases hp.2 _ (Nat.gcd_dvd_left p d) with hc | hc
  · have hg := Nat.dvd_gcd h (Nat.dvd_mul_right d n)
    rw [Nat.gcd_mul_right, hc, Nat.one_mul] at hg
    exact Or.inl hg
  · have hpd := Nat.gcd_dvd_right p d
    rw [hc] at hpd
    obtain ⟨e,rfl⟩ := hpd
    have hpos := hp.1
    exact Or.inr ⟨e,Nat.dvd_of_mul_dvd_mul_left (by omega) h,rfl⟩

theorem choice_iff_dvd {xs : List Nat} (hp : ∀ x ∈ xs, Prime x) (d : Nat) :
    d ∈ choices xs ↔ d ∣ xs.prod := by
  refine ⟨choice_dvd, ?_⟩
  induction xs generalizing d with
  | nil =>
    intro hd
    have := Nat.dvd_antisymm hd (Nat.one_dvd d)
    simp [choices, this]
  | cons x xs ih =>
    have hpt : ∀ p ∈ xs, Prime p := fun p h => hp p (by simp [h])
    intro hd
    rw [List.prod_cons] at hd
    rw [choices, List.mem_append]
    rcases peel_divisor (hp x (by simp)) hd with h | ⟨e,he,rfl⟩
    · exact Or.inl (ih hpt d h)
    · exact Or.inr (List.mem_map.mpr ⟨e,ih hpt e he,rfl⟩)

/-- Exact equality of the labelled and literal divisor sums, including
cutoff contributions from the transition regions. -/
theorem mass_eq_divisorSum {ψ : Nat → R} (hn : ∀ d, 0 ≤ ψ d) {xs : List Nat}
    (hp : ∀ x ∈ xs, Prime x) (hsq : Squarefree xs.prod) :
    mass ψ 1 xs = divisorSum ψ xs.prod := by
  have h₁ := mass_le_divisorSum hn hp hsq (prod_pos hp)
  have h₂ : divisorSum ψ xs.prod ≤ mass ψ 1 xs := by
    simp only [mass, Nat.one_mul, divisorSum]
    apply subset_sum hn (List.nodup_range.sublist List.filter_sublist)
    intro d hd
    exact (choice_iff_dvd hp d).mpr (of_decide_eq_true (List.mem_filter.mp hd).2)
  grind

theorem prime_squarefree {p : Nat} (hp : Prime p) : Squarefree p := by
  intro d hd
  have hpos : 0 < p := Nat.lt_of_lt_of_le (by decide) hp.1
  rcases hp.2 d (Nat.dvd_trans (Nat.dvd_mul_right d d) hd) with h | h
  · exact h
  · subst d
    have hsq := Nat.le_of_dvd hpos hd
    have hlt := Nat.mul_lt_mul_of_pos_left (show 1 < p from hp.1) hpos
    rw [Nat.mul_one] at hlt
    omega

theorem prime_singleton {xs : List Nat} (hp : ∀ x ∈ xs, Prime x)
    (hq : Prime xs.prod) : xs = [xs.prod] := by
  cases xs with
  | nil =>
    have := hq.1
    simp at this
  | cons x xs =>
    have hx := (hp x (by simp)).1
    have hpt : ∀ p ∈ xs, Prime p := fun p h => hp p (by simp [h])
    rw [List.prod_cons] at hq ⊢
    rcases hq.2 x (Nat.dvd_mul_right _ _) with h | h
    · omega
    have h1 : xs.prod = 1 := Nat.mul_left_cancel
      (by omega : 0 < x) (by rw [Nat.mul_one]; exact h.symm)
    cases xs with
    | nil => simp
    | cons y ys =>
      have hy := (hpt y (by simp)).1
      have hpos := prod_pos (xs := ys) (fun p h' => hpt p (by simp [h']))
      have hgt : 1 < y * ys.prod := Nat.one_lt_mul_iff.mpr ⟨by omega,hpos,.inl hy⟩
      rw [List.prod_cons] at h1
      omega

/-- Sharpness on primes beyond the cutoff. The two endpoint vanishing
conditions are the only additional properties of ψ required here. -/
theorem sieve_prime {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    (Z V Jend : Nat) {q : Nat} (hp : Prime q) (hr : InRange t q)
    (hu : t.U ≤ q) (h₁ : ψ 1 = 0) (hq : ψ q = 0) :
    sieve t ψ Z V Jend q = 1 := by
  have hpos : 0 < q := Nat.lt_of_lt_of_le (by decide) hp.1
  have hw := t.wb
  have hb := t.bu
  have hwq : t.W < q := by omega
  have hs : Supported t Z V Jend [q] := by
    refine ⟨by simp, by simpa using prime_squarefree hp, ?_, ?_⟩
    · intro p h
      simp at h
      exact .inr (h.symm ▸ hwq)
    · simpa using (List.length_filter_le (fun p => decide (Z ≤ p ∧ p < Jend)) [q])
  have hd : divisorSum ψ [q].prod = 0 := by
    rw [← mass_eq_divisorSum hψ.nonneg (by simp [hp]) hs.2.1, mass_cons]
    simp only [mass, choices, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, Nat.mul_one, Nat.one_mul, h₁, hq]
    grind
  rw [sieve, dite_eq_left (show 0 < q ∧ InRange t q from ⟨hpos,hr⟩)]
  obtain ⟨he,hpr⟩ := Classical.choose_spec (factorization q hpos)
  have hprime := prime_singleton hpr (by rw [he]; exact hp)
  rw [he] at hprime
  rw [hprime, minorant, ite_eq_left hs, hd]
  have hgap : gap t [q] = 0 := by simp [gap, Nat.not_le_of_gt hwq]
  have hc : marks t.W t.U [q] = 0 := by simp [marks, Nat.not_lt_of_ge hu]
  have hsmall : marks t.W t.B [q] = 0 := by
    simp [marks, Nat.not_lt_of_ge (Nat.le_trans hb hu)]
  rw [hgap, hc, hsmall, weight_zero, pairs]
  grind


section InclusionExclusion
omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

/-- The alternating sum over all labelled squarefree products from ps.
Each inclusion of a new prime flips the sign. -/
def alternating : List Nat → (Nat → R) → R
  | [], f => f 1
  | p::ps, f => alternating ps f - alternating ps (fun d => f (p*d))

theorem alternating_congr {ps : List Nat} {f g : Nat → R}
    (h : ∀ d ∈ choices ps, f d = g d) : alternating ps f = alternating ps g := by
  induction ps generalizing f g with
  | nil => exact h 1 (by simp [choices])
  | cons p ps ih =>
    rw [alternating, alternating, ih (f := f) (g := g)
      (fun d hd => h d (List.mem_append.mpr (.inl hd)))]
    have h' : ∀ d ∈ choices ps, f (p*d) = g (p*d) := fun d hd =>
      h _ (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨d,hd,rfl⟩)))
    rw [ih (f := fun d => f (p*d)) (g := fun d => g (p*d)) h']

theorem alternating_zero (ps : List Nat) : alternating ps (fun _ => (0 : R)) = 0 := by
  induction ps with
  | nil => rfl
  | cons p ps ih => rw [alternating, ih]; grind

def divisibility (n d : Nat) : R := if d ∣ n then 1 else 0

theorem divisor_separation {p d n : Nat} (hp : Prime p) (hpd : ¬p ∣ d) :
    p*d ∣ n ↔ p ∣ n ∧ d ∣ n := by
  constructor
  · intro h
    exact ⟨Nat.dvd_trans (Nat.dvd_mul_right _ _) h, Nat.dvd_trans (Nat.dvd_mul_left _ _) h⟩
  · rintro ⟨⟨k,rfl⟩,hd⟩
    rcases peel_divisor hp hd with h | ⟨e,_,he⟩
    · exact Nat.mul_dvd_mul_left p h
    · exact (hpd ⟨e,he⟩).elim

open Classical in
/-- The ordinary finite inclusion-exclusion identity for the roughness
indicator. The argument n may have repeated factors. -/
theorem roughness_exact {ps : List Nat} (hp : ∀ p ∈ ps, Prime p)
    (hsq : Squarefree ps.prod) (n : Nat) :
    alternating ps (divisibility n) = (if ∀ p ∈ ps, ¬p ∣ n then (1 : R) else 0) := by
  induction ps with
  | nil => simp [alternating, divisibility]
  | cons p ps ih =>
    have hpp := hp p (by simp)
    have hpt : ∀ x ∈ ps, Prime x := fun x hx => hp x (by simp [hx])
    rw [List.prod_cons] at hsq
    have hs : Squarefree ps.prod :=
      fun d hd => hsq d (Nat.dvd_trans hd (Nat.dvd_mul_left _ _))
    have hpd (d) (hd : d ∈ choices ps) : ¬p ∣ d := by
      intro h
      have h' := hsq p (Nat.mul_dvd_mul_left p (Nat.dvd_trans h (choice_dvd hd)))
      have := hpp.1
      omega
    rw [alternating]
    by_cases hpn : p ∣ n
    · have he : alternating ps (fun d => divisibility (R := R) n (p*d)) =
          alternating ps (divisibility n) := by
        apply alternating_congr
        intro d hd
        simp [divisibility, divisor_separation hpp (hpd d hd), hpn]
      rw [he]
      have hbad : ¬(∀ x ∈ p::ps, ¬x ∣ n) := fun h => h p (by simp) hpn
      rw [ite_eq_right hbad]
      grind
    · have he : alternating ps (fun d => divisibility (R := R) n (p*d)) =
          alternating ps (fun _ => 0) := by
        apply alternating_congr
        intro d hd
        simp [divisibility, divisor_separation hpp (hpd d hd), hpn]
      rw [he, alternating_zero, ih hpt hs]
      have heq : (∀ x ∈ p::ps, ¬x ∣ n) ↔ (∀ x ∈ ps, ¬x ∣ n) := by simp [hpn]
      simp only [heq]
      grind


theorem prime_in_product {ps : List Nat} {p : Nat} (hp : Prime p)
    (hps : ∀ x ∈ ps, Prime x) : p ∣ ps.prod ↔ p ∈ ps := by
  induction ps with
  | nil =>
    have hn : ¬p ∣ 1 := by
      intro hd
      have he := Nat.eq_one_of_dvd_one hd
      have := hp.1
      omega
    simp [hn]
  | cons q ps ih =>
    have hq := hps q (by simp)
    have ht : ∀ x ∈ ps, Prime x := fun x hx => hps x (by simp [hx])
    rw [List.prod_cons, List.mem_cons, ← ih ht]
    constructor
    · intro hd
      rcases peel_divisor hq hd with hd' | ⟨e,_,he⟩
      · exact .inr hd'
      · rcases hp.2 q ⟨e,he⟩ with h | h
        · have := hq.1; omega
        · exact .inl h.symm
    · rintro (rfl | hd)
      · exact Nat.dvd_mul_right _ _
      · exact Nat.dvd_trans hd (Nat.dvd_mul_left _ _)

theorem coprime_iff_avoid {ps : List Nat} (hp : ∀ p ∈ ps, Prime p) (n : Nat) :
    Nat.gcd ps.prod n = 1 ↔ ∀ p ∈ ps, ¬p ∣ n := by
  constructor
  · intro hg p hmem hd
    have hpd := (prime_in_product (hp p hmem) hp).mpr hmem
    have h := Nat.dvd_gcd hpd hd
    rw [hg] at h
    have he := Nat.eq_one_of_dvd_one h
    have := (hp p hmem).1
    omega
  · intro ha
    obtain ⟨l,he,hl⟩ := factorization _ (Nat.gcd_pos_of_pos_left n (prod_pos hp))
    cases l with
    | nil => exact he.symm
    | cons p ps' =>
      have hpg : p ∣ Nat.gcd ps.prod n := by
        rw [← he, List.prod_cons]
        exact Nat.dvd_mul_right _ _
      have hpd := Nat.dvd_trans hpg (Nat.gcd_dvd_left _ _)
      have hpn := Nat.dvd_trans hpg (Nat.gcd_dvd_right _ _)
      have hmem := (prime_in_product (hl p (by simp)) hp).mp hpd
      exact (ha p hmem hpn).elim

/-- Truncate the Möbius expansion at L. If the truncated value is
incorrect, a square with root strictly larger than L divides the product.
The implication concerns the assembled coefficient, with no absolute
values taken inside a model sum. -/
theorem truncation_forces_square {ps : List Nat} (hp : ∀ p ∈ ps, Prime p)
    (hsq : Squarefree ps.prod) (n L : Nat)
    (hne : alternating ps (fun d => if d ≤ L then divisibility n d else (0 : R)) ≠
      (if Nat.gcd ps.prod n = 1 then 1 else 0)) :
    ∃ d : Nat, L < d ∧ d*d ∣ ps.prod*n := by
  apply Classical.byContradiction
  intro hbad
  apply hne
  have he : alternating ps (fun d => if d ≤ L then divisibility n d else (0 : R)) =
      alternating ps (divisibility n) := by
    apply alternating_congr
    intro d hd
    by_cases h : d ≤ L
    · simp [h]
    · have hn : ¬d ∣ n := fun hd' =>
        hbad ⟨d,by omega,Nat.mul_dvd_mul (choice_dvd hd) hd'⟩
      simp [h, divisibility, hn]
  rw [he, roughness_exact hp hsq]
  have heq := coprime_iff_avoid hp n
  split <;> split <;> first | rfl | contradiction | grind

end InclusionExclusion

end Sun.Short
