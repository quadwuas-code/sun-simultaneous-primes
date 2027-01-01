import Sun.Endpoint
import Sun.CompareCut

/-!
# A stopped inclusion-exclusion for the weight in the chain problem

Expand in increasing order of the odd primes below Z. At the first
product u exceeding V, sum all further inclusion-exclusion choices exactly.
What remains is the test that q/u has no prime divisor strictly between
the crossing prime and Z. In particular q/u can contain another copy
of the crossing prime. Each u occurs only once.
-/

namespace Sun.Compare
open Sun.Chain Sun.Endpoint Classical
noncomputable section

private theorem prime_two : Prime 2 := by
  refine ⟨by decide, fun d hd => ?_⟩
  have := Nat.le_of_dvd (by decide : 0 < 2) hd
  have := Nat.pos_of_dvd_of_pos hd (by decide : 0 < 2)
  omega

theorem prime_cancel {p d n : Nat} (hp : Prime p) (hd : ¬p ∣ d) :
    p ∣ d*n ↔ p ∣ n := by
  constructor
  · intro h
    have h' := (Sun.Short.divisor_separation hp hd (n := d*n)).mpr
      ⟨h,Nat.dvd_mul_right _ _⟩
    rw [Nat.mul_comm p] at h'
    have hp' : 0 < d := Nat.pos_of_ne_zero fun e => hd (by rw [e]; exact Nat.dvd_zero _)
    exact Nat.dvd_of_mul_dvd_mul_left hp' h'
  · exact fun h => Nat.dvd_trans h (Nat.dvd_mul_left _ _)

theorem square_extend {d p : Nat} (hs : Sun.Short.Squarefree d)
    (hp : Prime p) (hd : ¬p ∣ d) : Sun.Short.Squarefree (p*d) := by
  intro r hr
  rcases Sun.Short.peel_divisor hp hr with h | ⟨e,_,he⟩
  · exact hs r h
  have hpr : p ∣ r := by
    by_cases h : p ∣ r
    · exact h
    exact (prime_cancel hp h).mp ⟨e,he⟩
  have hh := Nat.dvd_trans (Nat.mul_dvd_mul hpr hpr) hr
  exact (hd (Nat.dvd_of_mul_dvd_mul_left (by have := hp.1; omega) hh)).elim

def smallPrimes (Z : Nat) : List Nat := select (List.range Z) fun p => 2 < p ∧ Prime p

def largest (Z q : Nat) : Nat :=
  (select (smallPrimes Z) (· ∣ q)).foldr max 0

private theorem fold_le (s : List Nat) (b : Nat) :
    s.foldr max 0 ≤ b ↔ ∀ p ∈ s, p ≤ b := by
  induction s <;> simp [*,Nat.max_le]

theorem largest_le (Z q b : Nat) :
    largest Z q ≤ b ↔ ∀ p, Prime p → 2 < p → p < Z → p ∣ q → p ≤ b := by
  rw [largest, fold_le]
  simp only [smallPrimes,mem_select, List.mem_range]
  exact ⟨fun h p hp ho hz hd => h p ⟨⟨hz,ho,hp⟩,hd⟩,
    fun h p hp => h p hp.1.2.2 hp.1.2.1 hp.1.1 hp.2⟩

theorem largest_bound (Z q : Nat) : largest Z q ≤ Z :=
  (largest_le ..).mpr fun _ _ _ hz _ => Nat.le_of_lt hz

private def Tail (Z b : Nat) (ps : List Nat) : Prop :=
  ps.Pairwise (· < ·) ∧ ∀ p, p ∈ ps ↔ Prime p ∧ b < p ∧ p < Z

private theorem Tail.initial (Z : Nat) : Tail Z 2 (smallPrimes Z) := by
  refine ⟨List.pairwise_lt_range.filter _,fun p => ?_⟩
  simp only [smallPrimes,mem_select,List.mem_range]
  grind

private theorem Tail.next {Z b p : Nat} {ps : List Nat} (h : Tail Z b (p::ps)) :
    (Prime p ∧ b < p ∧ p < Z) ∧ Tail Z p ps := by
  have hp := (h.2 p).mp (by simp)
  obtain ⟨hlt, hs⟩ := List.pairwise_cons.mp h.1
  refine ⟨hp, hs, fun x => ⟨fun hx => ?_, fun hx => ?_⟩⟩
  · have hh := (h.2 x).mp (by simp [hx])
    exact ⟨hh.1,hlt _ hx,hh.2.2⟩
  · have hm := (h.2 x).mpr ⟨hx.1,Nat.lt_trans hp.2.1 hx.2.1,hx.2.2⟩
    exact (List.mem_cons.mp hm).resolve_left (Nat.ne_of_gt hx.2.1)

private theorem Tail.step {Z b p : Nat} {ps : List Nat} (h : Tail Z b (p::ps))
    (hb : 2 ≤ b) (q : Nat) :
    largest Z q ≤ b ↔ largest Z q ≤ p ∧ ¬p ∣ q := by
  obtain ⟨⟨hp,hbp,hpz⟩,ht⟩ := h.next
  constructor
  · intro hc
    exact ⟨by omega,fun hd => (Nat.not_le.mpr hbp)
      ((largest_le ..).mp hc p hp (by omega) hpz hd)⟩
  · rintro ⟨hc,hn⟩
    apply (largest_le ..).mpr
    intro r hr ho hz hd
    by_cases hbr : b < r
    · have hm := (h.2 r).mpr ⟨hr,hbr,hz⟩
      have hrp := (largest_le ..).mp hc r hr ho hz hd
      rcases List.mem_cons.mp hm with rfl | hmem
      · exact (hn hd).elim
      · have := ((ht.2 r).mp hmem).2.1
        omega
    · omega

structure Leaf where
  d : Nat
  cap : Nat
  sign : Int

private def grow (Z V : Nat) : List Nat → Nat → Int → List Leaf
  | [], d, a => [⟨d,Z,a⟩]
  | p::ps, d, a => grow Z V ps d a ++
      if p*d ≤ V then grow Z V ps (p*d) (-a) else [⟨p*d,p,-a⟩]

def leaves (Z V : Nat) := grow Z V (smallPrimes Z) 1 1

private def value (Z q : Nat) (l : Leaf) : Int :=
  if l.d ∣ q ∧ largest Z q ≤ l.cap then l.sign else 0

private theorem grow_value {Z V b d q : Nat} {ps : List Nat} (a : Int)
    (h : Tail Z b ps) (hb : 2 ≤ b)
    (hd : ∀ p ∈ ps, ¬p ∣ d) :
    sum (grow Z V ps d a) (value Z q) =
    if d ∣ q ∧ largest Z q ≤ b then a else 0 := by
  induction ps generalizing b d a with
  | nil =>
    have hc : largest Z q ≤ b := by
      refine (largest_le ..).mpr (fun p hp _ hz _ => ?_)
      exact Nat.le_of_not_gt fun hbp =>
        List.not_mem_nil ((h.2 p).mpr ⟨hp,hbp,hz⟩)
    simp [grow,value,largest_bound Z q,hc]
  | cons p ps ih =>
    obtain ⟨⟨hp,hbp,_⟩,ht⟩ := h.next
    have hd' : ∀ r ∈ ps, ¬r ∣ d := fun r hr => hd _ (by simp [hr])
    have hpd : ∀ r ∈ ps, ¬r ∣ p*d := by
      intro r hr
      obtain ⟨hrp,hpr,_⟩ := (ht.2 r).mp hr
      rw [prime_cancel hrp (fun e => Nat.not_le.mpr hpr
        (Nat.le_of_dvd (by have := hp.1; omega) e))]
      exact hd' r hr
    rw [grow,sum_append,ih a ht (by omega) hd']
    simp only [h.step hb]
    have hdiv := Sun.Short.divisor_separation (n := q) hp (hd _ (by simp))
    have he : sum (if p*d ≤ V then grow Z V ps (p*d) (-a) else [⟨p*d,p,-a⟩])
        (value Z q) = if p*d ∣ q ∧ largest Z q ≤ p then -a else 0 := by
      split
      · exact ih _ ht (by omega) hpd
      · simp [value]
    rw [he]
    by_cases e : p ∣ q <;> by_cases f : d ∣ q <;> by_cases g : largest Z q ≤ p <;>
      simp [e,f,g,hdiv] <;> omega

/-- Every selected prime is odd, below Z, and at most the final bound. -/
def Smooth (Z b d : Nat) : Prop :=
  ∀ p, Prime p → p ∣ d → 2 < p ∧ p < Z ∧ p ≤ b

theorem Smooth.one (Z b : Nat) : Smooth Z b 1 := by
  intro p hp hd
  have := Nat.eq_one_of_dvd_one hd
  have := hp.1
  omega

theorem Smooth.odd {Z b d : Nat} (h : Smooth Z b d) : d % 2 = 1 := by
  by_cases he : 2 ∣ d
  · have := (h 2 prime_two he).1
    omega
  · rw [Nat.dvd_iff_mod_eq_zero] at he
    omega

private theorem Smooth.extend {Z b d p : Nat} (h : Smooth Z b d)
    (hb : 2 ≤ b) (hbp : b < p) (hpz : p < Z) (hp : Prime p) :
    Smooth Z p (p*d) := by
  intro r hr hd
  rcases Sun.Short.peel_divisor hp hd with hrd | ⟨e,_,he⟩
  · obtain ⟨ho,hz,hle⟩ := h r hr hrd
    exact ⟨ho,hz,by omega⟩
  · rcases hr.2 p ⟨e,he⟩ with h1 | rfl <;> omega

structure Valid (Z V : Nat) (l : Leaf) : Prop where
  sign : l.sign.natAbs = 1
  sf : Sun.Short.Squarefree l.d
  smooth : Smooth Z l.cap l.d
  shape : (l.d ≤ V ∧ l.cap = Z) ∨
    (V < l.d ∧ l.d ≤ V * Z ∧ Prime l.cap ∧ l.cap < Z ∧ l.cap ∣ l.d ∧ l.d/l.cap ≤ V)

private theorem grow_valid {Z V b d : Nat} {ps : List Nat} {a : Int}
    (h : Tail Z b ps) (hb : 2 ≤ b) (ha : a.natAbs = 1)
    (hd : Smooth Z b d) (hs : Sun.Short.Squarefree d) (hv : d ≤ V) :
    ∀ l ∈ grow Z V ps d a, Valid Z V l := by
  induction ps generalizing b d a with
  | nil =>
    intro l hl
    simp [grow] at hl
    subst l
    refine ⟨ha,hs,?_,.inl ⟨hv,rfl⟩⟩
    intro p hp hpd
    obtain ⟨ho,hz,_⟩ := hd p hp hpd
    exact ⟨ho,hz,Nat.le_of_lt hz⟩
  | cons p ps ih =>
    obtain ⟨⟨hp,hbp,hpz⟩,ht⟩ := h.next
    intro l hl
    rw [grow,List.mem_append] at hl
    rcases hl with hx | hx
    · apply ih ht (by omega) ha _ hs hv l hx
      intro r hr hrd
      obtain ⟨ho,hz,hle⟩ := hd r hr hrd
      exact ⟨ho,hz,by omega⟩
    have hsm := hd.extend hb hbp hpz hp
    have hsf := square_extend hs hp (fun e => Nat.not_le.mpr hbp (hd p hp e).2.2)
    have ha' : (-a).natAbs = 1 := by simp [ha]
    split at hx
    next hle => exact ih ht (by omega) ha' hsm hsf hle l hx
    next hgt =>
      simp only [List.mem_singleton] at hx
      subst l
      refine ⟨ha',hsf,hsm,.inr ⟨Nat.lt_of_not_ge hgt,?_,hp,hpz,Nat.dvd_mul_right _ _,?_⟩⟩
      · rw [Nat.mul_comm V]
        exact Nat.mul_le_mul (Nat.le_of_lt hpz) hv
      · simpa only [Nat.mul_div_cancel_left d (show 0 < p by omega)] using hv

theorem valid {Z V : Nat} (hv : 1 ≤ V) : ∀ l ∈ leaves Z V, Valid Z V l :=
  grow_valid (Tail.initial Z) (by decide) (by decide) (Smooth.one _ _)
    (fun r hr => Nat.eq_one_of_dvd_one (Nat.dvd_trans (Nat.dvd_mul_right _ _) hr)) hv

private theorem grow_div {Z V d : Nat} {ps : List Nat} {a : Int} :
    ∀ l ∈ grow Z V ps d a, d ∣ l.d := by
  induction ps generalizing d a with
  | nil => simp [grow]
  | cons p ps ih =>
    intro l hl
    rw [grow,List.mem_append] at hl
    rcases hl with hl | hl
    · exact ih l hl
    apply Nat.dvd_trans (Nat.dvd_mul_left d p)
    split at hl
    · exact ih _ hl
    · simp only [List.mem_singleton] at hl
      simp [hl]

private theorem grow_avoid {Z V d r : Nat} {ps : List Nat} {a : Int}
    (hr : Prime r) (hd : ¬r ∣ d) (h : ∀ p ∈ ps, ¬r ∣ p) :
    ∀ l ∈ grow Z V ps d a, ¬r ∣ l.d := by
  induction ps generalizing d a with
  | nil => simpa [grow] using hd
  | cons p ps ih =>
    intro l hl
    have ht : ∀ x ∈ ps, ¬r ∣ x := fun x hx => h x (by simp [hx])
    have hp : ¬ r ∣ p*d := by rw [prime_cancel hr (h p (by simp))]; exact hd
    rw [grow,List.mem_append] at hl
    rcases hl with hl | hl
    · exact ih hd ht l hl
    split at hl
    · exact ih hp ht l hl
    · simp only [List.mem_singleton] at hl
      rw [hl]
      exact hp

private theorem grow_nodup {Z V d b : Nat} {ps : List Nat} {a : Int}
    (h : Tail Z b ps) (hd : ∀ p ∈ ps, ¬p ∣ d) :
    ((grow Z V ps d a).map Leaf.d).Nodup := by
  induction ps generalizing b d a with
  | nil => simp [grow]
  | cons p ps ih =>
    obtain ⟨⟨hp,_,_⟩,ht⟩ := h.next
    have hd' : ∀ r ∈ ps, ¬r ∣ d := fun r hr => hd r (by simp [hr])
    have havoid : ∀ r ∈ ps, ¬ p ∣ r := by
      intro r hr he
      obtain ⟨hrp,hpr,_⟩ := (ht.2 r).mp hr
      rcases hrp.2 p he with h1 | h2 <;> have := hp.1 <;> omega
    rw [grow,List.map_append,List.nodup_append]
    refine ⟨ih ht hd',?_,?_⟩
    · split
      · apply ih ht
        intro r hr
        obtain ⟨hrp,hpr,_⟩ := (ht.2 r).mp hr
        rw [prime_cancel hrp (fun e => Nat.not_le.mpr hpr
          (Nat.le_of_dvd (by have := hp.1; omega) e))]
        exact hd' r hr
      · simp
    · intro x hx y hy he
      obtain ⟨l,hl,rfl⟩ := List.mem_map.mp hx
      obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hy
      apply grow_avoid hp (hd _ (by simp)) havoid l hl
      rw [he]
      apply Nat.dvd_trans (Nat.dvd_mul_right p d)
      split at hk
      · exact grow_div k hk
      · simp only [List.mem_singleton] at hk
        simp [hk]

private theorem initial_avoid {Z : Nat} : ∀ p ∈ smallPrimes Z, ¬ p ∣ 1 := by
  intro p hp hd
  have := ((Tail.initial Z).2 p |>.mp hp).2.1
  have := Nat.eq_one_of_dvd_one hd
  omega

theorem leaves_nodup (Z V : Nat) : ((leaves Z V).map Leaf.d).Nodup :=
  grow_nodup (Tail.initial _) initial_avoid

def factor (Z U n : Nat) : Int :=
  if n%2 = 1 then 1 - ((marked Z U n).length : Int) else 0

theorem factor_bound {Z U n : Nat} (hn : 0 < n) :
    (factor Z U n).natAbs ≤ Obstruction.tau n := by
  have hp : 1 ≤ Obstruction.tau n :=
    List.length_pos_of_mem (Obstruction.divisor_mem hn (Nat.one_dvd _))
  have hm : (marked Z U n).length ≤ Obstruction.tau n :=
    List.Nodup.length_le_of_subset (nodup_select List.nodup_range _) fun _ h =>
      Obstruction.divisor_mem hn (mem_select.mp h).2.2.2
  unfold factor
  split <;> omega

theorem factor_product {Z U b d : Nat} (h : Smooth Z b d) (n : Nat) :
    factor Z U (d*n) = factor Z U n := by
  have hm : marked Z U (d*n) = marked Z U n := by
    unfold marked select
    congr 1
    funext p
    apply decide_eq_decide.mpr
    by_cases hp : Z ≤ p ∧ Prime p
    · have hh : ¬p ∣ d := fun e => Nat.not_le.mpr (h p hp.2 e).2.1 hp.1
      simp [prime_cancel hp.2 hh]
    · grind
  simp [factor, hm, Nat.mul_mod d n 2, h.odd]

theorem cap_product {Z b d : Nat} (h : Smooth Z b d) (n : Nat) :
    largest Z (d*n) ≤ b ↔ largest Z n ≤ b := by
  rw [largest_le,largest_le]
  constructor
  · exact fun hh p hp ho hz hd => hh _ hp ho hz (Nat.dvd_trans hd (Nat.dvd_mul_left _ _))
  · intro hh p hp ho hz hd
    by_cases hpd : p ∣ d
    · exact (h p hp hpd).2.2
    · exact hh _ hp ho hz ((prime_cancel hp hpd).mp hd)

theorem weight_expand (Z U V q : Nat) :
    weight Z U q = sum (leaves Z V)
      (fun l => if l.d ∣ q ∧ largest Z q ≤ l.cap then l.sign * factor Z U q else 0) := by
  have he := grow_value (V := V) (q := q) 1 (Tail.initial Z) (by decide) initial_avoid
  have eq' : weight Z U q = sum (leaves Z V) (value Z q) * factor Z U q := by
    rw [leaves,he]
    by_cases ho : q % 2 = 1
    · have hh : largest Z q ≤ 2 ↔ ∀ p, Prime p → p ∣ q → Z ≤ p := by
        rw [largest_le]
        constructor
        · intro h p hp hd
          have hp2 : p ≠ 2 := by
            intro heq; subst p; rw [Nat.dvd_iff_mod_eq_zero] at hd; omega
          have := hp.1
          exact Nat.le_of_not_gt (fun hlt => (Nat.not_le.mpr (show 2 < p by omega))
            (h p hp (by omega) hlt hd))
        · intro h p hp _ hz hd
          have := h p hp hd
          omega
      simp [weight, factor, ho,hh]
      split <;> simp
    · simp [weight, factor,ho]
  rw [eq',← sum_mul]
  apply sum_congr
  intro l _
  unfold value
  split <;> simp

end
end Sun.Compare
