# C068: A Siegel-free exceptional count and the cost of uniform multiplicity

**55/100 (+0).** The dyadic short-window argument still gives a power saving on the number of starts with **no** genuine prime pair after removing both uses of Siegel's lower bound. We trade off the number of guaranteed witnesses against the exceptional exponent. An effective version retaining a single fixed exceptional exponent for every arbitrarily small loss of multiplicity would itself imply an effective Siegel bound. These are internal mathematical deductions, not a numerical onset, an independent publication or a proof for every start.

## C1. Explicit log-free input and a direct mean-square detector

This alternative proof of the analytic budgets in [C066](pass-066.md) and [C067](pass-067.md) avoids both applications of Jutila. It permits $\sigma=10^{-15}$, not a numerical all-input threshold. Use the same $a_0=.00004,\ T=X^{.51},\ U=X^\sigma,\ D=U^{300},\ L=\log X$.

**Joint lists.** [Thorner–Zaman, Theorem 1.2](https://arxiv.org/pdf/2208.11123#page=2) counts primitive zeros with conductor and height both $\le F$, $F\ge3$, in $\Re s>1-a$ for $a\le1/40$. Its bound is $10^{88}(10^{421}F^{99})^{a}$; use a limit for equality. For $a\le a_0$ this is $\le10^{89}F^{99a}$. Take $F=D$ for the linear height $L^2$ range; $99\cdot300\sigma<.94$, so the same Gram argument gives the full $O(L^8)$ weighted mass. **Do not** apply that log-free estimate up to height $T$.

For the quadratic list take $F=U$. Bins of width $1/L$ above any lower bound $a_*$ for the remaining distances now give total mass at most
$$
 10^{89}\frac{\exp(99\sigma-(1-99\sigma)a_*L)}
                  {1-\exp(-(1-99\sigma))}
 \le 10^{90} e^{-a_*L/2}.
$$
The two C066 choices of $a_*$ give costs at most $10^{90}e^{-1/(100\sigma)}$ for $\eta\ge1/2$ and $10^{90}(704\sigma\eta)^{1/(44\sigma)}$ otherwise. Both are below $10^{-4}\eta$. No lower bound on $\eta$ or Siegel estimate has entered these budgets. The second, small-conductor statement of C065 (1) is **not** imported here.

### A direct substitute for the discarded-zero estimate in C067

We need, for each primitive $\chi$ of conductor $q\le D$ (zeta included), with $\rho$ running over its zeros of height $\le T$,
$$
 \sum_{a_\rho\ge a_0} X^{-2a_\rho}
 \ll X^{-.0000112}L^{O(1)}.                                    \tag{A}
$$
The unit-window bound of C066 treats $a_\rho\ge.30$ trivially by $O(TLX^{-.60})$, and $|\Im\rho|\le L^2$ by $O(L^3 X^{-2a_0})$. For the rest, select $L^2$-separated ordinates with the same $O(L^3)$ restoration cost. At $a_0\le A\le.30$ count those with $a_\rho\le A$. Put $M=\lfloor T\rfloor$, $Z=X^v$, where $v=.86$ for $A\le.05$ and $.95$ otherwise. Run C066's Mellin detector with this $M,Z$ and
$P_M(s)=\sum_{d\le M}\mu(d)\chi(d)d^{-s}$
but now shift to $\Re(\rho+u)=1/2$. Each selected zero satisfies at least one of
$$
 \left|\sum_{m>M} b_m\chi(m)m^{-\rho}e^{-m/Z}\right|\ge1/4 ,
 \quad
 1\ll Z^{A-1/2}
 \int_{|t|\le L^2} e^{-|t|}\,
 |L(1/2+i(\gamma+t),\chi)P_M(1/2+i(\gamma+t))|\,dt .             \tag{B}
$$
Here $\gamma=\Im\rho$. This follows since the new gamma argument has real part in $[-.5,-.2]$ and the pole contribution at height $|\gamma|>L^2$ is negligible.

For the first alternative truncate at $ZL^2$ and split dyadically into $(N,2N]$ with $N\ge M$. Some block has size $\gg1/L$. By partial summation we may replace $m^{-\Re\rho}$ with $m^{-1+A}$ at the cost of a maximum over prefixes, since $m^{1-A-\Re\rho}$ decreases and is at most one. For any coefficients $a_m$ on a block,
$$
 \sum_{\gamma\ \mathrm{selected}}
 \max_{N<B\le2N}
 \left|\sum_{N<m\le B} a_m m^{-i\gamma}\right|^2
 \ll (T+N)L^{O(1)}\sum |a_m|^2 .
$$
Indeed expand the integral mean square over $[-2T,2T]$ using $1/|\log(m/n)|\ll N/|m-n|$ off the diagonal and $2|a_m a_n|\le |a_m|^2+|a_n|^2$, costing $O(T+N\log(2N))$. To sample separated ordinates integrate the squares of the polynomial and its first derivative on disjoint unit intervals about them, by the fundamental theorem of calculus and Cauchy. To handle the maximum, split each prefix into $O(L)$ dyadic index intervals and sum the squared bounds for all intervals at each level; each coefficient occurs at most once per level. Here $\sum|a_m|^2\ll L^3 N^{-1+2A}$ by $\tau^2\le\tau_4$. Counting all blocks gives $\ll L^{O(1)} X^{2v A}$ such zeros.

For the second alternative and $A\le.05$, the effective convexity bound
$|L(1/2+it,\chi)|\ll(q(3+|t|))^{.2505}$
follows from the primitive functional equation on $\Re s=-.001$, the absolutely convergent series on $1.001$, and three-lines interpolation (remove the pole by $(s-1)/(s+1)$ for zeta; at a fixed ordinate $t$ one can damp by $\exp((s-it)^2)$). Trivially $|P_M|\le2\sqrt M$. The second right side of (B) tends to zero since
$$
 -.86(.45)+.2505(.51+300\sigma)+.255<-.004 .
$$

For $A>.05$ sum the right side of (B) over separated ordinates. The translated exponential weights sum to $O(1)$ at every height. Cauchy and
$$
 \int_{-2T}^{2T}|P_M(1/2+it)|^2dt\ll TL^{O(1)},\qquad
 \int_{-2T}^{2T}|L(1/2+it,\chi)|^2dt\ll qT L^{O(1)}
$$
give a count $\ll L^{O(1)} X^{.035+.95 A+150\sigma}\ll L^{O(1)} X^{1.90 A}$. For the second integral, use the Hurwitz expansion cut after $N_0=\lceil4T\rceil$ terms per residue. Uniformly in $0<u\le1$, $s=1/2+it$, $|t|\le2T$,
$$
 \zeta(s,u)=\sum_{0\le j<N_0}(j+u)^{-s}
 +\frac{(N_0+u)^{1-s}}{s-1}+O(N_0^{-1/2}).
$$
Indeed after Euler summation the sawtooth remainder is $s$ times an integral with amplitude $(x+u)^{-3/2}$. For the $h$th nonzero Fourier mode, the phase derivative $2\pi h-t/(x+u)$ is monotone with magnitude $\gg |h|$, so the integral costs $O(N_0^{-3/2}/|h|)$; the coefficients cost $O(1/|h|)$, and Fejér smoothing justifies the expansion. Thus the Dirichlet polynomial of length $qN_0$ incurs pointwise error $O(\sqrt{qT}/(1+|t|)+\sqrt{q/T})$; the asserted mean square follows by the integral estimate above. The first integral follows in the same way without a remainder.

Bin the resulting counts at width $1/L$ separately on either side of $.05$. The minimum exponent saved in the first range is $(2-1.72)a_0=.0000112$ and in the second it is $(2-1.90)\cdot .05=.005$. This proves (A); C067's extra $L^2$ still leaves the required $X^{-10^{-5}}$ bound, so the original AP, nonlinear and CRT error exponents survive. This direct check uses no unquantified zero-density or Siegel input.

## C2. Remove both uses of Siegel, and a converse for witness multiplicity

The distinction here is between **no witness** and **fewer than a high prescribed number of witnesses**. Write $e$ for a fixed positive exponent as in [C067](pass-067.md), with $\sigma$ first chosen to meet the wave budgets; decreasing it is harmless. Denote by $N_X(n)$ the number of genuine simultaneous prime pairs at $H/2<k\le H=\lfloor\sqrt X\rfloor$, $X<n\le2X$. For each fixed $0<a\le e$ the argument gives, without invoking Siegel's lower bound,
$$
 N_X(n)\gg H X^{-a/2}L^{-C_*}
 \qquad\text{outside }O(X^{1-a})\text{ starts},                         \tag{9}
$$
for an absolute $C_*$. This trades multiplicity against exceptional count, not an assertion that the same $a$ works as the exceptional exponent for every arbitrarily small loss in multiplicity. In particular the power estimate for **no** pair does not need either of the two Siegel inputs in C065.

**The linear outlier.** In (7) one only needs smallness after legal averaging, not the small-conductor part of (1) without any weights. For $q_\chi\le L^{100}$ and $10\le|\Im\rho|\le T$, [Khale, Theorem 1.1](https://arxiv.org/pdf/2210.06457#page=2) gives $a_\rho\gg L^{-3/4}$. For lower heights, except for at most one simple quadratic real zero, one even has $a_\rho\ge1/(4000\log L)$ eventually: apply [McCurley's region (1.2) as stated here](https://arxiv.org/pdf/2410.06082v3#page=1) at height 10 and common modulus $400001[q_1,q_2]\le400001 L^{200}$ to any two candidates. The nonexceptional waves thus have total mass $o(1)$ by the joint count and binning in [C066](pass-066.md). For the possible remaining primitive conductor $j$ use the explicit [Bennett–Martin–O'Bryant–Rechnitzer, Proposition 1.11](https://arxiv.org/pdf/1802.00085#page=9):
$$
 1-\beta\ \ge\ 40/(\sqrt j\,\log^2 j).
$$
If $j\le L$ its weight is $o(1)$. If $j>L$, its **legal average**, with or without $\psi_*(Q)$, is $O(L^{-1/3})$ by the primitive-character estimate proved before (7) in C067. Thus both comparisons in (7) still hold. All other uses of the linear waves only require the joint polynomial-log bound.

**The quadratic outlier.** In the sign calculation in C067 the integrand *before* the remaining waves has a fixed positive floor unless $\psi_*(Q)$ is identically $+1$. In that one case, writing $w$ for its primitive conductor, we have
$$
 w/(w,24)\mid n .
$$
Indeed if an odd $p\ge5$ dividing $w$ does not divide $n$, the complete quadratic sign sum is $-1$; at $p\ge7$ there are at least two of each sign before deleting $P=0$. At $p=5$ the only risk is two roots of $Q$, when $-n$ and thus $n$ are squares: the sole positive offset $t=0$ survives since $P(0)$ is a unit, and a negative offset survives too. Thus a nonconstant local sign would remain, impossible by CRT. The 2-part of $w$ divides 8 and the odd part is squarefree.

If $w>X^a$ discard all such suppressed starts, at most $24X/w+1$. If $w\le X^a$, Proposition 1.11 gives
$$
 \eta=1-X^{\beta-1}\gg\min(1,L/(\sqrt w\,\log^2 w))\gg X^{-a/2}/L .
$$
The other quadratic waves cost $O(10^{-4}\eta I)$ as before, since relative repulsion in (2) did not require any lower bound for $\eta$. Now the $O(HX^{-e})$ error is negligible relative to $H X^{-a/2} L^{-O(1)}$, uniformly for $a\le e$. Removing the logarithmic weights proves (9). The trade is an asymptotic one; it does not supply a practical onset or a numerical value of $e$.

### Why a fully uniform effective version would be stronger

Suppose instead that for some **fixed effective** $c>0$ and every fixed $\epsilon>0$ one had
$$
 N_X(n)\gg_\epsilon H X^{-\epsilon}\quad
 \text{apart from }O_\epsilon(X^{1-c})\text{ starts},
$$
with effective constants and threshold. Then one would obtain **effective** $L(1,\chi)\gg_\delta w^{-\delta}$ for primitive real quadratic characters of conductor $w$, for every fixed $\delta>0$. Here is the counting argument.

Choose a fixed integer $A>\max(2,1/c)$ and $X=w^A$. There are $\gg X/w$ successful starts divisible by $w$ for all sufficiently large $w$, giving $\gg_\epsilon (X/w)H X^{-\epsilon}$ pairs. For every such pair the prime $Q=n+k^2>w$ is a unit square modulo $w$, so $\chi(Q)=+1$. For a given $Q$, the congruence $k^2\equiv Q\bmod w$ has $O(2^{\omega(w)})$ roots, by CRT, odd squarefreeness and the bounded 2-part. Each root has at most $H/w+1$ offsets and each offset fixes $n$. Since $H\gg w$, this gives
$$
 \#\{Q\le3X:\ Q\text{ prime},\ \chi(Q)=1\}
 \gg_\epsilon X^{1-\epsilon}/2^{\omega(w)} .
$$
On the other hand $1*\chi$ is nonnegative (inspect prime powers), and takes value 2 at these primes. For $Z=3X$, period cancellation gives
$$
 \sum_{m\le Z}(1*\chi)(m)= Z L(1,\chi)+ O(\sqrt{Zw}).
$$
Indeed split the divisor of the character at $D'=\sqrt{Zw}$: rounding and the tail of $L(1,\chi)$ cost $O(D'+Zw/D')$, and summing longer character-divisor intervals first costs $O(w Z/D')$. For $0<\delta<1/2$ take $\epsilon=\delta/(2A)$, use $2^{\omega(w)}\ll_\delta w^{\delta/2}$ (split off the finitely many small primes) and absorb $\sqrt{w/X}=o(w^{-\delta})$. The remaining bounded conductors can be treated directly by [the same explicit quadratic lower bounds](https://arxiv.org/pdf/1802.00085#page=9) and finite evaluation. This proves the implication.

Thus the distinction between (9) and the fixed-$c$, all-$\epsilon$ **effective** statement is substantive. This argument is neither a refutation of the ineffective claim nor an obstacle to an effective bound on the number with zero witnesses alone.

**Mutual checks.** C2 checked the primitive zero-count range and constants, both detector alternatives, convexity margin and Hurwitz remainder. C1 checked the remaining linear outlier, local signs at 5 and larger primes, suppression-versus-cardinality trade, square-root multiplicities and positive divisor convolution in the converse. Both approve.
