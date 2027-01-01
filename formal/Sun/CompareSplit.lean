import Sun.CompareTree

/-!
# The finite Type I and Type II decomposition

For small products, the optional marked prime gives an odd squarefree
modulus at most V U. In fact every modulus in the resulting sum occurs
at most once. For large products the other variable has coefficient
bounded by the divisor count. All truncations on q are exact.
-/

namespace Sun.Compare
open Sun.Chain Sun.Endpoint Classical
noncomputable section

variable {α β : Type}

theorem sum_map (s : List α) (d : α → β) (f : β → Int) :
    sum (s.map d) f = sum s (fun x => f (d x)) := by simp [sum, Function.comp_def]

theorem sum_flat (s : List α) (d : α → List β) (f : β → Int) :
    sum (s.flatMap d) f = sum s (fun x => sum (d x) f) := by
  induction s <;> simp_all [sum_append]

theorem sum_split (s : List α) (P : α → Prop) (f : α → Int) :
    sum s f = sum (select s P) f + sum (select s (fun x => ¬P x)) f := by
  induction s with
  | nil => simp [select]
  | cons x xs ih =>
    by_cases h : P x <;> simp [select,h] at ih ⊢ <;> omega

theorem sum_indicator (s : List α) (P : α → Prop) [DecidablePred P] :
    sum s (fun x => if P x then 1 else 0) = ((select s P).length : Int) := by
  induction s with
  | nil => simp [select]
  | cons x xs ih =>
    by_cases h : P x <;> simp [select,h] at ih ⊢ <;> omega

theorem sum_single [DecidableEq α] {s : List α} (hs : s.Nodup) (a : α) (f : α → Int) :
    sum s (fun x => if x = a then f x else 0) = if a ∈ s then f a else 0 := by
  induction s with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp hs
    rw [sum_cons,ih ht]
    by_cases h : x = a
    · subst x; simp [hn]
    · simp [h,Ne.symm h]

def upto (Y : Nat) := List.range (Y+1)

@[simp] theorem mem_upto {q Y : Nat} : q ∈ upto Y ↔ q ≤ Y := by
  simp [upto, Nat.lt_succ_iff]

theorem sum_multiples (Y : Nat) {d : Nat} (hd : 0 < d) (F : Nat → Int) :
    sum (upto Y) (fun q => if d ∣ q then F q else 0) =
    sum (upto Y) (fun m => if d*m ≤ Y then F (d*m) else 0) := by
  let K := fun q m => if q = d*m then F q else 0
  refine Eq.trans ?_ ((swap (upto Y) (upto Y) K).trans ?_)
  · apply sum_congr
    intro q hq
    by_cases hdiv : d ∣ q
    · obtain ⟨k,rfl⟩ := hdiv
      have hk : k ∈ upto Y := mem_upto.mpr
        (Nat.le_trans (Nat.le_mul_of_pos_left k hd) (mem_upto.mp hq))
      have he : K (d*k) = fun m => if m = k then F (d*k) else 0 := by
        funext m
        have hi : d*k = d*m ↔ m = k :=
          ⟨fun h => (Nat.mul_left_cancel hd h).symm, fun h => h ▸ rfl⟩
        simp only [K,hi]
      rw [he,sum_single (s := upto Y) List.nodup_range k (fun _ => F (d*k))]
      simp [hk,Nat.dvd_mul_right]
    · have he : K q = fun _ => 0 := by
        funext m
        exact ite_eq_right (fun e => hdiv ⟨m,e⟩)
      rw [he,sum_zero,ite_eq_right hdiv]
  · apply sum_congr
    intro m _
    simp only [K]
    rw [sum_single (s := upto Y) List.nodup_range (d*m) F]
    simp [upto,Nat.lt_succ_iff]

def marks (Z U : Nat) : List Nat := select (upto U) fun p => Z ≤ p ∧ Prime p

theorem count_marks (Z U q : Nat) :
    sum (marks Z U) (fun p => if p ∣ q then 1 else 0) = ((marked Z U q).length : Int) := by
  have he : select (marks Z U) (· ∣ q) = marked Z U q := by
    unfold marks marked select upto
    rw [List.filter_filter]
    congr 1
    funext p
    by_cases h : p ∣ q <;> simp [h]
  rw [← he]
  exact sum_indicator _ (· ∣ q)

def small (Z V : Nat) := select (leaves Z V) fun l => l.d ≤ V

def large (Z V : Nat) := select (leaves Z V) fun l => ¬l.d ≤ V

theorem small_spec {Z V : Nat} {l : Leaf} (hv : 1 ≤ V) (hl : l ∈ small Z V) :
    Valid Z V l ∧ l.d ≤ V ∧ l.cap = Z := by
  obtain ⟨h,hd⟩ := mem_select.mp hl
  have hh := valid hv l h
  exact ⟨hh,hd,(hh.shape.resolve_right (fun e => Nat.not_lt.mpr hd e.1)).2⟩

theorem large_spec {Z V : Nat} {l : Leaf} (hv : 1 ≤ V) (hl : l ∈ large Z V) :
    Valid Z V l ∧ V < l.d ∧ l.d ≤ V * Z ∧ Prime l.cap ∧
    l.cap < Z ∧ l.cap ∣ l.d ∧ l.d/l.cap ≤ V := by
  obtain ⟨h,hd⟩ := mem_select.mp hl
  have hh := valid hv l h
  exact ⟨hh, hh.shape.resolve_left (fun e => hd e.1)⟩

def block (Z U : Nat) (l : Leaf) : List (Nat × Int) :=
  (l.d,l.sign) :: (marks Z U).map fun p => (p*l.d,-l.sign)

def moduli (Z U V : Nat) := (small Z V).flatMap (block Z U)

def SieveMod (N d : Nat) : Prop := d % 2 = 1 ∧ Sun.Short.Squarefree d ∧ d ≤ N

private theorem mark_avoid {Z U b d p : Nat} (h : Smooth Z b d) (hp : p ∈ marks Z U) :
    ¬p ∣ d := by
  obtain ⟨_,hz,hprime⟩ := mem_select.mp hp
  exact fun e => Nat.not_le.mpr (h _ hprime e).2.1 hz

theorem moduli_spec {Z U V : Nat} (hz : 3 ≤ Z) (hu : 1 ≤ U) (hv : 1 ≤ V)
    {a : Nat × Int} (ha : a ∈ moduli Z U V) :
    SieveMod (V*U) a.1 ∧ a.2.natAbs = 1 := by
  obtain ⟨l,hl,h⟩ := List.mem_flatMap.mp ha
  obtain ⟨hvalid,hd,_⟩ := small_spec hv hl
  rcases List.mem_cons.mp h with rfl | hm
  · exact ⟨⟨hvalid.smooth.odd,hvalid.sf,Nat.le_trans hd (Nat.le_mul_of_pos_right _ hu)⟩,
      hvalid.sign⟩
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hm
  obtain ⟨hpu,hzp,hprime⟩ := mem_select.mp hp
  have ho : p%2 = 1 := by
    have hn : ¬2 ∣ p := by
      intro e; rcases hprime.2 2 e with h' | h' <;> omega
    rw [Nat.dvd_iff_mod_eq_zero] at hn
    omega
  refine ⟨⟨?_,square_extend hvalid.sf hprime (mark_avoid hvalid.smooth hp),?_⟩,?_⟩
  · simp [Nat.mul_mod p l.d 2,ho,hvalid.smooth.odd]
  · rw [Nat.mul_comm V]
    exact Nat.mul_le_mul (mem_upto.mp hpu) hd
  · simp [hvalid.sign]

private theorem block_nodup {Z U V : Nat} {l : Leaf} (h : Valid Z V l) :
    ((block Z U l).map Prod.fst).Nodup := by
  simp only [block,List.map_cons,List.map_map,Function.comp_def]
  rw [List.nodup_cons]
  constructor
  · intro hm
    obtain ⟨p,hp,he⟩ := List.mem_map.mp hm
    exact mark_avoid h.smooth hp ⟨l.d,he.symm⟩
  · have hd : 0 < l.d := by have := h.smooth.odd; omega
    exact List.Pairwise.map (fun p => p*l.d)
      (fun _ _ hne he => hne (Nat.mul_right_cancel hd he))
      (show (marks Z U).Nodup from nodup_select List.nodup_range _)

private theorem mark_recover {Z U V p : Nat} {l : Leaf} (h : Valid Z V l)
    (hp : p ∈ marks Z U) {n : Nat} (hn : n ∈ (block Z U l).map Prod.fst) (hd : p ∣ n) :
    n = p*l.d := by
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hn
  have hnd := mark_avoid h.smooth hp
  rcases List.mem_cons.mp ha with rfl | hm
  · exact (hnd hd).elim
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hm
  have hp' := (mem_select.mp hp).2.2
  change p ∣ r*l.d at hd
  rw [Nat.mul_comm,prime_cancel hp' hnd] at hd
  rcases (mem_select.mp hr).2.2.2 p hd with he | he
  · have := hp'.1; omega
  · rw [he]

private theorem recover {Z U V : Nat} {l k : Leaf} {n : Nat}
    (hl : Valid Z V l) (hk : Valid Z V k)
    (hn : n ∈ (block Z U l).map Prod.fst) (hm : n ∈ (block Z U k).map Prod.fst) :
    l.d = k.d := by
  by_cases h : ∃ p ∈ marks Z U, p ∣ n
  · obtain ⟨p,hp,hd⟩ := h
    have hpos := (mem_select.mp hp).2.2.1
    exact Nat.mul_left_cancel (by omega) ((mark_recover hl hp hn hd).symm.trans
      (mark_recover hk hp hm hd))
  · have hbase (i : Leaf) (hi : n ∈ (block Z U i).map Prod.fst) : n = i.d := by
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hi
      rcases List.mem_cons.mp ha with rfl | hx
      · rfl
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
      exact (h ⟨p,hp,Nat.dvd_mul_right _ _⟩).elim
    exact (hbase l hn).symm.trans (hbase k hm)

private theorem flat_nodup {Z V : Nat} (U : Nat) {s : List Leaf}
    (h : ∀ l ∈ s, Valid Z V l) (hs : (s.map Leaf.d).Nodup) :
    ((s.flatMap (block Z U)).map Prod.fst).Nodup := by
  induction s with
  | nil => simp
  | cons l s ih =>
    have hl := h l (by simp)
    have ht : ∀ k ∈ s, Valid Z V k := fun k hk => h k (by simp [hk])
    obtain ⟨hn,hs'⟩ := List.nodup_cons.mp hs
    rw [List.flatMap_cons,List.map_append,List.nodup_append]
    refine ⟨block_nodup hl, ih ht hs', ?_⟩
    intro n hm r hr he
    subst r
    rw [List.map_flatMap] at hr
    obtain ⟨k,hk,hkn⟩ := List.mem_flatMap.mp hr
    exact hn (List.mem_map.mpr ⟨k,hk,(recover hl (ht k hk) hm hkn).symm⟩)

/-- The coefficient of every small modulus has absolute value at most one,
even after the marked term has been included. -/
theorem moduli_nodup {Z U V : Nat} (hv : 1 ≤ V) :
    ((moduli Z U V).map Prod.fst).Nodup :=
  flat_nodup (V := V) U (fun _ hl => (small_spec hv hl).1)
    ((leaves_nodup Z V).sublist (List.filter_sublist.map _))

theorem large_nodup (Z V : Nat) : ((large Z V).map Leaf.d).Nodup :=
  (leaves_nodup Z V).sublist (List.filter_sublist.map _)

def residue (q d : Nat) : Int := if d ∣ q ∧ q%2 = 1 then 1 else 0

def piece (Z U q : Nat) (l : Leaf) : Int :=
  if l.d ∣ q ∧ largest Z q ≤ l.cap then l.sign * factor Z U q else 0

theorem block_value {Z U V : Nat} {l : Leaf} (hv : 1 ≤ V) (hl : l ∈ small Z V) (q : Nat) :
    piece Z U q l = sum (block Z U l) (fun a => a.2 * residue q a.1) := by
  obtain ⟨hs,_,hc⟩ := small_spec hv hl
  have term (p : Nat) (hp : p ∈ marks Z U) :
      -l.sign * residue q (p*l.d) =
      (-l.sign * residue q l.d) * (if p ∣ q then 1 else 0) := by
    have hdiv := Sun.Short.divisor_separation (n := q) (mem_select.mp hp).2.2
      (mark_avoid hs.smooth hp)
    by_cases e : p ∣ q <;> simp [residue,hdiv,e]
  rw [block,sum_cons,sum_map]
  have he := sum_congr term
  rw [mul_sum (marks Z U) (fun x => if x ∣ q then 1 else 0),count_marks] at he
  simp only [piece,hc,largest_bound,and_true,he]
  by_cases hd : l.d ∣ q <;> by_cases ho : q%2 = 1 <;>
    simp [factor,residue,hd,ho,Int.mul_sub,Int.neg_mul] <;> omega

def progression (Y : Nat) (W : Nat → Int) (d : Nat) : Int :=
  sum (upto Y) fun q => residue q d * W q

def typeI (Z U V Y : Nat) (W : Nat → Int) : Int :=
  sum (moduli Z U V) fun a => a.2 * progression Y W a.1

def clip (Y : Nat) (W : Nat → Int) (q : Nat) : Int := if q ≤ Y then W q else 0

def kernel (Z U Y : Nat) (W : Nat → Int) (l : Leaf) (m : Nat) : Int :=
  l.sign * factor Z U m * clip Y W (l.d*m)

def typeII (Z U V Y : Nat) (W : Nat → Int) : Int :=
  rect (large Z V) (upto Y) fun l m =>
    if largest Z m ≤ l.cap then kernel Z U Y W l m else 0

def weighted (Z U Y : Nat) (W : Nat → Int) : Int :=
  sum (upto Y) fun q => weight Z U q * W q

private theorem small_sum {Z U V Y : Nat} (hv : 1 ≤ V) (W : Nat → Int) :
    sum (upto Y) (fun q => sum (small Z V) (piece Z U q) * W q) = typeI Z U V Y W := by
  have point (q) : sum (small Z V) (piece Z U q) * W q =
      sum (moduli Z U V) (fun a => a.2 * (residue q a.1 * W q)) := by
    rw [moduli,sum_flat]
    rw [← sum_mul]
    apply sum_congr
    intro l hl
    rw [block_value hv hl,← sum_mul]
    simp only [Int.mul_assoc]
  simp only [point]
  rw [swap (upto Y) (moduli Z U V) (fun q a => a.2 * (residue q a.1 * W q))]
  simp only [typeI, progression,mul_sum]

private theorem large_sum {Z U V Y : Nat} (hv : 1 ≤ V) (W : Nat → Int) :
    sum (upto Y) (fun q => sum (large Z V) (piece Z U q) * W q) = typeII Z U V Y W := by
  simp only [← sum_mul]
  rw [swap (upto Y) (large Z V) (fun q l => piece Z U q l * W q)]
  apply sum_congr
  intro l hl
  obtain ⟨hs,hd,_⟩ := large_spec hv hl
  let F := fun q => if largest Z q ≤ l.cap then l.sign * factor Z U q * W q else 0
  refine Eq.trans ?_ ((sum_multiples Y (show 0 < l.d by omega) F).trans ?_)
  · apply sum_congr
    intro q _
    by_cases h : l.d ∣ q <;> by_cases h' : largest Z q ≤ l.cap <;> simp [F,piece,h,h']
  · apply sum_congr
    intro m _
    simp only [F,cap_product hs.smooth, factor_product hs.smooth, kernel,clip]
    split <;> split <;> simp

/-- An identity for every finite sequence W, with arbitrary signs and no
asymptotic conditions. The Type II comparison is non-strict. -/
theorem decompose {Z U V Y : Nat} (hv : 1 ≤ V) (W : Nat → Int) :
    weighted Z U Y W = typeI Z U V Y W + typeII Z U V Y W := by
  rw [← small_sum hv, ← large_sum hv, ← sum_add]
  apply sum_congr
  intro q _
  rw [weight_expand Z U V]
  change sum (leaves Z V) (piece Z U q) * W q = _
  rw [sum_split (leaves Z V) (fun l => l.d ≤ V), Int.add_mul]
  rfl

end
end Sun.Compare
