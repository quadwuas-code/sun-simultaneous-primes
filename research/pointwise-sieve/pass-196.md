# B196: Exceptional rows for the high test and two linear prime replacements

**R38 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [Handoff 195](handoff-195.md). B1 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. B2's step here is classical. Notation is separate.

## B1. Transfer the assigned test itself, outside a power-sized exception

For each dyadic $X<n\le2X$ there is a set $\mathcal E_X$ of $O(X^{.92})$ starts, independent of $\epsilon$, such that on #003
$$
 \boxed{\displaystyle\limsup_{\epsilon\downarrow0}\limsup_{X\to\infty}
    \sup_{X<n\le2X,\ n\notin\mathcal E_X}J_{.280}^+<.00315.} \tag{84}
$$
This concerns **actual** [B195 (83)](pass-195.md), not just its model. It is not the every-start assertion.

### One good set for all the prescribed moduli

For squarefree $q\le X^{.90}$ let $T_q(n)$ sum over unit roots $a\bmod q$ of $(a-n)^2+n=0\bmod q$ the maximum over $x\le4X$ of $|\pi(x;q,a)-\pi(x)/\varphi(q)|$. Outside $\mathcal E_X$ we have $\sum_q T_q(n)\le X^{.998}$. Root counts per $q,n$ are $X^{o(1)}$. For fixed $q,a$ there are likewise at most $X^{o(1)}$ classes of $n$, since the quadratic in $n$ is monic at each prime.

Expand by characters. Principal and induction corrections cost $X^{.90+o(1)}$ in total. Primitive conductors $f\le X^{.09}$ cost $X^{.99+o(1)}$ uniformly by [B150](pass-150.md)'s $X^{.90+o(1)}$ prime bound per nonprincipal character and $\sum_{q\le X^{.90},f\mid q}1/\varphi(q)\le X^{o(1)}/f$. For larger conductors use the [multiplicative large sieve](pass-017.md) on unweighted prime prefixes:
$$
 \sum_{f\asymp F}\sum_{\chi\bmod f}^*\max_{x\le4X}|\sum_{p\le x}\chi(p)|^2
   \ll X^{1+o(1)}(X+F^2).
$$
The maximum costs only logarithms by dyadic decomposition of prefixes and disjointness at each length. For character orthogonality over $a$ with varying maxima, first decompose into the **same dyadic intervals** and sum squares before maximizing. On $q\asymp U$ the resulting sum of squares over $q,a$ for these larger conductors is at most
$$
 X^{o(1)}\sum_{F\text{ dyadic}}(X^2/F+XF)\le X^{1.91+o(1)},
$$
by the $1/\varphi(q)$ factor and $O(U/F)$ multiples. Each $q,a$ occurs at most $X^{1+o(1)}/U$ times over starts. Cauchy within each start costs $U X^{o(1)}$; summing over dyads gives $X^{2.91+o(1)}$ for the squared large-conductor totals over starts. Markov gives the stated set.

### Remove the sharp split before transferring the retained part

Write $J_{.280}^+=\mathrm{Full}-\mathrm{Ret}-L_0$. Here Full is the entire first $Y(r)$ sum of [B188 (75)](pass-188.md); Ret is the entire second $Y(s)$ sum with B195's upper retention, including the empty middle subset. This is exact since no first failure meets a nonzero low second term. Full transfers to its model up to $o(1)$ in the iterated limits by [B182](pass-182.md)'s Bonferroni proof with the above good set replacing the half-level estimate: $.531+O(\sqrt\epsilon)<.90$ for small $\epsilon$. The low part transfers by B188. This leaves Ret, **now with every tiny subset grouped**, avoiding any cut inside $Z_h$.

At first-level success prescribe $h,m,w$ of B195. Sieve $Q$ through $n^b$ off these primes, $b=.00125$, retaining the sign choice made on $Z_h$. The prescribed exponent is at most $.531+.03+.280=.841$. Use B182's block orders $20+2j$ with one odd correction: $(40+6)b=.0575$ extra suffices, strictly within the exponent $.90$ since $(2X)^{.8985}<X^{.90}$ eventually. Apply to either sign. By [B150](pass-150.md)'s fixed-block limits and uniform factorial domination the limiting relative cost is less than $10^{-20}$ since $\sum_{j\ge0}2(\log2)^{21+2j}/(21+2j)!<10^{-21}$. The grouped progression errors vanish in $W_A$ units since for fixed $\epsilon$ the allocation and divisor powers cost $X^{o(1)}$ and $W_A\gg X/\log^3 X$.

Thus this main term is B195's Poisson expression at the first level: survival supplies $a/b=64$, prescribed exponents have reciprocal densities and the remaining middle points are unrestricted. A parity boundary at $Z_h=0$ presents no integration issue because the grouped weight vanishes there. The absolute comparison mass is at most $64(.246)$ by B195's grouped bound and the unrestricted positive middle exponential $a/b$.

At later successful levels prescribe also [B185](pass-185.md)'s witness extension. The exponent before sieving is at most $.5635+.280$, the extra cost at most $.0575/2$ for small $\epsilon$. Drop earlier failures after inserting the witness; sieve through $n^v$ off prescribed primes exactly as above. In both the physical upper on the absolute grouped contributions and the model, B195's tilted estimate applies with an extra factor at most $64$ for all middle lists. Explicitly an upper per population is
$$
 2\cdot64^2\cdot16\cdot4\cdot10^6\sum_{j>0}(b/b_j)^2 e^{-.03/b_j}<10^{-8}
$$
for $\epsilon<b/4$, including sieve slack. Ret therefore transfers within $10^{-7}$ in the iterated upper error. B195's model upper $<.00314$ proves (84). The surviving exceptional set may still contain infinitely many starts; neither the separate exterior nor all-start pairs are paid.

## B2. Remove both linear prime weights against an arbitrary quadratic input

Write $L=\log X$, $H=\lfloor X^{.49}\rfloor$, $P=n+k$, $M=n-k$, $Q=n+k^2$. The model in [MRSTT (1.1)](https://arxiv.org/pdf/2411.05770v2#page=2) is
$$
 W_z(m)=\prod_{p<z}\frac{1_{p\nmid m}}{1-1/p},
 \qquad z=\exp(L^{1/10}).
$$
For any fixed $B>0$ we have **classically**
$$
 \boxed{\displaystyle
 \sup_{|v|\le1}
 \sum_{X<n\le2X}\left|\sum_{k=1}^H
 [\Lambda(P)\Lambda(M)-W_z(P)W_z(M)]v(Q)\right|
                        \ll_B XH L^{-B}.}                              \tag{B}
$$
We can insert any single common progression and interval restriction on $k$ with the same bound. Thus one can keep the actual $\Lambda(Q)$, by absorbing an extra factor $O(L)$. The supremum is outside the row sum. Arbitrary $v$ chosen separately for each $n$ are **not** allowed.

**Fresh arithmetic input.** Apply [MRSTT, Theorem 1.1(ii), (1.4)](https://arxiv.org/pdf/2411.05770v2#page=4) at length $5H$ to a fixed degree-two circle test. For $F=\Lambda-W_z$, outside $O_D(XL^{-D})$ integer anchors $x\in[X,2X)$,
$$
 \sup_{\deg g\le2,\ I\subseteq(x,x+5H]\ \mathrm{interval}}
 \left|\sum_{m\in I} F(m)e(g(m))\right|\ll_D H L^{-D}
$$
for every prescribed fixed $D$. Indeed $5H$ lies between $X^{1/3+.05}$ and $X^{1-.05}$ eventually; the polynomial sequence is free in their supremum. Their real-anchor exception pays the integer count since the integer sets agree throughout each unit cell. No extension of their short-interval exponent to [B195](pass-195.md)'s much shorter scale is asserted.

**Both signs of the shift.** Tile the starts by intervals of length $H^2$ and discard $O(H^2)$ end starts so that all anchor searches stay inside the indicated range. Use one $F/(4L)$ at either linear slot, the other linear input $u$ and a row mask $A$ arbitrary one-bounded. In the notation $f_+,f_-$ for these two linear inputs set
$$
 D_0(x)=\mathbb E_{k\in[H]} A(x-k^2)f_+(x-k^2+k)f_-(x-k^2-k).
$$
Use [B186](pass-186.md)'s padded cyclic group of order $2\lceil100|J_Q|/2\rceil$ with zero extension from the tile and its input hulls; $J_Q$ is the output hull of length $\asymp H^2$. Then
$$
 \sum_{\mathcal T}|\mathcal T|\sup_{A,u}\|\widehat {D_0}\|_\infty
                      \ll_D X L^{-D}
$$
for every $D$. In fact use [B167](pass-167.md)'s identity $Q=n-n^2+(P^2+M^2)/2$ on each $H$-chunk. The $k$ cutoff costs $O(\log H)$ in Fourier mass. Insert $P+M=2n$ by integration; the unrestricted transforms cost $O(H)$ together by Cauchy. The distinguished transform at **either** input costs $O_D(H L^{-D-2})$ with one good anchor among the preceding $H$ integers of its input interval (length at most $2H$). Chunks without one cost $H$ bad anchors each, of bounded overlap. Sum the normalized chunk estimates, taking the anchor exponent $D+3$.

**Why the harmonic argument still applies.** If the sum of the corresponding tile suprema of $|\mathbb E_x D_0(x)v(x)|$ weighted by tile lengths were not negligible compared with $X$ (here negligible means every inverse power of $L$), discard tiles whose Fourier supremum exceeds the square root of its weighted mean. Some sequence of remaining tiles would have a pairing $\ge L^{-C}$ for fixed $C$ and negligible Fourier supremum. This is exactly the contradiction of [B194](pass-194.md), with its large/negligible parameter replaced by $L$: [B183](pass-183.md) and [B184 (B1)](pass-184.md) at modulus one on the dual against itself give a large fixed-order norm, while Parseval makes $U^2$ negligible. The least-order reduction [B186](pass-186.md), graph construction [B187](pass-187.md) to [B189](pass-189.md) and coupled polarizations [B190](pass-190.md) use only boundedness, this form of the dual, and fixed polynomial losses including powers of $\log H=O(L)$. They use neither the original extractor nor a preference for which linear slot supplied the Fourier estimate.

Restore the logarithmic sup bounds, telescope the two linear factors, and align each row by $A$. The discarded ends cost $O(H^3 L^2)$, negligible at this scale. A common interval and class split by $k=P-n$ with Fourier mass $O(\log H)$; if the modulated factor is the distinguished input, its extra linear phase is already covered in the chunk estimate. This proves (B), not yet a positive count: the remaining quadratic prime must still be counted with both wheels on the **same** offset.

**Mutual checks.** B2 checked the root multiplicities, maximal large-sieve exponents, high/low grouping, both modulus budgets, factorial and tilted costs. B1 checked MRSTT's model and maximal test, both linear signs, anchor counts and all scale losses in the harmonic transfer. Internal review only. Signed: sun_r38_b1 and sun_r38_b2.
