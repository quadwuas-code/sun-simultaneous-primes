import Sun.DeterminantCount

/-!
# Bound for the full endpoint charge

Both linear-prime exclusions are sieved against the quadratic condition.
The residue counts include the possible coincidence of a linear and
quadratic root. The final estimate is an explicit finite upper bound,
without an estimate for the order of magnitude of the sieve sums.
-/

namespace Sun.Determinant
open Sun.Chain Sun.Endpoint
open Classical
noncomputable section

def quadratic (p : Nat) (x : Int) := x^2+x+(p : Int)

def passesLinear (l p i : Nat) (x : Int) : Prop :=
  ¬(l : Int) ∣ quadratic p x ∧ ¬(l : Int) ∣ x-((p : Int)-i)

def linearSift (X p v i : Nat) : Nat :=
  tally (List.range (2*X+1)) fun k =>
    window 4 X k ∧ ∀ l, Prime l → 3 < l → l ≤ v → passesLinear l p i k

theorem quadratic_density {l : Nat} (hl : Prime l) (ho : 2 < l) (p : Nat) :
    residues l (fun x => (l : Int) ∣ quadratic p x) = roots l (shift p) := by
  have h2 : ¬ (l : Int) ∣ 2 := by
    intro hd
    have := Int.le_of_dvd (by decide : (0 : Int) < 2) hd
    omega
  rw [roots, ← affine hl h2 1 _ (sq_period l (shift p))]
  apply residues_congr
  intro x
  rw [show (2*x+1)^2+shift p = 2*(2*quadratic p x) by unfold shift quadratic; grind only]
  rw [cancel_prime hl h2,cancel_prime hl h2]

/-- Number of classes passing both local tests. The extra linear test
excludes one further class except when its root is already excluded. -/
theorem linear_density {l : Nat} (hl : Prime l) (ho : 2 < l) (p i : Nat) :
    residues l (passesLinear l p i) =
      l - (roots l (shift p) + if (l : Int) ∣ quadratic p ((p : Int)-i) then 0 else 1) := by
  let a := (p : Int)-i
  let P := fun x => (l : Int) ∣ quadratic p x
  let Q := fun x => (l : Int) ∣ x-a
  have he : residues l (passesLinear l p i) = l-residues l (fun x => P x ∨ Q x) := by
    rw [← residue_compl]
    apply residues_congr
    intro x
    exact not_or.symm
  rw [he]
  have hp : residues l P = roots l (shift p) := quadratic_density hl ho _
  have hq : residues l Q = 1 := by
    have h1 : ¬ (l : Int) ∣ 1 := by
      intro hd
      have := Int.le_of_dvd (by decide : (0 : Int) < 1) hd
      omega
    simpa only [Q,Int.sub_eq_add_neg,Int.one_mul] using affine_root hl h1 (-a)
  have hr (x : Int) (hx : Q x) : P x ↔ P a := by
    apply congr_dvd
    rw [show quadratic p x-quadratic p a = (x-a)*(x+a+1) by unfold quadratic; grind only]
    exact Int.dvd_mul_of_dvd_left hx
  by_cases h : (l : Int) ∣ quadratic p ((p : Int)-i)
  · have hc : residues l (fun x => P x ∨ Q x) = residues l P :=
      residues_congr l (fun x => ⟨fun hx => hx.elim id (fun hq => (hr x hq).mpr h), Or.inl⟩)
    rw [hc,hp,ite_eq_left h,Nat.add_zero]
  · rw [residue_union,hp,hq,ite_eq_right h]
    exact fun x hx hy => h ((hr x hy).mp hx)

theorem linear_density_generic {l p i : Nat} (hl : Prime l) (ho : 2 < l)
    (hi : i ≤ 1) (h : ¬ l ∣ p*(p+2)) :
    residues l (passesLinear l p i) = l-(roots l (shift p)+1) := by
  rw [linear_density hl ho]
  have hn : ¬ (l : Int) ∣ quadratic p ((p : Int)-i) := by
    intro hd
    apply h
    rw [← Int.natCast_dvd_natCast,Int.natCast_mul,Int.natCast_add]
    have : i = 0 ∨ i = 1 := by omega
    rcases this with rfl | rfl
    · rw [show quadratic p ((p : Int)-(0 : Nat)) = (p : Int)*(p+2) by
        simp only [quadratic,Int.natCast_zero]; grind only] at hd
      exact hd
    · rw [show quadratic p ((p : Int)-(1 : Nat)) = (p : Int)*p by
        simp only [quadratic,Int.natCast_one]; grind only] at hd
      exact Int.dvd_mul_of_dvd_left (or_self_iff.mp (prime_split hl hd))
  rw [ite_eq_right hn]

private theorem large_not_dvd {l m : Nat} (hm : Prime m) (ho : 3 < l) (hs : l < m) :
    ¬(l : Int) ∣ (m : Int) := by
  intro hd
  have := hm.2 l (Int.natCast_dvd_natCast.mp hd)
  omega

theorem linear_sifted {X p k v i : Nat} (hp : X ≤ p) (hv : 4*v ≤ X)
    (hw : window 4 X k) (hq : Prime (sunRule.Q p k)) (hi : i ≤ 1)
    (hm : Prime (p-k-i)) :
    ∀ l, Prime l → 3 < l → l ≤ v → passesLinear l p i k := by
  intro l _ ho hl
  unfold window at hw
  have he : quadratic p k = (sunRule.Q p k : Int) := by
    rw [sun_eval]
    simp only [quadratic,Int.natCast_add,Int.natCast_mul,Int.natCast_one]
    grind only
  have hq' : l < sunRule.Q p k := by rw [sun_eval]; omega
  have hn : l < p-k-i := by omega
  unfold passesLinear
  rw [he]
  refine ⟨large_not_dvd hq ho hq',?_⟩
  intro hd
  have he' := Int.dvd_neg.mpr hd
  rw [show -((k : Int)-((p : Int)-i)) = ((p-k-i : Nat) : Int) by omega] at he'
  exact large_not_dvd hm ho hn he'


private theorem charge_aux (t : Test) {X p v : Nat} (hp : X ≤ p) (hv : 4*v ≤ X)
    (s : List Nat) :
    Transfer.total s (cost t X p) ≤ (t.den : Int) *
      (↑(tally s fun k => window 4 X k ∧ LargePair t.U (sunRule.Q p k)) +
       ↑(tally s fun k => window 4 X k ∧
         ∀ l, Prime l → 3 < l → l ≤ v → passesLinear l p 0 k) +
       ↑(tally s fun k => window 4 X k ∧
         ∀ l, Prime l → 3 < l → l ≤ v → passesLinear l p 1 k)) := by
  induction s with
  | nil => simp [Transfer.total]
  | cons k s ih =>
    let M := fun i => window 4 X k ∧ ∀ l, Prime l → 3 < l → l ≤ v → passesLinear l p i k
    let P := window 4 X k ∧ LargePair t.U (sunRule.Q p k)
    have hc : cost t X p k ≤
        (t.den : Int)*(if P then 1 else 0) +
        (t.den : Int)*(if M 0 then 1 else 0) +
        (t.den : Int)*(if M 1 then 1 else 0) := by
      unfold cost
      by_cases hs : support t X p k
      · have hm : Prime (sunRule.Q p k) ∧ ¬ok p k → M 0 ∨ M 1 := by
          intro h
          by_cases hh : Prime (p-k-1)
          · exact .inr ⟨hs.1,linear_sifted hp hv hs.1 h.1 (by decide) hh⟩
          · have hm' : Prime (p-k) := Classical.byContradiction fun hn => h.2 ⟨hh,hn⟩
            exact .inl ⟨hs.1,linear_sifted hp hv hs.1 h.1 (by decide) (by simpa using hm')⟩
        rw [ite_eq_left hs]
        have he : P ↔ LargePair t.U (sunRule.Q p k) := ⟨And.right,fun h => ⟨hs.1,h⟩⟩
        by_cases hq : Prime (sunRule.Q p k) ∧ ¬ok p k
        · rcases hm hq with h | h <;>
            simp only [he,ite_eq_left h,ite_eq_left hq] <;>
            split <;> split <;> simp <;> omega
        · simp only [he,ite_eq_right hq]
          split <;> split <;> split <;> simp <;> omega
      · rw [ite_eq_right hs]
        split <;> split <;> split <;> simp <;> omega
    rw [show Transfer.total (k::s) (cost t X p) =
        cost t X p k + Transfer.total s (cost t X p) by simp [Transfer.total]]
    simp only [tally_cons,Int.natCast_add,Int.mul_add] at ih ⊢
    simp only [M,P] at hc
    simp only [apply_ite (fun n : Nat => (n : Int)),Int.natCast_zero,Int.natCast_one]
    omega

/-- A finite upper bound for both debits in the signed argument. The
cutoffs may differ between the determinant and linear sieves. -/
theorem charge_bound (t : Test) {X p v w : Nat}
    (hpos : 0 < p) (hlo : X ≤ p) (hp : p ≤ 2*X)
    (ho : 2 ≤ t.U) (hsize : 4*shift p < 3*((t.U : Int)+1)^2)
    (hv : v ≤ t.U) (hw : 4*w ≤ X) :
    charge t X p ≤ (t.den : Int) *
      (↑(sieveCost t.U X p v) + ↑(linearSift X p w 0) + ↑(linearSift X p w 1)) := by
  apply Int.le_trans (charge_aux t hlo hw (List.range (2*X+1)))
  apply Int.mul_le_mul_of_nonneg_left _ (Int.natCast_nonneg _)
  have := semiprime_bound hpos hp ho hsize hv
  unfold linearSift
  omega

end
end Sun.Determinant
