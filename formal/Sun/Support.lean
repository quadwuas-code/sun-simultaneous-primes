import Std

/-!
# Support for the transformed frequency

All factors denote nonnegative magnitudes. The product P·|ℓ| is denoted by
y. Thus n/T* = n·D₁·D₂/y when the denominators are nonzero.
-/

namespace Sun.Support

private theorem cancel_square {x y : Nat} (h : x*x ≤ y*y) : x ≤ y := by
  apply Nat.le_of_not_lt
  intro h'
  have hn := Nat.mul_le_mul h' h'
  rw [Nat.succ_mul, Nat.mul_succ] at hn
  omega

/-- The square support is bounded below by 1/2 and above by 1.
The first conclusion gives the sharp squared factor 50. The remaining
two bounds imply the enlarged cutoffs in Appendix A. -/
theorem frequency_window {n D₁ D₂ d b y : Nat}
    (hd : D₁ ≤ 2*d) (hd' : 2*d ≤ 5*D₁)
    (hb : D₂ ≤ b) (hb' : b ≤ 2*D₂)
    (lo : y*y ≤ 2*((n*d*b)*(n*d*b))) (hi : (n*d*b)*(n*d*b) ≤ y*y) :
    y*y ≤ 50*((n*D₁*D₂)*(n*D₁*D₂)) ∧
    y ≤ 8*(n*D₁*D₂) ∧ n*D₁*D₂ ≤ 2*y := by
  have h₁ : n*D₁*D₂ ≤ 2*(n*d*b) := by
    calc
      _ ≤ n*(2*d)*b := Nat.mul_le_mul (Nat.mul_le_mul_left n hd) hb
      _ = _ := by grind only
  have h₂ : n*d*b ≤ 5*(n*D₁*D₂) := by
    calc
      _ ≤ n*d*(2*D₂) := Nat.mul_le_mul_left _ hb'
      _ = n*(2*d)*D₂ := by grind only
      _ ≤ n*(5*D₁)*D₂ := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hd')
      _ = _ := by grind only
  have h₃ : y*y ≤ 50*((n*D₁*D₂)*(n*D₁*D₂)) := by
    calc
      _ ≤ _ := lo
      _ ≤ 2*((5*(n*D₁*D₂))*(5*(n*D₁*D₂))) :=
        Nat.mul_le_mul_left 2 (Nat.mul_le_mul h₂ h₂)
      _ = _ := by grind only
  refine ⟨h₃, cancel_square ?_, Nat.le_trans h₁ (Nat.mul_le_mul_left 2 (cancel_square hi))⟩
  calc
    _ ≤ _ := h₃
    _ ≤ 64*((n*D₁*D₂)*(n*D₁*D₂)) := Nat.mul_le_mul_right _ (by decide)
    _ = _ := by grind only

/-- An interior term meeting all three transformed congruences is lost at
the narrower lower endpoint. All fractions are cross-multiplied. -/
theorem omitted_term :
    let P := 4096
    let D₁ := 512
    let D₂ := 256
    let d := 994
    let b := 503
    let b' := 499
    let l := 2012
    let u := 250
    let n := 12
    let x := n*d*b
    let y := P*l
    D₁ ≤ 2*d ∧ 2*d ≤ 5*D₁ ∧ D₂ ≤ b ∧ b ≤ 2*D₂ ∧
    D₂ ≤ b' ∧ b' ≤ 2*D₂ ∧ Nat.Coprime b b' ∧
    (b*b'*u*u)%l = 0 ∧ (2*b'*u)%l = n ∧ (2*b*u)%l = 0 ∧
    y*y < 2*(x*x) ∧ x*x < y*y ∧
    4194304*(x*x) = 2223081*(y*y) ∧
    503*(n*D₁*D₂) = 96*y ∧ 4*(n*D₁*D₂) < y ∧ y < 8*(n*D₁*D₂) := by
  decide +kernel

end Sun.Support
