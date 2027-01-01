import Std

/-!
# Arithmetic of the independent density enclosure

The bounds here control a moving window of a step-function primitive,
outward vertex rounding, passage to the entire cell, and signed products.
They do not evaluate the large grid or prove an integral representation.
-/
namespace Sun.Short.Grid

open Lean.Grind
attribute [local instance] Semiring.natCast
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

def lower (i l₀ l₁ : Nat) := min (l₀ / i) (l₁ / (i+1))
def ceilDiv (n d : Nat) := (n + d - 1) / d
def upper (i u₀ u₁ : Nat) := max (ceilDiv u₀ i) (ceilDiv u₁ (i+1))

theorem ceilDiv_mul (n : Nat) {d : Nat} (hd : 0 < d) : n ≤ ceilDiv n d * d := by
  have h := Nat.lt_mul_div_succ (n+d-1) hd
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm d] at h
  unfold ceilDiv
  omega

theorem integer_vertices (l₀ l₁ u₀ u₁ : Nat) {i : Nat} (hi : 0 < i) :
    lower i l₀ l₁ * i ≤ l₀ ∧ lower i l₀ l₁ * (i+1) ≤ l₁ ∧
    u₀ ≤ upper i u₀ u₁ * i ∧ u₁ ≤ upper i u₀ u₁ * (i+1) := by
  unfold lower upper
  exact ⟨Nat.le_trans (Nat.mul_le_mul_right _ (Nat.min_le_left _ _)) (Nat.div_mul_le_self _ _),
    Nat.le_trans (Nat.mul_le_mul_right _ (Nat.min_le_right _ _)) (Nat.div_mul_le_self _ _),
    Nat.le_trans (ceilDiv_mul _ hi) (Nat.mul_le_mul_right _ (Nat.le_max_left _ _)),
    Nat.le_trans (ceilDiv_mul _ (Nat.succ_pos _)) (Nat.mul_le_mul_right _ (Nat.le_max_right _ _))⟩

def affine (t x y : R) : R := (1-t)*x + t*y

theorem affine_mono {t l₀ l₁ u₀ u₁ : R} (ht : 0 ≤ t) (ht' : t ≤ 1)
    (h₀ : l₀ ≤ u₀) (h₁ : l₁ ≤ u₁) :
    affine t l₀ l₁ ≤ affine t u₀ u₁ :=
  OrderedAdd.add_le_add
    (OrderedRing.mul_le_mul_of_nonneg_left h₀ (by grind))
    (OrderedRing.mul_le_mul_of_nonneg_left h₁ ht)

/-- A step-function primitive with vertex values F is affine on each
unit cell. Translation by a grid-aligned band preserves the same t. -/
def window (F : Int → R) (i a b : Int) (t : R) : R :=
  affine t (F (i-a)) (F (i+1-a)) - affine t (F (i-b)) (F (i+1-b))

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem window_affine (F : Int → R) (i a b : Int) (t : R) :
    window F i a b t =
      affine t (F (i-a) - F (i-b)) (F (i+1-a) - F (i+1-b)) := by
  simp only [window, affine]
  grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem sum_affine {α : Type} (bands : List α) (f g : α → R) (t : R) :
    (bands.map (fun b => affine t (f b) (g b))).sum =
    affine t (bands.map f).sum (bands.map g).sum := by
  induction bands with
  | nil => simp only [List.map_nil, List.sum_nil, affine]; grind
  | cons b bs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    unfold affine
    grind

private theorem cast_mono {a b : Nat} (h : a ≤ b) : (a : R) ≤ b := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
  grind

/-- If the numerator is sandwiched by the two interpolated vertex
bounds, outward division at the two endpoints suffices everywhere.
The value x includes the precision multiplier. -/
theorem cell_enclosure {i l₀ l₁ u₀ u₁ : Nat} {t x : R} (hi : 0 < i)
    (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hl : affine t l₀ l₁ ≤ x*((i : R)+t))
    (hu : x*((i : R)+t) ≤ affine t u₀ u₁) :
    (lower i l₀ l₁ : R) ≤ x ∧ x ≤ (upper i u₀ u₁ : R) := by
  obtain ⟨ha,hb,hc,hd⟩ := integer_vertices l₀ l₁ u₀ u₁ hi
  have hlo := affine_mono ht ht' (cast_mono ha) (cast_mono hb)
  have hhi := affine_mono ht ht' (cast_mono hc) (cast_mono hd)
  have hone := cast_mono (R := R) (show 1 ≤ i from hi)
  have hp : 0 < (i : R)+t := by grind
  unfold affine at *
  constructor
  · by_cases h : x < (lower i l₀ l₁ : R)
    · have := OrderedRing.mul_lt_mul_of_pos_right h hp
      grind
    · grind
  · by_cases h : (upper i u₀ u₁ : R) < x
    · have := OrderedRing.mul_lt_mul_of_pos_right h hp
      grind
    · grind

/-- Interval product for the two nonnegative complementary densities. -/
theorem product_enclosure {l x u l' y u' : R}
    (hl : 0 ≤ l) (hl' : 0 ≤ l') (hx : l ≤ x) (hx' : x ≤ u)
    (hy : l' ≤ y) (hy' : y ≤ u') :
    l*l' ≤ x*y ∧ x*y ≤ u*u' := by
  have a := OrderedRing.mul_le_mul_of_nonneg_right hx hl'
  have b := OrderedRing.mul_le_mul_of_nonneg_left hy (show 0 ≤ x by grind)
  have c := OrderedRing.mul_le_mul_of_nonneg_right hx' (show 0 ≤ y by grind)
  have d := OrderedRing.mul_le_mul_of_nonneg_left hy' (show 0 ≤ u by grind)
  grind

/-- A negative coefficient reverses the two endpoint choices. -/
theorem signed_enclosure {l x u c : R} (hl : l ≤ x) (hu : x ≤ u) :
    (0 ≤ c → c*l ≤ c*x ∧ c*x ≤ c*u) ∧
    (c ≤ 0 → c*u ≤ c*x ∧ c*x ≤ c*l) := by
  constructor
  · exact fun hc => ⟨OrderedRing.mul_le_mul_of_nonneg_left hl hc,
      OrderedRing.mul_le_mul_of_nonneg_left hu hc⟩
  · intro hc
    have h' : 0 ≤ -c := by grind
    have := OrderedRing.mul_le_mul_of_nonneg_left hl h'
    have := OrderedRing.mul_le_mul_of_nonneg_left hu h'
    grind

/-- Away from vertices, a coordinate in cell i complements to the
interior of cell N-1-i. The input coordinate is expressed in grid units. -/
theorem complementary_cell {N i : Nat} {x : R} (hi : i < N)
    (hx : (i : R) < x) (hx' : x < (i : R)+1) :
    ((N-1-i : Nat) : R) < (N : R)-x ∧ (N : R)-x < ((N-1-i : Nat) : R)+1 := by
  have he : N = (N-1-i)+i+1 := by omega
  have := congrArg (fun n : Nat => (n : R)) he
  grind

end Sun.Short.Grid
