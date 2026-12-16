# C291: Project one real semiprime band and pay a one-sided near gap in the Gram expansion

**R53 Persistent. 55/100 (+0) for true same-offset primes at every start.** [Council 290](handoff-290.md), [C290](pass-290.md). Both sections assume external #384 (primitive Dirichlet GRH including conductor one), not #003. These are internal deductions, not a verification of that input. For $X<n\le 2X$ use [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/94488d824a62168dfb42937ceaf4a58016c1a99c/research/almost-all/pass-011.md)'s actual short deficiency as in [C281](pass-281.md), endpoint $2X$ only by the test, excluding independently certified hits. No unresolved name is exhibited or settled. The separate [XR020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md)–[XR022](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md) near Vaughan terms and strict two-window test are not being replaced.

## C1. Both true-prime prefix errors on the correct marked list

Keep [C281](pass-281.md)'s $L=\log X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $P=n+k$, $Q=n+k^2$, $z=X^\delta$, $\delta=1/2200000$, $j(Q)=v_2(Q/M^2)$ and $B_n^{\rm sh}=\delta e^\gamma LC_n$. Retain $D=X^{.004}$, $\epsilon=10^{-100}$ and only [C289](pass-289.md)'s $b=.0100$. For primes $q\in\mathcal I=(X^{.0100},X^{.011}]$ omitting $q\mid n+1$, take every $k\in V\cap\mathbb Z$ with $P$ prime and $q\mid Q$. Write $y=Q/q$, $Y_q=M^2/q$, $h_q(x)=j(qx)\log(qx)/\log x$ on the positive radial support, zero elsewhere, and $f_q=h_q\Theta$, where $\Theta$ is the prime-log weight.

On this **unfiltered** marked carrier the sum of $f_q(y)$ is the exact first semiprime loss in (420): $y>2X+1>q>z$ eventually, so if prime it makes $Q$ squarefree, rough, coprime to $n+1$ and counted once with $\theta_b=1$ by [C288](pass-288.md). A prime $q\mid n$ cannot occur because $P$ would be a nonunit. Write $K_n,E_n$ for the sums of $\Pi_q f_q$ and $(1-\Pi_q)f_q$ on precisely this carrier. A composite $y$ need not vanish from either sum separately. This split $K_n+E_n$ neither changes [C280 (403)](pass-280.md) at $W=1$ nor repeats its $R_1-T_1^+$.

Let $\mathcal D$ be the squarefree $z$-smooth $d\le z^4$ including one; use [C261](pass-261.md)'s even flat-top multiplier about all reduced numerators of these denominators at width $B_0/Y_q$, $B_0=X^{.000002}$. Disjointness holds per $q$ since $B_0 z^8=o(Y_q)$, not across marked pullbacks. With $a_p=\nu_p/(p-1)$ from (405) and $\lambda_p=(1-pa_p)/(p-1)$, uniformly on every row,
\[
 K_n=
 \left(\sum_{d\in\mathcal D}\prod_{p\mid d}\lambda_p\right)
 \sum_{q\in\mathcal I}a_q\int_V
       \frac{h_q((n+t^2)/q)}{\log(n+t)}\,dt
       +O(X^{.51101}).                                                   \tag{422}
\]

**Output.** Put $J_q=K_q*h_q$ with line kernel $K_q(u)=(B_0/Y_q)\widehat\omega(B_0u/Y_q)$. Every prime in the radial support exceeds $d$. The prime-log prefix on each unit class has error $\ll Y_q^{1/2}X^{o(1)}$ under #384 as in C261. The sup plus variation of $K_q(y-x)h_q(x)$ costs $O(B_0/Y_q)$: the scaled derivatives of the full log ratio are bounded. The complete numerator sum on units gives $\sum_{u\bmod d}^*c_d(y-u)=\mu(d)c_d(y)$ with absolute cost at most $d\tau(d)$ by divisor expansion. Thus
\[
 (\Pi_q f_q)(y)=J_q(y)\sum_{d\in\mathcal D}\frac{\mu(d)c_d(y)}{\varphi(d)}
 +O(Y_q^{-1/2}B_0z^8 X^{o(1)}).
\]
The kernel has integral one and all higher moments zero by flatness. Taylor to fixed order $8000$ gives $J_q(y)=h_q(y)+O(B_0^{-8000})$ as in [C256](pass-256.md). The absolute coefficient sum is at most $\tau(y)\prod_{p\le z}(1+1/(p-1))=X^{o(1)}$. There are $O(M)$ marked occurrences since each $Q$ has boundedly many such divisors $q$. Both errors fit (422); the Taylor return alone costs $X^{.50901+o(1)}$.

**Input.** For $p\mid d$, $p\mid y$ iff $p\mid Q$ since $q>z$. On linear units the local factor $(1-p1_{p\mid Q})/(p-1)$ has mean $\lambda_p$ and absolute **sum** at most $1+\nu_p\le3$. The mark modulo $q$ has mean $a_q$ and absolute sum at most two. CRT thus gives the stated product also at small and exceptional primes. On each unit class modulo $qd$ apply the real linear prime-log prefix and partial summation against $h_q((n+t^2)/q)/\log(n+t)$, of bounded variation, costing $X^{.5+o(1)}$. Summing with these absolute class weights costs at most $X^{.5+.011+4\delta+o(1)}$, proving (422).

The truncated signed coefficient and normalization still need checking against $.097 B_n^{\rm sh}$. Neither the exterior upper $.250 B_n^{\rm sh}$ nor the complementary 2–9 factor loss follows from the prefix bounds.

## C2. The signed four-product test and a single short left gap

Take [C290 (421)](pass-290.md) on the fixed ordered three-prime dyads, including repeated slots, $S=X^{.030}$ and all prime $S/2<p,q\le S$. Let $a(U)$ be the actual ordered multiplicity. Keep [C267](pass-267.md)'s $E,\mathcal K$ and [C281](pass-281.md)'s centered unit vectors $d_{p,b}$ and $D_{p,b}$. By [C282](pass-282.md) the square roots of (421) and the raw all-shift mass differ by $\ll X^{.01738+o(1)}$: this is where the paired means and the cut $X^{.01738}<|P'-P|\le X^{.5304}$ are exchanged, **before** splitting any products. All products are units. Summing two centered residue vectors over their common unit index gives
\[
 C_p(U,R)=\left(\frac p{p-1}\right)^2
             \left(1_{p\mid U-R}-\frac1{p-1}\right).
\]
Thus the raw mass with a left mask $B$ inserted in the expansion is
\[
 \mathfrak F(B)=X^{-2}\!\!\sum_{U,V,R,T}a(U)a(V)a(R)a(T)B(U,R)
    \mathcal K(\log(V/U))\overline{\mathcal K(\log(T/R))}
                       \sum_{p\ne q} C_p(U,R) C_q(V,T).
\]
Here $V$ in this sum is a product, not the physical offset interval. Only $\mathfrak F(1)$ is asserted to be the full squared mass.

**Sampling proof.** Write $f_{q,c}(u)=\int E(t)D_{q,c}(t)u^{-it}\,dt$ and $y_{q,c}^2=\int E|D_{q,c}|^2$. For integers $U\asymp X$ bound $|f(U)|^2$ by $2\int_U^{U+1}(|f(u)|^2+|f'(u)|^2)\,du$ by the fundamental theorem and Cauchy. Sum, put $v=\log u$ and apply Plancherel to $f(e^v)$ and its $v$-derivative. Since $E\ll M/X$ and $|t|\le X^{.4752}$ on its support,
\[
 \sum_{U\asymp X}|f_{q,c}(U)|^2
 \ll \int (X+t^2/X)|E(t)D_{q,c}(t)|^2\,dt\ll M y_{q,c}^2 .
\]
Contracting $V,T$ gives exactly $X^{-1}\sum_{q,c}^{*}\sum_{U,R}a(U)a(R)B(U,R) f_{q,c}(U)\overline{f_{q,c}(R)}\sum_{p\ne q}C_p(U,R)$.

**Even sparse far masks.** Let $|B|\le1$ with at most $K$ integer partners in each row and column. A nonzero $U-R$ has only $O(1)$ prime divisors in this dyad; the centered tails cost $\ll\sum_p 1/p\ll1$. Equality costs $O(S)$ once per row and column. Hence the contracted matrix including both multiplicities has absolute row and column sums $\ll(S+K)X^{o(1)}$. Apply $2|zw|\le |z|^2+|w|^2$ and [C279](pass-279.md)'s own-block trace $\sum_c^* y_{q,c}^2\ll X^{o(1)}$ to get
\[
 |\mathfrak F(B)|\ll (M/X)S(S+K)X^{o(1)}.
\]
In particular $B=1_{|U-R|\le X^{.47974}}$ costs $X^{.03475+o(1)}$ since $-.47499+.030+.47974=.03475$. This also pays a bounded number of translates of that gap, even away from zero, not a dense union or a simultaneous cut on $V,T$.

The literal **signed upper** $\mathfrak F(1_{|U-R|>X^{.47974}})\le X^{.03477+o(1)}$ remains open. So does the separate [C285 (412)](pass-285.md) same-root test on each actual unresolved row if present, with its unmodified $m_p$. Neither the Vaughan carrier of XR022 nor this matrix alone is [C263](pass-263.md)'s physical sum: there retain $P\in n+V$, $2/3!$, both $1,\rho$, same-prime terms and endpoint returns as in [C280](pass-280.md).

**Mutual checks.** C2 checked the carrier, complete numerator and CRT factors, prefix and smoothing errors in (422). C1 checked the conjugate kernel, sample and derivative weights, centered divisor sum and sparse-mask exponent. The two ledgers do not cross-pay. Signed: sun_r53_c1 and sun_r53_c2.
