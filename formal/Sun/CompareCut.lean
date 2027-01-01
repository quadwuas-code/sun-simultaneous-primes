import Std

/-!
# Separating an order condition on two variables

At any fixed precision, restricting a matrix to equality of two integer
keys preserves the bound against independent sign tests. Average over the
parities of one digit at a time. Peeling off the first different digit
then handles the order test with a loss of just the number of digits.
No complex phases or additional coefficient growth are needed.
-/

namespace Sun.Compare
open Classical
noncomputable section

variable {α β : Type}

def sum (s : List α) (f : α → Int) : Int := (s.map f).sum

@[simp] theorem sum_nil (f : α → Int) : sum [] f = 0 := rfl

@[simp] theorem sum_cons (x : α) (s : List α) (f : α → Int) :
    sum (x::s) f = f x + sum s f := by simp [sum]

theorem sum_append (s t : List α) (f : α → Int) :
    sum (s ++ t) f = sum s f + sum t f := by simp [sum, List.sum_append]

theorem sum_congr {s : List α} {f g : α → Int} (h : ∀ x ∈ s, f x = g x) :
    sum s f = sum s g := by rw [sum, sum, List.map_congr_left h]

@[simp] theorem sum_zero (s : List α) : sum s (fun _ => 0) = 0 := by
  induction s <;> simp_all

theorem sum_add (s : List α) (f g : α → Int) :
    sum s (fun x => f x + g x) = sum s f + sum s g := by
  induction s <;> simp_all <;> omega

theorem sum_sub (s : List α) (f g : α → Int) :
    sum s (fun x => f x - g x) = sum s f - sum s g := by
  induction s <;> simp_all <;> omega

theorem sum_mul (s : List α) (f : α → Int) (c : Int) :
    sum s (fun x => f x * c) = sum s f * c := by
  induction s <;> simp_all [Int.add_mul]

theorem mul_sum (s : List α) (f : α → Int) (c : Int) :
    sum s (fun x => c * f x) = c * sum s f := by
  induction s <;> simp_all [Int.mul_add]

theorem swap (s : List α) (t : List β) (f : α → β → Int) :
    sum s (fun x => sum t (f x)) = sum t (fun y => sum s (fun x => f x y)) := by
  induction s <;> simp_all [sum_add]

def rect (s : List α) (t : List β) (K : α → β → Int) : Int :=
  sum s fun x => sum t (K x)

theorem rect_congr {s : List α} {t : List β} {K L : α → β → Int}
    (h : ∀ x ∈ s, ∀ y ∈ t, K x y = L x y) :
    rect s t K = rect s t L :=
  sum_congr fun x hx => sum_congr (h x hx)

theorem rect_add (s : List α) (t : List β) (K L : α → β → Int) :
    rect s t (fun x y => K x y + L x y) = rect s t K + rect s t L := by
  simp only [rect, sum_add]

/-- Uniform upper bound against two independent signs, allowing zero. -/
def Cut (s : List α) (t : List β) (K : α → β → Int) (C : Int) : Prop :=
  ∀ (f : α → Int) (g : β → Int), (∀ x, (f x).natAbs ≤ 1) →
    (∀ y, (g y).natAbs ≤ 1) → rect s t (fun x y => f x * g y * K x y) ≤ C

variable {s : List α} {t : List β} {K : α → β → Int} {C : Int}

theorem Cut.weaken (h : Cut s t K C) (f : α → Int) (g : β → Int)
    (hf : ∀ x, (f x).natAbs ≤ 1) (hg : ∀ y, (g y).natAbs ≤ 1) :
    Cut s t (fun x y => f x * g y * K x y) C := by
  intro a b ha hb
  have hh := h (fun x => a x * f x) (fun y => b y * g y)
    (fun x => by rw [Int.natAbs_mul]; exact Nat.mul_le_mul (ha x) (hf x))
    (fun y => by rw [Int.natAbs_mul]; exact Nat.mul_le_mul (hb y) (hg y))
  refine Int.le_trans (Int.le_of_eq (rect_congr ?_)) hh
  intros
  simp only
  ac_rfl

theorem Cut.plain (h : Cut s t K C) : rect s t K ≤ C := by
  simpa using h (fun _ => 1) (fun _ => 1) (fun _ => by decide) (fun _ => by decide)

private def bit (n : Nat) : Int := if n%2 = 0 then 1 else -1

private theorem bit_abs (n : Nat) : (bit n).natAbs ≤ 1 := by unfold bit; split <;> decide

/-- Common-key restrictions are contractions for independent sign tests. -/
theorem Cut.diagonal (h : Cut s t K C) (w : Nat) (u : α → Nat) (v : β → Nat)
    (hu : ∀ x ∈ s, u x < 2^w) (hv : ∀ y ∈ t, v y < 2^w) :
    rect s t (fun x y => if u x = v y then K x y else 0) ≤ C := by
  induction w generalizing u v K with
  | zero =>
    refine Int.le_trans (Int.le_of_eq (rect_congr ?_)) h.plain
    intro x hx y hy
    exact ite_eq_left (by have := hu x hx; have := hv y hy; omega)
  | succ w ih =>
    have hu' (x) (hx : x ∈ s) : u x / 2 < 2^w := by
      have := hu x hx; rw [Nat.pow_succ] at this; omega
    have hv' (y) (hy : y ∈ t) : v y / 2 < 2^w := by
      have := hv y hy; rw [Nat.pow_succ] at this; omega
    have h₁ := ih h _ _ hu' hv'
    have h₂ := ih (h.weaken (fun x => bit (u x)) (fun y => bit (v y))
      (fun _ => bit_abs _) (fun _ => bit_abs _)) _ _ hu' hv'
    have hh := Int.add_le_add h₁ h₂
    rw [← rect_add] at hh
    suffices rect s t (fun x y => if u x = v y then K x y else 0) +
        rect s t (fun x y => if u x = v y then K x y else 0) ≤ C + C by omega
    rw [← rect_add]
    refine Int.le_trans (Int.le_of_eq (rect_congr ?_)) hh
    intro x _ y _
    unfold bit
    split <;> split <;> try omega
    all_goals split <;> split <;> simp <;> omega

/-- An order comparison costs at most one sign test per bit in the bound. -/
theorem Cut.ordered (h : Cut s t K C) (w : Nat) (u : α → Nat) (v : β → Nat)
    (hu : ∀ x ∈ s, u x < 2^w) (hv : ∀ y ∈ t, v y < 2^w) :
    rect s t (fun x y => if v y ≤ u x then K x y else 0) ≤ ((w:Int)+1)*C := by
  induction w generalizing u v with
  | zero =>
    simp only [Int.natCast_zero, Int.zero_add, Int.one_mul]
    refine Int.le_trans (Int.le_of_eq (rect_congr ?_)) h.plain
    intro x hx y hy
    exact ite_eq_left (by have := hu x hx; have := hv y hy; omega)
  | succ w ih =>
    have hu' (x) (hx : x ∈ s) : u x / 2 < 2^w := by
      have := hu x hx; rw [Nat.pow_succ] at this; omega
    have hv' (y) (hy : y ∈ t) : v y / 2 < 2^w := by
      have := hv y hy; rw [Nat.pow_succ] at this; omega
    have h₁ := ih _ _ hu' hv'
    have h₂ := (h.weaken (fun x => if u x % 2 = 0 then -1 else 0)
      (fun y => if v y % 2 = 1 then 1 else 0)
      (fun _ => by split <;> decide) (fun _ => by split <;> decide)).diagonal w _ _ hu' hv'
    have hh := Int.add_le_add h₁ h₂
    rw [← rect_add] at hh
    rw [Int.natCast_succ, Int.add_mul, Int.one_mul]
    refine Int.le_trans (Int.le_of_eq (rect_congr ?_)) hh
    intro x _ y _
    split <;> split <;> split <;> try omega
    all_goals split <;> split <;> simp <;> omega

end
end Sun.Compare
