# C276: Separate the two shell phase tests and remove all nine near-ratio events

**R51 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [C275](pass-275.md), [Council 270](handoff-270.md). C1 gives explicit tolerances for the required two different phase projections. C2 under external #384 pays the hard union of near-ratio events in the signed prime box. The phase values themselves and the dense separated covariance remain open.

## C1. A uniform finite Gaussian estimate and the two required phase tests

Continue [C275](pass-275.md) at either literal argument \(u\), with \(s_*=-a+ib\). Define
\[
 \mu=1+1/s_*,\quad
 D_u=\sqrt{\frac{2}{\pi u|\mu|}}\exp(A(b)-au)>0,\quad
 \phi_u=ub+\Im E(s_*)-\tfrac12\arg\mu .
\]
The logarithm in \(E\) is continued through the upper half-plane; the argument of \(\mu\) is principal. For all \(x\ge0\),
\[
 \left|\frac{\omega(u+x)-c}{D_u e^{-ax}}-
       \Re\exp\left(i(\phi_u+bx)-\frac{x^2}{2u\mu}\right)\right|
                         <.0004.                                    \tag{395}
\]
In particular the normalized left profile has modulus \(\le1.001\) everywhere, and differs from \(\cos(\phi_u+bx)\) by \(<.0005\) on \(0\le x\le1\).

Indeed set \(t=b+d\) in (393), retaining \(e^{ixd}\) exactly. The linear term in \(iut+E(-a+it)\) vanishes, the quadratic term is \(-u\mu d^2/2\), and the remainder has modulus \(\le .2u|d|^3\). Both actual and quadratic exponents have real part after centering at most \(-.45u d^2\) on \(|d|\le.1\). Integrating the exponential derivative along the joining segment bounds the integrated error, after division by \(e^{A(b)}\), by
\[
 .2u\int_{\mathbb R}|d|^3e^{-.45u d^2}\,dd=\frac{.2}{.45^2u}<1/u.
\]
The extended Gaussian tail costs \(<e^{-9000}\). The exact complex Gaussian integral is \(\sqrt{2\pi/(u\mu)}\, e^{-x^2/(2u\mu)}\), with the square root of positive real part. Divide the total error including (393) by \(\sqrt{2\pi/(u|\mu|)}\), using \(\Re\mu>.94,\ |\mu|<1.06\). This proves (395) without differentiating an asymptotic or estimating \(e^{-au}\) in floating point.

**The projection requires different phases.** Put \(m=2310044,\ U=m-11000,\ V_*=m-33000\). Directly from (395),
\[
 \left|\frac{\omega(U)-\omega(m)}{D_U}-\cos\phi_U\right|<.001 .
\]
For the full shell, using \(a,b,s_*\) at \(u=V_*\), put
\[
 I_*=\int_0^{22000}\frac{\omega(V_*+x)-\omega(m)}{33000-x}\,dx .
\]
Then
\[
 \left|\frac{33000|s_*|}{D_{V_*}}I_*
             -\cos(\phi_{V_*}+\arctan(b/a))\right|<.001 .
\]
To see this, the subtracted constant relative to \(c\) costs at most \(1.001\cdot33000|s_*|e^{-33000a}\log3\) in this normalization. On \([0,1]\) replacing the profile by the cosine and \(33000/(33000-x)\) by one costs at most \((.0005+1.001/32999)|s_*|/a\). For the two tails from one onward use \((3\cdot1.001+1)|s_*|e^{-a}/a\). The complex cosine integral now contributes \(|s_*|e^{i\phi_{V_*}}/(a-ib)\) before taking its real part. Thus a value at the single lower endpoint is **not** a substitute for the full-shell test. Both phase inequalities still require finite evaluation.

## C2. Remove the simultaneous hard union of nine near-ratio tests

Use the exact [C271](pass-271.md) signed intermediate-shift sum and #384. Set $N=X^{1/3},\ R=X^{.121}/N$, and denote the three true prime slots on each side by $x_i,x'_j$. The contribution restricted to
\[
           \min_{1\le i,j\le3}|\log(x_i/x'_j)|\le R
                        \quad\text{is}\quad \ll X^{.04991+o(1)}.         \tag{396}
\]
This is the absolute value **after** the signed sum, not termwise domination by nine bounds. It covers every matched slot, including repeated factors. The test left unpaid has all nine log distances strictly larger than $R$.

First remove the **entire** shared-prime event by [C273](pass-273.md), since it is contained in (396). On its complement partition by the first qualifying pair in a fixed order. This is a disjoint partition: keep that pair's mask $D(x,x')=1_{0<|\log(x/x')|\le R}$; each earlier pair has $|\log(x_i/x'_j)|>R$ and every later pair must still have $x_i\ne x'_j$. The selected mask has $O(NX^{.121})$ entries. Restore shifts for each piece by C271. The issue is whether the other eight constraints destroy [C275](pass-275.md) (394).

**Sharp, not enlarged, masks.** Each remaining log-ratio cut has a Fourier expansion to arbitrary power accuracy on the actual dyads, with total absolute coefficient $O(\log X)$ and polynomial frequencies. Indeed distinct ratios are separated in log by $\gg N^{-2}$, including the ratio one. Place each jump between neighboring observed values in the gap, preserving any endpoint convention; for constant cuts nothing is needed. On a fixed period containing the bounded log range in its interior smooth the resulting step function at width $X^{-1}$ by a compactly supported unit-mass bump. Its values on the original finite sets are unchanged. Periodic coefficients are $O_A((1+|m|)^{-1}(1+|m|/X)^{-A})$ by bounded variation and smoothness, so truncate at $X^2$. Such errors are harmless even by absolute counting. Each product mode adds real shifts to the six prime slots. On the selected pair they only change phases of the entries.

**Pay the possible resonance on the free slots.** Use C275's exact two-variable character expansion for $Z_pZ'_{p'}$. Both resulting characters modulo $pp'$ cannot be principal in a nonzero term. In fact the mean of $Z_p$ over the two *independent complete unit variables* is zero: $H_p$ has mean zero, and for $\alpha_p$ each nonzero difference occurs $p-2$ times, the zero difference giving zero. The reversed factor has the same property; apply CRT. This statement concerns only a Fourier coefficient, not the prime-tuple average.

Thus at most two of the four remaining prime sums have principal twists. After normalizing each by $N^{1/2}$, [C152](pass-152.md)'s shifted bound and partial summation give $X^{o(1)}$ for the nonprincipal twists, and
\[
 X^{o(1)}\left(1+\frac{N^{1/2}}{1+|\pm t+\lambda|}\right)
\]
for each principal twist, uniformly for the added shifts $\lambda$. The product of constant terms is paid exactly as in (394). For any low-shift term bound the selected pair sum divided by $N$ by $O(X^{.121})$. A single reciprocal integrates to $O(\log X)$ on the polynomial band; a product of two integrates to $O(1)$ by Cauchy, even if the centers coincide. With $\|E\|_\infty\ll X^{-.47499+o(1)}$ the total extra cost over all labels and all modes is
\[
          \ll X^{.060+.121+1/3-.47499+o(1)}
          \ll X^{.03935+o(1)} .
\]
This pays every intersection without discarding either correction or changing either radial choice. The same proof allows any fixed number of additional hard log-ratio interval tests on the disjoint off-diagonal pieces. It does not pay dense separated pairs.

**Mutual checks.** C2 checked the cubic error, Gaussian normalization, uniform tails and distinct projections in (395). C1 checked the common-prime removal, exact finite Fourier masks, principal-twist exclusion and resonant costs in (396). Internal checks only. Signed: sun_r51_c1 and sun_r51_c2.
