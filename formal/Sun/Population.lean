import Sun.Chain
import Sun.Short

/-!
# A quantitative prime supply on every large dyadic interval

We compare the central binomial coefficient to the products contributed by
primes below the square root, primes at most two thirds of the scale, and
primes in the actual population. All bounds use integer arithmetic.
-/

namespace Sun.Chain
open Classical
noncomputable section
namespace Population

/-! ## Prime multiplicities and the factorial recursion -/

private def ord (p n : Nat) : Nat :=
  if h : 1 < p ∧ 0 < n ∧ p ∣ n then ord p (n/p) + 1 else 0
termination_by n
decreasing_by exact Nat.div_lt_self h.2.1 h.1

private theorem ord_zero {p n : Nat} (h : ¬ p ∣ n) : ord p n = 0 := by
  rw [ord, dite_eq_right (fun a => h a.2.2)]

private theorem ord_one {p : Nat} (hp : Prime p) : ord p 1 = 0 := by
  apply ord_zero
  intro h
  have := hp.1
  have := Nat.eq_one_of_dvd_one h
  omega

private theorem ord_step {p n : Nat} (hp : Prime p) (hn : 0 < n) :
    ord p (p*n) = ord p n + 1 := by
  have hpp : 0 < p := Nat.lt_of_lt_of_le (by decide) hp.1
  rw [ord, dite_eq_left ⟨hp.1, Nat.mul_pos hpp hn, Nat.dvd_mul_right p n⟩,
    Nat.mul_div_cancel_left _ hpp]

private theorem prime_mul {p a b : Nat} (hp : Prime p) (hd : p ∣ a*b) :
    p ∣ a ∨ p ∣ b := by
  obtain ⟨u,v,hu,hv,e⟩ := Nat.dvd_mul.mp hd
  rcases hp.2 u (e ▸ Nat.dvd_mul_right u v) with h | h
  · rw [h, Nat.one_mul] at e
    exact Or.inr (e ▸ hv)
  · exact Or.inl (h ▸ hu)

private theorem ord_mul {p a b : Nat} (hp : Prime p) (ha : 0 < a) (hb : 0 < b) :
    ord p (a*b) = ord p a + ord p b := by
  have ht := hp.1
  by_cases hx : p ∣ a
  · have hi := Nat.div_lt_self ha ht
    have hk : 0 < a/p := Nat.div_pos (Nat.le_of_dvd ha hx) (by omega)
    have he := Nat.mul_div_cancel' hx
    have hs := ord_step hp hk
    rw [he] at hs
    rw [hs, ← he, Nat.mul_assoc, ord_step hp (Nat.mul_pos hk hb), ord_mul hp hk hb, he]
    omega
  by_cases hy : p ∣ b
  · have hi := Nat.div_lt_self hb ht
    have hk : 0 < b/p := Nat.div_pos (Nat.le_of_dvd hb hy) (by omega)
    have he := Nat.mul_div_cancel' hy
    have hs := ord_step hp hk
    rw [he] at hs
    rw [hs, ← he, Nat.mul_left_comm, ord_step hp (Nat.mul_pos ha hk), ord_mul hp ha hk, he]
    omega
  rw [ord_zero hx, ord_zero hy, ord_zero (fun h => (prime_mul hp h).elim hx hy)]
termination_by a+b
decreasing_by all_goals omega

private theorem ord_self {p : Nat} (hp : Prime p) : ord p p = 1 := by
  simpa only [Nat.mul_one, ord_one hp] using ord_step hp (Nat.zero_lt_one)

private theorem ord_pos {p n : Nat} (hp : Prime p) (hn : 0 < n) :
    0 < ord p n ↔ p ∣ n := by
  constructor
  · intro h
    exact Classical.byContradiction fun h' => by rw [ord_zero h'] at h; omega
  · intro hd
    rw [ord, dite_eq_left ⟨hp.1, hn, hd⟩]
    exact Nat.succ_pos _

private theorem ord_mono {p a b : Nat} (hp : Prime p) (hb : 0 < b) (hd : a ∣ b) :
    ord p a ≤ ord p b := by
  obtain ⟨k, rfl⟩ := hd
  rw [ord_mul hp (Nat.pos_of_mul_pos_right hb) (Nat.pos_of_mul_pos_left hb)]
  omega

private theorem dvd_of_ord {a b : Nat} (ha : 0 < a) (hb : 0 < b)
    (h : ∀ p, Prime p → ord p a ≤ ord p b) : a ∣ b := by
  obtain ⟨s, rfl, hs⟩ := Sun.Short.factorization a ha
  induction s generalizing b with
  | nil => simp
  | cons p s ih =>
    have hp : Prime p := hs p (by simp)
    rw [List.prod_cons] at ha h ⊢
    have hpos := Nat.pos_of_mul_pos_left ha
    have hd : p ∣ b := (ord_pos hp hb).mp <| Nat.lt_of_lt_of_le
      (by rw [ord_step hp hpos]; omega) (h p hp)
    obtain ⟨k,rfl⟩ := hd
    have hk := Nat.pos_of_mul_pos_left hb
    apply Nat.mul_dvd_mul_left
    apply ih hk (fun q hq => hs q (by simp [hq])) hpos
    intro q hq
    have he := h q hq
    have hpp := Nat.pos_of_mul_pos_right ha
    rw [ord_mul hq hpp hpos, ord_mul hq hpp hk] at he
    omega

private def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

private theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => exact Nat.zero_lt_one
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

private theorem ord_fac {p : Nat} (hp : Prime p) (n : Nat) :
    ord p (fac n) = n/p + ord p (fac (n/p)) := by
  have hpp := hp.1
  have hpos : 0 < p := by omega
  induction n with
  | zero => simp
  | succ n ih =>
    rw [fac, ord_mul hp (Nat.succ_pos _) (fac_pos n), ih]
    by_cases hd : p ∣ n+1
    · obtain ⟨k, he⟩ := hd
      cases k with
      | zero => simp at he
      | succ k =>
        have hq : n / p = k := by
          apply Nat.div_eq_of_lt_le
          · rw [Nat.mul_succ] at he
            rw [Nat.mul_comm]; omega
          · rw [Nat.mul_comm]; omega
        rw [Nat.succ_eq_add_one n, he, hq, Nat.mul_div_cancel_left _ hpos, fac, ord_step hp (Nat.succ_pos _),
          ord_mul hp (Nat.succ_pos _) (fac_pos k)]
        omega
    · have hq : (n+1) / p = n/p := by
        apply Nat.div_eq_of_lt_le
        · have := Nat.div_mul_le_self n p
          omega
        · have hu := (Nat.div_lt_iff_lt_mul hpos).mp (Nat.lt_succ_self (n/p))
          rw [Nat.succ_eq_add_one] at hu
          have hne : n+1 ≠ (n/p+1)*p := fun he => hd ⟨n/p+1, he.trans (Nat.mul_comm _ _)⟩
          omega
      rw [ord_zero hd, hq, Nat.zero_add]

private theorem ord_fac_small {p n : Nat} (hp : Prime p) (hn : n < p) :
    ord p (fac n) = 0 := by
  rw [ord_fac hp, Nat.div_eq_of_lt hn, fac, ord_one hp]

/-! ## Pascal coefficients and elementary size bounds -/

private def binom : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | a+1, b+1 => binom a (b+1) + binom (a+1) b

private theorem fac_binom (a b : Nat) :
    fac (a+b) = fac a * fac b * binom a b := by
  induction a generalizing b with
  | zero => simp [fac, binom]
  | succ a ih =>
    induction b with
    | zero => simp [fac, binom]
    | succ b hb =>
      have ha := ih (b+1)
      rw [show a + (b+1) = a+1+b from by omega] at ha
      rw [show a+1+(b+1) = (a+1+b)+1 from by omega, fac, binom]
      rw [fac.eq_2 a] at hb
      rw [fac.eq_2 b] at ha
      rw [fac.eq_2 a, fac.eq_2 b]
      grind

private theorem binom_pos (a b : Nat) : 0 < binom a b := by
  have h := fac_pos (a+b)
  rw [fac_binom] at h
  exact Nat.pos_of_mul_pos_left h

private theorem binom_upper (a b : Nat) : binom a b ≤ 2^(a+b-1) := by
  induction a generalizing b with
  | zero => rw [binom]; exact Nat.pow_pos (by decide)
  | succ a ih =>
    induction b with
    | zero => rw [binom]; exact Nat.pow_pos (by decide)
    | succ b hb =>
      have ha := ih (b+1)
      rw [binom, show a+1+(b+1)-1 = (a+1+b-1)+1 from by omega, Nat.pow_succ]
      rw [show a+(b+1) = a+1+b from by omega] at ha
      omega

private theorem central_step (n : Nat) :
    (n+1)*binom (n+1) (n+1) = 2*(2*n+1)*binom n n := by
  apply Nat.mul_left_cancel (Nat.mul_pos (Nat.succ_pos n) (Nat.mul_pos (fac_pos n) (fac_pos n)))
  have ha := fac_binom (n+1) (n+1)
  rw [show n+1+(n+1) = n+n+1+1 from by omega, fac, fac, fac_binom n n,
    fac.eq_2 n] at ha
  grind

private theorem central_lower (n : Nat) : 2^(2*n) ≤ (2*n+1)*binom n n := by
  induction n with
  | zero => simp [binom]
  | succ n ih =>
    have ha := Nat.mul_le_mul_left 4 ih
    have hb := central_step n
    rw [Nat.mul_succ, Nat.pow_add, Nat.mul_comm _ (2^2)]
    grind

private theorem ord_binom {p : Nat} (hp : Prime p) (a b : Nat) :
    ord p (fac (a+b)) = ord p (fac a) + ord p (fac b) + ord p (binom a b) := by
  rw [fac_binom, ord_mul hp (Nat.mul_pos (fac_pos a) (fac_pos b)) (binom_pos a b),
    ord_mul hp (fac_pos a) (fac_pos b)]

/-- During repeated division by p, the numerator index can exceed the
sum of the two denominator indices by at most one. -/
private theorem quotient_gap {a b n p : Nat} (hp : 0 < p) (h : n ≤ a+b+1) :
    n/p ≤ a/p + b/p + 1 := by
  apply Nat.le_of_lt_succ
  apply (Nat.div_lt_iff_lt_mul hp).mpr
  have ha := (Nat.div_lt_iff_lt_mul hp).mp (Nat.lt_succ_self (a/p))
  have hb := (Nat.div_lt_iff_lt_mul hp).mp (Nat.lt_succ_self (b/p))
  simp only [Nat.succ_mul, Nat.add_mul] at ha hb ⊢
  omega

private theorem power_fac_bound {a b n p : Nat} (hp : Prime p) (hn : 0 < n)
    (h : n ≤ a+b+1) :
    p^(ord p (fac n) - (ord p (fac a) + ord p (fac b))) ≤ n := by
  induction n using Nat.strongRecOn generalizing a b with
  | ind n ih =>
    by_cases hs : n < p
    · rw [ord_fac_small hp hs, Nat.zero_sub, Nat.pow_zero]
      exact hn
    have hpp := hp.1
    have hx : 0 < p := by omega
    have hq := quotient_gap hx h
    have hi := ih (n/p) (Nat.div_lt_self hn hpp)
      (Nat.div_pos (Nat.le_of_not_gt hs) hx) hq
    apply Nat.le_trans _ (Nat.div_mul_le_self n p)
    apply Nat.le_trans _ (Nat.mul_le_mul_right p hi)
    rw [← Nat.pow_succ]
    apply Nat.pow_le_pow_right hx
    rw [ord_fac hp n, ord_fac hp a, ord_fac hp b]
    omega

private theorem power_binom {p a b : Nat} (hp : Prime p) (hn : 0 < a+b) :
    p^ord p (binom a b) ≤ a+b := by
  have h := power_fac_bound hp hn (Nat.le_succ (a+b))
  rw [ord_binom hp, Nat.add_sub_cancel_left] at h
  exact h

private theorem ord_binom_zero {p a b : Nat} (hp : Prime p) (h : a+b < p) :
    ord p (binom a b) = 0 := by
  have he := ord_binom hp a b
  rw [ord_fac_small hp h] at he
  omega

private theorem ord_binom_pos {p a b : Nat} (hp : Prime p) (ha : a < p)
    (hb : b < p) (h : p ≤ a+b) : 1 ≤ ord p (binom a b) := by
  have he := ord_binom hp a b
  rw [ord_fac_small hp ha, ord_fac_small hp hb, ord_fac hp (a+b)] at he
  have := Nat.div_pos h (Nat.lt_trans Nat.zero_lt_one hp.1)
  omega

/-- No prime in the middle gap divides the central binomial coefficient. -/
private theorem central_gap {p n : Nat} (hp : Prime p) (hn : p ≤ n)
    (hg : 2*n < 3*p) (hs : 2*n < p*p) : ord p (binom n n) = 0 := by
  have hpp := hp.1
  have hpos : 0 < p := by omega
  have he := ord_binom hp n n
  have hq : n/p = 1 := Nat.div_eq_of_lt_le (by omega) (by omega)
  have hr : (n+n)/p = 2 := Nat.div_eq_of_lt_le (by omega) (by omega)
  have ht : 2 < p := by
    have := (Nat.div_lt_iff_lt_mul hpos).mpr (show n+n < p*p by omega)
    omega
  rw [ord_fac hp (n+n), ord_fac hp n, hq, hr, ord_fac_small hp ht,
    ord_fac_small hp (show 1 < p by omega)] at he
  omega

/-! ## Product of primes up to a cutoff -/

private def primes (m : Nat) := select (List.range (m+1)) Prime

private theorem mem_primes {m p : Nat} : p ∈ primes m ↔ p ≤ m ∧ Prime p := by
  simp only [primes, mem_select, List.mem_range, Nat.lt_succ_iff]

private theorem primes_pos (m : Nat) : 0 < (primes m).prod :=
  Sun.Short.prod_pos (fun _ h => (mem_primes.mp h).2)

private theorem ord_prod_primes {p : Nat} (hp : Prime p) {s : List Nat}
    (hs : s.Nodup) (h : ∀ q ∈ s, Prime q) :
    ord p s.prod = if p ∈ s then 1 else 0 := by
  induction s with
  | nil => simp [ord_one hp]
  | cons q s ih =>
    obtain ⟨hq, hs⟩ := List.nodup_cons.mp hs
    have hprime := h q (by simp)
    have ht : ∀ r ∈ s, Prime r := fun r hr => h r (by simp [hr])
    rw [List.prod_cons, ord_mul hp (Nat.lt_trans Nat.zero_lt_one hprime.1)
      (Sun.Short.prod_pos ht), ih hs ht]
    by_cases he : p = q
    · subst q
      simp [ord_self hp, hq]
    · have hd : ¬p ∣ q := by
        intro hd
        have := hp.1
        rcases hprime.2 _ hd with e | e <;> omega
      simp [ord_zero hd, he]

private theorem ord_primes {p : Nat} (hp : Prime p) (m : Nat) :
    ord p (primes m).prod = if p ≤ m then 1 else 0 := by
  rw [ord_prod_primes hp (s := primes m) (nodup_select List.nodup_range _) (fun q h => (mem_primes.mp h).2)]
  simp only [mem_primes, hp, and_true]

private theorem primorial_bound (m : Nat) : (primes m).prod ≤ 2^(2*m) := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases hm : m ≤ 1
    · have he : primes m = [] := by
        apply List.eq_nil_iff_forall_not_mem.mpr
        intro p h
        obtain ⟨hl, hp, _⟩ := mem_primes.mp h
        omega
      rw [he, List.prod_nil]
      exact Nat.pow_pos (by decide)
    let a := (m+1)/2
    let b := m/2
    have he : a+b = m := by unfold a b; omega
    have hb : b ≤ a := by unfold a b; omega
    have ha : a < m := by unfold a; omega
    have hd : (primes m).prod ∣ (primes a).prod * binom a b := by
      apply dvd_of_ord (primes_pos m) (Nat.mul_pos (primes_pos a) (binom_pos a b))
      intro p hp
      rw [ord_mul hp (primes_pos a) (binom_pos a b), ord_primes hp m, ord_primes hp a]
      by_cases hp1 : p ≤ a
      · rw [ite_eq_left hp1]
        split <;> omega
      by_cases hp2 : p ≤ m
      · have := ord_binom_pos hp (show a < p by omega) (show b < p by omega)
          (show p ≤ a+b by omega)
        rw [ite_eq_left hp2]
        omega
      rw [ite_eq_right hp2]
      exact Nat.zero_le _
    apply Nat.le_trans (Nat.le_of_dvd (Nat.mul_pos (primes_pos a) (binom_pos a b)) hd)
    apply Nat.le_trans (Nat.mul_le_mul (ih a ha) (binom_upper a b))
    rw [← Nat.pow_add]
    apply Nat.pow_le_pow_right (by decide)
    unfold a b
    omega

/-! ## The three contributions to the central coefficient -/

private theorem ord_pow {p : Nat} (hp : Prime p) (k : Nat) : ord p (p^k) = k := by
  induction k with
  | zero => rw [Nat.pow_zero, ord_one hp]
  | succ k ih =>
    have hpp := Nat.lt_trans Nat.zero_lt_one hp.1
    rw [Nat.pow_succ, ord_mul hp (Nat.pow_pos hpp) hpp, ord_self hp, ih]

private theorem member_dvd {s : List Nat} {n : Nat} (hn : n ∈ s) : n ∣ s.prod := by
  induction s with
  | nil => simp at hn
  | cons x s ih =>
    rw [List.prod_cons]
    rcases List.mem_cons.mp hn with rfl | h
    · exact Nat.dvd_mul_right _ _
    · exact Nat.dvd_trans (ih h) (Nat.dvd_mul_left _ _)

private theorem prod_bound {s : List Nat} {B : Nat} (h : ∀ x ∈ s, 0 < x ∧ x ≤ B) :
    0 < s.prod ∧ s.prod ≤ B^s.length := by
  induction s with
  | nil => simp
  | cons x s ih =>
    obtain ⟨hx, hu⟩ := h x (by simp)
    obtain ⟨hs, ht⟩ := ih fun y hy => h y (by simp [hy])
    rw [List.prod_cons, List.length_cons, Nat.pow_succ, Nat.mul_comm _ B]
    exact ⟨Nat.mul_pos hx hs, Nat.mul_le_mul hu ht⟩

private theorem central_upper (n T : Nat) (hn : 0 < n) (hs : 2*n < T*T)
    (s : List Nat) (h : ∀ p, p ∈ s ↔ (n ≤ p ∧ p ≤ 2*n) ∧ Prime p) :
    binom n n ≤ (2*n)^T * 2^(2*(2*n/3)) * (2*n)^s.length := by
  let L := (select (List.range T) Prime).map fun p => p^ord p (binom n n)
  let M := primes (2*n/3)
  have hl : 0 < L.prod ∧ L.prod ≤ (2*n)^L.length := by
    apply prod_bound
    intro x hx
    obtain ⟨p, hm, rfl⟩ := List.mem_map.mp hx
    have hp := (mem_select.mp hm).2
    exact ⟨Nat.pow_pos (Nat.lt_trans Nat.zero_lt_one hp.1), by
      simpa only [Nat.two_mul] using power_binom (a := n) (b := n) hp (by omega)⟩
  have hm : 0 < M.prod := primes_pos _
  have hu : 0 < s.prod ∧ s.prod ≤ (2*n)^s.length := by
    apply prod_bound
    intro x hx
    obtain ⟨⟨ha,hb⟩, _⟩ := (h x).mp hx
    exact ⟨by omega, hb⟩
  have hy : L.length ≤ T := by
    unfold L select
    rw [List.length_map]
    exact Nat.le_trans (List.length_filter_le _ _) (Nat.le_of_eq List.length_range)
  have hr := Nat.mul_pos (Nat.mul_pos hl.1 hm) hu.1
  suffices hd : binom n n ∣ L.prod * M.prod * s.prod from
    Nat.le_trans (Nat.le_of_dvd hr hd) (Nat.mul_le_mul
      (Nat.mul_le_mul (Nat.le_trans hl.2 (Nat.pow_le_pow_right (by omega) hy))
        (primorial_bound _)) hu.2)
  apply dvd_of_ord (binom_pos _ _) hr
  intro p hp
  rw [ord_mul hp (Nat.mul_pos hl.1 hm) hu.1, ord_mul hp hl.1 hm]
  by_cases ha : p < T
  · have hx : p^ord p (binom n n) ∈ L :=
      List.mem_map_of_mem (mem_select.mpr ⟨List.mem_range.mpr ha, hp⟩)
    have hv := ord_mono hp hl.1 (member_dvd hx)
    rw [ord_pow hp] at hv
    omega
  have hlt := Nat.lt_of_lt_of_le hs
    (Nat.mul_le_mul (Nat.le_of_not_gt ha) (Nat.le_of_not_gt ha))
  have hv : ord p (binom n n) < 2 := by
    apply (Nat.pow_lt_pow_iff_right hp.1).mp
    rw [Nat.pow_two]
    exact Nat.lt_of_le_of_lt (power_binom hp (by omega)) (by omega)
  by_cases hb : p ≤ 2*n/3
  · have hd : p ∣ M.prod := member_dvd (mem_primes.mpr ⟨hb, hp⟩)
    have := (ord_pos hp hm).mpr hd
    omega
  by_cases hc : p ≤ n
  · rw [central_gap hp hc (by omega) hlt]
    exact Nat.zero_le _
  by_cases he : p ≤ 2*n
  · have hd : p ∣ s.prod := member_dvd ((h p).mpr ⟨⟨by omega, he⟩, hp⟩)
    have := (ord_pos hp hu.1).mpr hd
    omega
  rw [ord_binom_zero hp (by omega)]
  exact Nat.zero_le _

private theorem exponent_bound (n T : Nat) (hn : 0 < n) (hs : 2*n < T*T)
    (s : List Nat) (h : ∀ p, p ∈ s ↔ (n ≤ p ∧ p ≤ 2*n) ∧ Prime p) :
    2*n ≤ (T+1)*(n.log2+2) + 2*(2*n/3) + (n.log2+2)*s.length := by
  have hb : 2*n+1 ≤ 2^(n.log2+2) := by
    have hx := (Nat.log2_lt (by omega : n ≠ 0)).mp (Nat.lt_succ_self _)
    rw [Nat.pow_succ _ (n.log2+1)]
    omega
  have hx : 2*n ≤ 2^(n.log2+2) := by omega
  apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
  apply Nat.le_trans (central_lower n)
  apply Nat.le_trans (Nat.mul_le_mul hb (central_upper n T hn hs s h))
  have hi := Nat.mul_le_mul_left (2^(n.log2+2))
    (Nat.mul_le_mul (Nat.mul_le_mul_right (2^(2*(2*n/3))) (Nat.pow_le_pow_left hx T))
      (Nat.pow_le_pow_left hx s.length))
  apply Nat.le_trans hi
  rw [← Nat.pow_mul, ← Nat.pow_mul, ← Nat.pow_add, ← Nat.pow_add, ← Nat.pow_add]
  rw [Nat.mul_comm (n.log2+2) T, Nat.add_mul T 1, Nat.one_mul]
  exact Nat.le_of_eq (by congr 1; omega)

/-! ## An explicit square-root cutoff and the resulting population -/

private theorem exp_growth (l : Nat) (hl : 8 ≤ l) : 12*(2*l+3) < 2^l := by
  induction l with
  | zero => omega
  | succ l ih =>
    by_cases he : l = 7
    · subst l; decide
    have := ih (by omega)
    rw [Nat.pow_succ]
    omega

private theorem cutoff (n : Nat) (hn : 2^16 ≤ n) :
    ∃ T, 2*n < T*T ∧ 3*((T+1)*(n.log2+2)) < n := by
  let l := n.log2/2
  have hv : 16 ≤ n.log2 := (Nat.le_log2 (by omega)).mpr hn
  have hl : 8 ≤ l := by unfold l; omega
  have hmin : 2^l*2^l ≤ n := by
    rw [← Nat.pow_add]
    exact (Nat.le_log2 (by omega)).mp (by unfold l; omega)
  have hmax : n < 2^(l+l+2) := (Nat.log2_lt (by omega)).mp (by unfold l; omega)
  rw [Nat.pow_add, Nat.pow_add] at hmax
  refine ⟨3*2^l, ?_, ?_⟩
  · rw [show 3*2^l*(3*2^l) = 9*(2^l*2^l) by
      change _ = 3*3*(2^l*2^l)
      ac_rfl]
    omega
  have h1 : 3*2^l+1 ≤ 4*2^l := by
    have := Nat.pow_pos (n := l) (by decide : 0 < 2)
    omega
  have h2 : n.log2+2 ≤ 2*l+3 := by unfold l; omega
  apply Nat.lt_of_lt_of_le _ hmin
  apply Nat.lt_of_le_of_lt (Nat.mul_le_mul_left 3 (Nat.mul_le_mul h1 h2))
  rw [show 3*(4*2^l*(2*l+3)) = 12*(2*l+3)*2^l by
    change _ = (3*4)*(2*l+3)*2^l
    ac_rfl]
  exact Nat.mul_lt_mul_of_pos_right (exp_growth _ hl) (Nat.pow_pos (by decide))

/-- For any list containing exactly the primes in the closed dyadic interval.
Repeated primes are allowed, so the lower bound applies in particular to
the filtered range used by the chain. -/
theorem dyadic_lower {n : Nat} (hn : 2^16 ≤ n) (s : List Nat)
    (h : ∀ p, p ∈ s ↔ (n ≤ p ∧ p ≤ 2*n) ∧ Prime p) :
    n < 4*(n.log2+1)*s.length := by
  obtain ⟨T, ht, he⟩ := cutoff n hn
  have hb := exponent_bound n T (by omega) ht s h
  have hl : 16 ≤ n.log2 := (Nat.le_log2 (by omega)).mpr hn
  have hx : 3*(n.log2+2) ≤ 4*(n.log2+1) := by omega
  apply Nat.lt_of_lt_of_le _ (Nat.mul_le_mul_right s.length hx)
  rw [Nat.mul_assoc]
  omega

end Population

namespace Plan

/-- Unconditional count of the actual prime parents, before exclusions. -/
theorem population_lower (g : Plan) (j : Nat) (hx : 2^16 ≤ g.X j) :
    g.X j < 4*((g.X j).log2+1)*(g.population j).length := by
  apply Population.dyadic_lower hx
  intro p
  simp only [population, mem_select, List.mem_range, Nat.lt_succ_iff]
  exact ⟨fun h => ⟨⟨h.2.1, h.1⟩, h.2.2⟩, fun h => ⟨h.1.2, h.1.1, h.2⟩⟩


namespace Data

variable (a : Data)

private theorem scale_cutoff {m W : Nat} (h : a.Scale m W) (j : Nat) : 2^16 ≤ a.X j := by
  have hx (i : Nat) : a.plan.X i * a.plan.X i ≤ 32*a.plan.X (i+1) := by
    change a.X i * a.X i ≤ 32*a.X (i+1)
    rw [← h.iterate]
    exact Nat.mul_le_mul_right _ (by rcases h.normal with e | e <;> rw [e] <;> decide)
  have hi : 4 ≤ m+j := Nat.le_trans h.index (Nat.le_add_right _ _)
  apply Nat.le_trans _ (a.plan.saving_below_scale h.index h.first hx j)
  exact Nat.pow_le_pow_right (by decide) (Nat.pow_le_pow_left hi 2)

private theorem saving_log {m W : Nat} (h : a.Scale m W)
    (hl : (a.X 0).log2+1 ≤ 2^m) (j : Nat) :
    8*((a.X j).log2+1) ≤ saving m j := by
  have hi : 4 ≤ m+j := Nat.le_trans h.index (Nat.le_add_right _ _)
  have hq : 4*(m+j) ≤ (m+j)^2 := by
    rw [Nat.pow_two]
    exact Nat.mul_le_mul_right _ hi
  have he : (a.X j).log2+1 ≤ 2^(m+j) := by
    rw [Nat.pow_add]
    exact Nat.le_trans (a.scale_log h j) (Nat.mul_le_mul_right _ hl)
  apply Nat.le_trans (Nat.mul_le_mul_left 8 he)
  change 2^3*2^(m+j) ≤ 2^((m+j)^2)
  rw [← Nat.pow_add]
  exact Nat.pow_le_pow_right (by decide) (by omega)

/-- A purely numerical test for having more primes than the sum of the
pruning and congruence budgets, valid at every level of the plan. -/
theorem population_bound_at {m W : Nat} (h : a.Scale m W)
    (hl : (a.X 0).log2+1 ≤ 2^m) (j : Nat)
    (hc : 8*((a.X j).log2+1)*linearCost a.rules (a.M j) (a.Z j) (2*a.X j) ≤ a.X j) :
    a.X j / saving m j + linearCost a.rules (a.M j) (a.Z j) (2*a.X j)
      < (a.plan.population j).length := by
  have hs := Nat.le_trans
    (Nat.mul_le_mul_right (a.X j / saving m j) (a.saving_log h hl j))
    (Nat.mul_div_le (a.X j) (saving m j))
  have hp : a.X j < 4*((a.X j).log2+1)*(a.plan.population j).length :=
    a.plan.population_lower j (a.scale_cutoff h j)
  apply Nat.lt_of_mul_lt_mul_left (a := 4*((a.X j).log2+1))
  rw [Nat.mul_add]
  rw [Nat.mul_assoc] at hs hc hp
  simp only [Nat.mul_assoc]
  omega

/-- The initial prime population premise of the linked-row theorems
follows from the scale constraints and a linear congruence cost bound. -/
theorem population_bound {m W : Nat} (h : a.Scale m W)
    (hl : (a.X 0).log2+1 ≤ 2^m)
    (hc : 8*((a.X 0).log2+1)*linearCost a.rules (a.M 0) (a.Z 0) (2*a.X 0) ≤ a.X 0) :
    a.X 0 / saving m 0 + linearCost a.rules (a.M 0) (a.Z 0) (2*a.X 0)
      < (a.plan.population 0).length :=
  a.population_bound_at h hl 0 hc

end Data
end Plan
end
end Sun.Chain
