import Sun.Chain
import Sun.Transfer
import Sun.Examples

/-!
# From a one-step signed discrepancy to linked Sun rows

Every quantity here is a finite sum of integers. Nonnegative weights use
a common denominator. We charge unweighted exceptional semiprimes and
outputs at forbidden linear prime arguments separately. No asymptotic
estimate on any of these quantities is included in this file.
-/

namespace Sun.Endpoint
open Sun.Chain
open Classical
noncomputable section

theorem same_prime (p : Nat) :
    Prime p ↔ Sun.Examples.IsPrime p ∧ Sun.Short.Prime p :=
  ⟨fun hp => ⟨hp, hp⟩, fun h => h.1⟩

def LargePair (U q : Nat) : Prop :=
  ∃ a b : Nat, Prime a ∧ Prime b ∧ U < a ∧ U < b ∧ q = a*b

private theorem member_dvd {p : Nat} {xs : List Nat} (h : p ∈ xs) : p ∣ xs.prod := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    rw [List.prod_cons]
    rcases List.mem_cons.mp h with rfl | hx
    · exact Nat.dvd_mul_right _ _
    · exact Nat.dvd_trans (ih hx) (Nat.dvd_mul_left _ _)

theorem two_or_prime {q U : Nat} (lo : 1 < q) (hi : q < U^3)
    (rough : ∀ p, Prime p → p ∣ q → U < p) :
    Prime q ∨ LargePair U q := by
  obtain ⟨xs, he, hp⟩ := Sun.Short.factorization q (by omega)
  have hl (p : Nat) (h : p ∈ xs) : U < p := by
    apply rough p (hp p h)
    rw [← he]
    exact member_dvd h
  match xs with
  | [] => simp at he; omega
  | [x] =>
    have hx : Prime x := hp x (by simp)
    simp at he
    exact .inl (he ▸ hx)
  | [x, y] =>
    exact .inr ⟨x,y,hp x (by simp),hp y (by simp),hl x (by simp),hl y (by simp),
      by simpa using he.symm⟩
  | x::y::z::zs =>
    have hr := Sun.Short.prod_pos (xs := zs) (fun p h => hp p (by simp [h]))
    have hx := Nat.le_of_lt (hl x (by simp))
    have hy := Nat.le_of_lt (hl y (by simp))
    have hz := Nat.le_of_lt (hl z (by simp))
    have h := Nat.mul_le_mul hx (Nat.mul_le_mul hy (Nat.mul_le_mul hz hr))
    rw [← he, Nat.pow_succ, Nat.pow_succ, Nat.pow_one] at hi
    simp only [List.prod_cons, Nat.mul_assoc, Nat.mul_one] at h hi
    omega

def marked (Z U q : Nat) : List Nat :=
  select (List.range (U+1)) fun p => Z ≤ p ∧ Prime p ∧ p ∣ q

def weight (Z U q : Nat) : Int :=
  if q%2 = 1 ∧ ∀ p, Prime p → p ∣ q → Z ≤ p then
    1 - ((marked Z U q).length : Int)
  else 0

theorem weight_bound {q U : Nat} (Z : Nat) (lo : 1 < q) (hi : q < U^3) :
    weight Z U q ≤ (if Prime q then 1 else 0) + (if LargePair U q then 1 else 0) := by
  unfold weight
  split
  next h =>
    by_cases hm : (marked Z U q).length = 0
    · have rough (p : Nat) (hp : Prime p) (hd : p ∣ q) : U < p := by
        apply Nat.lt_of_not_ge
        intro hle
        have hh : p ∈ marked Z U q :=
          mem_select.mpr ⟨List.mem_range.mpr (by omega), h.2 p hp hd, hp, hd⟩
        have pos := List.length_pos_of_mem hh
        omega
      rcases two_or_prime lo hi rough with hq | hq
      · rw [ite_eq_left hq]
        split <;> omega
      · rw [ite_eq_left hq]
        split <;> omega
    · split <;> split <;> omega
  next => split <;> split <;> omega


structure Test where
  Z : Nat
  U : Nat
  den : Nat
  pos : 0 < den
  numerator : Nat → Nat → Nat
  model : Nat → Int
  main : Nat → Int

def ok (p k : Nat) : Prop := ¬Prime (p-k-1) ∧ ¬Prime (p-k)

def hit (X p k : Nat) : Prop :=
  window 4 X k ∧ ok p k ∧ Prime (sunRule.Q p k)

def support (t : Test) (X p k : Nat) : Prop :=
  window 4 X k ∧ 1 < sunRule.Q p k ∧ sunRule.Q p k < t.U^3

def score (t : Test) (X p k : Nat) : Int :=
  if support t X p k then
    (min (t.numerator p k) t.den : Nat) * weight t.Z t.U (sunRule.Q p k)
  else 0

def cost (t : Test) (X p k : Nat) : Int :=
  if support t X p k then
    (if LargePair t.U (sunRule.Q p k) then (t.den : Int) else 0) +
    (if Prime (sunRule.Q p k) ∧ ¬ok p k then (t.den : Int) else 0)
  else 0

theorem debit (t : Test) (X p k : Nat) :
    score t X p k - cost t X p k ≤ if hit X p k then (t.den : Int) else 0 := by
  unfold score cost
  by_cases hs : support t X p k
  · rw [ite_eq_left hs, ite_eq_left hs]
    have h := weight_bound t.Z hs.2.1 hs.2.2
    have hm : (0:Int) ≤ ↑(min (t.numerator p k) t.den) := by omega
    have h' := Int.mul_le_mul_of_nonneg_left h hm
    have hw := hs.1
    unfold hit
    by_cases hq : Prime (sunRule.Q p k) <;> by_cases hh : LargePair t.U (sunRule.Q p k) <;>
      by_cases ho : ok p k <;> simp [hq,hh,ho,hw] at h' ⊢ <;> omega
  · rw [ite_eq_right hs, ite_eq_right hs]
    split <;> omega

theorem aggregate (t : Test) (X p : Nat) (s : List Nat) :
    Transfer.total s (score t X p) - Transfer.total s (cost t X p) ≤
      (t.den : Int) * (select s (hit X p)).length := by
  induction s with
  | nil => simp [Transfer.total, select]
  | cons k s ih =>
    have h := debit t X p k
    by_cases hy : hit X p k <;>
      simp [Transfer.total, select, hy, Int.mul_add] at ih h ⊢ <;> omega


open Plan Plan.Data

def charge (t : Test) (X p : Nat) : Int :=
  Transfer.total (List.range (2*X+1)) (cost t X p)

def actual (t : Test) (X p : Nat) : Int :=
  Transfer.total (List.range (2*X+1)) (score t X p)

def count (t : Test) (X p : Nat) : Int :=
  (t.den : Int) * (raw 4 X p sunRule (ok p)).length

theorem actual_le (t : Test) (X p : Nat) :
    actual t X p - charge t X p ≤ count t X p :=
  aggregate t X p (List.range (2*X+1))

def need (a : Data) (j : Nat) :=
  2 * a.b j + quadraticCost a.rules (a.M (j+1)) (a.Z (j+1)) (2*a.X j)

theorem count_failed (t : Test) (X M Z b : Nat → Nat) (j : Nat) :
    let a := sunData X M Z b
    Transfer.exceptions (a.plan.nodes j) (count t (X j)) (fun _ => (t.den:Int) * need a j) =
      a.failures j := by
  intro a
  unfold failures Transfer.exceptions
  rw [tally_filter]
  have iff' (p : Nat) :
      count t (X j) p < (t.den : Int) * need a j ↔ a.shortfall j p := by
    have hp : 0 < (t.den : Int) := by have := t.pos; omega
    rw [count, Int.mul_lt_mul_left hp, Int.ofNat_lt]
    simp only [a, shortfall, sunData, need, List.mem_singleton, exists_eq_left]
    rfl
  congr 2
  funext p
  exact decide_eq_decide.mpr (iff' p)

/-- Exact discrepancy budget for one level. Its three summands respectively
measure sieve comparison error, model error and a positive-part deficit
after payment for semiprimes and forbidden linear prime conditions. -/
def error (t : Test) (a : Data) (j : Nat) (δ : Int) : Int :=
  let s := a.plan.nodes j
  let X := a.X j
  let D := charge t X
  Transfer.total s (fun p => Transfer.err (actual t X p - D p) (t.model p - D p)) +
  Transfer.total s (fun p => Transfer.err (t.model p - D p) (t.main p - D p)) +
  Transfer.total s (fun p => Transfer.slack ((t.den:Int) * need a j + δ - (t.main p - D p)))

theorem failure_bound (t : Test) (X M Z b : Nat → Nat) (j : Nat) (δ : Int) :
    let a := sunData X M Z b
    (a.failures j : Int) * δ ≤ error t a j δ := by
  intro a
  rw [← count_failed t X M Z b j]
  exact Transfer.accounting (a.plan.nodes j) δ
    (fun p => actual t (X j) p - charge t (X j) p)
    (fun p => t.model p - charge t (X j) p)
    (fun p => t.main p - charge t (X j) p) (count t (X j))
    (fun _ => (t.den:Int) * need a j) (fun p _ => actual_le t (X j) p)


/-- Sufficient discrepancy estimate for indefinite nontrivial linked
representations. Only the reduction is proved. In particular the fourth
premise here is a quantitative estimate that must come from analysis. -/
theorem linked_from_discrepancy {X M Z b : Nat → Nat} {m W : Nat}
    (h : (sunData X M Z b).Scale m W)
    (t : Nat → Test) (δ : Nat → Int) (hd : ∀ j, 0 < δ j)
    (he : ∀ j, ((4 * saving m j : Nat) : Int) *
        error (t j) (sunData X M Z b) j (δ j) ≤ (X j : Int)*δ j)
    (hpop : X 0 / saving m 0 + linearCost [sunRule] (M 0) (Z 0) (2*X 0)
        < ((sunData X M Z b).plan.population 0).length) :
    ∃ n u : Nat → Nat, ∀ j,
      2 ≤ u j ∧ u j < n j ∧ Composite (n j) ∧ Composite (n j + 1) ∧
      Prime (n j + u j) ∧ Prime (n j + (u j)^2) ∧
      n j + (u j)^2 = n (j+1) + u (j+1) ∧
      X j ≤ n j + u j ∧ n j + u j ≤ 2*X j ∧
      21*X j < 80*(u j-1) ∧ 16*(u j-1) < 5*X j := by
  refine linked_from_counts h (fun j => ?_) hpop
  have hb := failure_bound (t j) X M Z b j (δ j)
  have hfin := Int.le_trans (Int.mul_le_mul_of_nonneg_left hb
    (Int.natCast_nonneg (4 * saving m j))) (he j)
  rw [← Int.mul_assoc, Int.mul_le_mul_right (hd j), ← Int.natCast_mul,
    Int.ofNat_le] at hfin
  exact hfin

end
end Sun.Endpoint
