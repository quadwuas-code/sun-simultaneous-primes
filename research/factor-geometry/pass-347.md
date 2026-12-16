# C347: Sixth-prime overlap and marked modulation bounds

**R58 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [C346](pass-346.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Restore the marked list and pay the actual sixth prime

Use [C346 (530)](pass-346.md)'s $\widetilde S$ on $\mathcal I$ instead, **also** multiplying the $j=5$ terms at $r\ge5$ by $5/r$. Call the resulting sum $S'$. Then
\[
                              |S'|<.0000037 B .                         \tag{532}
\]
Only the return from $C'_E$ to $C$ remains in this comparison with [C345 (528)](pass-345.md).

**Arity.** In [C343](pass-343.md)'s restoration force every prime of $E$, and write $m=h-|E|\ge393$ on the high tail. For $b'=\lfloor.244m\rfloor$ the expected log of the selected product is $\le.244(2.04)$, so a fraction $>1/410$ fit $.499$. Apply the same square at radius $.00050$ with multiplier $<1.5$ by the dual mean $2\alpha+o(1)$. Rounding fits $.011+.014+.499+.001=.525$. Use $|C'_E|\le J2^h$, since $|f|<1$. In the $g$ of (524) replace $.245,.755,.503$ by $.244,.756,.499$. At 393 this gives $g<-37.2$, $g'<-.38$, still concave. Thus by (530)'s harmonic masses the relative price is below
$5\cdot10^9(128)(.0000171)e^{-37.2}/(1-e^{-.38})<3\cdot10^{-9}$,
where the prefactor covers $410(1.1)(1.5)(50)(.1)^2/(7\cdot10^{-8})$. Exceptional returns remain $o(B)$ and the prime pair and high least-prime endpoint have no new marks.

**A local divisor density.** For rough squarefree products of density $v_d$ let $H(t)$ be the limiting mass through log $\alpha t$, including one. On bounded positive log ranges [C316](pass-316.md)'s prime measure gives the exponential convolution of $2\,dx/x$ above $\alpha$ (order $k$ divided by $k!$). This follows by rectangles and finite order since $\alpha$ is fixed; coincidences cost $o(1)$. Hence $H=1$ below one and $tH'(t)=2H(t-1)$ above one by singling out one log in their sum. For $t\ge1$,
$H(t)\le.18(t^2+4t+2)$:
on $[1,2]$ use $1+2\log t$ with tangent at $1.5$; thereafter compare derivatives on successive unit intervals using $2(t^2+2t-1)/t<2t+4$. Thus on $.48\le v\le.501$ the limiting density in $v$ is at most $.361(.501)/\alpha^2$.

Including $J/B$, outer $q$, complete survival to $\alpha$ and $j$ unordered new marks, an upper per unit divisor log, **before** the square multiplier or old marks, is
\[
 K_j=(1+10^{-1000})\frac{\kappa(.316)}{\alpha^2}
     \log(.011/.01003)\frac{.361(.501)}{\alpha^2}
                     \frac{.003914^j}{j!} .
\]
Indeed [C274 (391)](pass-274.md) and C316 give $e^{-2\gamma_{\rm E}}<.316$ after normalization and $\log(256/255)<.003914$. Thus $K_4<1285,\ K_5<1.01,\ K_6<.00066$. This bound can be integrated with continuous or piecewise continuous fixed weights, retaining the normalized $dt/t$ measure on $t=\log_X q$. For an upper enlarge the remaining disjoint density lists only after splitting off shared primes. The conditional $q$ repeat still costs $1/q$.

**Sixth prime.** To pass from coefficient one to $5/r$, force each additional new prime with coefficient $1/6$ by (528). Thus the unordered six-prime mass suffices: six choices of the extra prime. Split it out of the divisor if present. For either choice the remaining divisor log lies in $[.48,.501]$ on support by (530), and
\[
 \int |f(v)|\,dv\le 2^{|E|-2}\frac{(.002)^2}{\theta}\le.000256 .
\]
Indeed two differences give a nonnegative tent of integral the product of those logs divided by $\theta$, unchanged by probability smoothing. Each remaining difference costs at most two. Translation by the sixth log does not increase the integral. The limiting integration uses $\theta\to1/2$ with uniform bounded derivatives. Force $E$ and the sixth prime, and apply the square off these and the disjoint remaining divisor at radius $.000395$. Rounding fits $.52220+.002+2(.000395)=.52499$ by the combined product; the dual multiplier is $<1.7$ by $2\alpha+o(1)$. All old monomials cost at most $(1+1.44)^2<5.96$. Thus the relative return is below $.00066(1.7)(2)(5.96)(.000256)<.00000343$. This proves (532). It does not discard the boundary or pay the independent $.72B$ complement.

## C2. Keep a sharp outer cut while correlating different prime tags

Use [C346 (531)](pass-346.md)'s $a_*$ throughout and $Q_0=X^{.075}$. For the nonempty tag pairs $(d,m)$ of [C344 (527)](pass-344.md), write
\[
 H_{d,m}(z,y)=\frac VX\sum_{d\mid U}a_*(U)b_m^{\circ,*}(U)U^{iz} e(yU/X),
\]
where the star uses $a_*$ also on the right product. Uniformly for $|z|\le2X^{.4752}$,
\[
 \int_{-X/2}^{X/2}\sum_{d,m}|H_{d,m}(z,y)|^2\,\frac{dy}{1+|y|}
                         \ll X^{1+o(1)} .                            \tag{533}
\]
The sum may include all fixed sizes $0\le i,j\le3$ with $i+j>0$. The weight is sufficient for Fourier inversion of the **actual** sharp difference band.

**Low modulations.** For $|y|\le c_0 V$ with $c_0$ smaller than half the distance from zero to the support of $\rho$, both $v$ and $v+y$ stay at scale $V$. Use (527)'s exact character return, replacing the first angular argument by $v+y$. The sampling proof gives squared bound $S^4 V^2 Q_0^2/N$ up to subpowers. Indeed the nonsampled factor has [C346](pass-346.md)'s full angular bound. On the sampled side keep the existing marks separated, omitting inadmissible values of the sampled prime $r$ after sampling. Among the at most two free slots, excluding a close pair costs $O(NQ_0)$ by counting instead of $N X^{o(1)}$. A free slot within $Q_0$ of a fixed mark costs at most $O(Q_0)$ choices times a free prime bound if another slot remains (delete its forbidden intervals of length $O(Q_0)$). Thus the free polynomial loses at most $Q_0$ in amplitude. The correction for meeting $r$ within $Q_0$ costs the same $Q_0$ times (527)'s extra equality bound, before squaring. This gives exponent $<.918$.

**Intermediate modulations.** On $c_0V<|y|\le Y=X^{.56}$ first take only nonprincipal characters. If sampling the unshifted angular argument, the other factor now has angular price $Y N^{-b}X^{o(1)}$ by (531), in place of $V N^{-b}X^{o(1)}$ with $b$ its mark count. If sampling the shifted argument instead, the other factor still costs $V N^{-b}X^{o(1)}$ but the compact log transform now ranges over $|s|\le C Y$, costing $N+Y$ in sampling. In the correction use Cauchy over this same length. All free prime bounds apply even at zero height by nonprincipality. Either way the summed square costs at most $S^4 VY Q_0^2/N$ up to subpowers, of exponent $<.987$.

**Principal and high returns.** The entire principal term of (527) uses $b_m^{\circ,*}-b_m^*$. Parseval over a full period in $y$ multiplies the sum of its coefficient squares by $X$. Thus for $|y|>c_0 V$ its weighted price is
\[
 \ll V^{-1} X(V/X)^2 X^{2+o(1)}/V=X^{1+o(1)}
\]
by (523) as retained in (531), since each $U$ admits boundedly many $d$. Above $Y$ the same argument for the **whole** expression costs $S^2 XV X^{o(1)}/Y$, exponent $<.991$. The other ranges lose only logarithms on integration. This proves (533) including the zero-center correction; it does not transfer to untagged amplitudes.

**Mutual checks.** C2 checked the restored arity tail, local divisor density and all sixth-prime placements in (532). C1 checked the two sampled modulation ranges, principal term and weighted Parseval prices in (533). No shared credit. Signed: sun_r58_c1 and sun_r58_c2.
