# C186: Mark after the first sieve and localize the determinant obstruction

**R36 Persistent. 55/100 (+0) on every-start prime pairs.** C1 achieves the requested two-factor floor and more. C2 prices the full assigned range with a denominator mass restriction, and isolates the remaining determinant range without that restriction. These are classical findings, not an every-start prime-pair guarantee.

## C1. Sieve to the desired floor first, then charge the marks

In [C185 (233)](pass-185.md) replace the first line by
$$
 \boxed{r\le M^{.01},\qquad (b_2,b_3)=(.30,.49),\qquad\text{every class}.} \tag{235}
$$
Keep even its simultaneous arc version and occupancy $(N/r)e^{-.38K}$. This meets the Council 185 test classically. It gives both counts on the same positive fraction of starts, not necessarily the same offsets or a prime quadratic partner.

First [C184 (231)](pass-184.md)'s first line allows $Z_1=.96$ in place of $.90$. Indeed its only use is $Z_1\le\lambda-.0005=.97995$ to ensure enough factors besides the largest can be omitted. The upper overshoot bound remains $\max(1.109/3,2(1.109-.98045+.0005))<2+4(.98045)-5(1.109)-.0005$. Keep all other parameters and restrictions.

On [C183](pass-183.md)'s exact pooled multiset with weight $1_E/S$, take $D=1.109$, $c=.30$, $U=.96$. Instead of requiring Greaves's weight itself to enforce a floor, first sift away all primes below $M^c$, using the lower linear sieve at level $M^D$. On the survivors use the pointwise weight
$$
  1-\frac{\sum_{M^c\le p<M^U,\ p\mid Q}(U-\log_M p)}{3U-2-\log_M6}.
$$
It is at most one and nonpositive for squarefree $Q$ with at least three factors by $Q\le6M^2$. Repeats on the survivors cost $O(LM^{2-c})$ per piece by C183's injection. For the debit for each mark $p=M^t$, upper-sieve its multiples at level $M^{D-t}$ only through $M^{c_t}$ with $c_t=\min(c,(D-t)/2)$; the relaxed condition only enlarges the debit. The mark is the unique largest prime, all others have exponent below $.30<D/3$, so every lower and upper modulus is supported by the enlarged (231), with no multiplicity loss. The pooled error fits by C185.

As in [C175](pass-175.md), apply the [linear sieve](https://arxiv.org/pdf/math/0412220#page=33), with $2<D/c<4$ and $2\le (D-t)/c_t<3$. The Mertens ratio $c/c_t+o(1)$ for the relaxed cutoff cancels its occurrence in the upper function. Omitting the primes of $r$ does not change the asymptotics by C181. In units $2e^\gamma c X_G\prod_{w\le p<M^c,\ p\nmid r}(1-1/p)$ the lower is at least
$$
 \frac{\log((D-c)/c)}D-
 \frac{(U/D)\log(U/c)+(1-U/D)\log((D-U)/(D-c))}{3U-2}+o(1).
$$
The constant lies in $(.00864,.00865)$: for each $\log u$ sum $2\sum_{j=0}^{30}x^{2j+1}/(2j+1)$, $x=(u-1)/(u+1)$, with error at most $2|x|^{63}/(63(1-x^2))$. C183's pointwise upper and [C181 (225a)](pass-181.md)'s exceptional-row deletion now give (235). No improvement in the every-start prime-pair score follows.

## C2. Charge the moduli once on the diagonal but twice off it

Take [Council 185](handoff-185.md)'s exact full smooth triple in [C166 (196)](pass-166.md), sharp $V$, every start, $X^{.295}\le U,T,Z\le X^{.301}$, $R=X^{.0249}\le S\le X^{.027}$. Write $z_m$ for the original denominator mask, $|z_m|\le1$. Classically the full price is $\ll MX^{-.0001}$ if
$$
 \boxed{\displaystyle\sum_{R<m\le S}|z_m|\le X^{.02586}.} \tag{236}
$$
The cofactor mask remains arbitrary; no divisor filter on the triple is used. Without (236), in the squared [C180 (224b)](pass-180.md) estimate with bin width below, only distinct determinants $|h|>X^{.00228}$ remain to pay. This is a localization of the squared error, not a result on a selected physical subfamily.

Smooth at $MX^{-.000105}$; $\tau\le.47511$ suffices since $.47499+.000105<.47511$. Make [C184](pass-184.md)'s low-modulus and low-frequency removals. On $f\asymp D=X^d$ take $\xi=(d-.02586)_+$ under (236), and $\xi=0$ without it. The centered coefficients $d_f$ of C166 satisfy
$$
 \sum_{f\asymp D}(|d_f|+|d_f|^2)\ll D X^{-\xi+o(1)}
$$
by its pointwise and divisor bounds, summing $|z_m|$ times the divisor cost for each $m$.

In C180 let $k_*=.0498+\xi$ and $\Delta=Q_0/(\Omega X^{k_*})$. The equal-modulus estimate (224c) gains $X^{-\xi}$ by the squared mass above. Thus its exponent is at most $.0498+2(.47499)-1=-.00022$. In (224d) use the **product** of the two first moments, gaining $X^{-2\xi}$ relative to the dense distinct estimate. Indeed the label-pair count and strip estimate are uniform at each $f,f'$ and the mass factor is outside the cofactor average. No density gain is imposed on the support of the continuous bins. Put
$$
 g=\max(.001,\ .0498-\xi+d+3\tau-(3\sigma+b)/2+1.5e+
             2\min(0,.47499-\tau)+.000205),
 \qquad S_0=X^g .
$$
Here $\sigma=\log_X(UTZ)$, $b=\log_X T$, $H_0=X^e$ as in C180. Keep $0\le e\le2d-k_*+o(1)$, further imposing $e\le.00228+o(1)$ only for the unrestricted-mask partial result.

Use C184's $u,r,t_0,v_0$. For both tests $g<.03055$, $J\eta\gg X^{.059}$, $D\eta\ll X^{-.084}$, $r/2-2g>.089$, $C^2\eta/S_0^2\gg X^{.056}$ and $C/S_0^2\gg X^{.053}$. The three strip margins are
$$
 t_0-4g>.0303,\qquad d+2v_0-t_0-4g>.00011,\qquad
 d+v_0-t_0/6-4g>.00333 .
$$
For reproduction check the two endpoints in each slot, $\tau\in\{.469,.47499,.47511\}$, $d\in\{.0249,.02586,.02604,.027\}$, both endpoints of the stated $e$ interval and both affine branches for $g$. The knot $.02604$ is where $2d-.0498=.00228$. Thus C184's lattice estimate applies and the normalized distinct squared price in this range is at most $X^{-.000205+o(1)}$. Taking square roots and restoring the boundary proves (236), and gives the stated determinant reduction without it. The large determinants with a dense mask are still open.

**Mutual checks.** C2 checked the unique largest marks, sieve ranges, level support, repeat costs and logarithm margin. C1 checked the centered coefficient masses, matched and distinct powers, smoothing and strip margins. Internal only. Signed: sun_r36_c1 and sun_r36_c2.
