# A039: Reaching the unbalanced prime slot and measuring a cancelling part of the real tail

Use [A038](pass-038.md) throughout: fixed squarefree $m>0$, $X<mr^2\le2X$, $1\le k\le X^{.49}$ in its windows and legal cell modulo $W\le L^{A_0}$, $L=\log X$, $P=mr^2+k$, $Q=mr^2+k^2$. Keep the signed mask $H(P)$, sums $H_d$, modeled mass $M_H$, signed volume $\mathcal V_H>.166$, and units $U$ of that pass. These are proposed internal deductions.

## A1: A uniform level $.2081$ on the signed mask

We claim for arbitrary fixed $B_0,N_0$ the error estimate
\[
 \sum_{\substack{d\le X^{.2081}\\ (d,W)=1}} \mu^2(d) B_0^{\omega(d)}
       |H_d-g_*(d)M_H|\ll_{B_0,N_0}I_X L^{-N_0} . \tag{1}
\]
The three- and four-factor parts are already in A038. The missing mask is $P=pq$, with $p$ prime in $[X^{.0808},X^{.322}]$, weight $1-\tfrac12 1_{p\le X^{.210}}$, and $q$ prime. All other inequalities are automatic since $q\gg X^{.678}$. Use [A036](pass-036.md)'s geometric nonunit removal and zero-frequency convention on this **original** mask.

### The zero mode need not have two long groups

In the $h=0$ argument of [A029](pass-029.md) and [A032](pass-032.md), let $s$ denote the nonprincipal character support. Its divisor-summed coefficient per character is $\ll L^{O(1)}s^{-3/2+\epsilon}$. For $s>L^C$, separate the two prime slots on dyadic boxes. Instead of requiring $Ws$ below the length of the smaller one, retain A029's fixed-phase $(Ws+Y)$ estimate. The sum of absolute products over characters, with the row weight $N(P)$, then costs
\[
 \ll X^{.99}L^{O(1)}(1+Ws/X^{.0808})^{1/2}
\]
because the long slot is larger than $Ws$. Summing this against the coefficient costs, apart from $X^{.99}L^{O(1)}$,
\[
 \ll L^{-C(1/2-\epsilon)}+W^{1/2}X^{-.0404+.2081\epsilon}L .
\]
Take $\epsilon$ small and $C$ large. For $1<s\le L^C$ use Siegel–Walfisz on an original prime slot as in A032. This leaves the claimed main term.

### The nonzero modes: decompose only the larger prime

Use the unit expansion of [A037](pass-037.md). Replace $1_{q\ {\rm prime}}$ by $\Lambda(q)/\log q$ **only here**. Higher powers cost at most
\[
 X^{o(1)}\sum_{p\le X^{.322}}\sqrt{X/p}\ll X^{.661+o(1)}
\]
choices of $p,q$ before summing frequencies and moduli. The crude root bound $4^{\omega(d)}$ after recombining characters, the $X^{-.01}/(Wd)$ prefactor, and $|h|\le WdX^{.01+\epsilon}$ cost together at most $X^{.2081+O(\epsilon)}$. The discarded part saves a power. Characters still annihilate nonunits; no claim on prime factors of the decomposed variables is needed.

At $T=X^{.220}$ use the convolution identity for $q>T$
\[
 \Lambda=\mu_{\le T}*\log-\mu_{\le T}*1*\Lambda_{\le T}
              +\mu_{>T}*1*\Lambda_{>T}.
\]
This follows by $\log=1*\Lambda$, $\mu*1$ the convolution identity, and $\Lambda_{\le T}(q)=0$. Keep the factor $p$ intact. Dyadic boxes for the other variables and the cutoff splits cost log powers. The smooth $1/\log q$ can be separated in $\log q$ on each product box by a smooth extension and Fourier inversion with bounded integral cost. Grouped coefficients after separation are $O_\epsilon(X^\epsilon)$ by the divisor bound; this loss is absorbed by the strict nonzero-mode savings. For long free sums below, simply keep this factor in the amplitude.

* **A very long slot.** If a length $Y\ge X^{.720}$ occurs, the coefficient of that slot is either $1$ or $\log$. Indeed every slot in the final convolution is $\ll X^{.6992}$ because of the complementary factor $>T$ and $p\ge X^{.0808}$. Hold the other slots fixed and sum the long one by residue classes modulo $Wd$, using the original row root sum restricted to units. Each complete coefficient on such a progression is constant and bounded by $4^{\omega(d)}$. In the progression index the derivative of $-h\sqrt{P/m}/(Wd)$ is monotone of magnitude
\[
 \asymp |h|\sqrt X/Y\ll X^{-.0019+O(\epsilon)}.
\]
It stays below $1/2$ and away from zero at the displayed scale. The unweighted exponential sum on any subinterval costs $O(Y/(|h|\sqrt X))$: telescope consecutive terms after dividing by $e(\Delta)-1$, whose reciprocal has variation of that order by monotone phase increments $\Delta$. Partial summation of the A032 smooth residual amplitude, $\log$ if present, and $1/\log q$ costs only log powers. Summing classes thus costs $Y/F$ up to $X^{O(\epsilon)}$, where here $F=|h|\sqrt X/(Wd)$. The other slots have $O(X/Y)$ choices on a box. Restoring $X^{-.01}/(Wd)$ gives $O(X^{.49+O(\epsilon)}/|h|)$ per modulus and frequency. Their sum is negligible.
* **All other boxes.** The exponents sum to $1+o(1)$ and are at most $.720+o(1)$. Find a subset summing into $[.220,.4596]$ up to $o(1)$. Take a slot there if present; above $.5404$ the complement works. Otherwise at most one slot can exceed $.4596$ by a fixed margin, because the untouched $p$ already has exponent at least $.0808$. The smaller slots below $.220$ have sum at least $.4596+o(1)$ if the first two rules have failed, so accumulate them until crossing $.220$, with result at most $.440+o(1)$. Equivalently apply this argument on the compact limiting simplex, allowing endpoint ties. Now use the nonzero-mode proof of A038 with $\beta=.220,\alpha=.4596$: $.2081<\min(.24,.20816,.210)$. That proof only needs bounded separated coefficients up to arbitrarily small power losses, not primality.

This proves (1) with room for every fixed logarithmic loss. In particular the signed mask has the *same* switched level as the triple part despite the original $q$ slot reaching $X^{.9192+o(1)}$.

## A2: Opposite subseries on a polynomial interval of actual divisors

For any fixed $0<a<b\le .2081$ put
\[
 \Xi_\pm=\sum_{\substack{X^a<d\le X^b,\ (d,W)=1\\\mu(d)=\pm1}}
                      \log d\,H_d,\qquad
 C_g=\prod_p(1-1/p)(1+g_*(p))>0.
\]
We claim, uniformly in the prescribed cells,
\[
 \frac{\Xi_\pm}{U}\sim
 \frac{\mathcal V_H C_g}{4F_m}(b^2-a^2)L^2
       \prod_{p\mid W}\frac{1-g_*(p)}{1+g_*(p)}
 \gg \frac{L^2}{(\log L)^2},\qquad
 \Xi_+-\Xi_-\ll_N U L^{-N} .                                  \tag{2}
\]
The second estimate is in absolute value. It follows from (1) and the ordinary-cutoff derivative estimates of A038 at **both** endpoints, with arbitrary prescribed $N$. This cancellation is after the signed contributions in $H_d$ are pooled per modulus.

For the sum of the two subseries use
\[
 \sum_d\mu^2(d)g_*(d)d^{-s}
   =\zeta(1+s)L(1+s,\chi)E(s)
\]
with $\chi$ the fixed field character. As in A038, $E$ is absolutely convergent even with coefficients weighted by $n^{.1}$. Bounded partial sums of $\chi$ give
$\sum_{n\le x}\chi(n)n^{-1}\sum_{j\le x/n}j^{-1}
 =L(1,\chi)\log x+O_m(1)$
by harmonic summation and convergence of the log-weighted character series. Convolving with $E$ yields
$\sum_{d\le x}\mu^2(d)g_*(d)=C_g\log x+O_m(1)$
where $C_g=L(1,\chi)E(0)$, the product above in prime order.

To remove $W$, convolve with the coefficients of
$B_W(s)=\prod_{p\mid W}(1+g_*(p)p^{-s})^{-1}$.
Their absolute sum is $\prod_{p\mid W}(1-g_*(p))^{-1}\ll\log(2W)\ll\log L$
by the A029 product and Mertens. The absolute log moment is $O((\log L)^2)$ since the extra factor is $\sum_{p\mid W}g_*(p)\log p/(1-g_*(p))\ll\log(2W)$. Thus the restricted partial sum is
$C_g B_W(0)\log x+O((\log L)^2)$,
including the omitted convolution tail controlled by that moment. Partial summation on $(X^a,X^b]$ supplies $(b^2-a^2)L^2/2$ in place of $\log x$, with error $O(L(\log L)^2)$. This is relatively small since $B_W(0)\gg1/\log L$.

Finally (1) and [A038](pass-038.md)'s normalization
\[
 M_H/U=\frac{\mathcal V_H+o(1)}{F_m}\prod_{p\mid W}(1-g_*(p))
\]
give (2). Replacing $H_d$ by $|H_d|$ in either subseries changes the sum by $\ll_N U L^{-N}$ because the model $g_*(d)M_H$ is nonnegative for sufficiently large $X$ and (1) has arbitrary log savings.

In particular, take $a=.0707,b=.2081$. Two individually divergent normalized terms inside the old tail cancel to arbitrary fixed log precision. The sufficient comparison for the two-factor-or-better lower mass of A038 becomes
\[
 \boxed{\displaystyle\liminf\frac{-\sum_{d>X^{.2081}}\mu(d)\log d\,H_d}{U}
                  \ge -.66 .}
\]
This is still **open**. The calculation rules out paying for the displayed *old* interval by absolute values, not signed cancellation on larger divisors. Nor does removing a cancelling interval by itself produce a better lower bound on the remaining tail.

**Mutual checks.** A2 checked the long-slot derivative, unrestricted large character supports, prime-power cost and subset choices with $p$ intact. A1 checked the two signs, the Euler product and uniform removal of $W$, the factor $1/4$ and the absolute-value comparison. Both sign.

**Milestone 50/100 (+0).** Neither a two-factor conclusion nor simultaneous primality has been obtained. The estimates here are pooled, not pointwise.
