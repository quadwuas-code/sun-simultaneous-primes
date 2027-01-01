import Sun.OneStep
import Sun.DeterminantCharge
import Sun.CompareTail
import Sun.Progression

/-!
# Linked rows from finite analytic estimates

This second route starts *before* the prime count in the one-interval
criterion. The assumptions in Tests are four explicit bounds for integers
at one scale. The proof accounts for both endpoint losses using the
reduced-form sieve, applies the comparison with its signed tail, and
supplies the inputs for pruning and for starting a path. The estimates
themselves are open mathematical obligations.
-/

namespace Sun.Chain.Analytic
open Sun.Endpoint Sun.Compare Plan Plan.Data Scales
open Classical
noncomputable section

/-- Independent choices for a single scale. -/
structure Trial where
  t : Test
  V : Nat
  w : Nat
  v₁ : Nat
  v₂ : Nat
  δ : Int
  I : Int
  II : Int
  F : Nat → Int
  low : Nat → Nat → Int
  drift : Nat → Nat → Int
  blocks : List Block

def parents (x M : Nat) :=
  select (select (List.range (2*x+1)) (fun p => x ≤ p ∧ Prime p))
    fun p => ¬ obstruction [sunRule] M p

def bound (x : Nat) := 2*(x*x/16)

/-- The endpoint majorant involves explicit inverse-pair coordinates
and two sifted integer intervals, without primality of the large outputs. -/
def boxes (d : Trial) (x p : Nat) : Int :=
  (d.t.den : Int) *
    (↑(Sun.Determinant.sieveCost d.t.U x p d.v₁) +
     ↑(Sun.Determinant.linearSift x p d.v₂ 0) +
     ↑(Sun.Determinant.linearSift x p d.v₂ 1))

def lowCount (d : Trial) (C x M : Nat) : Nat :=
  Sun.Transfer.exceptions (parents x M)
    (fun p => model d.t (bound x) d.low p - boxes d x p)
    (fun _ => (d.t.den : Int) * ↑(3*branches C x) + d.δ)

def bill (d : Trial) (C x M : Nat) :=
  d.I + ((d.w : Int)+1)*d.II +
    (driftCost d.t (bound x) (parents x M) d.drift + sum d.blocks Block.cost) +
    (lowCount d C x M : Int) * d.δ

theorem inside {x p k : Nat} {t : Test} (hx : 128 ≤ x) (hp : p ≤ 2*x)
    (hk : support t x p k) : sunRule.Q p k ≤ bound x := by
  have hu := hk.1.2
  have h1 := Nat.mul_le_mul (Nat.le_of_lt hu) (Nat.le_of_lt hu)
  rw [show 4*4*k*(4*4*k) = 256*(k*k) by grind only,
      show 5*x*(5*x) = 25*(x*x) by grind only] at h1
  have h2 := Nat.mul_le_mul_right x hx
  rw [sun_eval,bound,Nat.mul_add,Nat.mul_one]
  omega

/-- Type I only requires a bound for the model relative to complete
period averages. The error for the actual polynomial is proved. -/
structure Comparisons (d : Trial) (x M : Nat) : Prop where
  large : 128 ≤ x
  z : 3 ≤ d.t.Z
  u : 1 ≤ d.t.U
  v : 1 ≤ d.V
  digits : d.t.Z < 2^d.w
  root : ∃ W E : Nat,
    (∀ p ∈ parents x M, Sun.Progression.variation (amplitude d.t x p) (2*x+1) ≤ W) ∧
    (∀ γ : Nat → Int, (∀ p, (γ p).natAbs ≤ 1) →
      Sun.Progression.RootBudget d.t (d.V*d.t.U) x (bound x) (parents x M)
        (restored d.F d.low d.drift d.blocks) γ E) ∧
    ((E + (d.V*d.t.U+1)*((2*x+d.V*d.t.U)*W) : Nat) : Int) ≤ d.I
  rectangles : ∀ γ : Nat → Int, (∀ p, (γ p).natAbs ≤ 1) →
    Bilinear d.V (d.V*d.t.Z) (bound x)
      (signed d.t x (parents x M) (restored d.F d.low d.drift d.blocks) γ) d.II

theorem Comparisons.full {d : Trial} {x M : Nat} (h : Comparisons d x M) :
    Inputs d.t x (bound x) d.V d.w (parents x M)
      (restored d.F d.low d.drift d.blocks) d.I d.II := by
  refine ⟨h.z,h.u,h.v,h.digits,?_,h.rectangles⟩
  obtain ⟨W,E,hw,he,hI⟩ := h.root
  intro γ hg ds hds ha
  have hn : (parents x M).Nodup := nodup_select (nodup_select List.nodup_range _) _
  have hp : ∀ p ∈ parents x M, p ≤ 2*x :=
    fun p hu => Nat.le_of_lt_succ (List.mem_range.mp (mem_select.mp (mem_select.mp hu).1).1)
  have hcov : ∀ p ∈ parents x M, ∀ k, support d.t x p k → sunRule.Q p k ≤ bound x :=
    fun p hu _ hk => inside h.large (hp p hu) hk
  exact Int.le_trans (Sun.Progression.linear hn hp hcov hw (fun p _ => hg p)
    (he γ hg) ds hds ha) hI

/-- Finite estimates at a single scale. The last field is a quantitative
bound on the combination of all error terms, including lowCount. -/
structure Tests (d : Trial) (C q x M : Nat) : Prop where
  positive : 0 < d.δ
  rough : 2 ≤ d.t.U
  determinant : 32*(x:Int) < 3*((d.t.U:Int)+1)^2
  small : d.v₁ ≤ d.t.U
  linear : 4*d.v₂ ≤ x
  compare : Comparisons d x M
  energies : ∀ b ∈ d.blocks, b.Control d.t (bound x) (parents x M) d.F
  estimate : (localSaving q x : Int) * bill d C x M ≤ (x:Int)*d.δ

def stage (d : Trial) (x M : Nat) : Stage where
  t := d.t
  V := d.V
  bits := d.w
  kernel := restored d.F d.low d.drift d.blocks
  lower := model d.t (bound x) d.low
  δ := d.δ
  I := d.I
  II := d.II
  loss := driftCost d.t (bound x) (parents x M) d.drift + sum d.blocks Block.cost


variable {d : Trial} {C q x M : Nat}

theorem Tests.debit (h : Tests d C q x M) {p : Nat} (hp : p ∈ parents x M) :
    charge d.t x p ≤ boxes d x p := by
  have h₁ := (mem_select.mp (mem_select.mp hp).1)
  have h₂ := List.mem_range.mp h₁.1
  have h₃ := h₁.2.2.1
  apply Sun.Determinant.charge_bound d.t (by omega) h₁.2.1 (by omega)
    h.rough _ h.small h.linear
  unfold Sun.Determinant.shift
  have := h.determinant
  omega

private theorem failed_mono (s : List Nat) (a b : Nat → Int) (L R : Int)
    (h : ∀ p ∈ s, b p ≤ a p) (hLR : L ≤ R) :
    Sun.Transfer.exceptions s a (fun _ => L) ≤ Sun.Transfer.exceptions s b (fun _ => R) := by
  unfold Sun.Transfer.exceptions
  rw [← tally_filter, ← tally_filter]
  exact tally_mono fun p hp hbad =>
    Int.lt_of_lt_of_le (Int.lt_of_le_of_lt (h p hp) hbad) hLR

theorem Tests.control (h : Tests d C q x M) (a : Data) (j : Nat)
    (hx : a.X j = x) (hy : 2*a.X (j+1) = bound x)
    (hp : a.plan.nodes j = parents x M) (hn : need a j ≤ 3*branches C x) :
    (stage d x M).Estimates a j ∧ (stage d x M).cost a j ≤ bill d C x M := by
  constructor
  · refine ⟨h.positive, ?_, ?_⟩
    · rw [hx,hy,hp]
      exact h.compare.full
    · rw [hy,hp]
      exact tail_loss d.low d.drift h.energies
  · unfold Stage.cost bill
    rw [hp,hx]
    apply Int.add_le_add_left
    apply Int.mul_le_mul_of_nonneg_right _ (Int.le_of_lt h.positive)
    apply Int.ofNat_le.mpr
    unfold Sun.Compare.poor lowCount
    apply failed_mono
    · intro p hp'
      have hh := h.debit hp'
      change model d.t (bound x) d.low p - boxes d x p ≤
        model d.t (bound x) d.low p - charge d.t x p
      omega
    · exact Int.add_le_add (Int.mul_le_mul_of_nonneg_left
        (Int.ofNat_le.mpr hn) (Int.natCast_nonneg d.t.den)) (Int.le_refl _)


/-- The pure arithmetic hypothesis, quantified independently at each
integer scale. There is no unproved declaration of this proposition.
It is the open premise of `linked_from_local_tests`. -/
def LocalTests : Prop :=
  ∃ (C q N : Nat) (moduli : Nat → Nat), 0 < C ∧ Bridge.Conductors moduli ∧
    ∀ y ≥ N, ∃ d : Trial, Tests d C q y (moduli y)

theorem Tests.payment (h : Tests d C q x M) {m j : Nat} (a : Data)
    (hx : a.X j = x) (hy : 2*a.X (j+1) = bound x)
    (hp : a.plan.nodes j = parents x M) (hn : need a j ≤ 3*branches C x)
    (hs : 4 * saving m j ≤ localSaving q x) :
    ((4*saving m j : Nat) : Int)*(stage d x M).cost a j ≤ (x:Int)*(stage d x M).δ := by
  have hc := (h.control a j hx hy hp hn).2
  change _ ≤ (x:Int)*d.δ
  by_cases hn' : 0 ≤ bill d C x M
  · exact Int.le_trans (Int.mul_le_mul_of_nonneg_left hc (Int.natCast_nonneg _))
      (Int.le_trans (Int.mul_le_mul_of_nonneg_right (Int.ofNat_le.mpr hs) hn') h.estimate)
  · apply Int.le_trans _ (Int.mul_nonneg (Int.natCast_nonneg x) (Int.le_of_lt h.positive))
    have hm := Int.mul_le_mul_of_nonneg_left
      (Int.le_trans hc (show bill d C x M ≤ 0 by omega)) (Int.natCast_nonneg (4*saving m j))
    simpa using hm

private theorem fits_one : ∀ r ∈ [sunRule], r.b ≤ 1 := by
  intro r hr
  obtain rfl := List.mem_singleton.mp hr
  exact Nat.le_refl _

private theorem output_bound (n j : Nat) :
    2*X 4 n (j+1) = bound (X 4 n j) := by
  unfold bound
  rw [← X_succ]
  have h : 4*4 = 16 := by decide
  rw [h, Nat.mul_div_cancel_left _ (by decide : 0 < 16)]


/-- A sufficient condition for infinitely many linked Sun rows at every
sufficiently large starting scale 16n. This route requires no separate
supply, cardinality or compatibility hypotheses on the graph. -/
theorem linked_from_local_tests (h : LocalTests) :
    ∃ N, ∀ n ≥ N, Bridge.LinkedRows n := by
  obtain ⟨C,q,N,M,hc,hm,ht⟩ := h
  obtain ⟨N₁,h₁⟩ := hm.control [sunRule] C 0
  obtain ⟨N₂,h₂⟩ := eventual_saving q 1
  refine ⟨N + N₁ + N₂ + cutoff [sunRule] C + 2, ?_⟩
  intro n hn
  let x := X 4 n
  let ms := fun j => M (x j)
  let a := sunData x ms (fun j => Z (ms j)) (fun j => branches C (x j))
  have big (j) : n ≤ x j := Nat.le_trans (Nat.le_mul_of_pos_left _
    (by decide : 0 < 4*4)) (X_ge 4 n j)
  have ho j : 0 < ms j ∧ ms j ≤ x j ∧
      (ms j = 1 ∨ Obstruction.Squarefree (ms j) ∧
        Conductor.threshold [sunRule] (Bridge.scaleLoss C 0 (x j)) ≤ ms j) :=
    h₁ (x j) (by have := big j; omega)
  have hs : a.Scale (index (16*n)) (factor C (16*n)) :=
    sun_scale hc (by omega) (fun _ => Z_pos _) (fun j => Z_lower (ho j).1)
  have hi : bits (a.X 0) ≤ 2^index (16*n) := by
    change bits (X 4 n 0) ≤ _
    rw [X_zero]
    exact index_bound _
  have hline : 8*bits (a.X 0)*linearCost a.rules (a.M 0) (a.Z 0) (2*a.X 0) ≤ a.X 0 := by
    obtain ⟨h0,h1,h2⟩ := ho 0
    have hl := (Conductor.costs [sunRule] (Bridge.loss_pos C 0 (x 0)) (Z_pos _)
      (Z_lower h0) (Z_upper _) (Nat.le_trans h1
        (Nat.le_mul_of_pos_right _ (Nat.lt_of_lt_of_le h0 h1))) h2).1
    rw [Nat.mul_comm]
    apply Nat.le_trans (Nat.mul_le_mul_left _ (Bridge.loss_log C 0 (x 0)).2)
    exact (Nat.le_div_iff_mul_le (Bridge.loss_pos C 0 _)).mp hl
  have hneed (j) : need a j ≤ 3*branches C (x j) := by
    obtain ⟨h0,h1,h2⟩ := ho (j+1)
    have hxy : x j ≤ x (j+1) ∧ x (j+1) ≤ x j*x j :=
      Bridge.next_scale (.inr rfl) (by omega : 2 ≤ n) j
    have hu := (Conductor.costs [sunRule] (Bridge.loss_pos C 0 (x (j+1))) (Z_pos _)
      (Z_lower h0) (Z_upper _) (Nat.le_trans h1 hxy.2) h2).2
    have hv := Nat.div_le_div_left (Bridge.loss_branch C 0 hxy.1)
      (Nat.mul_pos (Nat.mul_pos hc (bits_pos _)) (bits_pos _)) (a := x j)
    have hb : quadraticCost [sunRule] (ms (j+1)) (Z (ms (j+1))) (2*x j)
        ≤ branches C (x j) := Nat.le_trans hu (Nat.le_trans hv (Nat.le_succ _))
    change 2*branches C (x j) +
        quadraticCost [sunRule] (ms (j+1)) (Z (ms (j+1))) (2*x j) ≤ _
    omega
  have he (j) : ∃ d, Tests d C q (x j) (ms j) := ht (x j) (by have := big j; omega)
  let D (j) := Classical.choose (he j)
  have good j : Tests (D j) C q (x j) (ms j) := Classical.choose_spec (he j)
  have sub (j) : 4*saving (index (16*n)) j ≤ localSaving q (x j) := by
    have H := h₂ (x j) (by have := big j; omega)
    rw [Nat.mul_one] at H
    exact Nat.le_trans (Nat.mul_le_mul_left 4
      (Bridge.envelope (t := 4) (.inr rfl) (by omega : 2 ≤ n) j)) H
  exact linked_from_forms (X := x) (M := ms) (Z := fun j => Z (ms j))
    (b := fun j => branches C (x j)) hs (fun j => stage (D j) (x j) (ms j))
    (fun j => ((good j).control a j rfl (output_bound n j) rfl (hneed j)).1)
    (fun j => (good j).payment a rfl (output_bound n j) rfl (hneed j) (sub j))
    (a.population_bound hs hi hline)

end
end Sun.Chain.Analytic
