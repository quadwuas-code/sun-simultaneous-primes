import Std

/-!
# The common-root test for the weighted divisor estimate

Use the convention (a,b,c) ↦ a x² + 2bxy + c y². The certificate is valid
over the integers, including composite moduli and projective points where
neither coordinate is a unit. Primitivity is expressed by a Bézout identity.
-/

namespace Sun.Resultant

structure Form where
  a : Int
  b : Int
  c : Int
  deriving DecidableEq

def Form.eval (f : Form) (x y : Int) := f.a*x^2 + 2*f.b*x*y + f.c*y^2
def Form.det (f : Form) := f.a*f.c - f.b^2

def u (f g : Form) := f.b*g.c - f.c*g.b
def v (f g : Form) := f.c*g.a - f.a*g.c
def w (f g : Form) := f.a*g.b - f.b*g.a

def quartic (f g : Form) := (v f g)^2 - 4 * u f g * w f g

def Primitive (m x y : Int) : Prop := ∃ r s t : Int, r*x+s*y+t*m = 1

private theorem cancel_step {m x y z : Int} (p : Primitive m x y)
    (hx : m ∣ z*x) (hy : m ∣ z*y) : m ∣ z := by
  obtain ⟨r,s,t,h⟩ := p
  have eq : z = r*(z*x) + s*(z*y) + (t*z)*m := by
    calc
      z = (r*x+s*y+t*m)*z := by rw [h, Int.one_mul]
      _ = _ := by grind only
  rw [eq]
  exact Int.dvd_add (Int.dvd_add (Int.dvd_mul_of_dvd_right hx)
    (Int.dvd_mul_of_dvd_right hy)) (Int.dvd_mul_left _ _)

/-- Bézout cancellation applied twice, by induction on the two exponents. -/
theorem cancel_powers {m x y : Int} (p : Primitive m x y)
    (i j : Nat) (z : Int) (hx : m ∣ z*x^i) (hy : m ∣ z*y^j) : m ∣ z := by
  induction i generalizing z with
  | zero => simpa using hx
  | succ i ih =>
    have hx' : m ∣ (z*x)*x^i := by
      rw [show z*x*x^i = z*x^(i+1) by rw [Int.pow_succ]; grind only]
      exact hx
    have hy' : m ∣ (z*x)*y^j := by
      rw [show z*x*y^j = (z*y^j)*x by grind only]
      exact Int.dvd_mul_of_dvd_left hy
    have hxx := ih (z*x) hx' hy'
    clear hx hx' hy' ih
    induction j generalizing z with
    | zero => simpa using hy
    | succ j inner =>
      apply cancel_step p hxx
      have hxy : m ∣ z*y*x := by
        rw [show z*y*x = z*x*y by grind only]
        exact Int.dvd_mul_of_dvd_left hxx
      have hyy : m ∣ z*y*y^j := by
        rw [show z*y*y^j = z*y^(j+1) by rw [Int.pow_succ]; grind only]
        exact hy
      exact inner (z*y) hyy hxy

private theorem elim_x (f g : Form) (x y : Int) :
    quartic f g * x^4 =
      (f.c*g.eval x y - g.c*f.eval x y) * (v f g*x^2 + 2*u f g*x*y)
      - (4*x^2*u f g) * (g.b*f.eval x y - f.b*g.eval x y) := by
  simp only [Form.eval, quartic, u, v, w]
  grind only

private theorem elim_y (f g : Form) (x y : Int) :
    quartic f g * y^4 =
      (g.a*f.eval x y - f.a*g.eval x y) * (v f g*y^2 + 2*w f g*x*y)
      + (4*y^2*w f g) * (g.b*f.eval x y - f.b*g.eval x y) := by
  simp only [Form.eval, quartic, u, v, w]
  grind only

theorem common_zero {m x y : Int} {f g : Form} (p : Primitive m x y)
    (hf : m ∣ f.eval x y) (hg : m ∣ g.eval x y) : m ∣ quartic f g := by
  have lin (r s : Int) : m ∣ r*f.eval x y - s*g.eval x y :=
    Int.dvd_sub (Int.dvd_mul_of_dvd_right hf) (Int.dvd_mul_of_dvd_right hg)
  apply cancel_powers p 4 4
  · rw [elim_x f g x y]
    exact Int.dvd_sub (Int.dvd_mul_of_dvd_left (Int.dvd_sub
      (Int.dvd_mul_of_dvd_right hg) (Int.dvd_mul_of_dvd_right hf)))
      (Int.dvd_mul_of_dvd_right (lin _ _))
  · rw [elim_y f g x y]
    exact Int.dvd_add (Int.dvd_mul_of_dvd_left (lin _ _))
      (Int.dvd_mul_of_dvd_right (lin _ _))


private theorem square_nonneg (x : Int) : 0 ≤ x^2 := by
  have hx : 0 ≤ x ∨ x ≤ 0 := by omega
  rcases hx with h | h
  · rw [Int.pow_succ, Int.pow_one]
    exact Int.mul_nonneg h h
  · rw [show x^2 = (-x)*(-x) by grind only]
    exact Int.mul_nonneg (by omega) (by omega)

private theorem square_zero (x : Int) (h : x^2 = 0) : x = 0 := by
  rw [Int.pow_succ, Int.pow_one, Int.mul_eq_zero] at h
  exact h.elim id id

private theorem orthogonal (f g : Form) :
    f.a^2 * quartic f g =
      (f.a * v f g + 2*f.b*w f g)^2 + 4*f.det*(w f g)^2 := by
  simp only [Form.det, quartic, v, w, u]
  grind only

private theorem equal_forms {f g : Form} (ha : 0 < f.a) (ha' : 0 < g.a)
    (hd : 0 < f.det) (same : f.det = g.det)
    (hv : v f g = 0) (hw : w f g = 0) : f = g := by
  have h1 : f.a*g.b = f.b*g.a := by unfold w at hw; omega
  have h2 : f.a*g.c = f.c*g.a := by unfold v at hv; omega
  have scales : f.det * f.a^2 = f.det * g.a^2 := by
    calc
      f.det * f.a^2 = g.det * f.a^2 := by rw [same]
      _ = f.a*g.c*(f.a*g.a) - (f.a*g.b)^2 := by unfold Form.det; grind only
      _ = f.det * g.a^2 := by rw [h1,h2]; unfold Form.det; grind only
  have eqsq := Int.eq_of_mul_eq_mul_left (by omega : f.det ≠ 0) scales
  have hprod : (f.a + g.a) * (f.a - g.a) = 0 := by
    rw [show (f.a+g.a)*(f.a-g.a) = f.a^2-g.a^2 by grind only, eqsq]; omega
  have he : g.a = f.a := by rw [Int.mul_eq_zero] at hprod; omega
  rw [he, Int.mul_comm f.b f.a] at h1
  rw [he, Int.mul_comm f.c f.a] at h2
  have hb := Int.eq_of_mul_eq_mul_left (by omega : f.a ≠ 0) h1
  have hc := Int.eq_of_mul_eq_mul_left (by omega : f.a ≠ 0) h2
  cases f; cases g; simp_all

/-- A distinct pair of positive definite forms of equal determinant
has a nonzero integral resultant. The divisor estimate uses this fact. -/
theorem off_diagonal {f g : Form} (ha : 0 < f.a) (ha' : 0 < g.a)
    (hd : 0 < f.det) (same : f.det = g.det) (hne : f ≠ g) :
    0 < quartic f g := by
  have he := orthogonal f g
  have h1 := square_nonneg (f.a * v f g + 2*f.b*w f g)
  have hd4 : 0 < 4*f.det := by omega
  have h2 := Int.mul_nonneg (Int.le_of_lt hd4) (square_nonneg (w f g))
  apply Classical.byContradiction
  intro h
  have hh : f.a^2 * quartic f g ≤ 0 := by
    have hh' := Int.mul_le_mul_of_nonneg_left (show quartic f g ≤ 0 by omega) (square_nonneg f.a)
    simpa using hh'
  have h3 : 4*f.det*(w f g)^2 = 0 := by omega
  have hz : (w f g)^2 = 0 := by rw [Int.mul_eq_zero] at h3; omega
  have hw := square_zero _ hz
  have ht := square_zero (f.a * v f g + 2*f.b*w f g) (by omega)
  rw [hw, Int.mul_zero, Int.add_zero, Int.mul_eq_zero] at ht
  exact hne (equal_forms ha ha' hd same (by omega) hw)

theorem corrected_test {m x y : Int} {f g : Form}
    (ha : 0 < f.a) (ha' : 0 < g.a) (hd : 0 < f.det)
    (same : f.det = g.det) (hne : f ≠ g)
    (p : Primitive m x y) (hf : m ∣ f.eval x y) (hg : m ∣ g.eval x y) :
    0 < quartic f g ∧ m ∣ quartic f g :=
  ⟨off_diagonal ha ha' hd same hne, common_zero p hf hg⟩

theorem mod_five_counterexample :
    let f : Form := ⟨2, 1, 1⟩
    let g : Form := ⟨1, 0, 1⟩
    f.det = 1 ∧ g.det = 1 ∧ Primitive 5 1 2 ∧
    5 ∣ f.eval 1 2 ∧ 5 ∣ g.eval 1 2 ∧
    (v f g)^2 - 2*u f g*w f g = 3 ∧ quartic f g = 5 := by
  exact ⟨by decide, by decide, ⟨1, 0, 0, by decide⟩, by decide, by decide,
    by decide, by decide⟩

end Sun.Resultant
