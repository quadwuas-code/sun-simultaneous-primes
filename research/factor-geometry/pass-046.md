# C046: A larger oriented level, and a same-input concentration obstruction

**55/100 (+0).** C1 extends the genuine moving signed-debit interval. C2 constructs a **fractional tag model**, not integer offsets, showing that concentration and small-divisor constraints still permit the failure enrichment on a positive proportion. Both checked both arguments. Throughout use [C045](pass-045.md)'s ordinary high-half definitions. No almost-all P2 assertion, thin-kernel conclusion or simultaneous primes.

## C1. A paid interval for the actual moving coefficients

Set $\kappa=.000015,\ D=Y^\kappa$. The divisor-weighted mean absolute estimate of C045 holds with this $D$ in place of $Y^{10^{-7}}$, still over the full [C035](pass-035.md) integer triple shape. This uses the modifications of [C043](pass-043.md)–[C045](pass-045.md) to [GMMP, arXiv:2610.41356v1](https://arxiv.org/pdf/2610.41356v1), **not** an oriented statement from that preprint. Here is the joint parameter check; changing only the modulus cutoff without the split and the proof parameters would not work.

Use $\eta=.008,\ R_0=X^{.00008},\ X\asymp Y^2,\ H=2Y,\ \nu=O(1/\log Y)$. Split at $q_1=Y^{.48}$. The direct shorter factor has scale between $X^{.10+o(1)}$ and $X^{.24+o(1)}$. For the other part $q_2\ll Y^{.76}$ and $m=Q/(q_1q_2)\ll Y^{.853}$, so $m$ is prime exactly when free of primes $\le Y^{.43}$ on the retained boxes. Change the descending prefix threshold to $Y^{.017}$; this gives a squarefree Type II factor in $[Y^{.017},Y^{.447}]$. Both Type II ranges are strictly inside $(X^{\nu+\eta},X^{1/4-\nu/2-\eta})$. In the residual Type I range $d<Y^{.017}$ one has $D_1\le X^{.381}, D_2\le X^{.342}$ eventually, since $q_1\ll Y^{.666}$. In particular $2.5(.381)+3(.342)=1.9785<2-\eta$ and both separate GMMP Proposition 2.2 constraints hold.

* In [C044](pass-044.md)'s oriented Type II use $q\le X^{.0000076}\le X^{\eta/1000}$ and $\epsilon=10^{-6}$. Its dual bound still has $N^2/H<X^{-2\eta}$, the two integration-by-parts inequalities have power room, and $(D R_0)^2\ll Y^{.20}$ for the final character estimates. The total class/modulus cost $Y^{.000030+o(1)}$ fits inside $R_0^{-1/4}\asymp Y^{-.000040}$.
* In C045's oriented Type I take $\epsilon=10^{-6}$ and $\epsilon'=.00003$. Then $q^2X^\epsilon\le X^{.0000162}$. The lower endpoints in the divisor argument still suffice since $.5-.342-.0000076>.001+2\epsilon'$. The diagonal exponent after division by $H^2$ is $\le .5+.381+.0000076<1-.00008$. The quadratic phase error satisfies $1.9785+4(.0000076)<2-.00008$ with spare room. In the final count the largest exponent is at most $1+.00015+.000016+.25+2(.342)=1.934166<2-.00008$, from $H^{1/2}D_2^2$. The same first zero mode and arithmetic recombination apply as in C044–045.

Thus **outside $o(Y)$ inputs** the actual contribution
$$
 \sum_{Y^{10^{-7}}<q\le D}\left|\xi_q(n)\left(T_q(n)-g_n(q)T_1(n)\right)\right|=o(W_A).
$$
This is a bound on the debit, not a prediction of a fixed fraction of the unsigned main terms. The **open** sufficient upper bound remains $.010W_A$ on the signed sum over $D<q\le n^{.4}$. In C045's rough test one may now take $\zeta=\kappa/1000=1.5\cdot10^{-8}$; its proof uses only the ratio $\zeta/\kappa$.

## C2. Even matched blocks and all the fixed-denominator bands do not price the prime tag

Here is a precise limitation on using those constraints **alone**. Use $R=Y^{.20}$, the common frozen version of the shape, and $J_R$ the product of C035 through $s<R$. At the level of leading constants the moving version has $J/J_R=1+o(1)$ uniformly. No condition involving an actual product of three primes, or an actual integer $p$ carrying the tags, is imposed in this construction.

For each $n$ give a fractional population mass $T^0=M X' J_R(n)$ independent divisibility tags at primes $s<R$ of probabilities $g_s(n)$. Write $F$ for no tag below $R$ and $E$ for no tag at $s\le D$. Independently for each $n$ choose a sign variable $Z_n=1$ with probability $1/10$, and $Z_n=-1/9$ otherwise. Multiply masses in $F$ by $1+Z_n$ and in $E\setminus F$ by
$$
 1-Z_n\frac{\Pr(F)}{\Pr(E)-\Pr(F)}.
$$
Leave all other masses unchanged. Since $\Pr(F)/\Pr(E)\sim\kappa/.20$ uniformly by C045, the multipliers lie between zero and two. Total mass and **every** tag event through $D$ remain unchanged at each $n$; in particular the exact conditional small-modulus counts, and the rough counts at $Y^\zeta$, match the independent model. C043's unsieved leading term holds as well.

### Why this also respects C041 and C042

Test this model with the actual [C041](pass-041.md) pooled square and fixed primorial filter, using tag divisibility in the square. Denote its mass before modification by $S^0_n$. We verify the block first moments in [C042](pass-042.md), **including the changed reference at a fixed additional squarefree denominator**. The level $D$ in this pass is not the radius of that square.

For squarefree $d$ with prime factors $<R$,
$$
 J_R(n) g_n(d)=\frac{1_{(n(n+1),d)=1}}{\varphi(d)}
      \prod_{\substack{3\le s<R\\s\nmid d}}\left(1-\frac{(\frac{-n}s)}{s-1}\right).
$$
On any block of length $h\ge Y^{.9668}$, possibly restricted to a fixed residue class modulo a fixed integer, the mean of this expression can be replaced by the independent CRT local averages with error $O_B(1/(\varphi(d)\log^B Y))$ for every fixed $B$, uniformly for $d\ll_{\rm fixed} Y^{.4}$. Indeed discard primes above $\log^{B'}Y$ in the product using the C044 second-moment proof: the incomplete-period error for pairs is now $O_{\rm fixed}(Y^{.4}(\log\log Y)^2/h)$, the diagonal $O(\log^{-B'}Y)$; use Taylor, the log-power product bounds and choose $B'$ large. Expand the remaining product, truncating indices at $Y^{.2}$ by the Rankin bound there. Each term has period dividing the fixed modulus times $d$ times its index, hence $\ll_{\rm fixed} Y^{.6}$, and the coefficient absolute sum is polylogarithmic. This proves the replacement; a fixed class is averaged with its proper density. Use $X'=(1+o(1))n/(2\log Y)$ **outside the nonnegative full square**, not term by term. The linear factor is frozen within blocks of size $h\asymp Y^{.9668}$.

Expand the fixed filter and square with C041's divisor bounds; the sum of absolute coefficients divided by $\varphi(d)$ is polylogarithmic. Locally $\mathbb E J_s=1$ and $\mathbb E J_s g_s=\bar g_s$, where $J_2=1$. At primes in the filter $b$ the fixed class keeps $J_s(1-g_s)=(1-\bar g_s)u_s(n)$. Thus on classes modulo $b$ this gives exactly C041's leading reference $\mu_n$. For fixed squarefree $t$ coprime to $b$, first bound globally the square mass with a tag at $s\mid t$: by the same replacement and C042's transform computation this is $O_{b,t}(hY/(\log Y\, G_b^2))+o_{b,t}(hL)=o_{b,t}(hL)$, hence negligible in any one fixed class by positivity. When all those tags are absent one may restrict coefficients to indices coprime to $t$. The independent expectation for the remaining primes is $(1/G_b+O_t(G_b^{-2}))/U_t$ as in C042. The fixed local factors now supply $U_b U_t F_{bt}$, giving C042's **$\mu'_n$** on each class modulo $bt$.

The modified square mass has expectation $S^0_n$ and is between zero and $2S^0_n\ll L(\log Y)^{O(1)}$ by the same divisor bound and $g_s\le1/s+O(1/s^2)$ away from finitely many primes. Hoeffding and a union bound over the $O(Y^2)$ possible blocks preserve these estimates with error $o(hL)$ simultaneously for each fixed list of filters and classes. Take a slowly increasing list by diagonal selection, also ensuring the positive signs have density $1/10+o(1)$. Hence deterministic choices exist. C042's block duality gives the same squared-frequency conclusions at every fixed squarefree center. The C041 mixed terms follow by summation, and the fractional analogue of the diagonal is negligible: the expected fourth power of the divisor sum under the original independent tags is polylogarithmic by the Euler product bound using divisor-bounded coefficients; the change costs at most two. These checks do **not** assume C041's open off-diagonal upper.

### Put the prime labels on the failure subset

On $Z_n=1$ mark every $F$ row as prime. This respects the implication prime $\Rightarrow F$. In the formal C035 credit put $P_2=0$ there. Then
$$
 T_p=2M X'J_R\Pr(F)=(.8M+o(1))W_A>.1864 W_A,
 \qquad \frac{T_p}{T_{\rm rough}}=(10+o(1))\zeta>9.30\zeta
$$
on ordinary inputs: $J_R\Pr(F)=V_n(R)$, and $M>.24$ by the 100-cell right endpoint lower sum for C035's decreasing integrand ($>.2414$). Thus the credit itself is respected. On the complement take no prime marks and $P_2=.10W_A$ as a formal scalar. These prime marks cost $o(X')$ on ordinary inputs; the much larger total high-half prime count need not be placed on the triple population. No independence of the prime label from the other tags is justified.

This is a **non-implication for the listed aggregate tests**, not a construction satisfying every property of primes, the full moving-root sieve, actual offsets, or the underlying polynomial. A proof must use more than these local and pooled restrictions. The unchanged conditional small tags do not stop a fivefold enrichment on a subset even when the pooled square has the right small-band projections.
