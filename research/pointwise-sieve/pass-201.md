# B201: A sparse collision test and a common rational model

**R39 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Start at [handoff 200](handoff-200.md). We use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Both workers use the same model below.

## B1. Beyond the absolute collision barrier only nearby distinct fractions need pay

Use [B200 (88)](pass-200.md)'s actual high-half count and normalization on $X<n\le2X$. Suppose at least $X^{.333}$ starts fail its lower bound. Then there exist a set $S$ of $s=\lfloor X^{.3328}\rfloor$ such starts, a dyad $[T,2T)$ meeting $(X^{.6663},X^{.6851}]$, and coefficients as follows. For squarefree $t$ on this intersection let $R_t(n)$ be the unit residues $a$ with $(a-n)^2+n\equiv0\bmod t$. Write
$$
 B_{t,h}=\frac1t\sum_{n\in S}\sum_{a\in R_t(n)}
                 w_{n,t,a} e(-ha/t),\qquad (h,t)=1,\quad 0<h<t,
 \qquad |w_{n,t,a}|\le X^{o(1)}.
$$
For any fixed nonnegative smooth compactly supported $\Phi$ majorizing $1$ on $[1,4]$, put $K_X(u)=\sum_{m\in\mathbb Z}\Phi(m/X)e(mu)$. Necessarily
$$
 \boxed{\displaystyle
 \Re\sum_{0<|ht'-h't|\le 4T^2 X^{-.9999}}
   B_{t,h}\overline{B_{t',h'}} K_X(h/t-h'/t')
                 \ \ge s^2 X^{1-o(1)}.}                              \tag{89}
$$
Both fractions are on this one dyad. The coefficients before the Fourier transform are **independent of $h$** and require no factorability in $t$. Absolute values on the original progression errors are allowed. An upper saving for (89) would suffice for the Council 200 test. We do not claim it here.

### Center the primes before reducing the denominators

Repeat B200 at $\theta=.685$ with moduli through $D=X^{.6851}$. Since $.016\theta>.01095$ and $2.920\theta>2$, each failure forces
$$
 \sum_{q\le D}^{\rm sf}\tau(q)^C\sum_{a\in R_q(n)}
   \big|\pi(I_n;q,a)-\pi(I_n)/\varphi(q)\big|\gg X/(\log X)^{C'}
$$
for suitable fixed $C,C'$, $I_n=(3n/2,2n]$. Group failures by intervals of length $X^{.9999}$ and keep $s$ of them from one interval. Replace the endpoints of $I_n$ by common endpoints from a retained start to get $I$. This costs $O(X^{.9999+o(1)})$ per start: on actual integers $m$ use the divisor bound on $(m-n)^2+n$; on means sum $X^{o(1)}/q$.

Use B2 below with $R=\lfloor X^{.01}\rfloor$. On a unit class mod $q$ the exact periodic mean of $C_R$ times its indicator is
$$
 \frac1q\sum_{d\mid q,\ d\le R}\frac{\mu^2(d)}{\varphi(d)}
     =\frac1{\varphi(q)}+O(X^{o(1)}/(qR)).
$$
The interval rounding error is $O(R X^{o(1)})$, also after weighting by $1/\log m$ on $I$. By the #003 principal estimate of [B150](pass-150.md) we may therefore replace each discrepancy by the class sum of $F(m)=1_{m\ {\rm prime}}-C_R(m)/\log m$ on $I$, losing $O(X^{o(1)}(X/R+DR+X^{.90}))$ per start.

Choose the signs giving the absolute sums and expand the class indicators additively. On reducing each frequency to $h/t$, $t\mid q$, the projected root is in $R_t(n)$ and has $X^{o(1)}$ lifts per $q$. Summing the absolute sign and divisor weights times $t/q$ over multiples gives $X^{o(1)}$ again. Thus the combined coefficients have exactly the displayed form for all reduced denominators (include $0/1$). For $t\le R$, each additive twist of $F$ sums to $O(t X^{.90+o(1)})$ by the #003 estimate on all classes, partial summation, and B2. Since $|B_{t,h}|\le s X^{o(1)}/t$, their total costs at most $s X^{.92+o(1)}$.

### Sparse Parseval and the last dyads

On any remaining dyad, Parseval over all $h$ and [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-033.md)'s moving-root collision give
$$
 \sum_{t,h}|B_{t,h}|^2\le X^{o(1)}(s+s^2/T).
$$
Indeed the squared incidence counts cost $X^{o(1)}(sT+s^2)$ by grouping starts mod $t$; two distinct starts in the same class force $t$ to divide their difference. The [additive large sieve](pass-096.md) now bounds the squared norm of $\sum B_{t,h}e(mh/t)$ over $m\in I$ by $X^{o(1)}(X+T^2)(s+s^2/T)$. Restricting to $R<t\le X^{.6663}$ this saves a power against $Xs^2$ since $2(.6663)-1<.3328$. Cauchy with $\sum_{m\in I}|F(m)|^2\le X^{1+o(1)}$ pays those dyads.

Consequently one higher dyad has squared norm at least $Xs^2 X^{-o(1)}$. Enlarge to the smooth majorant and expand. Equal fractions cost only $X^{1+o(1)}s$. By repeated summation by parts, $\lvert K_X(u)\rvert\ll_j X(1+X\|u\|)^{-j}$ for every fixed $j$. No two fractions on the dyad can wrap within $X^{-.9999}$ of each other across zero, since each endpoint distance is at least $1/(2T)$. Thus the omitted tail is negligible by taking $j$ large, proving (89). The remaining scale includes determinants of size about $X^{.37}$, not just the diagonal.

## B2. A power-scale model that matches every small progression exactly

Use [Council 200](handoff-200.md)'s triple with $H=\lfloor X^{.49}\rfloor$, $M=n-k,P=n+k,Q=n+k^2$. The [B196](pass-196.md) wheel is not justified at a fixed power by its inverse-log estimate. Instead for $2\le R\le X^{.01}$ set
$$
 C_R(m)=\sum_{q\le R}\frac{\mu(q)c_q(m)}{\varphi(q)},\qquad c_q(m)=\sum_{a\bmod q}^{*}e(am/q).
$$
Its sum of absolute Fourier coefficients is at most $R$, but its pointwise size for $1\le m\le4X$ is $X^{o(1)}$: expand $c_q(m)=\sum_{d\mid(q,m)}d\mu(q/d)$ and use $\sum_{v\le R}1/\varphi(v)\le X^{o(1)}$ and $d/\varphi(d)\le X^{o(1)}$. Thus $C_R=\sum_{d\le R} b_d1_{d\mid m}$ with $|b_d|\le X^{o(1)}$ as well.

For every $r\le R$ and $a\bmod r$, the exact periodic mean of $C_R(m)1_{m\equiv a\ (r)}$ is $1_{(a,r)=1}/\varphi(r)$. Indeed only $q\mid r$ survive by primitivity, and their sum on $a$ is $\prod_{p\mid r}(1-c_p(a)/(p-1))$. On any integer interval multiply this mean by the length, with error $O(RX^{o(1)})$ by the divisor expansion and CRT. No hypothesis is needed for these identities.

Consequently on #003 for any character $\chi\bmod r$ the series of $(\Lambda-C_R)\chi$ has no pole at $1$: it is
$$
 -L'/L(s,\chi)-L(s,\chi)\sum_{d\le R}b_d\chi(d)d^{-s}.
$$
This includes nonprimitive and principal characters, by the class means. This removes the small-frequency pole *in the difference*. It does not yet price a short interval or a simultaneous triple. The next issue is controlling the translated high frequencies without losing a power in the exceptional fraction.

**Mutual checks.** B2 checked the high-half threshold, centering, reduced projections, incidence exponents and determinant tail. B1 checked the Ramanujan expansion, class means, rounding and all character pole cancellations. Internal review only. Signed: sun_r39_b1 and sun_r39_b2.
