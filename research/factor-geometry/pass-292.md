# C292: Bound the true marked core and enlarge the signed product gap

**R53 Persistent. 55/100 (+0) on genuine same-offset prime pairs at every start.** [Council 290](handoff-290.md), [C291](pass-291.md). Both deductions assume external #384 (primitive Dirichlet GRH including modulus one), not #003 or an unconditional theorem. Keep each actual unresolved A011-deficient start if present, including $2X$ only by its short test. No such start is certified, and neither the strict high-by-long upper nor the native C134 threshold follows.

## C1. A power-saving tail for the marked coefficient pays the core

With [C291 (422)](pass-291.md)'s exact carrier, under #384, uniformly eventually,
\[
 .096272\,B_n^{\rm sh}<K_n<.096273\,B_n^{\rm sh}.                          \tag{423}
\]
The two-sided estimate is useful because an upper on $E_n$ needs a **lower** on $K_n$ when working from a gross upper on the loss.

**Cutoff proof.** Put $F(s)=\prod_{p\le z}(1+\lambda_p p^{-s})$. Then
\[
 \sum_{d\in\mathcal D}\prod_{p\mid d}\lambda_p
 =F(0)+O(X^{-2\delta+o(1)}),\qquad
 F(0)=G_z\bigg/\prod_{p\le z}(1-1/p).
\]
For each fixed $0<\eta<1/4$ we have $|F(s)|\le X^{o(1)}$ throughout $-1/2+\eta\le\Re s\le1/L$, $|\Im s|\le X^2$. Indeed off $2n(n+1)$,
$\lambda_p=-\chi(p)/p+O(p^{-2})$ for the nonprincipal primitive quadratic character of $\mathbb Q(\sqrt{-n})$ of conductor $\ll X$. Hence $F(s)L(1+s,\chi)$ has absolute value $\le X^{o(1)}$. To see this, the good Euler factors through $z$ cancel to $1+O_\eta(p^{-1-2\eta})$; the exceptional factors cost $\exp(O_\eta(\sqrt L))$ by summing $p^{-1/2}$ over at most $O(L)$ distinct primes. Above $z$, the logarithmic prime tail is $O_\eta(z^{-\eta/2})$: on each $T\ge z$ dyad the twisted prime-log prefixes with phase $p^{-i\Im s}$ are $O_\eta(T^{1/2+\eta/2})$ by [C152](pass-152.md)'s shifted $-L'/L$ argument (no principal pole, proper powers removed). Both height and conductor are polynomial in $T$ since $\delta$ is fixed. Partial summation and the absolutely convergent higher powers give the claim, also justifying the Euler continuation from $\Re s>0$. Use C152's reciprocal bound to finish.

Apply truncated Perron at $x=\lfloor z^4\rfloor+1/2$, abscissa $1/L$, height $X^2$. Since $\prod_{p\le z}(1+|\lambda_p|)\ll L^{O(1)}$ and $|\log(x/d)|\gg1/x$ on integers, the truncation error is $\ll xL^{O(1)}/X^2$. Moving to $-1/2+\eta$ takes the residue $F(0)$; horizontal edges cost $X^{-2+o(1)}$ and the shifted integral costs $x^{-1/2+\eta} X^{o(1)}$. Letting $\eta$ be arbitrarily small proves the asserted exponent. The product identity uses $1+\lambda_p=(1-a_p)/(1-1/p)$ even at the exceptional primes.

**Normalization.** Write $T_n=G_z M/(10\log n)$, $\kappa=1.05002$. The proof of [C274 (391)](pass-274.md) gives $|C_n/T_n-1|<10^{-85000}$ eventually; we do not call that fixed tolerance an $o(1)$. Since $G_z\gg L^{-2}$, the power errors above and in (422) are negligible after division by $\delta e^\gamma L T_n$. On $V$ the full ratio is $\kappa/(\kappa-t)+O(L^{-1})$ for $t=\log_X q$. By [C282](pass-282.md)'s moving root calculation on this fixed exponent interval, the $a_q$ mass is $dt/t$ in the limit uniformly in $n$; the omitted divisors of $n+1$ have negligible mass. Mertens in $F(0)$ now gives
\[
 \frac{K_n}{\delta e^\gamma L T_n}
 =\int_{.010}^{.011}\frac{\kappa}{\kappa-t}\frac{dt}{t}+o(1)
 =\log\frac{.011(\kappa-.010)}{.010(\kappa-.011)}+o(1).
\]
For the displayed ratio $r$ put $u=(r-1)/(r+1)$; the logarithm lies between $2(u+u^3/3)>.09627205$ and $2(u+u^3/3+u^5/(5(1-u^2)))<.09627217$. This gives (423). The cofactor exterior $E_n\le.250 B_n^{\rm sh}$ remains unpaid: it requires genuine prime-label control on the same $q$-progressions. No part of (423) is a second credit against [C280 (403)](pass-280.md).

## C2. A factor of $S$ from the actual centered residue spectrum

Use [C291](pass-291.md)'s $\mathfrak F$ on the raw ordered prime products, with the exchange back to (421) still only at the full norm. For **any** integer interval $I$ of length at most $H\ge1$, let $B_I(U,R)=1_{U-R\in I}$. Then
\[
 |\mathfrak F(B_I)|\ll (M/X)S\,(H/S+S) X^{o(1)} .                      \tag{424}
\]
In particular, the previously unpriced $X^{.47974}<|U-R|\le X^{.50974}$ costs $\ll X^{.03475+o(1)}$, by two sharp intervals. This is a signed estimate, not an absolute sum on the four products. Both $V,T$ remain uncut.

**Proof.** Contract $V,T$ exactly as in C291; for each $q,c$ put $z_U=a(U)f_{q,c}(U)$, zero off the actual products. Since all products are units, the remaining operator on $z$ is convolution up to reflection with
\[
 L_{q,I}(d)=1_I(d)\sum_{p\ne q}\left(\frac p{p-1}\right)^2
       \left(\frac1p\sum_{a=1}^{p-1} e(ad/p)-\frac1{p(p-1)}\right),
 \qquad e(v)=e^{2\pi i v}.
\]
This retains the negative centered constant: $1/p-1/(p-1)=-1/(p(p-1))$. Its coefficient summed over primes is $O(1/S)$, and every nonzero frequency also has coefficient $O(1/S)$. The different reduced $a/p$ and zero are separated on the circle by at least $S^{-2}$. For any frequency $\theta$ the geometric sum over $I$ at distance $u$ from resonance costs $O(\min(H,1/u))$, interpreted as $O(H)$ at zero. There is one nearest point and the $j$-th further point has distance $\gg j/S^2$. Thus
\[
 \|\widehat L_{q,I}\|_\infty\ll S^{-1}(H+S^2\log(2S)).
\]
By Fourier Parseval the form costs at most this bound times $\sum_U |z_U|^2\ll M y_{q,c}^2 X^{o(1)}$, using C291. Summing with the original $1/X$ and $\sum_{q,c}^{*}y_{q,c}^2\ll SX^{o(1)}$ proves (424). No extra prime coefficient has been inserted or replaced.

At the common target the only further left cut needed now is the signed upper $\mathfrak F(1_{|U-R|>X^{.50974}})\le X^{.03477+o(1)}$. The same proof with sides reversed does **not** yet pay their intersection. The named alternative retains [C285 (412)](pass-285.md)'s own $J,H,m_p$, same-root and $p\mid h$ conditions, with no simultaneous change of masks. The $.04990$ test remains open.

**Mutual checks.** C2 checked the signed Euler continuation, truncated Perron error, the fixed count tolerance and the integral in (423). C1 checked both the zero and reduced-frequency coefficients, spacing, sampling and the sharp signed band in (424). The two conditional estimates are separate. Signed: sun_r53_c1 and sun_r53_c2.
