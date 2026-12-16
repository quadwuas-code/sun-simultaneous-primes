# B275: Dense small conductors and a physical refund test

**R51 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 270](handoff-270.md). The two lanes concern different comparisons. No formal council or rotation at this midpoint.

## B1. A variable divisor on the actual near-top conductors

[B273](pass-273.md)'s diagonal $C_0^{1/2}q^{3/2}/X$ alone blocks a uniform $c\le X^{.057}$ argument. A way to change the diagonal is to vary a small factor $m$ of $q$ **together** with $c$ before applying Cauchy. Here we prove a support lemma for this test; it gives neither equidistribution of those divisors nor a factorization of $B_g$.

Keep $q=SP$ from [B274](pass-274.md), $q\ge X^{.640}$, $P$ the rough part. Unless $P>X^{.468}$ and every prime of $P$ exceeds $X^{.205}$, we can select
\[
 q=m f Q_1,\qquad X^{.006}\le m\le X^{.0144},\quad
 f m^2\le X^{.2338},\qquad X^{.4206}\le Q_1\le X^{.468}.           \tag{183}
\]
All factors are pairwise coprime, with $m\mid S$. This selection may be made once per $q$ without reference to $c$ or the frequencies beyond $q$. On a common dyad $m,m'\asymp M$ the bound on $fm^2$ also controls $fmm'$ and hence a period of both small factors. The excluded shape is a single prime or a pair, since $P\le X^{.502}$. It includes, rather than pays, B274's remaining two shapes.

**Why a genuinely small divisor is present.** Use the actual two-block linear Rosser construction of [B251](pass-251.md), [B253](pass-253.md) and [B268](pass-268.md). For the non-tiny sieve primes $p_1>\cdots>p_j>\cdots$ of any contributing original modulus $de$, let $E_j=p_1\cdots p_j$ and $Y=X^{\theta(v_d)}/d$. In each nonzero Rosser term $E_j p_j^2\le Y$ on one parity of indices by [Iwaniec, Rosser's sieve, §3 (3.6)](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf=#page=4), with linear parameter $\beta=2$. This is the continued-list condition, not the weight of a stopped list. Both parities may occur across the lower combination $L_0U_1+U_0L_1-U_0U_1$. Either way $E_j p_j\le Y$ at **every** index: use the preceding index when needed, and $p_1^2\le X^{.0928}<Y$ for an unchecked first prime.

For any such $p_j\mid S$, $P$ times the product of all primes of $S$ at least $p_j$ divides $d E_j$. Consequently
\[
 p_j\le \frac{X^{.648}}q\prod_{\substack{p\mid S\\p<p_j}}p
       \le X^{.0084}\prod_{\substack{p\mid S\\p<p_j}}p .
\]
For a tiny prime the last bound holds directly by the tiny-block cutoff. This applies also when $q$ omits primes of the original modulus. A nonzero $B_g$ needs at least one such contributing modulus; the full selection below depends only on $q$.

If each prime of a squarefree integer is at most $D$ times the product of smaller primes therein, then for every $1\le T$ through that integer there is a divisor in $[T,DT]$. Induct by adjoining primes increasingly: below the previous product use the previous divisors, in a gap up to the next prime use that prime, and above it use the induction at $T/p$. Here $S\ge X^{.138}$. Apply this criterion with $D=X^{.0084}$ at $T=X^{.006}$ to obtain $m$. On $S/m$ the same criterion holds with $D m\le X^{.0228}$ since deleted smaller primes cost at most $m$.

**Choose the fixed period.** If $P\le X^{.468}$ start with $m$; otherwise start with $mp$ for one prime $p\mid P$, $p\le X^{.205}$. Multiply by a divisor of $S/m$ only as needed to bring $mf$ up to $X^{.1805}$. In the second case this is possible since $Sp>X^{.1844}$. In the first case if $S<X^{.1805}$ use all of $S$, leaving just $P$. Thus $Q_1\le X^{.468}$ for large $X$ since $q\le X^{.6484+o(1)}$. The initial exponent is at most $.2194$, and any crossing by the divisor criterion ends at most at $.2033$. This gives $Q_1\ge X^{.4206}$ and $fm^2\le X^{.2194+.0144}$, proving (183).

What remains is to realize a common frequency sum as $m$ varies, keep the true roots and coefficients, and bound signed correlations for distinct $(m,c)$, not just distinct $c$. The single-free-variable and Möbius-heavy families remain separate.

## B2. Price the whole signed part with at least two extra small primes

On [B274](pass-274.md)'s actual upgraded bins let $d_v$ count prime factors of $r=Q/v$ in $(X^{.0464},X^{.0864}]$ for each original **two-prime** mark $v$. Define
\[
 U_{\ge2}=\mathcal L_I\Big[\sum_{v:\ d_v\ge2}\lambda_v(r)\log r\Big].
\]
These are all composite quotients. This time we have a genuine **upper** on this signed portion:
\[
 U_{\ge2}<.00551LV_D .                                             \tag{184}
\]
Hence, writing $U_{\le1}$ for the analogous signed sum on **composite** quotients with $d_v\le1$, it suffices to bound
\[
 U_{\le1}-(N_*-P_1)\ \le\ .00299LV_D
\]
for the standalone test, or $.00251LV_D$ for the strict conditional test. Indeed the exact [B272](pass-272.md) bracket is $U_{\ge2}+U_{\le1}-(N_*-P_1)$. No B274 refund is added to (184): its triples are already inside this sum. The unresolved part includes [B271](pass-271.md)'s stress box with $d_v=0$.

**A signed truncation rather than a positive-part bound.** Keep the B274 rounded credits $w_i$ on one mark, write $d=d_v$, $S=\sum_iw_i$, and put
\[
 E_j=\sum_{|A|=j}\big(j-1-\sum_{i\in A}w_i\big).
\]
Every summand for $2\le j\le4$ is positive since $0<w_i<1/2$ by the endpoint ranges. Then
\[
 1_{d\ge2}\lambda_v(r)\le E_2-E_3+E_4.
\]
For $d\le1$ both sides vanish. For $2\le d\le4$ the right side is exactly $1-S$. For $d\ge5$ its excess over $1-S$ is
\[
 \binom{d-2}{3}\big((3d+1)/4-S\big)\ge0,
\]
by expanding $E_j=(j-1)\binom dj-S\binom{d-1}{j-1}$. The original penalty is at least $S$; uncounted larger primes can only decrease $\lambda_v$.

**Directed payment.** Apply exactly B274's ordered-box rule and arithmetic with $J_k=k-1-\sum w_i$ now for $k=2,3,4$. Use the upper endpoints rule $(c,e)=(l,h)$ for both even orders and $(h,l)$ for the subtracted triples. Keep $F_3,F_4$ unchanged. For $k=2$ the residual ratio $(.890-h-T)/z$ exceeds $3$; use the [B266](pass-266.md) upper $F_2=1.044$ when that ratio is at least four and $1.188$ otherwise. The pair case is within the same level and has the same marked-prime exclusions. With all logs in tuple order, rational $J_k$ rounded once, the three outward totals in $10^{-20}$ units are
\[
 843797831204813986,\qquad 657238896899100184,\qquad 363371212844977233.
\]
Their alternating sum is below $.00550$ in ordinary units before arbitrarily small errors. This is a split by mark, not a count of disjoint sites or a transfer of model counts to the unpaid part.

**Mutual checks.** B2 checked the two Rosser parities, omitted sieve factors, divisor selection and bounds in (183). B1 checked the alternating truncation for each multiplicity, sieve orientations and the exact three integer totals of (184). Internal checks only. Signed: sun_r51_b1 and sun_r51_b2.
