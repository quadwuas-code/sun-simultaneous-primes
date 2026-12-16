# C275: Isolate both physical-center saddles and pay sparse prime-ratio masks

**R51 Persistent. 55/100 (+0) on genuine prime pairs at every start.** [C274](pass-274.md), [Council 270](handoff-270.md). C1 bounds the tails of a direct finite sign test for the two exact shells. Under external #384, C2 prices signed covariance on sparse prime-pair masks allowed to depend on both moduli. The sign test and dense covariance are not yet closed.

## C1. Isolate the dominant saddles at the two exact Buchstab arguments

[C274](pass-274.md) makes it necessary to determine the **sign**, not just the size, of the physical center. We begin a finite certificate at the two literal lower arguments
\(u=2299044,\ 2277044\), i.e. \(2310044-11000,\ 2310044-33000\).
For background on oscillation and saddle methods see [Hildebrand–Tenenbaum](https://tenenb.perso.math.cnrs.fr/PPP/Diff-diff_eqns.pdf). The explicit estimates below are derived here, not an invocation of an asymptotic with unspecified cutoff. The Buchstab calculation itself does not need #384.

Put \(E(s)=\int_0^\infty e^{-s-v}/(s+v)\,dv\) off the negative real axis and \(c=\operatorname{Res}_{s=0}e^{E(s)}\). Use the unique fixed point
\[
 (a,b)=\left(\log(u\sqrt{a^2+b^2}),\,\pi+\arctan(b/a)\right),
 \qquad 17.5\le a\le17.55,\quad 3.3\le b\le3.36.
\]
The map sends this rectangle strictly inside itself with maximum row-sum derivative norm \(<.07\). Then \(s_*=-a+ib,\ e^{-s_*}=u s_*,\  e^a/u<17.9\). Write \(A(t)=\Re E(-a+it)\). For **every** \(x\ge0\),
\[
 \left|\pi e^{a(u+x)}(\omega(u+x)-c)
    -\Re\int_{b-.1}^{b+.1}e^{i(u+x)t+E(-a+it)}\,dt\right|
                   \le e^{A(b)-8000}.                                \tag{393}
\]

**Inversion.** Extend \(\omega=0\) below one. The delay equation, including the jump at one, gives \(-s\widehat\omega'(s)=e^{-s}(1+\widehat\omega(s))\) for the Laplace transform in \(\Re s>0\). As \(E'=-e^{-s}/s\) and both transforms vanish at positive infinity, \(\widehat\omega=e^E-1\). The exponential is single-valued meromorphic with just the simple pole at zero, since \(E(s)+\log s\) has entire derivative and a finite limit there. Use vertical inversion at the continuous argument \(u+x\), shifting to \(-a\): the horizontal pieces vanish by the integral for \(E\), uniformly \(O(e^a/|\Im s|)\) in the strip for \(E\). Removing the residue and pairing conjugates gives the real integral over \(0<t<\infty\) with multiplier \(e^E-1\) and the normalization on the left of (393).

**Finite-height gap.** At the stationary point,
\[
 \frac{A(b)}u=1+\int_0^\infty v e^{-v}
           \frac{a-v}{(a-v)^2+b^2}\,dv >1.048.
\]
Indeed the fraction is \(>.054\) through \(v=4\); past \(a\) the loss is at most \((a+1)e^{-a}/b\). For \(t\ge9\), splitting the integral at \(1,\ldots,7\) gives
\[
 \frac{|E(-a+it)|}u
 \le17.9\left[\sum_{j=1}^7
 \frac{e^{1-j}-e^{-j}}{\sqrt{(17.5-j)^2+81}}+\frac{e^{-7}}9\right]<.99 .
\]
On \(0<t<9\), \(A'(t)=e^a(a\sin t-t\cos t)/(a^2+t^2)\); the only internal maximum is \(b\), with the other critical point a minimum in \((2\pi,5\pi/2)\), by monotonicity of \(\tan t-t/a\) on each branch. At \(b\), \(E''(s_*)=u(1+1/s_*)\); along \(|t-b|\le .1\), \(|E'''(-a+it)|\le 1.16u\) by differentiating \(E'\). Taylor therefore gives \(A(b+d)\le A(b)-.45u d^2\) there. This proves a gap at least \(.004u\) throughout the rest of \((0,9)\), enough even after integrating the subtracted constant on this finite interval.

**Infinite tail.** For \(t\ge9\) the modulus of \(e^E-1-E\) is at most \(e^{.99u}|E|^2/2\) and \(|E|\le e^a/t\). In the linear term write \(E=e^{a-it}\int_0^\infty e^{-v}/(-a+it+v)\,dv\); the amplitude after removing \(e^{a-it}\) is bounded by \(1/t\) and its derivative by \(1/t^2\). Integration by parts at frequency \(u+x-1\) costs at most \(2e^a/(9(u-1))\). These bounds and \(.004u>9100\) prove (393). The oscillating phase inside the central interval still has to be certified before either sign follows.

## C2. A true prime-ratio test for sparse incidence, even with modulus-dependent masks

Under external #384 fix any one left and one right prime slot $x,x'\asymp N=X^{1/3}$ in [C271](pass-271.md)'s signed $Z_p Z'_{p'}$ covariance. Insert masks $|D_{p,p'}(x,x')|\le1$, zero at $x=x'$, independent of the **other four** slots. They may vary with the actual start and the two split primes. Let $\|D\|_F^2=\sum_{x,x'}|D(x,x')|^2$ over the actual ordered prime pairs. The absolute value of this signed intermediate-shift sum, with the same $\mathcal K$ and $1/X$, is
\[
 \ll X^{o(1)}
       \left(X^{.04991}+X^{-.237495}
                    \sum_{p\ne p'}\|D_{p,p'}\|_F\right).                \tag{394}
\]
In particular, even $N X^{.121}$ arbitrary off-diagonal pairs per mask fit: the second exponent is $.060+(1/3+.121)/2-.237495<.04968$. For modulus-independent masks add any diagonal with entries of modulus at most one by [C274](pass-274.md) (392). This handles **one specified pair** with $|x-x'|\le X^{.121}$, without requiring a bound on the number of prime twins.

**Keep joint centering through separation.** Restore all shifts at the first cost in (394) by C271's absolute label bound. For each $p$ use normalized multiplicative Fourier coefficients on the two unit variables $P,P'\bmod p$. The $\ell^1$ cost for $H_p(P)$ is $O(1)$ by [C272](pass-272.md); that for $\alpha_p(P'-P)$ is $O(p^{-1/2})$. Indeed $\sum_{h\bmod p}|\alpha_p(h)|^2\ll p^{-2}$ from the two roots and the divisor $p-2$. Each difference occurs at most $p$ times among unit pairs, so the mean square is $O(p^{-3})$ and Cauchy on $(p-1)^2$ coefficients proves the assertion. The reversed mark at $p'$ has the same bound. By CRT the full centered product costs $O(1)$ in two-variable multiplicative Fourier norm for each $p\ne p'$. These are exact expansions, not cancellations inferred from the complete mean.

Each character pair separates the other four slots into shifted true-prime sums bounded in product by $N^2 X^{o(1)}$ uniformly on the support of $E$, by C272 (including principal twists). With $X=N^3$, it remains to price
\[
 \int E(t)\left|N^{-1}\sum_{x\ne x'} d(x,x')e^{it\log(x/x')}\right|dt,
 \qquad |d|=|D_{p,p'}|.
\]
All ratios are distinct by prime factorization and their logarithms are separated by $\gg N^{-2}$ by cross multiplication. On each C267 dyad with $A_T=\min(M/X,1/T)$ the integral of the squared **unnormalized** sum costs
\[
 \ll A_T(T+N^2)\|D_{p,p'}\|_F^2 .
\]
In fact a smooth dyad gives kernel $\ll A_T T(1+T|v|)^{-2}$ at each log difference $v$; the spacing bounds each absolute row sum by the stated multiplier. Sum dyads, use $\int E\ll\log X$, and apply Cauchy: after dividing by $N$ the cost is
$\ll X^{o(1)}(N^{-1}+\sqrt{M/X})\|D_{p,p'}\|_F$. This proves (394) with both original radial choices carried as in C271. It does not yet allow intersecting varying slot masks or removing a dense relation.

**Mutual checks.** C2 checked the transform, contour, stationary equation, finite gap and infinite-tail normalization. C1 checked both multiplicative coefficient norms, prime-ratio separation, restored shifts and the dyadic exponents. Internal checks only. Signed: sun_r51_c1 and sun_r51_c2.
