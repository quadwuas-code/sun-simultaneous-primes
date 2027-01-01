import Sun.Conductor
import Sun.Scales

/-!
# A single-scale reduction with the actual quadratic polynomial

The shifts in the input range over an interval of integers. There are no
pruning sets, winning strategies, or compatibility conditions between
different scales in the input. The exceptional conductor is free to vary.

The remaining prime count is a mathematical premise of an implication.
It is not proved by this module.
-/

namespace Sun.Chain.Bridge
open Plan Plan.Data Scales
open Classical
noncomputable section

/-- Shift test with arguments y (scale), b, u, k in the polynomial k² + bk + u. -/
abbrev Filter := Nat → Nat → Nat → Nat → Prop

def allOffsets : Filter := fun _ _ _ _ => True
def linked : Filter := fun y b u k =>
  b = 1 → y ≤ u → u ≤ 2*y → Prime u → ¬ Prime (u-k-1) ∧ ¬ Prime (u-k)

def witnesses (f : Filter) (t y b u : Nat) :=
  select (List.range (2*y+1)) fun k =>
    window t y k ∧ f y b u k ∧ Prime (k*k + b*k + u)

/-- Single-scale failure, with the exceptional conductor removed. -/
def bad (f : Filter) (t C y M b u : Nat) : Prop :=
  y ≤ 2*u ∧ (b = 1 → u%2 = 1) ∧
  ¬ Obstruction.blocked M ((4 : Int)^b * u - b) ∧
  (witnesses f t y b u).length < 3 * branches C y

def badCount (f : Filter) (t C B y M b : Nat) :=
  tally (List.range (B*y + 1)) (bad f t C y M b)

def admissible (r : Rule) : Prop :=
  r.b ≤ 1 ∧ (r.b = 1 → ((r.a : Int) + r.c) % 2 = 1)

def shift (r : Rule) (p : Nat) := ((r.a*p : Nat) + r.c : Int).toNat

theorem shift_range {r : Rule} {p y : Nat} (hp : y ≤ p ∧ p ≤ 2*y)
    (hx : 256*(2*r.a+2+r.c.natAbs) ≤ y) :
    (shift r p : Int) = (r.a:Int)*p + r.c ∧
    y ≤ 2*shift r p ∧ shift r p ≤ (2*r.a + 1)*y := by
  have hlow := Nat.le_mul_of_pos_left p r.a_pos
  have hu := Nat.mul_le_mul_left r.a hp.2
  rw [show r.a * (2 * y) = 2*r.a*y by ac_rfl] at hu
  unfold shift
  rw [Nat.add_mul, Nat.one_mul, Int.natCast_mul]
  omega

theorem shift_parity {r : Rule} {p : Nat} (hp : Prime p) (hl : 2 < p)
    (ha : admissible r) (hs : (shift r p : Int) = (r.a:Int)*p + r.c)
    (hb : r.b = 1) : shift r p % 2 = 1 := by
  have hn : ¬ 2 ∣ p := fun h => by have := hp.2 2 h; omega
  have he : (p : Int) = 1 + 2 * ((p/2 : Nat) : Int) := by omega
  have h := ha.2 hb
  rw [he, Int.mul_add, Int.mul_one, Int.mul_left_comm] at hs
  omega

theorem shift_eq {r : Rule} {p : Nat}
    (hs : (shift r p : Int) = (r.a:Int)*p + r.c) (k : Nat) :
    r.Q p k = k*k + r.b*k + shift r p := by
  unfold Rule.Q Rule.base
  rw [Int.natCast_add, Int.natCast_mul r.a, Int.add_assoc, ← hs, ← Int.natCast_add]
  exact Int.toNat_natCast _


/-- Sufficient upper bound on the affine shifts and number of rules. -/
def Fits (rs : List Rule) (B : Nat) : Prop :=
  rs.length ≤ B ∧ ∀ r ∈ rs, admissible r ∧ 2*r.a + 1 ≤ B

theorem hits_le_raw {y t p : Nat} {r : Rule} (f : Filter) (test : Nat → Prop)
    (hs : (shift r p : Int) = (r.a:Int)*p + r.c)
    (pass : ∀ k, f y r.b (shift r p) k → test k) :
    (witnesses f t y r.b (shift r p)).length ≤ (raw t y p r test).length := by
  unfold witnesses raw select
  rw [← tally_filter, ← tally_filter]
  exact tally_mono fun k _ h => ⟨h.1, pass k h.2.1, by rw [shift_eq hs]; exact h.2.2⟩

/-- An estimate per ordinary integer shift. The loss in this transfer is
one copy of the one-variable exceptional set per rule. -/
theorem shift_count (a : Data) {B C j : Nat} (f : Filter)
    (hf : Fits a.rules B) (hl : ∀ r ∈ a.rules, 256*(2*r.a+2+r.c.natAbs) ≤ a.X j)
    (hb : a.b j = branches C (a.X j))
    (hq : quadraticCost a.rules (a.M (j+1)) (a.Z (j+1)) (2*a.X j) ≤ a.b j)
    (pass : ∀ p, a.X j ≤ p → p ≤ 2*a.X j → Prime p → ∀ r ∈ a.rules,
      ∀ k, f (a.X j) r.b (shift r p) k → a.test j p r k) :
    a.failures j ≤ total a.rules (fun r => badCount f a.t C B (a.X j) (a.M j) r.b) := by
  let badR := fun (r : Rule) (p : Nat) =>
    bad f a.t C (a.X j) (a.M j) r.b (shift r p)
  let nodes := a.plan.nodes j
  have early (p : Nat) (hp : p ∈ nodes) (r : Rule) (hr : r ∈ a.rules) :=
    shift_range (a.plan.node_spec hp).1 (hl r hr)
  have cover : ∀ p ∈ nodes, a.shortfall j p → ∃ r ∈ a.rules, badR r p := by
    intro p hp hbad
    obtain ⟨r,hr,ht⟩ := hbad
    obtain ⟨hs,hlo,_⟩ := early p hp r hr
    obtain ⟨hx,hpr,hno⟩ := a.plan.node_spec hp
    have hx' : a.X j ≤ p ∧ p ≤ 2*a.X j := hx
    have hy := hl r hr
    have hh := hits_le_raw (t := a.t) (y := a.X j) f (a.test j p r) hs
      (pass p hx'.1 hx'.2 hpr r hr)
    refine ⟨r, hr, hlo, shift_parity hpr (by omega) (hf.2 r hr).1 hs, ?_, ?_⟩
    · intro h
      apply hno
      refine ⟨r, hr, ?_⟩
      rw [Rule.shift, ← hs]
      exact h
    · omega
  apply Nat.le_trans (tally_cover nodes a.rules _ badR cover)
  apply total_mono
  intro r hr
  have ht : ∀ p ∈ nodes, shift r p ∈ List.range (B*a.X j + 1) := by
    intro p hp
    exact List.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_trans (early p hp r hr).2.2
      (Nat.mul_le_mul_right _ (hf.2 r hr).2)))
  have hi : ∀ u ∈ List.range (B*a.X j + 1), tally nodes (fun p => shift r p = u) ≤ 1 := by
    intro u _
    apply tally_singleton_bound (a.plan.nodes_nodup j)
    intro p hp he q hq he'
    have hpq := (early p hp r hr).1
    have hqq := (early q hq r hr).1
    rw [he] at hpq
    rw [he'] at hqq
    have heq : (r.a:Int)*p = (r.a:Int)*q := by omega
    have := Int.eq_of_mul_eq_mul_left (show (r.a:Int) ≠ 0 by have := r.a_pos; omega) heq
    omega
  have hu := tally_preimage nodes _ (shift r) (bad f a.t C (a.X j) (a.M j) r.b) 1 ht hi
  rw [Nat.one_mul] at hu
  exact hu


/-- In binary digits this is exp(O((log log y)^2)). In particular it is
smaller than exp(c (log y)^(1/10)) for each fixed positive c eventually. -/
def size (y : Nat) := 2^((3*bits (bits y))^2)

def scaleLoss (C A y : Nat) := (C+8)*(bits y)^(A+2)

theorem loss_pos (C A y : Nat) : 0 < scaleLoss C A y :=
  Nat.mul_pos (by omega) (Nat.pow_pos (bits_pos _))

theorem loss_log (C A y : Nat) :
    (bits y)^A ≤ scaleLoss C A y ∧ 8*bits y ≤ scaleLoss C A y := by
  unfold scaleLoss
  have h := bits_pos y
  constructor
  · exact Nat.le_trans (Nat.pow_le_pow_right h (Nat.le_add_right A 2))
      (Nat.le_mul_of_pos_left _ (by omega))
  · exact Nat.mul_le_mul (by omega) (Nat.le_pow (by omega))

theorem loss_branch {x y : Nat} (C A : Nat) (h : x ≤ y) :
    C*bits x*bits (bits x) ≤ scaleLoss C A y := by
  have hl := bits_mono h
  have hu := Nat.le_trans (bits_le (bits_pos x)) hl
  rw [Nat.mul_assoc]
  unfold scaleLoss
  apply Nat.mul_le_mul (by omega)
  apply Nat.le_trans (Nat.mul_le_mul hl hu)
  rw [← Nat.pow_two]
  exact Nat.pow_le_pow_right (bits_pos _) (by omega)

/-- This assumption involves only one scale y, one conductor M, and
counts of primes k²+bk+u in ordinary intervals. It contains no condition
about primeness of future successors. -/
structure Supply (rs : List Rule) (f : Filter) (t C B A y M : Nat) : Prop where
  pos : 0 < M
  upper : M ≤ y
  lower : M = 1 ∨ Obstruction.Squarefree M ∧
    Conductor.threshold rs (scaleLoss C A y) ≤ M
  estimate : ∀ r ∈ rs,
    4 * size y * B * badCount f t C B y M r.b ≤ y

theorem Supply.line {rs f t C B A y M} (h : Supply rs f t C B A y M) :
    linearCost rs M (Z M) (2*y) ≤ y / scaleLoss C A y := by
  have hy := Nat.lt_of_lt_of_le h.pos h.upper
  exact (Conductor.costs rs (loss_pos C A y) (Z_pos _) (Z_lower h.pos) (Z_upper _)
    (Nat.le_trans h.upper (Nat.le_mul_of_pos_right _ hy)) h.lower).1

theorem Supply.child {rs f t C B A y M} (h : Supply rs f t C B A y M)
    {x : Nat} (hc : 0 < C) (hxy : x ≤ y) (hy : y ≤ x*x) :
    quadraticCost rs M (Z M) (2*x) ≤ branches C x := by
  have hu := (Conductor.costs rs (loss_pos C A y) (Z_pos _) (Z_lower h.pos) (Z_upper _)
     (Nat.le_trans h.upper hy) h.lower).2
  refine Nat.le_trans hu (Nat.le_trans ?_ (Nat.le_succ _))
  exact Nat.div_le_div_left (loss_branch C A hxy)
    (Nat.mul_pos (Nat.mul_pos hc (bits_pos _)) (bits_pos _))

theorem envelope {t n : Nat} (ht : t=1 ∨ t=4) (hn : 2 ≤ n) (j : Nat) :
    saving (index (t*t*n)) j ≤ size (X t n j) := by
  have hp : 0 < t := by omega
  have hbig := Nat.le_trans (Nat.pow_le_pow_left hn (2^j)) (X_lower hp n j)
  have hpos := Nat.lt_of_lt_of_le (Nat.pow_pos (by decide : 0<2)) hbig
  have h1 := (Nat.le_log2 (Nat.ne_of_gt hpos)).mpr hbig
  have h2 : 2^j ≤ bits (X t n j) := Nat.le_trans h1 (Nat.le_succ _)
  have h3 := (Nat.le_log2 (Nat.ne_of_gt (bits_pos (X t n j)))).mpr h2
  have hb := bits_mono (bits_mono (X_ge t n j))
  unfold saving size
  apply Nat.pow_le_pow_right (by decide)
  apply Nat.pow_le_pow_left
  have hj : j ≤ bits (bits (X t n j)) := Nat.le_trans h3 (Nat.le_succ _)
  unfold index
  omega

theorem next_scale {t n : Nat} (ht : t=1 ∨ t=4) (hn : 2 ≤ n) (j : Nat) :
    X t n j ≤ X t n (j+1) ∧ X t n (j+1) ≤ X t n j*X t n j := by
  constructor
  · unfold Scales.X
    apply Nat.mul_le_mul_left
    exact Nat.pow_le_pow_right (by omega)
      (Nat.pow_le_pow_right (by decide) (Nat.le_succ _))
  · rw [← X_succ]
    exact Nat.le_mul_of_pos_left _ (Nat.mul_pos (by omega) (by omega))


/-- Transfer to one level, using no cancellation between different rules. -/
theorem budget_one (a : Data) {j m W C B A : Nat} (f : Filter)
    (hf : Fits a.rules B) (hs : a.Scale m W)
    (hc : 0 < C) (henv : saving m j ≤ size (a.X j))
    (hsc : a.X j ≤ a.X (j+1) ∧ a.X (j+1) ≤ a.X j * a.X j)
    (hb : a.b j = branches C (a.X j)) (hz : a.Z (j+1) = Z (a.M (j+1)))
    (h : Supply a.rules f a.t C B A (a.X j) (a.M j))
    (hnext : Supply a.rules f a.t C B A (a.X (j+1)) (a.M (j+1)))
    (pass : ∀ p, a.X j ≤ p → p ≤ 2*a.X j → Prime p → ∀ r ∈ a.rules,
      ∀ k, f (a.X j) r.b (shift r p) k → a.test j p r k) :
    4 * saving m j * a.failures j ≤ a.X j := by
  have hcost := hnext.child hc hsc.1 hsc.2
  rw [← hz, ← hb] at hcost
  have hl := shift_count a f hf (hs.large j) hb hcost pass
  apply Nat.le_trans (Nat.mul_le_mul (Nat.mul_le_mul_left 4 henv) hl)
  let U := a.X j / B
  by_cases hB : B = 0
  · have len := hf.1
    have hr : a.rules = [] := List.length_eq_zero_iff.mp (by omega)
    rw [hr, total_nil, Nat.mul_zero]
    exact Nat.zero_le _
  rw [← total_scale]
  have hU : total a.rules (fun _ => U) ≤ a.X j := by
    rw [total_const, Nat.mul_comm]
    exact Nat.le_trans (Nat.mul_le_mul_left _ hf.1) (Nat.div_mul_le_self _ _)
  apply Nat.le_trans _ hU
  apply total_mono
  intro r hr
  apply (Nat.le_div_iff_mul_le (by omega : 0 < B)).mpr
  rw [Nat.mul_right_comm]
  exact h.estimate r hr

end
end Sun.Chain.Bridge
