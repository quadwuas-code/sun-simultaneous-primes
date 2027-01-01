import Sun.DeterminantEndpoint
import Sun.DeterminantLocal

/-!
# A finite sieve upper bound for the exceptional semiprime count

The coordinate lists are explicit, including both signs of s and both
boundary values for the cross coefficient. The count on the right of
`semiprime_bound` uses local tests and inverse pairs only. Estimating
these finite sums on the required asymptotic scale remains analytic work.
-/

namespace Sun.Determinant
open Sun.Chain Sun.Resultant Sun.Endpoint
open Classical
noncomputable section

/-- The integers x with m x² ≤ n for positive m. -/
def interval (m n : Int) : List Int :=
  select ((List.range (2*n.toNat+1)).map (fun i : Nat => (i : Int)-n.toNat))
    (fun x => m*x^2 ≤ n)

theorem mem_interval {m n x : Int} (hm : 0 < m) :
    x ∈ interval m n ↔ m*x^2 ≤ n := by
  rw [interval,mem_select]
  refine ⟨And.right,fun h => ⟨?_,h⟩⟩
  have he := Int.mul_le_mul_of_nonneg_right (show 1 ≤ m by omega) (sq_nonneg x)
  rw [Int.one_mul] at he
  have hb : -n ≤ x ∧ x ≤ n := by
    by_cases hx : 0 < x
    · have ht := Int.mul_nonneg (show 0 ≤ x by omega) (show 0 ≤ x-1 by omega)
      rw [show x*(x-1) = x^2-x by grind only] at ht
      omega
    · by_cases hz : x = 0
      · have := sq_nonneg x
        omega
      · have ht := Int.mul_nonneg (show 0 ≤ -x by omega) (show 0 ≤ -x-1 by omega)
        rw [show -x*(-x-1) = x^2+x by grind only] at ht
        omega
  apply List.mem_map.mpr
  exact ⟨(x+n).toNat,List.mem_range.mpr (by omega),by omega⟩

def forms (h : Int) : List Form :=
  let ab := pairs (interval 3 (4*h)) (fun a => interval 4 (a^2))
  select (ab.map fun (a,b) => (⟨a,b,(h+b^2)/a⟩ : Form))
    (fun A => Reduced A ∧ PrimitiveForm A ∧ A.det = h)

theorem mem_forms {h : Int} {A : Form} :
    A ∈ forms h ↔ Reduced A ∧ PrimitiveForm A ∧ A.det = h := by
  unfold forms
  rw [mem_select]
  refine ⟨And.right,fun hA => ⟨?_,hA⟩⟩
  apply List.mem_map.mpr
  refine ⟨(A.a,A.b),mem_pairs.mpr ⟨?_,?_⟩,?_⟩
  · rw [mem_interval (by decide),← hA.2.2]
    exact leading_bound hA.1
  · rw [mem_interval (by decide)]
    exact cross_bound hA.1
  · have ha := hA.1.1
    have hh := hA.2.2
    have he : h+A.b^2 = A.c*A.a := by
      rw [← hh,Form.det,Int.mul_comm A.c A.a]; omega
    change (⟨A.a,A.b,(h+A.b^2)/A.a⟩ : Form) = A
    rw [he, Int.mul_ediv_cancel _ (by omega)]

abbrev Point := Form × Int × Int × Int

/-- The triple (s,x,y) and form recover the fourth entry w uniquely. -/
def matrix (z : Point) : Matrix :=
  let (_,s,x,y) := z
  ⟨x,(x*y-1)/s,s,y⟩

def boxes (h M R : Int) : List Point :=
  pairs (forms h) fun A =>
    pairs (interval h (A.a*(2*M))) fun s =>
      pairs (interval A.a (4*M)) fun _ =>
        interval (M^2) (2*(s*R)^2 + 2*(A.a*(2*M)))

/-- The primes used in the tests need only be at most v. -/
def retained (v : Nat) (z : Point) : Prop :=
  let (A,s,x,y) := z
  s ≠ 0 ∧ s ∣ x*y-1 ∧
    ∀ l : Nat, Prime l → 2 < l → l ≤ v → ¬(l : Int) ∣ s → passes l A s x y

def sieved (h M R : Int) (v : Nat) : Nat := tally (boxes h M R) (retained v)

private theorem sq_mono {x y : Int} (hx : 0 ≤ x) (hy : x ≤ y) : x^2 ≤ y^2 := by
  rw [Int.pow_succ,Int.pow_one,Int.pow_succ,Int.pow_one]
  exact Int.mul_le_mul hy hy hx (by omega)

private theorem scaled_sq {x y : Int} (s : Int) (hx : -y ≤ x) (hy : x ≤ y) :
    (s*x)^2 ≤ (s*y)^2 := by
  rw [show (s*x)^2 = s^2*x^2 by grind only,show (s*y)^2 = s^2*y^2 by grind only]
  have hxy := Int.mul_nonneg (show 0 ≤ y-x by omega) (show 0 ≤ y+x by omega)
  rw [show (y-x)*(y+x) = y^2-x^2 by grind only] at hxy
  exact Int.mul_le_mul_of_nonneg_left (by omega) (sq_nonneg s)

theorem in_boxes {h M R : Int} {B A : Form} {G : Matrix} (hr : Representative h B A G)
    (hp : 0 < h) (hm : 0 < M) (lo : M ≤ B.a) (hi : B.a < 2*M)
    (hb : -R ≤ B.b) (hu : B.b ≤ R) : (A,G.s,G.x,G.y) ∈ boxes h M R := by
  have ha := hr.reduced.1
  have hd := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt hi) (Int.le_of_lt ha)
  refine mem_pairs.mpr ⟨mem_forms.mpr ⟨hr.reduced,hr.primitive,hr.determinant⟩,
    mem_pairs.mpr ⟨(mem_interval hp).mpr (Int.le_trans hr.boundS hd),mem_pairs.mpr ⟨?_,?_⟩⟩⟩
  · apply (mem_interval ha).mpr
    have := hr.boundX
    omega
  · have hm' : 0 < M^2 := by rw [Int.pow_succ,Int.pow_one]; exact Int.mul_pos hm hm
    apply (mem_interval hm').mpr
    have he : M^2*G.y^2 ≤ (B.a*G.y)^2 := by
      rw [show (B.a*G.y)^2 = B.a^2*G.y^2 by grind only]
      exact Int.mul_le_mul_of_nonneg_right (sq_mono (Int.le_of_lt hm) lo) (sq_nonneg _)
    have h1 := scaled_sq G.s hb hu
    have h2 := hr.boundY
    omega

theorem retained_of_diagonals {d q v : Nat} {h r κ : Int} {A : Form} {G : Matrix}
    (hr : Representative h ⟨d,r,κ*q⟩ A G) (hk : κ = 1 ∨ κ = 4)
    (hd : Prime d) (hq : Prime q) (vd : v < d) (vq : v < q) :
    retained v (A,G.s,G.x,G.y) := by
  refine ⟨hr.nonzero,hr.inverse,?_⟩
  intro l hl ho hv hs
  rw [passes_iff hl hs hr.oriented,hr.represents]
  have hn (m : Nat) (hm : Prime m) (vm : v < m) : ¬ (l : Int) ∣ (m : Int) := by
    intro h
    have := hm.2 l (Int.natCast_dvd_natCast.mp h)
    omega
  refine ⟨hn _ hd vd,?_⟩
  change ¬ (l : Int) ∣ κ*(q : Int)
  intro hdiv
  rcases prime_split hl hdiv with h4 | hlq
  · rcases hk with rfl | rfl
    · have := Int.le_of_dvd (by decide : (0 : Int) < 1) h4
      omega
    · rw [show (4 : Int) = 2*2 by decide] at h4
      have h2 := (or_self_iff.mp (prime_split hl h4))
      have := Int.le_of_dvd (by decide : (0 : Int) < 2) h2
      omega
  · exact hn q hq vq hlq

def block (U i : Nat) := 2^i*(U+1)
def indices (U X : Nat) := List.range ((2*X/(U+1)).log2+1)

theorem dyadic {d U X : Nat} (hu : U < d) (hx : d ≤ 2*X) :
    ∃ i ∈ indices U X, block U i ≤ d ∧ d < 2*block U i := by
  have hk : 0 < U+1 := by omega
  have hd : d/(U+1) ≠ 0 := by
    have : 1 ≤ d/(U+1) := (Nat.le_div_iff_mul_le hk).mpr (by omega)
    omega
  have hlt : d/(U+1) ≤ 2*X/(U+1) := Nat.div_le_div_right hx
  have he := Nat.log2_self_le hd
  refine ⟨(d/(U+1)).log2,List.mem_range.mpr ?_,(Nat.le_div_iff_mul_le hk).mp he,?_⟩
  · exact Nat.lt_succ_of_le ((Nat.le_log2 (Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.pos_of_ne_zero hd) hlt))).mpr (Nat.le_trans he hlt))
  · have hl := (Nat.div_lt_iff_lt_mul hk).mp (Nat.lt_log2_self (n := d/(U+1)))
    rw [Nat.pow_succ,Nat.mul_comm _ 2,Nat.mul_assoc] at hl
    exact hl

private theorem target_range {X p k d q : Nat} (hp : p ≤ 2*X)
    (hw : window 4 X k) (he : sunRule.Q p k = d*q) (hle : d ≤ q) :
    d ≤ 2*X ∧ (target k d q).b ≤ (2*X : Nat) := by
  rw [sun_eval] at he
  unfold window at hw
  have hk : k+1 ≤ X := by omega
  have hx := Nat.mul_le_mul (show k ≤ X by omega) hk
  have hx' := Nat.mul_le_mul_left X (show 1 ≤ X by omega)
  rw [Nat.mul_one] at hx'
  have hh : d ≤ 2*X := by
    apply Nat.le_of_not_gt
    intro h
    have ht := Nat.mul_le_mul (show 2*X+1 ≤ d by omega) (show 2*X+1 ≤ q by omega)
    rw [Nat.add_mul,Nat.one_mul,Nat.mul_add,Nat.mul_one,Nat.mul_assoc,
      Nat.mul_comm X (2*X),Nat.mul_assoc] at ht
    omega
  exact ⟨hh,by unfold target; simp only; omega⟩

def inBlock (U X p i k : Nat) : Prop :=
  window 4 X k ∧ ∃ d q : Nat, Prime d ∧ Prime q ∧ U < d ∧ d ≤ q ∧
    block U i ≤ d ∧ d < 2*block U i ∧
    ∃ A G, Representative (shift p) (target k d q) A G

/-- Each passing coordinate tuple determines at most one offset, since the
off-diagonal coefficient is 2k+1 and the fourth coordinate is forced. -/
theorem block_bound {X p U v : Nat} (hpos : 0 < p) (hp : p ≤ 2*X)
    (hv : v ≤ U) (i : Nat) :
    tally (List.range (2*X+1)) (inBlock U X p i) ≤
      sieved (shift p) (block U i) (2*X : Nat) v := by
  let xs := List.range (2*X+1)
  let zs := boxes (shift p) (block U i) (2*X : Nat)
  let R := fun z : Point => fun k : Nat =>
    retained v z ∧ (change z.1 (matrix z)).b = 2*(k : Int)+1
  have hc (k : Nat) (_ : k ∈ xs) (hk : inBlock U X p i k) : ∃ z ∈ zs, R z k := by
    obtain ⟨hw,d,q,hd,hq,hud,hle,lo,hi,A,G,hr⟩ := hk
    have he : sunRule.Q p k = d*q := by
      apply (target_det p k d q).mp
      rw [← hr.represents,det_change,hr.oriented,hr.determinant]
      simp
    have hm : 0 < block U i := Nat.mul_pos (Nat.pow_pos (by decide)) (by omega)
    have hm' : (target k d q).a = d := rfl
    have hb := (target_range hp hw he hle).2
    refine ⟨(A,G.s,G.x,G.y), in_boxes hr (by unfold shift; omega)
      (by omega) (by omega) (by omega) (by unfold target; simp only; omega) hb,
      retained_of_diagonals (κ := 4) (r := 2*(k : Int)+1) hr (.inr rfl) hd hq (by omega) (by omega),?_⟩
    have hg : matrix (A,G.s,G.x,G.y) = G := by
      simp only [matrix, ← hr.fourth]
    rw [hg,hr.represents]
    rfl
  apply Nat.le_trans (tally_cover xs zs _ R hc)
  apply total_mono
  intro z _
  by_cases hz : retained v z
  · rw [ite_eq_left hz]
    apply tally_singleton_bound List.nodup_range
    intro k _ hk k' _ hk'
    have := hk.2
    have := hk'.2
    omega
  · simp [R,hz,tally_filter]

def sieveCost (U X p v : Nat) : Nat :=
  total (indices U X) fun i => sieved (shift p) (block U i) (2*X : Nat) v

/-- Unconditional finite reduction of the semiprime count. The bound
is uniform in p, and v may be any sieve cutoff up to U. -/
theorem semiprime_bound {X p U v : Nat} (hpos : 0 < p) (hp : p ≤ 2*X)
    (ho : 2 ≤ U) (hsize : 4*shift p < 3*((U : Int)+1)^2) (hv : v ≤ U) :
    tally (List.range (2*X+1)) (fun k => window 4 X k ∧ LargePair U (sunRule.Q p k)) ≤
      sieveCost U X p v := by
  apply Nat.le_trans (tally_cover _ (indices U X) _ (inBlock U X p) ?_)
  · exact total_mono (fun i _ => block_bound hpos hp hv i)
  intro k _ hk
  obtain ⟨d,q,hd,hq,hu,hle,A,G,hr⟩ := (largePair_iff hpos ho hsize k).mp hk.2
  have he : sunRule.Q p k = d*q := by
    apply (target_det p k d q).mp
    rw [← hr.represents,det_change,hr.oriented,hr.determinant]
    simp
  obtain ⟨i,hi,lo,hii⟩ := dyadic hu (target_range hp hk.1 he hle).1
  exact ⟨i,hi,hk.1,d,q,hd,hq,hu,hle,lo,hii,A,G,hr⟩


/-- The full fixed determinant problem, including negative r and both κ=1
and κ=4. The two prime sizes are only constrained by the displayed tests. -/
def validTriple (h M R κ : Int) (v : Nat) (z : Int × Nat × Nat) : Prop :=
  let (r,d,q) := z
  (-R) ≤ r ∧ r ≤ R ∧ M ≤ d ∧ (d : Int) < 2*M ∧ Prime d ∧ Prime q ∧ v < q ∧
    r^2+h = d*κ*q

private def tripleForm (κ : Int) (z : Int × Nat × Nat) : Form :=
  ⟨z.2.1,z.1,κ*z.2.2⟩

/-- A finite upper bound for any list of distinct triples in the dyadic
range of Section 5. The sieve cost is independent of the choice of κ. -/
theorem triple_bound {h M R κ : Int} {v : Nat} {zs : List (Int × Nat × Nat)}
    (hz : zs.Nodup) (hk : κ = 1 ∨ κ = 4) (hh : 0 < h) (hm : 2 < M)
    (hs : 4*h < 3*M^2) (hv : (v : Int) < M) :
    tally zs (validTriple h M R κ v) ≤ sieved h M R v := by
  let rel := fun u : Point => fun z : Int × Nat × Nat =>
    retained v u ∧ change u.1 (matrix u) = tripleForm κ z
  have hc (z : Int × Nat × Nat) (_ : z ∈ zs) (ht : validTriple h M R κ v z) :
      ∃ u ∈ boxes h M R, rel u z := by
    obtain ⟨r,d,q⟩ := z
    obtain ⟨hr,hr',lo,hi,hd,hq,hv',he⟩ := ht
    have hb : (tripleForm κ (r,d,q)).det = h := by
      simp only [tripleForm, Form.det]
      rw [← Int.mul_assoc]
      omega
    have hm2 := sq_mono (by omega) lo
    obtain ⟨A,G,hR⟩ := representative hd (by omega) rfl hb hh (by omega)
    refine ⟨(A,G.s,G.x,G.y),in_boxes hR hh (by omega) lo hi hr hr',
      retained_of_diagonals (r := r) (d := d) (q := q) hR hk hd hq (by omega) hv',?_⟩
    have hg : matrix (A,G.s,G.x,G.y) = G := by simp only [matrix,← hR.fourth]
    rw [hg]
    exact hR.represents
  apply Nat.le_trans (tally_cover zs (boxes h M R) _ rel hc)
  apply total_mono
  intro u _
  by_cases hu : retained v u
  · rw [ite_eq_left hu]
    apply tally_singleton_bound hz
    intro x _ hx y _ hy
    have he := hx.2.symm.trans hy.2
    simp only [tripleForm,Form.mk.injEq] at he
    have hq := Int.eq_of_mul_eq_mul_left (by omega : κ ≠ 0) he.2.2
    exact Prod.ext he.2.1 (Prod.ext (Int.ofNat_inj.mp he.1) (Int.ofNat_inj.mp hq))
  · simp [rel,hu,tally_filter]

end
end Sun.Determinant
