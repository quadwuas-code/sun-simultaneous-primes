import Sun.Chain

/-!
# Explicit integer scales for quadratic prime chains

For normalization 1/t and starting scale t²n, the j-th scale is
t² n^(2^j). The retained branching threshold is one more than the
integer part of X / (C·bits(X)·bits(bits(X))), for any fixed C > 0.
Here bits counts binary digits, with bits(0) set to 1. All bounds are
uniform over the infinite sequence. No estimate for prime values is
used in constructing these parameters.
-/

namespace Sun.Chain.Scales

open Plan Plan.Data

def X (t n j : Nat) := t*t*n^(2^j)

theorem X_zero (t n : Nat) : X t n 0 = t*t*n := by simp [X]

theorem X_ge (t n j : Nat) : t*t*n ≤ X t n j :=
  Nat.mul_le_mul_left _ (Nat.le_pow (Nat.pow_pos (by decide)))

theorem X_succ (t n j : Nat) : t*t*X t n (j+1) = X t n j * X t n j := by
  unfold X
  rw [Nat.pow_succ 2 j, Nat.pow_mul, Nat.pow_two]
  ac_rfl

theorem X_upper (t n j : Nat) : X t n j ≤ (t*t*n)^(2^j) := by
  rw [Nat.mul_pow]
  exact Nat.mul_le_mul_right _ (Nat.le_pow (Nat.pow_pos (by decide)))

theorem X_lower {t : Nat} (ht : 0 < t) (n j : Nat) : n^(2^j) ≤ X t n j :=
  Nat.le_mul_of_pos_left _ (Nat.mul_pos ht ht)

/-- A power of two within a factor two of the fourth root. -/
def Z (m : Nat) := 2^(m.log2/4)

theorem Z_pos (m : Nat) : 0 < Z m := Nat.pow_pos (by decide)

theorem Z_lower {m : Nat} (hm : 0 < m) : Z m * Z m * (Z m * Z m) ≤ m := by
  apply Nat.le_trans _ (Nat.log2_self_le (Nat.ne_of_gt hm))
  unfold Z
  rw [← Nat.pow_add, ← Nat.pow_add]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem Z_upper (m : Nat) : m < (2 * Z m)^4 := by
  rcases Nat.eq_zero_or_pos m with he | hp
  · exact he ▸ Nat.pow_pos (Nat.mul_pos (by decide) (Z_pos 0))
  · unfold Z
    rw [← Nat.pow_succ', ← Nat.pow_mul]
    exact (Nat.log2_lt (Nat.ne_of_gt hp)).mp (by omega)

def bits (x : Nat) := x.log2 + 1

theorem bits_pos (x : Nat) : 0 < bits x := Nat.succ_pos _

theorem bits_bound (x : Nat) : x < 2^bits x := by
  rcases Nat.eq_zero_or_pos x with rfl | hp
  · exact Nat.pow_pos (by decide)
  · exact (Nat.log2_lt (Nat.ne_of_gt hp)).mp (Nat.lt_succ_self _)

theorem bits_mono {x y : Nat} (h : x ≤ y) : bits x ≤ bits y := by
  rcases Nat.eq_zero_or_pos x with rfl | hp
  · exact bits_pos y
  · exact (Nat.log2_lt (Nat.ne_of_gt hp)).mpr (Nat.lt_of_le_of_lt h (bits_bound y))

theorem bits_le {x : Nat} (hx : 0 < x) : bits x ≤ x :=
  (Nat.log2_lt (Nat.ne_of_gt hx)).mpr Nat.lt_two_pow_self

theorem bits_X {t n : Nat} (h : 0 < t*t*n) (j : Nat) :
    bits (X t n j) ≤ bits (t*t*n)*2^j := by
  apply (Nat.log2_lt (Nat.ne_of_gt (Nat.lt_of_lt_of_le h (X_ge t n j)))).mpr
  rw [Nat.pow_mul]
  exact Nat.lt_of_le_of_lt (X_upper t n j)
    (Nat.pow_lt_pow_left (bits_bound _) (Nat.ne_of_gt (Nat.pow_pos (by decide))))

theorem bits_X_lower {t n : Nat} (ht : t = 1 ∨ t = 4) (hn : 0 < n) (j : Nat) :
    (bits (t*t*n)-5)*2^j < bits (X t n j) := by
  have ht' : 0 < t ∧ t*t ≤ 16 := by rcases ht with rfl | rfl <;> decide
  have hl : 0 < t*t*n := Nat.mul_pos (Nat.mul_pos ht'.1 ht'.1) hn
  have hu : bits (t*t*n) ≤ 4 + bits n := by
    apply (Nat.log2_lt (Nat.ne_of_gt hl)).mpr
    rw [Nat.pow_add]
    exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ ht'.2)
      (Nat.mul_lt_mul_of_pos_left (bits_bound n) (by decide))
  have h₁ : bits (t*t*n)-5 ≤ n.log2 := by unfold bits at *; omega
  have h₂ : n.log2 * 2^j ≤ (X t n j).log2 := by
    apply (Nat.le_log2 (Nat.ne_of_gt (Nat.lt_of_lt_of_le hl (X_ge t n j)))).mpr
    rw [Nat.pow_mul]
    exact Nat.le_trans (Nat.pow_le_pow_left (Nat.log2_self_le (Nat.ne_of_gt hn)) _)
      (X_lower ht'.1 n j)
  exact Nat.lt_succ_of_le (Nat.le_trans (Nat.mul_le_mul_right _ h₁) h₂)

def index (y : Nat) := 2*bits (bits y)

def factor (C y : Nat) := C * bits y * bits y

def branches (C x : Nat) := x/(C * bits x * bits (bits x)) + 1

theorem index_bound (y : Nat) : bits y ≤ 2^index y := by
  apply Nat.le_trans (Nat.le_of_lt (bits_bound (bits y)))
  exact Nat.pow_le_pow_right (by decide) (Nat.le_mul_of_pos_left _ (by decide))

theorem branch_lower {C : Nat} (hc : 0 < C) (x : Nat) :
    x < C * bits x * bits (bits x) * branches C x :=
  Nat.lt_mul_div_succ _ (Nat.mul_pos (Nat.mul_pos hc (bits_pos _)) (bits_pos _))

/-- The lower bound also holds on the scale of each individual parent. -/
theorem branch_parent {C x p : Nat} (hc : 0 < C) (hp : x ≤ p ∧ p ≤ 2*x) :
    p < 2*C * bits p * bits (bits p) * branches C x := by
  apply Nat.lt_of_le_of_lt hp.2
  apply Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_left (branch_lower hc x) (by decide : 0 < 2))
  simp only [← Nat.mul_assoc]
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul (Nat.mul_le_mul_left _ (bits_mono hp.1))
    (bits_mono (bits_mono hp.1)))

theorem branch_factor {t n C : Nat} (hc : 0 < C) (hn : 0 < t*t*n) (j : Nat) :
    X t n j ≤ factor C (t*t*n)*4^j * branches C (X t n j) := by
  apply Nat.le_trans (Nat.le_of_lt (branch_lower hc _))
  apply Nat.mul_le_mul_right
  have hl := bits_X hn j
  have hll := Nat.le_trans (bits_le (bits_pos (X t n j))) hl
  apply Nat.le_trans (Nat.mul_le_mul (Nat.mul_le_mul_left C hl) hll)
  unfold factor
  rw [show 4 = 2 * 2 from rfl, Nat.mul_pow]
  exact Nat.le_of_eq (by ac_rfl)


/-- Initial scale sufficient for the capacity and coefficient bounds. -/
def cutoff (rules : List Rule) (C : Nat) : Nat :=
  max (total rules (fun r => 256*(2*r.a+2+r.c.natAbs)))
    (2^(2^(max 10 (bits (4*total rules (fun r => 2*r.a)*C)))))

theorem cutoff_ge (rules : List Rule) (C : Nat) : 65536 ≤ cutoff rules C := by
  apply Nat.le_trans _ (Nat.le_max_right _ _)
  change 2^16 ≤ 2^_
  apply Nat.pow_le_pow_right (by decide)
  exact Nat.le_trans (by decide : 16 ≤ 2^10)
    (Nat.pow_le_pow_right (by decide) (Nat.le_max_left _ _))

variable {rules : List Rule} {C y : Nat}

private theorem cutoff_bits (hy : cutoff rules C ≤ y) :
    max 10 (bits (4*total rules (fun r => 2*r.a)*C)) ≤ bits (bits y) := by
  have h := bits_mono (bits_mono (Nat.le_trans (Nat.le_max_right _ _) hy))
  simp only [bits, Nat.log2_two_pow] at h
  have h' := bits_mono (Nat.le_succ
    (2^(max 10 (bits (4*total rules (fun r => 2*r.a)*C)))))
  simp only [bits, Nat.log2_two_pow, Nat.succ_eq_add_one] at h' ⊢
  omega

theorem index_ge (hy : cutoff rules C ≤ y) : 20 ≤ index y :=
  Nat.mul_le_mul_left 2 (Nat.le_trans (Nat.le_max_left _ _) (cutoff_bits hy))

theorem spacing (hy : cutoff rules C ≤ y) :
    4 * total rules (fun r => 2*r.a) * factor C y ≤ 2^(2*index y) := by
  let k := bits (bits y)
  have h : bits (4*total rules (fun r => 2*r.a)*C) ≤ k :=
    Nat.le_trans (Nat.le_max_right _ _) (cutoff_bits hy)
  have h₀ : 4*total rules (fun r => 2*r.a)*C ≤ 2^k :=
    Nat.le_trans (Nat.le_of_lt (bits_bound _)) (Nat.pow_le_pow_right (by decide) h)
  have h₁ : bits y ≤ 2^k := Nat.le_of_lt (bits_bound _)
  unfold factor
  rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  apply Nat.le_trans (Nat.mul_le_mul (Nat.mul_le_mul h₀ h₁) h₁)
  rw [← Nat.pow_add, ← Nat.pow_add]
  exact Nat.pow_le_pow_right (by decide) (show k+k+k ≤ 2*(2*k) by omega)

theorem binary_growth {k : Nat} (hk : 10 ≤ k) : 8*(k*k) < 2^k := by
  obtain ⟨d, rfl⟩ := Nat.le.dest hk
  induction d with
  | zero => decide
  | succ d ih =>
    rw [← Nat.add_assoc, Nat.pow_succ]
    have := Nat.mul_le_mul_right (10+d) (show 10 ≤ 10+d by omega)
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at ih this ⊢
    omega

theorem first (hy : cutoff rules C ≤ y) : saving (index y) 0 ≤ y := by
  have hp : 0 < y := Nat.lt_of_lt_of_le (by decide : 0 < 65536)
    (Nat.le_trans (cutoff_ge rules C) hy)
  have hk := Nat.le_trans (Nat.le_max_left _ _) (cutoff_bits hy)
  have h := binary_growth hk
  have hu := Nat.log2_self_le (Nat.ne_of_gt (bits_pos y))
  have hh : 2^bits (bits y) ≤ 2*bits y := by
    rw [show bits (bits y) = (bits y).log2 + 1 from rfl, Nat.pow_succ']
    exact Nat.mul_le_mul_left _ hu
  have he : (index y)^2 = 4*(bits (bits y) * bits (bits y)) := by
    unfold index
    rw [Nat.mul_pow, Nat.pow_two (bits (bits y))]
  have hlow : (index y)^2 < bits y := by omega
  exact (Nat.le_log2 (Nat.ne_of_gt hp)).mp (Nat.le_of_lt_succ hlow)

private theorem term_le_total (f : Rule → Nat) {r : Rule} (hr : r ∈ rules) :
    f r ≤ total rules f := by
  induction rules with
  | nil => simp at hr
  | cons a rules ih =>
    rw [total_cons]
    rcases List.mem_cons.mp hr with rfl | hr
    · exact Nat.le_add_right _ _
    · exact Nat.le_trans (ih hr) (Nat.le_add_left _ _)

theorem large (hy : cutoff rules C ≤ y) {r : Rule} (hr : r ∈ rules) :
    256*(2*r.a+2+r.c.natAbs) ≤ y :=
  Nat.le_trans (term_le_total (fun s => 256*(2*s.a+2+s.c.natAbs)) hr)
    (Nat.le_trans (Nat.le_max_left _ _) hy)

def data (rules : List Rule) (t n C : Nat) (M z : Nat → Nat)
    (test : Nat → Nat → Rule → Nat → Prop) : Data :=
  ⟨rules, t, X t n, M, z, fun j => branches C (X t n j), test⟩

theorem scale {t n : Nat} {M z : Nat → Nat} {test : Nat → Nat → Rule → Nat → Prop}
    (ht : t = 1 ∨ t = 4) (hc : 0 < C) (hn : cutoff rules C ≤ t*t*n)
    (hb : ∀ r ∈ rules, r.b ≤ 1)
    (hz : ∀ j, 0 < z j) (hm : ∀ j, z j*z j*(z j*z j) ≤ M j) :
    (data rules t n C M z test).Scale (index (t*t*n)) (factor C (t*t*n)) := by
  have hp : 0 < t*t*n := Nat.lt_of_lt_of_le (by decide : 0 < 65536)
    (Nat.le_trans (cutoff_ge rules C) hn)
  refine ⟨ht, Nat.le_trans (by decide : 4 ≤ 20) (index_ge hn),
    Nat.mul_pos (Nat.mul_pos hc (bits_pos _)) (bits_pos _), spacing hn,
    Nat.le_trans (first hn) (X_ge t n 0), X_succ t n, branch_factor hc hp,
    hb, ?_, hz, hm⟩
  exact fun j r hr => Nat.le_trans (large hn hr) (X_ge t n j)

theorem sun_scale {n : Nat} {M Z : Nat → Nat}
    (hc : 0 < C) (hn : cutoff [sunRule] C ≤ 16*n)
    (hz : ∀ j, 0 < Z j) (hm : ∀ j, Z j*Z j*(Z j*Z j) ≤ M j) :
    (sunData (X 4 n) M Z (fun j => branches C (X 4 n j))).Scale
      (index (16*n)) (factor C (16*n)) := by
  apply scale (rules := [sunRule]) (t := 4) (n := n) (.inr rfl) hc hn _ hz hm
  intro r hr
  obtain rfl := List.mem_singleton.mp hr
  exact Nat.le_refl _


/-- Use the dyadic approximation to the fourth root of each modulus.
Modulus 1 is the no-obstruction case. -/
def graph (rules : List Rule) (t n C : Nat) (M : Nat → Nat)
    (test : Nat → Nat → Rule → Nat → Prop) : Data :=
  data rules t n C M (fun j => Z (M j)) test

variable {t n : Nat} {M : Nat → Nat} {test : Nat → Nat → Rule → Nat → Prop}

theorem graph_scale (ht : t = 1 ∨ t = 4) (hc : 0 < C)
    (hn : cutoff rules C ≤ t*t*n) (hb : ∀ r ∈ rules, r.b ≤ 1)
    (hm : ∀ j, 0 < M j) :
    (graph rules t n C M test).Scale (index (t*t*n)) (factor C (t*t*n)) :=
  scale ht hc hn hb (fun j => Z_pos (M j)) (fun j => Z_lower (hm j))

private theorem strict_value (r : Rule) (p : Nat) {k l : Nat}
    (hk : 0 < r.Q p k) (hkl : k < l) : r.Q p k < r.Q p l := by
  have hsq := Nat.pow_lt_pow_left hkl (by decide : 2 ≠ 0)
  rw [Nat.pow_two, Nat.pow_two] at hsq
  have hb := Nat.mul_le_mul_left r.b (Nat.le_of_lt hkl)
  unfold Rule.Q Rule.base at *
  omega

theorem distinct_children {p : Nat} {r : Rule} {ks : List Nat} (hu : ks.Nodup)
    (hp : ∀ k ∈ ks, Prime (r.Q p k)) : (ks.map (r.Q p)).Nodup := by
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp_of_mem _ hu
  intro k l hk hl hkl
  rcases Nat.lt_or_gt_of_ne hkl with h | h
  · exact Nat.ne_of_lt (strict_value r p (Nat.lt_of_lt_of_le (by decide) (hp k hk).1) h)
  · exact Nat.ne_of_gt (strict_value r p (Nat.lt_of_lt_of_le (by decide) (hp l hl).1) h)

/-- Both the offsets and their prime images are distinct. This degree
statement holds for every retained parent, independently of the estimate
needed to prove there are many such parents. -/
theorem retained (hc : 0 < C) {j p : Nat} {r : Rule}
    (hp : (graph rules t n C M test).plan.Good j p) (hr : r ∈ rules) :
    ∃ ks : List Nat, ks.Nodup ∧ (ks.map (r.Q p)).Nodup ∧
      X t n j < C * bits (X t n j) * bits (bits (X t n j)) * ks.length ∧
      p < 2*C * bits p * bits (bits p) * ks.length ∧
      ∀ k ∈ ks, Sun.Chain.window t (X t n j) k ∧ test j p r k ∧ Prime (r.Q p k) ∧
        (r.Q p k : Int) = (k : Int)^2 + (r.b : Int)*k + (r.a : Int)*p + r.c ∧
        (graph rules t n C M test).plan.Good (j+1) (r.Q p k) := by
  let g := (graph rules t n C M test).plan
  obtain ⟨ks, hu, hn, hw⟩ := g.good_offsets hp hr
  have hpr : X t n j ≤ p ∧ p ≤ 2*X t n j := (g.node_spec hp.1).1
  exact ⟨ks, hu, distinct_children hu (fun k hk => (hw k hk).2.1),
    Nat.lt_of_lt_of_le (branch_lower hc _) (Nat.mul_le_mul_left _ hn),
    Nat.lt_of_lt_of_le (branch_parent hc hpr) (Nat.mul_le_mul_left _ hn),
    fun k hk => ⟨(hw k hk).1.1, (hw k hk).1.2, (hw k hk).2⟩⟩

/-- An explicit constant uniform in both the starting scale and the level,
including the range where the prescribed power A exceeds the current index. -/
theorem saving_uniform {m j x : Nat} (hl : bits x ≤ 2^(m+j)) (A : Nat) :
    x / saving m j ≤ (2^(A*A) * x) / (bits x)^A := by
  apply (Nat.le_div_iff_mul_le (Nat.pow_pos (bits_pos _))).mpr
  have h : (bits x)^A ≤ 2^((m+j)*A) := by
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left hl _
  rcases Nat.le_total A (m+j) with ha | ha
  · have hh : (bits x)^A ≤ saving m j := by
      unfold saving
      rw [Nat.pow_two]
      exact Nat.le_trans h (Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_left _ ha))
    exact Nat.le_trans (Nat.mul_le_mul_left _ hh) (Nat.le_trans (Nat.div_mul_le_self _ _)
      (Nat.le_mul_of_pos_left _ (Nat.pow_pos (by decide))))
  · have hh := Nat.le_trans h (Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_right A ha))
    rw [Nat.mul_comm (2^(A*A))]
    exact Nat.mul_le_mul (Nat.div_le_self _ _) hh

/-- After bounding the one-step failures, the same graph has small loss
for all powers A simultaneously. The term from exceptional congruences is
kept separate from the loss among unobstructed parents. -/
theorem missing_uniform (ht : t = 1 ∨ t = 4) (hc : 0 < C)
    (hn : cutoff rules C ≤ t*t*n) (hb : ∀ r ∈ rules, r.b ≤ 1)
    (hm : ∀ j, 0 < M j)
    (he : ∀ j, 4*saving (index (t*t*n)) j * (graph rules t n C M test).failures j ≤ X t n j)
    (A j : Nat) :
    let g := (graph rules t n C M test).plan
    tally (g.population j) (fun p => ¬ g.Good j p) ≤
      linearCost rules (M j) (Z (M j)) (2*X t n j) +
        (2^(A*A) * X t n j) / (bits (X t n j))^A := by
  intro g
  let a := graph rules t n C M test
  have hs : a.Scale (index (t*t*n)) (factor C (t*t*n)) := graph_scale ht hc hn hb hm
  have hz := Z_pos (M j)
  have hzm := Nat.le_trans (Nat.le_mul_of_pos_right _ (Nat.mul_pos hz hz)) (Z_lower (hm j))
  have ho := g.blocked_bound (M := M j) j (fun _ => id) hz hzm
  apply Nat.le_trans (g.missing (a.supplied hs) (a.budget hs he) j)
  apply Nat.add_le_add ho
  apply saving_uniform
  have hp : 0 < t*t*n := Nat.lt_of_lt_of_le (by decide : 0 < 65536)
    (Nat.le_trans (cutoff_ge rules C) hn)
  rw [Nat.pow_add]
  exact Nat.le_trans (bits_X hp j) (Nat.mul_le_mul_right _ (index_bound _))

end Sun.Chain.Scales
