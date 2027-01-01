import Sun.Scales
import Sun.Population

/-!
# A stretched-exponential pruning budget

The local saving denominator is 2^e, where e is comparable to the tenth
root of the bit length divided by 2^q. The integer q can be chosen as
large as needed. A ten-step interpolation makes the exponent increase
at every level, even when its rounded local version is constant.

The one-step prime bound is an explicit hypothesis. The conclusion
uses the same exceptional-set rate, with q increased by six.
-/

namespace Sun.Chain.Scales

open Plan Plan.Data

def localExponent (q x : Nat) := 2^(bits (bits x) / 10 - q)

def localSaving (q x : Nat) := 2^localExponent q x

/-- The exponent is of order (bits x)^(1/10) / 2^q at large x. -/
theorem tenth_root {q x : Nat} (hx : 10*q ≤ bits (bits x)) :
    (2^q * localExponent q x)^10 ≤ 2*bits x ∧
      bits x < (2*(2^q * localExponent q x))^10 := by
  unfold localExponent
  rw [← Nat.pow_add, ← Nat.pow_succ', ← Nat.pow_mul, ← Nat.pow_mul]
  constructor
  · apply Nat.le_trans _ (show 2^bits (bits x) ≤ 2 * bits x from ?_)
    · exact Nat.pow_le_pow_right (by decide) (by omega)
    · rw [show bits (bits x) = (bits x).log2 + 1 from rfl, Nat.pow_succ']
      exact Nat.mul_le_mul_left _ (Nat.log2_self_le (Nat.ne_of_gt (bits_pos x)))
  · exact Nat.lt_of_lt_of_le (bits_bound _)
      (Nat.pow_le_pow_right (by decide) (by omega))

/-- The discrete exponent interpolates linearly between successive
powers of two on blocks of ten consecutive indices. -/
def ramp (h : Nat) := (10+h%10)*2^(h/10)

theorem ramp_step (h : Nat) : ramp (h+1) = ramp h + 2^(h/10) := by
  unfold ramp
  by_cases hr : h%10 = 9
  · rw [show (h+1)%10 = 0 by omega, show (h+1)/10 = h/10+1 by omega,
      Nat.pow_succ, hr]
    omega
  · rw [show (h+1)%10 = h%10+1 by omega, show (h+1)/10 = h/10 by omega,
      ← Nat.add_assoc, Nat.succ_mul]

theorem ramp_small (h : Nat) : ramp h + 2 ≤ 2^(h/10+5) := by
  have h₁ := Nat.mul_le_mul_right (2^(h/10)) (show 10+h%10 ≤ 19 by omega)
  have h₂ : 0 < 2^(h/10) := Nat.pow_pos (by decide)
  rw [Nat.pow_add]
  unfold ramp
  omega

theorem increment {h : Nat} (hh : 120 ≤ h) : 8*h ≤ 2^(h/10) := by
  have hd : 12 ≤ h/10 := by omega
  have hd' := Nat.mul_le_mul_right (h/10) hd
  exact Nat.le_trans (Nat.mul_le_mul_left 8 (show h ≤ h/10*(h/10) by omega))
    (Nat.le_of_lt (binary_growth (by omega)))

/-- Indexing the scale by the starting bit length avoids rounding losses
accumulating with depth. -/
def tick (q y j : Nat) := bits (bits y) + j - 10*(q+6)

def envelope (q y j : Nat) := 2^ramp (tick q y j)

variable {t n q : Nat}

theorem log_band (ht : t = 1 ∨ t = 4) (hn : 65536 ≤ t*t*n) (j : Nat) :
    2^(bits (bits (t*t*n)) + j - 2) < bits (X t n j) ∧
    bits (bits (X t n j)) ≤ bits (bits (t*t*n)) + j := by
  let y := t*t*n
  have hp : 0 < y := Nat.lt_of_lt_of_le (by decide : 0 < 65536) hn
  have hb : 17 ≤ bits y := Nat.le_trans (by decide : 17 ≤ bits 65536) (bits_mono hn)
  have hk : 2 ≤ bits (bits y) :=
    Nat.le_trans (by decide : 2 ≤ bits 17) (bits_mono hb)
  constructor
  · have hn' : 0 < n := by
      by_cases h : n = 0
      · simp [h] at hn
      · omega
    apply Nat.lt_of_le_of_lt _ (bits_X_lower ht hn' j)
    change 2^(bits (bits y)+j-2) ≤ (bits y-5)*2^j
    rw [show bits (bits y)+j-2 = bits (bits y)-2+j by omega, Nat.pow_add]
    apply Nat.mul_le_mul_right
    have hh := Nat.log2_self_le (Nat.ne_of_gt (bits_pos y))
    have he : (bits y).log2 = (bits (bits y)-2)+1 := by unfold bits at *; omega
    rw [he, Nat.pow_succ] at hh
    omega
  · apply (Nat.log2_lt (Nat.ne_of_gt (bits_pos _))).mpr
    rw [Nat.pow_add]
    exact Nat.lt_of_le_of_lt (bits_X hp j)
      (Nat.mul_lt_mul_of_pos_right (bits_bound _) (Nat.pow_pos (by decide)))

theorem envelope_bounds (ht : t = 1 ∨ t = 4) (hn : 65536 ≤ t*t*n)
    (hq : 20*(q+6)+120 ≤ bits (bits (t*t*n))) (j : Nat) :
    localSaving (q+6) (X t n j) ≤ envelope q (t*t*n) j ∧
    4 * envelope q (t*t*n) j ≤ localSaving q (X t n j) ∧
    envelope q (t*t*n) j ≤ X t n j := by
  obtain ⟨hl, hu⟩ := log_band ht hn j
  let y := t*t*n
  let h := tick q y j
  have hh : h = bits (bits (t*t*n))+j-10*(q+6) := rfl
  have hlow := (Nat.le_log2 (Nat.ne_of_gt (bits_pos _))).mpr (Nat.le_of_lt hl)
  have hlow' : bits (bits (t*t*n))+j-2 < bits (bits (X t n j)) := Nat.lt_succ_of_le hlow
  have hs := ramp_small h
  refine ⟨?_, ?_, ?_⟩
  · apply Nat.pow_le_pow_right (by decide)
    apply Nat.le_trans _ (Nat.le_mul_of_pos_left _ (show 0 < 10+h%10 by omega))
    exact Nat.pow_le_pow_right (by decide) (show bits (bits (X t n j))/10-(q+6) ≤ h/10 by omega)
  · change 2^2 * 2^ramp h ≤ 2^localExponent q (X t n j)
    rw [← Nat.pow_add, Nat.add_comm 2]
    apply Nat.pow_le_pow_right (by decide)
    exact Nat.le_trans hs (Nat.pow_le_pow_right (by decide)
      (show h/10+5 ≤ bits (bits (X t n j))/10-q by omega))
  · have hp : 0 < X t n j := Nat.lt_of_lt_of_le (by decide : 0 < 65536)
      (Nat.le_trans hn (X_ge t n j))
    apply (Nat.le_log2 (Nat.ne_of_gt hp)).mp
    apply Nat.le_of_lt_succ
    apply Nat.lt_of_le_of_lt _ hl
    exact Nat.le_trans (Nat.le_trans (Nat.le_add_right (ramp h) 2) hs)
      (Nat.pow_le_pow_right (by decide) (by omega))


theorem envelope_ratio {y c W : Nat} (hc : 4*c*W ≤ 2^(2*index y))
    (hq : 20*(q+6)+120 ≤ bits (bits y)) (j : Nat) :
    4*c*(W*4^j)*envelope q y j ≤ envelope q y (j+1) := by
  have he : tick q y (j+1) = tick q y j + 1 := by unfold tick; omega
  have hi : 2*index y + 2*j ≤ 2^(tick q y j/10) := by
    apply Nat.le_trans _ (increment (show 120 ≤ tick q y j by unfold tick; omega))
    unfold index tick
    omega
  have hb : 4*c*(W*4^j) ≤ 2^(2*index y+2*j) := by
    rw [Nat.pow_add, Nat.pow_mul 2 2 j, ← Nat.mul_assoc (4*c) W]
    exact Nat.mul_le_mul_right _ hc
  unfold envelope
  rw [he, ramp_step, Nat.add_comm (ramp _), Nat.pow_add]
  exact Nat.mul_le_mul_right _ (Nat.le_trans hb (Nat.pow_le_pow_right (by decide) hi))

variable {rules : List Rule} {C : Nat} {M : Nat → Nat}
  {test : Nat → Nat → Rule → Nat → Prop}

/-- A local stretched-exponential exceptional estimate suffices to fund
all subsequent losses, with no dependence on a terminal depth. -/
theorem stretch_budget (ht : t = 1 ∨ t = 4) (hc : 0 < C)
    (hn : cutoff rules C ≤ t*t*n) (hb : ∀ r ∈ rules, r.b ≤ 1)
    (hm : ∀ j, 0 < M j) (hq : 20*(q+6)+120 ≤ bits (bits (t*t*n)))
    (he : ∀ j, localSaving q (X t n j) * (graph rules t n C M test).failures j ≤ X t n j) :
    (graph rules t n C M test).plan.Budget
      (fun j => X t n j / envelope q (t*t*n) j) := by
  let a := graph rules t n C M test
  have hs : a.Scale (index (t*t*n)) (factor C (t*t*n)) := graph_scale ht hc hn hb hm
  have henv := envelope_bounds ht (Nat.le_trans (cutoff_ge rules C) hn) hq
  apply a.plan.budget_of_scales (S := envelope q (t*t*n)) (U := fun j => factor C (t*t*n)*4^j)
  · exact fun j => ⟨Nat.pow_pos (by decide), (henv j).2.2⟩
  · exact fun _ => Nat.mul_pos hs.branchFactor (Nat.pow_pos (by decide))
  · intro j
    change X t n (j+1) ≤ X t n j * X t n j
    rw [← X_succ]
    exact Nat.le_mul_of_pos_left _ (by rcases ht with rfl | rfl <;> decide)
  · exact hs.branch
  · exact fun j => Nat.le_trans (Nat.mul_le_mul_right _ (henv j).2.1) (he j)
  · exact envelope_ratio hs.spacing hq

theorem stretch_missing (ht : t = 1 ∨ t = 4) (hc : 0 < C)
    (hn : cutoff rules C ≤ t*t*n) (hb : ∀ r ∈ rules, r.b ≤ 1)
    (hm : ∀ j, 0 < M j) (hq : 20*(q+6)+120 ≤ bits (bits (t*t*n)))
    (he : ∀ j, localSaving q (X t n j) * (graph rules t n C M test).failures j ≤ X t n j)
    (j : Nat) :
    let g := (graph rules t n C M test).plan
    tally (g.population j) (fun p => ¬ g.Good j p) ≤
      tally (g.population j) (g.blocked j) + X t n j / localSaving (q+6) (X t n j) := by
  intro g
  have hs := graph_scale (test := test) ht hc hn hb hm
  have hd := stretch_budget ht hc hn hb hm hq he
  have henv := envelope_bounds ht (Nat.le_trans (cutoff_ge rules C) hn) hq j
  apply Nat.le_trans (g.missing (Data.supplied _ hs) hd j)
  exact Nat.add_le_add_left (Nat.div_le_div_left henv.1 (Nat.pow_pos (by decide))) _

/-- Modulus 1 leaves every prime available. -/
theorem unit_clear (rules : List Rule) (p : Nat) : ¬ obstruction rules 1 p := by
  rintro ⟨r, _, h⟩
  simp [Obstruction.blocked] at h

/-- For the square rule and a positive modulus below X, the unobstructed
primes are exactly all the parents. The loss has no linear cost term. -/
theorem square_stretch (ht : t = 1 ∨ t = 4) (hc : 0 < C)
    (hn : cutoff [squareRule] C ≤ t*t*n)
    (hm : ∀ j, 0 < M j ∧ M j < X t n j)
    (hq : 20*(q+6)+120 ≤ bits (bits (t*t*n)))
    (he : ∀ j, localSaving q (X t n j) *
      (graph [squareRule] t n C M test).failures j ≤ X t n j) (j : Nat) :
    let g := (graph [squareRule] t n C M test).plan
    tally (g.population j) (fun p => ¬ g.Good j p) ≤ X t n j / localSaving (q+6) (X t n j) := by
  intro g
  have hlin : ∀ r ∈ [squareRule], r.b ≤ 1 := by simp [squareRule]
  have h := stretch_missing ht hc hn hlin (fun j => (hm j).1) hq he j
  have hz : tally (g.population j) (g.blocked j) = 0 := by
    rw [tally_filter, List.filter_eq_nil_iff.mpr]
    · rfl
    · intro p hp
      obtain ⟨hi, hprime⟩ := g.population_spec hp
      have hno : ¬ g.blocked j p :=
        square_clear (hm j).1 hprime (Nat.lt_of_lt_of_le (hm j).2 hi.1)
      simp [hno]
  exact Nat.le_trans h (by rw [hz, Nat.zero_add]; exact Nat.le_refl _)


private theorem binary_growth_large {d : Nat} (hd : 24 ≤ d) : 4840*(d*d) ≤ 2^d := by
  obtain ⟨r, rfl⟩ := Nat.le.dest hd
  induction r with
  | zero => decide
  | succ r ih =>
    rw [← Nat.add_assoc, Nat.pow_succ]
    have := Nat.mul_le_mul_right (24+r) (show 24 ≤ 24+r by omega)
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at ih this ⊢
    omega

theorem bits_threshold {x k : Nat} (hx : 2^(2^k) ≤ x) : k ≤ bits (bits x) := by
  have h := bits_mono (bits_mono hx)
  have h' := bits_mono (Nat.le_succ (2^k))
  simp only [bits, Nat.log2_two_pow, Nat.succ_eq_add_one] at h h' ⊢
  omega

/-- Every fixed prefactor is absorbed in the local stretched saving. -/
theorem large_saving {y B : Nat} (h : 20*q + 240 + bits B ≤ bits (bits y)) :
    4 * 2^((3*bits (bits y))^2) * B ≤ localSaving q y := by
  let k := bits (bits y)
  let d := k/10-q
  have hd : 24 ≤ d := by unfold d k; omega
  have hk : k ≤ 22*d := by unfold d k; omega
  have hsq := Nat.mul_le_mul hk hk
  rw [show 22*d*(22*d) = 484*(d*d) by
    rw [Nat.mul_mul_mul_comm]] at hsq
  have h₀ : 2+bits B ≤ k*k := Nat.le_trans (by unfold k; omega)
    (Nat.le_mul_of_pos_left k (by unfold k; omega))
  have he : (3*k)^2 = 9*(k*k) := by rw [Nat.mul_pow, Nat.pow_two k]
  apply Nat.le_trans (Nat.mul_le_mul_left _ (Nat.le_of_lt (bits_bound B)))
  rw [show 4 = 2^2 from rfl, ← Nat.pow_add, ← Nat.pow_add]
  apply Nat.pow_le_pow_right (by decide)
  exact Nat.le_trans (show 2+(3*k)^2+bits B ≤ 4840*(d*d) by omega)
    (binary_growth_large hd)

theorem eventual_saving (q B : Nat) :
    ∃ N, ∀ y, N ≤ y → 4 * 2^((3*bits (bits y))^2) * B ≤ localSaving q y :=
  ⟨2^(2^(20*q+240+bits B)), fun _ h => large_saving (bits_threshold h)⟩

/-- The local estimate also implies the simpler superlogarithmic input
used in the original count and discrepancy reductions. -/
theorem local_to_saving (ht : t = 1 ∨ t = 4) (hn : 65536 ≤ t*t*n)
    (hq : 20*(q+6)+200 ≤ bits (bits (t*t*n))) (j : Nat) :
    4*saving (index (t*t*n)) j ≤ localSaving q (X t n j) := by
  have hl := (log_band ht hn j).1
  have hlow := (Nat.le_log2 (Nat.ne_of_gt (bits_pos _))).mpr (Nat.le_of_lt hl)
  have hlow' : bits (bits (t*t*n))+j-2 < bits (bits (X t n j)) := Nat.lt_succ_of_le hlow
  have hh : 20*q+240+bits 1 ≤ bits (bits (X t n j)) := by
    rw [show bits 1 = 1 from rfl]
    omega
  apply Nat.le_trans _ (large_saving hh)
  rw [Nat.mul_one]
  apply Nat.mul_le_mul_left
  exact Nat.pow_le_pow_right (by decide)
    (Nat.pow_le_pow_left (by unfold index; omega) _)


/-- Rounding the branching threshold up costs at most a factor two once
the denominator is at most the scale. -/
theorem branch_upper {C x : Nat} (hx : C * bits x * bits (bits x) ≤ x) :
    C * bits x * bits (bits x) * branches C x ≤ 2*x := by
  unfold branches
  rw [Nat.mul_add, Nat.mul_one]
  have := Nat.mul_div_le x (C * bits x * bits (bits x))
  omega

theorem denominator_eventually (C : Nat) :
    ∃ N, ∀ x, N ≤ x → C * bits x * bits (bits x) ≤ x := by
  refine ⟨max (cutoff [] C) (2^(2^bits C)), ?_⟩
  intro x hx
  have hcut : cutoff [] C ≤ x := Nat.le_trans (Nat.le_max_left _ _) hx
  have hC : bits C ≤ bits (bits x) := bits_threshold (Nat.le_trans (Nat.le_max_right _ _) hx)
  have hu := Nat.le_trans (Nat.le_of_lt (bits_bound C)) (Nat.pow_le_pow_right (by decide) hC)
  have hv := Nat.le_of_lt (bits_bound (bits x))
  have hw := Nat.le_trans (bits_le (bits_pos x)) hv
  apply Nat.le_trans (Nat.mul_le_mul (Nat.mul_le_mul hu hv) hw)
  apply Nat.le_trans _ (first hcut)
  rw [← Nat.pow_add, ← Nat.pow_add]
  apply Nat.pow_le_pow_right (by decide)
  have h := index_ge hcut
  have hs : 20*index x ≤ (index x+0)^2 := by
    rw [Nat.add_zero, Nat.pow_two]
    exact Nat.mul_le_mul_right _ h
  exact Nat.le_trans (by unfold index; omega) hs

/-- A direct lower bound on the count, with no integer rounding in the
hypothesis, pays for three copies of the retained degree. -/
theorem branch_from_count {C x count : Nat} (hc : 0 < C)
    (hx : 6*C * bits x * bits (bits x) ≤ x)
    (h : x ≤ C * bits x * bits (bits x) * count) :
    3*branches (6*C) x ≤ count := by
  have hu := Nat.le_trans (branch_upper hx) (Nat.mul_le_mul_left 2 h)
  apply Nat.le_of_mul_le_mul_left _ (Nat.mul_pos (Nat.mul_pos hc (bits_pos x)) (bits_pos (bits x)))
  rw [Nat.mul_left_comm]
  simp only [Nat.mul_assoc] at hu ⊢
  omega

/-- Fixed multiplicative constants in a local exception estimate can be
absorbed by weakening the exponent once. -/
theorem absorb_factor (q B : Nat) :
    ∃ N, ∀ y, N ≤ y → B * localSaving (q+1) y ≤ localSaving q y := by
  refine ⟨2^(2^(20*(q+1)+240+bits B)), ?_⟩
  intro y hy
  have h := bits_threshold hy
  have hb : B ≤ localSaving (q+1) y := Nat.le_trans
    (Nat.le_mul_of_pos_left _ (Nat.mul_pos (by decide) (Nat.pow_pos (by decide))))
    (large_saving h)
  apply Nat.le_trans (Nat.mul_le_mul_right _ hb)
  unfold localSaving localExponent
  rw [← Nat.pow_add, ← Nat.mul_two, ← Nat.pow_succ]
  exact Nat.pow_le_pow_right (by decide) (Nat.pow_le_pow_right (by decide) (by omega))

/-- A concrete local test for the pure square case. Its input is a single
integer x. There is no reference to any preceding or succeeding scale. -/
noncomputable def census (x : Nat) : List Nat :=
  select (List.range (2*x+1)) fun p => x ≤ p ∧ Prime p

noncomputable def squareCount (t x p : Nat) : Nat :=
  (select (List.range (2*x+1)) fun k => Sun.Chain.window t x k ∧ Prime (p+k^2)).length

noncomputable def squareFailures (t C x : Nat) : Nat :=
  tally (census x) fun p => squareCount t x p < 2*branches C x

/-- A lower bound with constants C and B independent of x yields exactly
the integer count input used below, with adjusted constants. -/
theorem square_rate {B N : Nat} (hc : 0 < C) (hb : 0 < B)
    (he : ∀ x, N ≤ x → localSaving q x *
      tally (census x) (fun p => C*bits x*bits (bits x)*squareCount t x p < x) ≤ B*x) :
    ∃ N₁, ∀ x, N₁ ≤ x → localSaving (q+1) x * squareFailures t (6*C) x ≤ x := by
  obtain ⟨N₂, hd⟩ := denominator_eventually (6*C)
  obtain ⟨N₃, ha⟩ := absorb_factor q B
  refine ⟨max N (max N₂ N₃), ?_⟩
  intro x hx
  have h₁ := Nat.le_trans (Nat.le_max_left _ _) hx
  have h₂ := Nat.le_trans (Nat.le_max_right _ _) hx
  have hd' := hd x (Nat.le_trans (Nat.le_max_left _ _) h₂)
  have ha' := ha x (Nat.le_trans (Nat.le_max_right _ _) h₂)
  apply Nat.le_of_mul_le_mul_left _ hb
  rw [← Nat.mul_assoc]
  apply Nat.le_trans _ (he x h₁)
  apply Nat.mul_le_mul ha'
  apply tally_mono
  intro p _ hp
  apply Nat.lt_of_not_ge
  intro h
  have hl := branch_from_count hc hd' h
  omega

def pureSquare (t n C : Nat) : Data :=
  graph [squareRule] t n C (fun _ => 1) (fun _ _ _ _ => True)

theorem pureSquare_failures (t n C j : Nat) :
    (pureSquare t n C).failures j = squareFailures t C (X t n j) := by
  have hh : (pureSquare t n C).plan.nodes j = census (X t n j) := by
    change select (census (X t n j)) (fun p => ¬ obstruction [squareRule] 1 p) = _
    simp [select, unit_clear]
  unfold Data.failures
  rw [hh]
  unfold squareFailures
  apply congrArg (tally (census (X t n j)))
  funext p
  simp [Data.shortfall, pureSquare, graph, data, quadraticCost, raw, squareCount, square_eval]

/-- A uniform estimate at individual scales implies the square-rule loss
and branching assertions for every sufficiently large integer start of
the prescribed form. The bound on one-step prime counts remains explicit. -/
theorem square_from_local {N : Nat} (ht : t = 1 ∨ t = 4) (hc : 0 < C)
    (he : ∀ x, N ≤ x → localSaving q x * squareFailures t C x ≤ x) :
    ∃ N₀, ∀ n, N₀ ≤ t*t*n → ∃ G : Nat → Nat → Prop,
      (∀ j p, G j p → X t n j ≤ p ∧ p ≤ 2*X t n j ∧ Prime p) ∧
      (∀ j, ∃ p, G j p) ∧
      (∀ j, tally (census (X t n j)) (fun p => ¬ G j p) ≤
        X t n j / localSaving (q+6) (X t n j)) ∧
      (∀ j p, G j p → ∃ ks : List Nat,
        ks.Nodup ∧ (ks.map fun k => p+k^2).Nodup ∧
        X t n j < C * bits (X t n j) * bits (bits (X t n j)) * ks.length ∧
        p < 2*C * bits p * bits (bits p) * ks.length ∧
        ∀ k ∈ ks, Sun.Chain.window t (X t n j) k ∧ G (j+1) (p+k^2)) ∧
      (∀ p₀, G 0 p₀ → ∀ avoid : Nat → History → Nat → List Nat,
        (∀ j hist p, (avoid j hist p).length < branches C (X t n j)) →
        ∃ (p k : Nat → Nat) (hist : Nat → History), p 0 = p₀ ∧ hist 0 = [] ∧
          ∀ j, G j (p j) ∧ Sun.Chain.window t (X t n j) (k j) ∧
            k j ∉ avoid j (hist j) (p j) ∧ p (j+1) = p j+(k j)^2 ∧
            hist (j+1) = ⟨p j, squareRule, k j, p (j+1)⟩ :: hist j) := by
  refine ⟨max (max N (cutoff [squareRule] C)) (2^(2^(20*(q+6)+200))), ?_⟩
  intro n hn
  have hq := bits_threshold (Nat.le_trans (Nat.le_max_right _ _) hn)
  have h₀ := Nat.le_trans (Nat.le_max_left _ _) hn
  have hN : N ≤ t*t*n := Nat.le_trans (Nat.le_max_left _ _) h₀
  have hcut : cutoff [squareRule] C ≤ t*t*n := Nat.le_trans (Nat.le_max_right _ _) h₀
  have hm (j : Nat) : 0 < 1 ∧ 1 < X t n j :=
    ⟨by decide, Nat.lt_of_lt_of_le (by decide : 1 < 65536) (Nat.le_trans
      (cutoff_ge [squareRule] C) (Nat.le_trans hcut (X_ge t n j)))⟩
  have hf (j : Nat) : localSaving q (X t n j) * (pureSquare t n C).failures j ≤ X t n j := by
    rw [pureSquare_failures]
    exact he _ (Nat.le_trans hN (X_ge t n j))
  let g := (pureSquare t n C).plan
  refine ⟨g.Good, ?_, ?_, ?_, ?_, ?_⟩
  · intro j p hp
    obtain ⟨⟨hl, hu⟩, hprime, _⟩ := g.node_spec hp.1
    exact ⟨hl, hu, hprime⟩
  · intro j
    let a := pureSquare t n C
    have hs : a.Scale (index (t*t*n)) (factor C (t*t*n)) :=
      graph_scale ht hc hcut (by simp [squareRule]) (fun _ => Nat.zero_lt_one)
    have hfirst : (a.X 0).log2 + 1 ≤ 2^index (t*t*n) := by
      change bits (X t n 0) ≤ _
      rw [X_zero]
      exact index_bound _
    have hfail (i : Nat) : 4*saving (index (t*t*n)) i*a.failures i ≤ a.X i :=
      Nat.le_trans (Nat.mul_le_mul_right _
        (local_to_saving ht (Nat.le_trans (cutoff_ge _ _) hcut) hq i)) (hf i)
    have hc₀ : 8*((a.X j).log2+1)*linearCost a.rules (a.M j) (a.Z j) (2*a.X j) ≤ a.X j := by
      simp [a, pureSquare, graph, data, linearCost]
    exact a.plan.exists_good (a.supplied hs) (a.budget hs hfail)
      (a.many_nodes hs j (a.population_bound_at hs hfirst j hc₀))
  · exact square_stretch (M := fun _ => 1) (test := fun _ _ _ _ => True) ht hc hcut hm
      (Nat.le_trans (by omega) hq) hf
  · intro j p hp
    obtain ⟨ks, hu, hd, hx, hpr, hw⟩ :=
      retained (rules := [squareRule]) (t := t) (n := n) (M := fun _ => 1)
        (test := fun _ _ _ _ => True) hc hp (List.mem_singleton.mpr rfl)
    refine ⟨ks, hu, ?_, hx, hpr, ?_⟩
    · have hfun : squareRule.Q p = fun k => p+k^2 := funext (square_eval p)
      rwa [hfun] at hd
    · intro k hk
      rw [← square_eval]
      exact ⟨(hw k hk).1, (hw k hk).2.2.2.2⟩

  · intro p₀ hp₀ avoid ha
    let s : g.Strategy := {
      rule := fun _ _ _ => squareRule
      avoid := avoid
      legal := fun j hist p => ⟨List.mem_singleton.mpr rfl, ha j hist p⟩ }
    obtain ⟨p, k, hist, hp, hh, hplay⟩ := g.adaptive s hp₀
    refine ⟨p, k, hist, hp, hh, ?_⟩
    intro j
    obtain ⟨hgood, hmem, hav, heq, hh'⟩ := hplay j
    exact ⟨hgood, (g.offset_spec hmem).2.1.1, hav, heq.trans (square_eval _ _), hh'⟩

/-- In particular the unrounded one-step estimate yields infinite,
strictly increasing square-gap prime paths with arbitrarily large starts. -/
theorem square_paths {B N : Nat} (ht : t = 1 ∨ t = 4) (hc : 0 < C) (hb : 0 < B)
    (he : ∀ x, N ≤ x → localSaving q x *
      tally (census x) (fun p => C*bits x*bits (bits x)*squareCount t x p < x) ≤ B*x)
    (P : Nat) :
    ∃ (n : Nat) (p k : Nat → Nat), P ≤ p 0 ∧ ∀ j,
      Prime (p j) ∧ X t n j ≤ p j ∧ p j ≤ 2*X t n j ∧
      Sun.Chain.window t (X t n j) (k j) ∧
      p j < p (j+1) ∧ p (j+1) = p j+(k j)^2 := by
  obtain ⟨_, h₁⟩ := square_rate hc hb he
  obtain ⟨N₀, h₂⟩ := square_from_local ht (Nat.mul_pos (by decide) hc) h₁
  let n := max N₀ P
  have ht' : 0 < t := by omega
  have h₃ : n ≤ t*t*n := Nat.le_mul_of_pos_left _ (Nat.mul_pos ht' ht')
  obtain ⟨G, prime, many, _, _, play⟩ := h₂ n (Nat.le_trans (Nat.le_max_left _ _) h₃)
  obtain ⟨p₀, hp₀⟩ := many 0
  obtain ⟨p, k, _, _, _, hw⟩ := play p₀ hp₀ (fun _ _ _ => []) (fun _ _ _ => Nat.succ_pos _)
  refine ⟨n, p, k, ?_, ?_⟩
  · exact Nat.le_trans (Nat.le_max_right _ _) (Nat.le_trans h₃
      (Nat.le_trans (X_ge t n 0) (prime 0 (p 0) (hw 0).1).1))
  · intro j
    obtain ⟨hg, hwin, _, hstep, _⟩ := hw j
    obtain ⟨hl, hu, hp⟩ := prime _ _ hg
    have hk := (window_outer ht hwin).1
    have hk' : 0 < (k j)^2 := Nat.pow_pos (by omega)
    exact ⟨hp, hl, hu, hwin, by omega, hstep⟩

end Sun.Chain.Scales
