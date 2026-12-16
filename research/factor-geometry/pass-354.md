# C354: Signed export certificate and genuine four-product counts

**R59 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [C353](pass-353.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Bound the favorable export through forty actual small factors

Use [C351 (540)](pass-351.md)'s original $F$, $s$ and $\mathcal H$. Let $m$ be the number of small $y$ factors in [C322 (482)](pass-322.md). The relative limsup satisfies
\[
 \limsup_{X\to\infty}\frac{1}{B}\sum_{\mathcal H:s>0,\ 3\le m\le40} F(-C)_+
                   \le 72488\cdot10^{-9}.                            \tag{546}
\]
The opposite sign from [C323 (484)](pass-323.md) matters. A favorable $C$ needs an **odd** subset in (482). Put $n'=m-1$ and $K_{n'}=\max_{j\ {\rm odd}}\binom{n'-1}{j}$. The same random-chain argument at each unsmoothed point gives $(-C)_+\le 2J x_1 K_{n'}$ after averaging. For instance $K_3=2$ at $m=4$, whereas the even antichain there costs one.

Designate a genuine band prime. Since $s\ge1$ and this is a positive upper, summing over all such choices is permitted. The marked mass is $\log(1024/1023)<1/1023$ and its [C329](pass-329.md) weight is zero. The other $n'$ marks use $1/n'!$ after removing the order, not $1/m!$. Keep all $m$ original exclusive quadratic conditions, the $q$ mark and the joint square at $.25199$ off them. Nonzero support still forces the large $P,y$ labels by (482), the product of the $m$ primes still fits $X^{.010}$, and boundedly many designations do not change $.011+.010+2(.25199)=.52498$. Thus [C321](pass-321.md)'s prefactor $6.11$ applies; only after rounding enlarge the harmonic integral.

**Integer replay.** Use $d=.010/512$, $k=\lfloor x/d\rfloor$ and [C323](pass-323.md)'s clipped first bin and odd-series upper $v/10^8$. The sum of the other indices is $\le409$ since the forced prime has log $>102.3d$. The true minimum is at most $d\min(k_{\min}+1,103)$ since the designated prime log is at most $102.4d$. Run C329's degree-two moment recursion on these other labels with index cap 409, orders through 39, and factor $\min(k+1,103)$ instead of $k+1$ on the increment of $72900D-540E+F_2$. Each squared assignment is nonnegative before enlarging its mass. In this notation $A[2]=184059312505180616662888$. The exact sum
\[
 \sum_{n'=2}^{39}\left\lceil
 \frac{10^9(611)K_{n'} A[n']}{10000\cdot512\cdot1023\cdot72900\cdot n'!\cdot10^{8n'}}
 \right\rceil=72488
\]
begins $14727,11375,5558,2631$. This proves (546) without assuming the position of the forced prime among the sorted factors. The tail and the exact joint comparison follow separately.

## C2. Match the same physical difference with every outer separation intact

Fix [C353 (545)](pass-353.md)'s $p$. There are
\[
 \gg \frac{X D_0 H_0}{p L^{12}}                                    \tag{547}
\]
ordered quadruples in the **actual** $\mathcal D$ of [C350 (539)](pass-350.md), with $(U,W)\in\mathcal O$, $U-R=W-T=d\ne0$, $p\mid d$, $|d|\le D_0$ and $|U-W|\le H_0$. Here $D_0,H_0$ are [C352](pass-352.md)'s fixed caps.

**Second Cauchy step.** Group the retained pairs in (545) by the signed integer $d$ and the interval of length $H_0$ containing $U$ in a fixed partition. There are $O((D_0/p)(X/H_0))$ groups. Summing squared counts gives (547) before the remaining deletions, with pairs in the second copy denoted by $(W,T)$. The first product $U$ and $d$ determine the second product $R$; likewise $T=W-d$. Use distinct product pairs here, i.e. a lower on the original positive multiplicities. This count does not assume independence between the two lists.

**Cross-side and sharp cuts.** For each fixed $U,d$ the strict lower lag excludes $O(X^{.52493})$ choices of $W$. The upper lag holds automatically since $H_0<X^{.52518}$. A cross-side violation, including a shared prime between $U,W$, forces $W$ or $W-d$ to have one of $O(X^{.01875+o(1)})$ prime divisors neighboring the at most six fixed slot primes of $UR$ in the allowed graph. This costs
\[
 \ll X^{.01875+o(1)}(1+H_0/N)
\]
integers, with no further distribution input. The sum of the two costs is $o(H_0/L^{12})$, and there are at most $O(X D_0/p)$ first pairs. All within-side restrictions were already enforced in **both** copies of (545). Thus (547) follows. Summing over $p$ still needs the actual weight and a multiplicity check; no signed upper on (539) is asserted.

**Mutual checks.** C2 checked the forced-minimum cap, factorial, odd antichain and independently replayed the 72488 certificate. C1 checked the second Cauchy step, strict lag and genuine cross-side deletions. No shared credit. Signed: sun_r59_c1 and sun_r59_c2.
