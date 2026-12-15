# C044: An oriented small level for the genuine switched triples

**55/100 (+0).** This pass concerns [C043](pass-043.md)'s integer triples restricted to $q_1\le Y^{.49}$. It pays an actual part of the signed test with the **correct root** $k\equiv-n\bmod q$, not just $Q\equiv n(n+1)\bmod q$. It uses the analytic inputs of [Grimmelt–Merikoski–Pandey–Pascadi (GMMP), arXiv:2610.41356v1](https://arxiv.org/pdf/2610.41356v1) and an extension of their argument detailed here; the extension is our argument, **not** a theorem quoted from the paper.

Write $T_q(n)$ for the number of $n/2<k\le n$ with $Q=k^2+n=q_1q_2q_3$ in increasing distinct primes, $n^{.20}\le q_1\le Y^{.49}$, $q_2>n^{.667}$, and $q\mid p=n+k$, with no primality condition on $p$. Take $\delta_0=10^{-7}$, $D=Y^{\delta_0}$. For any fixed $A,C>0$ our estimate is
$$
 \frac1Y\sum_{Y<n\le2Y}\sum_{q\le D}^{\flat}\tau(q)^C
 |T_q(n)-g_n(q)T_1(n)|\ll_{A,C}Y(\log Y)^{-A}. \tag{1}
$$
The flat symbol means squarefree. [C035](pass-035.md)'s multiplicative $g_n$ is zero on primes $s\mid 2n(n+1)$, and $1/(s-r_s(n))$ otherwise, where $r_s(n)$ counts roots of $k^2+n=0\bmod s$. The zero cases are exact: $Q$ is odd and prime to $q$, while $q\mid n+k$ implies $Q\equiv n(n+1)\bmod q$. It is enough to consider **odd** $q$ and shifts with $(q,n(n+1))=1$. Either moving threshold may instead be fixed at the corresponding power of $Y$.

### Model and conventions

Use the scales $X\asymp Y^2$, $H=2Y$, $R_0=X^{.00001}$ and $w_X(K)=f(K/X)/(2\sqrt K)$ of C043, with the usual zero extension. Smooth cutoff derivatives of every fixed order may grow by fixed log powers as in GMMP §2.1. Let $a$ be a unit class modulo $q$ and $G$ the complete quadratic Gauss sum as in C043. The oriented weights are
$$
 \sigma_{1;q,a}(K)= f(K/X)\,1_{\{K=k^2,\ k>0,\ k\equiv a\bmod q\}},\qquad
 \sigma_{0;q,a}(K)= w_X(K)\,1_{K\equiv a^2\bmod q}
    \sum_{\substack{u\le R_0\\(u,q)=1}}\sum_{\alpha\bmod u}^{*}
    \frac{G(\alpha,u)}{u}e_u(-\alpha K).
$$
Equivalently the model uses the reduced rational coefficients
$$
 A_{q,a}(\alpha,r)=\frac{1}{qr}\sum_{v\bmod r}e_r(\alpha(a+qv)^2),
 \qquad r=tu,\ t\mid q,\ (u,q)=1,\ u\le R_0.
$$
Indeed CRT gives a factor $e_t(\alpha_t a^2)$ on the $t$-side in local frequency coordinates; the $1/q$ times the sum of Ramanujan sums over $t\mid q$ is precisely the congruence indicator. For $s\mid q$, the frequency at a prime power $s^j\parallel r$, $j\ge2$, vanishes: shifting $v$ locally by $s^{j-2}$ multiplies the summand by a fixed nontrivial $s$-th root of unity since $s$ is odd, $s\parallel q$ and $a$ is a unit. Thus all nonzero coefficients at $r\le R_0$ are retained.

If comparing this cutoff with $r\le R_0$, the extra range $R_0<r\le qR_0$ is harmless. The shifted Gauss bound (GMMP Lemma 5.3) gives
$|A_{q,a}|\le\sqrt{2(q^2,r)/(q^2r)}\le\sqrt{2/r}$.
Against any shift-independent product coefficients of size $Y^{o(1)}$ supported on $Q\asymp Y^2$, freeze $w_X(Q-n)$ to $w_X(Q)$ at a cost $Y^{o(1)}(qR_0)^{3/2}$ per shift as in C043. The two additive large sieves in C043 then bound the extra range by $Y^{1+o(1)}R_0^{-1/2}$ in normalized shift $L^2$ for each $a$, since $(qR_0)^2\ll Y$. A varying choice of $a$ costs at most $\sqrt q$ here. The saving survives summation over $q\le D$.

## C1. Type II with an oriented root

Here $\prec\!\prec$ allows $X^{o(1)}$ losses. Use GMMP Proposition 2.4 with $\eta=.001$, $H=X^{1/2-\nu}$ as above, $MN=X$, $X^{\nu+\eta}<N<X^{1/4-\nu/2-\eta}$. Keep the same divisor-bounded coefficients with the shorter one supported on squarefree integers and arbitrary bounded shift weights $\gamma_h$. We claim that for each **fixed choice on this sum** of $q\le D$ and unit $a\bmod q$, the proposition's bound with $\sigma_{1;q,a}-\sigma_{0;q,a}$ is still $\prec\!\prec H\sqrt X R_0^{-1/4}$ uniformly. Below we use their notation, in which $h$ is our shift $n$ and $d$ is an auxiliary conductor, not the orientation modulus $q$.

1. **Initial norms and first two Cauchy steps.** In Lemma 7.8 the purely quadratic representation count $Q_{1,1}$ only decreases. The oriented model satisfies $|\sigma_{0;q,a}(K)|\prec\!\prec R_0/\sqrt X$: use the same Ramanujan expansion over $u$ coprime to $q$, bounding the sum by $R_0\sum_{j\le R_0}(j,K)^{1/2}/j\prec\!\prec R_0$ before the smooth factor. Thus the mixed and model upper bounds in both norms hold without change. In §§8.1–8.5 the diagonal and pseudo-diagonal bounds use these majorants and square counts. With $a$ fixed the representation function still depends on the shifts only via $n_1h_2-n_2h_1$ and $\kappa\bmod n_0$ as in (7.1); all selection of $h\bmod q$ when needed can be absorbed into $\gamma_h$. Consequently the second Cauchy step and large-conductor estimate are unchanged.

2. **Poisson zero modes.** In Lemma 7.1 split actual roots modulo $qdn_0$ in the class $a\bmod q$ and model variables at each retained denominator $r$ modulo $dn_0r$. With the paper's common factor $(dn_0)^{-2}$, divide each actual complete sum by $q$ and each model complete sum by $r$. For $M'=dn_0$ the expansion of
$$
 \frac1q\#\{x\bmod qM':x\equiv a\bmod q,\ x^2\equiv y\bmod M'\}
$$
has coefficients $A_{q,a}(\alpha,r)$ at reduced frequencies $r\mid M'$ by orthogonality. For the model the lifts of $y$ make the same frequencies survive exactly when retained. The second unconstrained variable in (7.4) reduces to $M'=d$ with the usual factor $n_0$. Thus both differences in (7.4) are supported at omitted frequencies $r>R_0$, and the second is zero if $d\le R_0$. Lemma 7.3's count of admissible $\alpha$ is unchanged and its coefficient bound follows from $|A_{q,a}|\le\sqrt{2/r}$. This proves Lemma 7.4's bound and keeps the zero-mode estimate in (8.7).

3. **Other Poisson modes.** For $N'=N/n_0$, $U=HN'$, and GMMP's phase scale $T=1+|\xi|$, §8.6 gives $Td\ll X^{\eta/16}N'$. In Lemma 7.1 replace the largest model denominator by $qR_0$ and physical actual frequencies by $t_i/(qdn_0)$. For $0<\epsilon<\eta/1000$ the bounds
$$
 X^\epsilon TdNqR_0=o(U),\qquad X^\epsilon qdn_0=o(\sqrt X)
$$
hold by the Type II range. Integration by parts therefore still kills the mixed and model nonzero modes: in a mixed integral use the difference variable to kill nonzero model frequencies, then the remaining smooth root integral at zero model frequency as in Lemma 7.1. For the purely quadratic term each right-hand side in the dual region $\mathcal T^*$ gains a factor $q$. The oscillatory integral bound in Lemma 7.2 is uniform in physical frequencies.

   For Lemma 7.5 insert $1_{x\equiv a\bmod q}$ by additive orthogonality in $j\bmod q$ in each root sum. The lifts modulo $qdn_0$ vanish unless $q\mid t_i+jdn_0$, in which case they contribute $q$ times the old sum at the integer linear frequency $(t_i+jdn_0)/q$, up to a constant phase. Averaging in $j$ and including the $1/q$ period normalization recovers the lemma's bound without a coprimality assumption between $q$ and $dn_0$.

   In (8.8) replace the dual difference bound $M_*$ by $q^2M_*$, where $M_*=X^{2\epsilon}T^2d^2n_0N/H$. We have
$$
 q^2M_*/N'\ll q^2X^{2\epsilon+\eta/8}N^2/H=o(1).
$$
The same empty-range argument below one and Lemma 7.6 otherwise give $|\mathcal T^*|^2\prec\!\prec q^2 M_*$. Thus the dual contribution in §8.6 is
$$
 \prec\!\prec q^2 X^{2\epsilon+\eta/16} HN^4/n_0^3
 \ll N^2H^2/(n_0^3 R_0)
$$
since $N^2/H<X^{-2\eta}$ and $q\le X^{\eta/1000}$. This completes the modifications to their proof.

For the present slice apply this to $q_1$ and $q_2q_3$ exactly as in C043. Use signs on each $h\equiv-a\bmod q$ separately. Summing over classes and $q\le D$ with divisor weights costs at most $Y^{2\delta_0+o(1)}$, absorbed by $R_0^{-1/4}\asymp Y^{-.000005}$. Thus the actual oriented rows can be replaced in shift mean absolute error by the model, to arbitrary log precision after any fixed polylogarithmic number of these pieces.

## C2. Recover the true conditional local factor through the whole small level

On one product piece let $c_Q=w_X(Q)$ times its prime-product multiplicity, with prime cuts fixed within a cell. The freezing $w_X(Q-n)\mapsto w_X(Q)$ costs only a power-small error relative to $Y$, summed over $q$, as above. We need evaluate
$$
 \sum_Q c_Q\,1_{Q\equiv n(n+1)\bmod q}
 \sum_{\substack{u\le R_0\\(u,q)=1}}\sum_{\alpha\bmod u}^{*}
 \frac{G(\alpha,u)}u e_u(\alpha(n-Q))
$$
on the allowed shifts. All $Q$ here are units modulo $qu$. The proof also works on C043's upper-slice **prime** boxes whenever the separation is between $q_1$ and the remaining product, after recombining inclusion-exclusion.

Expand the congruence via characters $\chi\bmod q$, coefficient $\overline{\chi}(n(n+1))/\varphi(q)$, and $e_u(-\alpha Q)$ via characters $\psi\bmod u$. For a character of conductor $s\mid u$ the latter coefficient has magnitude at most $\sqrt{s}/\varphi(u)$: its numerator is a Gauss sum against a unit frequency. Indeed inclusion-exclusion over the primes of $u$ absent from $s$ forces the quotient $u/s$ to be squarefree and coprime to $s$ for nonvanishing, and then one primitive Gauss sum remains up to sign and unit factors. For fixed $\chi,\psi,u$ the normalized shift $L^2$ norm after summing $\alpha$ costs at most
$$
 \frac{\sqrt{2s}}{\sqrt{u\varphi(u)}}\,
 \frac1{\varphi(q)}\left|\sum_Q c_Q(\chi\psi)(Q)\right|.
$$
Indeed take off the bounded multiplier and shift restriction, then use orthogonality over complete periods of length $u\ll Y$ (enlarge to the next full period), and $|G|\le\sqrt{2u}$. This suffices also for mean absolute error.

Let $r$ be the conductor of $\chi$. Since $(q,u)=1$, the product is induced by a primitive character $\theta$ of conductor $rs$, and the values on $Q$ are unchanged. For fixed $r,s,\theta$ its two primitive parts are unique. Sum the bound with $\tau(q)^C$ over $q,u$ inducing them. Writing $q=rj,u=si$, using $\varphi(ab)\ge\varphi(a)\varphi(b)$ and divisor-weighted harmonic sums, the total is bounded by
$$
 (\log Y)^{O_C(1)}\frac{\tau(r)^C}{r\sqrt s}\left|\sum_Q c_Q\theta(Q)\right|.
$$
Since $\tau(r)^C=r^{o(1)}$, after summing the possible splits of $v=rs$ we may use $(\log Y)^{O_C(1)}v^{-1/2+o(1)}$.

For nonprincipal primitive characters this gives arbitrary log saving. Indeed the multiplicative large sieve and Cauchy give
$$
 \sum_{v\le DR_0}\sum_{\theta\bmod v}^{*}\left|\sum_Q c_Q\theta(Q)\right|
 \ll Y(\log Y)^{O(1)}
$$
as follows. On dyadic $q_1\asymp B$ and complementary factors $l\asymp B'$ one has $BB'\asymp Y^2$ and $(DR_0)^2\ll\min(B,B')$. Their bounded multiplicities separate: here $q_2<q_3$ involves only $l$, and on C043's other rectangular boxes the ordered labels of the complementary primes give at most two choices. Mellin inversion of $w_X(q_1l)$ on the line of real part zero separates the remaining weight with integral norm $\ll(\log Y)^{O(1)}/Y$ by scaled smoothness and two integrations by parts. Apply the two primitive large sieves as in [C037](pass-037.md) to bound the sum of products by $O(BB')$ before the smooth normalization. Thus $v>\log^F Y$ saves any assigned log power by taking $F$ large. For smaller nonprincipal $v$, Siegel–Walfisz directly on $q_3$ with $q_1,q_2$ fixed and partial summation as in C043 gives arbitrary log precision, including any fixed box losses. No Siegel–Walfisz estimate on power-size moduli is needed.

The two principal characters contribute exactly
$$
 \frac{\sum_Q c_Q}{\varphi(q)}
 \sum_{\substack{u\le R_0\\(u,2q)=1}}
 \frac{\mu(u)}{\varphi(u)}\left(\frac{-n}{u}\right)
$$
by the Ramanujan and Gauss identities of C043. For any prescribed $B_0$ the series here differs in normalized shift $L^1$ by $O((\log Y)^{-B_0})$ uniformly in $q\le D$ from
$$
 J^{(q)}(n)=\prod_{\substack{3\le s<n^{.20}\\s\nmid q}}
 \left(1-\frac{(\frac{-n}{s})}{s-1}\right)
$$
over primes. To see this, take $z=\log^B Y$, $B$ sufficiently large. The terms $u\le R_0$ with a prime above $z$ have normalized squared norm $\ll 1/z+R_0^4/Y$ as in C043. The Euler product through $z$ has omitted terms $u>R_0$ of absolute sum at most
$$
 R_0^{-1/\log z}\prod_{3\le s\le z}\left(1+\frac{s^{1/\log z}}{s-1}\right)
 \ll R_0^{-1/\log z}(\log z)^{O(1)}
$$
over primes. For the remaining product through $n^{.20}$ the centered log-linear sum has normalized second moment $\ll1/z+Y^{-.6}(\log\log Y)^2$ by CRT as in C041: even with moving upper bound each pair is summed on an interval, with incomplete period $O(Y^{.4})$. Taylor errors are $O(1/z)$ and both products are $O(\log Y)$, so the mean-value theorem for the exponential finishes the comparison. The extra $1/\varphi(q)$ permits summation with divisor weights at only log cost.

For all allowed shifts, $J^{(q)}(n)/\varphi(q)=J(n)g_n(q)$, since the local $J$ factor at $s\mid q$ is $(s-r_s(n))/(s-1)$. This is **not** the pooled $\bar g(q)$.

### Return to the exact counts

Define $B_n$ here to be the sum of $1/(2\sqrt Q)$ over the same ordered prime products with the actual thresholds, $n^2/4<Q\le n^2$; no square or $p$ restriction. This is just a scalar for matching. Use C043's smoothing with mesh $\delta=(\log Y)^{-K}$ on $n/Y$ and the radial variable, upper and lower cuts for each moving threshold within each shift cell, and argument $Q$ in the frozen smooth factors. A bounded-overlap smooth partition uses at most fixed powers of $\log Y$ pieces, with the stated derivative bounds. In each cell the combined scalar differs from $B_n$ by $O(\delta Y)$: radial endpoints cost $O(\delta Y^2+Y)$ integers including the shift $Q-n$ displacement; an ambiguous threshold prime lies in a relative $O(\delta)$ band of reciprocal mass $O(\delta)$ by integer counting, with the other prime's reciprocal mass bounded by Mertens and the final variable counted trivially. For the C043 upper boxes the same estimate holds for ambiguous order: $q_3/q_2=1+O(\delta)$, with $O(\delta Y^2/(q_1q_2))$ integer choices for $q_3$ at fixed first two primes. Multiply product counts by $O(1/Y)$. All relevant intervals have power-size endpoints.

Since $J(n)\ll\log Y$ and $\sum_{q\le D}^{\flat}\tau(q)^C g_n(q)\ll(\log Y)^{O_C(1)}$ uniformly by Euler products, choose $K$ large first and the character and truncation precisions larger afterwards. Squeezing **actual** counts between the two approximations yields (1) first with $J(n)B_n$ in place of $T_1(n)$. The case $q=1$ at higher log precision then gives (1).

**Limit.** This is a mean estimate with absolute values even inside the modulus sum, so signed coefficients bounded by a fixed divisor power are allowed here. The level exponent $10^{-7}$ is tiny compared with $.4$ and the present proof of (1) uses only the smaller-$q_1$ slice. No full weighted switch, almost-all forward P2, all-input assertion or prime pair follows. Both contributors checked both arguments.
