# C142: Smooth coefficients and a relative quadratic L-value

**55/100 (+0).** Smooth multiples with moduli through $X^{.4133}$ can be paid near squares. In the long window, a sufficiently small relative L-value forces genuine pairs at that very start. Neither estimate handles the remaining arithmetic.

## C1. Pay smooth multiples through $X^{.4133}$ in the packet test

We give a sufficient **raw coefficient** problem for [C141 (145)](pass-141.md). There are no translated endpoints or synthesis masks to evaluate in that problem. The transfer back to the **actual** [C139](pass-139.md) selections does not assume that the prime-dependent mask acts linearly.

For a vector $Y$ use C139's normalized DFT of $\omega_jY$ on its $4W$ sites. In each packet $Q_a$ erase any $\lfloor K/2\rfloor$ fine bands of one's choice, or equivalently the heaviest ones for the minimum below. Denote the minimum remaining squared coefficient mass by $F_{ja}(Y)$. Use [C112](pass-112.md)'s two-fold identity and smooth boxes for $v\Lambda$. In forming $Z$ keep **only** those boxes with largest scale at most $20X^{.5867}$, with exact signs; there is no gcd deletion. Then
$$
 \boxed{\displaystyle
   \mathcal P\ll \sum_{j,a} F_{ja}(Z)^2 + O(X^{1.5866+o(1)}).}             \tag{147}
$$
Thus an upper $O(X^{1.5869})$ on this sum implies the **signed** [C140 (143)](pass-140.md) test. This is not an equivalence for $Z$. Every surviving box groups into two products of scales $\gg X^{1/3}$ by C112, since if neither individual scale reaches this size the first product to do so is at most $X^{2/3}$. In particular this deduction concerns a specific signed vector, not all bilinear coefficients. The required arithmetic bound is open.

### From synthesis to squared packet masses, without losing a logarithm

Let $R_{ja}$ be the squared DFT mass in $Q_a$ **remaining** from $\omega_j B$ under C139, including its reflection rule. Then
$$
             \mathcal P\ll \sum_{j,a} R_{ja}^2+O(X^{1.55+o(1)}).
$$
In C141's definition smooth $1_{I_x}$ by convolution with an integral-one nonnegative smooth bump of width $T=X^{.55}$ on the line, sampling at integers using the same interval endpoints. The difference is supported on the two endpoint strips of width $O(T)$, with squared norm after multiplication by $f$ at most $WX^{o(1)}$ by C139 (141a). For this difference the sum of squared packet energies is bounded by that norm squared again. Summing one norm factor over $x$ costs $O(T)\|f\|^2$, proving the stated boundary error after division by $2W$.

For the smooth cutoff only boundedly many masks meet each window. For an output packet $Q_a$ use Parseval on each such synthesis restricted to $Q_a$ and its two neighbors, then multiplied by the smooth cutoff and mask. Every other mode is at distance $\gg1/h$, hence contributes negligibly by repeated finite differences of those smooth weights, since $T/h$ is a power. Square the resulting local energy upper and sum: each mask participates at only $O(W)$ values of $x$. The norm triangle inequality with fixed constants proves the claim.

### A deterministic competing list

Write $B=Z+G-E$ with $E$ the higher prime powers from $v\Lambda$. As in C112, $\|E\|^2\ll X^{1/2+o(1)}$, so even the sum of fourth powers of its local norms is $\ll X^{1+o(1)}$. The discarded boxes all have a free large variable. Grouping by the product $d$ of the others gives
$$
   G_i=\sum_{d\mid i,\ d\le X^{.4133}} v_d(i/X)
$$
with the smooth bounds of [C123 (109a)](pass-123.md), but at a **larger** modulus limit. These follow because the large variable has scale comparable to $X/d$, and each $d$ has divisor-bounded multiplicity.

In each packet reserve all fine bands meeting an arc of radius $X^{-.70}$ around a reduced fraction of denominator $\le X^{.12}$. This costs $O(1)$ bands by rational spacing and $X^{-.70}=o(1/H)$. At every remaining Fourier mode $\beta$ the absolute normalized coefficient of $\omega_jG$ is bounded, for every fixed $A\ge 2$, by
$$
 O_A\left(X^{o(1)}\sqrt W
      \sum_{q\le X^{.4133}}\frac1q\sum_{r\bmod q}^{*}
               (1+W\|\beta-r/q\|)^{-A}\right).
$$
Indeed expand $1_{d\mid i}$ in additive characters, sum by parts on the smooth local mask, and collect $\sum_{q\mid d,\ d\le X^{.4133}}1/d\ll(\log X)/q$. The reserved denominators are negligible on these remaining modes by taking $A$ large.

On $D<q\le 2D$ above $X^{.12}$ (clip as needed), the sum of the decay weights over the centers at a fixed mode is $\ll1+D^2/W$ by spacing. Summing the same weights over the modes of a packet and all centers costs $\ll 1+D^2/h$: centers in the packet or a neighbor cost $O(1)$ each by the mode mesh, and all others are negligible. Thus the remaining squared mass of $G$ per packet is
$$
 \ll W X^{o(1)}\max_D
       \frac{(1+D^2/W)(1+D^2/h)}{D^2}
 \ll W X^{-.1539+o(1)},
$$
since $2(.4133)-.7405-.24=-.1539$. Its sum over packets is $\ll WX^{o(1)}$ by the original divisor bound and Parseval. Consequently the sum of the **squares** of these masses over all packets and $O(X/W)$ masks costs $\ll X^{1.5866+o(1)}$.

Combine the reserved bands with the optimizing list for $Z$ in each packet. This uses at most $K$ bands for large $X$. The actual remaining mass $R_{ja}$ is no larger than the remaining **prime** mass for this competing list, before any extra reflections. Apply the triangle inequality on that common complement to $Z,G,E$, and the preceding bounds prove (147). Neither the long Gram average nor any result on a different sample of starts replaces the original short-window test.

## C2. The actual balanced loss carries a relative quadratic L-value

For $X<n\le2X$ let $\chi$ be [C019](pass-019.md)'s **primitive** quadratic character attached to $\mathbb Q(\sqrt{-n})$, conductor $\le8X$. With [C141](pass-141.md)'s $z=X^{1/2200000}$ put
$$
 Z=\prod_{\ell\le z}(1-\chi(\ell)/\ell),\quad
 R_n=L(1,\chi)Z,\quad
 \sigma_n=R_n+X^{-.0001},\quad j=1122000 .
$$
There is no assumption about the existence of any exceptional zero. For every interval $J$, legal class $t\bmod m$, and length $H$ of [C140 handoff (C)](handoff-140.md), set $V=H\pi_m G_z(n)/L$. In its **uncut** sample, restricting to this interval and class, we get
$$
 \boxed{\begin{aligned}
 \#\{\text{sites with composite }Q\} &\ll V\,\sigma_n^{1/j},\\
 \sum_{\text{sites}}\#\{a\mid Q:X^{.51}<a\le\sqrt Q,\ A\le a<2A\}
          &\ll (V/L)\,\sigma_n \qquad(A\ge1).
 \end{aligned}}                                                       \tag{148}
$$
In particular there is **linear** suppression for every balanced dyad; the tiny exponent concerns the union including small factors. The corresponding estimates hold after division by $\kappa$ on a single simultaneous sparse family. If the character has a real zero $\beta$ with $(1-\beta)L\le1$ then $R_n\ll (1-\beta)L$. On a sequence with this last parameter tending to zero, **almost every candidate is a genuine pair on that very row** in the full window, and likewise in each sparse role. This does not assert such a sequence or give a lower in every interval/class.

### Recover a factor lost in counting determinant forms

Write $h_n$ for the number of proper equivalence classes of primitive positive integral symmetric matrices of determinant $n$ under $\mathrm{SL}_2(\mathbb Z)$. Count just one representative per orbit, reduced as in [B136](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/31019ab3da4253a207c028fa9b40578a503425de/research/pointwise-sieve/pass-136.md), when bounding the determinant boxes. We show
$$
       h_n\ll \sqrt n\, L(1,\chi)\prod_{\ell\mid n}(1-\chi(\ell)/\ell).
$$
This includes squareful starts. Here is an elementary argument. Use [B137](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3be70c5ebd663943dd19465b7bd3f59d6cc0c71b/research/pointwise-sieve/pass-137.md)'s root count $R(l)$ with the first power excluded when $\ell^2\mid n$. For each representative $F$ and primitive vector $v$ with $F[v]=l$, complete $v$ to a determinant-one basis. The resulting off-diagonal modulo $l$ is one of these roots: if $\ell\parallel l$ and $\ell^2\mid n$ then all entries of the transformed matrix would be divisible by $\ell$. Two pairs with the same root and $l$ give identical matrices after shearing the second vector, since the last entry is then forced. Thus they lie in one orbit, and the vectors differ by an automorphism. There are at most six such automorphisms: the oriented real stabilizer consists of rotations in the form metric, determined by the image of a shortest vector; shortest vectors are separated by at least $60$ degrees.

For real $s>1$ it follows that
$$
 \sum_F\sum_{v\ {\rm primitive}} F[v]^{-s}\le6\sum_l R(l)l^{-s}.
$$
Multiply by $s-1$ and let $s\downarrow1$ at each fixed $n$. The left tends to $\pi h_n/(\sqrt n\,\zeta(2))$: for all nonzero vectors use the area $\pi y/\sqrt n$ of $F[v]\le y$ with $O_F(1+\sqrt y)$ boundary error by unit squares and partial summation, then divide by $\zeta(2s)$ for primitivity. On the right divide the Dirichlet series by $\zeta(s)L(s,\chi)$. Outside $2n$ the local quotients are exactly $1-\ell^{-2s}$ by lifting the unit roots. At odd primes dividing $n$ the local series at one is $1+1/\ell+O(\ell^{-2})$ by B137, hence the quotient is $(1-\chi(\ell)/\ell)(1+O(\ell^{-2}))$. The factor at two is bounded by the same root bound. The resulting limit proves the claim.

In C140's determinant argument for $a>X^{.51}$ the main term per form is
$$
 \ll \frac{V}{L\sqrt X}
       \prod_{2<\ell\le z}\big(1-(\tfrac{-n}{\ell})/\ell\big).
$$
The product times the correction over $\ell\mid n$ is $\ll Z$, as the symbols coincide off $2n$ and primes dividing $n$ above $z$ have total reciprocal $O(L/z)$. The earlier cusp and discrepancy errors cost $\ll (V/L)X^{-.0001}$: the available margins there are $.004$ and $.000637$ before paying $.0005+1/2200000$ and subpower factors. This proves the second line of (148), also for a clipped dyad since the counts are nonnegative.

### From the same relative value to all smaller prime factors

Let $a=1*\chi$ and $M_0=\sum_{u\le X^{.51}}a(u)/u$. Then $M_0\asymp L/Z$. For the upper use all Euler factors through $X^{.51}$ and Mertens between fixed powers. For the lower use only primes through $z$, retaining products up to $X^{.51}$. In the normalized positive Euler expansion the mean log of the product is at most $2\sum_{\ell\le z}\log\ell/(\ell-1)=2\log z+O(1)$ by logarithmic differentiation. Thus Markov retains a fixed fraction. In particular [C019](pass-019.md)'s real-zero estimate $L(1,\chi)\ll(1-\beta)M_0$ gives the stated comparison (the same proof at $X^{.51}$ and conductor $\le8X$).

Put $E=\sum_{z<\ell\le X^{.51},\,\chi(\ell)=1}1/\ell$ over primes. C019's amplification gives
$$
 M_0 E^j\ll\sum_{X^{.51}<u\le X^{j+1}} a(u)/u
               \ll_j L\, L(1,\chi)+X^{-.004}.
$$
Indeed every product of $j$ such primes is **strictly** above $z^j=X^{.51}$, the ordered multiplicity is bounded absolutely since $j$ is fixed, and multiplication by split primes never decreases $a$. The final estimate uses C019's hyperbola bound. Thus $E\ll \sigma_n^{1/j}$. On any site a prime $\ell>z$ dividing $Q$ cannot divide $n$: otherwise $\ell\mid k$ and $\ell\le n<P$ would divide the prime $P$. Such least factors therefore split. For those $\le X^{.51}$ apply C140's small-root sieve separately in the at most two root classes at each prime. It costs $O(V E)+O(X^{.51006+o(1)})$ in total. Sum the balanced bound over $O(L)$ dyads for the rest, using the original (C) when $\sigma_n>1$. This proves (148).

### Both terms of the exact fee on the low-value regime

Add the counts to C115 simultaneous balance as in C141. Even at the smallest interval and class share the errors $O(L^2\sqrt N)$ are negligible on the sparse scale $(V/(\kappa L)) X^{-.0001}$. C135 auxiliary deletions can only decrease these upper counts. Since $q\asymp U/\kappa$, on every row with $R_n$ smaller than a sufficiently small fixed constant, (148) forces at least half the sites to be hits. Thus $p\ge1/4$. By [C139 (142)](pass-139.md) at $\gamma=.125$ the signed center has negligible absolute expectation there, and the positive deficit requires a bad pilot. Together they contribute $O_A(X^{-A})$ for every fixed $A$ even after polynomial weights and summation. The original C120 bill with its full debit and the unconditioned absence and compatibility weights have not been modified. There is **no** such bound here for $R_n$ of ordinary size; these may comprise most starts.

**Mutual checks.** C2 checked the endpoint estimate, smooth packet localization, list competition, rational spacing and $.1539$ saving. C1 checked primitive-root orbits, the residue at one, the squareful correction, the discrepancy margin, the Euler lower and the strict $1122000$-fold amplification. Both checks are internal.
