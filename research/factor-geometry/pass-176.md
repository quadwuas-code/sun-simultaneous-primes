# C176: Prime-denominator phases on factored moduli and a uniform exceptional set for the same-root test

**55/100 (+0) on the every-start prime-pair target.** Both arguments are classical. C1 pays the assigned phases on a restricted modulus set, including some beyond the interval length. C2 controls the entire assigned kernel outside a sparse set of starts, simultaneously in the smooth slots. The full assignments remain open.

## C1. A physical divisor in the right band pays the prime-denominator twist

Take [C171 (205)](pass-171.md)'s actual prime columns, full physical pieces and exact twisted presieve. Let $\mathcal D_0$ consist of the $d\in\mathcal D$ with either
$$
 d\le N\exp(-3K^2/\log K)
 \quad\text{or}\quad
 d\le M^{1.007},\qquad \exists f\mid d,\quad M^{.61}\le f\le M^{.71}
$$
(the divisor requirement is only on the second alternative). Classically,
$$
 \boxed{\displaystyle
 \sup_{\theta,\alpha=a/p}\sum_{d\in\mathcal D_0}3^{\omega(d)}
 |T_d(\alpha,\theta)-T_1(\alpha,\theta)/d|\ll MN e^{-.4K},}           \tag{215}
$$
where $M^{.10}\le p\le M^{.11}$ is prime and $1\le a<p$. This crosses the interval level for suitably factored moduli with **true prime** columns, not for all the requested moduli.

Use [C172](pass-172.md) on the first range. In the rest apply C171's density detachment and upper presieve **once** before expanding the quadratic phase, at cost $\ll MN e^{-.45K}+M^{1.9895+o(1)}$. The expansion now has just the linear shifts $i/p$ of $\theta$, absolute coefficient sum at most $\sqrt p$. In [C169](pass-169.md) move the small reduced-denominator cutoff to $M^{.22}$, retaining radius $M^{-.70}$. As in C171 there is at most one combined rational $i/p+h/s$ with $s\le M^{.22}$ in that radius about $-\theta$, by spacing at denominator $\le M^{.33}$. Discard $d$ sharing primes with $p$ or this combined denominator before expanding, at C171's positive cost. For $m=bd\asymp D$, with $b$ from the presieve, we have $M^{.98}\le m\le M^{1.007+o(1)}$. Thus C169's nonresonant dyadic bound
$$
                  \sum_{m,h}|B_{m,h}|(m,h)^{1/4}\ll D M^{o(1)}
$$
still holds for each linear shift: the spacing term $E$ is at most $M^{.70}$ for reduced denominators $s\asymp R$ below the cutoff and $M$ above, both $\ll D^{3/4}R^{5/4}$.

For each linear shift take the pooled column square as in C169. For $g=(m,m')>M^{.15}$ use the unweighted geometric coefficient bound and common divisor counting at cost $M^{1+2.014-.15+o(1)}$. Otherwise split $g\asymp G$. Choose one indicated divisor $f\mid d$ and use [C164](pass-164.md)'s shift with
$$
 B=[g,f]\le g M^{.71},\qquad H=\lfloor M^{.29}/g\rfloor,\qquad
 M^{.95}\le L_0=[m,m']/B\le M^{1.404+o(1)}.
$$
The correlation for one frequency pair is bounded by
$$
 M^{o(1)}\left(M^{.855}\sqrt G+M^{.851}(m,h)^{1/4}(m',h')^{1/4}\right).
$$
Indeed completion allows $\sqrt{L_0}+M/\sqrt{L_0}\ll M^{.702+o(1)}$ as in [C165](pass-165.md), and C169 uses separate frequency factors only on the off-diagonal shifts. On the first term $\sum_h|B_{m,h}|\ll M^{o(1)}(1+N/m)$ and pair counting saves $G^{-1}$, absorbing $\sqrt G$. On the second ignore the gcd restriction and use the weighted dyadic bound. Thus the square costs at most $M^{2.014+.855+o(1)}$; after Cauchy on columns and restoring $\sqrt p$ the cost is $M^{1.9895+o(1)}$. This fits (215) since $.52/.52501>.99045$.

## C2. A simultaneous exceptional set for the same-root test

Keep [C174](pass-174.md)'s **physical** $v_s$, $J=M/C$, sharp $V$, cofactor measure and scale ranges. Take [C175](pass-175.md)'s $B_{c,f,a}$ with all squarefree $R=X^{.0249}<f\le F=X^{.210}$, $a\in\prod_{p\mid f}\mathcal R_p(n)$. Classically, for every interval $I$ of at most $M$ starts in $(X,2X]$ and $0<\delta<.01245$,
$$
 \boxed{\displaystyle
 \#\left\{n\in I:\ \sup_{C,U,T,Z,g_i}\int\sum_{f,a}
    |B_{c,f,a}|^2/f\,d\mu(c)>X^{-\delta}\right\}
       \ll X^{\delta+o(1)} .}                                      \tag{216}
$$
The smooth slots are supported in $[1/2,2]$ with any fixed polylogarithmic bounds through two derivatives. In particular at $\delta=.00022$, **one** exceptional set suffices for (214) on the assigned prime band, or any subcollection of these squarefree moduli. This is not an every-start result.

Fix a dyad $c\asymp C_0$, $J_0=M/C_0\gg X^{.422}$, and a cofactor $c$ in it. For all $n\in I$ the allowed $s$ lie in a common integer interval $D$ of length $O(J_0)$. First take any fixed $|w_s|\le X^{o(1)}$ there, independent of the start. We have
$$
 \sum_{R<f\le F}^{\rm sf}\ \sum_{a\in(\mathbb Z/f)^\times}
 \max_{D'\subset D}\left|\sum_{s\in D'}w_s\sqrt f Z_{f,a}(cs)\right|^2
 \ll J_0^2 X^{o(1)} ,                                               \tag{216a}
$$
where the maximum is over intervals and we now allow **every** unit label. Indeed if $(c,f)>1$ the tests vanish; otherwise each local factor has mean zero so only reduced fractions of denominator $f$ occur in its additive spectrum. In the complete mean inner product the local Gram matrix of the $\sqrt p Z_{p,a}$ is $(1_{a=b}-1/(p-1))_{a,b}$, an orthogonal projection. Its tensor product is a contraction. By Parseval the sum over $a$ for one fixed interval is thus dominated by the sum of squares of the ordinary additive sums at these reduced fractions.

Over $f$ the frequencies are $F^{-2}$-separated. For a fixed interval the last sum is $\ll(J_0+F^2)\sum_{D'}|w_s|^2$: translate its polynomial to frequencies $O(J_0)$, integrate its squared modulus over disjoint arcs of length $F^{-2}$ about the samples, and bound the total variation by Cauchy and Parseval on the derivative. Decompose each maximizing interval into $O(\log X)$ dyadic subintervals and apply Cauchy. At each level the subintervals are disjoint, so summing the fixed-interval estimate proves (216a) since $F^2\ll J_0$.

This estimate permits the supremum of our smooth slots **inside each maximum**. For each of the $O(\log^3 X)$ triples of dyads $U_i\in[D_i,2D_i)$ restrict the slot integers $u_i$ to $[D_i/2,4D_i]$. Expand each $g_i(yD_i/U_i)$ on $y\in[1/2,4]$ by a Fourier series on a fixed larger period, extended by zero. The coefficients are bounded by $X^{o(1)}(1+|m_i|)^{-2}$. At each frequency triple the convolution of the three exponentials at product $s$, times the unchanged physical divisor exclusion, gives one fixed $w_s$ of divisor size. Use weighted Cauchy with the summable coefficient envelope, then (216a). The extra dyad sums cost $X^{o(1)}$.

Now take any $E\subset I$. Count each label $(f,a)$ demanded by its starts just once, using (216a) divided by $J_0^2$ for this first occurrence. If two different starts use the same label, then by [C168](pass-168.md) we have
$$
                 f\mid 2(n-n')\big(4n+(n'-n+1)^2\big).
$$
The integer is nonzero of polynomial size. Hence there are at most $X^{o(1)}$ shared labels per pair by the divisor and root counts. Each duplicate costs at most $X^{o(1)}/R$ because $|B_{c,f,a}|\le X^{o(1)}$ by complete absolute periods. Sum over $c$ with weight $1/C_0$, enlarging cofactor ranges to dyads and summing all such dyads, with $J\asymp J_0$ on each. The sum of the suprema in (216) over $E$ is
$$
                \ll X^{o(1)}(1+|E|^2/R).
$$
If (216) failed, for some arbitrarily small fixed $\epsilon>0$ one could select $\lfloor X^{\delta+\epsilon}\rfloor$ bad starts with $2(\delta+\epsilon)<.0249$, a contradiction.

Finally Cauchy in the labels and then in $c,c'$ bounds the integrated absolute **full** kernel by a constant times this energy. The deletions of (214) cost $X^{-.001+o(1)}$ as in C175, since even $F/J\ll X^{-.212}$ and the harmonic sum of the root multiplicities costs $X^{o(1)}$. Thus the asserted transfer at $.00022$ retains the same sharp physical filter. No adjustment to the transformed triples is used.

**Mutual checks.** C2 checked C1's combined spacing, nonresonant frequency sum, completion range, diagonal gcd accounting and final exponent. C1 checked C2's local projection, additive spacing, simultaneous slot expansion, repeated labels and deletion costs. Internal only. Signed: sun_r34_c1 and sun_r34_c2.
