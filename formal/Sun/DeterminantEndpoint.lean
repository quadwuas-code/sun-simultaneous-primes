import Sun.Determinant
import Sun.Endpoint

/-!
# The fixed determinant formulation of the semiprime charge

The identity is pointwise for the exact polynomial used by `Sun.Endpoint`.
The ordering of factors includes squares of primes.
-/

namespace Sun.Determinant
open Sun.Chain Sun.Resultant Sun.Endpoint
open Classical
noncomputable section

def shift (p : Nat) : Int := 4*(p : Int)-1

def target (k d q : Nat) : Form := ⟨d,2*(k : Int)+1,4*(q : Int)⟩

theorem target_det (p k d q : Nat) :
    (target k d q).det = shift p ↔ sunRule.Q p k = d*q := by
  rw [sun_eval, ← Int.ofNat_inj]
  simp only [target,Form.det,shift,Int.natCast_mul,Int.natCast_add,Int.natCast_one]
  have eq : (d : Int)*(4*q)-(2*(k : Int)+1)^2 =
      4*((d : Int)*q-(k : Int)*(k+1))-1 := by grind only
  omega

def RepresentedPair (U p k : Nat) : Prop :=
  ∃ d q : Nat, Prime d ∧ Prime q ∧ U < d ∧ d ≤ q ∧
    ∃ A G, Representative (shift p) (target k d q) A G

theorem largePair_iff {p U : Nat} (hp : 0 < p) (ho : 2 ≤ U)
    (hsize : 4*shift p < 3*((U : Int)+1)^2) (k : Nat) :
    LargePair U (sunRule.Q p k) ↔ RepresentedPair U p k := by
  constructor
  · rintro ⟨a,b,ha,hb,hua,hub,he⟩
    have build (d q : Nat) (hd : Prime d) (hq : Prime q) (hud : U < d) (hle : d ≤ q)
        (heq : sunRule.Q p k = d*q) : RepresentedPair U p k := by
      have hn : 0 ≤ ((d : Int)-(U+1))*((d : Int)+(U+1)) :=
        Int.mul_nonneg (by omega) (by omega)
      rw [show ((d : Int)-(U+1))*((d : Int)+(U+1)) =
        (d : Int)^2-((U : Int)+1)^2 by grind only] at hn
      exact ⟨d,q,hd,hq,hud,hle,representative hd (by omega) rfl
        ((target_det p k d q).mpr heq) (by unfold shift; omega) (by omega)⟩
    by_cases hl : a ≤ b
    · exact build a b ha hb hua hl he
    · exact build b a hb ha hub (by omega) (he.trans (Nat.mul_comm _ _))
  · rintro ⟨d,q,hd,hq,hud,hle,A,G,hR⟩
    refine ⟨d,q,hd,hq,hud,by omega,(target_det p k d q).mp ?_⟩
    rw [← hR.represents,det_change,hR.oriented,hR.determinant]
    simp

/-- The two pointwise charges, with the first expressed through primitive
reduced forms. No distribution hypothesis is involved in this equality. -/
theorem cost_eq {p : Nat} (t : Test) (hp : 0 < p) (ho : 2 ≤ t.U)
    (hsize : 4*shift p < 3*((t.U : Int)+1)^2) (X k : Nat) :
    cost t X p k =
      if support t X p k then
        (if RepresentedPair t.U p k then (t.den : Int) else 0) +
        (if Prime (sunRule.Q p k) ∧ ¬ok p k then (t.den : Int) else 0)
      else 0 := by
  simp only [cost,largePair_iff hp ho hsize k]

end
end Sun.Determinant
