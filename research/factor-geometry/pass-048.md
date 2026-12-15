# C048: Raise the full oriented level and bound the size of a genuine failure set

**55/100 (+0).** Both contributors checked both calculations. For [C035](pass-035.md)'s second shape, C1 pays a larger interval of moving signed debit outside $o(Y)$ inputs; C2 bounds the fraction of inputs where a failure can occur, without assuming independence of primality. The second argument is a first moment with local normalization, **not** a same-input upper bound for arbitrary $n$.

## C1. Full shape through $Y^{.0029}$

We claim [C045](pass-045.md)'s divisor-weighted mean absolute estimate on **all** the integer triples with $q\le Y^{.0029}$, and retain the stronger special-strip bounds of [C047](pass-047.md). Here $q$ is squarefree, with divisibility of $p=n+k$; $q_i$ label the three primes of $Q=k^2+n$. Use $X\asymp Y^2,\ H=2Y,\ R_0=X^{.006},\ q\le X^{.00146}$. The proof below checks the exponents directly in [C043](pass-043.md)–[C047](pass-047.md)'s adaptations of [GMMP, arXiv:2610.41356v1](https://arxiv.org/pdf/2610.41356v1). It does not infer a larger $R_0$ by a blanket application of their propositions.

**Prime boxes.** Apply direct Type II with the smaller prime $q_1$ up to $Y^{.46}$. Above that split we have $q_2\ll Y^{.77}$, $m=Q/(q_1q_2)\ll Y^{.873}$, so testing $m$ for no prime divisor $\le Y^{.437}$ still detects primality on the retained boxes. Take the first descending prefix reaching $Y^{.050}$ in C043. If it consists of one prime it is at most $Y^{.437}$; otherwise its first prime and hence its last are $<Y^{.050}$, so the prefix is $<Y^{.100}$. This gives the combined shorter-factor range $X^{.025}\ll N\ll X^{.23}$ up to constant scale factors, with squarefree shorter coefficients. Recombine the masks exactly as in C043.

**Type I.** For the short selected divisor $d<Y^{.050}$ the sizes at $q_2,q_1d$ satisfy $D_1\le X^{.3855},D_2\le X^{.3585}$. Crucially they do not independently reach those maxima: writing $u=\log_Y q_1$ and using $q_1q_2^2\ll Y^2$ gives
$$
 2.5\log_X D_1+3\log_X D_2
 \le 2.5(2-u)/4+3(u+.050)/2+o(1)\le1.90775+o(1)
$$
at $u\le.666+o(1)$. Use C045's fixed oriented class here with $\epsilon=10^{-5},\ \epsilon'=.0031$. Then $q^2X^\epsilon\le X^{.00293}$, and $.5-.3585-.00146>.001+2\epsilon'$ in the lower-endpoint divisor argument. Poisson periods $D_1D_2 qR_0$ have power room. The diagonal exponent after removal of $H^2$ is $\le.5+.3855+.00146<1-.006$; the phase error exponent to compare to $2-.006$ is $\le1.90775+4(.00146)+o(1)<1.914$. The largest exponent of the final count is at most
$$
 1+.0155+.00292+.25+2(.3585)=1.98542<2-.006 .
$$
Thus the fixed-class saving $R_0^{-1/2}\asymp Y^{-.006}$ including the first zero mode absorbs even the class/modulus sum $Y^{.0058+o(1)}$.

**Type II.** Use C047's unit root twists to avoid a separate cost for every class. For squarefree shorter coefficients one can now have $n_0>1$ in GMMP §8. Keep their first diagonal ($R_0^{5/2}\ll N$) and the pseudo-diagonal $n_0>R_0^3$ as in Lemma 8.1. Indeed C047's twist still has model supremum $\prec\!\prec R_0/\sqrt X$ and the actual absolute value is bounded by the original square weight. The $L^1$ bounds in Lemma 7.8 are thus at most $X^{o(1)}R_0^2 U/N$, with $U=HN/n_0$, and $U>X^{2\epsilon}N^2$ even for $n_0\ll N$. For $n_0\le R_0^3$ use directly the squared norm $\prec\!\prec U/N$ of Lemma 7.8, since $R_0^4\ll N$. Those proofs only need the indicated majorants, not positivity of the twisted kernel.

Replace the §8.3 majorant width by $U/X^{.00625}$, still $\gg H$ since $.025>.018+.00625$. Its diagonal is $\prec\!\prec N^2 H^2/(n_0^3 X^{.00625})$ by the same count. Use conductor cutoff $D_*=X^{.0064}N/n_0$. The §8.5 large-conductor bound
$$
 \prec\!\prec N^4H/n_0^5 + N^3H^2/(n_0^4D_*)
$$
fits $N^2H^2/(n_0^3R_0)$. In §8.6 we have $Td\ll D_*$ for the Fourier scale $T$ and auxiliary conductor $d$. The C044 integration-by-parts inequalities hold with $qR_0$ in the model and physical root frequencies divided by $q$. The twisted zero-mode argument works also at $n_0>1$: C044's omitted-frequency proof for Lemmas 7.3–7.4 only needs the complete coefficient bound and support, supplied by C047. The dual difference bound divided by $N/n_0$ costs at most
$$
 X^{.00292+.0128+.46-.5+2\epsilon+o(1)}=o(1)
$$
and the dual contribution relative to $N^2H^2/n_0^3$ costs $\ll X^{.00292+.0064+.46-.5+2\epsilon+o(1)}=o(R_0^{-1})$. Hence $R_0^{-1/4}\asymp Y^{-.003}$ absorbs $Y^{.0029+o(1)}$ after twist averaging. The C044 character large sieve has $(q R_0)^2\ll Y^{.20}$ and its CRT truncation retains a power saving. Moving boundaries and arbitrary fixed logarithmic precision follow as there.

**Actual consequence.** The new interval $Y^{.000015}<q\le Y^{.0029}$ on the entire shape costs $o(W_A)$ even in the termwise absolute moving debit of [C046](pass-046.md) outside $o(Y)$ inputs. C035's sufficient upper $.010W_A$ is still missing on the remaining signed tail through $n^{.4}$; remove a longer initial segment in C047's strips only with the corresponding strip counts on **both** sides. C045's matched rough test on the whole shape now permits $\zeta=.0029/1000$.

## C2. A quantitative ceiling on the actual failure fraction

Fix $1\le a<a'\le2$ and one class modulo any **fixed squarefree** $t$. In $aY<n\le a'Y$ in that class, the limsup fraction with
$$
 P_2(.20)\le .002 W_A
$$
is **less than $.786$**. In particular more than $21.4\%$ eventually have the stronger-than-zero count on the same genuine prime-$p$ population. No claim for a shrinking interval, a growing prescribed modulus, or a specified input.

Use the [C041](pass-041.md) enlargement $q_1\ge Y^{.20}, q_2>Y^{.667}$ for the upper. Take $b$ the primorial through $z$, a multiple of $t$, fixed while $Y\to\infty$. Retain $(p,b)=1$ and use that paper's pooled square with $\bar g$, omitting the primes of $b$. Now partition the $q_2$ exponent into 200 equal cells $[w,W]$ from $.667$ to $.90$, using half-open conventions and including the constant-factor top fringe $q_2\ll Y^{.90}$ in the last one. On each cell take both radius and cutoff $Y^{D/2}$ with
$$
 D=\min(.5,(2-W)/2.5)-.0001 .
$$
This cutoff may exceed $Y^{.20}$: [C037](pass-037.md)'s removal of $q_1\mid d$ costs $Y^{1.8+o(1)}$ in the distribution calculation, and the pooled square still majorizes prime rows. Use [C039](pass-039.md) on a fixed class $r\bmod b$ as in C041. Indeed $2D<1$, $D<.667$, $2.5D+W<2$, and $(bY^D)^2\ll_b Y^{.9998}$ is power-smaller than the complementary factor $\gg Y^{1.10}$. These are independent cells, each with its own square, and no moving $n$-dependent coefficients are inserted into a pooled formula.

In the common coordinate $v=n/Y$, put $L_A=Y\bar V(Y^{.08})/(2\log Y)$ and retain $F_b$ from C041. On any fixed subinterval in the class, the genuine prime triple total in a cell is bounded above to leading order by
$$
 \frac{.16\,M_{\rm cell}}{.56145\,D}\sum_{n} v L_A F_b(r)+o_b(YL_A).
$$
This is precisely C041's first moment recalibrated: the normalizer times $\bar V(Y^{D/2})/U_b$ is at least $.56145-o(1)$ by the same canonical argument, and $\bar V(Y^{D/2})/\bar V(Y^{.08})\to.16/D$. The cell integral is obtained from C035 by integrating first in $u=\log_Y q_1$ over $[.20,2-2s]$ for $s=\log_Y q_2$:
$$
 M_{\rm cell}=\int_w^W\frac{\log((2-s-.20)(2-2s)/(.20s))}{s(2-s)}\,ds
 \le (W-w)\frac{\log((2-w-.20)(2-2w)/(.20w))}{w(2-W)} .
$$
Substituting the right endpoints in $D$ as specified and summing the upper prices gives $.14319179213\ldots<.1433$ (reproducible with the positive log series in C035's numerical convention). Localizing in $v$ by a fixed fine partition and then refining it permits division by $v$ in the upper, by positivity. Divide by $L_A F_b(r)$ and recombine classes in the target class modulo $t$. Thus the limsup **mean** of the actual moving $T_p/(v L_A F_b)$ there is at most $.1433$ for every such fixed $b$.

By C041's second-moment tail at exponent $.08$ and inverse moments, $W_A/(v L_A F_b)$ converges in probability to 1 in successive limits $Y\to\infty$ then $z\to\infty$. This holds also in the fixed positive-density target class and interval. On ordinary inputs failure forces $T_p>.1824 W_A$ by C035. Discard the fraction where the ratio is below $1-\varepsilon$ and apply the preceding mean bound to the rest. Let $z$ grow and then $\varepsilon$ shrink. The failure fraction has limsup at most $.1433/.1824<.786$, as claimed. This does **not** bound the prime fraction in each triple sample or exclude the more-than-fivefold enrichment from C045 on a smaller failure subset.

Joint C1/C2 signoff. No almost-all forward P2 theorem, no pointwise transfer from the pooled calculation, no solution of simultaneous primality.
