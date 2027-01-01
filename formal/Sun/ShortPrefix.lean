import Std

/-!
# Marked greedy splits for both branches in scales.md §4

The label type is arbitrary. The numerical key is the underlying factor,
so a label may carry a side, a membership class, or any other information.
The initial marked factor r is kept separate from the sorted small factors.
-/
namespace Sun.Short.Prefix

variable {α : Type}

def product (f : α → Nat) (xs : List α) := (xs.map f).prod

theorem product_append (f : α → Nat) (l k : List α) :
    product f (l ++ k) = product f l * product f k := by
  simp [product, List.prod_append]

theorem product_cons (f : α → Nat) (x : α) (xs : List α) :
    product f (x::xs) = f x * product f xs := by simp [product]

theorem product_pos {f : α → Nat} {xs : List α} (hp : ∀ x ∈ xs, 0 < f x) :
    0 < product f xs := by
  induction xs with
  | nil => exact Nat.zero_lt_one
  | cons x xs ih =>
    rw [product_cons]
    exact Nat.mul_pos (hp _ (by simp)) (ih (fun y hy => hp _ (by simp [hy])))

def Cross (f : α → Nat) (r V : Nat) (pre : List α) (x : α) : Prop :=
  r * product f pre ≤ V ∧ V < r * product f pre * f x

/-- There is a first crossing whenever the complete product exceeds V. -/
theorem exists_cross {f : α → Nat} {r V : Nat} {xs : List α}
    (hr : r ≤ V) (h : V < r * product f xs) :
    ∃ pre x rest, xs = pre ++ x::rest ∧ Cross f r V pre x := by
  induction xs generalizing r with
  | nil => simp [product] at h; omega
  | cons y ys ih =>
    by_cases hy : V < r * f y
    · exact ⟨[], y, ys, rfl, by simp [Cross, product, hr, hy]⟩
    rw [product_cons, ← Nat.mul_assoc] at h
    obtain ⟨pre,x,rest,he,hc⟩ := ih (by omega) h
    refine ⟨y::pre, x, rest, by simp [he], ?_⟩
    simpa only [Cross, product_cons, Nat.mul_assoc] using hc

private theorem cannot_extend {f : α → Nat} {r V : Nat} {pre tail : List α} {x : α}
    (hc : Cross f r V pre x) (hp : ∀ y ∈ tail, 0 < f y)
    (hle : r * product f (pre ++ x::tail) ≤ V) : False := by
  rw [product_append, product_cons, ← Nat.mul_assoc, ← Nat.mul_assoc] at hle
  have h := Nat.mul_le_mul_left (r * product f pre * f x)
    (show 1 ≤ product f tail from product_pos hp)
  rw [Nat.mul_one] at h
  have := hc.2
  omega

/-- Two first crossings of the same input coincide, including the label
on the final prime and all labels in the remainder. -/
theorem unique_cross {f : α → Nat} {r V : Nat} {pre rest pre' rest' : List α} {x x' : α}
    (hp : ∀ y ∈ pre ++ x::rest, 0 < f y)
    (he : pre ++ x::rest = pre' ++ x'::rest')
    (h : Cross f r V pre x) (h' : Cross f r V pre' x') :
    pre = pre' ∧ x = x' ∧ rest = rest' := by
  rcases List.append_eq_append_iff.mp he with ⟨l,he₁,he₂⟩ | ⟨l,he₁,he₂⟩
  · cases l with
    | nil => simp at he₁ he₂; exact ⟨he₁.symm, he₂⟩
    | cons y ys =>
      simp only [List.cons_append, List.cons.injEq] at he₂
      have hexy := he₂.1
      subst y
      rw [he₁] at h'
      exact (cannot_extend h (fun d hd => hp d (by simp [he₂.2, hd])) h'.1).elim
  · cases l with
    | nil => simp at he₁ he₂; exact ⟨he₁, he₂.1.symm, he₂.2.symm⟩
    | cons y ys =>
      simp only [List.cons_append, List.cons.injEq] at he₂
      have hexy := he₂.1
      subst y
      rw [he₁] at h hp
      exact (cannot_extend h' (fun d hd => hp d (by simp [hd])) h.1).elim

def Sorted (f : α → Nat) (xs : List α) : Prop :=
  xs.Pairwise (fun a b => f a < f b)

/-- The three tests for a proposed split. The denominator is the final
appended factor. In particular it is never the starting factor r. -/
def Tests (f : α → Nat) (r V : Nat) (pre : List α) (x : α) (rest : List α) : Prop :=
  let t := r * product f (pre ++ [x])
  V < t ∧ t / f x ≤ V ∧ ∀ y ∈ rest, f x < f y

theorem tests_iff {f : α → Nat} {r V : Nat} {pre rest : List α} {x : α}
    (hp : 0 < f x) (hs : Sorted f (pre ++ x::rest)) :
    Tests f r V pre x rest ↔ Cross f r V pre x := by
  have hlt := (List.pairwise_cons.mp (List.pairwise_append.mp hs).2.1).1
  have he : r * product f (pre ++ [x]) = r * product f pre * f x := by
    simp [product, List.prod_append, Nat.mul_assoc]
  unfold Tests
  rw [he]
  simp only [Nat.mul_div_cancel _ hp]
  exact ⟨fun h => ⟨h.2.1, h.1⟩, fun h => ⟨h.2, h.1, hlt⟩⟩

/-- A sorted candidate with the right labelled factors and the separation
test must be the actual prefix of the sorted input. -/
theorem reconstruct {f : α → Nat} {xs pre rest : List α} {x : α}
    (hs : Sorted f xs) (hl : Sorted f (pre ++ [x])) (hr : Sorted f rest)
    (hsep : ∀ y ∈ rest, f x < f y)
    (hperm : xs.Perm (pre ++ x::rest)) : xs = pre ++ x::rest := by
  apply List.Perm.eq_of_pairwise (le := fun a b => f a < f b)
    (fun _ _ _ _ ha hb => by omega) hs _ hperm
  obtain ⟨hpre, _, hlt⟩ := List.pairwise_append.mp hl
  refine List.pairwise_append.mpr ⟨hpre, List.pairwise_cons.mpr ⟨hsep,hr⟩, ?_⟩
  intro a ha b hb
  have hax := hlt a ha x (by simp)
  rcases List.mem_cons.mp hb with he | hm
  · exact he.symm ▸ hax
  · exact Nat.lt_trans hax (hsep b hm)

theorem cross_bound {f : α → Nat} {r V Z : Nat} {pre : List α} {x : α}
    (hc : Cross f r V pre x) (hz : f x ≤ Z) :
    V < r * product f (pre ++ [x]) ∧ r * product f (pre ++ [x]) ≤ V * Z := by
  have he : r * product f (pre ++ [x]) = r * product f pre * f x := by
    simp [product, List.prod_append, Nat.mul_assoc]
  rw [he]
  exact ⟨hc.2, Nat.mul_le_mul hc.1 hz⟩

/-- The filtered label set is the second side. This is the exact floor
test separating the first long branch from the second. -/
theorem floor_test {f : α → Nat} {r V : Nat} {left right : List α}
    (second : α → Bool) (hp : ∀ x ∈ right, 0 < f x) :
    r * product f ((left ++ right).filter second) ≤ V ↔
    r * product f (left.filter second) ≤ V / product f (right.filter second) := by
  have he : 0 < product f (right.filter second) :=
    product_pos (fun x hx => hp x (List.mem_filter.mp hx).1)
  rw [List.filter_append, product_append, ← Nat.mul_assoc, Nat.le_div_iff_mul_le he]


/-- Inputs and certificates for an arbitrary labelled split. The sides
can be enumerated separately. Their interleaving is forced by the tests. -/
def Admissible (f : α → Nat) (r V : Nat) (xs pre : List α)
    (x : α) (rest : List α) : Prop :=
  xs.Perm (pre ++ x::rest) ∧ Sorted f (pre ++ [x]) ∧ Sorted f rest ∧
  Tests f r V pre x rest

theorem admissible_iff {f : α → Nat} {r V : Nat} {xs pre rest : List α} {x : α}
    (hp : ∀ y ∈ xs, 0 < f y) (hs : Sorted f xs) :
    Admissible f r V xs pre x rest ↔ xs = pre ++ x::rest ∧ Cross f r V pre x := by
  constructor
  · rintro ⟨hperm,hl,hr,ht⟩
    have he := reconstruct hs hl hr ht.2.2 hperm
    rw [he] at hp hs
    exact ⟨he, (tests_iff (hp x (by simp)) hs).mp ht⟩
  · rintro ⟨rfl,hc⟩
    have ht := (tests_iff (hp x (by simp)) hs).mpr hc
    have hs' : Sorted f ((pre ++ [x]) ++ rest) := by
      simpa [Sorted] using hs
    have hparts := List.pairwise_append.mp hs'
    exact ⟨List.Perm.refl _, hparts.1, hparts.2.1, ht⟩

/-- For a crossing input, the three numerical tests select exactly one
labelled split. Its small variable is in the Type II interval. -/
theorem unique_split {f : α → Nat} {r V Z : Nat} {xs : List α}
    (hr : r ≤ V) (h : V < r * product f xs)
    (hp : ∀ x ∈ xs, 0 < f x) (hz : ∀ x ∈ xs, f x ≤ Z) (hs : Sorted f xs) :
    ∃ pre x rest, Admissible f r V xs pre x rest ∧
      (V < r * product f (pre ++ [x]) ∧ r * product f (pre ++ [x]) ≤ V*Z) ∧
      ∀ pre' x' rest', Admissible f r V xs pre' x' rest' →
        pre = pre' ∧ x = x' ∧ rest = rest' := by
  obtain ⟨pre,x,rest,he,hc⟩ := exists_cross hr h
  refine ⟨pre,x,rest,(admissible_iff hp hs).mpr ⟨he,hc⟩,
    cross_bound hc (hz x (by simp [he])), ?_⟩
  intro pre' x' rest' h'
  obtain ⟨he',hc'⟩ := (admissible_iff hp hs).mp h'
  exact unique_cross (by rw [← he]; exact hp) (he.symm.trans he') hc hc'

/-- Splitting the sorted label set by its side divides the product into
the two required subproducts. -/
theorem product_by_side (f : α → Nat) (second : α → Bool) (xs : List α) :
    product f xs = product f (xs.filter (fun x => !second x)) * product f (xs.filter second) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : second x <;> simp [product_cons, h, ih, Nat.mul_assoc, Nat.mul_left_comm]

/-- The short branch keeps the unused product of marks K bounded by V.
R₁R₂ = rK, and all factors here are integers. -/
theorem short_modulus {r K R₁ R₂ d₁ d₂ e V T l : Nat}
    (hR : R₁*R₂ = r*K) (hK : K ≤ V) (he : e ≤ 2)
    (hd : r*d₁*d₂ ≤ V) (hΨ : R₁*d₁*l ≤ 2*T) (hpos : 0 < R₁*d₁) :
    let d₀ := e*R₁*R₂*d₁*d₂
    d₀ ≤ 2*V*V ∧ d₀*l ≤ 4*V*V*T := by
  have hb : e*R₁*R₂*d₁*d₂ ≤ 2*V*V := by
    calc
      _ = e*(R₁*R₂)*d₁*d₂ := by ac_rfl
      _ = e*K*(r*d₁*d₂) := by rw [hR]; ac_rfl
      _ ≤ _ := Nat.mul_le_mul (Nat.mul_le_mul he hK) hd
  have hl : l ≤ 2*T := by
    have := Nat.mul_le_mul_right l (show 1 ≤ R₁*d₁ from hpos)
    rw [Nat.one_mul] at this
    omega
  refine ⟨hb, ?_⟩
  calc
    _ ≤ (2*V*V)*(2*T) := Nat.mul_le_mul hb hl
    _ = _ := by grind

/-- A common divisor across the split forces a square divisor of the
assembled output. This applies to any labels, including repetitions. -/
theorem shared_square {a b d : Nat} (ha : d ∣ a) (hb : d ∣ b) : d*d ∣ a*b :=
  Nat.mul_dvd_mul ha hb

/-- The first and second long branches are disjoint. Their complement
is exactly the short branch. -/
theorem branch_cases {f : α → Nat} {r V : Nat} {xs : List α} (second : α → Bool)
    (hp : ∀ x ∈ xs, 0 < f x) :
    let d₂ := product f (xs.filter second)
    let d := product f xs
    (V < r*d₂ ∧ V < r*d) ∨ (r*d₂ ≤ V ∧ V < r*d) ∨ (r*d₂ ≤ V ∧ r*d ≤ V) := by
  have hpos := product_pos (f := f) (xs := xs.filter (fun x => !second x))
    (fun x hx => hp x (List.mem_filter.mp hx).1)
  have hle : product f (xs.filter second) ≤ product f xs := by
    have hh := Nat.mul_le_mul_right (product f (xs.filter second))
      (show 1 ≤ product f (xs.filter (fun x => !second x)) from hpos)
    rw [Nat.one_mul, ← product_by_side] at hh
    exact hh
  have := Nat.mul_le_mul_left r hle
  omega

end Sun.Short.Prefix
