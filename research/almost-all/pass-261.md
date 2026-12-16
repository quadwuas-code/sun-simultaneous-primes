# A261: Actual large-kernel rows for the sharp test and a finite native mark screen

**R50 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [Council 260](handoff-260.md), [A260](pass-260.md). We separate the two physical supports. The short test has many actual eligible arithmetic and linear-good rows, even in ordinary shells, before imposing any shortage. A finite direct screen rejects the native sufficient condition on every start it checks. Neither produces a new prescribed witness.

## A1. Nonvacuity of the large-kernel and primitive-short guards, not of a true shortage

Take integer $X<n\le2X$, $L=\log X$, $T=L/(\log L)^2$, $R=e^T$, $D=D_+=X^{.00001}$. Keep [A258](pass-258.md)'s true carrier, $H_s=\lfloor\sqrt X\rfloor$, $V_s=(H_s/2,H_s]$, $W$, and $v\Theta$. Let $\Pi_{R;D}$ use weight **one** on the same smooth $D/X$-wide centers through $R$ and zero elsewhere. For each actual row the signed decompositions obey the exact identity
$$
 1-\Pi_{\lambda,R;D}=(1-\Pi_{R;D})+(\Pi_{R;D}-\Pi_{\lambda,R;D}).
$$
The last term has weights $1-\lambda_R(q)$ on those very centers. The desired first term is not the full $D$-denominator exterior, nor [XR021 §4](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-021.md)'s raw defect. Positivity of the weighted projection alone cannot sign this first term.

Fix any sufficiently small constant $\epsilon>0$, and put $U=R^\epsilon/10$. Take **squarefree** $U<m\le2U$ and $n=mr^2$ with $r$ positive. There are $\gg U$ such $m$ by Möbius inversion (the squarefree count to $y$ is $y/\zeta(2)+O(\sqrt y)$). Their imaginary quadratic primitive conductors $q_m$ are $m$ or $4m$, all distinct, and
$$
 \exp(L^{.90})<m\le q_m\le 8U<R^\epsilon
$$
eventually. Requiring the lower bound on **$m$ itself** removes the possible factor-four overlap with [A257](pass-257.md). Each such kernel contributes $\asymp\sqrt{X/U}$ distinct starts, and the kernels are disjoint by unique squarefree decomposition.

Omit a kernel when $L(s,\chi_m)$ has a zero with $\Re s>1-T^{-1/2}$ and $|\Im s|\le\exp(2\sqrt T)$. In [Thorner–Zaman (1.2), Theorem 1.2](https://arxiv.org/pdf/2208.11123#page=2), take $Q=R^\epsilon$ and $\sigma=1-T^{-1/2}\ge39/40$. This $Q$ exceeds the height eventually. There are at most
$$
 10^{88}(10^{421} Q^{99})^{1/\sqrt T}=\exp(O_\epsilon(\sqrt T))=o(U)
$$
excluded labels, using the count with multiplicities, including the real possibility. This strip is on the **kernel** character.

For the separate A258 primitive-short test integrate over $V_s$ the sum of $|Z_\xi(n,t)|^2$ for all primitive conductors through $R$; require the average $\le X^{-.00004}$. Even [C074 (23)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4524ec239ff1c8d74f5083b4b7b3b2d07b4b62a0/research/factor-geometry/pass-074.md)'s weaker individual-character bound suffices here. Indeed the continuous integral over $X<y\le3X$ for one discarded wave sum squared is $\ll X^{1-.0000448+o(1)}$: integrating the two powers gives the factor $X^{1-a_\rho-a_{\rho'}}/(1+|\gamma-\gamma'|)$, and the unit-height count and $2ab\le a^2+b^2$ lose only logarithms. There are $O(R^2)=X^{o(1)}$ characters. At fixed $m$ the intervals $n+V_s$ are disjoint since consecutive starts differ by $m(2r+1)>2\sqrt{mX}$. Division by $|V_s|X^{-.00004}$ therefore omits at most $X^{.4999952+o(1)}$ starts per kernel, still that many in total up to the $o(1)$ in the exponent. This leaves $\gg\sqrt{XU}$ actual rows meeting both tests.

Finally the absence of A258's **output** exceptional wave holds on infinitely many dyadic shells. Otherwise on every large $X=2^j$ there is a primitive real zero at conductor $\le R(X)$ with distance $<1/(50 T(X))$. Consecutive such zeros must coincide: lift both characters to modulus $400001[q_j,q_{j+1}]$, whose log is $\le (2+o(1))T(X)$, and apply the single-simple-zero region [Benli–Goel–Twiss–Zaman (1.2)](https://arxiv.org/pdf/2410.06082v3#page=1). The lifted Euler factors do not vanish there, and distinct primitive characters lift distinctly. This would force the same fixed real zero arbitrarily near one, impossible. The argument does not locate an ordinary shell effectively or say all shells are ordinary.

On that subsequence there are thus actual rows beyond A257 on which the ordinary sharp comparison can be tried. Nothing above identifies even one of them as [A011](pass-011.md)-deficient (fewer than $H_s e^{-4L^{3b}}$ genuine hits through $H_s$, tested directly also at $2X$). The sharp harmonic and radial comparisons remain separate tasks. No #003 or #384.

## A2. First screen of the literal composite budget

Use the [Council 260](handoff-260.md) test $I'_\eta$ **without** any relaxed cutoff, on the exact [C085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cd023138af90d2cabe5130dbecb1e6d5613d885/research/factor-geometry/pass-085.md) native sample: $P=n+k$ prime, $Q=n+k^2$ squarefree, $z$-rough and coprime to $n+1$, $2M<k\le2.1M$, $M=\lceil X^s\rceil$, $s=.52501$, $z=X^{1/2200000}$. Each composite on it has a least prime divisor $z<p\le\sqrt Q$. No such $p$ divides $n$: then $p\mid k$ and $p<P$ divides the prime $P$. Primes dividing $n+1$ are prohibited separately. At every remaining odd $p$ the local reduced fraction is exactly
$$
 g_p(n)=\frac{1+\chi_n(p)}{p-1},
$$
where $\chi_n$ denotes the primitive character of $\mathbb Q(\sqrt{-n})$: a root loses the linear unit condition only if $p\mid n(n+1)$. At 2 there is no legal quadratic mark. These are local fractions, not observed frequencies in the actual finite window. A union over marked roots can overcount composites and is only an upper.

Since $G_{X^{b_Q}}/G_z\ge1$ and $1/(s-v)\ge1/s$, a necessary condition even before pricing the central dyads is
$$
 \sum_{z<p\le X^{.51}}\frac{1+\chi_n(p)}p
 \le s I'_\eta(n)+O(L/z)<.000106+o(1),                    \tag{261.A2}
$$
for fixed $0<\eta<.01$, if $200 I'_\eta+C_*\eta<.04$ with $C_*\ge0$. Here $p\mid 2n(n+1)$ costs $O(L/z)$ asymptotically. In particular the character would have to be almost everywhere **inert** in harmonic mass over this full band. Even the much shorter band to $X^{.008}$ already gives ordinary mass $\log(.008\cdot2200000)>9.77$, up to $.001+o(1)$ off boundedly many squarefree kernels by [C083](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cd023138af90d2cabe5130dbecb1e6d5613d885/research/factor-geometry/pass-083.md)'s fixed-band argument applied at the present endpoints. No #384 input.

**Separate exact finite guard.** For $X=2^{20}$ enumerate all $1,048,576$ integers $X<n\le2X$. Here $M=1449$, $z<2$, both survival factors equal one and $M X^{-.01}>1261$. For odd primes $p\le113$, mark residues $-u^2\bmod p$ for $1\le u<p$, excluding $-1\bmod p$. For each $n$ take the first $p$ whose table contains $n\bmod p$. There were zero unmarked starts, and the largest first mark was $113$, attained only at $n=1761155$ (roots 17 and 96). Thus every row has $200 I'_\eta\ge400/(112s)>6.80$ for **all** the stated $\eta$, before the center. As a support check, trial division through the square root of each actual value and the gcd test at that last row leave native offsets $2916,2934,2946,3018$ of which just $2934$ is a true hit. This finite run verifies neither the asymptotic floor nor an unresolved case. It found no qualifying row. The marked-root upper constant, the entire central cost and any surviving exceptional profile need separate arguments.

**Mutual checks.** A2 checked A1's literal unassigned center, kernel count, primitive mean and ordinary-shell argument. A1 checked A2's reduced roots and independently replayed the full finite screen and candidate support. Internal only. Signed: sun_r50_a1 and sun_r50_a2.
