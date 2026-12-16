# A267: Pair the severe short signal and control the real form count

**R50 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A266](pass-266.md). A1 completes a relative comparison on a specific classical severe branch. A2 counts reduced forms for the separate screened high-half calculation. No individual previously unresolved start is certified here.

## A1. Cancel the two retained output slots against each actual linear wave

Keep A266's hypotheses, in particular $w\le\sqrt R$, $B=1$, $\eta<L^{-10}$, the actual primitive-short test and the increased kernel strip. Then
$$
 \langle R_{\{n\}},\Pi_{R;D}(v\Theta)\rangle
                  =(1+o(1))I\eta\mathfrak S(n).                  \tag{267.1}
$$
This is **not** obtained by dividing A263's absolute expansion error by $\eta$. Work before discarding individual retained linear waves. A266 already paid the absolute power errors and all other output waves at $o(H_s\eta/T)$.

For one linear wave induced by $\xi$ of conductor $j$ let $E_j$ denote the legal-offset average of $\overline\xi(P)$ at modulus $j$. Include also the constant with $j=1$. Since $\psi(Q)=1$ on every legal offset modulo $w$, the mixed legal average at $l=[j,w]$ is **exactly** $E_j$: adding primes to the period only imposes independent legal conditions, and increasing an exponent just takes uniform lifts of units, since legality depends on the first digit. Thus before the common linear sign and radial weight, the combined contribution has factor
$$
 E_j\left[D_j F_{R/j}^{(j)} I_1(Q)
       -1_{l\le R}D_l F_{R/l}^{(l)} I_\beta(Q)\right].
$$
Here $I_1,I_\beta$ are the exact output convolutions of [A251](pass-251.md); the principal and real terms have their **own** arithmetic cutoffs. No common denominator list has been silently substituted.

If $j$ has any prime exponent above one then $E_j=0$ by primitivity on unit lifts. Otherwise at each conductor prime only the at most two quadratic forbidden residues are removed from a zero character sum. This gives $|E_j|\ll j^{-1+o(1)}$ with small primes absorbed. For $j>R^{1/4}$ use this bound and the crude polynomial-log coefficient bound in A263 for both terms. The entire contribution costs $H_s R^{-1/4+o(1)}=o(H_s\eta/T)$ by A266 and the retained linear mass $O(L^8)$.

For $j\le R^{1/4}$ one has $l\le R^{3/4}$. Both completed coefficients are $\mathfrak S(n)+O(e^{-20J})$ by A266, now at the required **relative** accuracy. The common-width convolution difference gives $1-Q^{\beta-1}+O(D^{-1})$; here even the absolute radial error is power-small enough. On the actual physical plateau
$$
 1-Q^{\beta-1}=\eta(1+O(1/L))
$$
since $Q\asymp X$ and $1-\beta\le2\eta/L$. Thus all of these linear terms carry the same genuine small factor before their sizes are bounded. Apart from the constant and the possible linear occurrence of the active real zero, their integrated absolute weight now costs $o(I\eta\mathfrak S(n))$ by A263's $\exp(-c(\log L)^2)$ budget. The linear occurrence at $j=w$, if in this range, costs the same little-oh by $E_w=o(1)$ since active $w\to\infty$. The constant leaves exactly (267.1).

A true short zero on these rows therefore requires an exterior $\le-.9 I\eta\mathfrak S(n)$ eventually; a true score $\le .5 I\eta\mathfrak S(n)$ requires an exterior $\le-.4 I\eta\mathfrak S(n)$. Mere A011 deficiency does **not** guarantee that stronger shortage when $\eta$ is exceptionally small. No matching-zero kernel has been recovered; A266 explicitly excludes it. No #003, #384 or Banks assumption.

## A2. A determinant price with explicit relative constants on the same screened name

Remain in [A266](pass-266.md)'s **different high-half** check, with the same actual gate $H(\chi_m)\le.000106$, $l=\log n$, $z=X^\delta$ and $Z_h=(X')^{1/28}$. Put $y=n^{.003}$, $D(t)=\prod_{2<p\le t}(1-\xi_p/p)^{-1}$ with $\xi_p=(\frac{-n}p)$. We quantify two constants needed before paying the central high band. Let $h_n$ be the number of proper equivalence classes of primitive positive integral symmetric determinant-$n$ matrices. For a reduced representative and a uniform change of variables in $\mathrm{SL}_2(\mathbf F_p)$ let $\kappa_p$ be the probability that the two transformed diagonal entries and $n$ plus the off-diagonal entry are all units. Then on these rows
$$
 \frac{h_n}{\sqrt n\,D(y)}<.00007,\qquad
 \prod_{2<p\le y}\kappa_p
   \le 240000\,\frac{V(Z_h)}{l^2 D(y)}.                         \tag{267.A2}
$$
The odd-prime Selberg square at radius $n^{.007}$ has mean no more than **twice** this product.

**Relative orbit price.** In [C142](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cd023138af90d2cabe5130dbecb1e6d5613d885/research/factor-geometry/pass-142.md)'s residue argument take one reduced representative $F$ per class. Completing each primitive vector $v$ with $F[v]=u$ to determinant one gives a root of $-n$ modulo $u$ by the transformed off-diagonal. The same root gives the same matrix after a shear. The only multiplicity is the automorphism group, of order at most six by the shortest-vector argument. If $p\parallel u$ and $p^2\mid n$, the transformed matrix would be imprimitive, so the deleted first power in [A264](pass-264.md)'s $R(u)$ applies. Consequently
$$
 \sum_F\sum_{v\ \rm primitive} F[v]^{-\sigma}
       \le6\sum_{u\ge1}R(u)u^{-\sigma},\qquad \sigma>1 .
$$
Multiply by $\sigma-1$ and take the limit from above, at fixed $n$. Ellipse area and primitive-vector inversion give $\pi h_n/(\sqrt n\zeta(2))$ on the left. On dividing the right series by $\zeta(\sigma)L(\sigma,\chi_m)$ the odd Euler quotients at 1 are $1-p^{-2}$ off $n$, and at most $(1+p^{-2})(1-\chi_m(p)/p)$ on $n$ by the explicit ramified calculation in A264. At 2 the bound 9 for the Euler series gives quotient $\le4.5(1-\chi_m(2)/2)$ even if unramified. Thus
$$
 h_n\le24\sqrt n\,L(1,\chi_m)\prod_{p\mid 2n}(1-\chi_m(p)/p)
$$
since $6\zeta(2)^2\cdot4.5/\pi<24$. Dividing by $D(y)$ reconstructs the full product through $y$ (including 2), with the primes of $n$ above $y$ costing $1+o(1)$. Above $z$ the extra product is at most $(1+o(1))\log y/\log z$ by Mertens. By [A265](pass-265.md), $24(4.22\cdot10^{-10})(.003/\delta)<.00007$, proving the first estimate.

**Relative local square.** By [B137](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-137.md), at odd $p$ the probability of a nonunit first entry is $(1+\xi_p)/(p+1)$, while on units the shear makes the off-diagonal uniform. Therefore
$$
 \kappa_p=(1-1/p)^2(1-f_p)(1-\xi_p/p)/(1-p^{-2}),\qquad
 1-\kappa_p\le [1+2(1+\xi_p)]/p .
$$
Here $f_p$ is the high linear-unit conditional probability of a quadratic root, not a modified $p\mid n+1$ condition. As $V(y)/V(Z_h)\le e^{.000106+o(1)}$, the full product obeys (267.A2) by $4e^{-2\gamma}\zeta(2)e^{.000106}/(.003)^2<240000$. For the Selberg normalizer use the second bound on $1-\kappa_p$, not the worst-case $5/p$ throughout. Its full mean log divisor is at most
$$
 \sum_{2<p\le y}(1-\kappa_p)\log p
 \le (.003+4\delta+2\cdot.003\cdot.000106+o(1))l
 <.00301 l.
$$
Indeed use $1+\xi_p\le2$ below $z$ and the screened harmonic mass above it, with $p\mid n$ substitutions costing $o(l)$. Markov at $.007l$ retains more than half the product denominator, and B137's positive square gives the asserted mean with divisor coefficients bounded by one. This is a price on determinant classes, not yet a count on the true high interval. It still needs the actual box volume, discrepancy and number of dyads. No zero-free premise has been added.

**Mutual checks.** A2 checked A1's common legal mean, separate lcms and cutoff precision before pairing, and actual shortage condition. A1 checked A2's orbit count, ramified Euler ratios, determinant local product and square normalization. Internal only. Signed: sun_r50_a1 and sun_r50_a2.
