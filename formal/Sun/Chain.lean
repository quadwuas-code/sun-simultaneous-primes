import Std

/-!
# Backward pruning for integer quadratic prime chains

All counts are finite. Depth is arbitrary. The one-step prime estimates and
exceptional budgets enter as explicit premises, separately from the graph
argument. No distributional statement about primes is used by the latter.
-/

namespace Sun.Chain

open Classical
noncomputable section

variable {α β : Type}

/-- Sum over a list, including any repetitions. -/
def total (s : List α) (f : α → Nat) : Nat := (s.map f).sum

@[simp] theorem total_nil (f : α → Nat) : total [] f = 0 := rfl

@[simp] theorem total_cons (a : α) (s : List α) (f : α → Nat) :
    total (a :: s) f = f a + total s f := by simp [total]

/-- Number of entries satisfying a predicate. -/
def tally (s : List α) (P : α → Prop) : Nat :=
  total s fun a => if P a then 1 else 0

@[simp] theorem tally_nil (P : α → Prop) : tally [] P = 0 := rfl

@[simp] theorem tally_cons (a : α) (s : List α) (P : α → Prop) :
    tally (a :: s) P = (if P a then 1 else 0) + tally s P := by simp [tally]

theorem tally_filter (s : List α) (P : α → Prop) :
    tally s P = (s.filter fun a => decide (P a)).length := by
  induction s with
  | nil => rfl
  | cons a s ih => by_cases h : P a <;> simp [h, ih, Nat.add_comm]

theorem total_mono {s : List α} {f g : α → Nat} (h : ∀ x ∈ s, f x ≤ g x) :
    total s f ≤ total s g := by
  induction s with
  | nil => simp
  | cons a s ih =>
    simp only [total_cons]
    exact Nat.add_le_add (h a (by simp)) (ih fun x hx => h x (by simp [hx]))

theorem total_add (s : List α) (f g : α → Nat) :
    total s (fun x => f x + g x) = total s f + total s g := by
  induction s <;> simp_all <;> omega

theorem total_const (s : List α) (c : Nat) : total s (fun _ => c) = s.length * c := by
  induction s <;> simp_all [Nat.succ_mul, Nat.add_comm]

theorem total_scale (s : List α) (f : α → Nat) (b : Nat) :
    total s (fun x => b * f x) = b * total s f := by
  induction s <;> simp_all [Nat.mul_add]

theorem tally_mono {s : List α} {P Q : α → Prop}
    (h : ∀ x ∈ s, P x → Q x) : tally s P ≤ tally s Q := by
  apply total_mono
  intro x hx
  by_cases hp : P x
  · simp [hp, h x hx hp]
  · simp [hp]

theorem tally_subadd (s : List α) (P Q : α → Prop) :
    tally s (fun x => P x ∨ Q x) ≤ tally s P + tally s Q := by
  unfold tally
  rw [← total_add]
  apply total_mono
  intro x _
  by_cases hp : P x <;> by_cases hq : Q x <;> simp [hp, hq]

theorem tally_compl (s : List α) (P : α → Prop) :
    tally s P + tally s (fun x => ¬ P x) = s.length := by
  induction s with
  | nil => rfl
  | cons x s ih => by_cases h : P x <;> simp [h] <;> omega

theorem tally_cover (s : List α) (t : List β) (P : α → Prop) (R : β → α → Prop)
    (h : ∀ x ∈ s, P x → ∃ y ∈ t, R y x) :
    tally s P ≤ total t (fun y => tally s (R y)) := by
  induction t generalizing P with
  | nil =>
    simp only [total_nil, tally_filter]
    have he : (s.filter fun a => decide (P a)) = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro x hx
      have hn : ¬ P x := fun hp => by simpa using h x hx hp
      simp [hn]
    simp [he]
  | cons y t ih =>
    simp only [total_cons]
    let B := fun x => P x ∧ ¬ R y x
    have hc : ∀ x ∈ s, B x → ∃ z ∈ t, R z x := by
      intro x hx hb
      obtain ⟨z, hz, hr⟩ := h x hx hb.1
      rcases List.mem_cons.mp hz with rfl | hz
      · exact (hb.2 hr).elim
      · exact ⟨z, hz, hr⟩
    apply Nat.le_trans _ (Nat.add_le_add_left (ih B hc) (tally s (R y)))
    apply Nat.le_trans _ (tally_subadd s (R y) B)
    apply tally_mono
    intro x _ hp
    exact or_iff_not_imp_left.mpr fun hn => ⟨hp, hn⟩

theorem tally_singleton_bound {s : List α} (hs : s.Nodup) {P : α → Prop}
    (hu : ∀ x ∈ s, P x → ∀ y ∈ s, P y → x = y) : tally s P ≤ 1 := by
  induction s with
  | nil => simp
  | cons x s ih =>
    obtain ⟨hx, hs⟩ := List.nodup_cons.mp hs
    rw [tally_cons]
    by_cases hp : P x
    · have he : (s.filter fun a => decide (P a)) = [] := by
        apply List.filter_eq_nil_iff.mpr
        intro a ha
        have hna : ¬ P a := fun h => hx ((hu a (by simp [ha]) h x (by simp) hp) ▸ ha)
        simp [hna]
      simp [hp, tally_filter, he]
    · simp only [hp, ite_false, Nat.zero_add]
      exact ih hs fun a ha hpa b hb hpb => hu a (by simp [ha]) hpa b (by simp [hb]) hpb

theorem tally_labels {s : List α} (hs : s.Nodup) (P : α → Prop)
    (label : α → Nat) (m : Nat) (hb : ∀ x ∈ s, P x → label x < m)
    (hi : ∀ x ∈ s, P x → ∀ y ∈ s, P y → label x = label y → x = y) :
    tally s P ≤ m := by
  let R := fun z x => P x ∧ label x = z
  have hc : ∀ x ∈ s, P x → ∃ z ∈ List.range m, R z x :=
    fun x hx hp => ⟨label x, List.mem_range.mpr (hb x hx hp), hp, rfl⟩
  apply Nat.le_trans (tally_cover s (List.range m) P R hc)
  have hl : total (List.range m) (fun _ => 1) = m := by simp [total_const]
  apply Nat.le_trans _ (Nat.le_of_eq hl)
  apply total_mono
  intro z _
  apply tally_singleton_bound hs
  intro x hx px y hy py
  exact hi x hx px.1 y hy py.1 (px.2.trans py.2.symm)


def Prime (p : Nat) : Prop := 2 ≤ p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

theorem tally_preimage (s : List α) (t : List β) (f : α → β) (P : β → Prop)
    (m : Nat) (ht : ∀ x ∈ s, f x ∈ t)
    (hf : ∀ y ∈ t, tally s (fun x => f x = y) ≤ m) :
    tally s (fun x => P (f x)) ≤ m * tally t P := by
  let R := fun y x => f x = y ∧ P y
  apply Nat.le_trans (tally_cover s t _ R
    (fun x hx hp => ⟨f x, ht x hx, rfl, hp⟩))
  unfold tally
  rw [← total_scale]
  apply total_mono
  intro y hy
  change tally s (R y) ≤ m * (if P y then 1 else 0)
  by_cases h : P y
  · simp only [h, ite_true, Nat.mul_one]
    exact Nat.le_trans (tally_mono fun _ _ hr => hr.1) (hf y hy)
  · simp [tally_filter, R, h]

def pairs (s : List α) (t : α → List β) : List (α × β) :=
  s.flatMap fun x => (t x).map (fun y => (x, y))

@[simp] theorem mem_pairs {s : List α} {t : α → List β} {x : α} {y : β} :
    (x,y) ∈ pairs s t ↔ x ∈ s ∧ y ∈ t x := by
  simp [pairs]

theorem pairs_nodup {s : List α} {t : α → List β}
    (hs : s.Nodup) (ht : ∀ x ∈ s, (t x).Nodup) : (pairs s t).Nodup := by
  apply List.pairwise_flatMap.mpr
  constructor
  · intro x hx
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp _ (ht x hx)
    intro a b hab e
    exact hab (congrArg Prod.snd e)
  · apply List.Pairwise.imp _ hs
    intro a b hab p hp q hq
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp hp
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp hq
    exact fun e => hab (congrArg Prod.fst e)

theorem tally_pairs (s : List α) (t : α → List β) (P : α × β → Prop) :
    tally (pairs s t) P = total s (fun x => tally (t x) fun y => P (x,y)) := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    simp only [total_cons, ← ih]
    simp [pairs, tally, total, Function.comp_def]

/-- Original coefficients with signed constant term. -/
structure Rule where
  a : Nat
  b : Nat
  c : Int
  a_pos : 0 < a

def Rule.base (r : Rule) (p k : Nat) : Nat := k * k + r.b * k + r.a * p

def Rule.Q (r : Rule) (p k : Nat) : Nat := ((r.base p k : Int) + r.c).toNat

theorem Rule.Q_exact (r : Rule) {p k : Nat} (h : 0 < r.Q p k) :
    (r.Q p k : Int) = (k : Int)^2 + (r.b : Int) * k + (r.a : Int) * p + r.c := by
  unfold Rule.Q at *
  rw [Int.toNat_of_nonneg (by omega)]
  simp [Rule.base, Int.pow_succ]

theorem mod_spacing {k l m : Nat} (hk : k < l) (he : k % m = l % m) :
    k + m ≤ l := by
  have ha := Nat.mod_add_div k m
  have hb := Nat.mod_add_div l m
  have hd : k / m < l / m := by
    apply Nat.lt_of_mul_lt_mul_left (a := m)
    omega
  have hh := Nat.mul_le_mul_left m hd
  rw [Nat.mul_succ] at hh
  omega

/-- A gap of `2a` in the offsets exceeds the entire variation in `ap`.
The weaker interval `k > X/4` handles both normalizations in the paper. -/
theorem Rule.spacing (r : Rule) {X p p' k l : Nat}
    (hp : p ≤ 2 * X) (hp' : X ≤ p') (hk : X < 4 * k)
    (hl : k + 2 * r.a ≤ l) : r.base p k < r.base p' l := by
  have hq := Nat.mul_le_mul hl hl
  have he : (k + 2 * r.a) * (k + 2 * r.a) =
      k*k + r.a * (4*k) + (2*r.a)*(2*r.a) := by
    simp only [Nat.add_mul, Nat.mul_add, ← Nat.mul_assoc]
    rw [Nat.mul_comm k 2, Nat.mul_right_comm 2 k r.a, Nat.mul_comm r.a 4,
      Nat.mul_assoc 4, Nat.mul_assoc 2 r.a k]
    omega
  have h1 := Nat.mul_lt_mul_of_pos_left hk r.a_pos
  have h2 := Nat.mul_le_mul_left r.a hp
  rw [Nat.mul_left_comm r.a] at h2
  have h3 := Nat.mul_le_mul_left r.a hp'
  have h4 := Nat.mul_le_mul_left r.b (show k ≤ l by omega)
  unfold Rule.base
  omega

theorem Rule.fiber_injective (r : Rule) {X p p' k l q : Nat}
    (hp : X ≤ p ∧ p ≤ 2*X) (hp' : X ≤ p' ∧ p' ≤ 2*X)
    (hk : X < 4*k) (hl : X < 4*l) (hq : 0 < q)
    (he : r.Q p k = q) (he' : r.Q p' l = q)
    (hc : k % (2*r.a) = l % (2*r.a)) : (p,k) = (p',l) := by
  unfold Rule.Q at he he'
  have hb : r.base p k = r.base p' l := by omega
  have heq : k = l := by
    apply Classical.byContradiction
    intro h
    rcases Nat.lt_or_gt_of_ne h with h | h
    · have := r.spacing hp.2 hp'.1 hk (mod_spacing h hc)
      omega
    · have := r.spacing hp'.2 hp.1 hl (mod_spacing h hc.symm)
      omega
  subst l
  unfold Rule.base at hb
  have hpp : p = p' := Nat.mul_left_cancel r.a_pos (by omega)
  simp [hpp]


def select (s : List α) (P : α → Prop) := s.filter fun x => decide (P x)

@[simp] theorem mem_select {s : List α} {P : α → Prop} {x : α} :
    x ∈ select s P ↔ x ∈ s ∧ P x := by simp [select]

theorem nodup_select {s : List α} (h : s.Nodup) (P : α → Prop) : (select s P).Nodup :=
  h.sublist List.filter_sublist

/-- `window` can specify either offset interval and additional tests on rows.
The two types of exclusion have different roles. Obstructed primes are
removed before testing the one-step estimate. -/
structure Plan where
  rules : List Rule
  X : Nat → Nat
  blocked : Nat → Nat → Prop
  exception : Nat → Nat → Prop
  window : Nat → Nat → Rule → Nat → Prop
  b : Nat → Nat

namespace Plan

variable (g : Plan)

def population (j : Nat) : List Nat :=
  select (List.range (2 * g.X j + 1)) fun p => g.X j ≤ p ∧ Prime p

def nodes (j : Nat) : List Nat :=
  select (g.population j) fun p => ¬ g.blocked j p

def offsets (j p : Nat) (r : Rule) : List Nat :=
  select (List.range (2 * g.X j + 1)) fun k =>
    g.X j < 4*k ∧ g.window j p r k ∧ r.Q p k ∈ g.nodes (j+1)

theorem node_spec {j p : Nat} (hp : p ∈ g.nodes j) :
    (g.X j ≤ p ∧ p ≤ 2*g.X j) ∧ Prime p ∧ ¬ g.blocked j p := by
  simp only [nodes, population, mem_select, List.mem_range] at hp
  exact ⟨⟨hp.1.2.1, Nat.le_of_lt_succ hp.1.1⟩, hp.1.2.2, hp.2⟩

theorem offset_spec {j p k : Nat} {r : Rule} (hk : k ∈ g.offsets j p r) :
    g.X j < 4*k ∧ g.window j p r k ∧ r.Q p k ∈ g.nodes (j+1) :=
  (mem_select.mp hk).2

theorem nodes_nodup (j : Nat) : (g.nodes j).Nodup :=
  nodup_select (nodup_select List.nodup_range _) _

theorem offsets_nodup (j p : Nat) (r : Rule) : (g.offsets j p r).Nodup :=
  nodup_select List.nodup_range _

/-- Total incidence into an arbitrary set of children. No equidistribution or
independence of successive layers is needed. -/
theorem incoming (j : Nat) (r : Rule) (P : Nat → Prop) :
    total (g.nodes j) (fun p => tally (g.offsets j p r) fun k => P (r.Q p k))
      ≤ (2*r.a) * tally (g.nodes (j+1)) P := by
  let E := pairs (g.nodes j) (fun p => g.offsets j p r)
  let f := fun e : Nat × Nat => r.Q e.1 e.2
  have hd : E.Nodup := pairs_nodup (g.nodes_nodup j) (fun p _ => g.offsets_nodup j p r)
  have ht : ∀ e ∈ E, f e ∈ g.nodes (j+1) := by
    rintro ⟨p,k⟩ he
    exact (g.offset_spec (mem_pairs.mp he).2).2.2
  have hf : ∀ q ∈ g.nodes (j+1), tally E (fun e => f e = q) ≤ 2*r.a := by
    intro q hq
    have hpos := (g.node_spec hq).2.1.1
    have ha := r.a_pos
    apply tally_labels hd _ (fun e => e.2 % (2*r.a))
    · exact fun _ _ _ => Nat.mod_lt _ (by omega)
    · rintro ⟨p,k⟩ h he ⟨p',l⟩ h' he' hc
      obtain ⟨hp, hk⟩ := mem_pairs.mp h
      obtain ⟨hp', hl⟩ := mem_pairs.mp h'
      exact r.fiber_injective (g.node_spec hp).1 (g.node_spec hp').1
        (g.offset_spec hk).1 (g.offset_spec hl).1 (by omega : 0 < q) he he' hc
  have h := tally_preimage E (g.nodes (j+1)) f P (2*r.a) ht hf
  unfold E at h
  rw [tally_pairs] at h
  exact h

/-- The analytical input at one scale, after removing obstructed targets. -/
def OneStep : Prop :=
  ∀ j, ∀ p ∈ g.nodes j, ¬ g.exception j p →
    ∀ r ∈ g.rules, 2*g.b j ≤ (g.offsets j p r).length

def capacity : Nat := total g.rules (fun r => 2*r.a)

def errors (j : Nat) := tally (g.nodes j) (g.exception j)

/-- Retention to depth `d`, starting at layer `j`. -/
def keep : Nat → Nat → Nat → Prop
  | 0, j, p => ¬ g.exception j p
  | d+1, j, p => ¬ g.exception j p ∧ ∀ r ∈ g.rules,
      g.b j ≤ tally (g.offsets j p r) fun k => keep d (j+1) (r.Q p k)

def loss (d j : Nat) := tally (g.nodes j) fun p => ¬ g.keep d j p

def fails (d j : Nat) (r : Rule) (p : Nat) : Prop :=
  ¬ g.exception j p ∧
  tally (g.offsets j p r) (fun k => g.keep d (j+1) (r.Q p k)) < g.b j

theorem failed_rule (hs : g.OneStep) (d j : Nat) (r : Rule) (hr : r ∈ g.rules) :
    g.b j * tally (g.nodes j) (g.fails d j r) ≤ 2*r.a * g.loss d (j+1) := by
  apply Nat.le_trans _ (g.incoming j r (fun q => ¬ g.keep d (j+1) q))
  unfold tally
  rw [← total_scale]
  apply total_mono
  intro p hp
  change g.b j * (if g.fails d j r p then 1 else 0) ≤
    tally (g.offsets j p r) (fun k => ¬ g.keep d (j+1) (r.Q p k))
  by_cases h : g.fails d j r p
  · simp only [h, ite_true, Nat.mul_one]
    have h1 := hs j p hp h.1 r hr
    have h2 := h.2
    have h3 := tally_compl (g.offsets j p r) (fun k => g.keep d (j+1) (r.Q p k))
    omega
  · simp [h]

/-- Integer form of the pruning recurrence from §5. -/
theorem recurrence (hs : g.OneStep) (d j : Nat) :
    g.b j * g.loss (d+1) j ≤
      g.b j * g.errors j + g.capacity * g.loss d (j+1) := by
  let B := fun p => ¬ g.keep (d+1) j p ∧ ¬ g.exception j p
  have hb : g.loss (d+1) j ≤ g.errors j + tally (g.nodes j) B := by
    apply Nat.le_trans _ (tally_subadd (g.nodes j) (g.exception j) B)
    apply tally_mono
    intro p _ h
    exact or_iff_not_imp_left.mpr (fun hn => ⟨h, hn⟩)
  have hc : ∀ p ∈ g.nodes j, B p → ∃ r ∈ g.rules, g.fails d j r p := by
    intro p _ h
    apply Classical.byContradiction
    intro hn
    apply h.1
    rw [keep]
    refine ⟨h.2, ?_⟩
    intro r hr
    exact Nat.le_of_not_gt fun ht => hn ⟨r, hr, h.2, ht⟩
  apply Nat.le_trans (Nat.mul_le_mul_left (g.b j) hb)
  rw [Nat.mul_add]
  apply Nat.add_le_add_left
  apply Nat.le_trans (Nat.mul_le_mul_left _ (tally_cover _ _ _ _ hc))
  unfold capacity
  rw [← total_scale, Nat.mul_comm (total _ _), ← total_scale]
  apply total_mono
  intro r hr
  rw [Nat.mul_comm (g.loss _ _)]
  exact g.failed_rule hs d j r hr


/-- An upper bound on the *number* of discarded nonobstructed primes.
These inequalities involve one scale and its successor only. -/
def Budget (D : Nat → Nat) : Prop :=
  ∀ j, 0 < g.b j ∧ g.b j * g.errors j + g.capacity * D (j+1) ≤ g.b j * D j

theorem uniform_loss (hs : g.OneStep) {D : Nat → Nat} (hb : g.Budget D) :
    ∀ d j, g.loss d j ≤ D j := by
  intro d
  induction d with
  | zero =>
    intro j
    have he : g.loss 0 j = g.errors j := by simp [loss, errors, keep]
    rw [he]
    exact Nat.le_of_mul_le_mul_left
      (Nat.le_trans (Nat.le_add_right _ _) (hb j).2) (hb j).1
  | succ d ih =>
    intro j
    apply Nat.le_of_mul_le_mul_left _ (hb j).1
    apply Nat.le_trans (g.recurrence hs d j)
    apply Nat.le_trans _ (hb j).2
    exact Nat.add_le_add_left (Nat.mul_le_mul_left _ (ih (j+1))) _

theorem keep_pred (d j p : Nat) : g.keep (d+1) j p → g.keep d j p := by
  induction d generalizing j p with
  | zero => simp [keep]; exact fun h _ => h
  | succ d ih =>
    intro h
    rw [keep] at h ⊢
    refine ⟨h.1, fun r hr => Nat.le_trans (h.2 r hr) ?_⟩
    apply tally_mono
    exact fun k _ => ih (j+1) (r.Q p k)

theorem keep_mono {d e : Nat} (he : d ≤ e) (j p : Nat) : g.keep e j p → g.keep d j p := by
  obtain ⟨m, rfl⟩ := Nat.le.dest he
  clear he
  induction m with
  | zero => exact id
  | succ m ih => exact fun h => ih (g.keep_pred (d+m) j p h)

/-- On any finite list of primes the intersection is already reached at
some finite horizon. No common horizon for all levels is asserted. -/
theorem stabilize (j : Nat) (s : List Nat) :
    ∃ d, ∀ p ∈ s, g.keep d j p → ∀ e, g.keep e j p := by
  induction s with
  | nil => exact ⟨0, by simp⟩
  | cons p s ih =>
    obtain ⟨d, hd⟩ := ih
    by_cases h : ∀ e, g.keep e j p
    · refine ⟨d, ?_⟩
      intro q hq he
      rcases List.mem_cons.mp hq with rfl | hm
      · exact h
      · exact hd q hm he
    · obtain ⟨e, he⟩ := Classical.not_forall.mp h
      refine ⟨max d e, ?_⟩
      intro q hq ht
      rcases List.mem_cons.mp hq with rfl | hm
      · exact (he (g.keep_mono (Nat.le_max_right d e) j q ht)).elim
      · exact hd q hm (g.keep_mono (Nat.le_max_left d e) j q ht)

/-- Primes that survive all horizons. -/
def Good (j p : Nat) := p ∈ g.nodes j ∧ ∀ d, g.keep d j p

theorem nonblocked_loss (hs : g.OneStep) {D : Nat → Nat} (hb : g.Budget D) (j : Nat) :
    tally (g.nodes j) (fun p => ¬ g.Good j p) ≤ D j := by
  obtain ⟨d, hd⟩ := g.stabilize j (g.nodes j)
  apply Nat.le_trans _ (g.uniform_loss hs hb d j)
  apply tally_mono
  exact fun p hp hn hk => hn ⟨hp, hd p hp hk⟩

theorem tally_select (s : List α) (P Q : α → Prop) :
    tally (select s P) Q = tally s (fun x => P x ∧ Q x) := by
  induction s with
  | nil => rfl
  | cons x s ih =>
    unfold select at *
    by_cases h : P x <;> simp [h, ih]

/-- The obstructed primes are charged once at their own level. -/
theorem missing (hs : g.OneStep) {D : Nat → Nat} (hb : g.Budget D) (j : Nat) :
    tally (g.population j) (fun p => ¬ g.Good j p) ≤
      tally (g.population j) (g.blocked j) + D j := by
  have hn := g.nonblocked_loss hs hb j
  unfold nodes at hn
  rw [tally_select] at hn
  apply Nat.le_trans _ (Nat.add_le_add_left hn _)
  apply Nat.le_trans _ (tally_subadd _ _ _)
  apply tally_mono
  exact fun _ _ h => or_iff_not_imp_left.mpr fun hn' => ⟨hn', h⟩

/-- Simultaneous branching for *each* rule in the infinite intersection. -/
theorem branching {j p : Nat} (hp : g.Good j p) {r : Rule} (hr : r ∈ g.rules) :
    g.b j ≤ tally (g.offsets j p r) (fun k => g.Good (j+1) (r.Q p k)) := by
  obtain ⟨d, hd⟩ := g.stabilize (j+1) (g.nodes (j+1))
  have hh := hp.2 (d+1)
  rw [keep] at hh
  apply Nat.le_trans (hh.2 r hr)
  apply tally_mono
  intro k hk h
  have hm := (g.offset_spec hk).2.2
  exact ⟨hm, hd _ hm h⟩


theorem tally_length (s : List α) (P : α → Prop) : tally s P ≤ s.length := by
  rw [tally_filter]
  exact List.length_filter_le _ _

/-- At each move the player can exclude a different list of fewer than
`b j` offsets. Even repeated entries count against the allowance. -/
theorem choose_offset {j p : Nat} (hp : g.Good j p) {r : Rule} (hr : r ∈ g.rules)
    {avoid : List Nat} (ha : avoid.length < g.b j) :
    ∃ k ∈ g.offsets j p r, k ∉ avoid ∧ g.Good (j+1) (r.Q p k) := by
  apply Classical.byContradiction
  intro hn
  let P := fun k => g.Good (j+1) (r.Q p k)
  have hc : ∀ k ∈ g.offsets j p r, P k → ∃ y ∈ avoid, k = y := by
    intro k hk h
    exact ⟨k, Classical.byContradiction (fun ht => hn ⟨k, hk, ht, h⟩), rfl⟩
  have h := tally_cover (g.offsets j p r) avoid P (fun y k => k = y) hc
  have h1 : total avoid (fun y => tally (g.offsets j p r) fun k => k = y) ≤
      total avoid (fun _ => 1) := by
    apply total_mono
    intro y _
    apply tally_singleton_bound (g.offsets_nodup j p r)
    exact fun _ _ e _ _ e' => e.trans e'.symm
  have h2 := Nat.le_trans (g.branching hp hr) (Nat.le_trans h h1)
  rw [total_const, Nat.mul_one] at h2
  omega

theorem exists_good (hs : g.OneStep) {D : Nat → Nat} (hb : g.Budget D) {j : Nat}
    (hsize : D j < (g.nodes j).length) : ∃ p, g.Good j p := by
  apply Classical.byContradiction
  intro h
  have hl := g.nonblocked_loss hs hb j
  have h0 : tally (g.nodes j) (g.Good j) = 0 := by
    rw [tally_filter, List.filter_eq_nil_iff.mpr]
    · rfl
    · intro x _
      simp [show ¬ g.Good j x from fun hx => h ⟨x, hx⟩]
  have := tally_compl (g.nodes j) (g.Good j)
  omega

/-- The history is in reverse chronological order. -/
structure Move where
  parent : Nat
  rule : Rule
  offset : Nat
  child : Nat

abbrev History := List Move

/-- A strategy sees the full past, the level and the current prime. -/
structure Strategy where
  rule : Nat → History → Nat → Rule
  avoid : Nat → History → Nat → List Nat
  legal : ∀ j h p, rule j h p ∈ g.rules ∧ (avoid j h p).length < g.b j

def Play (s : g.Strategy) (p k : Nat → Nat) (hist : Nat → History) (j : Nat) : Prop :=
  let r := s.rule j (hist j) (p j)
  g.Good j (p j) ∧ k j ∈ g.offsets j (p j) r ∧ k j ∉ s.avoid j (hist j) (p j) ∧
  p (j+1) = r.Q (p j) (k j) ∧
  hist (j+1) = ⟨p j, r, k j, p (j+1)⟩ :: hist j

theorem adaptive (s : g.Strategy) {p₀ : Nat} (h₀ : g.Good 0 p₀) :
    ∃ (p k : Nat → Nat) (hist : Nat → History),
      p 0 = p₀ ∧ hist 0 = [] ∧ ∀ j, g.Play s p k hist j := by
  let State := fun j => {p : Nat // g.Good j p} × History
  let rule := fun j (x : State j) => s.rule j x.2 x.1.val
  have avail : ∀ j (x : State j),
      ∃ k ∈ g.offsets j x.1.val (rule j x),
        k ∉ s.avoid j x.2 x.1.val ∧ g.Good (j+1) ((rule j x).Q x.1.val k) :=
    fun j x => g.choose_offset x.1.property (s.legal j x.2 x.1.val).1
      (s.legal j x.2 x.1.val).2
  let pick := fun j (x : State j) => Classical.choose (avail j x)
  let next := fun j (x : State j) => (rule j x).Q x.1.val (pick j x)
  let advance : ∀ j, State j → State (j+1) := fun j (x : State j) =>
    (⟨next j x, (Classical.choose_spec (avail j x)).2.2⟩,
      ⟨x.1.val, rule j x, pick j x, next j x⟩ :: x.2)
  let walk : ∀ j, State j := Nat.rec (motive := State) (⟨p₀, h₀⟩, []) advance
  refine ⟨fun j => (walk j).1.val, fun j => pick j (walk j), fun j => (walk j).2,
    rfl, rfl, ?_⟩
  intro j
  have hx := Classical.choose_spec (avail j (walk j))
  exact ⟨(walk j).1.property, hx.1, hx.2.1, rfl, rfl⟩


end Plan

def sunRule : Rule := ⟨1, 1, 0, by decide⟩

theorem sun_eval (p k : Nat) : sunRule.Q p k = p + k*(k+1) := by
  change ((↑(sunRule.base p k) : Int) + 0).toNat = _
  rw [Int.add_zero, Int.toNat_natCast]
  simp [Rule.base, sunRule, Nat.mul_add, Nat.add_comm]

/-- A proper nontrivial positive factor. -/
def Composite (n : Nat) := ∃ d : Nat, 1 < d ∧ d < n ∧ d ∣ n

theorem composite_of_nonprime {n : Nat} (hn : 2 ≤ n) (h : ¬ Prime n) : Composite n := by
  apply Classical.byContradiction
  intro hc
  apply h
  refine ⟨hn, ?_⟩
  intro d hd
  have hlo := Nat.pos_of_dvd_of_pos hd (by omega : 0 < n)
  have hhi := Nat.le_of_dvd (by omega : 0 < n) hd
  by_cases he : d = 1 ∨ d = n
  · exact he
  · exact (hc ⟨d, by omega, by omega, hd⟩).elim

def rowWindow (X p k : Nat) :=
  (21*X < 80*k ∧ 16*k < 5*X) ∧ ¬ Prime (p-k-1) ∧ ¬ Prime (p-k)

theorem row_identity {X p k : Nat} (hx : 8 ≤ X) (hp : X ≤ p)
    (hw : rowWindow X p k) :
    let u := k+1
    let n := p-u
    2 ≤ u ∧ u < n ∧ Composite n ∧ Composite (n+1) ∧ n+u = p ∧
      n + u^2 = sunRule.Q p k := by
  obtain ⟨⟨hl, hh⟩, hn, hs⟩ := hw
  dsimp only
  refine ⟨by omega, by omega, composite_of_nonprime (by omega) ?_,
    composite_of_nonprime (by omega) ?_, by omega, ?_⟩
  · rwa [show p - (k+1) = p-k-1 by omega]
  · rwa [show p - (k+1) + 1 = p-k by omega]
  · rw [sun_eval, Nat.pow_two, Nat.add_mul, Nat.one_mul]
    omega

/-- The divided-by-four interval with the two linear prime tests excluded. -/
def rows (X : Nat → Nat) (blocked exception : Nat → Nat → Prop) (b : Nat → Nat) : Plan :=
  ⟨[sunRule], X, blocked, exception, fun j p _ k => rowWindow (X j) p k, b⟩

/-- Conditional on the one-step supply and numerical budgets, every level
admits an infinite chain from each surviving prime. A numerical lower bound
on the initial population suffices to produce one such prime. -/
theorem linked_rows {X b D : Nat → Nat} {blocked exception : Nat → Nat → Prop}
    (hx : ∀ j, 8 ≤ X j)
    (hs : (rows X blocked exception b).OneStep)
    (hb : (rows X blocked exception b).Budget D)
    (hsize : D 0 < ((rows X blocked exception b).nodes 0).length) :
    ∃ n u : Nat → Nat, ∀ j,
      2 ≤ u j ∧ u j < n j ∧ Composite (n j) ∧ Composite (n j + 1) ∧
      Prime (n j + u j) ∧ Prime (n j + (u j)^2) ∧
      n j + (u j)^2 = n (j+1) + u (j+1) ∧
      X j ≤ n j + u j ∧ n j + u j ≤ 2*X j ∧
      21*X j < 80*(u j-1) ∧ 16*(u j-1) < 5*X j := by
  let g := rows X blocked exception b
  obtain ⟨p₀, h₀⟩ := g.exists_good hs hb hsize
  let s : g.Strategy := {
    rule := fun _ _ _ => sunRule
    avoid := fun _ _ _ => []
    legal := fun j _ _ => ⟨by simp [g, rows], (hb j).1⟩
  }
  obtain ⟨p, k, hist, _, _, h⟩ := g.adaptive s h₀
  let u := fun j => k j + 1
  let n := fun j => p j - u j
  have hnode (j : Nat) := g.node_spec (h j).1.1
  have hw (j : Nat) : rowWindow (X j) (p j) (k j) := (g.offset_spec (h j).2.1).2.1
  have hr (j : Nat) := row_identity (hx j) (hnode j).1.1 (hw j)
  have he (j : Nat) : n j + u j = p j := (hr j).2.2.2.2.1
  have hq (j : Nat) : n j + (u j)^2 = p (j+1) :=
    (hr j).2.2.2.2.2.trans (h j).2.2.2.1.symm
  refine ⟨n, u, ?_⟩
  intro j
  refine ⟨(hr j).1, (hr j).2.1, (hr j).2.2.1, (hr j).2.2.2.1, ?_⟩
  rw [he, hq, he]
  exact ⟨(hnode j).2.1, (hnode (j+1)).2.1, rfl, (hnode j).1.1,
    (hnode j).1.2, (hw j).1.1, (hw j).1.2⟩


/-!
## A numerical envelope uniform in the terminal depth

Instead of carrying real logarithms through the rounding in the recurrence,
we use an integer denominator S. For a logarithm doubling at every step a
quadratic exponent in the level suffices. This is a weaker saving than the
stretched-exponential estimate on the one-step errors, and it beats every
fixed power of the logarithm.
-/

namespace Plan

variable (g : Plan)

private theorem floor_half {x s : Nat} (h : 0 < s) (hle : s ≤ x) :
    x ≤ 2*s*(x/s) := by
  have hp := Nat.div_pos hle h
  have hl := Nat.le_mul_of_pos_right s hp
  have hr := Nat.mod_lt x h
  have he := Nat.mod_add_div x s
  rw [Nat.mul_assoc]
  omega

private theorem numerical_step {x y s t u b c e : Nat}
    (hs : 0 < s) (hx : s ≤ x) (hu : 0 < u) (hy : y ≤ x*x)
    (hb : x ≤ u*b) (he : 4*s*e ≤ x) (ht : 4*c*u*s ≤ t) :
    b*e + c*(y/t) ≤ b*(x/s) := by
  have h1 : 4*s*(c*(y/t)) ≤ b*x := by
    apply Nat.le_of_mul_le_mul_left _ hu
    calc
      u * (4*s*(c*(y/t))) = 4*c*u*s*(y/t) := by ac_rfl
      _ ≤ t * (y/t) := Nat.mul_le_mul_right _ ht
      _ ≤ y := Nat.mul_div_le _ _
      _ ≤ x*x := hy
      _ ≤ u*b*x := Nat.mul_le_mul_right _ hb
      _ = u*(b*x) := by ac_rfl
  have h2 : 4*s*(b*e) ≤ b*x := by
    rw [Nat.mul_left_comm]
    exact Nat.mul_le_mul_left _ he
  have h3 : 4*s*(b*e + c*(y/t)) ≤ 2*(b*x) := by
    rw [Nat.mul_add]
    omega
  apply Nat.le_of_mul_le_mul_left _ (show 0 < 4*s by omega)
  calc
    4*s*(b*e + c*(y/t)) ≤ 2*(b*x) := h3
    _ ≤ 2*(b*(2*s*(x/s))) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (floor_half hs hx))
    _ = 4*s*(b*(x/s)) := by
      rw [show 4 = 2*2 from rfl]
      ac_rfl

theorem budget_of_scales {S U : Nat → Nat}
    (hs : ∀ j, 0 < S j ∧ S j ≤ g.X j)
    (hu : ∀ j, 0 < U j)
    (hy : ∀ j, g.X (j+1) ≤ g.X j * g.X j)
    (hb : ∀ j, g.X j ≤ U j * g.b j)
    (he : ∀ j, 4 * S j * g.errors j ≤ g.X j)
    (ht : ∀ j, 4 * g.capacity * U j * S j ≤ S (j+1)) :
    g.Budget (fun j => g.X j / S j) := by
  intro j
  obtain ⟨hp, hx⟩ := hs j
  have h := hb j
  constructor
  · by_cases h0 : g.b j = 0
    · rw [h0, Nat.mul_zero] at h
      omega
    · omega
  · exact numerical_step hp hx (hu j) (hy j) h (he j) (ht j)

/-- `L*2^j` is a discrete upper bound on the logarithmic size.
`m` can grow with the initial scale. -/
def saving (m j : Nat) : Nat := 2^((m+j)^2)

theorem saving_ratio {m W c : Nat} (h : 4*c*W ≤ 2^(2*m)) (j : Nat) :
    4*c*(W * 4^j) * saving m j ≤ saving m (j+1) := by
  have he : (m+(j+1))^2 = 2*m + 2*j + (m+j)^2 + 1 := by
    rw [← Nat.add_assoc]
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega
  unfold saving
  rw [he, Nat.pow_add, Nat.pow_add 2 (2*m + 2*j), Nat.pow_add 2 (2*m),
    Nat.pow_mul 2 2 j, ← Nat.mul_assoc (4*c) W]
  apply Nat.le_trans _ (Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide)))
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h)

theorem saving_dominates {m L A j : Nat} (hl : L ≤ 2^m) (ha : A ≤ m+j) :
    (L * 2^j)^A ≤ saving m j := by
  have ht : L * 2^j ≤ 2^(m+j) := by
    rw [Nat.pow_add]
    exact Nat.mul_le_mul_right _ hl
  apply Nat.le_trans (Nat.pow_le_pow_left ht A)
  unfold saving
  rw [← Nat.pow_mul, Nat.pow_two]
  exact Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_left _ ha)

theorem logarithmic_budget {m W : Nat}
    (hw : 0 < W) (hc : 4*g.capacity*W ≤ 2^(2*m))
    (hx : ∀ j, saving m j ≤ g.X j)
    (hy : ∀ j, g.X (j+1) ≤ g.X j * g.X j)
    (hb : ∀ j, g.X j ≤ W * 4^j * g.b j)
    (he : ∀ j, 4 * saving m j * g.errors j ≤ g.X j) :
    g.Budget (fun j => g.X j / saving m j) :=
  g.budget_of_scales (U := fun j => W * 4^j)
    (fun j => ⟨Nat.pow_pos (by decide), hx j⟩)
    (fun _ => Nat.mul_pos hw (Nat.pow_pos (by decide))) hy hb he (saving_ratio hc)


/-- This single comparison covers both squaring and dividing the square
by sixteen, even with mild rounding when the scales are large. -/
theorem saving_below_scale {m : Nat} (hm : 4 ≤ m) (h₀ : saving m 0 ≤ g.X 0)
    (hx : ∀ j, g.X j * g.X j ≤ 32 * g.X (j+1)) (j : Nat) :
    saving m j ≤ g.X j := by
  induction j with
  | zero => exact h₀
  | succ j ih =>
    have h : 4*(m+j) ≤ (m+j)*(m+j) := Nat.mul_le_mul_right _ (by omega)
    have he : 5 + (m+(j+1))^2 ≤ (m+j)^2 + (m+j)^2 := by
      rw [← Nat.add_assoc, Nat.pow_two, Nat.pow_two, Nat.add_mul,
        Nat.mul_add, Nat.one_mul, Nat.mul_one]
      omega
    apply Nat.le_of_mul_le_mul_left _ (show 0 < 32 by decide)
    apply Nat.le_trans _ (hx j)
    apply Nat.le_trans _ (Nat.mul_le_mul ih ih)
    unfold saving
    rw [show 32 = 2^5 from rfl, ← Nat.pow_add, ← Nat.pow_add]
    exact Nat.pow_le_pow_right (by decide) he

/-- For any fixed power A, from `m+j ≥ A` onward the same pruned graph
has all the branching and at most twice the stated prime loss, provided
the separate congruence obstructions obey that bound. -/
theorem continuation {m W L : Nat}
    (hs : g.OneStep) (hm : 4 ≤ m) (hw : 0 < W)
    (hl : 0 < L ∧ L ≤ 2^m) (hc : 4*g.capacity*W ≤ 2^(2*m))
    (h₀ : saving m 0 ≤ g.X 0)
    (hx : ∀ j, g.X j * g.X j ≤ 32 * g.X (j+1))
    (hy : ∀ j, g.X (j+1) ≤ g.X j * g.X j)
    (hb : ∀ j, g.X j ≤ W * 4^j * g.b j)
    (he : ∀ j, 4 * saving m j * g.errors j ≤ g.X j) :
    (∀ j p, g.Good j p → ∀ r ∈ g.rules,
      g.b j ≤ tally (g.offsets j p r) (fun k => g.Good (j+1) (r.Q p k))) ∧
    (∀ A j, A ≤ m+j →
      tally (g.population j) (g.blocked j) ≤ g.X j / (L * 2^j)^A →
      tally (g.population j) (fun p => ¬ g.Good j p) ≤ 2*(g.X j / (L * 2^j)^A)) := by
  have hd := g.logarithmic_budget hw hc (g.saving_below_scale hm h₀ hx) hy hb he
  refine ⟨fun _ _ hp _ hr => g.branching hp hr, ?_⟩
  intro A j ha ho
  have hpos : 0 < (L * 2^j)^A := Nat.pow_pos (Nat.mul_pos hl.1 (Nat.pow_pos (by decide)))
  have hdiv : g.X j / saving m j ≤ g.X j / (L * 2^j)^A :=
    Nat.div_le_div_left (saving_dominates hl.2 ha) hpos
  have h := g.missing hs hd j
  omega


end Plan

/-!
## Congruence obstructions

For a squarefree modulus the paper has a sharper estimate via individual
primes. Here we give a weaker, elementary bound that needs no squarefreeness.
Factoring the difference of two quadratic values leads to two linear
congruences with a divisor at least the fourth root of the original modulus.
-/

namespace Obstruction

def divisors (M : Nat) := select (List.range (M+1)) fun d => d ∣ M

def tau (M : Nat) := (divisors M).length

theorem divisor_mem {M d : Nat} (hm : 0 < M) (hd : d ∣ M) : d ∈ divisors M :=
  mem_select.mpr ⟨List.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_of_dvd hm hd)), hd⟩

/-- Equivalent to `gcd(|h|,M) > sqrt M` for a positive modulus. -/
def blocked (M : Nat) (h : Int) : Prop :=
  M < (Nat.gcd h.natAbs M) * (Nat.gcd h.natAbs M)

theorem blocked_divisor {M Z : Nat} (hz : 0 < Z) (hm : Z*Z ≤ M)
    {h : Int} (hb : blocked M h) :
    ∃ d ∈ divisors M, Z ≤ d ∧ (d : Int) ∣ h := by
  let d := Nat.gcd h.natAbs M
  have hp := Nat.lt_of_lt_of_le (Nat.mul_pos hz hz) hm
  have hd : Z ≤ d := by
    apply Nat.le_of_not_gt
    intro ht
    exact Nat.not_lt_of_le (Nat.le_trans (Nat.mul_le_mul (Nat.le_of_lt ht) (Nat.le_of_lt ht)) hm) hb
  exact ⟨d, divisor_mem hp (Nat.gcd_dvd_right _ _), hd,
    Int.dvd_natAbs.mp (Int.natCast_dvd_natCast.mpr (Nat.gcd_dvd_left _ _))⟩

theorem count_linear {s : List Nat} {N Z A d : Nat} (B : Int)
    (hs : s.Nodup) (hn : ∀ x ∈ s, x ≤ N) (hz : 0 < Z) (ha : 0 < A) :
    tally s (fun x => Z ≤ d ∧ (d : Int) ∣ (A : Int)*x + B) ≤ A*N/Z + 1 := by
  apply tally_labels hs _ (fun x => A*x/d)
  · intro x hx h
    apply Nat.lt_succ_of_le
    exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left A (hn x hx)))
      (Nat.div_le_div_left h.1 hz)
  · intro x _ hx y _ hy he
    have hd := Int.dvd_sub hx.2 hy.2
    rw [Int.add_sub_add_right, ← Int.natCast_mul, ← Int.natCast_mul] at hd
    have hr : (A*x) % d = (A*y) % d := by
      apply Int.ofNat_inj.mp
      rw [Int.natCast_emod, Int.natCast_emod]
      exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.dvd_iff_emod_eq_zero.mp hd)
    apply Nat.mul_left_cancel ha
    have h1 := Nat.mod_add_div (A*x) d
    have h2 := Nat.mod_add_div (A*y) d
    rw [hr, he] at h1
    exact h1.symm.trans h2

theorem linear {s : List Nat} {N Z A M : Nat} (B : Int)
    (hs : s.Nodup) (hn : ∀ x ∈ s, x ≤ N) (hz : 0 < Z) (ha : 0 < A)
    (hm : Z*Z ≤ M) :
    tally s (fun x => blocked M ((A : Int)*x + B)) ≤ tau M * (A*N/Z + 1) := by
  let R := fun d : Nat => fun x : Nat => Z ≤ d ∧ (d : Int) ∣ (A : Int)*x + B
  apply Nat.le_trans (tally_cover s (divisors M) _ R
    (fun _ _ hb => blocked_divisor hz hm hb))
  unfold tau
  rw [← total_const]
  exact total_mono fun _ _ => count_linear B hs hn hz ha

theorem split {M Z d : Nat} {a b : Int}
    (hm : 0 < M) (hd : d ∣ M) (hz : Z*Z ≤ d) (h : (d : Int) ∣ a*b) :
    ∃ w ∈ divisors M, Z ≤ w ∧ ((w : Int) ∣ a ∨ (w : Int) ∣ b) := by
  have h' := Int.natAbs_dvd_natAbs.mpr h
  rw [Int.natAbs_natCast, Int.natAbs_mul] at h'
  obtain ⟨u,v,hu,hv,he⟩ := Nat.dvd_mul.mp h'
  by_cases hzu : Z ≤ u
  · have hu' : u ∣ M := Nat.dvd_trans (he ▸ Nat.dvd_mul_right u v : u ∣ d) hd
    exact ⟨u, divisor_mem hm hu', hzu, Or.inl
      (Int.dvd_natAbs.mp (Int.natCast_dvd_natCast.mpr hu))⟩
  · have hzv : Z ≤ v := by
      apply Nat.le_of_not_gt
      intro ht
      have hlt := Nat.mul_lt_mul_of_pos_left ht (show 0 < Z by omega)
      have hle := Nat.mul_le_mul_right v (show u ≤ Z by omega)
      omega
    have hv' : v ∣ M := Nat.dvd_trans (he ▸ Nat.dvd_mul_left v u : v ∣ d) hd
    exact ⟨v, divisor_mem hm hv', hzv, Or.inr
      (Int.dvd_natAbs.mp (Int.natCast_dvd_natCast.mpr hv))⟩


/-- A fixed large divisor of the modulus. Choose any one of its roots y.
Every other root x is caught by one of two families of linear tests. -/
theorem quadratic_fixed {s : List Nat} {N Z A M d : Nat} {H : Nat → Int} {B : Int}
    (hs : s.Nodup) (hn : ∀ x ∈ s, x ≤ N) (hz : 0 < Z) (ha : 0 < A)
    (hm : 0 < M) (hd : d ∣ M)
    (he : ∀ x ∈ s, ∀ y ∈ s,
      H x - H y = ((x : Int)-y) * ((A : Int)*x + ((A : Int)*y+B))) :
    tally s (fun x => Z*Z ≤ d ∧ (d : Int) ∣ H x) ≤
      tau M * ((N/Z + 1) + (A*N/Z + 1)) := by
  by_cases hr : ∃ y ∈ s, (d : Int) ∣ H y
  · obtain ⟨y, hy, hy'⟩ := hr
    let P := fun w x : Nat => Z ≤ w ∧ (w : Int) ∣ (1 : Nat)*(x : Int) + (-(y : Int))
    let Q := fun w x : Nat => Z ≤ w ∧ (w : Int) ∣ (A : Int)*x + ((A : Int)*y + B)
    let R := fun w x => P w x ∨ Q w x
    have hc : ∀ x ∈ s, (Z*Z ≤ d ∧ (d : Int) ∣ H x) → ∃ w ∈ divisors M, R w x := by
      intro x hx h
      have hxy := Int.dvd_sub h.2 hy'
      rw [he x hx y hy] at hxy
      obtain ⟨w, hw, hwz, hw'⟩ := split hm hd h.1 hxy
      refine ⟨w, hw, ?_⟩
      rcases hw' with hl | hl
      · exact Or.inl ⟨hwz, by simpa [Int.sub_eq_add_neg] using hl⟩
      · exact Or.inr ⟨hwz, hl⟩
    apply Nat.le_trans (tally_cover s (divisors M) _ R hc)
    unfold tau
    rw [← total_const]
    apply total_mono
    intro w _
    apply Nat.le_trans (tally_subadd s (P w) (Q w))
    apply Nat.add_le_add
    · have ht : tally s (P w) ≤ 1*N/Z + 1 := count_linear (-(y : Int)) hs hn hz (by decide)
      simpa only [Nat.one_mul] using ht
    · exact count_linear _ hs hn hz ha
  · have h0 : tally s (fun x => Z*Z ≤ d ∧ (d : Int) ∣ H x) = 0 := by
      rw [tally_filter, List.filter_eq_nil_iff.mpr]
      · rfl
      · intro x hx
        simp [show ¬ (d : Int) ∣ H x from fun h => hr ⟨x, hx, h⟩]
    rw [h0]
    exact Nat.zero_le _

/-- Uniform in the constant and linear terms. One may take
`Z = floor(M^(1/4))` for a positive modulus. -/
theorem quadratic {s : List Nat} {N Z A M : Nat} {H : Nat → Int} {B : Int}
    (hs : s.Nodup) (hn : ∀ x ∈ s, x ≤ N) (hz : 0 < Z) (ha : 0 < A)
    (hm : Z*Z*(Z*Z) ≤ M)
    (he : ∀ x ∈ s, ∀ y ∈ s,
      H x - H y = ((x : Int)-y) * ((A : Int)*x + ((A : Int)*y+B))) :
    tally s (fun x => blocked M (H x)) ≤
      tau M * (tau M * ((N/Z + 1) + (A*N/Z + 1))) := by
  let R := fun d x : Nat => Z*Z ≤ d ∧ (d : Int) ∣ H x
  have hp := Nat.mul_pos hz hz
  have hm' := Nat.lt_of_lt_of_le (Nat.mul_pos hp hp) hm
  apply Nat.le_trans (tally_cover s (divisors M) _ R (fun _ _ hb => blocked_divisor hp hm hb))
  unfold tau
  rw [← total_const]
  apply total_mono
  intro d hd
  exact quadratic_fixed hs hn hz ha hm' (mem_select.mp hd).2 he

/-- An affine obstruction applied to a quadratic child has the required
difference factorization. The assumption of positive children rules out
truncation at zero in `Rule.Q`. -/
theorem quadratic_child {s : List Nat} {N Z A M : Nat} (B : Int) (r : Rule) (p : Nat)
    (hs : s.Nodup) (hn : ∀ x ∈ s, x ≤ N) (hz : 0 < Z) (ha : 0 < A)
    (hm : Z*Z*(Z*Z) ≤ M) (hq : ∀ x ∈ s, 0 < r.Q p x) :
    tally s (fun x => blocked M ((A : Int)*r.Q p x+B)) ≤
      tau M * (tau M * ((N/Z + 1) + (A*N/Z + 1))) := by
  apply quadratic (B := (A : Int)*r.b) hs hn hz ha hm
  intro x hx y hy
  rw [Int.add_sub_add_right, r.Q_exact (hq x hx), r.Q_exact (hq y hy)]
  simp only [Int.pow_succ, Int.pow_zero, Int.one_mul]
  rw [← Int.mul_sub, Int.add_sub_add_right, Int.add_sub_add_right]
  have h : (x : Int) * x + (r.b : Int) * x - (y * (y : Int) + (r.b : Int) * y) =
      ((x : Int) - y) * (x + ((y : Int) + r.b)) := by
    rw [Int.sub_mul, Int.mul_add, Int.mul_add (y : Int), Int.mul_add, Int.mul_add,
      Int.mul_comm (y : Int) x, Int.mul_comm (x : Int) r.b, Int.mul_comm (y : Int) r.b]
    omega
  rw [h, Int.mul_left_comm (A : Int), Int.mul_add (A : Int), Int.mul_add (A : Int)]

end Obstruction


def Rule.slope (r : Rule) := 4^r.b * r.a

def Rule.intercept (r : Rule) : Int := 4^r.b * r.c - r.b

theorem Rule.slope_pos (r : Rule) : 0 < r.slope :=
  Nat.mul_pos (Nat.pow_pos (by decide)) r.a_pos

theorem Rule.shift (r : Rule) (p : Nat) :
    (r.slope : Int)*p + r.intercept = 4^r.b * ((r.a : Int)*p + r.c) - r.b := by
  simp only [Rule.slope, Rule.intercept, Int.natCast_mul, Int.natCast_pow,
    show ((4 : Nat) : Int) = 4 from rfl, Int.mul_add, Int.mul_assoc]
  omega

namespace Plan

variable (g : Plan)

def obstruction (rules : List Rule) (M p : Nat) :=
  ∃ r ∈ rules, Obstruction.blocked M ((r.slope : Int)*p + r.intercept)

theorem unblocked_one (rules : List Rule) (p : Nat) : ¬ obstruction rules 1 p := by
  rintro ⟨_, _, hb⟩
  simp [Obstruction.blocked] at hb

def linearCost (rules : List Rule) (M Z N : Nat) :=
  if M = 1 then 0 else total rules fun r => Obstruction.tau M * (r.slope*N/Z + 1)

def quadraticCost (rules : List Rule) (M Z N : Nat) :=
  if M = 1 then 0 else total rules fun r => Obstruction.tau M * (Obstruction.tau M *
    ((N/Z + 1) + (r.slope*N/Z + 1)))

theorem population_spec {j p : Nat} (hp : p ∈ g.population j) :
    (g.X j ≤ p ∧ p ≤ 2*g.X j) ∧ Prime p := by
  simp only [population, mem_select, List.mem_range] at hp
  exact ⟨⟨hp.2.1, Nat.le_of_lt_succ hp.1⟩, hp.2.2⟩

theorem blocked_bound {M Z : Nat} (j : Nat)
    (h : ∀ p, g.blocked j p → obstruction g.rules M p)
    (hz : 0 < Z) (hm : Z*Z ≤ M) :
    tally (g.population j) (g.blocked j) ≤ linearCost g.rules M Z (2*g.X j) := by
  unfold linearCost
  split
  · subst M
    rw [tally_filter, List.filter_eq_nil_iff.mpr]
    · exact Nat.zero_le _
    · intro p _
      simp [show ¬ g.blocked j p from fun hp => unblocked_one _ _ (h p hp)]
  let R := fun r : Rule => fun p : Nat =>
    Obstruction.blocked M ((r.slope : Int)*p + r.intercept)
  apply Nat.le_trans (tally_cover _ _ _ R (fun p _ => h p))
  apply total_mono
  intro r _
  exact Obstruction.linear _ (nodup_select List.nodup_range _)
    (fun _ hp => (g.population_spec hp).1.2) hz r.slope_pos hm

/-- Prime-valued candidates before removing any obstructed children. -/
def candidates (j p : Nat) (r : Rule) : List Nat :=
  select (List.range (2*g.X j+1)) fun k =>
    g.X j < 4*k ∧ g.window j p r k ∧ r.Q p k ∈ g.population (j+1)

theorem candidate_bound {M Z : Nat} (j p : Nat) (r : Rule)
    (h : ∀ q, g.blocked (j+1) q → obstruction g.rules M q)
    (hz : 0 < Z) (hm : Z*Z*(Z*Z) ≤ M) :
    tally (g.candidates j p r) (fun k => g.blocked (j+1) (r.Q p k)) ≤
      quadraticCost g.rules M Z (2*g.X j) := by
  unfold quadraticCost
  split
  · subst M
    rw [tally_filter, List.filter_eq_nil_iff.mpr]
    · exact Nat.zero_le _
    · intro k _
      simp [show ¬ g.blocked (j+1) (r.Q p k) from fun hp => unblocked_one _ _ (h _ hp)]
  let R := fun s : Rule => fun k : Nat =>
    Obstruction.blocked M ((s.slope : Int)*r.Q p k + s.intercept)
  apply Nat.le_trans (tally_cover _ _ _ R (fun k _ => h (r.Q p k)))
  apply total_mono
  intro s _
  apply Obstruction.quadratic_child _ _ _ (nodup_select List.nodup_range _) _ hz s.slope_pos hm
  · intro k hk
    have hp := (g.population_spec (mem_select.mp hk).2.2.2).2.1
    omega
  · intro k hk
    exact Nat.le_of_lt_succ (List.mem_range.mp (mem_select.mp hk).1)

theorem candidates_partition (j p : Nat) (r : Rule) :
    tally (g.candidates j p r) (fun k => g.blocked (j+1) (r.Q p k)) +
    (g.offsets j p r).length = (g.candidates j p r).length := by
  have he : select (g.candidates j p r) (fun k => ¬ g.blocked (j+1) (r.Q p k)) =
      g.offsets j p r := by
    unfold select candidates offsets nodes
    unfold select
    rw [List.filter_filter]
    apply List.filter_congr
    intro k _
    simp [List.mem_filter, Bool.and_assoc, Bool.and_comm, Bool.and_left_comm]
  have hh := tally_compl (g.candidates j p r) (fun k => g.blocked (j+1) (r.Q p k))
  rw [← he]
  rw [tally_filter _ (fun x => ¬ g.blocked (j+1) (r.Q p x))] at hh
  exact hh

/-- Sufficient raw one-step supply before the next congruence exclusion. -/
theorem of_prime_supply {M Z : Nat → Nat}
    (ho : ∀ j p, g.blocked j p → obstruction g.rules (M j) p)
    (hz : ∀ j, 0 < Z j)
    (hm : ∀ j, Z j*Z j*(Z j*Z j) ≤ M j)
    (hs : ∀ j, ∀ p ∈ g.nodes j, ¬ g.exception j p → ∀ r ∈ g.rules,
      2*g.b j + quadraticCost g.rules (M (j+1)) (Z (j+1)) (2*g.X j)
        ≤ (g.candidates j p r).length) :
    g.OneStep := by
  intro j p hp he r hr
  have hl := hs j p hp he r hr
  have hu := g.candidate_bound j p r (ho (j+1)) (hz (j+1)) (hm (j+1))
  have hh := g.candidates_partition j p r
  omega

end Plan


/-- The two offset windows after clearing all decimal fractions. Use
`t=1` for §5 and `t=4` for §6. -/
def window (t X k : Nat) := 21*X < 20*t*k ∧ 4*t*k < 5*X

theorem window_outer {t X k : Nat} (ht : t=1 ∨ t=4) (hw : window t X k) :
    X < 4*k ∧ k ≤ 2*X := by
  unfold window at hw
  rcases ht with rfl | rfl <;> omega

theorem Rule.interval (r : Rule) {t X Y p k : Nat} (ht : t=1 ∨ t=4)
    (hy : t*t*Y = X*X) (hp : X ≤ p ∧ p ≤ 2*X) (hw : window t X k)
    (hb : r.b ≤ 1) (hx : 256*(2*r.a + 2 + r.c.natAbs) ≤ X) :
    Y ≤ r.Q p k ∧ r.Q p k ≤ 2*Y := by
  have hk := (window_outer ht hw).2
  have hpos : 0 < X := by omega
  have he : 256*(r.b*k + r.a*p + r.c.natAbs) ≤ X*X := by
    have h1 := Nat.mul_le_mul_right k hb
    have h2 := Nat.mul_le_mul_left r.a hp.2
    rw [Nat.mul_left_comm] at h2
    have h3 := Nat.le_mul_of_pos_right r.c.natAbs hpos
    have h4 := Nat.mul_le_mul_right X hx
    rw [Nat.mul_assoc, Nat.add_mul, Nat.add_mul, Nat.mul_assoc] at h4
    omega
  have hl := Nat.mul_le_mul (Nat.le_of_lt hw.1) (Nat.le_of_lt hw.1)
  have hu := Nat.mul_le_mul (Nat.le_of_lt hw.2) (Nat.le_of_lt hw.2)
  rw [show 21*X*(21*X) = 441*(X*X) by rw [show 441 = 21*21 by decide]; ac_rfl,
    show 20*t*k*(20*t*k) = 400*(t*t)*(k*k) by rw [show 400 = 20*20 by decide]; ac_rfl] at hl
  rw [show 5*X*(5*X) = 25*(X*X) by rw [show 25 = 5*5 by decide]; ac_rfl,
    show 4*t*k*(4*t*k) = 16*(t*t)*(k*k) by rw [show 16 = 4*4 by decide]; ac_rfl] at hu
  unfold Rule.Q Rule.base
  rcases ht with rfl | rfl <;> omega


namespace Obstruction

/-- An elementary quantitative divisor estimate for the squarefree
exceptional modulus. It avoids an asymptotic assumption on `tau`. -/
def Squarefree (M : Nat) := ∀ d : Nat, d*d ∣ M → d = 1

private theorem tally_true (s : List Nat) : tally s (fun _ => True) = s.length := by
  rw [tally_filter]
  simp

private theorem least_witness (P : Nat → Prop) {n : Nat} (h : P n) :
    ∃ p, P p ∧ ∀ x, P x → p ≤ x := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hx : ∃ x, x < n ∧ P x
    · obtain ⟨x, hx, hp⟩ := hx
      exact ih x hx hp
    · exact ⟨n, h, fun x hp => Nat.le_of_not_gt fun ht => hx ⟨x, ht, hp⟩⟩

private theorem least_factor {M : Nat} (hm : 1 < M) :
    ∃ p, Prime p ∧ p ∣ M ∧ ∀ d, 1 < d → d ∣ M → p ≤ d := by
  obtain ⟨p, ⟨hp, hpm⟩, he⟩ := least_witness
    (fun x => 1 < x ∧ x ∣ M) (n := M) ⟨hm, Nat.dvd_refl _⟩
  refine ⟨p, ⟨hp, ?_⟩, hpm, fun d hd hdm => he d ⟨hd, hdm⟩⟩
  intro d hd
  have hl := Nat.pos_of_dvd_of_pos hd (by omega : 0 < p)
  have hu := Nat.le_of_dvd (by omega : 0 < p) hd
  by_cases h : 1 < d
  · have := he d ⟨h, Nat.dvd_trans hd hpm⟩
    omega
  · omega

private theorem tau_step {p n : Nat} (hp : Prime p) (hn : 0 < n) :
    tau (p*n) ≤ tau n * 2 := by
  let R := fun y x : Nat => x = y ∨ x = p*y
  let s := divisors (p*n)
  have hd : s.Nodup := nodup_select List.nodup_range _
  have h : ∀ x ∈ s, True → ∃ y ∈ divisors n, R y x := by
    intro x hx _
    obtain ⟨u,v,hu,hv,he⟩ := Nat.dvd_mul.mp (mem_select.mp hx).2
    refine ⟨v, divisor_mem hn hv, ?_⟩
    rcases hp.2 u hu with rfl | rfl
    · exact Or.inl (by simpa using he.symm)
    · exact Or.inr he.symm
  have hc := tally_cover s (divisors n) (fun _ => True) R h
  rw [tally_true] at hc
  apply Nat.le_trans hc
  unfold tau
  rw [← total_const]
  apply total_mono
  intro y _
  apply Nat.le_trans (tally_subadd s (fun x => x=y) (fun x => x=p*y))
  change _ ≤ 1+1
  apply Nat.add_le_add
  · exact tally_singleton_bound hd fun _ _ e _ _ f => e.trans f.symm
  · exact tally_singleton_bound hd fun _ _ e _ _ f => e.trans f.symm

private theorem tau_one : tau 1 ≤ 1 := by
  unfold tau
  rw [← tally_true]
  apply tally_singleton_bound (nodup_select List.nodup_range _)
  intro x hx _ y hy _
  exact (Nat.eq_one_of_dvd_one (mem_select.mp hx).2).trans
    (Nat.eq_one_of_dvd_one (mem_select.mp hy).2).symm

private theorem tau_rough (k M L : Nat) (hm : 0 < M) (hs : Squarefree M)
    (hl : ∀ d, 1 < d → d ∣ M → L ≤ d) :
    (tau M)^k ≤ M * (2^k)^(2^k-L) := by
  induction M using Nat.strongRecOn generalizing L with
  | ind M ih =>
    by_cases h : M = 1
    · subst M
      have hp := Nat.pow_le_pow_left tau_one k
      rw [Nat.one_pow] at hp
      exact Nat.le_trans hp (Nat.le_mul_of_pos_right _ (Nat.pow_pos (Nat.pow_pos (by decide))))
    obtain ⟨p, hp, hd, hmin⟩ := least_factor (show 1 < M by omega)
    let n := M / p
    have hpp := hp.1
    have hn : 0 < n := Nat.div_pos (Nat.le_of_dvd hm hd) (by omega)
    have he : p*n = M := Nat.mul_div_cancel' hd
    have hlt : n < M := Nat.div_lt_self hm hpp
    have hnm : n ∣ M := Nat.div_dvd_of_dvd hd
    have hs' : Squarefree n := fun d hd' => hs d (Nat.dvd_trans hd' hnm)
    have hnext : ∀ d, 1 < d → d ∣ n → L+1 ≤ d := by
      intro d hd' hdn
      have h1 := hmin d hd' (Nat.dvd_trans hdn hnm)
      have h2 := hl p hpp hd
      have hne : p ≠ d := by
        intro hpd
        subst d
        have hdiv := Nat.mul_dvd_mul_left p hdn
        rw [he] at hdiv
        have := hs p hdiv
        omega
      omega
    have hi := ih n hlt (L+1) hn hs' hnext
    have ht : tau M ≤ tau n * 2 := he ▸ tau_step hp hn
    apply Nat.le_trans (Nat.pow_le_pow_left ht k)
    rw [Nat.mul_pow]
    apply Nat.le_trans (Nat.mul_le_mul_right _ hi)
    by_cases hbig : 2^k ≤ p
    · have hu := Nat.pow_le_pow_right (n := 2^k) (Nat.pow_pos (by decide))
        (show 2^k-(L+1) ≤ 2^k-L by omega)
      calc
        _ ≤ n * (2^k)^(2^k-L) * p :=
          Nat.mul_le_mul (Nat.mul_le_mul_left _ hu) hbig
        _ = (p*n) * (2^k)^(2^k-L) := by ac_rfl
        _ = _ := by rw [he]
    · have hlow := hl p hpp hd
      have hx : 2^k-L = (2^k-(L+1)).succ := by omega
      rw [Nat.mul_assoc n, ← Nat.pow_succ, ← hx]
      exact Nat.mul_le_mul_right _ (Nat.le_of_lt hlt)

/-- Explicit bound `τ(M)^k ≤ M · (2^k)^(2^k)`. For any fixed k the
constant is independent of the conductor and of the level. -/
theorem divisor_bound (k : Nat) {M : Nat} (hm : 0 < M) (hs : Squarefree M) :
    (tau M)^k ≤ M * (2^k)^(2^k) :=
  tau_rough k M 0 hm hs (fun _ _ _ => Nat.zero_le _)

end Obstruction


/-! ## Concrete input and output for the offset windows -/

namespace Plan

/-- Honest raw count of prime polynomial values in the required window.
`test` is identically true in §5. In §6 it excludes the two additional
prime tests. No test for membership of a retained set is made here. -/
def raw (t X p : Nat) (r : Rule) (test : Nat → Prop) : List Nat :=
  select (List.range (2*X+1)) fun k =>
    Sun.Chain.window t X k ∧ test k ∧ Prime (r.Q p k)

/-- Data supplied at each scale. The use of modulus 1 encodes absence
of an exceptional modulus, as its gcd can never be greater than 1. -/
def family (rules : List Rule) (t : Nat) (X M b : Nat → Nat)
    (exception : Nat → Nat → Prop) (test : Nat → Nat → Rule → Nat → Prop) : Plan :=
  ⟨rules, X, fun j => obstruction rules (M j), exception,
    fun j p r k => Sun.Chain.window t (X j) k ∧ test j p r k, b⟩

theorem raw_exact {rules : List Rule} {t : Nat} {X M b : Nat → Nat}
    {exception : Nat → Nat → Prop} {test : Nat → Nat → Rule → Nat → Prop}
    {j p : Nat} {r : Rule} (ht : t=1 ∨ t=4)
    (hy : t*t*X (j+1) = X j*X j) (hp : X j ≤ p ∧ p ≤ 2*X j)
    (hb : r.b ≤ 1) (hx : 256*(2*r.a + 2 + r.c.natAbs) ≤ X j) :
    raw t (X j) p r (test j p r) =
      (family rules t X M b exception test).candidates j p r := by
  unfold raw candidates
  unfold select
  apply List.filter_congr
  intro k _
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  constructor
  · rintro ⟨hw, htest, hprime⟩
    have hi := r.interval ht hy hp hw hb hx
    exact ⟨(window_outer ht hw).1, ⟨hw, htest⟩, mem_select.mpr
      ⟨List.mem_range.mpr (Nat.lt_succ_of_le hi.2), hi.1, hprime⟩⟩
  · rintro ⟨_, ⟨hw, htest⟩, hmem⟩
    exact ⟨hw, htest, (mem_select.mp hmem).2.2⟩

/-- Once the raw prime supply and numeric parameters are known this
theorem supplies the one-step premise of all the pruning results. -/
theorem from_raw {rules : List Rule} {t : Nat} {X M b Z : Nat → Nat}
    {exception : Nat → Nat → Prop} {test : Nat → Nat → Rule → Nat → Prop}
    (ht : t=1 ∨ t=4)
    (hy : ∀ j, t*t*X (j+1) = X j*X j)
    (hb : ∀ r ∈ rules, r.b ≤ 1)
    (hx : ∀ j, ∀ r ∈ rules, 256*(2*r.a + 2 + r.c.natAbs) ≤ X j)
    (hz : ∀ j, 0 < Z j) (hm : ∀ j, Z j*Z j*(Z j*Z j) ≤ M j)
    (hs : ∀ j p, X j ≤ p → p ≤ 2*X j → Prime p →
      ¬ obstruction rules (M j) p → ¬ exception j p → ∀ r ∈ rules,
      2*b j + quadraticCost rules (M (j+1)) (Z (j+1)) (2*X j)
        ≤ (raw t (X j) p r (test j p r)).length) :
    (family rules t X M b exception test).OneStep := by
  let g := family rules t X M b exception test
  apply g.of_prime_supply (M := M) (Z := Z) (fun _ _ => id) hz hm
  intro j p hp he r hr
  obtain ⟨hpr, hprime, hno⟩ := g.node_spec hp
  have h := hs j p hpr.1 hpr.2 hprime hno he r hr
  rw [raw_exact (rules := rules) (M := M) (b := b) (exception := exception)
    ht (hy j) hpr (hb r hr) (hx j r hr)] at h
  exact h

theorem good_offsets (g : Plan) {j p : Nat} {r : Rule} (hp : g.Good j p)
    (hr : r ∈ g.rules) :
    ∃ ks : List Nat, ks.Nodup ∧ g.b j ≤ ks.length ∧
      ∀ k ∈ ks, g.window j p r k ∧ Prime (r.Q p k) ∧
        (r.Q p k : Int) = (k : Int)^2 + (r.b : Int)*k + (r.a : Int)*p + r.c ∧
        g.Good (j+1) (r.Q p k) := by
  let P := fun k => g.Good (j+1) (r.Q p k)
  refine ⟨select (g.offsets j p r) P, nodup_select (g.offsets_nodup j p r) _, ?_, ?_⟩
  · have h := g.branching hp hr
    rw [tally_filter] at h
    exact h
  · intro k hk
    obtain ⟨ho, hg⟩ := mem_select.mp hk
    have hq := (g.node_spec hg.1).2.1
    exact ⟨(g.offset_spec ho).2.1, hq, r.Q_exact (Nat.lt_of_lt_of_le (by decide) hq.1), hg⟩

end Plan


/-! ## A single reduction to counts of prime values -/

namespace Plan

/-- All data are numerical or pointwise predicates. There are no pruning
sets or predicates referring to future viability in this specification. -/
structure Data where
  rules : List Rule
  t : Nat
  X : Nat → Nat
  M : Nat → Nat
  Z : Nat → Nat
  b : Nat → Nat
  test : Nat → Nat → Rule → Nat → Prop

namespace Data

variable (a : Data)

/-- Explicit deficiency in the number of prime offsets at one scale. -/
def shortfall (j p : Nat) : Prop :=
  ∃ r ∈ a.rules,
    (raw a.t (a.X j) p r (a.test j p r)).length <
      2*a.b j + quadraticCost a.rules (a.M (j+1)) (a.Z (j+1)) (2*a.X j)

def plan := family a.rules a.t a.X a.M a.b a.shortfall a.test

/-- Number of unobstructed primes failing the raw count. -/
def failures (j : Nat) := tally (a.plan.nodes j) (a.shortfall j)

/-- The small collection of numerical scale constraints used by this
reduction. `W * 4^j` bounds the reciprocal branching proportion. -/
structure Scale (m W : Nat) : Prop where
  normal : a.t = 1 ∨ a.t = 4
  index : 4 ≤ m
  branchFactor : 0 < W
  spacing : 4 * a.plan.capacity * W ≤ 2^(2*m)
  first : saving m 0 ≤ a.X 0
  iterate : ∀ j, a.t*a.t*a.X (j+1) = a.X j*a.X j
  branch : ∀ j, a.X j ≤ W*4^j*a.b j
  linear : ∀ r ∈ a.rules, r.b ≤ 1
  large : ∀ j, ∀ r ∈ a.rules, 256*(2*r.a+2+r.c.natAbs) ≤ a.X j
  root : ∀ j, 0 < a.Z j
  modulus : ∀ j, a.Z j*a.Z j*(a.Z j*a.Z j) ≤ a.M j

theorem supplied {m W : Nat} (h : a.Scale m W) : a.plan.OneStep := by
  apply from_raw (Z := a.Z) h.normal h.iterate h.linear h.large h.root h.modulus
  intro j p _ _ _ _ he r hr
  exact Nat.le_of_not_gt fun hs => he ⟨r, hr, hs⟩

theorem budget {m W : Nat} (h : a.Scale m W)
    (he : ∀ j, 4*saving m j*a.failures j ≤ a.X j) :
    a.plan.Budget (fun j => a.X j / saving m j) := by
  have hx (j : Nat) : a.plan.X j * a.plan.X j ≤ 32*a.plan.X (j+1) := by
    change a.X j * a.X j ≤ 32*a.X (j+1)
    rw [← h.iterate]
    exact Nat.mul_le_mul_right _ (by rcases h.normal with hh | hh <;> rw [hh] <;> decide)
  have hy (j : Nat) : a.plan.X (j+1) ≤ a.plan.X j * a.plan.X j := by
    change a.X (j+1) ≤ a.X j * a.X j
    rw [← h.iterate]
    apply Nat.le_mul_of_pos_left
    rcases h.normal with hh | hh <;> rw [hh] <;> decide
  exact a.plan.logarithmic_budget h.branchFactor h.spacing
    (a.plan.saving_below_scale h.index h.first hx) hy h.branch he

theorem scale_log {m W : Nat} (h : a.Scale m W) (j : Nat) :
    (a.X j).log2 + 1 ≤ ((a.X 0).log2 + 1)*2^j := by
  have hpos (i : Nat) : 0 < a.X i := by
    induction i with
    | zero => exact Nat.lt_of_lt_of_le (Nat.pow_pos (by decide)) h.first
    | succ i ih =>
      have hp := Nat.mul_pos ih ih
      rw [← h.iterate] at hp
      by_cases he : a.X (i+1) = 0
      · simp [he] at hp
      · omega
  have hu (i : Nat) : a.X i < 2^(((a.X 0).log2 + 1)*2^i) := by
    induction i with
    | zero =>
      rw [Nat.pow_zero, Nat.mul_one]
      exact (Nat.log2_lt (by have := hpos 0; omega)).mp (Nat.lt_succ_self _)
    | succ i ih =>
      have hi : a.X (i+1) ≤ a.X i * a.X i := by
        rw [← h.iterate]
        apply Nat.le_mul_of_pos_left
        rcases h.normal with hh | hh <;> rw [hh] <;> decide
      rw [Nat.pow_succ 2 i, ← Nat.mul_assoc, Nat.pow_mul, Nat.pow_two]
      exact Nat.lt_of_le_of_lt hi (Nat.lt_of_le_of_lt
        (Nat.mul_le_mul_right _ (Nat.le_of_lt ih))
        (Nat.mul_lt_mul_of_pos_left ih (Nat.pow_pos (by decide))))
  exact (Nat.log2_lt (by have := hpos j; omega)).mpr (hu j)

/-- The complete combinatorial reduction. The substantive prime estimate
is exactly the bound `he` on the count of raw one-step shortfalls.
The exceptional-modulus contribution is kept separate in the conclusion. -/
theorem reduce_to_counts {m W : Nat} (h : a.Scale m W)
    (hl : (a.X 0).log2+1 ≤ 2^m)
    (he : ∀ j, 4*saving m j*a.failures j ≤ a.X j) :
    (∀ A j, A ≤ m+j →
      tally (a.plan.population j) (fun p => ¬ a.plan.Good j p) ≤
        linearCost a.rules (a.M j) (a.Z j) (2*a.X j) + a.X j / ((a.X j).log2+1)^A) ∧
    (∀ j p, a.plan.Good j p → ∀ r ∈ a.rules,
      ∃ ks : List Nat, ks.Nodup ∧ a.b j ≤ ks.length ∧
        ∀ k ∈ ks, Sun.Chain.window a.t (a.X j) k ∧ a.test j p r k ∧
          Prime (r.Q p k) ∧
          (r.Q p k : Int) = (k : Int)^2 + (r.b : Int)*k + (r.a : Int)*p + r.c ∧
          a.plan.Good (j+1) (r.Q p k)) ∧
    (∀ p₀, a.plan.Good 0 p₀ → ∀ s : a.plan.Strategy,
      ∃ (p k : Nat → Nat) (hist : Nat → History),
        p 0 = p₀ ∧ hist 0 = [] ∧ ∀ j, a.plan.Play s p k hist j) := by
  refine ⟨?_, ?_, fun _ hp s => a.plan.adaptive s hp⟩
  · intro A j ha
    have hz := h.root j
    have hzm := Nat.le_trans (Nat.le_mul_of_pos_right _ (Nat.mul_pos hz hz)) (h.modulus j)
    have hm := a.plan.blocked_bound (M := a.M j) j (fun _ => id) hz hzm
    have hlog := Nat.le_trans (Nat.pow_le_pow_left (a.scale_log h j) A)
      (saving_dominates hl ha)
    apply Nat.le_trans (a.plan.missing (a.supplied h) (a.budget h he) j)
    exact Nat.add_le_add hm (Nat.div_le_div_left hlog (Nat.pow_pos (Nat.succ_pos _)))
  · intro j p hp r hr
    obtain ⟨ks, hnd, hn, hw⟩ := a.plan.good_offsets hp hr
    exact ⟨ks, hnd, hn, fun k hk =>
      ⟨(hw k hk).1.1, (hw k hk).1.2, (hw k hk).2⟩⟩

end Data
end Plan


/-! ## Two local checks specific to the stated corollaries -/

def squareRule : Rule := ⟨1, 0, 0, by decide⟩

theorem square_eval (p k : Nat) : squareRule.Q p k = p + k^2 := by
  change ((↑(squareRule.base p k) : Int) + 0).toNat = _
  rw [Int.add_zero, Int.toNat_natCast]
  simp [Rule.base, squareRule, Nat.pow_two, Nat.add_comm]

/-- For the square shift and a modulus smaller than p, a prime parent
cannot be removed by the exceptional character obstruction. -/
theorem square_clear {M p : Nat} (hm : 0 < M) (hp : Prime p) (hlt : M < p) :
    ¬ Plan.obstruction [squareRule] M p := by
  rintro ⟨r, hr, hb⟩
  obtain rfl := List.mem_singleton.mp hr
  have h : Nat.gcd p M = 1 := by
    rcases hp.2 _ (Nat.gcd_dvd_left p M) with he | he
    · exact he
    · have hu := Nat.le_of_dvd hm (Nat.gcd_dvd_right p M)
      omega
  simp [Obstruction.blocked, squareRule, Rule.slope, Rule.intercept, h] at hb
  omega

/-- If the extra linear test `p-k` vanishes modulo d, the child has
the residue of `p(p+2)`. This implication works for composite d as well. -/
theorem linear_test_zero {p k d : Nat} (h : (d : Int) ∣ (p : Int)-k) :
    d ∣ sunRule.Q p k ↔ d ∣ p*(p+2) := by
  have hd := Int.dvd_mul_of_dvd_left (c := (p : Int)+k+1) h
  have hid : ((p : Int)-k)*(p+k+1) =
      (↑(p*(p+2)) : Int) - (sunRule.Q p k : Int) := by
    rw [sun_eval]
    simp only [Int.natCast_mul, Int.natCast_add, Int.sub_mul, Int.mul_add,
      Int.mul_one, Int.mul_comm (k : Int) p, Int.natCast_one,
      show ((2 : Nat) : Int) = 2 from rfl]
    omega
  rw [hid] at hd
  rw [← Int.natCast_dvd_natCast, ← Int.natCast_dvd_natCast]
  constructor
  · intro hq
    have ht := Int.dvd_add hd hq
    rwa [Int.sub_add_cancel] at ht
  · intro hp
    have ht := Int.dvd_sub hp hd
    have hsub : ∀ x y : Int, x-(x-y) = y := by intros; omega
    rwa [hsub] at ht

/-- At the other forbidden linear residue `k = p-1` the child has
the residue of `p²`. -/
theorem linear_test_one {p k d : Nat} (h : (d : Int) ∣ (p : Int)-k-1) :
    d ∣ sunRule.Q p k ↔ d ∣ p*p := by
  have hd := Int.dvd_mul_of_dvd_left (c := (p : Int)+k) h
  have hid : ((p : Int)-k-1)*(p+k) = (↑(p*p) : Int) - (sunRule.Q p k : Int) := by
    rw [sun_eval]
    simp only [Int.natCast_mul, Int.natCast_add, Int.sub_mul, Int.mul_add,
      Int.mul_one, Int.one_mul, Int.mul_comm (k : Int) p, Int.natCast_one]
    omega
  rw [hid] at hd
  rw [← Int.natCast_dvd_natCast, ← Int.natCast_dvd_natCast]
  constructor
  · intro hq
    have ht := Int.dvd_add hd hq
    rwa [Int.sub_add_cancel] at ht
  · intro hp
    have ht := Int.dvd_sub hp hd
    have hsub : ∀ x y : Int, x-(x-y) = y := by intros; omega
    rwa [hsub] at ht


namespace Plan.Data

variable (a : Data)

theorem many_nodes {m W : Nat} (h : a.Scale m W) (j : Nat)
    (hpop : a.X j / saving m j + linearCost a.rules (a.M j) (a.Z j) (2*a.X j)
      < (a.plan.population j).length) :
    a.X j / saving m j < (a.plan.nodes j).length := by
  have hz := h.root j
  have hzm := Nat.le_trans (Nat.le_mul_of_pos_right _ (Nat.mul_pos hz hz)) (h.modulus j)
  have hm := a.plan.blocked_bound (M := a.M j) j (fun _ => id) hz hzm
  have hc := tally_compl (a.plan.population j) (a.plan.blocked j)
  have he : tally (a.plan.population j) (fun x => ¬ a.plan.blocked j x) =
      (a.plan.nodes j).length := tally_filter _ _
  rw [he] at hc
  change tally (a.plan.population j) (a.plan.blocked j) ≤
    linearCost a.rules (a.M j) (a.Z j) (2*a.X j) at hm
  omega

theorem nonempty {m W : Nat} (h : a.Scale m W)
    (he : ∀ j, 4*saving m j*a.failures j ≤ a.X j)
    (hpop : a.X 0 / saving m 0 + linearCost a.rules (a.M 0) (a.Z 0) (2*a.X 0)
      < (a.plan.population 0).length) :
    ∃ p₀, a.plan.Good 0 p₀ :=
  a.plan.exists_good (a.supplied h) (a.budget h he) (a.many_nodes h 0 hpop)

/-- The exact one-step data to use for the nontrivial Sun rows. -/
def sunData (X M Z b : Nat → Nat) : Data :=
  ⟨[sunRule], 4, X, M, Z, b, fun _ p _ k => ¬ Prime (p-k-1) ∧ ¬ Prime (p-k)⟩

theorem linked_from_counts {X M Z b : Nat → Nat} {m W : Nat}
    (h : (sunData X M Z b).Scale m W)
    (he : ∀ j, 4*saving m j*(sunData X M Z b).failures j ≤ X j)
    (hpop : X 0 / saving m 0 + linearCost [sunRule] (M 0) (Z 0) (2*X 0)
      < ((sunData X M Z b).plan.population 0).length) :
    ∃ n u : Nat → Nat, ∀ j,
      2 ≤ u j ∧ u j < n j ∧ Composite (n j) ∧ Composite (n j + 1) ∧
      Prime (n j + u j) ∧ Prime (n j + (u j)^2) ∧
      n j + (u j)^2 = n (j+1) + u (j+1) ∧
      X j ≤ n j + u j ∧ n j + u j ≤ 2*X j ∧
      21*X j < 80*(u j-1) ∧ 16*(u j-1) < 5*X j := by
  let a := sunData X M Z b
  have hx (j : Nat) : 8 ≤ X j := by
    have hl := h.large j sunRule (by simp [sunData])
    change 256*(2*1+2+0) ≤ X j at hl
    omega
  exact linked_rows (blocked := fun j => obstruction [sunRule] (M j))
    (exception := a.shortfall) (b := b) (D := fun j => X j / saving m j)
    hx (a.supplied h) (a.budget h he) (a.many_nodes h 0 hpop)

end Plan.Data

end
end Sun.Chain
