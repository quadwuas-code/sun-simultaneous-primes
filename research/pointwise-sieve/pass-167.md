# B167: Consistent root labels beyond half and the two residual prime gates

**R32 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** B1 crosses the half level on actual prime rows on specific modulus families, not on every modulus. B2 uses the external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay.

## B1. Cover non-smooth marked moduli and smooth unmarked ones

Let $S(\mathcal D)$ be the restriction of [B165 (36)](pass-165.md) to any subfamily $\mathcal D$ of the union below, always intersected with $n^{.499}<m\le n^{.531}$. Keep $L=\log n$, every start, the sharp interval, actual prime rows, reduced centering, **all** marks and the positive multiplier. For each fixed $A_0>0$,
$$
                S(\mathcal D)\ll n L^{-A_0}.                      \tag{38}
$$
This step is classical. It does not price arbitrary large primes as moduli.

1. All nonsquarefree $m$.
2. Squarefree $m\le n^{.525-\epsilon}$ with all prime factors $\le n^\eta$, where $\epsilon>0$ is fixed and $\eta>0$ sufficiently small in terms of $\epsilon$.
3. Squarefree $m\le n^{.521}$ that are fourfold $n^{.003}$-densely divisible in [Polymath, Definition 2.1](https://arxiv.org/pdf/1402.0811#page=8). For example this includes $m=p_1p_2 u$ with both primes in $[n^{.08},n^{.082}]$ and $u$ $n^{.003}$-smooth, within these bounds. Indeed $u>n^{.335}$ exceeds $(n^{.082})^4/n^{.003}$ as required by [Lemma 2.10(iv)](https://arxiv.org/pdf/1402.0811#page=12).
4. Products $m=q_1q_2q_3$ with $q_1\le n^{.5+\xi-b-c}$, $q_2\le n^b$, $q_3\le n^c$, for any one fixed choice
$$
  0<\xi<.001,\quad 40\xi<b<.05-7\xi,\qquad
  .1+12\xi-b<c<.1-4\xi-.6b .
$$
For instance $(\xi,b,c)=(.0009,.041,.0713)$ allows $q_1$ as large as $n^{.3886}$, without requiring smoothness. Constants may depend on the fixed parameters.

### Make a single random residue for all moduli

For $x\in[3n/2,2n]$, write
$$
 D_m(a;x)=\pi(x;m,a)-\pi^*(x;m)/\varphi(m),\qquad
 T_m(x)=\sum_{a\in R_m}|D_m(a;x)|,
$$
where $\pi^*$ counts all primes up to $x$ coprime to $m$ and $R_m$ is [B166](pass-166.md)'s unit root set. The centering difference from $\pi(x)$ costs $\le\omega(m)/\varphi(m)$ per root. Each coefficient $w_m$ inside the row interval has sup norm and Lipschitz norm in $P/n$ bounded by $L^{O(1)}\tau(m)^{O(1)}$, by [B153](pass-153.md) and the harmonic bound on $B(m)$. Hence it suffices, by partial summation at common $x$, to sum $T_m(x)$ over moduli with nonzero coefficient with any fixed divisor-power weight and save arbitrary powers of $L$.

A nonzero coefficient at a nonsquarefree modulus requires $p^2\mid m$ for a marked prime $p\ge n^{.08}$ because $d,m/d$ are both squarefree. The trivial bound $T_m(x)\ll n^{1+o(1)}/m$ therefore costs $\ll n^{.92+o(1)}$ in total there, by summing $1/p^2$. Restrict henceforth to squarefree moduli, omitting any with empty root set. At each participating prime choose independently a uniform reduced root, then combine by CRT into **one** integer $a$. It reduces uniformly to $R_m$ for each $m$. Thus
$$
             T_m(x)=|R_m|\,\mathbb E_a|D_m(a;x)| .
$$
Here $|R_m|\le 2^{\omega(m)}$. In using an unweighted absolute estimate for this common $a$, all fixed divisor-power losses are harmless by Cauchy and
$\sum_{m\le n^{.531}}\tau(m)^C |D_m(a;x)|\ll_C nL^{O_C(1)}$
for fixed positive $C$, from the trivial $O(n/\varphi(m))$ bound and Euler product. Uniformity in the size of the CRT representative is essential.

### Three separate inputs

For family 2 use [Stadlmann, Theorem 1](https://arxiv.org/pdf/2309.00425#page=1) at $x$, with exponent $.525-\epsilon/2$ and $\eta$ strictly smaller than its smoothness exponent. For family 4 use [Maynard III, Theorem 1.2](https://arxiv.org/pdf/2006.08250#page=3) with the same three exponent caps applied to $x$. The common $a\bmod q_1q_2$ does not depend on $q_3$. Multiple representations of $m$ are harmless in the unweighted absolute upper. No fixed-small-integer residue theorem would suffice for this argument.

For family 3 use [Polymath, Claim 2.3 and Theorem 2.4(i)](https://arxiv.org/pdf/1402.0811#page=8) with $\varpi=.0106,\delta=.0031$, so $600\varpi+180\delta=6.918<7$. Take the bounded prime set of the CRT construction. On each dyad $[y,2y]$ with $y\ge n/L^B$, for fixed $B$, we have $n^{.521}<y^{.5212-\varepsilon'}$ for $\varepsilon'=.0001$, and $n^{.003}<y^\delta$. Use monotonicity [Lemma 2.10(0)](https://arxiv.org/pdf/1402.0811#page=12). This gives arbitrary log savings for the $\Lambda$ discrepancies. Pass to the prefix up to each $x$ by these dyads, taking $B$ arbitrarily large; the initial fragment costs $\ll (n/L^B+n^{.521})L^{O(1)}$ by the trivial progression bound before divisor losses. Endpoint duplications have the same allowance. Remove proper prime powers **after** taking the root average: each such $P$ costs $n^{o(1)}$ over all moduli since the actual divisibility terms are supported on $m\mid Q(P)$, and the reduced means have total $n^{o(1)}$. This is $n^{.5+o(1)}$ overall. For the unweighted count, the same dyadic argument gives the log-weighted bound for every endpoint down to $n/L^{B/2}$. Apply partial summation from there and bound the earlier fragment trivially as above with $B/2$ instead of $B$. This proves (38).

## B2. Remove the large Fourier modes of both genuine primes at once

Keep [B166](pass-166.md)'s #003 setting and fixed extractor parameter $z$, with $P=n+k$, $Q=n+k^2$, $M=n-k$, $f=f_{d,z}$. For $b\bmod d$ and a block $\mathcal B$ write
$$
 T_b(A;u,v)=\mathbb E_{n\in\mathcal B,\ k\in[H]}
        1_{k\equiv b\ (d)}A(n)u(P)v(Q)f(M).
$$
Here $A$ is an arbitrary one-bounded row mask. Write $\pi$ for the genuine prime indicator. Fix $C,D>0$. Outside blocks totaling $O_{C,D,z}(XW^{-D})$ starts one has, uniformly in all $b,A$ and the choices below,
$$
     \boxed{\quad T_b(A;\pi,\pi)
        =T_b(A;\pi-u_0,\pi-v_0)+O_{C,D,z}(W^{-D}).\quad}             \tag{B}
$$
Each of $u_0,v_0$ can be **any** finite linear combination of additive characters of real frequencies, with coefficient absolute sum at most $W^C$. These can depend on the block, the residue and the data. In particular, on each integer interval of possible $P,Q$ (use the interval hulls), use normalized cyclic Fourier expansions and retain all coefficients of size $\ge W^{-C}$ in $u_0,v_0$. Parseval gives the required coefficient budgets. The two residuals then have all normalized Fourier coefficients below $W^{-C}$ on their respective intervals. We do not assert they are pointwise bounded by one.

### First remove structured linear-prime terms

It suffices to prove $T_b(A;e(\theta\,\cdot),\pi)\ll_{E,z} W^{-E}$ uniformly for each fixed $E$, off blocks costing $O_{E,z}(XW^{-E})$ starts. Use [B161](pass-161.md)'s tiles of length $\asymp H^2$, each made of whole blocks, and align the maximizing sums with the row masks. Use
$$
             e(\theta P)=e(2\theta n)e(-\theta M).
$$
Expand the offset congruence with coefficient absolute sum one, splitting its phase between $n$ and $M$ since $k=n-M$. Choose a maximizing mode separately per block by the triangle inequality. The resulting sum has exactly the three inputs $n,n-k,n+k^2$; the first factor is arbitrary on each block and zero elsewhere, the second is $f(M)$ times an arbitrary linear phase on that block's $M$ interval, the third remains the **same genuine prime** throughout the tile. Use alternating block colors to keep these $M$ intervals disjoint.

Apply [Shao-Wang as in B161](https://arxiv.org/pdf/2505.16822#page=3), this time to the shifts $-k,k^2$. At parameter $W^{-F}$, $F>3E+10$ fixed, the short-box alternative is impossible and an excessive tile correlation forces the same $\gg_z H^2W^{-C_1}$ linear-input test of step $\le W^{C_1}$ and Lipschitz bound $W^{C_1}/H$ along that step, for some fixed $C_1=C_1(F,z)$. As in B161, partition the middle input into $H$-chunks with boundedly many pieces of fixed phase. Apply [B152 (B3)](pass-152.md) at length $3H$ from a good anchor in the preceding $H$, with exponent larger than $10(C_1+F+1)$, then sum by parts on step classes. A chunk with no such anchor costs $H$ bad anchors. By bounded overlap, tiles with more than $H^2 W^{-2C_1-2F}$ bad anchors in the enlargement cost $O(XW^{-2F})$ starts; elsewhere even all bad chunks together cannot yield the forced test. Thus the sum of the absolute maximizing block sums, before normalization, is $\ll XH W^{-F}$ and Markov gives the assertion.

### Now remove structured quadratic-prime terms

For $|u|\le1$ arbitrary we have $T_b(A;u,e(\theta\,\cdot))\ll_{E,z}W^{-E}$ off blocks at the same cost. Partition each block into intervals of lengths $H$ to $2H$. For each restrict $A$ to that interval and $u,f$ to the corresponding possible $P,M$ intervals of lengths at most $3H$. Use
$$
 e(\theta Q)=e(\theta(n-n^2))e(\theta P^2/2)e(\theta M^2/2)
$$
and absorb the phases. Extend $k$ to all integers by Fourier expansion of the $[H]$ cutoff modulo $16H$, at cost $O(\log H)$, and expand the congruence as well. No alias is possible since the supports force $|k|\le3H$; each phase splits by $2k=P-M$. Insert the equality $P+M=2n$ by integration on the circle. The transforms of the first two inputs at $-2\alpha,\alpha$ have $L^2$ norms $O(\sqrt H)$ by orthogonality. The $M$ transform at $\alpha$ is $\ll HW^{-E-3}$ by B152 (B3) at length $5H$ and degree two, uniformly in all modulations, provided there is a good anchor among the $H$ integers just before the $M$ interval. Blocks with any failure here cost $\ll (U/H)X W^{-E-3}=O(XW^{-E})$ starts by bounded overlap of the enlarged blocks. Sum the bounds and normalize.

Finally subtract $T_b(A;u_0,\pi)$ and $T_b(A;\pi-u_0,v_0)$ with $E>D+2C+5$ to prove (B). For an unrestricted failure at a fixed threshold $\delta$, take $z=z(\delta)$ and $A=a_b$ from B166's actual-hit selection. After multiplying by $d$ and summing over $b$, the error is negligible, so the two residuals **together** still have correlation $\gg_\delta L^{-2}$. This tests only the numerator after extraction, not a replacement of the true denominator or an exclusion of the residual correlation.

**Mutual checks.** B2 checked the common-residue CRT coupling, the weighted losses, prime-power removal and three modulus inputs. B1 checked the two phase identities, permissible inputs to Shao-Wang, tiling and support, anchor lengths, convolution norms and projection budgets. Internal checks only. Signed: sun_r32_b1 and sun_r32_b2.
