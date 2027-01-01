import Std

/-!
# Exact exponent arithmetic for the short-shift sieve

One unit is 10⁻⁶ / d. Use arbitrary positive d so the linear bounds also
apply between tabulated rows, after clearing denominators. The parameter
n is the numerator of ν₀. The three Type I comparisons and Type II
comparison themselves are analytic estimates and are not asserted here.
-/

namespace Sun.Short.Exponents

/-- Margins for a pair of factors in Proposition 2.2, with η charged
once in each inequality. Denominators 4 and 2 are cleared. -/
def TwoFactor (d n x y m₁ m₂ m₃ : Int) : Prop :=
  x + n + 5*d + m₁*d ≤ 500000*d ∧
  4*y + 3*n + 4*(5*d + m₂*d) ≤ 1500000*d ∧
  5*x + 6*y + 2*(5*d + m₃*d) ≤ 4000000*d

def Cutoffs (d n v w b u z : Int) : Prop :=
  v = n + 100*d ∧ 2*w = 500000*d - v ∧
  b = 500000*d - 2*v ∧ u = 2*w - 100*d ∧ z = w - v

/-- The margin constants are the minima over the whole closed interval.
The upper Type II endpoint always has margin 45·10⁻⁶. -/
def Margins (d n v w b u z : Int) : Prop :=
  0 < z ∧ 2*z < w ∧ w < 2*v ∧ v < w ∧ w < b ∧ b < u ∧
  2*z ≥ v + 39600*d ∧ v + z = w ∧
  2*w = u + 100*d ∧ 2*b + u + 600*d ≤ 1000000*d ∧ 3*b < 1000000*d ∧
  v - n - 5*d = 95*d ∧ 500000*d - n - 2*(5*d+w) = 2*(45*d) ∧
  3*v + 5*d + 154695*d ≤ 500000*d ∧
  u + v + 5*d + 95*d = 500000*d ∧
  2*v + 5*d + 19795*d ≤ 250000*d ∧
  500000*d + 2*v + 9800*d ≤ 740000*d ∧
  6*(n+2*5*d) < 1000000*d ∧
  TwoFactor d n u (2*v) 195 58545 347395 ∧
  TwoFactor d n (b+v) b 95 195 100845

theorem uniform_transfer {d n v w b u z : Int}
    (hd : 0 < d) (hl : 100000*d ≤ n) (hh : n ≤ 115000*d)
    (hc : Cutoffs d n v w b u z) :
    Margins d n v w b u z := by
  unfold Cutoffs at hc
  unfold Margins TwoFactor
  repeat' first | constructor | omega

/-- Monotonicity of the transfer constraints permits smaller factors
and a smaller actual ν than the worst endpoint ν₀. -/
theorem two_factor_down {d n x y a b ν m₁ m₂ m₃ : Int}
    (h : TwoFactor d n x y m₁ m₂ m₃) (ha : a ≤ x) (hb : b ≤ y) (hn : ν ≤ n) :
    TwoFactor d ν a b m₁ m₂ m₃ := by
  unfold TwoFactor at *
  omega

/-- Explicitly retain the Type II endpoints after a simultaneous
perturbation of ν and the factor sizes by at most 20·10⁻⁶ each. -/
theorem typeII_perturbation {d n v w b u z ν t : Int}
    (h : Margins d n v w b u z)
    (hn : ν ≤ n + 20*d) (hlo : v - 20*d ≤ t) (hhi : t ≤ w + 20*d) :
    ν + 5*d < t ∧ 2*t + ν + 2*5*d < 500000*d ∧ 6*(ν + 2*5*d) < 1000000*d := by
  unfold Margins at h
  omega

def Row (beta n v w b u z : Int) : Prop :=
  n = 500000 - 1000*beta ∧ Cutoffs 1 n v w b u z ∧ Margins 1 n v w b u z

private theorem row {β n v w b u z : Int} (hb : n = 500000 - 1000*β)
    (hl : 100000 ≤ n) (hh : n ≤ 115000) (hc : Cutoffs 1 n v w b u z) :
    Row β n v w b u z :=
  ⟨hb, hc, uniform_transfer (by decide) (by omega) (by omega) hc⟩

theorem four_rows :
    Row 385 115000 115100 192450 269800 384800 77350 ∧
    Row 387 113000 113100 193450 273800 386800 80350 ∧
    Row 390 110000 110100 194950 279800 389800 84850 ∧
    Row 400 100000 100100 199950 299800 399800 99850 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> apply row <;> (try unfold Cutoffs) <;> decide

/-- The low-pair exclusion is internal to the Type II interval. -/
theorem low_pair {d n v w b u z x y : Int}
    (h : Margins d n v w b u z)
    (hx : z ≤ x ∧ 2*x < w) (hy : z ≤ y ∧ 2*y < w) :
    v < x + y ∧ x + y < w := by
  unfold Margins at h
  omega

/-!
Numerical *endpoint* comparisons, with the exact integers copied from
scales_checks.txt and audits/checks.txt. These comparisons do not
establish that the enclosures bound the simplex integrals.
-/
def EndpointCheck (k l h l' h' lo hi lo' hi' : Nat) : Prop :=
  let D := 80000 * 10^24
  let E := 320000 * 10^24
  lo * D ≤ l * 10^6 ∧ l * 10^6 < (lo+1) * D ∧
  (hi-1) * D < h * 10^6 ∧ h * 10^6 ≤ hi * D ∧
  lo' * E ≤ l' * 10^8 ∧ l' * 10^8 < (lo'+1) * E ∧
  (hi'-1) * E < h' * 10^8 ∧ h' * 10^8 ≤ hi' * E ∧
  l * E < l' * D ∧ l' ≤ h' ∧ h' * D < h * E ∧
  2000 * l > (2*k+1) * D ∧ (2*k+1)*999 ≥ 2*k*1000 + 359

theorem endpoints_385 :
    EndpointCheck 30
      2503895586701592847696919639 3216065240006348033227724412
      11421130386051242320699875191 11458668512982953215184951213
      31298 40201 3569103 3580834 := by unfold EndpointCheck; decide

theorem endpoints_387 :
    EndpointCheck 80
      7140347474784283736360096474 7753293514450712579976507202
      29770748051953619610436907443 29803743883653191930952659867
      89254 96917 9303358 9313670 := by unfold EndpointCheck; decide

theorem endpoints_390 :
    EndpointCheck 160
      12865765132549761984120090089 13351677272664256410721960892
      52420797613243612097860992409 52448841303616673262475758814
      160822 166896 16381499 16390263 := by unfold EndpointCheck; decide

theorem endpoints_400 :
    EndpointCheck 320
      26056591856622508474170101114 26258289402437292212477997773
      104619119003400703183886734678 104639903787310763661581495152
      325707 328229 32693474 32699970 := by unfold EndpointCheck; decide

end Sun.Short.Exponents
