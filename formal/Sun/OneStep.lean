import Sun.Infinite
import Sun.ScalesStretch

/-!
# Arithmetic input corresponding to the one-step estimate

Quantities use natural counts, binary digits and integer powers. The
single-scale hypothesis is kept in the type of the reduction. It cannot be
obtained just from the prime population of a dyadic interval.
-/
namespace Sun.Chain.Bridge
open Scales Plan
open Classical
noncomputable section

/-- A poor shift in an ordinary interval. Only its own prime values enter. -/
def poor (f : Filter) (t c y M b u : Nat) : Prop :=
  y ≤ 2*u ∧ (b=1 → u%2 = 1) ∧
  ¬ Obstruction.blocked M ((4 : Int)^b * u - b) ∧
  c * bits y * bits (bits y) * (witnesses f t y b u).length < y

/-- Binary formulation of the modulus bounds. The case M=1 means
there is no exceptional character to remove. -/
def Conductors (M : Nat → Nat) : Prop :=
  ∀ k : Nat, ∃ N, ∀ y ≥ N, 0 < M y ∧ M y ≤ y ∧
    (M y = 1 ∨ Obstruction.Squarefree (M y) ∧ (bits y)^k ≤ M y)

/-- A weaker, discrete form of the input from Proposition 2.1. The
window is the one in the manuscript. The shifts vary over y/2 ≤ u ≤ B*y,
with the required parity for b=1. No graph occurs in this definition.
Here q controls the implicit constant in the stretched exponential. -/
def OneInterval (t B : Nat) (f : Filter) : Prop :=
  ∃ c q : Nat, 0 < c ∧ ∃ M : Nat → Nat, Conductors M ∧
    ∃ N, ∀ y ≥ N, ∀ b ≤ 1,
      localSaving q y * tally (List.range (B*y+1)) (poor f t c y (M y) b) ≤ y

theorem Conductors.control {M : Nat → Nat} (h : Conductors M) (rs : List Rule) (C A : Nat) :
    ∃ N, ∀ y ≥ N, 0 < M y ∧ M y ≤ y ∧
      (M y = 1 ∨ Obstruction.Squarefree (M y) ∧
        Conductor.threshold rs (scaleLoss C A y) ≤ M y) := by
  let d := Conductor.threshold rs (C+8)
  obtain ⟨N,hN⟩ := h (1 + (A+2)*8)
  refine ⟨max N (2^d), ?_⟩
  intro y hy
  obtain ⟨hp,hu,hc⟩ := hN y (Nat.le_trans (Nat.le_max_left _ _) hy)
  refine ⟨hp,hu,?_⟩
  rcases hc with e | ⟨hs,hbig⟩
  · exact .inl e
  have hbound : 2^d ≤ y := Nat.le_trans (Nat.le_max_right _ _) hy
  have hd : d ≤ bits y := Nat.le_trans
    ((Nat.le_log2 (Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.pow_pos (by decide)) hbound))).mpr hbound)
    (Nat.le_succ _)
  refine .inr ⟨hs, ?_⟩
  unfold scaleLoss
  rw [Conductor.threshold_pow]
  apply Nat.le_trans _ hbig
  rw [Nat.pow_add, Nat.pow_one]
  exact Nat.mul_le_mul_right _ hd

theorem interval_to_supply {t B : Nat} {f : Filter} (h : OneInterval t B f)
    (rs : List Rule) (ha : ∀ r ∈ rs, r.b ≤ 1) :
    ∃ C, 0 < C ∧ ∃ M, SingleScale rs f t C B M := by
  obtain ⟨c,q,hc,M,hM,N,hN⟩ := h
  obtain ⟨N₁,h₁⟩ := eventual_saving q B
  obtain ⟨N₂,h₂⟩ := denominator_eventually (6*c)
  refine ⟨6*c,by omega,M,?_⟩
  intro A
  obtain ⟨N₃,h₃⟩ := hM.control rs (6*c) A
  refine ⟨N+N₁+N₂+N₃, ?_⟩
  intro y hy
  obtain ⟨hp,hu,hl⟩ := h₃ y (by omega)
  refine ⟨hp,hu,hl,?_⟩
  intro r hr
  apply Nat.le_trans _ (hN y (by omega) r.b (ha r hr))
  apply Nat.mul_le_mul (h₁ y (by omega))
  unfold badCount
  apply tally_mono
  intro u _ hb
  refine ⟨hb.1, hb.2.1, hb.2.2.1, ?_⟩
  apply Nat.lt_of_not_ge
  intro hge
  exact Nat.not_le_of_lt hb.2.2.2 (branch_from_count hc (h₂ y (by omega)) hge)


/-- The only variable shifts tested here are ordinary integers.
The proof produces a common set for *all* rules and all later strategies. -/
theorem menu_from_intervals {B : Nat} {rs : List Rule}
    (hf : Fits rs B) (h : OneInterval 1 B allOffsets) :
    ∃ C M, 0 < C ∧ InfiniteMenu rs 1 C M noTest := by
  obtain ⟨C,hc,M,hs⟩ := interval_to_supply h rs (fun _ hr => (hf.2 _ hr).1.1)
  exact ⟨C,M,hc,generic_menu hf hc hs⟩

/-- The linked case, starting on every sufficiently large multiple of 16.
The scale, numerical growth, and initial prime count are all proved in the
deduction. No estimate for a prescribed initial row is claimed. -/
theorem linked_from_intervals (h : OneInterval 4 3 linked) :
    (∃ N, ∀ n ≥ N, LinkedRows n) ∧
    ∃ C M, 0 < C ∧ InfiniteMenu [sunRule] 4 C M sunTest := by
  exact linked_chains (interval_to_supply h [sunRule] (fun r hr => (sun_fits.2 r hr).1.1))

/-- Concrete specialization to the menu of square and consecutive-product
jumps. The user may choose between the two at every step. -/
theorem mixed_from_intervals (h : OneInterval 1 3 allOffsets) :
    ∃ C M, 0 < C ∧ InfiniteMenu [squareRule,sunRule] 1 C M noTest := by
  apply menu_from_intervals _ h
  refine ⟨by decide, ?_⟩
  intro r hr
  rcases List.mem_cons.mp hr with rfl | hr
  · exact ⟨⟨by decide, fun he => by change 0 = 1 at he; omega⟩, by decide⟩
  · exact sun_fits.2 r hr

end
end Sun.Chain.Bridge
