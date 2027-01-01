import Sun.Chain
import Sun.Resultant

/-!
# Reduction of binary forms for the fixed determinant count

We use the form and determinant conventions of `Sun.Resultant`. The
descent by shears and quarter-turns works over the integers. The bounds
below are squared versions of the parameter ranges in Section 5, so no
rounding convention for square roots is required.
-/

namespace Sun.Determinant

open Sun.Resultant Sun.Chain

/-- An integer change of variables, written in row order. -/
structure Matrix where
  x : Int
  w : Int
  s : Int
  y : Int
  deriving DecidableEq

def Matrix.det (G : Matrix) := G.x*G.y - G.s*G.w

def Matrix.mul (G H : Matrix) : Matrix :=
  ⟨G.x*H.x+G.w*H.s, G.x*H.w+G.w*H.y, G.s*H.x+G.y*H.s, G.s*H.w+G.y*H.y⟩

def change (A : Form) (G : Matrix) : Form :=
  ⟨A.eval G.x G.s, A.a*G.x*G.w + A.b*(G.x*G.y+G.w*G.s) + A.c*G.s*G.y,
   A.eval G.w G.y⟩

theorem Matrix.det_mul (G H : Matrix) : (G.mul H).det = G.det * H.det := by
  simp only [Matrix.det, Matrix.mul]
  grind only

theorem det_change (A : Form) (G : Matrix) :
    (change A G).det = A.det * G.det^2 := by
  simp only [Form.det, change, Form.eval, Matrix.det]
  grind only

theorem change_mul (A : Form) (G H : Matrix) :
    change A (G.mul H) = change (change A G) H := by
  simp only [change, Form.eval, Matrix.mul, Form.mk.injEq]
  grind only

def Reduced (A : Form) : Prop :=
  0 < A.a ∧ A.a ≤ A.c ∧ -A.a ≤ 2*A.b ∧ 2*A.b ≤ A.a

/-- No common positive divisor greater than one of the polynomial coefficients. -/
def PrimitiveForm (A : Form) : Prop :=
  ∀ m : Nat, 1 < m → (m : Int) ∣ A.a → (m : Int) ∣ 2*A.b → (m : Int) ∣ A.c → False

private theorem centered (a b : Int) (ha : 0 < a) :
    ∃ t : Int, -a ≤ 2*(b+a*t) ∧ 2*(b+a*t) ≤ a := by
  have he := Int.emod_add_mul_ediv b a
  have hl := Int.emod_nonneg b (show a ≠ 0 by omega)
  have hu := Int.emod_lt_of_pos b ha
  by_cases h : 2*(b%a) ≤ a
  · refine ⟨-(b/a), ?_⟩
    rw [Int.mul_neg]
    omega
  · refine ⟨-(b/a)-1, ?_⟩
    rw [Int.mul_sub, Int.mul_neg, Int.mul_one]
    omega

private def shear (A : Form) (t : Int) : Form :=
  ⟨A.a, A.b+A.a*t, A.a*t^2+2*A.b*t+A.c⟩

private def turn (A : Form) : Form := ⟨A.c, -A.b, A.a⟩

private theorem reduce_aux (n : Nat) (B : Form) (ha : 0 < B.a) (hd : 0 < B.det)
    (hn : B.a.toNat = n) :
    ∃ A G, Reduced A ∧ Matrix.det G = 1 ∧ change A G = B := by
  induction n using Nat.strongRecOn generalizing B with
  | ind n ih =>
    obtain ⟨t,hl,hu⟩ := centered B.a B.b ha
    let C := shear B t
    let H : Matrix := ⟨1,-t,0,1⟩
    have hc : C.det = B.det := by
      simp only [C, shear, Form.det]
      grind only
    have hi : change C H = B := by
      cases B
      simp only [C, shear, H, change, Form.eval, Form.mk.injEq]
      grind only
    have hh : H.det = 1 := by simp [H, Matrix.det]
    by_cases h : C.a ≤ C.c
    · exact ⟨C,H,⟨ha,h,hl,hu⟩,hh,hi⟩
    have ha' : C.a = B.a := rfl
    have hc' : 0 < C.c := by
      have hs : 0 ≤ C.b^2 := by
        rw [Int.pow_succ, Int.pow_one]
        by_cases hb : 0 ≤ C.b
        · exact Int.mul_nonneg hb hb
        · rw [← Int.neg_mul_neg C.b C.b]
          exact Int.mul_nonneg (by omega) (by omega)
      have : 0 < C.a * C.c := by unfold Form.det at hc hd; omega
      rw [← Int.mul_lt_mul_left (show 0 < C.a by omega), Int.mul_zero]
      exact this
    have ht : (turn C).det = C.det := by
      simp only [turn, Form.det]
      grind only
    obtain ⟨A,G,hA,hG,he⟩ := ih C.c.toNat (by omega) (turn C) hc'
      (by rw [ht,hc]; exact hd) rfl
    let J : Matrix := ⟨0,1,-1,0⟩
    have hj : J.det = 1 := by decide
    have hj' : change (turn C) J = C := by
      simp only [turn, change, Form.eval, J]
      generalize C = D
      cases D
      simp only [Form.mk.injEq]
      grind only
    refine ⟨A,(G.mul J).mul H,hA,?_,?_⟩
    · simp [Matrix.det_mul,hG,hj,hh]
    · rw [change_mul,change_mul,he,hj',hi]

/-- Constructive Gauss reduction by descent on the leading coefficient.
No choice of a shortest vector or basis extension theorem is required. -/
theorem reduction (B : Form) (ha : 0 < B.a) (hd : 0 < B.det) :
    ∃ A G, Reduced A ∧ A.det = B.det ∧ Matrix.det G = 1 ∧ change A G = B := by
  obtain ⟨A,G,hA,hG,he⟩ := reduce_aux B.a.toNat B ha hd rfl
  refine ⟨A,G,hA,?_,hG,he⟩
  rw [← he,det_change,hG]
  simp

theorem primitive_of_change (A : Form) (G : Matrix) (h : PrimitiveForm (change A G)) :
    PrimitiveForm A := by
  intro m hm ha hb hc
  have hd (x y : Int) : (m : Int) ∣ A.eval x y :=
    Int.dvd_add (Int.dvd_add (Int.dvd_mul_of_dvd_left ha)
      (Int.dvd_mul_of_dvd_left (Int.dvd_mul_of_dvd_left hb))) (Int.dvd_mul_of_dvd_left hc)
  apply h m hm (hd G.x G.s) _ (hd G.w G.y)
  change (m : Int) ∣ 2*(A.a*G.x*G.w + A.b*(G.x*G.y+G.w*G.s) + A.c*G.s*G.y)
  rw [show 2*(A.a*G.x*G.w + A.b*(G.x*G.y+G.w*G.s) + A.c*G.s*G.y) =
    A.a*(2*G.x*G.w) + 2*A.b*(G.x*G.y+G.w*G.s) + A.c*(2*G.s*G.y) by grind only]
  exact Int.dvd_add (Int.dvd_add (Int.dvd_mul_of_dvd_left ha)
    (Int.dvd_mul_of_dvd_left hb)) (Int.dvd_mul_of_dvd_left hc)

theorem prime_split {p : Nat} {x y : Int} (hp : Prime p) (h : (p : Int) ∣ x*y) :
    (p : Int) ∣ x ∨ (p : Int) ∣ y := by
  have hn := Int.natAbs_dvd_natAbs.mpr h
  rw [Int.natAbs_mul] at hn
  change p ∣ x.natAbs * y.natAbs at hn
  obtain ⟨a,b,ha,hb,hab⟩ := Nat.dvd_mul.mp hn
  rcases hp.2 a (hab ▸ Nat.dvd_mul_right a b) with h1 | h2
  · rw [h1, Nat.one_mul] at hab
    exact .inr (Int.natAbs_dvd_natAbs.mp (show p ∣ y.natAbs by rwa [← hab]))
  · exact .inl (Int.natAbs_dvd_natAbs.mp (show p ∣ x.natAbs by rwa [← h2]))

theorem sq_nonneg (x : Int) : 0 ≤ x^2 := by
  rw [Int.pow_succ, Int.pow_one]
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · rw [← Int.neg_mul_neg x x]
    exact Int.mul_nonneg (by omega) (by omega)

/-- When the first diagonal is a large odd prime, a nontrivial content
would force its square to divide the determinant. In this range we can
keep even the primes that divide the determinant. -/
theorem primitive_large {d : Nat} {B : Form} (hp : Prime d) (ho : 2 < d)
    (ha : B.a = d) (hd : 0 < B.det) (hb : B.det < (d : Int)^2) :
    PrimitiveForm B := by
  intro m hm hma hmb hmc
  rw [ha] at hma
  have he := hp.2 _ (Int.natCast_dvd_natCast.mp hma)
  have hmd : m = d := by omega
  subst m
  have hdb : (d : Int) ∣ B.b := by
    rcases prime_split hp hmb with h | h
    · have := Int.le_of_dvd (by decide : (0 : Int) < 2) h
      omega
    · exact h
  have hs : (d : Int)^2 ∣ B.det := by
    rw [Form.det,ha,Int.pow_succ,Int.pow_one,Int.pow_succ,Int.pow_one]
    exact Int.dvd_sub (Int.mul_dvd_mul (Int.dvd_refl _) hmc) (Int.mul_dvd_mul hdb hdb)
  exact (Int.not_le.mpr hb) (Int.le_of_dvd hd hs)

theorem cross_bound {A : Form} (h : Reduced A) : 4*A.b^2 ≤ A.a^2 := by
  obtain ⟨_,_,hl,hu⟩ := h
  have he := Int.mul_nonneg (show 0 ≤ A.a - 2*A.b by omega) (show 0 ≤ A.a + 2*A.b by omega)
  rw [show (A.a - 2*A.b)*(A.a + 2*A.b) = A.a^2 - 4*A.b^2 by grind only] at he
  omega

theorem leading_bound {A : Form} (h : Reduced A) : 3*A.a^2 ≤ 4*A.det := by
  have hb := cross_bound h
  have h1 := Int.mul_le_mul_of_nonneg_left h.2.1 (Int.le_of_lt h.1)
  rw [show A.a*A.a = A.a^2 by grind only] at h1
  unfold Form.det
  omega

theorem complete (A : Form) (x s : Int) :
    A.a * A.eval x s = (A.a*x + A.b*s)^2 + A.det * s^2 := by
  unfold Form.eval Form.det
  grind only

theorem x_bound {A : Form} (h : Reduced A) (x s : Int) : A.a*x^2 ≤ 2*A.eval x s := by
  have hb := cross_bound h
  have hl := leading_bound h
  have hh : 0 ≤ 2*A.det - 2*A.b^2 := by have := sq_nonneg A.b; omega
  have hn := Int.mul_nonneg hh (sq_nonneg s)
  have hx := sq_nonneg (A.a*x + 2*A.b*s)
  have he : A.a * (2*A.eval x s) - A.a * (A.a*x^2) =
      (A.a*x + 2*A.b*s)^2 + (2*A.det - 2*A.b^2)*s^2 := by
    unfold Form.eval Form.det
    grind only
  rw [← Int.mul_le_mul_left h.1]
  omega

theorem off_diagonal (A : Form) (G : Matrix) (hG : G.det = 1) :
    G.s * (change A G).b = (change A G).a*G.y - (A.a*G.x+A.b*G.s) := by
  have he : (change A G).a*G.y - G.s*(change A G).b = (A.a*G.x+A.b*G.s)*G.det := by
    simp only [change, Form.eval, Matrix.det]
    grind only
  rw [hG,Int.mul_one] at he
  omega

theorem s_ne_zero {A : Form} {G : Matrix} (h : Reduced A) (hG : G.det = 1)
    (hd : 4*A.det < 3*(change A G).a^2) : G.s ≠ 0 := by
  intro hs
  have hxy : G.x*G.y = 1 := by simpa [Matrix.det,hs] using hG
  have hx : G.x^2 = 1 := by
    have hu := Int.dvd_mul_right G.x G.y
    rw [hxy] at hu
    have ht := Nat.eq_one_of_dvd_one (Int.natAbs_dvd_natAbs.mpr hu)
    have : G.x = 1 ∨ G.x = -1 := by omega
    rcases this with hx | hx <;> rw [hx] <;> decide
  have hae : (change A G).a = A.a := by simp [change,Form.eval,hs,hx]
  rw [hae] at hd
  exact Int.not_le.mpr hd (leading_bound h)

theorem y_bound (A : Form) (G : Matrix) (hG : G.det = 1) (hd : 0 < A.det) :
    ((change A G).a*G.y)^2 ≤ 2*(G.s*(change A G).b)^2 + 2*(A.a*(change A G).a) := by
  have he := off_diagonal A G hG
  have hc : A.a * (change A G).a = (A.a*G.x+A.b*G.s)^2 + A.det*G.s^2 := complete A _ _
  have h0 := Int.mul_nonneg (Int.le_of_lt hd) (sq_nonneg G.s)
  have hb := sq_nonneg (G.s*(change A G).b - (A.a*G.x + A.b*G.s))
  have ht : ((change A G).a * G.y)^2 =
      2*(G.s*(change A G).b)^2 + 2*(A.a*G.x+A.b*G.s)^2 -
      (G.s*(change A G).b - (A.a*G.x + A.b*G.s))^2 := by
    rw [he]
    grind only
  omega

/-- Coordinates of a reduced representative. The relation on x,y determines
the fourth entry w uniquely. Every variable in these inequalities is integral. -/
structure Representative (h : Int) (B A : Form) (G : Matrix) : Prop where
  reduced : Reduced A
  primitive : PrimitiveForm A
  determinant : A.det = h
  oriented : G.det = 1
  represents : change A G = B
  smallLeading : 3*A.a^2 ≤ 4*h
  nonzero : G.s ≠ 0
  inverse : G.s ∣ G.x*G.y-1
  fourth : G.w = (G.x*G.y-1)/G.s
  completion : A.a*B.a = (A.a*G.x+A.b*G.s)^2 + h*G.s^2
  linear : G.s*B.b = B.a*G.y-(A.a*G.x+A.b*G.s)
  boundS : h*G.s^2 ≤ A.a*B.a
  boundX : A.a*G.x^2 ≤ 2*B.a
  boundY : (B.a*G.y)^2 ≤ 2*(G.s*B.b)^2 + 2*(A.a*B.a)

/-- The full integer reduction in the range of the fixed determinant estimate.
The other diagonal may be arbitrary, provided the determinant is positive. -/
theorem representative {B : Form} {d : Nat} {h : Int} (hp : Prime d) (ho : 2 < d)
    (ha : B.a = d) (hh : B.det = h) (hpos : 0 < h) (hsize : 4*h < 3*(d : Int)^2) :
    ∃ A G, Representative h B A G := by
  obtain ⟨A,G,hA,hD,hG,hB⟩ := reduction B (by omega) (by omega)
  have hdet := hD.trans hh
  have hpr := primitive_large hp ho ha (by omega) (by have := sq_nonneg d; omega)
  have hs := s_ne_zero hA hG (by rw [hdet,hB,ha]; exact hsize)
  have hi : G.x*G.y-1 = G.s*G.w := by unfold Matrix.det at hG; omega
  have hc := complete A G.x G.s
  change A.a*(change A G).a = _ at hc
  rw [hB,hdet] at hc
  refine ⟨A,G,hA,primitive_of_change A G (hB.symm ▸ hpr),hdet,hG,hB,?_,hs,
    ⟨G.w,hi⟩,?_,hc,?_,?_,?_,?_⟩
  · rw [← hdet]
    exact leading_bound hA
  · rw [hi,Int.mul_comm G.s,Int.mul_ediv_cancel _ hs]
  · rw [← hB]
    exact off_diagonal A G hG
  · have := sq_nonneg (A.a*G.x+A.b*G.s)
    omega
  · rw [← hB]
    exact x_bound hA G.x G.s
  · rw [← hB]
    exact y_bound A G hG (by omega)

end Sun.Determinant
