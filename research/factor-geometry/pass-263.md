# C263: The first roughness crossing and an explicit high-overlap prime sum

**R50 Persistent. 55/100 (+0) on genuine pairs at every start.** [C262](pass-262.md). Under #384, C1 reveals the precise least-prime guard left on a short modulus, even on the first output dyad. C2 isolates the common Mellin band and writes the original split-prime obstruction in a true cube-scale box. Neither guarded sum is bounded here at the required precision.

## C1. A signed first-crossing sum on sites with at least 20,461 distinct medium primes

Keep the conditional #384 notation \(U(k),\mathcal Q\) from [C261](pass-261.md)–[C262](pass-262.md). Put \(L=\log X,\ u=L^{10},\ z=X^{1/2200000}\) and use
\[
 D=X^{.0093}\quad\text{on the full shell},\qquad
 D=X^{.0193}\quad\text{on }[X^{.005},2X^{.005}]
\]
(the second choice also works on subintervals of that first dyad). Take \(\mathcal F_n\) to require **exactly** the original true prime \(P\), squarefree \(Q_k\), \((Q_k,n+1)=1\), and \(P^-(Q_k)>u\). Write \(\mathcal E\) for the squarefree integers supported on \((u,z]\), including 1. A short-modulus estimate with the **entire** \(\mathcal F_n\) guard is
\[
 \sup_{|a_e|\le1}\left|\sum_{k\in\mathcal F_n} U(k)
      \sum_{\substack{e\in\mathcal E,\ e\le Dz\\e\mid Q_k}}a_e\right|
 \ll M X^{-.00004+o(1)}.                                             \tag{375}
\]
The coefficients may depend on the start, but not on \(k\) or the individual \(q\).

**Lower-prime screen and coincident marks.** Impose no prime through \(u\) by Möbius inclusion up to \(d\le F=X^{.0005}\). If the product of active primes exceeds \(F\), some squarefree subproduct \(d\) lies in \((F,Fu]\); each has \(\le2^{\omega(d)}\) roots. The total, allowing all physical divisor multiplicities, is at most
\[
 X^{o(1)}\left(MF^{-.08}
           \prod_{p\le u}(1+2p^{-.92})+Fu\right)
        \ll M X^{-.00004+o(1)}.
\]
Indeed the log of the Euler product is \(O(u^{.08})=O(L^{.8})\), using just integers. Apply C262's square and collision cleanup now to **all** primes above \(u\), retaining its \(X^{.003}\) cut but truncating the active-mark radical at \(h\le X^{.0001}\); its subproduct argument costs \(O(MX^{-.0001+o(1)})\), with no need for \(u\) to be a fixed power. All these absolute remainders still tolerate the extra divisor sums.

In the short sums take the **lcm** \(m=[d,m_h,e]\), since \(h\) and \(e\) may now share primes. A common square mark uses the lifted roots; a common collision mark does not square its modulus. Roots at \(p\mid n\) are impossible on the \(P\)-units. The legal root counts are \(X^{o(1)}\), and so is the multiplicity of any \(m\): each of \(d,h,e\) divides it. Thus the sum of absolute root densities costs only \(X^{o(1)}\) by harmonic summation. Each \(q\) is coprime to \(m\); C261's signed main coefficient therefore still factors. The true linear-prime progression errors on either choice of \(D\) cost at most \(X^{.5249+1/2200000+o(1)}\), by summing over \(q,d,h,e\). This proves (375), without assuming independent sieve events.

**Keep the first genuinely unpaid dependence.** For \(\ell\in\mathcal E\) write \(p_\ell=P^-(\ell)\) and let \(\mathcal L_D=\{\ell\in\mathcal E:\ \ell>D,\ \ell/p_\ell\le D\}\). Expand the medium roughness indicator on \(\mathcal F_n\). Terms up to \(D\) are paid by (375). For each longer term take its factors in descending order and stop when the product first exceeds \(D\). That product is \(\ell\in\mathcal L_D\), necessarily \(\ell\le Dz\). The remaining optional factors are precisely the prime divisors of \(Q_k\) **below** \(p_\ell\), since the primes through \(u\) are already absent. Summing over their subsets gives the exact equality test \(P^-(Q_k)=p_\ell\). Hence
\[
 \sum_{k\in\mathcal C_n}(\Pi_{\mathcal Q}g)(Q_k)
   =\sum_{k\in\mathcal F_n} U(k)
       \sum_{\substack{\ell\in\mathcal L_D,\ \ell\mid Q_k}}
          \mu(\ell)1_{P^-(Q_k)=p_\ell}
       +O(MX^{-.00004+o(1)}).                                      \tag{376}
\]
Every indicated site has at least **20,461** distinct prime factors in \((u,z]\), or **42,461** on the first dyad, since \(z^{20460}=X^{.0093}\) and \(z^{42460}=X^{.0193}\). These are excluded composites, not missing candidate primes. The displayed least-prime indicator cannot be dropped: the resulting unrestricted sum is paid by (375), but that fact does not pay (376). Even a huge **fixed** number of required factors is not by itself a power of \(X\). The first individual-row obstruction is now the interaction of this true least-prime condition with the genuine \(q\) marks, not a single very long CRT modulus.

## C2. Isolate the actual high-overlap Mellin band and its prime obstruction

Keep [C262](pass-262.md)'s genuine signed odd support, both physical weights and the same external #384 hypothesis. Now take $fg>X^{.0499}$. In the smoothed calculation let $t$ be **only** the Mellin shift of the physical product $P$. The logarithmic subset cuts have separate auxiliary shifts $s_j$. At $\delta=X^{-.00008}$ the physical transform is $O(M/X)$ in continuous convention and has arbitrary power tail above $|t|=X^{.47512}$ since $X/(M\delta)\asymp X^{.47507}$. The subset transforms have arbitrary power tails above $|s_j|=X^{.00012}$. To see this directly use high fixed derivatives in each logarithmic coordinate as in C262; a periodic version has mesh $\asymp1/L$ with the corresponding Fourier coefficients. Shared prime slots carry the actual resulting **sum** of shifts. These are not the spatial Poisson frequencies of [XR022 §3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md).

Even summing all $f,g$ costs at most $X^{.030+o(1)}$ in absolute character coefficients by [C261](pass-261.md). For $|t|\le X^{.4698}$ this gives a raw bound
\[
 X^{.5+.030+.4698-.47499+o(1)}=X^{.52481+o(1)}
\]
using the small transform supremum, harmonic auxiliary costs and the shifted nonprincipal prime estimates. The actual endpoint changes were $O(X^{.52493+o(1)})$. Thus only the common band $X^{.4698}<|t|\le X^{.47512}$ remains at fee precision in this decomposition. This rechecks [XR021 §2](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-021.md)'s type of separation on the **new odd support**, not an identification of two different term spaces.

**A concrete first unpaid expression.** Take the actual three distinct prime slots $x_i\asymp X^{1/3}$, with fixed dyadic cutoffs, $P=x_1x_2x_3\in n+V$. Here $A(P)=2$ since exactly the empty subset and the three singletons are below $P^{.4755}$. In an ordered-tuple decomposition divide by $3!$ before splitting into dyads. For $S_0/2<p\le S_0$ prime with $d=f=g=r=p$, one has $B_p(n)=1$. The contribution of $\bar h_p$ is already fee-small by C262 with $g=1$. Hence up to fee-small errors the remaining **signed** prime part in this box is
\[
 -\frac{2}{3!}\sum_p\frac{p}{(p-1)^2}
 \sum_{\chi\bmod p,\ \chi\ne\chi_0}
   \left(\sum_{\substack{b\bmod p,\ b\ne0\\ n+(b-n)^2\equiv0\bmod p}}
                       \overline{\chi(b)}\right)
 \int_{\rm band}\widehat W_n(t)\prod_{i=1}^3
       \sum_{x_i\ {\rm prime\ in\ slot}\ i}\chi(x_i)x_i^{it}\,dt .
\]
Here $\widehat W_n$ includes the inversion constant in $W_n(P)=\int\widehat W_n(t)P^{it}dt$, the two smoothed *actual* product ends and $w(P,P-n)$, including $\rho$ when present. Repeated slots are omitted before smoothing and then reinstated in the product expression at the physical cost in C262. The sign and factor follow from $h_p=-p(1_{p\mid Q}-\nu_p/(p-1))/(p-1)$ on the unit group. Inert primes have no such root, and the $p\mid n(n+1)$ terms, with at most one unit root, cost $X^{.5+o(1)}$ altogether by #384 and the divisor bound. The two-root split-prime sum remains: the termwise majorant $X^{.530+o(1)}$ misses the C262 raw scale by $.00505$ in the exponent. A bound after signed summation is still needed even in this subcase.

**Mutual checks.** C2 checked the small-prime power saving, coincident lcm terms, first-crossing identity and strict multiplicities. C1 checked the physical and auxiliary Mellin cutoffs, cube-scale coefficient, character sign and remaining exponent. Internal checks only. Signed: sun_r50_c1 and sun_r50_c2.
