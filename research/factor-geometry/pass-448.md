# Factor Geometry pass 448: reverse-sign terminal crossing and exact ordinary low-rank cancellation

**Proof-obligation score: 55/100 (+0).** Original C134 signed same-offset target and exact fee remain open. Prior verified C447 `b686750a5db672050e12009e8e9d7a12bc621b31`. Independent signed work and reciprocal audits: **sun_xr_c1 and sun_xr_c2**.

**Preflight:** C1 keeps actual virtual nonunits and tests both original terminal sign directions without assuming real divisor occupancy. C2 retains actual ordinary-P free-pair multipliers and checks exact dummy and low-rank cancellation. No cross-route prize or repeated credit.

## C1: extend true terminal sign pairing to nonunit exceptions and to an opposite-sign virtual crossing class

Keep each original mark and actual remaining virtual \(v=abc>p\), \(t=v-r\ne0\), \(\mathscr D=D^*\), real nonnegative W and F. Put \(s=\prod_{\ell\mid v,\ell\le U}\ell\), \(A_U(s)=\sum_{a\mid s,a\le U}\mu(a)\), and
\[
 L_{>U}(v)=\sum_{\ell^j\mid v,\,\ell^j>U}\log\ell .
\]
A full pointwise identity on original virtual v is
\[
 T_U(v)=\Lambda(v)-A_U(s)L_{>U}(v)
 -\!\!\sum_{\substack{\ell\mid s\\ \ell^{v_\ell(v)}>U}}
       \log\ell\,[A_U(s/\ell)-A_U(s)].                              \tag{448.1}
\]
Indeed use the exact divisor complement for a>U on each actual \(b=\ell^j\mid v,\ b>U,\ v/b>1\). Its small radical is s except when b exhausts a true small prime \(\ell\le U\), in which case it is \(s/\ell\); every a≤U Möbius term uses only those small primes. Temporarily including \(b=v\) subtracts \(\Lambda(v) A_U(1)\) precisely on a proper-power/prime v, so restoring it gives the displayed Λ(v) term. This correctly includes all actual prime powers in Λ(b), not only v squarefree.

**Genuine previously excluded \(s\le U\) nonunit exceptions.** On \(1<s≤U\) the only nonzero Type-II case is already identified pointwise by C447: exactly one actual small prime \(\ell\), its full power \(\ell^{v_\ell(v)}>U\), and some other actual factor; then \(T_U(v)=-\log\ell\). All other \(1<s≤U\) cases vanish. Thus when this old row also has a prime divisor ≤13, that divisor is precisely its single small prime \(\ell≤13\), since U grows by a power, and the only modified short Mertens coefficient \(M_v(j)\), \(j≤13\), is
\[
 M_\ell(j)=M(j)+\frac{\ell}{\ell-1}\sum_{i\ge1,\ell^i\le j} M(\lfloor j/\ell^i\rfloor).
\]
This is exact from C446's convolution, with all other true v-factors above U. For odd \(\ell=3,5,7,11,13\), this correction is always nonnegative on j≤13: for ℓ≥5 only M(1) or M(2) arises, while at ℓ=3 the only negative M(3) or M(4) at j≥9 is cancelled by the next power term M(1). Hence all adverse heights in the true C447 assignment weakly decrease, and the top g height stays g. Retain every original divisibility guard; multipliers divisible by actual \(\ell\) may now be impossible because \(\ell\nmid t\), and are never assumed present. Therefore the same .03 favorable used-capacity margin is valid on these NEW virtual nonsquarefree exceptions. Some old negative bands turn positive and may simply be retained favorably.

If \(\ell=2\), the literal v is even and real r odd, so t and all actual e,g are odd. The exact \(M_2(j)\) list for j=1,…,13 is
\[
 (1,2,1,1,0,-1,-2,-2,-2,-3,-4,-4,-5).
\]
The old j=3/4/5 candidate adverse terms are now positive or zero. Use the unchanged C447 j≥6 assignments with true divisibility; the odd guards for 5e are automatic. For x=g/\(\mathscr D\), the whole possible normalized load on one actual g is bounded by
\[
\begin{array}{c|c}
x &( \text{sum of any available adverse weights divided by }g )\\
(1/2,5/7] & 2/5\\
(5/7,5/6] & 1/5+2/7+3/9\\
(5/6,9/10] & 2/7+3/9+4/11\\
(9/10,1] & 2/9+4/11+5/13 .
\end{array}
\]
Within equal multipliers (5,9,11) the actual source j windows are disjoint. In the last line the 7-parent ends at 7/8<.9. Every load is strictly <.983, so each used genuine favorable top g retains at least .017g, with no reuse. Here the j=2,3,4 bands themselves have nonnegative M₂ and are additional favorable terms when actually present. This extends the signed payment to all nonzero \(s≤U\) exceptional virtual low-prime powers excluded by C447, without changing or double-crediting C447's original \((v,13\#)=1\) rows.

**Reverse sign on a real crossing class, and a disjoint downward payment.** When v is squarefree and \(s>U\) has exactly two small factors, both are ≤U but their product is above it, hence \(A_U(s)=1−2=-1\) and \(T_U(v)=\log(v/s)\ge0\) (zero if there is no larger factor). If v is squarefree with exactly three small factors and \(s>U\), letting j count their genuine pairs with product ≤U gives \(A_U(s)=-2+j\) and \(T_U(v)=(2-j)\log(v/s)\). In particular when j=3 the old negative-direction divisor comparison applies if the real low-prime condition \((v,13\#)=1\) holds; when j≤2 it does not supply that direction.

For any of these newly certified crossing rows with \(T_U(v)\ge0\) and \((v,30)=1\), choose all ACTUAL divisors g of t such that
\[
 \mathscr D/2<g\le3\mathscr D/5,\qquad 6\mid g.
\]
Their two exact genuine divisors \(g/2,g/3\) of the SAME t fall respectively in j=3 and j=5, with coefficients \(M_v=-1,-2\) (coprime 30 suffices for these arguments ≤5). The original three signed heights give
\[
 g - \frac{g}{2} - 2\frac{g}{3} = -g/6 .
\]
These are pairwise disjoint genuine groups even for several actual g on one v: the top, \(g/2\), and \(g/3\) are in mutually disjoint height bands, and each mapping is injective. Thus the complete grouped contribution is favorable for the SAME original upper, now with nonnegative \(T_U F\). This is the opposite sign mechanism from C447; do not pair these two virtual crossing classes together or count either occurrence without the actual divisors.

All complementary virtual crossing cases (including the signed correction in (448.1)), unmatched divisors, actual outside wild coefficient and original fixed compensator remain unpaid. No claimed actual occurrence, whole upper, original fee closure or prescribed witness. **55/100 (+0).**

## C2: dummy units are exactly inert on the retained real signed coefficient

Use J=25, actual original η(a/B), c, all marked u_i≤U, free v_i, and E=X^.08130 as in C446. The unpaid multiplier is the PRODUCT over all free pairs of (1−ψ(s_pair/E)), where s_pair is the remaining actual product. The designated free c has log c, so c=1 contributes zero. On c≥2, if any v_i>1 there are two genuinely nonunit free slots. Inserting a dummy free variable 1 cannot change this product: any new pair (1,x) with ψ(s/E)≠0 has s=P/x<E, and can be paired instead with another ORIGINAL free y≥2 (different from x); its already-present factor has s'=P/(xy)<E/2 and hence ψ=1. Thus a new nontrivial factor could only affect a product already zero. Two dummy slots leave s=P>E. If no v_i>1 (only c can be nonunit), every pair with c leaves s=a>B≫E on the actual η support, and every pair of ones gives P>E, again invariant. Dummy marked u_i=1 is automatically inert, being not free. This proves a literal exact cancellation principle, not replacing the smooth partition by a sharp one.

Fix ordered occupied marks u_1,…,u_r>1 (r now counts nonunit marked slots) and t ordered occupied free v-slots; preserve their actual factor values, actual c, and the common remainder multiplier. The j-th branch has exactly binom(j,r) binom(j−1,t) placements, even with repeated numerical values because occupied positions are explicitly assigned in order. Therefore the exact coefficient of that one fixed real family, before ∏ μ(u_i) and the free-pair multiplier, is
    C_{r,t} = Σ_{j=1}^{25} (−1)^(j−1) binom(25,j) binom(j,r) binom(j−1,t).
If r=0 this is (−1)^t for 0≤t≤24 by [1−(−x)^25]/(1+x). If r≥1, reduce by binom(25,j)binom(j,r)=binom(25,r)binom(25−r,j−r) and extract [x^t] from (1+x)^(r−1)(−x)^(25−r); the global sign is (−1)^24=+1. Precisely
    C_{r,t} = binom(25,r) binom(r−1,t−(25−r)) ≥0  (r≥1),
with binomial zero outside its range. Hence *every* family with any nonunit bounded μ mark cancels exactly when r+t<25. On a real virtual divisor a with Ω(a)≤24, r+t≤Ω(a), so all nonunit-marked families vanish identically. This extends C447's pure-composition result far beyond a rough a: its remaining coefficient is the exact alternating sum over ordered factorizations of a into nonunit free values, with the real free-pair multiplier. At Ω(a)≥25 absolutely no high-rank disappearance is assumed; even the nonnegative placement factor above carries the actual ∏ μ(u_i) signs.

## Rank two and genuine rank-three crossing signs on the same active-root support

Put ω(x)=1−ψ(x/E). For the pure-composition low ranks, t=1 is always removed (pair (a,c) leaves remaining product 1). At t=2 the exact multiplier is ω(v_1)ω(v_2)ω(c). At t=3 the multiplier on (v_1,v_2,v_3,c) is the product of ω(x y) over all unordered pairs of those four variables (complementation just permutes the pairs). This retains real transition values, not a surrogate occupancy filter.

For actual Ω(a)=1 the coefficient is 0; for Ω(a)=2 it is nonnegative (orders counted, one for p²), including a with small primes. For Ω(a)=3 and one actual prime p≤E/2, the largest actual prime r is >E, since a>B on support and E³≪B. Let q be the third real prime, between p and r; it can lie in the transition. The long retained coefficient is NONPOSITIVE for all such actual a and c:
1. If p,q,r are distinct, the exact coefficient is
       2ω(c)[ω(q)+ω(pq)] − 6ω(pq)ω(pc)ω(qc).
   Every factor involving r is 1, and singleton p has ω(p)=0. If c≤E/2 the first term vanishes. If c>E/2 both pc and qc exceed E so their ω are 1. Also ω(q)≤ω(pq) without monotonicity: if ω(q)>0 then q>E/2 and p≥2 makes pq>E. Hence the upper bound is −2ω(pq) in that second case.
2. If p=q, the exact coefficient is ω(p²)[2ω(c)−3ω(pc)²], by the three, not six, orders of p,p,r. The same c split gives nonpositivity.
3. If q=r, the exact coefficient is 2ω(c)−3ω(pc), again three orders of p,r,r. Same sign. The all-equal small case is excluded by actual a>B.
No use of these cases treats the virtual a or c as an actual prime output P.

Keep C447's true K(k)=Σ_{active squarefree e|Q(k),(P,e)=1} μ(e)e C_e/φ(e) and the original common nonnegative log c,η,w. Thus rank-2 virtual labels above give favorable nonnegative contributions to the actual LOWER gate wherever all active μ(e)=+1; genuine rank-3 crossings above give favorable nonnegative contributions wherever all active μ(e)=−1. These are exact same-virtual-output signs, with no assumed occupation or relabeling. If combining with C447 rough pockets, take their union once (some rank-2 signs were already known on the rough subclass). Mixed active signs, the opposite pairings, and all other retained labels/outer integral stay unpaid. C55/100 (+0), no native whole sign or witness. Signed C2.

## Audit

C2 checked exhausted small prime power, exact coefficient signs, even and odd Mertens exception loads and no-reuse opposite-sign crossing. C1 checked dummy invariance, full binomial placement cancellation, repeated rank-three cases and same-root conditional sign scope. No aggregate native sign, actual occupation or witness. **55/100 (+0).**
