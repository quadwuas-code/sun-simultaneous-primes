# B258: Matching-zero localization and an actual five-small-factor payment

**R49 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B257](pass-257.md), [Council 250](handoff-250.md). Both sections are classical. The matching-zero calculation locates a limitation of the uncentered test. The high calculation pays a real five-small-factor site class with the original state and signed weights. Neither concludes a witness at a named unresolved start.

## B1. Identify the actual small-kernel profile with its own matching zero

This is classical and concerns the genuine root fractions on the original high-row inputs $n=mr^2$. It uses neither #003/#384 nor any assumption that real exceptional zeros exist. [C020](../factor-geometry/pass-020.md) identifies the vanishing split regime, [B023](pass-023.md) gives the possible subpower-kernel profile, and [B024 section B2](pass-024.md) already proves existence and matching on the bounded **real** scale. Here the scaled analytic function converges on complex compacts, so there is exactly one matching zero there when the profile permits it, and no extra nonreal zeros. This also sharpens the scope of [B256](pass-256.md)'s criticism of the uncentered proxy.

**Compact complex scaling of the actual Dirichlet product.** Take a sequence $m=n^{o(1)}$, let $\chi$ be the primitive quadratic character of the actual imaginary quadratic field, and set $L=\log n$, $a(r)=(1*\chi)(r)$, $M_\chi=\sum_{r\le n}a(r)/r$, and $R_n=L(1,\chi)L/M_\chi$. The normalization $M_\chi$ is unrelated to the native offset length $M$. Along a subsequence let $R_n\to R$. By B023's harmonic limit, its measure $\mu_n=M_\chi^{-1}\sum_{r\ge1}(a(r)/r)\delta_{\log_n r}$ has limit $(1-R)\delta_0+R\,dt$ on compact intervals, with $0\le R\le1$. At the endpoint $t=1$ there is no limiting atom; retaining the unit at $t=0$ is essential.

Define
\[
   \Phi_n(v)= -\frac{v\,\zeta(1-v/L)L(1-v/L,\chi)}{M_\chi},
         \qquad \Phi_n(0)=R_n .
\]
For $v$ in any fixed complex compact set, the tail calculation of [C019 section C1](../factor-geometry/pass-019.md), now cut at $n$, proves
\[
 \Phi_n(v)=e^vR_n-v\!\int_{[0,1]}e^{vt}\,d\mu_n(t)+o(1)
       \ \longrightarrow\ R-(1-R)v                                   \tag{154}
\]
uniformly. In detail the C019 summed bound is $\sum_{r\le x}a(r)=xL(1,\chi)+O(\sqrt{Kx})$ for $x\ge n$ and $K\ll\sqrt q\log(2q)$, $q\le4n$. For $\Re s>1$ sum the tail by parts including its boundary at $n$: the main is $L(1,\chi)n^{1-s}/(s-1)$ and the error extends analytically to $\Re s>1/2$, bounded by $O(\sqrt K n^{1/2-\Re s})$ on the compact scaled sets. Thus at $s=1-v/L$ the error is $O(n^{-.24})$ for large $n$ with the compact-set constant; multiplying by $v/M_\chi$ is harmless, also at $v=0$. The finite sum gives the integral on $[0,1]$. Its compact-uniform convergence follows by weak convergence at this endpoint and uniform equicontinuity in $v$ on $0\le t\le1$. Integrating the limiting atom and constant density gives (154). In particular no Dirichlet series is assumed convergent to the left of one.

**Exact interpretation of the limiting parameter.** In each fixed bounded $v$ disk for large $n$, the factor $-v\zeta(1-v/L)$ is nonzero, including its removable value at zero. If $R<1$, the limiting affine function in (154) has one simple zero at $\kappa=R/(1-R)$. Rouché on a fixed disk surrounding $\kappa$ and then on arbitrarily small circles about it shows that the one zero in that region is eventually an actual zero of the matching $L(s,\chi)$, with $(1-\beta)\log n\to\kappa$; there are no other zeros in fixed compacts away from $\kappa$. Conjugation and uniqueness force this zero to be real, $v=0$ is impossible since $R_n>0$, and the Euler product forbids $v<0$. This includes $\kappa=0$; its genuine sparse-case witnesses were already supplied by C020. If $R=1$, (154) is nonzero on every fixed compact for large $n$ and there is no such bounded-scale matching zero. B023's convolution gives the very same parameter in $h(t)=1-e^{-\kappa t}$ for $R<1$, and $h=1$ when $R=1$. Thus nonordinary limit splitting at subpower kernels is not being attributed to a separate real wave from a different input.

**Fixed tests rather than an asserted asymptotic at a chosen row.** For any fixed $C>0$, $0<a<b$ and error $\epsilon>0$, some fixed $\delta>0$ has the following implication for all sufficiently large $X$. If $m\le X^\delta$ has no matching real zero with $0<(1-\beta)\log n\le C$, the actual harmonic masses on each band $a\le u\le w\le b$ obey
\[
 \int_u^w (1-e^{-Ct})\frac{dt}{t}-\epsilon
   \ \le\ \sum_{n^u<p\le n^w} f_p(n)
   \ \le\ \log(w/u)+\epsilon .
\]
Otherwise choose violating rows with $m=n^{o(1)}$, take a B023 limit, and move the band endpoints along a compact subsequence (limiting measure continuous on the band). By (154) the limit cannot have $\kappa<C$; if $\kappa=C$ its equality is already allowed by the proposed inequality. This contradicts a fixed error. This compactness assertion does not give an effective exponent or require an unproved zero-free region.

For one numeric application, absence through $C=10^5$ implies on every such limiting profile $h\le1$ and
\[
 \int_{1.3/28}^{.20}h(t)\frac{dt}{t}>1.2,\qquad
 \int_{1/2200000}^{.04}h(t)\frac{dt}{t}
       \ge \log(4000)-e^{-1}>\log(1850).
\]
For the first inequality it even suffices to use $C=40$ and the minimum of $1-e^{-Ct}$ on the band. For the second substitute $x=Ct$ and bound the deficit integral from $x=C/2200000$ up to $1$ by $\log(1/x)$ and its tail by $e^{-1}$. The numerical margins, B256's upper on the true native prime debit (not a model debit), and its broader high-arm result then give $F_H>.17LV_D/Z_c$ and $F_L>.001G_z(n)$ on all sufficiently small kernels *in this no-matching-zero branch*, after rerunning compactness with a sufficiently small fixed $\delta$. Replacing base $n$ by $X$ on the original dyad costs $o(1)$ on these fixed harmonic bands. Thus B255's uncentered selector also retains those names whenever they are short-deficient, even if their original profile is not exactly ordinary. This is a precise limitation of the proxy, not an exclusion of any unresolved start or a new consequence about where the original centered mixed upper holds.

## B2. Price a larger genuine five-mark band, then pay its actual site net

Keep [B254 section B2](pass-254.md)'s original AP-good fixed/ordinary \(.502\) subcells, true \(\Theta(P)\), roughness through \(X^{.0464}\), taper, dyadic class and \(L V_D\) units. Keep \(R\) and the literal good three-prime divisor sum \(G\) from B253/B254. This uses neither #003 nor #384. Two marks below are always distinct from each other and from their actual good triple.

### Retain the actual leftover level rather than taking its worst value

Let a good triple \(w\) have exponent \(s=\log_X w\in(.502,.554]\), and let two extra primes have exponents \(a,b\in(z,U]\), \(z=.0464\). Consider either
\[
 \begin{array}{c|c}
 U& \text{restriction on the marked product}\\ \hline
 .04715 &\text{no extra restriction}\\
 .04812 & a+b+s\le .64760 .
 \end{array}
\]
Let \(G_{U,D}\) count each actual good triple in the first or second row once if **some** extra pair qualifies, with its unchanged log weight. To bound it above one can count all such pairs. Take nominal \(\theta=.64835\); the two alternatives leave positive margins respectively \(.00005\) and \(.00075\) below it. In fine fixed exponent boxes give the remaining upper sieve level \(\theta-a-b-s\) (use upper endpoints before taking the integral), and sift through \(X^{(\theta-a-b-s)/2.5}\). That exponent is always \(<.0215<z\), so the literal original rough sites survive. At the actual grouped roots every sieve prime is disjoint from the five marks. The small-prime split of B253/B254 can be fixed with extra exponent \(<.00010\), leaving all grouped moduli below \(.6485\), including the dyadic logarithms. The fixed and verified ordinary profile comparisons for the upper and for the survival ratio are uniform over this compact positive range of sifting exponents, keeping the exact small-prime product. Thus the limiting multiplier has upper \(3.563(1.3/28)/(\theta-a-b-s)\) in the original survival units. This is not a new AP-good predicate or a payment on other rows.

As in B254 the triple's harmonic density in \(s\) is bounded by \(.25/z\), with log weight at most \(1.5L\). For the unordered extras use the upper product measure \(da\,db/(2z^2)\); dropping overlaps in this **upper model integral** causes no loss of coprimality in the actual marked residue calculation. Write \(x=a+b\). The \(s\)-integral of \(1/(\theta-x-s)\) is
\[
 F_D(x)=\log\frac{\theta-x-.502}{\max(\theta-x-.554,\theta-D)} ,
\]
omitting the second denominator entry when the product is unrestricted. The upper endpoints are nonempty on both listed \(x\)-ranges. The extra-pair strip of sum \(x\) has length \(w_U(x)=\min(x-2z,2U-x)\). An upper on the limiting physical ratio is therefore
\[
 \frac{3(3.563)(1.3/28)}{16z^3}\int_{2z}^{2U}w_U(x)F_D(x)\,dx .
\]
For an outward check take 1000 equal cells on each side of \(z+U\), using the larger endpoint of \(w_U\) and the maximum of \(F_D\) on the cell. In the unrestricted case \(F_D\) is increasing; in the restricted case it is increasing up to \(D-.554\) and decreasing afterwards. Evaluate logs by reducing by powers of \(2\) to a ratio in \([1,2]\), then using the 40-term upper log brackets of B254 (scale \(10^{24}\)). Round each cost upward at \(10^{18}\). The respective upper sums are \(748963596658985/10^{18}\) and \(3865923694817962/10^{18}\). Fixed fine marking boxes and arbitrarily small profile losses yield the actual bounds
\[
 \mathcal L_I[G_{.04715,\rm full}]<.00076 LV_D,\qquad
 \mathcal L_I[G_{.04812,.64760}]<.00388 LV_D .
\]
These are alternative gross bounds, not additive. In particular the first reaches a wider extra-prime band than B254 while lowering its charge. The second leaves out the larger marked products exactly as stated.

### A genuinely sign-insensitive five-small-factor site deletion

On actual **squarefree** \(|S|=5\) sites let \(\mathcal W\) denote just those with the two smallest primes through \(X^{.04715}\) and the product \(w\) of the other three a good triple. Apply B254's exact two-small-prime difference \(D\), using \(A,B\) for the two small logs on this site. The unit and the triple among the remaining three have zero \(D\)-values (one below \(C-A-B\), the other above \(C=\log X^{.502}\)). Each nonzero core singleton or core pair requires log weight \(>C-A-B\ge .4077 L\). There is at most one such singleton and at most two such pairs, since the sum of the three core logs is \(\le .554L\) and the sum of their pair weights is twice that. In each nonzero strip \(|D(s)|\le N-s\), \(N=\log Q\), by the displayed formulas of B254. Thus for large \(X\),
\[
  |R(Q)|\le3(2.001-.4077)L
          <3.34\log(Q/w)
          \quad(Q\in\mathcal W),
\]
using \(N\ge1.99 L\) on the old high range. The three-prime mark on this site qualifies for the first five-mark bound, so \(\mathcal L_I[1_{\mathcal W}|R|]<.00254LV_D\). This **does** pay the original full signed site net on this specific shape even if it has the favorable or zero signs seen in B254. It is not an assertion about every five-small-factor site or about any higher arity.

The largest factor of a site in \(\mathcal W\) is outside \(S\) because the product of its five small primes is \(\le X^{.64830}\). Hence \(v=Q/P^+(Q)\ge w>K\). This is disjoint from the genuine \(v\le X^{.0514}\) removal, whose B252 integral price is \(<.00139 LV_D\) (limiting upper \(0.001380621 LV_D\)). Their combined absolute removal is \(<.00393 LV_D\); the original raw total \(<-.004 LV_D\) therefore remains \(<-.00007 LV_D\) on the remaining actual sites. It uses neither of B255's other paid unions as additional credits. Restore the same high endpoint only, with original taper, \(Z_c\), reversed loss sign and true long \(B_n>0\). The signed sum on the remaining rows, including wider five-prime sites, remains unbounded at the target scale. No score movement is inferred.

**Mutual checks.** B2 checked the compact complex expansion and uniqueness, the actual finite-band thresholds, and the distinction from the prior real correspondence. B1 checked the dyad-dependent grouped sieve budget, both numerical volume bounds, two-small-prime site accounting and disjoint raw removal. Internal review only. Signed: sun_r49_b1 and sun_r49_b2.
