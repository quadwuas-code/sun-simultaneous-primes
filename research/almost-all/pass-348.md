# A348: A simultaneous resonance deletion and mixed-sign layer caps

**R58 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [A347](pass-347.md). Separate classical supports; no new prescribed start.

## A1. A genuine simultaneous rational-resonance deletion for the full $mfp$ roots

Use the actual [A346](pass-346.md) roots and signs. For arbitrary nonnegative widths $\epsilon_j\le1/2$, $1\le j\le X^{.48}$, delete any root satisfying
$$
 \|jr/w\|_{\mathbb R/\mathbb Z}\le\epsilon_j
$$
for at least one such $j$. The absolute price in $M_n$ units is
$$
 \ll \frac{L G(Y_0)}G\sum_j\epsilon_j+o(1).
$$
In particular $\epsilon_j=1/(jL^4)$ costs $o(M_n)$ on every guarded row by [A280](pass-280.md)'s $G\gg L^{-1.90}$. This is an estimate on the true mixed prime progressions, not on a projected fiber distribution.

**Count roots through a nonzero divisor identity.** Fix $j,m$ and one of the three lobes. Its possible $w=mZ/y$ lie between $W$ and $aW$ for a lobe-specific endpoint; lift the lower endpoint to $W_0=\max(W,R)$, omitting empty ranges. A deleted root yields an integer $h=jr-iw$ with $|h|\le\epsilon_j w$ and
$$
 w\mid n j^2+h^2.
$$
This positive integer is $O(X^{1.96})$, so it admits only boundedly many choices for the primes $p,f>X^{.008}$. Each resulting $w$ has at most $2^9$ roots, even when $(j,w)>1$. Also $h$ lies in at most $2^7$ classes modulo the squarefree $m$.

For $|h|\le\epsilon_j aW$ weight these integers by $\min(W_0^{-1},\epsilon_j/|h|)$, using $W_0^{-1}$ at zero. The integral bound for each progression on each half-line gives total reciprocal root mass
$$
 \ll R^{-1}+\epsilon_j(1+\log a)/m.
$$
There are at most $e^{5U/4}$ choices of $m$ and $\sum_m(1+\log a)/m\ll U$ by A346. Thus even summing over all $j$ the total is $\ll X^{-.02+o(1)}+U\sum_j\epsilon_j$. Apply [A347 (347.1)](pass-347.md) once to the union. No lower on the opposite sign is inferred on the complement.

## A2. Mixed splits force additional genuine layer losses

Work on [A347](pass-347.md)'s actual $X^{.090}\le p'\le X^{.150}$ labels. Suppose $N_e=t\ge1$ and $N_o\ge1$. By the singleton exclusion and the power bounds only $s=6,8$ remain. For distinct splits every side meets **both** sides of the other: disjointness would force inclusion in its complement, impossible by [A346](pass-346.md). This improves the negative-net cap, not merely the gross number of splits.

**Six other primes.** Odd splits must be $3+3$. Each even split has a two-element side; view these as $t$ pairwise intersecting edges. Every odd split separates both ends of every edge, so there is no triangle. Hence all edges share a vertex: any edge missing the center of two intersecting edges would close a triangle. Orient each odd split by its triple containing that vertex. It must avoid all $t$ neighbors, so
$$
 t\le3,\qquad N_o\le {5-t\choose 2},\qquad
 (-c(k'))_+\le 5,1,0\ \text{for }t=1,2,3\text{ respectively}.
$$
For $t=3$ the net is strictly positive; for $t=2$ it is zero exactly when two odd splits occur. These do not count as surviving negative layers.

**Eight other primes.** Odd splits have $j=3,j'=5$, even ones $4+4$. Fix a single even split and randomly order the primes on a circle alternating between its two sides, with each side uniformly permuted. The eligible odd triples must cross that split. There are $2\binom42\binom41=48$ crossing triples; each occurs consecutively with probability $8/48$, by symmetry within the two sides and the four starts of each type. At most three can occur at once by the intersecting arc argument of A346. Hence $N_o\le18$ and $(-c(k'))_+\le(18-t)_+\le17$.

With $b$ the appropriate bound above, at least $(d_\rho-b)_+$ layers are absent even before checking the other flags. A zero or positive net loses all layers; for a negative net count only the true $\chi|c(k')|$ as in A346. These refinements are not a lower bound on how often mixed splits occur or a signed payment on the full population.

**Mutual checks.** A2 checked A1's positive divisor identity, bounded prime choices, reciprocal integral and simultaneous deletion. A1 checked A2's six-prime edge constraints, alternating circle, true net and missing layers. Internal checks only. Signed: sun_r58_a1 and sun_r58_a2.
