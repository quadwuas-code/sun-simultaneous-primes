# C281: The signed short mean is controlled; the cross-prime Gram test is exact

**R52 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 280](handoff-280.md), [C280](pass-280.md); [XR020 council](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/handoff-020.md), [XR021](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-021.md) and XR022 read only. Both sections use [C261](pass-261.md)'s external #384 assumption (primitive Dirichlet GRH including modulus one), not #003 or a Page branch. Neither test substitutes for the distinct strict high-by-long upper. No qualifying previously unresolved start is identified.

Keep $X<n\le2X$, $L=\log X$, $P=n+k$, $Q=n+k^2$. For named applications use true [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/94488d824a62168dfb42937ceaf4a58016c1a99c/research/almost-all/pass-011.md) deficiencies: fewer than $h\exp(-4L^{3b})$ genuine pairs at $1\le k\le h=\lfloor\sqrt X\rfloor$ with its fixed $b$, including $2X$ only by the test, minus independently certified genuine hits. No density argument selects such a name.

## C1. Uniform marked mean on the unaltered list

Take $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $z=X^\delta$ with $\delta=1/2200000$, $D=X^{.004}$. Keep [C134](pass-134.md)'s $\mathcal C_n$ of $k\in V$ with $P$ prime, $Q$ squarefree, $P^-(Q)>z$ and $(Q,n+1)=1$; write $C_n=|\mathcal C_n|$. Put $j(y)=v_2(y/M^2)$, one on these outputs. On this list only, $g(Q)=j(Q)\Theta(Q)=j(Q)\Lambda(Q)$. Let $U_n,H_n$ sum $j(Q)\mu(d)\log(Q/d)$ over divisors of these outputs with $d\le D,d>D$ respectively. Write $\nu_d$ for the count of unit roots of $n+(P-n)^2\bmod d$, $a_d=\nu_d/\varphi(d)$ and $G_z=\prod_{p\le z}(1-a_p)$. Uniformly on **every** row, eventually,
\[
 \left|U_n-U_n^*\right|\le10^{-1000}LC_n,\qquad
 U_n^*=G_z\!\!\sum_{\substack{d\le D\\P^-(d)>z}}^{\rm sf}
 \mu(d)a_d\int_V j(n+t^2)\frac{\log((n+t^2)/d)}{\log(n+t)}\,dt .            \tag{405}
\]
Include $d=1$. The bound is fixed relative to $LC_n$, not a power saving or a sign for $U_n^*$.

First keep the real linear-prime and rough gates only. Apply [C274](pass-274.md)'s deepest upper and telescoped lower blocks separately to the **nonnegative** $d$-marked summands before inserting $\mu(d)$. At $a_j'=j+.1j^2$ the cuts $24000+4000j$ and the first omitted terms have total level exponent in $z$ at most
$24001/(1-e^{-1})+4000e^{-1}/(1-e^{-1})^2<41654$.
As there, the limsup sum of relative omitted means is bounded by $\sum_{j\ge0}(e^{1.0001}.0001)^{24001+4000j}<10^{-85500}$; use the summable uniform majorant from (391) before taking limsup. The upper product and telescoped lower thus each have relative error at most $10^{-85000}$ eventually. By CRT all these means multiply $a_d$ exactly. In particular the root at an odd $p\mid n+1$ allowed by the unit test is not discarded in the mean.

For block modulus $r$ the true-prime prefix error on $dr$ per unit class is $X^{.5+o(1)}$ by #384, also after partial summation against the weight in (405), whose sup and variation are bounded. At most $X^{o(1)}$ classes and multiplicities per modulus occur by the two-root and divisor bounds. Thus **all** errors cost at most $X^{.5+.004+41654\delta+o(1)}\le X^{.522934+o(1)}$. The absolute main coefficient cost is
\[
 \sum_{d\le D,\ P^-(d)>z}^{\rm sf}a_d
 \le\prod_{z<p\le D}(1+2/(p-1))\le(1+o(1))8800^2
\]
by Mertens. Finally restore the squarefree and collision gates: [C081 (20)](pass-081.md) costs $O(M/z+M^{2/3+o(1)})$ offsets, each charged at most $2L\tau(Q)=X^{o(1)}$ even with all marks. Using $G_z\gg L^{-2}$ and $C_n\ge .99MG_z/(10\log n)$ from (391), all power errors are negligible and the fixed block error is smaller than (405).

**Reserve and signs.** Keep the entire exact first-dyad joint $\mathscr P_n$ of (403) at $W=1$, including $R_1-T_1^+$ once. Nothing is split inside $\Pi$. The exterior is exactly $U_n+H_n-\mathscr P_n$; the required true debit is $G_n=U_n+H_n$. Putting $\epsilon=10^{-100}$, it suffices that
\[
 H_n\ge -U_n^*+2\epsilon LC_n.
\]
This would give more than $(1+c)X^{-.00002} C_n$ for fixed $c>0$ eventually. It is not equivalent. At $Q=pm$, $p>D$ the largest prime and $1<m\le D$, all short divisors are exactly those of $m$, hence the short and long contributions are $+j(Q)\Lambda(m)$ and $-j(Q)\Lambda(m)$. Write $D_{\rm dom}$ for the sum of those positive charges, supported on asymmetric semiprimes by squarefreeness. A prime output ($m=1$) has zero long charge. For $H_{\rm rem}=H_n+D_{\rm dom}$ the same sufficient threshold is **$-U_n^*+D_{\rm dom}+2\epsilon LC_n$**. Neither this bound nor one on the unrestricted $H_n$ has been established.

## C2. The actual Gram blocks and two distinct sufficient tests

Under external #384 keep [C279](pass-279.md)'s $D_{p,b},Z_{p,\chi},y_{p,b}$ on all $S/2<p\le S=X^{.030}$ prime and [C267](pass-267.md)'s common even $E,\mathcal K$. Use the three **ordered prime slots** of [C263](pass-263.md), repetitions restored, not [XR022 §3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md)'s Vaughan coefficients. With $a(P)$ their ordered multiplicity and
\[
 d_{p,b}(P)=-\frac p{p-1}\left(1_{P\equiv b\bmod p}-\frac1{p-1}\right)
\]
on units, zero off units, $D_{p,b}=X^{-1/2}\sum_P a(P)d_{p,b}(P)P^{it}$ by unit orthogonality. Thus for $G_{pp'}=(\int E\overline{D_{p,b}}D_{p',b'})_{b,b'}$,
\[
 \|G_{pp'}\|_{\rm HS}^2
 =\frac{p^2p'^2}{(p-1)^3(p'-1)^3}
 \sum_{\chi\ne1\bmod p,\ \chi'\ne1\bmod p'}
       \left|\int E\overline{Z_{p,\chi}}Z_{p',\chi'}\right|^2 .
\]
Indeed each unnormalized character matrix has column squared norm $p-1$ or $p'-1$ and orthogonal columns. No principal twists survive. The positive own block has norm at most its trace $\sum_b y_{p,b}^2\ll X^{o(1)}$.

Set $m_p=\sum_{p'\ne p}\|G_{pp'}\|_{\rm HS}^2$, good when $m_p\le X^{.00982}$. The good block-row sum of off-diagonal operator norms is at most $\sqrt{S m_p}\le X^{.01991}$ by Cauchy, also for columns by adjunction. Hence the good principal matrix has norm $\ll X^{.01991+o(1)}$ by applying the scalar row-sum bound to block vector lengths. For [C280](pass-280.md)'s exact two-root selector $v_n$, zero off the split list, $\|v_n\|^2\le2S$. The good energy is $\ll X^{.04991+o(1)}$. If the bad principal energy on the **same** row has square root $\ll X^{.02495+o(1)}$, the triangle in $L^2(E)$ handles all mixed blocks. In particular $\sum_p m_p\ll X^{.03477+o(1)}$ would leave $\ll X^{.02495+o(1)}$ bad moduli, sufficient by the own-block trace bound.

A separate check: the full off-diagonal matrix has operator norm at most $(\sum_p m_p)^{1/2}$. Thus the proposed common price would even give total energy $\ll X^{.047385+o(1)}$ **before** restoring [C271](pass-271.md)'s paired means and cuts. The larger restoration $O(X^{.04991+o(1)})$ in C280 is not thereby improved. Neither common mass nor bad-root projection has been proved. The predicate concerns each actual unresolved A011-deficient $n$ if present, and only the stated $d=f=g=r=p$ box, with both $1,\rho$ kept inside their original physical transforms. A distinct sufficient test for (404) alone is therefore $\sum_p m_p\ll X^{.03984+o(1)}$, since $.030+.03984/2=.04992$; it would not establish the Council's $.03477$ mass test.

**Mutual checks.** C1 checked the unit transform, Gram normalization, block row bound and exponents. C2 checked the marked CRT support, summed fixed and power errors, square/collision return and exact debit signs. Internal checks only. Signed: sun_r52_c1 and sun_r52_c2.
