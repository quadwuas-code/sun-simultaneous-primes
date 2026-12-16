# A353: True translated height bounds and a simultaneous rational-neighbor deletion

**R59 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [A352](pass-352.md). Separate classical tests; no new prescribed start.

## A1. Real short-height concentration, including translated endpoint measures

Use [A352](pass-352.md)'s exact aperture. Set
$$
 G=G(X^{.24995}),\quad Y_0=e^{.04U},\quad \Xi_n=\frac{G(Y_0)}{LG}.
$$
For each $k$ take $d=abcq_4q_5$ of [A343](pass-343.md) and allow **any** real translation $\beta(d,f)$, fixed across the possible $p$ at that label. With $0\le h\le U$, on the true list,
$$
 \sum a_k\ll J M_n,\quad H\ll M_n,\qquad
 \sup_v\sum_{|s-\beta(d,f)-v|\le h}a_k
 \ll_D M_n\big(J\Xi_n h+L^{-D}\big)                        \tag{353.1}
$$
for every fixed $D>0$. In particular each of the six actual endpoint phases, including the moving $a_*+b_*,a_*+c_*$, satisfies this estimate. No arbitrary $p$-dependent translation is allowed.

**Proof.** On the completed slice [A342](pass-342.md)'s deficit constraints force $T\ge1-B/4$ and $r_i\in(T-B,T)$, $r_i>1/2$. At fixed $a,b$ the $c$ mass is $O(B)$; after fixing it each retained $q_i$ also costs $O(B)$ by Mertens ($BU\to\infty$). With five or seven marks the remaining sum is bounded by
$\sum g_a g_b B^3\ll J$: use $g_q\le2/(q-1)$, sum $a$ at cost $O(J)$ and $b$ by weighted Mertens. With the extra weight $a_*/U=A/4$, the $a$ sum instead costs $O(B)$. This sharpens [A351](pass-351.md)'s full-aperture estimate as stated.

For the local estimate, fix $v$ and use A343's $dpf$ square whose complete mean is $O(G(Y_0))$. For each $d,f$ the restriction is a single clipped log-prime interval of length at most $2h$; A351's endpoint argument pays $O(h/L+\exp(-c\sqrt{T_0}))$. Sum the bounded $f$ mass and five marks above, using [A280](pass-280.md)'s pooled error with arbitrary log savings. All bounds are independent of the interval centers: even if the centers were chosen using the actual row, the final divisor-power majorant on grouped coefficients has not changed. This proves (353.1) without an exceptional-set union.

By [A286](pass-286.md) and Mertens, $L^{-1}\le\Xi_n\ll\min(L^{.90},e^{D_n}/U)$. The second upper is $O(1/(\ell^3J^2))$ on the tested $(5,2)$ profile by [A289](pass-289.md), not on all rows. The signed middle remains open.

## A2. A simultaneous all-denominator price on the true high layers

For any two distinct companions $a<b$ of [A352](pass-352.md) remove the high units of [A351](pass-351.md) whenever
$$
 \exists\,1\le t<a:\qquad t\|tb/a\|_{\mathbb R/\mathbb Z}\le X^{-.000050}=:\eta .
 \tag{353.A2}
$$
This includes the [Council 350](handoff-350.md) test since $X^{.000005}X^{-.000060}<\eta$. Take the union once, on the actual graph after all earlier exclusions, not on a proxy.

**Reciprocal price.** Write $e=sa-tb$ using the nearest integer $s$. It is nonzero since $a,b$ are distinct primes and $t<a$. Cancel any gcd of $s,t$; the inequality $t|e|\le a\eta$ persists. On dyads $a\asymp A,\ b\asymp B,\ B\ge A$, one has $t\ll A\eta$, $0<|e|\ll A\eta/t$, and $s\ll t B/A$. At fixed $t,e,s$ the congruence $sa\equiv e\bmod t$ allows $O(A/t)$ integers $a$, each fixing $b$. Summing first at that $t$ costs $O(AB\eta/t)$ pairs. Thus the reciprocal mass of all removed pairs is $\ll X^{-.000050+o(1)}$, and their count is $\ll X^{.232008+o(1)}$ by A352. This uses no distribution of the primes in progressions.

For fixed $n,h$ the actual $x'=n+(l'-h)^2$ has $ab\mid x'$, allowing at most four classes of $l'$ modulo $ab$ even at ramified primes. Apply [A335](pass-335.md)'s frozen contraction $\sum_l A_lT(l,l')\le1$, bounded true labels and layers, and both log weights. The absolute bill for both signs is
$$
 \ll\#E\,H\left(M X^{-.000050+o(1)}+X^{.232008+o(1)}\right)=o(D)
$$
by [A271](pass-271.md)'s $.52497$ floor. This prices a strict arithmetic sublist if occupied; it asserts neither occupancy nor sign on its complement.

**Mutual checks.** A2 checked A1's moving translations, aperture moments and mixed-density estimates. A1 checked A2's gcd reduction, dyadic pair counts and four-class contracted price. Internal checks only. Signed: sun_r59_a1 and sun_r59_a2.
