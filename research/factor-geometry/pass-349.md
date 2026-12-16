# C349: The signed repeated-marker payment and twelve separated outer primes

**R58 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [C348](pass-348.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Pay the actual repeated-marker correction and return to the once-counted sum

On the original $r>0$ part of [C340 (518)](pass-340.md)'s $\mathcal R_0$, uniformly eventually,
\[
 \left|\sum U_4C\right|<.00001499 B,\qquad
 \left|\sum FC\right|<.000015 B .                                    \tag{536}
\]
In particular this pays the **opposite** correction at [Council 340](handoff-340.md)'s $.00005B$ gate. Neither absolute value goes inside the real site sum. The polynomial and all cutoff returns are taken on $\mathcal I$ first, then the original $C$ uses [C341 (520)](pass-341.md)'s exact support; no such support was presumed for $C'_E$.

**Boundary integrals.** In [C348](pass-348.md) take the smooth cutoff bump even, centered as in [C346](pass-346.md). Let $\eta$ have the midpoint smoothing law minus an independent centered cutoff displacement. This notation integrates the two deterministic convolutions; no arithmetic variables are randomized. The law is symmetric, $|\eta|\le R=.001067$, $\mathbb E\eta^2\le V=.0000000482$, $\mathbb E\eta^4\le3V^2$. For the variance use
\[
 20/(3\cdot30000^2)+.0002^2+20/(3\cdot101000^2)+.000002^2<V .
\]
Each uniform fourth moment is at most three times its squared variance; for either bump use the support radius to the fourth power. Independence gives the fourth bound.

Write $u=.011-\log_X q$. For subset $T\subset E$ the integral of $L_E(v)w_{1/2}(v+x_T)$ is, when the cutoff is active,
\[
 \mathbb E\big(\sigma_E-x_T-.011-u+\eta\big)_+^2 .
\]
Indeed the lost interval starts at the random threshold $b_E-.0002$ plus the centered displacement, and integrating the slope-two ramp cancels the factor two. If inactive use this as a nonnegative upper. For argument $z$ before $\eta$ use
\[
 P(z)=\begin{cases}z^2+V,&z\ge0,\\
 \min\{V/2,(R+z)_+^2/2,3V^2/(32z^2)\},&z<0 .
 \end{cases}
\]
This increasing majorant follows by symmetry and $(t-a)_+^2\le t^4/(16a^2)$ for $a>0$.

**Exact rational certificate.** Let $D_0=10^{10},\ d=.010/512,\ e=.00001$. All ceilings below are on rational numbers. Set
\[
 \begin{aligned}
 c_k&=\left\lceil D_0\frac{2(30+k)}{270}\frac{(k+1)d-a_k}{a_k}\right\rceil,
 \quad a_k=\max(\alpha,kd),\quad G(Z)=\sum_{k=4}^{101}c_k(1+Z^{k+1}),\\
 Q_s&=\left\lceil D_0e/((.011-(s+1)e)\cdot.09231)\right\rceil,\quad 0\le s<97,\\
 B_4(Z)&=G(Z)^2,\qquad B_5(Z)=G(Z)^2+2D_0G(Z).
 \end{aligned}
\]
These bound both side densities with the **unchanged** old weights, and the normalized $q$ measure since $\log(.011/.01003)>.09231$. A shifted old prime contributes the constant power, an unshifted one its bin top. The ordered square covers the unordered $D$-term of $F$ including its factor two. The old singleton coefficient has modulus $\le2w$. No singleton can activate order four, and no constant activates either order, by the cutoff.

For $j=4,5$ compute
\[
 \sum_{\ell=0}^{204}\sum_{s=0}^{96}\sum_{m=0}^{j}
 [Z^\ell]B_j\,Q_s\binom jm
 \left\lceil 10^{18}P\big(\ell d-se+.002j-.011-m\beta\big)\right\rceil .
\]
Here $m$ new primes are shifted, each of log $>\beta$, and the full new sum is at most $.002j$. The two integers are respectively
`7365867169372167795159275750927210274551` and
`1496449131368646111900149936791267076409073`.
Divide by $10^{48}$ to obtain $I_4<7.366\cdot10^{-9}, I_5<1.497\cdot10^{-6}$.

The combined relative boundary price is below $1.02(1285)I_4+1.08(1.01)I_5<.000011288$ using these uppers. Add [C347 (532)](pass-347.md)'s $.0000037$ once, then [C344 (526)](pass-344.md)'s $3.1\cdot10^{-9}$ only for the second assertion. This proves (536). All $r=0$ terms remain as before, including both favorable returns on their actual remaining supports. No lower on their mass or independent $.72B$ upper follows.

## C2. All twelve outer primes may be required to be genuinely separated

In $D_1$ of [C343 (525)](pass-343.md) expand in the four **actual ordered** triples $U,R,W,T$. Let $D_{\rm sep}$ retain the following distances between their slot primes:

* within each triple, $>X^{.075}$;
* between $U,R$ and separately between $W,T$, $>X^{.040}$;
* between any prime of $UR$ and any prime of $WT$, $>Q_2=X^{.01875}$.

Keep every other condition, both subtractions, the real part and all signs unchanged. Then
\[
                  |D_1-D_{\rm sep}|\ll X^{.58493+\gamma+o(1)} .         \tag{537}
\]
In particular even the **distinct** primes violating one of these distances are paid in the aggregate after accounting for coincidences.

**The last set of distances.** The first two cuts are [C346 (531)](pass-346.md) and [C348](pass-348.md)'s empty-label comparison. On each of the two lists of six primes all gaps now exceed $2Q_2$ eventually. Thus the bipartite edges joining primes within $Q_2$ form a matching. Expand the indicator of at least one edge by inclusion-exclusion over nonempty submatchings of size $k\le6$. Their endpoints are exactly two labels $\lambda=(d,m)$ and $\lambda'=(d',m')$ of (535), each of total size $k$. Use as matrix entry the number of bijections of those prime sets obeying the edge condition, with sign $(-1)^{k+1}$. Restrict to disjoint tags within each side and the actual slot size ranges. The count is bounded by $6!$. Each edge subset is thereby counted once, without prescribing or permuting the underlying ordered triples.

For $k\le4$ the absolute row and column sums are $O(Q_2^4)$ by choosing up to $k$ primes in intervals of length $2Q_2$. For $k=5,6$ each side specifies at least one **complete** product by its three tags. Set the matrix entry to zero unless all such complete products are within $2X^{.52518}$ of each other. This changes the sum only by an arbitrary-power error: on the two inner cuts of [C345](pass-345.md) all four products obey this constraint, and their tails were paid even in absolute value with bounded tag multiplicity.

Fix a row, hence a complete product on that side. For each complete product on the other side, after two primes are chosen its third is determined if it exists: their product is $\asymp N^2$ and exceeds the full interval length. Thus for $k=5$ there are at most four free choices on that side, and for $k=6$ also four, since both products are complete. This gives the same row bound, and symmetrically the column bound. Hence each matrix has norm $O(Q_2^4)=O(X^{.075})$ by Cauchy. Apply (535) and sum the finite list. This proves (537).

For clarity the coincidence-only deletion also holds: start directly with $a_0$ in (533), where the free-prime and angular bounds already hold by (523) and (527). In (535) exclude only equal primes inside each amplitude, a smaller counting bound for $J(U)$, and above take only equality edges. The resulting all-distinct sum thus differs from $D_1$ within the same price. Subtraction from (537) proves the distinct-but-near assertion.

The signed upper on $D_{\rm sep}$ itself remains unproved. This estimate and [C345 (529)](pass-345.md) start from the same $D_1$; no partial price is subtracted twice. The [C340 (519)](pass-340.md) far rectangles are a different signed test.

**Mutual checks.** C2 checked both shifted-moment bounds, exact coefficient sums, integer replay and native return in (536). C1 checked the matching identity, complete-product restrictions and matrix degree bounds in (537). No shared credit. Signed: sun_r58_c1 and sun_r58_c2.
