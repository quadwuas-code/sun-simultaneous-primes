# C085: A simultaneous norm-and-frequency stress test and the longer-window frontier

**55/100 (+0).** C1 tests what the actual medium marginals can fail to detect. C2 proves candidate bounds on other windows. A synthetic deletion is **not** a second sequence of primes and a bounded number of factors is **not** a primality test. No all-start prime-pair conclusion is asserted.

## C1. Even exact row marginals and rational moments can miss every selected hit

Take the square starts $n=s^2$ and medium $W_2$ of [C084](pass-084.md). Put $J=(3X,4.5X]$, $L=\log X$ and $H=\lfloor\sqrt X\rfloor$. For each fixed $A>0$ there is a good set omitting $O_A(HL^{-A})$ roots such that the following holds for **any** selected subset $E$ of its rows, even selected after testing the primes. Use either regime:
$$
 \begin{array}{c|c}
 B&N=|E|\\\hline
 L^{1/5}&\text{no additional size restriction}\\
 X^{.00000261}&N\le H X^{-.000014}.
 \end{array}
$$
There is a nonnegative synthetic weight $\Theta'$ agreeing with $\Theta$ off $J$, zero on composites and on **all** genuine $W_2>0$ pair outputs from $E$, and equal to $(1+o(1))\log p$ on every remaining prime, with these simultaneous properties:

1. On each selected row, for $i=0,1$,
$$
 \sum_k W_2(k)(\log P)^i(\Theta'-\Theta)(Q)=0.                               \tag{33}
$$
2. On each class modulo each $q\le B$, all moments of $\Theta'-\Theta$ on $J$ against polynomials of $x/X$ through degree $\lceil60 B\rceil$ vanish exactly. Consequently the tapered output perturbation is $O(B^3L e^{-cB})$ pointwise for any bounded-by-one multiplier supported on the $q\le B$, width $B/X$ arcs. **Only the second regime** includes the entire modified taper (25).

The intervention leaves the actual linear prime values, the positive and zero-inclusive short masks, and all their offsets unchanged: in those tests $Q\le3X$, and the medium $P<3X$ as well. The medium prime-output sets are disjoint between distinct square rows. Indeed a prime has a unique positive two-square representation up to order by Gaussian factorization, and $k>\sqrt{2X}\ge s$. This is an erasure test specifically on the original norm fibers.

### Pay for the local correction with genuine nonhits

Use (31) also for two fixed disjoint closed subintervals inside the plateau $2.05<k^2/X<2.40$, in increasing order with positive scaled separation. Its disk proof applies unchanged. Intersect their good sets. On each such interval the $\Theta(Q)$ mass is $\gg H D_0(s)$ with $D_0(s)\gg(\log L)^{-O(1)}$ by the prime reciprocal bound.

Uniformly on **every** square row the number of actual hits in the entire medium window is $O(H(\log L)^{O(1)}/L^2)$. Indeed use [C082](pass-082.md)'s nonnegative upper blocks at primes $\le Z=X^{10^{-8}}$ for events $p\mid PQ$, truncations $6+2j$. The complete mean is at most a constant times
$$
 \prod_{p\le Z}(1-\nu_p/p)=\mathcal J(n)\prod_{p\le Z}(1-1/p)^2
       \ll (\log L)^{O(1)}L^{-2}.
$$
Here $\nu_p$ counts roots of $PQ$; the bounded block ratios follow as in C082. For the sharper $\mathcal J$ upper use [C081](pass-081.md)'s fixed-character product comparison and $\sum_{p\mid2n(n+1)}1/p\ll 1+\log\log L$ (split at $L^2$). Rounding the $Z^{16}$ support costs $O(Z^{16+o(1)})$ by at most three roots per prime. Thus the erased log mass per row is at most $H(\log L)^{O(1)}/L$.

On each subinterval use only genuine prime outputs for which $\omega(P)\ge2$; proper powers cost $O(L^2)$ by spacing. The two remaining log masses are still $\gg H D_0(s)$. Multiply these weights by $1+\delta_-$ and $1+\delta_+$ respectively, solving the two linear equations for (33) after deleting the hits. To see stability replace the second test by $H\log(P/n)$. It is bounded and increasing and its two weighted means are separated by a fixed positive amount since $n\in(X,2X]$. Thus $|\delta_\pm|\ll(\log L)^{O(1)}/L$, and the entire absolute perturbation per row is $O(H(\log L)^{O(1)}/L)$. No negative resulting weight or added prime is needed. Freeze all prime outputs in the selected medium fibers before the global correction.

### A reservoir of prime moments outside the medium fibers

Use [C078](pass-078.md)'s coefficient space
$$
 f(p)=\sum_{\chi}\chi(p)P_\chi(p/X),\qquad
 \|f\|_c^2=\sum_\chi\int_3^{4.5}|P_\chi(t)|^2dt ,
$$
with all primitive conductors $\le B$, including the constant, and degrees $\le\lceil60B\rceil$. Then $\sup|f|\ll B^2\|f\|_c$ and each polynomial product has sup plus variation $\ll B^3\|P_\chi\|_2\|P_{\chi'}\|_2$. In the first regime one can freeze even all the square medium fibers; in the second freeze only the selected fibers. On the unfrozen primes $\mathcal R$ in $J$ we claim
$$
 X^{-1}\sum_{p\in\mathcal R}\log p\,|f(p)|^2\gg\gamma\|f\|_c^2,
 \qquad
 \gamma=1\ \text{in the first regime},\quad \gamma=(BL)^{-1}\ \text{in the second}. \tag{34}
$$
In the second case repeat C078's Gram bound (G) with $F=B^{10}=X^{.0000261}$: $1/(100\cdot .0000261)>383$, $704\cdot .0000261<.019$ and the C077 repulsion estimates still suffice. Use $a_\rho<.001$ in this quadratic-only formula. The [Thorner–Zaman Theorem 1.2](https://arxiv.org/pdf/2208.11123#page=2) bound $10^{88}(10^{421}F^{99})^{a}$ is $\le10^{89}F^{99a}$ for $a\le.001<1/40$. The per-class discarded error $X^{-.001}F L$ after normalization fits C078's $B^{-8}L^2$ even after summing $B^2$ classes. The full Gram lower is $\gg1/(BL)$; freezing costs $O(B^4LN/H)=o(1/(BL))$.

In the first case the unrestricted Gram is $(1+o(1))\|f\|_c^2$ by the same character argument with formula height $L^{100}$, moduli $\le L^{2/5}$ and C068's zero-free and real-zero bounds (all retained weights are smaller than any log power). Here cardinality alone does **not** pay for freezing. We bound the Gram removed even by **all** square medium fibers using an integer lattice upper sieve.

For the unconstrained pair $(s,k)$ the probability of $p\mid s^2+k^2$ is
$$
 g_p=\frac{p+(p-1)\chi_4(p)}{p^2}.
$$
Use a Selberg upper square of radius $R=X^{.24}$ on $s^2+k^2$, with leading coefficient one, coefficients $d^{o(1)}$ up to a constant, and full mean $1/G$ as in C083, where
$$
 G=\sum_{d\le R}\mu^2(d)\prod_{p\mid d}\frac{g_p}{1-g_p}
     =(\pi/4+o(1))\log R .
$$
Indeed factor its generating series as $\zeta(1+u)L(1+u,\chi_4)E(u)$. The correction has absolutely summable coefficients even weighted by $d^{1/4}$ by first-order cancellation, and $E(0)=1$ since $1-g_p=(1-1/p)(1-\chi_4(p)/p)$. Use $\sum_{\ell\le y}(1*\chi_4)(\ell)/\ell=(\pi/4)\log y+O(1)$ by harmonic summation. The standard minimizing coefficients are bounded by $\prod_{p\mid d}(1-g_p)^{-1}=d^{o(1)}$. Every target prime exceeds $R$.

Multiply the square by $|f(s^2+k^2)|^2$, extending characters by zero on nonunits, and bound the log weight by $L+O(1)$. In the complete mean each pair $\chi,\chi'$ contributes zero unless the primitive product of $\chi\bar\chi'$ is trivial or $\chi_4$. Indeed at each prime involved in their conductors both character arguments must be units, and the sieve is unchanged under multiplying a pair by a unit in the Gaussian ring modulo the prime power. Odd-prime unit norms fill all units: modulo $p$ this follows from the split algebra or the finite-field norm, and one coordinate derivative lifts every unit. At 2 the odd norms are exactly $1\bmod4$ at powers $\ge4$ (choose the even coordinate 0 or 2 and use the odd-square criterion modulo 8), with the evident reduction modulo 2. In each surviving block the absolute mean is at most $1/G$ by positivity of the square. Each character has at most two partners by uniqueness of primitive induction. Hence at any fixed radial variable $t$ the full mean is $\le (2/G)\sum_\chi|P_\chi(t)|^2$.

To justify replacing the lattice by the complete mean, a term of the square imposes $d\mid s^2+k^2$ with $d\le R^2$ squarefree and the character period $q\le B^2$. With $\ell=[q,d]$, at most $d^{1+o(1)}(\ell/d)^2$ residue pairs are involved. On each pair the boundary cost in the rectangular box intersected with a radial disk is $O(H/\ell+1)$ by lattice tiling. Partial summation handles the polynomials. After both sieve indices and character pairs even $O(H R^2 X^{o(1)})=o(X/L)$ suffices here since $B$ is polylogarithmic.

Finally in polar coordinates $t=(s^2+k^2)/X$ the area element is $(X/2)\,dt\,d\theta$. At each $t$ the allowed angular span is at most $1/(4\sqrt2)$: $k^2/X$ runs through width at most $1/2$ and its derivative in angle is $2ks/X\ge2\sqrt2$. Consequently the normalized removed Gram is at most
$$
 \left(\frac1{.24\pi\sqrt2}+o(1)\right)\|f\|_c^2<.94\|f\|_c^2
$$
eventually. This proves (34) without assuming distribution of Gaussian primes in progressions inside an arbitrary selected sector.

### Restore all the moments

Let $\Delta_0$ be the frozen perturbation. Solve on $\mathcal R$ as in C078 for $u$ in the same coefficient space with
$$
 X^{-1}\sum_{p\in\mathcal R}\log p\,u(p)\overline{f(p)}
       =-X^{-1}\sum_{p\in J}\Delta_0(p)\overline{f(p)}
$$
for every $f$. The right side has norm $O(B^2 (N/H)(\log L)^{O(1)}/L)$. By (34),
$$
 \|u\|_\infty\ll \gamma^{-1} B^4(N/H)(\log L)^{O(1)}/L=o(1)
$$
in both regimes; in the second $5(.00000261)<.000014$. Use the real solution by conjugation invariance and weights $(1+u(p))\log p$ on $\mathcal R$. Character orthogonality gives the announced exact moments. The Taylor remainder at frequencies within $B/X$ of a tested center is exponentially small as in C078; integrate over measure $O(B^3/X)$ to obtain the stated pointwise perturbation.

Thus in the sparse regime even C084's two weighted norm totals and C083's projected values to superlogarithmic precision coexist with removing **every** selected hit. The full exterior on the raw selected deposit changes by minus the original hit mass up to the negligible projected error. The missing condition is on the actual prime pattern within each fiber, not its marginal. This does not preserve arbitrary progression tests on $k$, primality identities involving divisors, or the exact individual weights of surviving primes.

## C2. A length versus factor-count tradeoff, with the central divisor gap on the same offsets

This is independent of the medium window. Set
$$
 M=\lceil X^\theta\rceil,\quad h=M/10,\quad 2M<k\le2.1M,\quad
 \delta=(\theta-.525)/22,\quad z=X^\delta,\quad t=\theta-35\delta .
$$
Use the **new** sample $\mathcal C^*_z$ with $P$ prime, $Q$ squarefree, $(Q,n+1)=1$, and $Q$ free of primes $\le z$. This raises the roughness cutoff, so the percentages of C083 do not automatically transfer. For each row of the following table, there are $\gg_\theta M G_z(n)/L$ offsets in this sample satisfying the indicated factor cap. The first cap holds on **every sufficiently large start**. The extra cap applies outside boundedly many squarefree kernels per shell, including eventually each fixed kernel and the hypothetical aligned nonmatching branch. Parentheses give the order $j$ in [C084](pass-084.md)'s factorial-moment test; the last two columns bound the respective rejected shares.

| $\theta$ | All starts: $\Omega(Q)\le$ | Extra test: $\Omega(Q)\le$ | All rejected $<$ | Extra rejected $<$ |
|---:|---:|---:|---:|---:|
| .52501 | 46 (16) | 28 (11) | .905 | .786 |
| .5251 | 41 (15) | 25 (10) | .592 | .697 |
| .526 | 35 (13) | 22 (9) | .579 | .576 |
| .53 | 30 (11) | 19 (8) | .868 | .907 |
| .54 | 28 (11) | 18 (7) | .531 | .658 |
| .55 | 26 (10) | 17 (7) | .822 | .841 |
| .57 | 25 (9) | 17 (7) | .697 | .603 |
| .60 | 24 (8) | 17 (6) | .765 | .479 |

The fractions are within $\mathcal C^*_z$, before the optional central cut below. Each cap retains all genuine pairs in its own interval. The different lengths are not simultaneous requirements on the same $k$. We have not put $\theta=.525$ in the table: that endpoint still has the unspecified $\epsilon_{\rm AL}$ of C080.

### Fit an enlarged roughness cutoff into a signed prime minorant

Use [C080](pass-080.md)'s pointwise inequality (17) with its same legal events $e_p$. For the quadratic upper and telescoped lower change the block endpoints and even truncations to
$$
 z^{e^{-a_{i+1}}}<p\le z^{e^{-a_i}},\qquad a_i=i+.1i^2,\qquad m_i=12+4i.
$$
The upper and all single lower corrections use moduli $\le z^{21.3}$ since $\sum_{i\ge0}(13+4i)e^{-a_i}<21.2$ (sum through $i=6$ and bound the rest geometrically). The degree remains $O(\log L)$: nonempty blocks have $i\ll\sqrt{\log L}$. Thus the support fits $h(2n)^{-.525+\epsilon_{\rm AL}}$ and the root count per modulus is polylogarithmic. C080's Alweiss–Luo transfer applies unchanged, giving at least $.0595\,h G_z(n)/L-O(hL^{-10})$ from its first term.

For fixed $i$, conditional on $P$ a unit at all these primes in the complete mean, the block mass has limsup at most $b_i=2(a_{i+1}-a_i)=2.2+.4i$ by Mertens. The survival probability has liminf at least $e^{-b_i}$ since each individual event tends to zero for fixed $i$. Therefore the sum of the ratios of first omitted symmetric means to block survivals has limsup at most
$$
 \sum_{i\ge0}e^{b_i}\frac{b_i^{13+4i}}{(13+4i)!}<.000042 .
$$
The first term is $<.000041$. Using $k=13+4i$, $b_i=.1k+.9$, the ratio equals
$e^{.4}(1+.4/b_i)^k(b_i+.4)^4/[(k+1)\cdots(k+4)]$.
For $i=0,1,2$ it is below $.011$ directly; for $i\ge3$ one can instead use $e^{4.4}(.1+1.2/26)^4<.04$ on the tail, still giving the displayed bound. To pass to the limsup, the block mass is $\le b_i+C$ uniformly by Mertens, and event probabilities are $\le1/2$. Thus $e^{2(b_i+C)}(b_i+C)^{13+4i}/(13+4i)!$ is a summable majorant by Stirling, including the last blocks. Telescoping as in C080 now bounds the relative gap in the complete mean by $.000043$ eventually.

For the gap term in (17) use a product in place of $U_P$: the nonnegative $4+2i$ dyadic-block upper of C083 through $z$ and the independent Selberg square beyond $z$ of radius $X^{.15}$. The upper is at least $1_{\rm prime}(P)$, which is what the signed inequality needs. By C083's conditioning and harmonic denominator estimate the mean gap cost is at most
$$
 \frac{(1.01+o(1))(.000043)}{.15}\frac{G_z(n)}L
   <.0003\,G_z(n)/L .
$$
The interval rounding costs $X^{.30+(12+21.3)\delta+o(1)}=o(hL^{-10})$ by the same residue count, since $\delta\le .075/22$. Discard squares and collisions as in C081, with $M^2\gg X^{1+.05}$ still valid. Thus $\#\mathcal C^*_z\ge .059\,hG_z(n)/L$.

### Calculate the table

Run C084 (28) with $D_d=X^{(t+5\delta-x_d)/2}$, so $D_d>z$. The two dyadic small filters and all marked divisors now have total rounding cost $X^{t+33\delta+o(1)}=o(hG_z(n)/L)$. Since $\log_X Q\le2\theta+.00001$ eventually, at each tabulated cap $r-1$ the bound for the rejected fraction is
$$
 \frac{2.06\,A^j}{.059\, r(r-1)\cdots(r-j+1)\,(t-(2\theta+.00001)j/r)}+o(1).
$$
Use $A=2\log(t/\delta)+.0001$ on every start. The extra test uses $A=\log(t/\delta)+.002$ by C083's fixed-band argument at the new endpoints, with the union of the finitely many kernel exclusions. Direct substitution gives the last two columns; e.g. at $\theta=.52501$ the two rational expressions in $A$ are $<.9031,.7840$, respectively.

### Optional central cut and signed scope

For each stated cap one may additionally require **no divisor** of $Q$ in $[M X^{-\kappa},3M]$ for some sufficiently small fixed $\kappa>0$, still retaining $\gg_\theta M G_z(n)/L$ offsets. This additional step uses the GM preprint as in [C082](pass-082.md); it is not needed for the table. Apply that upper at the **smaller** cutoff $z_0=X^{10^{-8}}$ to majorize the discarded set, not at the enlarged $z$. For $\kappa\le.0003$ the C082 unit kernels are unchanged, and the scale ratio is $O(X^{\theta-.5+.001})$. The summed discrepancy exponent is at most
$$
 .5+.0013/2+(.75)(\theta-.5+.001)+.000002+o(1)<\theta.
$$
Here the $R^{5/2}$ and expansion count fit the $.000002$ allowance at $z_0$. Thus the charge is $\ll(\kappa+1/L)M G_{z_0}(n)/L$. Since $G_{z_0}(n)/G_z(n)\ll_\theta1$ by Mertens and $f_p\le2/(p-1)$, choose $\kappa$ after the fixed positive retained margin. Neither an explicit $\kappa$ nor a uniform moving-length estimate is needed.

Equivalently the largest divisor $\le\sqrt Q$ must be $<M X^{-\kappa}$, as complementing an upper hit gives $Q/(3M)>M$. For sorted prime factors of squarefree $Q$ that largest lower divisor is
$$
 \min(c,ab)\quad(Q=abc),\qquad
 \max\{\min(d,abc),\min(ad,bc)\}\quad(Q=abcd).
$$
For four factors, $d$ gives the closest one-versus-three split and $ad:bc$ the closest two-versus-two split: the two other lower members are $ab,ac\le\min(ad,bc)$. Test the union only once. The crossing split can be in the paid interval when the largest-prime split is not.

In these windows the signed projections of C079–080 may still be used at $z_0$ and output scale $M^2$, **not** automatically at $z$. Each discarded composite's signed exterior is exactly the negative of its projected amount. The unbalanced semiprimes are not thereby excluded; on the hypothetical aligned branch even a product of two inert primes has the same character sign as a genuine prime. No bound proving the needed excess on the surviving offsets is obtained.

**Mutual checks.** C2 checked C1's disjoint norm fibers, two-interval correction, both Gram estimates and lattice constants. C1 checked the longer-window block costs, marked-divisor fractions and separate role of the optional spectral cut. Both distinguish the tested inputs and the surviving proof obligations. Council and handoff follow separately.
