import Sun.Short

/-!
# Finite transference from signed errors to the count of failed shifts

The arithmetic outputs can be any finite list per shift. All three error
terms are explicit sums, with no assumption on their size. Each model
discrepancy uses one admissible sign per shift, independent of the output.
-/

namespace Sun.Transfer

open Lean.Grind Sun.Short
open Classical
noncomputable section
attribute [local instance] Semiring.natCast
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

def dir (x y : R) : R := if x ≤ y then 1 else -1

omit [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem allowed (x y : R) : dir x y = 1 ∨ dir x y = -1 := by
  unfold dir
  split <;> simp

def err (x y : R) : R := dir x y * (y-x)

theorem dominates (x y : R) : 0 ≤ err x y ∧ y-x ≤ err x y := by
  unfold err dir
  split <;> grind

def slack (z : R) : R := if 0 ≤ z then z else 0

theorem slack_bounds (z : R) : 0 ≤ slack z ∧ z ≤ slack z := by
  unfold slack
  split <;> grind

def total (s : List Nat) (f : Nat → R) : R := (s.map f).sum

def exceptions (s : List Nat) (count target : Nat → R) : Nat :=
  (s.filter fun h => decide (count h < target h)).length

/-- The three right-hand sums charge the signed sieve transfer,
the evaluation of its model, and deficient main terms. -/
theorem accounting (s : List Nat) (δ : R) (a b main count target : Nat → R)
    (h : ∀ i ∈ s, a i ≤ count i) :
    (exceptions s count target : R) * δ ≤
      total s (fun i => err (a i) (b i)) +
      total s (fun i => err (b i) (main i)) +
      total s (fun i => slack (target i + δ - main i)) := by
  induction s with
  | nil => simp [total, exceptions] <;> grind
  | cons i s ih =>
    have ha := h i (by simp)
    have hsub := ih (fun x hx => h x (by simp [hx]))
    have h1 := dominates (a i) (b i)
    have h2 := dominates (b i) (main i)
    have h3 := slack_bounds (target i + δ - main i)
    have add (f : Nat → R) : total (i :: s) f = f i + total s f := by
      simp [total]
    rw [add,add,add]
    by_cases hic : count i < target i
    · have hlen : exceptions (i::s) count target = exceptions s count target + 1 := by
        simp [exceptions, hic]
      rw [hlen]
      grind
    · have hlen : exceptions (i::s) count target = exceptions s count target := by
        simp [exceptions, hic]
      rw [hlen]
      grind

def primeCount (qs : List Nat) : Nat :=
  (qs.filter fun q => decide (Prime q)).length

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem count_eq (qs : List Nat) :
    (primeCount qs : R) = total qs primeIndicator := by
  induction qs with
  | nil => simp [primeCount, total] <;> grind
  | cons q qs ih =>
    have ht : total (q::qs) primeIndicator = primeIndicator q + total qs (R := R) primeIndicator := by
      simp [total]
    rw [ht, ← ih, primeIndicator]
    by_cases h : Prime q
    · have he : primeCount (q::qs) = primeCount qs + 1 := by simp [primeCount, h]
      rw [he, ite_eq_left h]
      grind
    · have he : primeCount (q::qs) = primeCount qs := by simp [primeCount, h]
      rw [he, ite_eq_right h]
      grind


/-- Accumulate the number-theoretic minorant on one list of outputs. -/
def actual (t : Bands) (ψ : Nat → R) (Z V Jend : Nat) (qs : List Nat) : R :=
  total qs (sieve t ψ Z V Jend)

theorem actual_le {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    (Z V Jend : Nat) (qs : List Nat) :
    actual t ψ Z V Jend qs ≤ (primeCount qs : R) := by
  rw [count_eq]
  induction qs with
  | nil => exact Std.le_refl _
  | cons n ns ih =>
    simp only [actual, total, List.map_cons, List.sum_cons] at *
    exact OrderedAdd.add_le_add (sieve_le_prime hψ Z V Jend n) ih

/-- The shift variable is fixed throughout each row. Repeated outputs in a
row count with multiplicity. The same finite argument also works for a
subsequence of odd arguments and for the divided polynomial. -/
theorem finite_short_average {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    (Z V Jend : Nat) (shifts : List Nat) (outputs : Nat → List Nat)
    (δ : R) (model main target : Nat → R) :
    let A := fun h => actual t ψ Z V Jend (outputs h)
    let count := fun h => (primeCount (outputs h) : R)
    (exceptions shifts count target : R) * δ ≤
      total shifts (fun h => err (A h) (model h)) +
      total shifts (fun h => err (model h) (main h)) +
      total shifts (fun h => slack (target h + δ - main h)) := by
  exact accounting shifts δ _ model main _ target (fun h _ => actual_le hψ Z V Jend (outputs h))

def squareRow (xs : List Nat) (h : Nat) : List Nat := xs.map fun x => x*x+h

/-- Coefficient 3/100, with the denominator cleared in the prime count,
the threshold, and both signed errors. This result bounds the failed rows
by explicit finite discrepancies. It does not assert asymptotic decay. -/
theorem three_percent {t : Bands} {ψ : Nat → R} (hψ : Cutoff t ψ)
    (Z V Jend : Nat) (xs shifts : List Nat) (δ : R)
    (model main expected : Nat → R) :
    let A := fun h => 100 * actual t ψ Z V Jend (squareRow xs h)
    let count := fun h => 100 * (primeCount (squareRow xs h) : R)
    let target := fun h => 3 * expected h
    (exceptions shifts count target : R) * δ ≤
      total shifts (fun h => err (A h) (100 * model h)) +
      total shifts (fun h => err (100 * model h) (100 * main h)) +
      total shifts (fun h => slack (target h + δ - 100 * main h)) := by
  intro A count target
  apply accounting shifts δ A (fun h => 100*model h) (fun h => 100*main h) count target
  intro h _
  exact OrderedRing.mul_le_mul_of_nonneg_left (actual_le hψ Z V Jend (squareRow xs h))
    (by grind)

end
end Sun.Transfer
