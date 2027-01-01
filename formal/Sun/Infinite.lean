import Sun.Bridge
import Sun.Population

/-!
# From an ordinary one-variable estimate to infinite prime paths

The external input is stated using a count of actual shifts on one interval.
In particular no assumption of nonempty starting sets, aggregate bounds for
trees, or estimates on successors already known to be usable is needed.
-/

namespace Sun.Chain.Bridge
open Scales Plan Plan.Data
open Classical
noncomputable section

/-- The ordinary shift count. The condition on B keeps all affine shifts
inside the interval of summation. The conductor `M y` depends on y alone.
It must work simultaneously for all logarithmic exponents. -/
def SingleScale (rs : List Rule) (f : Filter) (t C B : Nat) (M : Nat → Nat) : Prop :=
  ∀ A : Nat, ∃ N : Nat, ∀ y ≥ N, Supply rs f t C B A y (M y)

/-- The input for linked representations is just the b=1 count, with
both easy offsets excluded when the shift is a prime. -/
def LinkedInput : Prop := ∃ C, 0 < C ∧ ∃ M, SingleScale [sunRule] linked 4 C 3 M

def levels (rs : List Rule) (t n C : Nat) (M : Nat → Nat)
    (test : Nat → Nat → Rule → Nat → Prop) : Data :=
  graph rs t n C (fun j => M (X t n j)) test

def noTest : Nat → Nat → Rule → Nat → Prop := fun _ _ _ _ => True
def sunTest : Nat → Nat → Rule → Nat → Prop :=
  fun _ p _ k => ¬ Prime (p-k-1) ∧ ¬ Prime (p-k)

variable {rs : List Rule} {f : Filter} {t C B n : Nat} {M : Nat → Nat}
  {test : Nat → Nat → Rule → Nat → Prop}

structure Setup (rs : List Rule) (f : Filter) (t n C B : Nat)
    (M : Nat → Nat) (test : Nat → Nat → Rule → Nat → Prop) : Prop where
  normal : t = 1 ∨ t = 4
  fits : Fits rs B
  pos : 0 < C
  start : cutoff rs C ≤ t*t*n
  useShift : ∀ j p, X t n j ≤ p → p ≤ 2*X t n j → Prime p → ∀ r ∈ rs,
    ∀ k, f (X t n j) r.b (shift r p) k → test j p r k
  input : ∀ y ≥ t*t*n, Supply rs f t C B 0 y (M y)

theorem Setup.nlarge (d : Setup rs f t n C B M test) : 2 ≤ n := by
  have h := Nat.le_trans (cutoff_ge rs C) d.start
  rcases d.normal with rfl | rfl <;> omega

theorem Setup.at_level (d : Setup rs f t n C B M test) (j : Nat) :
    Supply rs f t C B 0 (X t n j) (M (X t n j)) :=
  d.input _ (X_ge t n j)

theorem Setup.scale_data (d : Setup rs f t n C B M test) :
    (levels rs t n C M test).Scale (index (t*t*n)) (factor C (t*t*n)) :=
  graph_scale d.normal d.pos d.start (fun r hr => (d.fits.2 r hr).1.1)
    (fun j => (d.at_level j).pos)

theorem Setup.failure_bound (d : Setup rs f t n C B M test) (j : Nat) :
    4 * saving (index (t*t*n)) j * (levels rs t n C M test).failures j ≤ X t n j :=
  budget_one _ f d.fits d.scale_data d.pos (Bridge.envelope d.normal d.nlarge j)
    (next_scale d.normal d.nlarge j) rfl rfl (d.at_level j) (d.at_level (j+1)) (d.useShift j)

theorem Setup.loss (d : Setup rs f t n C B M test) (j : Nat) :
    8*bits (X t n j) * linearCost rs (M (X t n j)) (Z (M (X t n j))) (2*X t n j)
      ≤ X t n j := by
  have hl := (d.at_level j).line
  rw [Nat.mul_comm]
  apply Nat.le_trans (Nat.mul_le_mul_left _ (loss_log C 0 (X t n j)).2)
  exact (Nat.le_div_iff_mul_le (loss_pos C 0 _)).mp hl

theorem Setup.initlog (_d : Setup rs f t n C B M test) :
    bits ((levels rs t n C M test).X 0) ≤ 2^index (t*t*n) := by
  change bits (X t n 0) ≤ _
  rw [X_zero]
  exact index_bound _


/-- The size of the starting prime population now follows internally,
at every level and for both normalizations. -/
theorem Setup.inhabited (d : Setup rs f t n C B M test) (j : Nat) :
    ∃ p, (levels rs t n C M test).plan.Good j p := by
  let a := levels rs t n C M test
  have hpop := a.population_bound_at d.scale_data d.initlog j (d.loss j)
  exact a.plan.exists_good (a.supplied d.scale_data)
    (a.budget d.scale_data d.failure_bound) (a.many_nodes d.scale_data j hpop)


theorem Setup.missing (d : Setup rs f t n C B M test)
    {A N : Nat} (ha : ∀ y ≥ N, Supply rs f t C B A y (M y)) (j : Nat) :
    let g := (levels rs t n C M test).plan
    let y := X t n j
    (bits y)^A * tally (g.population j) (fun p => ¬g.Good j p) ≤
      (1 + 2^(A*A) + 3*(bits N)^A)*y := by
  intro g y
  have hy : 0 < y := Nat.lt_of_lt_of_le (by decide : 0 < 65536)
    (Nat.le_trans (cutoff_ge rs C) (Nat.le_trans d.start (X_ge t n j)))
  rw [Nat.add_mul, Nat.add_mul, Nat.one_mul]
  by_cases h : N ≤ y
  · have hu := missing_uniform (M := fun j => M (X t n j)) (test := test)
      d.normal d.pos d.start (fun r hr => (d.fits.2 r hr).1.1)
      (fun j => (d.at_level j).pos) d.failure_bound A j
    apply Nat.le_trans (Nat.mul_le_mul_left _ hu)
    rw [Nat.mul_add]
    apply Nat.le_trans _ (Nat.le_add_right _ _)
    apply Nat.add_le_add
    · apply Nat.le_trans (Nat.mul_le_mul_right _ (loss_log C A y).1)
      rw [Nat.mul_comm]
      exact (Nat.le_div_iff_mul_le (loss_pos C A y)).mp (ha y h).line
    · exact Nat.mul_div_le _ _
  · have hco : tally (g.population j) (fun p => ¬g.Good j p) ≤ 2*y+1 := by
      apply Nat.le_trans (Plan.tally_length _ _)
      unfold Plan.population select
      apply Nat.le_trans (List.length_filter_le _ _)
      rw [List.length_range]
      exact Nat.le_refl _
    apply Nat.le_trans _ (Nat.le_add_left _ _)
    rw [show 3 * (bits N)^A*y = (bits N)^A * (3*y) by ac_rfl]
    exact Nat.mul_le_mul (Nat.pow_le_pow_left (bits_mono (by omega)) _) (by omega)


/-- Conclusion phrased in terms of actual primes. Uniformity is simultaneous
in the depth and initial integer n. The loss constant may depend on A.
The same sets of primes work for all A and all strategies. -/
def InfiniteMenu (rs : List Rule) (t C : Nat) (M : Nat → Nat)
    (test : Nat → Nat → Rule → Nat → Prop) : Prop :=
  ∃ N : Nat, ∃ constant : Nat → Nat, ∀ n ≥ N,
    let g := (levels rs t n C M test).plan
    (∀ j, ∃ p, g.Good j p) ∧
    (∀ A j, (bits (X t n j))^A * tally (g.population j) (fun p => ¬g.Good j p)
      ≤ constant A * X t n j) ∧
    (∀ j p, g.Good j p → Prime p ∧ X t n j ≤ p ∧ p ≤ 2*X t n j ∧
      ∀ r ∈ rs, ∃ ks : List Nat, ks.Nodup ∧ (ks.map (r.Q p)).Nodup ∧
        X t n j < C * bits (X t n j) * bits (bits (X t n j)) * ks.length ∧
        p < 2*C * bits p * bits (bits p) * ks.length ∧
        ∀ k ∈ ks, window t (X t n j) k ∧ test j p r k ∧ Prime (r.Q p k) ∧
          (r.Q p k : Int) = (k : Int)^2 + (r.b : Int)*k + (r.a : Int)*p + r.c ∧
          g.Good (j+1) (r.Q p k)) ∧
    (∀ p₀, g.Good 0 p₀ → ∀ s : g.Strategy,
      ∃ (p k : Nat → Nat) (hist : Nat → Plan.History),
        p 0 = p₀ ∧ hist 0 = [] ∧ ∀ j, g.Play s p k hist j)

/-- Single-scale estimates imply simultaneous infinite branching. The
numerical parameters, the initial population and both congruence costs
are consequences rather than extra premises. -/
theorem single_to_infinite (ht : t = 1 ∨ t = 4) (hf : Fits rs B)
    (hc : 0 < C) (s : SingleScale rs f t C B M)
    (hp : ∀ j y p, y ≤ p → p ≤ 2*y → Prime p → ∀ r ∈ rs, ∀ k, f y r.b (shift r p) k → test j p r k) :
    InfiniteMenu rs t C M test := by
  let N := fun A => Classical.choose (s A)
  have hu (A : Nat) : ∀ y ≥ N A, Supply rs f t C B A y (M y) :=
    Classical.choose_spec (s A)
  refine ⟨max (cutoff rs C) (N 0), fun A => 1 + 2^(A*A) + 3*(bits (N A))^A, ?_⟩
  intro n hn g
  have hy : n ≤ t*t*n := Nat.le_mul_of_pos_left _ (Nat.mul_pos (by omega) (by omega))
  have d : Setup rs f t n C B M test :=
    ⟨ht,hf,hc, Nat.le_trans (Nat.le_max_left _ _) (Nat.le_trans hn hy),
     fun j p => hp j _ p,
     fun y h => hu 0 y (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_trans hn (Nat.le_trans hy h)))⟩
  refine ⟨d.inhabited, fun A => d.missing (hu A), ?_, fun _ h s' => g.adaptive s' h⟩
  intro j p hg
  have q := g.node_spec hg.1
  exact ⟨q.2.1,q.1.1,q.1.2, fun r hr => retained hc hg hr⟩


theorem generic_menu (hf : Fits rs B) (hc : 0 < C)
    (s : SingleScale rs allOffsets 1 C B M) : InfiniteMenu rs 1 C M noTest :=
  single_to_infinite (.inl rfl) hf hc s (fun _ _ _ _ _ _ _ _ _ _ => True.intro)

theorem sun_fits : Fits [sunRule] 3 := by
  refine ⟨by decide, ?_⟩
  intro r hr
  obtain rfl := List.mem_singleton.mp hr
  exact ⟨⟨by decide, fun _ => by decide⟩, by decide⟩

theorem sun_pass (j y p : Nat) (hy : y ≤ p) (hu : p ≤ 2*y) (hp : Prime p) (r : Rule) (hr : r ∈ [sunRule])
    (k : Nat) (h : linked y r.b (shift r p) k) : sunTest j p r k := by
  obtain rfl := List.mem_singleton.mp hr
  have he : shift sunRule p = p := by simp [shift,sunRule]
  rw [he] at h
  exact h rfl hy hu hp

/-- A sequence of nontrivial linked representations at the specified
square-growth scales. This proposition contains no model or auxiliary
exceptional-set objects. -/
def LinkedRows (n : Nat) : Prop :=
  ∃ row u : Nat → Nat, ∀ j,
    2 ≤ u j ∧ u j < row j ∧ Composite (row j) ∧ Composite (row j + 1) ∧
    Prime (row j + u j) ∧ Prime (row j + (u j)^2) ∧
    row j + (u j)^2 = row (j+1) + u (j+1) ∧
    X 4 n j ≤ row j + u j ∧ row j + u j ≤ 2*X 4 n j ∧
    21*X 4 n j < 80*(u j-1) ∧ 16*(u j-1) < 5*X 4 n j

theorem Setup.links (d : Setup [sunRule] linked 4 n C 3 M sunTest) :
    LinkedRows n := by
  let a := levels [sunRule] 4 n C M sunTest
  have hpop := a.population_bound d.scale_data d.initlog (d.loss 0)
  exact linked_from_counts (X := X 4 n) (M := fun j => M (X 4 n j))
    (Z := fun j => Z (M (X 4 n j))) (b := fun j => branches C (X 4 n j))
    d.scale_data d.failure_bound hpop

theorem linked_chains (s : LinkedInput) :
    (∃ N, ∀ n ≥ N, LinkedRows n) ∧
    ∃ C M, 0 < C ∧ InfiniteMenu [sunRule] 4 C M sunTest := by
  obtain ⟨C,hc,M,h⟩ := s
  refine ⟨?_, C, M, hc, single_to_infinite (.inr rfl) sun_fits hc h sun_pass⟩
  obtain ⟨N,hN⟩ := h 0
  refine ⟨max (cutoff [sunRule] C) N, ?_⟩
  intro n hn
  have hcut := Nat.le_trans (Nat.le_max_left _ _) hn
  have hst := Nat.le_trans (Nat.le_max_right _ _) hn
  have d : Setup [sunRule] linked 4 n C 3 M sunTest :=
    ⟨.inr rfl, sun_fits, hc, by omega, fun j p => sun_pass j _ p,
      fun y hy => hN y (by omega)⟩
  exact d.links

end
end Sun.Chain.Bridge
