import Sun.Determinant

/-!
# Local density at a prime not dividing the lower-left entry

All counts use the canonical representatives 0 through ℓ−1. The tests are
polynomial divisibility tests over ℤ. This avoids choices of modular inverses
even in the second test, where the off-diagonal entry is encoded by s r.
-/

namespace Sun.Determinant
open Sun.Chain Sun.Resultant
open Classical
noncomputable section

def residues (l : Nat) (P : Int → Prop) : Nat :=
  tally (List.range l) (fun z => P (z : Int))

theorem residues_congr (l : Nat) {P Q : Int → Prop}
    (h : ∀ x, P x ↔ Q x) : residues l P = residues l Q := by
  rw [show P = Q from funext fun x => propext (h x)]

theorem cancel_prime {l : Nat} {a b : Int} (hl : Prime l) (ha : ¬(l : Int) ∣ a) :
    (l : Int) ∣ a*b ↔ (l : Int) ∣ b :=
  ⟨fun h => (prime_split hl h).resolve_left ha, Int.dvd_mul_of_dvd_right⟩

theorem congr_dvd {l x y : Int} (h : l ∣ x-y) : l ∣ x ↔ l ∣ y := by
  constructor
  · intro hx
    have := Int.dvd_sub hx h
    rwa [show x-(x-y) = y by omega] at this
  · intro hy
    have := Int.dvd_add h hy
    rwa [Int.sub_add_cancel] at this

private theorem residue_inj {l : Nat} {x y : Nat} (hx : x ∈ List.range l)
    (hy : y ∈ List.range l) (h : (l : Int) ∣ (x : Int) - y) : x = y := by
  have he := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.dvd_iff_emod_eq_zero.mp h)
  rw [List.mem_range] at hx hy
  rw [Int.emod_eq_of_lt (by omega) (by omega),Int.emod_eq_of_lt (by omega) (by omega)] at he
  omega

/-- Every affine change with nonzero slope preserves residue counts. -/
theorem affine {l : Nat} {a : Int} (hl : Prime l) (ha : ¬(l : Int) ∣ a)
    (b : Int) (P : Int → Prop) (hp : ∀ x y, (l : Int) ∣ x-y → (P x ↔ P y)) :
    residues l (fun x => P (a*x+b)) = residues l P := by
  let f := fun x : Nat => ((a*x+b) % (l : Int)).toNat
  have hl' : 0 < (l : Int) := by have := hl.1; omega
  have hf (x : Nat) : (f x : Int) = (a*x+b) % (l : Int) :=
    Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))
  have ht (x : Nat) (_ : x ∈ List.range l) : f x ∈ List.range l := by
    rw [List.mem_range]
    have := Int.emod_lt_of_pos (a*x+b) hl'
    have := hf x
    omega
  have hi (y : Nat) (_ : y ∈ List.range l) :
      tally (List.range l) (fun x => f x = y) ≤ 1 := by
    apply tally_singleton_bound List.nodup_range
    intro x hx hxy z hz hzy
    apply residue_inj hx hz
    apply (cancel_prime hl ha).mp
    rw [show a*((x : Int)-z) = (a*x+b)-(a*z+b) by grind only]
    apply Int.dvd_iff_emod_eq_zero.mpr
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mp
    rw [← hf, ← hf, hxy, hzy]
  have he (x : Nat) : P (a*x+b) ↔ P (f x) := by
    apply hp
    rw [hf]
    exact ⟨(a*x+b)/l,by have := Int.emod_add_mul_ediv (a*x+b) l; omega⟩
  have hu := tally_preimage (List.range l) (List.range l) f (fun x => P x) 1 ht hi
  have hb := tally_preimage (List.range l) (List.range l) f (fun x => ¬P x) 1 ht hi
  have h1 := tally_compl (List.range l) (fun x => P (f x))
  have h2 := tally_compl (List.range l) (fun x : Nat => P x)
  unfold residues
  simp only [he]
  omega

def roots (l : Nat) (h : Int) := residues l fun z => (l : Int) ∣ z^2+h

def formRoots (l : Nat) (A : Form) := residues l fun z => (l : Int) ∣ A.eval z 1

theorem sq_period (l : Nat) (h x y : Int) (hxy : (l : Int) ∣ x-y) :
    ((l : Int) ∣ x^2+h ↔ (l : Int) ∣ y^2+h) := by
  apply congr_dvd
  rw [show x^2+h-(y^2+h) = (x-y)*(x+y) by grind only]
  exact Int.dvd_mul_of_dvd_left hxy

theorem scale_form {l : Nat} {s : Int} (hl : Prime l) (hs : ¬(l : Int) ∣ s)
    (A : Form) : residues l (fun x => (l : Int) ∣ A.eval x s) = formRoots l A := by
  have ht := affine hl hs 0 (fun x => (l : Int) ∣ A.eval x s) (by
    intro x y h
    apply congr_dvd
    rw [show A.eval x s-A.eval y s = (x-y)*(A.a*(x+y)+2*A.b*s) by
      unfold Form.eval; grind only]
    exact Int.dvd_mul_of_dvd_left h)
  rw [← ht]
  apply residues_congr
  intro x
  rw [show A.eval (s*x+0) s = s*(s*A.eval x 1) by unfold Form.eval; grind only]
  rw [cancel_prime hl hs,cancel_prime hl hs]

theorem scale_roots {l : Nat} {s : Int} (hl : Prime l) (hs : ¬(l : Int) ∣ s)
    (h : Int) : roots l (h*s^2) = roots l h := by
  unfold roots
  rw [← affine hl hs 0 _ (sq_period l (h*s^2))]
  apply residues_congr
  intro x
  rw [show (s*x+0)^2+h*s^2 = s*(s*(x^2+h)) by grind only]
  rw [cancel_prime hl hs,cancel_prime hl hs]

private theorem zero_residues {l : Nat} (hl : Prime l) :
    residues l (fun x => (l : Int) ∣ x) = 1 := by
  apply Nat.le_antisymm
  · apply tally_singleton_bound List.nodup_range
    intro x hx hdx y hy hdy
    exact residue_inj hx hy (Int.dvd_sub hdx hdy)
  · rw [residues,tally_filter]
    apply List.length_pos_of_mem (a := 0)
    apply List.mem_filter.mpr
    refine ⟨List.mem_range.mpr (by have := hl.1; omega),?_⟩
    exact @decide_eq_true _ (Classical.propDecidable _) (Int.dvd_zero _)

theorem affine_root {l : Nat} {a : Int} (hl : Prime l) (ha : ¬(l : Int) ∣ a) (b : Int) :
    residues l (fun x => (l : Int) ∣ a*x+b) = 1 :=
  (affine hl ha b (fun x => (l : Int) ∣ x) (fun _ _ => congr_dvd)).trans (zero_residues hl)

private theorem missing (l : Nat) (P : Int → Prop) (h : ∀ x, ¬P x) : residues l P = 0 := by
  simp [residues,tally_filter,h]

theorem residue_union (l : Nat) (P Q : Int → Prop)
    (hne : ∀ x, P x → Q x → False) :
    residues l (fun x => P x ∨ Q x) = residues l P + residues l Q := by
  unfold residues tally
  rw [← total_add]
  congr 1
  funext x
  by_cases hp : P x
  · simp [hp,show ¬Q x from hne x hp]
  · simp [hp]

/-- A known root z leaves precisely the two classes ±z. They coincide
exactly when ℓ divides 2z, including at ℓ = 2. -/
theorem roots_at {l : Nat} {h z : Int} (hl : Prime l) (hz : (l : Int) ∣ z^2+h) :
    roots l h = if (l : Int) ∣ 2*z then 1 else 2 := by
  have h1 : ¬ (l : Int) ∣ 1 := by
    intro hd
    have := Int.le_of_dvd (by decide : (0 : Int) < 1) hd
    have := hl.1
    omega
  have hr (x : Int) : (l : Int) ∣ x^2+h ↔ (l : Int) ∣ x-z ∨ (l : Int) ∣ x+z := by
    have eq : x^2+h-(x-z)*(x+z) = z^2+h := by grind only
    rw [congr_dvd (eq.symm ▸ hz : (l : Int) ∣ x^2+h-(x-z)*(x+z))]
    exact ⟨prime_split hl,fun hd => hd.elim Int.dvd_mul_of_dvd_left Int.dvd_mul_of_dvd_right⟩
  have hsub : residues l (fun x => (l : Int) ∣ x-z) = 1 := by
    simpa only [Int.one_mul,Int.sub_eq_add_neg] using affine_root hl h1 (-z)
  have hadd : residues l (fun x => (l : Int) ∣ x+z) = 1 := by
    simpa only [Int.one_mul] using affine_root hl h1 z
  rw [roots,residues_congr l hr]
  split
  next hd =>
    rw [← hsub]
    apply residues_congr
    intro x
    have he := congr_dvd (show (l : Int) ∣ x+z-(x-z) by
      rw [show x+z-(x-z) = 2*z by omega]; exact hd)
    rw [he,or_self]
  next hn =>
    rw [residue_union, hsub,hadd]
    · intro x hx hy
      have := Int.dvd_sub hy hx
      rw [show x+z-(x-z) = 2*z by omega] at this
      exact hn this

theorem roots_le {l : Nat} (hl : Prime l) (h : Int) : roots l h ≤ 2 := by
  by_cases hz : ∃ z : Int, (l : Int) ∣ z^2+h
  · obtain ⟨z,hz⟩ := hz
    rw [roots_at hl hz]
    split <;> omega
  · have hn : ∀ z : Int, ¬(l : Int) ∣ z^2+h := fun z hd => hz ⟨z,hd⟩
    rw [roots,missing _ _ hn]
    omega

/-- The primitive form loses exactly the root at infinity when the
prime divides the leading coefficient. -/
theorem formRoots_eq {l : Nat} {A : Form} (hl : Prime l) (hp : PrimitiveForm A) :
    formRoots l A + (if (l : Int) ∣ A.a then 1 else 0) = roots l A.det := by
  by_cases ha : (l : Int) ∣ A.a
  · have hr : (l : Int) ∣ A.b^2+A.det := by
      rw [Form.det, show A.b^2+(A.a*A.c-A.b^2) = A.a*A.c by omega]
      exact Int.dvd_mul_of_dvd_left ha
    have he : formRoots l A = residues l (fun x => (l : Int) ∣ 2*A.b*x+A.c) := by
      apply residues_congr
      intro x
      apply congr_dvd
      rw [show A.eval x 1-(2*A.b*x+A.c) = A.a*x^2 by unfold Form.eval; grind only]
      exact Int.dvd_mul_of_dvd_left ha
    rw [he,ite_eq_left ha,roots_at hl hr]
    by_cases hb : (l : Int) ∣ 2*A.b
    · rw [ite_eq_left hb,missing]
      · intro x hx
        have hh := Int.dvd_sub hx (Int.dvd_mul_of_dvd_left (c := x) hb)
        rw [show 2*A.b*x+A.c-2*A.b*x = A.c by omega] at hh
        exact hp l hl.1 ha hb hh
    · rw [ite_eq_right hb,affine_root hl hb]
  · rw [ite_eq_right ha,Nat.add_zero,roots, ← affine hl ha A.b _ (sq_period l A.det)]
    apply residues_congr
    intro x
    have he := complete A x 1
    simp only [Int.mul_one, Int.one_pow] at he
    rw [← he, cancel_prime hl ha]

def passes (l : Nat) (A : Form) (s x y : Int) : Prop :=
  ¬(l : Int) ∣ A.eval x s ∧
  ¬(l : Int) ∣ (A.eval x s*y-(A.a*x+A.b*s))^2+A.det*s^2

/-- Under the inverse-pair condition, the two polynomial tests are
precisely avoidance of divisibility of the two diagonal entries. -/
theorem passes_iff {l : Nat} {A : Form} {G : Matrix} (hl : Prime l)
    (hs : ¬(l : Int) ∣ G.s) (hG : G.det = 1) :
    passes l A G.s G.x G.y ↔
      ¬(l : Int) ∣ (change A G).a ∧ ¬(l : Int) ∣ (change A G).c := by
  have he : (A.eval G.x G.s*G.y-(A.a*G.x+A.b*G.s))^2+A.det*G.s^2 =
      G.s*(G.s*((change A G).a*(change A G).c)) := by
    have hd := det_change A G
    rw [hG] at hd
    have hh : A.det = (change A G).a*(change A G).c - (change A G).b^2 := by
      simpa [Form.det] using hd.symm
    change ((change A G).a*G.y-(A.a*G.x+A.b*G.s))^2+A.det*G.s^2 = _
    rw [← off_diagonal A G hG,hh]
    grind only
  unfold passes
  rw [he,cancel_prime hl hs,cancel_prime hl hs]
  by_cases ha : (l : Int) ∣ (change A G).a
  · exact ⟨fun h => (h.1 ha).elim,fun h => (h.1 ha).elim⟩
  · rw [cancel_prime hl ha]
    rfl

def passingCount (l : Nat) (A : Form) (s : Int) : Nat :=
  total (List.range l) fun x => residues l (passes l A s x)

theorem residue_compl (l : Nat) (P : Int → Prop) :
    residues l (fun x => ¬P x) = l-residues l P := by
  have h := tally_compl (List.range l) (fun x : Nat => P x)
  rw [List.length_range] at h
  exact Nat.eq_sub_of_add_eq (by rw [Nat.add_comm]; exact h)

/-- Exact numerator of the local success density, with denominator ℓ².
No primality or size condition on the determinant is used. -/
theorem local_density {l : Nat} {s : Int} (hl : Prime l) (hs : ¬(l : Int) ∣ s)
    (A : Form) : passingCount l A s = (l-formRoots l A)*(l-roots l A.det) := by
  have hc (x : Nat) : residues l (passes l A s x) =
      (l-roots l A.det)*(@ite Nat (¬(l : Int) ∣ A.eval x s) (Classical.propDecidable _) 1 0) := by
    by_cases hx : (l : Int) ∣ A.eval x s
    · simp [passes,hx,residues,tally_filter]
    · unfold passes
      simp only [hx,not_false_eq_true,true_and,ite_true,Nat.mul_one]
      rw [residue_compl]
      have he := affine hl hx (-(A.a*x+A.b*s)) _ (sq_period l (A.det*s^2))
      simp only [Int.sub_eq_add_neg] at he ⊢
      rw [he]
      exact congrArg (fun n => l-n) (scale_roots hl hs A.det)
  have ht : passingCount l A s =
      (l-roots l A.det)*residues l (fun x => ¬(l : Int) ∣ A.eval x s) := by
    unfold passingCount residues tally
    rw [← total_scale]
    congr 1
    funext x
    exact hc x
  rw [ht,residue_compl,scale_form hl hs A,Nat.mul_comm]

/-- The failure numerator is at most 4ℓ and strictly smaller than ℓ²,
including at ℓ = 3. -/
theorem local_bounds {l : Nat} {s : Int} {A : Form} (hl : Prime l) (ho : 2 < l)
    (hs : ¬(l : Int) ∣ s) (hp : PrimitiveForm A) :
    0 < passingCount l A s ∧ l*l ≤ passingCount l A s + 4*l := by
  have hA := formRoots_eq hl hp
  have hR := roots_le hl A.det
  have h1 : 2 + (l-formRoots l A) ≥ l := by omega
  have h2 : 2 + (l-roots l A.det) ≥ l := by omega
  rw [local_density hl hs]
  refine ⟨Nat.mul_pos (by omega) (by omega),?_⟩
  have h4 := Nat.mul_le_mul_left l h1
  have h5 := Nat.mul_le_mul_right (l-formRoots l A) h2
  rw [Nat.mul_add] at h4
  rw [Nat.add_mul, Nat.mul_comm (l-roots l A.det)] at h5
  omega

end
end Sun.Determinant
