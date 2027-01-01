import Std

/-!
# Explicit linked Sun rows

Trial division is certified by the Lean kernel. Binary subdivision bounds
recursion depth. The final three blocks cover every integer in [2,278530).
-/

namespace Sun.Examples

def IsPrime (n : Nat) : Prop :=
  2 ≤ n ∧ ∀ d : Nat, d ∣ n → d = 1 ∨ d = n

def Free (n a b : Nat) : Prop :=
  ∀ d, a ≤ d → d < b → ¬ d ∣ n

theorem Free.join {n a b c : Nat} (u : Free n a b) (v : Free n b c) :
    Free n a c := by
  intro d lo hi
  by_cases h : d < b
  · exact u d lo h
  · exact v d (by omega) hi

def block (n : Nat) : Nat → Nat → Bool
  | 0, a => n % a != 0
  | j+1, a => block n j a && block n j (a + 2^j)

theorem block_sound (n j a : Nat) (h : block n j a = true) :
    Free n a (a + 2^j) := by
  induction j generalizing a with
  | zero =>
    intro d lo hi hd
    have hda : d = a := by simp only [Nat.pow_zero] at hi; omega
    subst d
    simp [block, Nat.mod_eq_zero_of_dvd hd] at h
  | succ j ih =>
    simp only [block, Bool.and_eq_true] at h
    rw [Nat.pow_succ, Nat.mul_two, ← Nat.add_assoc]
    exact (ih a h.1).join (ih _ h.2)

theorem prime_of_free (n b : Nat) (lo : 2 ≤ n) (hi : n < b*b) (h : Free n 2 b) :
    IsPrime n := by
  refine ⟨lo, ?_⟩
  intro d hd
  obtain ⟨e, he⟩ := hd
  have de : d ∣ n := ⟨e,he⟩
  have ed : e ∣ n := ⟨d, he.trans (Nat.mul_comm d e)⟩
  by_cases h₁ : d = 1
  · exact Or.inl h₁
  by_cases h₂ : e = 1
  · exact Or.inr (by simpa [h₂] using he.symm)
  have dn : d ≠ 0 := by intro z; simp [z] at he; omega
  have en : e ≠ 0 := by intro z; simp [z] at he; omega
  have bd : b ≤ d := Nat.le_of_not_lt fun lt => h d (by omega) lt de
  have be : b ≤ e := Nat.le_of_not_lt fun lt => h e (by omega) lt ed
  rw [he] at hi
  exact False.elim (Nat.not_le_of_lt hi (Nat.mul_le_mul bd be))

theorem proper_factor {n : Nat} (d : Nat) (lo : 1 < d) (hi : d < n) (dvd : d ∣ n) :
    ¬ IsPrime n := by
  intro p
  rcases p.2 d dvd with h | h <;> omega

theorem prime67 : IsPrime 67 :=
  prime_of_free 67 10 (by decide) (by decide) (block_sound 67 3 2 (by decide +kernel))

theorem prime373 : IsPrime 373 :=
  prime_of_free 373 34 (by decide) (by decide) (block_sound 373 5 2 (by decide +kernel))

theorem prime5923 : IsPrime 5923 :=
  prime_of_free 5923 130 (by decide) (by decide) (block_sound 5923 7 2 (by decide +kernel))

theorem prime1166929 : IsPrime 1166929 :=
  prime_of_free 1166929 2050 (by decide) (by decide) (block_sound 1166929 11 2 (by decide +kernel))

set_option maxHeartbeats 20000000 in
private theorem left_block : block 75780520609 17 2 = true := by decide +kernel

set_option maxHeartbeats 20000000 in
private theorem middle_block : block 75780520609 17 131074 = true := by decide +kernel

set_option maxHeartbeats 5000000 in
private theorem right_block : block 75780520609 14 262146 = true := by decide +kernel

theorem prime75780520609 : IsPrime 75780520609 :=
  prime_of_free 75780520609 278530 (by decide) (by decide)
    (((block_sound _ 17 2 left_block).join (block_sound _ 17 131074 middle_block)).join
      (block_sound _ 14 262146 right_block))

/-- A nontrivial row, with both easy offsets excluded by compositeness. -/
def Row (n u p q : Nat) : Prop :=
  2 ≤ u ∧ u < n ∧ n + u = p ∧ n + u^2 = q ∧
  ¬ IsPrime n ∧ ¬ IsPrime (n + 1) ∧ IsPrime p ∧ IsPrime q

theorem four_rows :
    Row 49 18 67 373 ∧ Row 298 75 373 5923 ∧
    Row 4845 1078 5923 1166929 ∧ Row 891648 275281 1166929 75780520609 := by
  exact ⟨⟨by decide, by decide, rfl, rfl,
          proper_factor 7 (by decide) (by decide) (by decide),
          proper_factor 2 (by decide) (by decide) (by decide), prime67, prime373⟩,
         ⟨by decide, by decide, rfl, rfl,
          proper_factor 2 (by decide) (by decide) (by decide),
          proper_factor 13 (by decide) (by decide) (by decide), prime373, prime5923⟩,
         ⟨by decide, by decide, rfl, rfl,
          proper_factor 3 (by decide) (by decide) (by decide),
          proper_factor 2 (by decide) (by decide) (by decide), prime5923, prime1166929⟩,
         ⟨by decide, by decide, rfl, rfl,
          proper_factor 2 (by decide) (by decide) (by decide),
          proper_factor 11 (by decide) (by decide) (by decide), prime1166929, prime75780520609⟩⟩

end Sun.Examples
