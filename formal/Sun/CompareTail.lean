import Sun.Compare

/-!
# Denominator truncation in the square model

Work over integers after clearing a common denominator. Each block is a
finite separated kernel, with one coefficient per mode, a shift factor,
an output factor and an envelope. A continuous model can be approximated
by such kernels, with all residual terms put in the explicit drift.
The two mean square estimates below are inputs. The Cauchy step, the
gain from the coefficient bound, and the total first moment estimate
from these inputs are proved here.
-/

namespace Sun.Compare
open Sun.Endpoint
noncomputable section

private theorem mono {α : Type} {s : List α} {f g : α → Int}
    (h : ∀ x ∈ s, f x ≤ g x) : sum s f ≤ sum s g := by
  induction s with
  | nil => exact Int.le_refl _
  | cons x s ih =>
    rw [sum_cons,sum_cons]
    exact Int.add_le_add (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

private theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · simpa [Int.neg_mul,Int.mul_neg] using Int.mul_nonneg (show 0 ≤ -x by omega) (show 0 ≤ -x by omega)

def energy (s : List Nat) (u : Nat → Int) : Int := sum s fun i => u i * u i

theorem energy_nonneg (s : List Nat) (u : Nat → Int) : 0 ≤ energy s u := by
  rw [← sum_zero s]
  exact mono (fun _ _ => sq_nonneg _)

private theorem cross (a b c d : Int) :
    (a*b)*(c*d) + (a*b)*(c*d) ≤ (a*a)*(d*d) + (b*b)*(c*c) := by
  have := sq_nonneg (a*d-b*c)
  grind

theorem cauchy (s : List Nat) (u v : Nat → Int) :
    let t := sum s fun i => u i * v i
    t*t ≤ energy s u * energy s v := by
  intro t
  have h : sum s (fun i => sum s (fun j => (u i*v i)*(u j*v j) + (u i*v i)*(u j*v j))) ≤
      sum s (fun i => sum s (fun j => (u i*u i)*(v j*v j) + (v i*v i)*(u j*u j))) :=
    mono fun i _ => mono fun j _ => cross _ _ _ _
  simp only [sum_add,mul_sum,sum_mul] at h
  change t*t + t*t ≤ energy s u * energy s v + energy s v * energy s u at h
  rw [Int.mul_comm (energy s v)] at h
  omega

/-- An integer form of the saving from Gauss coefficients. If D times
each squared coefficient is at most G, one gains a factor of D in the
square of the bound. -/
theorem cauchy_scaled {s : List Nat} {u v g : Nat → Int} {D G L R C : Int}
    (hd : 0 < D) (hc : 0 ≤ C) (hg : 0 ≤ G) (hcoeff : ∀ i ∈ s, D * (g i*g i) ≤ G)
    (hl : energy s u ≤ L) (hr : energy s v ≤ R) (hcost : L*(G*R) ≤ D*(C*C)) :
    sum s (fun i => u i * (g i * v i)) ≤ C := by
  let z := fun i => g i * v i
  let t := sum s fun i => u i * z i
  have h₁ : D * energy s z ≤ G * energy s v := by
    unfold energy
    rw [← mul_sum, ← mul_sum]
    apply mono
    intro i hi
    refine Int.le_trans (Int.le_of_eq ?_) (Int.mul_le_mul_of_nonneg_right
      (hcoeff i hi) (sq_nonneg (v i)))
    unfold z
    ac_rfl
  have h₂ : D * energy s z ≤ G*R :=
    Int.le_trans h₁ (Int.mul_le_mul_of_nonneg_left hr hg)
  have h₃ : D * (t*t) ≤ D * (C*C) := calc
    _ ≤ D * (energy s u * energy s z) :=
      Int.mul_le_mul_of_nonneg_left (cauchy s u z) (Int.le_of_lt hd)
    _ = energy s u * (D * energy s z) := by ac_rfl
    _ ≤ L * (D * energy s z) := Int.mul_le_mul_of_nonneg_right hl
      (Int.mul_nonneg (Int.le_of_lt hd) (energy_nonneg _ _))
    _ ≤ L * (G * R) := Int.mul_le_mul_of_nonneg_left h₂
      (Int.le_trans (energy_nonneg _ _) hl)
    _ ≤ _ := hcost
  have h₄ := Int.le_of_mul_le_mul_left h₃ hd
  change t ≤ C
  apply Int.le_of_not_gt
  intro ht
  have hh := Int.mul_lt_mul_of_pos_left ht (show 0 < t by omega)
  have hh' := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt ht) hc
  omega

structure Block where
  modes : List Nat
  coeff : Nat → Int
  left : Nat → Nat → Int
  right : Nat → Nat → Int
  cost : Int

variable {Y : Nat} {s : List Nat} {t : Test} {F : Nat → Int}

def Block.matrix (b : Block) (F : Nat → Int) (p q : Nat) : Int :=
  F q * sum b.modes (fun i => b.left i p * (b.coeff i * b.right i q))

def Block.shifts (b : Block) (s : List Nat) (γ : Nat → Int) (i : Nat) : Int :=
  sum s fun p => γ p * b.left i p

def Block.outputs (b : Block) (t : Test) (Y : Nat) (F : Nat → Int) (i : Nat) : Int :=
  sum (upto Y) fun q => (weight t.Z t.U q * F q) * b.right i q

theorem Block.apply (b : Block) (t : Test) (Y p : Nat) (F : Nat → Int) :
    model t Y (b.matrix F) p = sum b.modes
      (fun i => b.left i p * (b.coeff i * b.outputs t Y F i)) := by
  simp only [model,weighted,matrix,← mul_sum]
  rw [swap (upto Y) b.modes (fun q i =>
    weight t.Z t.U q * (F q * (b.left i p * (b.coeff i * b.right i q))))]
  apply sum_congr
  intro i _
  simp only [outputs,← mul_sum]
  apply sum_congr
  intro q _
  ac_rfl

theorem Block.transpose (b : Block) (t : Test) (Y : Nat) (s : List Nat) (F γ : Nat → Int) :
    sum s (fun p => γ p * model t Y (b.matrix F) p) =
      sum b.modes (fun i => b.shifts s γ i * (b.coeff i * b.outputs t Y F i)) := by
  simp only [b.apply,← mul_sum]
  rw [swap s b.modes (fun p i =>
    γ p * (b.left i p * (b.coeff i * b.outputs t Y F i)))]
  apply sum_congr
  intro i _
  simp only [shifts,← sum_mul,Int.mul_assoc]

/-- Two independent mean squares and the pointwise coefficient estimate
suffice. In particular the second bound does not depend on the signs. -/
def Block.Control (b : Block) (t : Test) (Y : Nat) (s : List Nat) (F : Nat → Int) : Prop :=
  ∃ D G L R : Int, 0 < D ∧ 0 ≤ b.cost ∧ 0 ≤ G ∧
    (∀ i ∈ b.modes, D * (b.coeff i * b.coeff i) ≤ G) ∧
    (∀ γ : Nat → Int, (∀ p, (γ p).natAbs ≤ 1) → energy b.modes (b.shifts s γ) ≤ L) ∧
    energy b.modes (b.outputs t Y F) ≤ R ∧ L*(G*R) ≤ D*(b.cost*b.cost)

theorem Block.bound {b : Block} (h : b.Control t Y s F) {γ : Nat → Int}
    (hg : ∀ p, (γ p).natAbs ≤ 1) :
    sum s (fun p => γ p * model t Y (b.matrix F) p) ≤ b.cost := by
  rw [b.transpose]
  obtain ⟨_,_,_,_,hd,hc,hn,hc',hl,hr,hcost⟩ := h
  exact cauchy_scaled hd hc hn hc' (hl γ hg) hr hcost

/-- The drift can include changes in the envelope, a finite quadrature
residual, or errors from clearing denominators. -/
def restored (F : Nat → Int) (low drift : Nat → Nat → Int) (bs : List Block)
    (p q : Nat) : Int :=
  low p q + drift p q + sum bs (fun b => b.matrix F p q)

def driftCost (t : Test) (Y : Nat) (s : List Nat) (drift : Nat → Nat → Int) : Int :=
  sum s fun p => sum (upto Y) fun q => ((weight t.Z t.U q * drift p q).natAbs : Int)

theorem model_restored (t : Test) (Y : Nat) (F : Nat → Int)
    (low drift : Nat → Nat → Int) (bs : List Block) (p : Nat) :
    model t Y (restored F low drift bs) p =
      model t Y low p + model t Y drift p + sum bs (fun b => model t Y (b.matrix F) p) := by
  simp only [model,weighted,restored,Int.mul_add,sum_add,← mul_sum]
  rw [swap (upto Y) bs (fun q b => weight t.Z t.U q * b.matrix F p q)]

private theorem drift_bound (t : Test) (Y : Nat) (s : List Nat)
    (drift : Nat → Nat → Int) (γ : Nat → Int) (hg : ∀ p, (γ p).natAbs ≤ 1) :
    sum s (fun p => γ p * model t Y drift p) ≤ driftCost t Y s drift := by
  apply mono
  intro p _
  simp only [model,weighted,← mul_sum]
  apply mono
  intro q _
  have hh := Nat.mul_le_mul_right (weight t.Z t.U q * drift p q).natAbs (hg p)
  rw [← Int.natAbs_mul,Nat.one_mul] at hh
  omega

/-- A finite form of the large-denominator estimate. All mode sums
are inside the mean square bounds. There is no divisor-function loss
in the transfer. -/
theorem tail_loss {bs : List Block} (low drift : Nat → Nat → Int)
    (hb : ∀ b ∈ bs, b.Control t Y s F) :
    ModelLoss s (model t Y (restored F low drift bs)) (model t Y low)
      (driftCost t Y s drift + sum bs Block.cost) := by
  intro γ hg
  have hn (p : Nat) : (-γ p).natAbs ≤ 1 := by
    rcases hg p with e | e <;> simp [e]
  have he (p) :
      γ p * (model t Y low p - model t Y (restored F low drift bs) p) =
      -γ p * model t Y drift p + sum bs (fun b => -γ p * model t Y (b.matrix F) p) := by
    rw [model_restored,mul_sum]
    grind
  simp only [he,sum_add]
  rw [swap s bs (fun p b => -γ p * model t Y (b.matrix F) p)]
  exact Int.add_le_add (drift_bound t Y s drift (fun p => -γ p) hn)
    (mono fun b h => Block.bound (hb b h) (γ := fun p => -γ p) hn)

/-- The truncation hypothesis in the chain interface follows from the
separate second moments, the drift cost, and per-block numerical bounds. -/
theorem count_with_tail {X V w : Nat} {A B T δ : Int} {bs : List Block}
    {low drift : Nat → Nat → Int} (hd : 0 ≤ δ)
    (hc : ∀ p ∈ s, ∀ k, support t X p k → Sun.Chain.sunRule.Q p k ≤ Y)
    (h : Inputs t X Y V w s (restored F low drift bs) A B)
    (hb : ∀ b ∈ bs, b.Control t Y s F) :
    (Transfer.exceptions s (count t X) (fun _ => T) : Int) * δ ≤
      A + ((w:Int)+1)*B + (driftCost t Y s drift + sum bs Block.cost) +
      (poor t X s (model t Y low) T δ : Int)*δ :=
  count_bound hd hc h (tail_loss low drift hb)


open Sun.Chain Classical

private theorem distinct_product {ps : List Nat} {q Z : Nat} (hn : ps.Nodup)
    (hp : ∀ p ∈ ps, Z ≤ p ∧ Prime p ∧ p ∣ q) :
    ps.prod ∣ q ∧ Z^ps.length ≤ ps.prod := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    obtain ⟨ho,ht⟩ := List.nodup_cons.mp hn
    obtain ⟨hz,hprime,hd⟩ := hp p (by simp)
    have hp' : ∀ r ∈ ps, Z ≤ r ∧ Prime r ∧ r ∣ q := fun r hr => hp r (by simp [hr])
    obtain ⟨hd',hne⟩ := ih ht hp'
    have hv : ¬p ∣ ps.prod := fun e => ho
      ((Sun.Short.prime_in_product hprime (fun r hr => (hp' r hr).2.1)).mp e)
    rw [List.prod_cons,List.length_cons,Nat.pow_succ,Nat.mul_comm (Z^ps.length)]
    exact ⟨(Sun.Short.divisor_separation hprime hv).mpr ⟨hd,hd'⟩, Nat.mul_le_mul hz hne⟩

/-- Four distinct marked factors are the maximum on this support. -/
theorem weight_abs {Z U q : Nat} (hq : q < Z^5) : (weight Z U q).natAbs ≤ 3 := by
  unfold weight
  split
  next h =>
    have hq' : 0 < q := by have := h.1; omega
    have hz : 0 < Z := Nat.pos_of_ne_zero (by intro e; simp [e] at hq)
    have hh : (marked Z U q).length < 5 := by
      apply Nat.lt_of_not_ge
      intro hle
      have hn : (marked Z U q).Nodup := nodup_select List.nodup_range _
      have hm := distinct_product (q := q) (Z := Z) hn
        (fun _ hp => (mem_select.mp hp).2)
      have h₁ := Nat.pow_le_pow_right hz hle
      exact Nat.not_le.mpr hq (Nat.le_trans h₁ (Nat.le_trans hm.2 (Nat.le_of_dvd hq' hm.1)))
    omega
  next => decide

theorem output_mass (t : Test) (F : Nat → Int) (hy : Y < t.Z^5) :
    energy (upto Y) (fun q => weight t.Z t.U q * F q) ≤ 9 * energy (upto Y) F := by
  unfold energy
  rw [← mul_sum]
  apply mono
  intro q hq
  have hw := weight_abs (U := t.U) (Nat.lt_of_le_of_lt (mem_upto.mp hq) hy)
  have hs : weight t.Z t.U q * weight t.Z t.U q ≤ 9 := by
    have h' := Nat.mul_le_mul hw hw
    rw [← Int.natAbs_mul] at h'
    omega
  rw [show weight t.Z t.U q * F q * (weight t.Z t.U q * F q) =
    (weight t.Z t.U q * weight t.Z t.U q) * (F q * F q) by ac_rfl]
  exact Int.mul_le_mul_of_nonneg_right hs (sq_nonneg _)

theorem sign_mass (s : List Nat) {γ : Nat → Int} (h : ∀ p, (γ p).natAbs ≤ 1) :
    energy s γ ≤ (s.length : Int) := by
  induction s with
  | nil => simp [energy]
  | cons p s ih =>
    have hp := h p
    have hh := Nat.mul_le_mul hp hp
    rw [← Int.natAbs_mul] at hh
    simp only [energy,sum_cons,List.length_cons,Int.natCast_add,Int.natCast_one] at ih ⊢
    omega

/-- A finite operator norm bound, with frequencies indexing rows. -/
def MeanSquare (modes terms : List Nat) (K : Nat → Nat → Int) (C : Int) : Prop :=
  0 ≤ C ∧ ∀ a : Nat → Int,
    energy modes (fun i => sum terms (fun x => a x * K i x)) ≤ C * energy terms a

/-- Deduce the two particular second moments from two generic transform
bounds. The numerical test uses only the size of the shift set and the
energy of the envelope. -/
theorem control_of_norms {b : Block} {D G L R : Int} (hy : Y < t.Z^5)
    (hd : 0 < D) (hc : 0 ≤ b.cost) (hg : 0 ≤ G)
    (hcoeff : ∀ i ∈ b.modes, D * (b.coeff i * b.coeff i) ≤ G)
    (hl : MeanSquare b.modes s b.left L)
    (hr : MeanSquare b.modes (upto Y) b.right R)
    (hsize : (L * s.length) * (G * (R * (9 * energy (upto Y) F))) ≤ D*(b.cost*b.cost)) :
    b.Control t Y s F := by
  refine ⟨D,G,L*s.length,R*(9*energy (upto Y) F),hd,hc,hg,hcoeff,?_,?_,hsize⟩
  · intro γ hγ
    exact Int.le_trans (hl.2 γ) (Int.mul_le_mul_of_nonneg_left (sign_mass s hγ) hl.1)
  · exact Int.le_trans (hr.2 (fun q => weight t.Z t.U q * F q))
      (Int.mul_le_mul_of_nonneg_left (output_mass t F hy) hr.1)



/-- Row inner products in a finite transform. -/
def gram (terms : List Nat) (K : Nat → Nat → Int) (i j : Nat) : Int :=
  sum terms fun x => K i x * K j x

theorem gram_comm (terms : List Nat) (K : Nat → Nat → Int) (i j : Nat) :
    gram terms K i j = gram terms K j i := by
  apply sum_congr
  intro x _
  exact Int.mul_comm _ _

def transform (terms : List Nat) (K : Nat → Nat → Int) (a : Nat → Int) (i : Nat) : Int :=
  sum terms fun x => a x * K i x

def adjoint (modes : List Nat) (K : Nat → Nat → Int) (v : Nat → Int) (x : Nat) : Int :=
  sum modes fun i => v i * K i x

theorem move_adjoint (modes terms : List Nat) (K : Nat → Nat → Int) (a v : Nat → Int) :
    sum terms (fun x => a x * adjoint modes K v x) =
    sum modes (fun i => v i * transform terms K a i) := by
  simp only [adjoint,transform,← mul_sum]
  rw [swap terms modes (fun x i => a x * (v i * K i x))]
  simp only [Int.mul_left_comm (a _) (v _)]

theorem gram_form (modes terms : List Nat) (K : Nat → Nat → Int) (v : Nat → Int) :
    energy terms (adjoint modes K v) =
      sum modes (fun i => sum modes (fun j => v i * v j * gram terms K i j)) := by
  rw [energy,move_adjoint]
  apply sum_congr
  intro i _
  simp only [transform,adjoint,gram,← sum_mul,← mul_sum]
  rw [swap terms modes (fun x j => v i * (v j * K j x * K i x))]
  apply sum_congr
  intro j _
  apply sum_congr
  intro x _
  ac_rfl

private theorem pair_gram (u v a : Int) :
    u*v*a + u*v*a ≤ (u*u)*(a.natAbs : Int) + (v*v)*(a.natAbs : Int) := by
  by_cases ha : 0 ≤ a
  · rw [Int.natAbs_of_nonneg ha]
    have := Int.mul_nonneg (sq_nonneg (u-v)) ha
    grind
  · have he : (a.natAbs : Int) = -a := by omega
    rw [he]
    have := Int.mul_nonneg (sq_nonneg (u+v)) (show 0 ≤ -a by omega)
    grind

theorem adjoint_bound {modes terms : List Nat} {K : Nat → Nat → Int} {C : Int}
    (h : ∀ i ∈ modes, sum modes (fun j => ((gram terms K i j).natAbs : Int)) ≤ C)
    (v : Nat → Int) :
    energy terms (adjoint modes K v) ≤ energy modes v * C := by
  let P := fun i j => v i * v i * ((gram terms K i j).natAbs : Int)
  have hp : sum modes (fun i => sum modes (P i)) ≤ energy modes v * C := by
    rw [energy,← sum_mul]
    apply mono
    intro i hi
    unfold P
    rw [mul_sum]
    exact Int.mul_le_mul_of_nonneg_left (h i hi) (sq_nonneg _)
  have hh : energy terms (adjoint modes K v) + energy terms (adjoint modes K v) ≤
      sum modes (fun i => sum modes (P i)) + sum modes (fun j => sum modes (fun i => P i j)) := by
    rw [gram_form,← sum_add,← sum_add]
    apply mono
    intro i _
    rw [← sum_add,← sum_add]
    apply mono
    intro j _
    unfold P
    rw [gram_comm terms K j i]
    exact pair_gram _ _ _
  rw [← swap modes modes P] at hh
  omega

/-- An elementary alternative to invoking an abstract large sieve for
short denominator ranges. Correlation row sums need only be small relative
to the length of the transform. The proof uses duality and does not lose
the number of modes. -/
theorem meanSquare_of_gram {modes terms : List Nat} {K : Nat → Nat → Int} {C : Int}
    (hc : 0 ≤ C)
    (h : ∀ i ∈ modes, sum modes (fun j => ((gram terms K i j).natAbs : Int)) ≤ C) :
    MeanSquare modes terms K C := by
  refine ⟨hc,fun a => ?_⟩
  let v := transform terms K a
  change energy modes v ≤ C * energy terms a
  by_cases he : 0 < energy modes v
  · apply Int.le_of_mul_le_mul_left _ he
    have hh := cauchy terms a (adjoint modes K v)
    dsimp only at hh
    rw [move_adjoint] at hh
    have hb := Int.mul_le_mul_of_nonneg_left (adjoint_bound h v) (energy_nonneg terms a)
    refine Int.le_trans (Int.le_trans hh hb) (Int.le_of_eq ?_)
    ac_rfl
  · exact Int.le_trans (Int.le_of_not_gt he) (Int.mul_nonneg hc (energy_nonneg _ _))



private theorem sum_constant (s : List Nat) (c : Int) :
    sum s (fun _ => c) = s.length * c := by
  induction s <;> simp_all [Int.add_mul,Int.add_comm]

/-- A useful range for small denominators. Allow A aliased frequencies
per row with correlation up to H, and bound the others individually
by E. For a block with O(S²) modes and E = O(S²), this costs O(S⁴)
in addition to AH, sufficient for the short model tail when S⁴ ≤ H.
The earlier Type I comparison may require a sharper bound. -/
theorem meanSquare_of_repetitions {modes terms : List Nat} {K : Nat → Nat → Int}
    {A : Nat} {H E : Int} (hh : 0 ≤ H) (he : 0 ≤ E)
    (alias : Nat → Nat → Prop)
    (ha : ∀ i ∈ modes, (select modes (alias i)).length ≤ A)
    (hc : ∀ i ∈ modes, ∀ j ∈ modes,
      ((gram terms K i j).natAbs : Int) ≤ if alias i j then H else E) :
    MeanSquare modes terms K ((A : Int)*H + (modes.length : Int)*E) := by
  apply meanSquare_of_gram (Int.add_nonneg
    (Int.mul_nonneg (Int.natCast_nonneg _) hh) (Int.mul_nonneg (Int.natCast_nonneg _) he))
  intro i hi
  have h : sum modes (fun j => ((gram terms K i j).natAbs : Int)) ≤
      sum modes (fun j => (if alias i j then 1 else 0)*H + E) := by
    apply mono
    intro j hj
    refine Int.le_trans (hc i hi j hj) ?_
    split <;> simp <;> omega
  rw [sum_add,sum_mul,sum_indicator,sum_constant] at h
  exact Int.le_trans h (Int.add_le_add (Int.mul_le_mul_of_nonneg_right
    (Int.ofNat_le.mpr (ha i hi)) hh) (Int.le_refl _))

/-- Assemble a stage for the all-level theorem from a low model, a drift
and separated large-denominator blocks. -/
def stageOfBlocks (t : Test) (V w Y : Nat) (s : List Nat) (F : Nat → Int)
    (low drift : Nat → Nat → Int) (bs : List Block) (δ A B : Int) : Stage where
  t := t
  V := V
  bits := w
  kernel := restored F low drift bs
  lower := model t Y low
  δ := δ
  I := A
  II := B
  loss := driftCost t Y s drift + sum bs Block.cost

theorem stageOfBlocks_estimates {a : Plan.Data} {j V w : Nat} {A B δ : Int}
    {low drift : Nat → Nat → Int} {bs : List Block} (hd : 0 < δ)
    (h : Inputs t (a.X j) (2*a.X (j+1)) V w (a.plan.nodes j) (restored F low drift bs) A B)
    (hb : ∀ b ∈ bs, b.Control t (2*a.X (j+1)) (a.plan.nodes j) F) :
    (stageOfBlocks t V w (2*a.X (j+1)) (a.plan.nodes j) F low drift bs δ A B).Estimates a j :=
  ⟨hd,h,tail_loss low drift hb⟩

end
end Sun.Compare
