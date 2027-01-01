import Sun.CompareSplit

/-!
# A signed comparison for the Sun chain

Theorem `comparison` proves the integer Type I/II reduction for every
finite sequence. `first_error` applies this comparison to the exact
signed discrepancy of the chain. All coefficient bounds, squarefreeness,
order separation, reindexing of the square sequence and the passage
through an arbitrary model are proved here. Estimates for the resulting
progression sums and bilinear forms are separate analytic questions.
-/

namespace Sun.Compare
open Sun.Chain Sun.Endpoint Classical
noncomputable section

/-- Sum of progression errors over any set of odd squarefree moduli ≤ N.
The absolute value is outside the entire progression sum. -/
def Linear (N Y : Nat) (W : Nat → Int) (C : Int) : Prop :=
  ∀ ds : List Nat, ds.Nodup → (∀ d ∈ ds, SieveMod N d) →
    sum ds (fun d => ((progression Y W d).natAbs : Int)) ≤ C

/-- Independent coefficients on a rectangle. The first variable is
squarefree in (V,N], the second has a divisor bound. The product cutoff
may be absorbed into W. -/
def Bilinear (V N Y : Nat) (W : Nat → Int) (C : Int) : Prop :=
  ∀ us : List Nat, us.Nodup → (∀ u ∈ us, V < u ∧ SieveMod N u) →
    ∀ f g : Nat → Int, (∀ u, (f u).natAbs ≤ 1) →
      (∀ m, (g m).natAbs ≤ Obstruction.tau m) →
    rect us (upto Y) (fun u m => f u * g m * clip Y W (u*m)) ≤ C

variable {Z U V Y w : Nat} {W : Nat → Int} {A B : Int}

private theorem sum_mono {α : Type} {s : List α} {f g : α → Int}
    (h : ∀ x ∈ s, f x ≤ g x) : sum s f ≤ sum s g := by
  induction s with
  | nil => exact Int.le_refl _
  | cons x s ih =>
    rw [sum_cons,sum_cons]
    exact Int.add_le_add (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

theorem Linear.bound (h : Linear (V*U) Y W A) (hz : 3 ≤ Z) (hu : 1 ≤ U) (hv : 1 ≤ V) :
    typeI Z U V Y W ≤ A := by
  have hh := h _ (moduli_nodup (Z := Z) (U := U) hv) (by
    intro d hd
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hd
    exact (moduli_spec hz hu hv ha).1)
  rw [sum_map] at hh
  refine Int.le_trans (sum_mono ?_) hh
  intro a ha
  have hs := (moduli_spec hz hu hv ha).2
  have he : a.2 = 1 ∨ a.2 = -1 := by omega
  rcases he with he | he <;> rw [he] <;> simp <;> omega

private theorem extend_sign {s : List Leaf} (h : (s.map Leaf.d).Nodup)
    (a : Leaf → Int) (ha : ∀ l ∈ s, (a l).natAbs ≤ 1) :
    ∃ f : Nat → Int, (∀ u, (f u).natAbs ≤ 1) ∧ ∀ l ∈ s, f l.d = a l := by
  induction s with
  | nil => exact ⟨fun _ => 0, fun _ => by simp, by simp⟩
  | cons l s ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp h
    obtain ⟨f,hf,he⟩ := ih ht (fun k hk => ha k (by simp [hk]))
    refine ⟨fun u => if u = l.d then a l else f u, fun u => ?_, fun k hk => ?_⟩
    · simp only
      split
      · exact ha l (by simp)
      · exact hf u
    · rcases List.mem_cons.mp hk with rfl | hk
      · simp
      have hne : k.d ≠ l.d := fun e => hn (List.mem_map.mpr ⟨k,hk,e⟩)
      simp [hne,he _ hk]

theorem Bilinear.cut (h : Bilinear V (V*Z) Y W B) (hv : 1 ≤ V) :
    Cut (large Z V) (upto Y) (kernel Z U Y W) B := by
  intro a b ha hb
  obtain ⟨f,hf,he⟩ := extend_sign (large_nodup Z V) (fun l => a l*l.sign) (by
    intro l hl
    rw [Int.natAbs_mul,(large_spec hv hl).1.sign,Nat.mul_one]
    exact ha l)
  have hh := h _ (large_nodup Z V) (by
    intro u hu
    obtain ⟨l,hl,rfl⟩ := List.mem_map.mp hu
    obtain ⟨hs,hd,hle,_⟩ := large_spec hv hl
    exact ⟨hd,hs.smooth.odd,hs.sf,hle⟩) f (fun m => b m * factor Z U m) hf (by
    intro m
    cases m with
    | zero => simp [factor]
    | succ m =>
      rw [Int.natAbs_mul]
      exact Nat.le_trans (Nat.mul_le_mul (hb _) (factor_bound (by omega))) (by simp))
  unfold rect at hh
  rw [sum_map] at hh
  refine Int.le_trans (Int.le_of_eq (sum_congr ?_)) hh
  intro l hl
  apply sum_congr
  intro m _
  simp only [he l hl,kernel]
  ac_rfl

theorem Bilinear.bound (h : Bilinear V (V*Z) Y W B) (hv : 1 ≤ V) (hw : Z < 2^w) :
    typeII Z U V Y W ≤ ((w:Int)+1)*B := by
  exact (h.cut (U := U) hv).ordered w Leaf.cap (largest Z)
    (fun _ hl => Nat.lt_trans (large_spec hv hl).2.2.2.2.1 hw)
    (fun m _ => Nat.lt_of_le_of_lt (largest_bound Z m) hw)

/-- A loss of at most one bilinear estimate per binary digit plus one.
The two hypotheses refer only to unrestricted progression sums and
rectangular forms. Neither involves the sieve weight. -/
theorem comparison (hz : 3 ≤ Z) (hu : 1 ≤ U) (hv : 1 ≤ V) (hw : Z < 2^w)
    (hI : Linear (V*U) Y W A) (hII : Bilinear V (V*Z) Y W B) :
    weighted Z U Y W ≤ A + ((w:Int)+1)*B := by
  rw [decompose hv]
  exact Int.add_le_add (hI.bound hz hu hv) (hII.bound hv hw)

/-- Integer numerator on the exact offset support of the endpoint. -/
def amplitude (t : Test) (X p k : Nat) : Int :=
  if support t X p k then (min (t.numerator p k) t.den : Nat) else 0

/-- Square sequence with shift 4p-1 and dilation 4. -/
def square (t : Test) (X p q : Nat) : Int :=
  sum (upto (2*X)) fun k =>
    if 4*q+1 = (2*k+1)^2 + 4*p then amplitude t X p k else 0

theorem square_iff (p q k : Nat) :
    4*q+1 = (2*k+1)^2 + 4*p ↔ q = sunRule.Q p k := by
  rw [sun_eval]
  have he : (2*k+1)^2 + 4*p = 4*(p + k*(k+1)) + 1 := by grind
  rw [he]
  omega

theorem square_actual {t : Test} {X p : Nat}
    (hc : ∀ k, support t X p k → sunRule.Q p k ≤ Y) :
    weighted t.Z t.U Y (square t X p) = actual t X p := by
  let K := fun q k => weight t.Z t.U q *
    (if 4*q+1 = (2*k+1)^2 + 4*p then amplitude t X p k else 0)
  have he : weighted t.Z t.U Y (square t X p) =
      sum (upto Y) (fun q => sum (upto (2*X)) (K q)) := by
    simp only [weighted,square,K,mul_sum]
  rw [he,swap]
  change _ = sum (upto (2*X)) (score t X p)
  apply sum_congr
  intro k _
  have hpoint (q) : K q k = if q = sunRule.Q p k then
      weight t.Z t.U q * amplitude t X p k else 0 := by
    simp only [K,square_iff]
    split <;> simp
  simp only [hpoint]
  rw [sum_single (s := upto Y) List.nodup_range (sunRule.Q p k)
    (fun q => weight t.Z t.U q * amplitude t X p k)]
  by_cases hs : support t X p k
  · simp [mem_upto,hc k hs,amplitude,score,hs,Int.mul_comm]
  · simp [amplitude,score,hs]

/-- The shifts are signed before summing in the output variable. -/
def signed (t : Test) (X : Nat) (s : List Nat) (M : Nat → Nat → Int)
    (γ : Nat → Int) (q : Nat) : Int :=
  sum s fun p => γ p * (M p q - square t X p q)

def model (t : Test) (Y : Nat) (M : Nat → Nat → Int) (p : Nat) : Int :=
  weighted t.Z t.U Y (M p)

theorem signed_identity {t : Test} {X : Nat} {s : List Nat}
    (hc : ∀ p ∈ s, ∀ k, support t X p k → sunRule.Q p k ≤ Y)
    (M : Nat → Nat → Int) (γ : Nat → Int) :
    weighted t.Z t.U Y (signed t X s M γ) =
      sum s (fun p => γ p * (model t Y M p - actual t X p)) := by
  simp only [weighted,signed,← mul_sum]
  rw [swap (upto Y) s (fun q p => weight t.Z t.U q * (γ p * (M p q - square t X p q)))]
  apply sum_congr
  intro p hp
  rw [← square_actual (hc p hp)]
  simp only [model,weighted,← sum_sub,← mul_sum]
  apply sum_congr
  intro q _
  simp only [← Int.mul_sub,Int.mul_left_comm (weight t.Z t.U q) (γ p)]

/-- Uniform scalar estimates still needed for the Type I and Type II sums. -/
structure Inputs (t : Test) (X Y V w : Nat) (s : List Nat) (M : Nat → Nat → Int)
    (A B : Int) : Prop where
  z : 3 ≤ t.Z
  u : 1 ≤ t.U
  v : 1 ≤ V
  bits : t.Z < 2^w
  linear : ∀ γ : Nat → Int, (∀ p, (γ p).natAbs ≤ 1) →
    Linear (V*t.U) Y (signed t X s M γ) A
  bilinear : ∀ γ : Nat → Int, (∀ p, (γ p).natAbs ≤ 1) →
    Bilinear V (V*t.Z) Y (signed t X s M γ) B

theorem first_error {t : Test} {X : Nat} {s : List Nat} {M : Nat → Nat → Int}
    (hc : ∀ p ∈ s, ∀ k, support t X p k → sunRule.Q p k ≤ Y)
    (h : Inputs t X Y V w s M A B) :
    sum s (fun p => Transfer.err (actual t X p) (model t Y M p)) ≤ A + ((w:Int)+1)*B := by
  let γ := fun p => Transfer.dir (actual t X p) (model t Y M p)
  have hg (p : Nat) : (γ p).natAbs ≤ 1 := by
    unfold γ
    rcases Transfer.allowed (actual t X p) (model t Y M p) with he | he <;>
      rw [he] <;> decide
  have hh := comparison h.z h.u h.v h.bits (h.linear γ hg) (h.bilinear γ hg)
  rw [signed_identity hc] at hh
  exact hh


/-- A shift needs payment only when the prime count is deficient but
the proposed lower bound, after charges, is high enough. -/
def collect (t : Test) (X : Nat) (L : Nat → Int) (T δ : Int) (p : Nat) : Int :=
  if count t X p < T ∧ T + δ ≤ L p - charge t X p then 1 else 0

def poor (t : Test) (X : Nat) (s : List Nat) (L : Nat → Int) (T δ : Int) :=
  Transfer.exceptions s (fun p => L p - charge t X p) (fun _ => T + δ)

private theorem pay_exception (s : List Nat) (a : Nat → Int) (b δ : Int) :
    (Transfer.exceptions s a (fun _ => b) : Int) * δ =
      sum s (fun p => if a p < b then δ else 0) := by
  induction s with
  | nil => simp [Transfer.exceptions]
  | cons p s ih =>
    by_cases h : a p < b <;> simp [Transfer.exceptions,h,Int.add_mul] at ih ⊢ <;> omega

/-- Each deficient model value costs at most δ. In particular no bound
on the size of the model is needed on this exceptional set. -/
theorem capped (t : Test) (X : Nat) (s : List Nat) (L : Nat → Int) (T δ : Int)
    (hd : 0 ≤ δ) :
    (Transfer.exceptions s (count t X) (fun _ => T) : Int) * δ ≤
    (poor t X s L T δ : Int) * δ +
      sum s (fun p => collect t X L T δ p * (L p - actual t X p)) := by
  rw [poor,pay_exception,pay_exception,← sum_add]
  apply sum_mono
  intro p _
  have := actual_le t X p
  unfold collect
  split <;> split <;> split <;> simp <;> omega

/-- A one-sided bound on the cost of passing from the full model to L.
Only characteristic functions of sets of shifts are required. -/
def ModelLoss (s : List Nat) (full L : Nat → Int) (C : Int) : Prop :=
  ∀ γ : Nat → Int, (∀ p, γ p = 0 ∨ γ p = 1) →
    sum s (fun p => γ p * (L p - full p)) ≤ C

/-- The first two terms are the progression and rectangular comparisons.
The third pays for model truncation. The final term counts shifts for
which the lower estimate fails to clear the target after both charges. -/
theorem count_bound {t : Test} {X : Nat} {s : List Nat} {M : Nat → Nat → Int}
    {T δ C : Int} {L : Nat → Int} (hd : 0 ≤ δ)
    (hc : ∀ p ∈ s, ∀ k, support t X p k → sunRule.Q p k ≤ Y)
    (h : Inputs t X Y V w s M A B)
    (hl : ModelLoss s (model t Y M) L C) :
    (Transfer.exceptions s (count t X) (fun _ => T) : Int) * δ ≤
      A + ((w:Int)+1)*B + C + (poor t X s L T δ : Int)*δ := by
  let γ := collect t X L T δ
  have hg (p : Nat) : γ p = 0 ∨ γ p = 1 := by
    unfold γ collect
    split <;> simp
  have hg' (p : Nat) : (γ p).natAbs ≤ 1 := by
    rcases hg p with h' | h' <;> rw [h'] <;> decide
  have hm := comparison h.z h.u h.v h.bits (h.linear γ hg') (h.bilinear γ hg')
  rw [signed_identity hc] at hm
  have hh := Int.add_le_add hm (hl γ hg)
  rw [← sum_add] at hh
  have he : sum s (fun p => γ p * (L p - actual t X p)) ≤ A + ((w:Int)+1)*B + C := by
    refine Int.le_trans (Int.le_of_eq (sum_congr ?_)) hh
    intro p _
    rw [← Int.mul_add]
    congr 1
    omega
  have hf := capped t X s L T δ hd
  unfold γ at he
  omega

open Plan Plan.Data

/-- Parameters for one scale, with the full model given as a kernel.
Only Z, U, den and numerator of the endpoint Test are used. -/
structure Stage where
  t : Test
  V : Nat
  bits : Nat
  kernel : Nat → Nat → Int
  lower : Nat → Int
  δ : Int
  I : Int
  II : Int
  loss : Int

def Stage.cost (r : Stage) (a : Data) (j : Nat) : Int :=
  r.I + ((r.bits:Int)+1)*r.II + r.loss +
    (poor r.t (a.X j) (a.plan.nodes j) r.lower ((r.t.den:Int)*need a j) r.δ : Int)*r.δ

structure Stage.Estimates (r : Stage) (a : Data) (j : Nat) : Prop where
  positive : 0 < r.δ
  forms : Inputs r.t (a.X j) (2*a.X (j+1)) r.V r.bits (a.plan.nodes j) r.kernel r.I r.II
  truncation : ModelLoss (a.plan.nodes j) (model r.t (2*a.X (j+1)) r.kernel) r.lower r.loss

theorem failure_bound {X M Z b : Nat → Nat} {m c : Nat} {j : Nat}
    (h : (sunData X M Z b).Scale m c) (r : Stage)
    (hr : r.Estimates (sunData X M Z b) j) :
    ((sunData X M Z b).failures j : Int) * r.δ ≤ r.cost (sunData X M Z b) j := by
  rw [← count_failed r.t X M Z b j]
  refine count_bound (Int.le_of_lt hr.positive) ?_ hr.forms hr.truncation
  intro p hp k hk
  exact (sunRule.interval h.normal (h.iterate j) ((sunData X M Z b).plan.node_spec hp).1
    hk.1 (h.linear sunRule (by simp [sunData])) (h.large j sunRule (by simp [sunData]))).2

/-- Interface to infinite linked rows. The remaining estimates involve
Type I and Type II forms, the model, and the size of the initial population.
No prime-count or weighted square-discrepancy assumption is made. -/
theorem linked_from_forms {X M Z b : Nat → Nat} {m c : Nat}
    (h : (sunData X M Z b).Scale m c) (r : Nat → Stage)
    (hr : ∀ j, (r j).Estimates (sunData X M Z b) j)
    (he : ∀ j, ((4 * saving m j : Nat) : Int) * (r j).cost (sunData X M Z b) j ≤
      (X j : Int)*(r j).δ)
    (hpop : X 0 / saving m 0 + linearCost [sunRule] (M 0) (Z 0) (2*X 0)
      < ((sunData X M Z b).plan.population 0).length) :
    ∃ n u : Nat → Nat, ∀ j,
      2 ≤ u j ∧ u j < n j ∧ Composite (n j) ∧ Composite (n j + 1) ∧
      Prime (n j + u j) ∧ Prime (n j + (u j)^2) ∧
      n j + (u j)^2 = n (j+1) + u (j+1) ∧
      X j ≤ n j + u j ∧ n j + u j ≤ 2*X j ∧
      21*X j < 80*(u j-1) ∧ 16*(u j-1) < 5*X j := by
  refine linked_from_counts h (fun j => ?_) hpop
  have hb := failure_bound h (r j) (hr j)
  have hh := Int.le_trans (Int.mul_le_mul_of_nonneg_left hb
    (Int.natCast_nonneg (4 * saving m j))) (he j)
  rw [← Int.mul_assoc, Int.mul_le_mul_right (hr j).positive, ← Int.natCast_mul,
    Int.ofNat_le] at hh
  exact hh

end
end Sun.Compare
