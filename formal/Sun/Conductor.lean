import Sun.Chain

/-!
# Uniform losses from the exceptional conductor

The conductor can change from one level to the next. A single size test on
a squarefree integer gives explicit bounds on both the number of obstructed
parents and the number of obstructed children of *any* parent. All constants
are independent of the scale. A missing conductor is encoded by 1.
-/

namespace Sun.Chain.Conductor

open Obstruction Plan
noncomputable section

/-- Coefficient cost for a fixed finite family. -/
def cost (rs : List Rule) := total rs fun r => 2*r.slope+4

/-- Constant from the elementary divisor bound with exponent 16. -/
def K : Nat := (2^16)^(2^16)

def threshold (rs : List Rule) (L : Nat) := 256 * K * (cost rs * L)^8

/-- Finite arithmetic conclusion from a lower bound on the conductor.
Here Z is a lower approximation to its fourth root within a factor of 2. -/
theorem absorb_tau {M Z L : Nat} (h : 0 < M) (hq : Squarefree M)
    (hlo : 256 * K * L^8 ≤ M) (hhi : M < (2*Z)^4) :
    tau M * tau M * L ≤ Z := by
  have hd : (tau M)^16 ≤ M*K := by unfold K; exact divisor_bound 16 h hq
  have hx : M^2 ≤ 256 * Z^8 := by
    have hu := Nat.pow_le_pow_left (Nat.le_of_lt hhi) 2
    rw [← Nat.pow_mul, show 4*2=8 by decide, Nat.mul_pow] at hu
    exact hu
  have scaled : 256 * (tau M * tau M * L)^8 ≤ 256 * Z^8 := by
    calc
      _ = 256 * ((tau M)^16 * L^8) := by
        rw [Nat.mul_pow, ← Nat.pow_two, ← Nat.pow_mul]
      _ ≤ 256 * (M*K * L^8) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hd)
      _ = M * (256 * K * L^8) := by
        rw [Nat.mul_assoc M K, Nat.mul_left_comm 256 M, ← Nat.mul_assoc 256]
      _ ≤ M * M := Nat.mul_le_mul_left _ hlo
      _ = M^2 := (Nat.pow_two M).symm
      _ ≤ _ := hx
  exact (Nat.pow_le_pow_iff_left (by decide : 8 ≠ 0)).mp
    (Nat.le_of_mul_le_mul_left scaled (by decide))

private theorem floor_control {Z X : Nat} (h : Z ≤ X) (r : Rule) :
    ((2*X / Z + 1) + (r.slope * (2*X) / Z + 1))*Z ≤ (2*r.slope+4)*X := by
  have h1 := Nat.div_mul_le_self (2*X) Z
  have h2 := Nat.div_mul_le_self (r.slope*(2*X)) Z
  rw [show r.slope*(2*X) = (2*r.slope)*X by ac_rfl] at h2 ⊢
  rw [Nat.add_mul, Nat.add_mul, Nat.add_mul, Nat.add_mul, Nat.one_mul]
  omega

theorem quadratic_budget (rs : List Rule) {M Z L X : Nat}
    (hz : 0 < Z) (hzx : Z ≤ X) (small : tau M * tau M * (cost rs * L) ≤ Z) :
    quadraticCost rs M Z (2*X) * L ≤ X := by
  unfold quadraticCost
  split
  · simp
  apply Nat.le_of_mul_le_mul_right _ hz
  rw [Nat.mul_right_comm, Nat.mul_comm (total _ _), ← total_scale]
  have he : total rs (fun r => Z * (tau M * (tau M *
      ((2*X / Z + 1) + (r.slope * (2*X) / Z + 1))))) ≤
      (tau M * tau M * X)*cost rs := by
    unfold cost
    rw [← total_scale]
    apply total_mono
    intro r _
    calc
      _ = (tau M * tau M) * (((2*X / Z + 1) +
        (r.slope * (2*X) / Z + 1))*Z) := by ac_rfl
      _ ≤ (tau M * tau M)*((2*r.slope+4)*X) :=
        Nat.mul_le_mul_left _ (floor_control hzx r)
      _ = _ := by ac_rfl
  apply Nat.le_trans (Nat.mul_le_mul_right L he)
  rw [show tau M * tau M * X * cost rs * L = X * (tau M * tau M * (cost rs * L)) by ac_rfl]
  exact Nat.mul_le_mul_left X small


theorem linear_le_quadratic (rs : List Rule) (M Z N : Nat) :
    linearCost rs M Z N ≤ quadraticCost rs M Z N := by
  unfold linearCost quadraticCost
  split
  · exact Nat.le_refl _
  apply total_mono
  intro r _
  cases tau M with
  | zero => simp
  | succ q =>
    apply Nat.mul_le_mul_left
    apply Nat.le_trans (Nat.le_add_left _ _)
    exact Nat.le_mul_of_pos_left _ (Nat.succ_pos q)

/-- A single numerical test controls the two losses. The modulus may be
1. No local distribution of the primes in its residue classes is required. -/
theorem costs (rs : List Rule) {M Z L X : Nat} (hL : 0 < L)
    (hz : 0 < Z) (hl : Z*Z*(Z*Z) ≤ M) (hu : M < (2*Z)^4)
    (hm : M ≤ X*X) (hc : M = 1 ∨ Squarefree M ∧ threshold rs L ≤ M) :
    linearCost rs M Z (2*X) ≤ X/L ∧ quadraticCost rs M Z (2*X) ≤ X/L := by
  suffices h : quadraticCost rs M Z (2*X) ≤ X/L from
    ⟨Nat.le_trans (linear_le_quadratic rs M Z (2*X)) h,h⟩
  rcases hc with rfl | ⟨hq, hcost⟩
  · simp [quadraticCost]
  have hzz := Nat.mul_pos hz hz
  have hp := Nat.lt_of_lt_of_le (Nat.mul_pos hzz hzz) hl
  have hh : Z^2 ≤ X^2 := by
    rw [Nat.pow_two, Nat.pow_two]
    exact Nat.le_trans (Nat.le_mul_of_pos_right _ hzz) (Nat.le_trans hl hm)
  have hzx := (Nat.pow_le_pow_iff_left (by decide : 2 ≠ 0)).mp hh
  exact (Nat.le_div_iff_mul_le hL).mpr
    (quadratic_budget rs hz hzx (absorb_tau hp hq hcost hu))

/-- If L is logarithmic to any fixed power, the conductor lower threshold
is also logarithmic to a fixed power. This explicit identity will be used
to instantiate the only size condition on the exceptional character. -/
theorem threshold_pow (rs : List Rule) (C B A : Nat) :
    threshold rs (C * B^A) = threshold rs C * B^(A*8) := by
  unfold threshold
  rw [← Nat.mul_assoc (cost rs), Nat.mul_pow, Nat.pow_mul,
    ← Nat.mul_assoc (256 * K)]

end
end Sun.Chain.Conductor
