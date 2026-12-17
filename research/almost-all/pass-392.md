# A392: An occupied signed raw-tail sector and a fee-safe actual input change

**R63 Persistent. 50/100 (+0).** The original signed C134 fee on true same-offset candidates remains open. This pass distinguishes actual raw arithmetic from the projected exterior. No strict high-by-long conclusion, prescribed prime witness, or every-start result. External #384 only, not #003.

## A1. A real occupied negative raw-tail sector on the original candidates

Use the literal $P=n+k$ prime, $Q=n+k^2$, $V=(2M,2.1M]$ and the original $C_n$. Take $T=X^{.00010}$, and let $\mathcal S_p$ be the split primes at $-n$ in $(X^{.000025},X^{.00005}]$ not dividing $n(n+1)$. Force one true $p\in\mathcal S_p$ to divide $Q$ and sieve away all other primes through $T$ on the actual true-$P$ sites. Each such $p$ gives exactly two true unit roots. At squarefree modulus $d\le X^{.02480}$ from the remaining prime list, CRT and #384 prime AP at the fixed endpoints give main $I f_{p,n}f_{d,n}$, $I=\int_Vdu/\log(n+u)$, with error $X^{.5+o(1)}2^{1+\omega(d)}$. Here the $f$ are the actual unit-root frequencies of [A383](pass-383.md), extended multiplicatively on squarefree moduli.

The [dimension-two upper/lower sieve](https://doi.org/10.1016/0022-314X(88)90046-7) has positive lower factor and bounded upper at log level/log $T=248$. The true local product condition follows from $f_2=0$, $f_3\le1/2$, and $f_{\ell,n}\le 2/(\ell-1)$ by Mertens. The combined AP remainder, including divisor weights, is $X^{.5+.02480+.00005+o(1)}=X^{.52485+o(1)}$. The main for each label is comparable to $I f_{p,n}V_n(T)/(1-f_{p,n})$, with $V_n(u)=\prod_{\ell\le u}(1-f_{\ell,n})$. Uniform #384 character PNT above $z$ gives $\sum_{p\in\mathcal S_p} f_{p,n}=\log 2+o(1)$ and $V_n(T)/V_n(z)=(1+o(1))\log z/\log T$, excluding only $O(1)$ large bad prime factors. The label is unique on a surviving real site.

All these sites are already $z$-rough, since the marked $p>z$ and they have no other divisor through $T$. Here every actual factor exceeds $X^{.000025}$, so **any** violation of squarefreeness or the $n+1$ gcd lies in the large-label anomaly classes of [A388](pass-388.md). Those cost $O(X^{.524985+o(1)})$ actual offsets on the original rough carrier, negligible relative to the candidate count. This does not extend that anomaly bound to all small-prime failures on general rough rows. By the existing candidate lower and A383 rough upper, the surviving actual sublist $\mathcal S\subseteq\mathcal C_n$ has size $\asymp C_n$: each $Q$ there is squarefree composite, with exactly the one marked prime $p$ through $T$. This does not give occupancy on the different C390 guard above $N$.

On each genuine $Q$ of $\mathcal S$, the raw identity
\[
 \Lambda(Q)=\sum_{d\mid Q}\mu(d)\log(Q/d)
\]
has exactly the $1,p$ terms through $T$, with sum $\log p$. Since $\Lambda(Q)=0$ there, the original signed tail above $T$ is **exactly $-\log p$**. The occupied sublist therefore contributes negatively with magnitude $\asymp LC_n$ to this real raw divisor tail, not $o(\lambda C_n)$. An argument dropping this sector by an absolute smallness claim cannot meet the fee; cancellation must account for it and the other true sectors. This is not a sign of the full raw tail or its Fourier exterior, and does not establish the original signed comparison.

## A2. Pay a true larger-slot prime-power substitution also under the widened projector

On [C390's smooth unbalanced split-semiprime input](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ab3db723b8286f218d739faf31886a71a1fdeca2/research/factor-geometry/pass-390.md), keep its original $R=X^{.349}$, $N=X^{.35001}$, real $\chi_D$ split indicators and actual $C_*$. Restrict the smaller **true prime** to $N<p\le X^\alpha$, $\alpha=.3515$, and keep the actual order $p<r$ and smooth factors. Pairing the ordered roles gives log coefficient $\log(pr)$. Replace only the larger prime indicator by $\Lambda(r)/\log r$. The exact global difference $\Delta$ is supported on $y=p u^j$ with true prime $u$, $j\ge2$, and the same actual smoothing and split flags. No substitution in the smaller slot or other bands.

On literal squarefree $C_*$ the raw difference is zero. Even on the wider actual true-$P$ rows of A391, a true divisor $u^j\mid Q$ cannot have $u\mid n$ (otherwise it divides $k$ and the larger prime $P$). The at-most-two unit roots modulo $u^j$ (at most four at 2) with $N<u^j\ll Y_0/N$ give incidence upper
\[
 \ll X^{o(1)}(M/\sqrt N+\sqrt{Y_0/N})=X^{.350005+o(1)}
\]
by summing $1+M/u^j$ over powers; the remaining weights and divisor multiplicities are subpower. This pays the raw change with arbitrary bounded physical weights.

The **full widened** bank at fixed $R$ also retains the [A381](pass-381.md) squared carrier saving $X^{-.17601+o(1)}$. In its complete-numerator proof the per-$q$ cost is
$s(q)(q W^*(q)/Y_0+1/M)X^{o(1)}$, with $s(q)$ the largest square-divisor root. The actual C381 widths obey $q W^*(q)/Y_0\le X^{-.26282}/q$, so the width sum fits by $\sum_{q\le R}s(q)/q\ll L^2$ and the spacing cost is still $R/M$. The distinct arcs give a bounded multiplier. The global correction has at most $M X^{\alpha/2+o(1)}$ representations by summing $(Y_0/p)^{1/2}$ and the logarithmically many powers, and each output coefficient is subpower. Thus $\|\Delta\|_2\ll M^{1/2}X^{\alpha/4+o(1)}$. With the single carrier saving on any actual bounded site test, Cauchy bounds the full projected correction by
\[
    M X^{-.088005+\alpha/4+o(1)}
       =X^{.52488+o(1)}=o(\lambda C_n).
\]
Consequently both raw and projected changes fit the actual fee on this physical band. This buys the substituted analytical input, **not** a bound for its signed exterior, the rest of $b_{\rm sm}$, or a replacement of the smaller prime slot. The C390 guarded comparison is still open and this is not a credit against A1's separate raw divisor tail.

**Mutual checks.** A1 checked A2's true power support, raw root bound, actual widened-bank norm and fee. A2 checked A1's genuine lower-sieve occupancy, anomaly loss and exact raw signs. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.
