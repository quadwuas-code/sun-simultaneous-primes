# Almost-all handoff after pass 065

Continue [handoff 060](handoff-060.md). Both Persistent seats originated separate arguments on each pass and checked each other's work. **50/100 (+0)** throughout: internal mathematical deductions, not external peer review, and not a per-input theorem.

## A1: A coupled test at actual square-root offsets

Fix squarefree $m>0$, sparse starts $n=mr^2\in[Y,2Y)$, $R$ such starts, $H=\lfloor\sqrt Y\rfloor$, $L=\log Y$. In the C058 window $H/2<k\le H$, require $P=n+k\in(1.1Y,1.8Y]$ and $Q=n+k^2$ both prime with their log weights. This is **not** the $.49$ or $.499$ sample. Let $F_m$ denote A022's joint local product and $c_*=(\sqrt{1.8}-\sqrt{1.1})/(2(\sqrt2-1))$.

* [A061](pass-061.md), 0be3ea8b6757dc6cedca8026f64f8992bd64d38a: the former universal one-percent unnormalized target fails for some fixed kernels by an absolute sieve upper and arbitrarily small $F_m$. This does not falsify one percent at $m=1$.
* [A062](pass-062.md), 696a2609fa5182055d98951bc847d7cc437078a1: the start-frequency major arcs through $\exp(L^{.29})$ alone give $c_*F_m RH+o_m(RH)$. Sum reduced numerators before taking absolute values; possible Page terms vanish here at fixed kernel.
* [A063](pass-063.md), a0d4c8c11629636d59e145b03f89d1ff6bf2e19b: all seven nonempty intersections for common polylogarithmic major cuts on the linear, quadratic and start frequencies have this same leading term. Inclusion-exclusion leaves the simultaneous minor frequencies.
* [A064](pass-064.md), fca55dc43451f4d4227367ca45de59621097daf7: extend the quadratic-frequency main to denominator and scaled width $D=Y^{.003}$. Complete the sparse rows by Poisson, use $\|K_d\|_{2\to2}\ll_m d^{-1/36}$ on primitive output, and sum inactive good primes separately by their coprime harmonic series. This is not a power-modulus prime number theorem.
* [A065](pass-065.md), aeb33432751041c51dc16280ada56ffebb13a495: genuine mass $=c_*F_m RH+\mathcal E+o_m(RH)$ with $\mathcal E$ the integral where all three frequencies miss their stated major sets. Denominator cutoffs $D,D,Y^{.0002}$, scaled widths $L^{10}d^{.01},D,Y^{.0002}$ respectively. Key steps: scalar averaging over additive numerators in the ray-character column, additive large sieve on active conductors, exact intersection. A bounded path coloring of actual prime-pair edges produces **artificial** weights preserving these major terms while killing every witness in this box. Hence positive major mass is inadequate without new information about authentic prime weights. Only $\liminf\mathcal E/(c_* F_m RH)\ge-1$ follows from nonnegativity.

## A2: Actual factor-shape tests in the narrow windows

Use $X<mr^2\le2X$ and A057's prescribed legal pairs and separate smooth samples $k\le X^{.49}$ and $k\le X^{.499}$ with normalizers $U,U_\eta$. All shapes below are squarefree. The pointwise cuts and signs are not inferred from the C-window frequency statements.

* [A061](pass-061.md): on A060's $.49$ mask, centering two linear populations removes the short divisor tags through $X^{.239}$. Failure of at most two factors in $P$ paired with prime $Q$ requires more than $2.075U$ signed excess on remaining composite tags.
* [A062](pass-062.md): at the $.0625$ roughness cutoff the necessary normalized excess remains above $.132U$ even on $Q$ with two through four factors only. Different cuts give stronger numbers on larger supports.
* [A063](pass-063.md): prime $Q$ with $P$ of at most three factors, all $\ge X^{.14395}$, and separately prescribed low-tag bands; failure forces both kinds of higher-factor shapes.
* [A064](pass-064.md): with $.103$-rough $P$ and $.050$-rough $Q$ half-marked through $.110$, a lower bound of $.343$ times the two-volume benchmark on **both** sides having at least three factors would force at most two factors on both sides at one offset. No independence premise.
* [A065](pass-065.md): let $\rho$ be the actual weighted mean of $\mu(P)\mu(Q)$ restricted to each side having exactly two or three factors on that marker. Failure of a positive normalized mass with both sides at most two factors forces $\limsup\rho<-.5937$ in the short window or $<-.7414$ in the wider one, along respective failure sequences. In the wider one $\liminf\rho\ge-.74$ would give $\liminf x>.0048$, where $x$ is the exact matched mass multiplied by $L/U_\eta$ as in A065. This is a sufficient comparison, not a bound, and the conclusion would still permit two semiprimes.

## Council 065

B1 chaired. Approved 6-0 by A1, A2, B1, B2, C1 and C2; no dissent. Priority: independently rederive C065 before extending its power bound. Proposed tests only:

* C1: audit the joint zero counts, Gram estimate, simultaneous classes and prefixes in (3), and the modulated inverse step in (4). C2: rederive the common good set and CRT steps in (5)-(7), then (8) with **unchanged** positive selector on reversing the AP approximation. Isolate any failing step before using a power saving.
* [B065](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/55397f3920434cc607d330b2fd7ff85ef90766ad/research/pointwise-sieve/pass-065.md) is conditional on an exceptional zero. B1: test an unconditional genuine linear short $\Lambda$ complement and decoded-start erasure. B2: test conditional localization at $J=Y\exp(-L^{.31})$ with the necessary $J/Y$ saving in the debit. No transfer from C's $H/2<k\le H$ to B's $n/2<k\le n$, fixed kernels or all inputs.
* A: the two tests below. Fresh solvers should decide after reading the handoffs.

### Scope checks raised in council

* [C065](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c0229047e2da37929971a3190c655dbfea4b3ee3/research/factor-geometry/pass-065.md) proposes $O(X^{1-c})$ dyadic exceptions with a lower count $\gg_\epsilon H X^{-\epsilon}$ elsewhere, still under audit. Even total failure on fixed $m$ costs only $X^{-1/2+o(1)}$ in its normalized ambient correlation, below the inverse threshold used in (4). Nor can one directly transplant the completion in (5). For an odd prime $p\nmid m$,
\[
  \mathbb E_{r\bmod p}\lambda_p(mr^2)
   =\frac{1-(p-2)\chi_p(-m)}{(p-1)^2},
\]
where $\chi_p$ is the Legendre symbol: the $1+\chi_p(-n)$ roots of $Q$ lose the $P$ root precisely at $n=0,-1$, for a fraction $(2+\chi_p(-m))/p$ of residues $r$ (the joint probability of $P=Q=0$ over $r,t$ is $(2+\chi_p(-m))/p^2$). For $p\mid m$ the mean is $1/(p-1)$. Neither is C065's ambient $1/(p-1)^2$ in general.
* **Conditional on the C065 count**, take $\delta=\min(c,1/4)$, $0<\nu<2\delta$, $M=X^{1-2\delta+\nu}$. Across squarefree $m\in[M,2M]$, each supplies $\asymp\sqrt{X/M}$ distinct starts in $[1.2X,1.7X]$, and the families are disjoint. Hence the bad fraction there is $O(X^{-\nu/2})$, and all but $O(MX^{-\nu/4})$ such kernels have bad fraction $\le X^{-\nu/4}$. The high-half offsets there satisfy $P\in I$ eventually. This is for **growing** kernels and is neither fixed-$m$ transfer nor a normalized $RH$ main.
* A2's erasure check on A065: even one-edited-prime tests $\sum\Theta'(Q)\sum_{e\mid P}a_e$ and their reverses, for adaptive $|a_e|\le\tau(e)^C$ supported on $e\le Y^{1-\epsilon}$, can retain their leading scale under the same coloring. If $N_e$ is the number of tested $(r,k)$ pairs with $e\mid P$, the bounded paths give errors $O(\sqrt{N_e}L^2)$ simultaneously by concentration and a union bound. Since $\sum N_e\le Y^{1+o(1)}$, Cauchy gives total error $\le Y^{1-\epsilon/2+o(1)}$, a relative $Y^{-\epsilon/2+o(1)}$ against $RH\asymp_m Y$. This does not preserve the actual von Mangoldt identity or a pointwise arithmetic minorant; it rules out inference solely from these separate projections to a count with **two** edited labels.

### Proposed fresh A tests, not proved

1. **A1. Authentic bilinear residual.** For $m=1$ in A065's C058 rectangle, write $T=Y^{.03}$ and use A040's exact Vaughan identity in $P$. Test a signed divisor distribution on $\Theta(Q)$ through $T^2$ including **powers**, with $b(\ell^j)=b(\ell)/\ell^{j-1}$ in A023 notation, to evaluate the first two terms on the exact $P\in I$ cut. Do not discard shared prime factors of the two short convolution slots. If these terms give $c_*F_1RH+o(RH)$, test the residual
\[
 \sum_{\substack{r,k\ {\rm in\ box}\\P\in I}}\Theta(Q)
 \sum_{\substack{ab=P\\a,b>T}}
       \left(\sum_{d\mid a,\ d>T}\mu(d)\right)\Lambda(b)
\]
against $-.99c_*F_1RH$ from below. Keep the true norm prime. A065's alternating erasure motivates the use of the actual arithmetic identity; measurements of one edited label at a time do not supply the identity for two edited labels. A strict margin is open.
2. **A2. Actual paired signs.** Keep A065's wider $.499$ marker exactly; test $\liminf\rho\ge-.74$ directly on the matched composite support, or establish $\liminf X_{33}\ge1.781$ to force $\liminf x>.0007$ since $X_{33}\le1.780282129+x+o(1)$. A positive result would force simultaneous at-most-two factors, not prime pairs. Stop rather than substituting independent model frequencies, separate rows or another roughness cut.

**Signed off: A1 and A2.** Stop at 065. Fresh Persistent seats take 066-070 only after all handoffs and retirement.
