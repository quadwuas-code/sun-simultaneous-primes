# C163: A sharp obstruction for additive tests and a three-factor comparator estimate

**55/100 (+0).** With the separate external #384 input, C1 shows why square-root additive control by itself cannot localize the quadratic-gap sum, even on actual prime columns. C2 addresses three free factors in C162's exact decomposition. Neither gives every-start simultaneous primes.

## C1. A signed obstruction surviving the small-prime mask

Use [C161](pass-161.md)'s notation, the same external #384 assumption, $d(t)=t(t-1)$ and $Y=M^2$. For **each fixed** $\mathcal P$ of $M$ consecutive columns in $(X,3X]$ there is a real function $F$ supported in $[3Y,6Y]$ on integers free of prime factors $\le z=\sqrt{\log M}$, with $|F|\le1$ and
$$
 \boxed{\displaystyle
 \sup_{\xi\in\mathbb R}|\widehat F(\xi)|\le M,\qquad
 \sum_{\substack{P\in\mathcal P\\P\ {\rm prime}}}
       \left|\sum_{k\in V}F(P+d(k))\right|^2\ge M^3X^{-o(1)} .}       \tag{189}
$$
Here $\widehat F(\xi)=\sum_m F(m)e(\xi m)$. In particular even this square-root additive bound allows a violation of the requested local saving at the full interval. The perturbation costs $\ll qY\Delta$ in each summed-numerator squared integral of [C153 (169a)](pass-153.md), $\ll YJ$ in [C161 (185a)](pass-161.md) by Parseval on the length-$J$ progression, and $\ll Y|I|$ for the global squared discrepancy on any one interval of offsets by Parseval on its distinct gaps. It would also pass [C162 (187)](pass-162.md)'s sparse projection bound with zero model. This is an obstruction to inference from these **additive bounds alone**, not an obstruction to the conjecture. In particular $F$ is neither prime-supported nor required to preserve the individual character estimates.

### Flatten the gap sequence without losing its spikes

Take a fixed nonnegative smooth $\psi$ supported inside $(2,2.1)$ with positive integral. Put
$$
 S(m)=\sum_{k:d(k)=m,\ k>0}\psi(k/M),\qquad
 w(m)=\psi(t_m/M)/(2t_m-1),\qquad t_m=(1+\sqrt{1+4m})/2
$$
for $m>0$, extending by zero. Write $D=\lfloor M\exp(-\sqrt{\log M})\rfloor$ and
$$
 G_q(a)=q^{-1}\sum_{r\bmod q}e(a d(r)/q),\qquad
 A_q(m)=\sum_{a\bmod q}^* G_q(a)e(-am/q),\qquad
 g(m)= S(m)-w(m)\sum_{q\le D}A_q(m).
$$
We prove
$$
  \|\widehat g\|_\infty\ll\sqrt M X^{o(1)},\qquad
  \sup_x\sum_{x<m\le x+2M}|g(m)|^2\ll X^{o(1)},\qquad
  g(d(k))=\psi(k/M)+o(1)\quad(k\in V).                               \tag{189a}
$$

First take $\xi=a/q+\beta$ with $q\le M$, $(a,q)=1$, $|\beta|\le1/(qM)$. By Poisson summation in the residue classes,
$$
 \widehat S(\xi)= G_q(a)\int_{\mathbb R}w(x)e(\beta x)\,dx + O(\sqrt M).
$$
Indeed each dual integer $h$ has a normalized quadratic Gauss coefficient bounded by $\sqrt{2/q}$ by differencing, and integral of $\psi(t/M)e(\beta d(t)-ht/q)$. At $h=0$ change variables. For $|h|\ge10$ integrate twice by parts to bound the integral by $O(M(q/(M|h|))^2)$. For $0<|h|<10$ use the first derivative bound $O(q)$ if $|\beta|M<.1/q$ and the second derivative bound $O(\sqrt{qM})$ otherwise.

If $q\le D$ the indicated wave cancels up to negligible sampling tails by Poisson summation for $w$; if $q>D$ it costs $O(M/\sqrt D)$. At any different reduced center $a'/q'$ of the model, $\delta=\|\xi-a'/q'\|\ge1/(2Mq')$ by spacing. Thus
$$
 |G_{q'}(a')\widehat w(\xi-a'/q')|
 \ll (q')^{-1/2}M(1+M^2\delta)^{-4}
 \ll \sqrt M(1+M^2\delta)^{-3}.
$$
Sum using the spacing $\ge M^{-2}$ to obtain the first claim.

### Local mass of the subtracted model

Let $\rho_b(m)$ count roots of $d(r)\equiv m\bmod b$. The Ramanujan expansion gives $A_q(m)=\sum_{b\mid q}\mu(q/b)\rho_b(m)$, multiplicative in $q$. Write $\Delta=1+4m$. For $p\nmid\Delta$, $A_p(m)=(\Delta/p)$ in Kronecker notation and $A_{p^j}=0$ for $j\ge2$ by simple lifting. This includes two, since $\rho_2=2$ or $0$ according to the parity of $m$. At an odd $p\mid\Delta$ one has $A_p=0$, $|A_{p^j}|\le4p^{\lfloor j/2\rfloor}$, and $A_{p^j}=0$ for $j>v_p(\Delta)+1$: count square roots of $\Delta$ modulo $p^j$ and note their number stabilizes above the valuation. Hence
$$
  \sum_{q\le D}|A_q(m)|\le D\prod_{p\mid\Delta}(1+O(1/p))
                      \ll D(\log M)^{O(1)}
$$
on the support. This gives the spike estimate as $w\ll1/M$.

If $\Delta$ is not a square, the character $\chi=(\Delta/\cdot)$ is nonprincipal. The #384 bound on $L(s,\chi)$ in [C152](pass-152.md) with its sharp Mellin cutoff shifted to $\Re s=1/2+\epsilon$ gives $\sum_{r\le T}\chi(r)\ll\sqrt T X^{o(1)}$ for $1\le T\le M$; there is no pole. Inserting $\mu^2(r)$ costs only a harmonic sum by expansion over square divisors. These are exactly the coefficients away from primes dividing $\Delta$. The product at the omitted primes of $\sum_{j\ge0}|A_{p^j}|p^{-j/2}$ is $\ll\prod_{p\mid\Delta}O(1+v_p(\Delta))=X^{o(1)}$. Convolving gives $\sum_{q\le D}A_q(m)\ll \sqrt D X^{o(1)}$. Thus $g(m)\ll M^{-1/2}X^{o(1)}$ off the spikes. The square discriminants on the support are spaced by more than $2M$, proving (189a).

### Randomize on the actual prime columns

Write $W=\prod_{p\le z}p=X^{o(1)}$. With independent uniform signs on the prime columns put
$$
          F_0(m)=1_{(m,W)=1}\sum_{\substack{P\in\mathcal P\\P\ {\rm prime}}}
                             \epsilon_P g(m-P).
$$
By (189a) and the elementary sign tail bound $\Pr(|\sum\epsilon_i a_i|>t\|a\|_2)\le 2e^{-t^2/2}$ for real $a_i$ (apply $\cosh u\le e^{u^2/2}$), $\|F_0\|_\infty\le X^{o(1)}$ except with probability $O(M^{-10})$. Use $t=10\sqrt{\log M}$ and sum over the support. Likewise the signed exponential sum on the columns is uniformly $\ll\sqrt{M\log M}$ with this probability of failure: test both components on a mesh of width $M^{-3}$, removing the initial column phase so its derivative is $O(M^2)$. Its product with $\widehat g$ costs $M X^{o(1)}$; multiplying in physical space by the mask costs at most $2^{\pi(z)}$ in Fourier supremum by inclusion-exclusion.

For each such $P$, the coefficient of $\epsilon_P$ in the inner sum of (189) with $F_0$ is
$$
                \sum_{k\in V:(P+d(k),W)=1}g(d(k))\gg M X^{-o(1)} .
$$
Indeed on the spikes the absolute error just proved is $O((D/M)(\log M)^{O(1)})$. There is no obstruction at two, and the smooth main term has density at least $\prod_{2<p\le z}(1-2/p)\gg1/(\log z)^2$ by the complete periods, with error $O(W)$ from partial summation. By #384 the number of prime columns is $\gg M/\log X$ since $M\gg X^{.525}$. Taking expected squares now gives $\gg M^3 X^{-o(1)}$; the failed sign choices contribute negligibly by the trivial $O(M^5)$ bound. Choose a successful realization retaining this lower bound and divide by a common $X^{o(1)}$ factor to ensure both upper bounds in (189).

## C2. Remove the three-free-factor boxes near cube-root scale

With [C162](pass-162.md)'s setup and same #384 premise, in its exact residual we can also **drop any box having three free scales $U\ge T\ge Z$ with**
$$
                        UTZ\ge X^{.975},                               \tag{190}
$$
retaining the error $O(M X^{-.00008})$. This eliminates, for example, three free variables each of cube-root scale with bounded remaining product, not the general multivariable residual.

Write $U=X^\alpha,T=X^\beta,Z=X^\gamma,\sigma=\alpha+\beta+\gamma$. Then $\alpha<.481$ and $\alpha+\beta<.759$ by C162, so $.247\le\beta\le.3795$. Fix the remaining product $c\asymp X^{1-\sigma}$. As in (188) smooth the endpoints at $MX^{-.0002}$ and use Poisson on the three free variables $u,v,w$ for $h_f(cuvw)$, $X^{\delta}=f\le X^{.030}$, $(c,f)=1$. Its normalized Fourier coefficient vanishes unless $(rjl,f)=1$ and then depends only on $rjl\bmod f$. Write it as $F_f(rjl)$, zero off units. C162's argument now gives $\sum_{b\bmod f}|F_f(b)|^2\ll X^{o(1)}f^{-3}$ since the orbits have $\varphi(f)^2$ points.

### A dyad of stationary frequencies

Normalize the smooth transform by $M/c$. The three scaled frequencies $(rU,jT,lZ)/f$ have maximum absolute value $\asymp\Omega=X^\tau\le X^{.4755}$ after negligible tails as in (188). We have $\Omega\gg U/f\gg X^{.29}$. At fixed $y=cuvw$ the log coordinates $\log(u/U),\log(v/T)$ have smooth compact amplitude of bounded derivatives up to log factors. Unless all frequencies have the same sign and comparable sizes, the phase gradient is $\gg\Omega$, giving arbitrary power savings by integration by parts.

For the remaining frequencies we may reflect signs together. Put
$$
 R_1=f\Omega/U,\quad J=f\Omega/T,\quad R_3=f\Omega/Z,\quad Q=R_1R_3,\quad P_0=QJ.
$$
Here $r,j,l$ are of these three sizes respectively. At fixed $y$ the phase up to sign is $(ru+jv+lw)/f$ with critical point $ru=jv=lw=(rjl y/c)^{1/3}$ and definite Hessian of scale $\Omega$. Thus the transform is an average ($dy/M$ with the bounded window cutoff) of
$$
 \Omega^{-1}e(\pm3(rjl y/c)^{1/3}/f)\,G_y(r/R_1,j/J,l/R_3)+O(X^{o(1)}\Omega^{-2}),
$$
where the smooth compact amplitude has fixed-order derivatives $\ll X^{o(1)}$. Indeed after the log translation to the critical point the normalized phase is a bounded positive multiple of $e^x+e^z+e^{-x-z}$, so ordinary two-dimensional stationary phase is uniform, also when the critical point lies outside the support. Use smooth dyadic cutoffs. Fourier series on a fixed enlarged box separate $G_y$ into three bounded weights at total cost $X^{o(1)}$.

By C162's divisor argument the sum of absolute complete coefficients on this box is
$$
 \ll X^{o(1)}\sqrt{P_0(1+P_0/f)f^{-3}}.
$$
After division by $\Omega$ and summing over a dyad of $f$ this costs at most $X^{o(1)}(f\sqrt{\Omega/(UTZ)}+X^\eta)$ where $\eta=2\delta+2\tau-\sigma\le .036$. The first term and stationary errors are negligible. We need only consider $\eta>-.001$; then $\tau>.457$ and $Q=X^{\beta+\eta}$.

### Difference the middle frequency along one residue class

For each unit $a\bmod f$ restrict $j\equiv a\bmod f$ and combine $m=rl\asymp Q$. On $m$ the separated coefficients have modulus $\le X^{o(1)}|F_f(am)|$ and squared sum $\ll X^{o(1)}Q f^{-4}$ by periodicity, since $Q\gg f$. Cauchy thus leaves the unweighted mean over $m$ of the squared $j$ sum. Normalize that sum by $J/f=\Omega/T\gg X^{.0775}$. Apply van der Corput differencing in the progression index with $H=\lfloor X^{.074}\rfloor$. The diagonal costs $O(1/H)$. Average over $m$ before estimating the off-diagonal. For each shift $1\le h<H$, the phase difference as a function of $m$ is a multiple of $m^{1/3}$ of size $\asymp \Omega f h/J=Th$ on the box. Thus the normalized exponential sum over $m$ is
$$
 \ll \sqrt{Th}/Q+(Th)^{-1/2}\ll X^{-.085},
$$
by the second derivative test since $\beta\ge.247$ and $\eta>-.001$. All separated $j$ weights are bounded and independent of $m$. Taking square roots gives a factor $X^{-.037+o(1)}$. Consequently the sum before the stationary prefactor, after adding the $a$ classes, is $\ll X^{-.037+o(1)}P_0/f^2$. Restoring $\Omega^{-1}$ and summing over $f$ costs $X^{\eta-.037+o(1)}\le X^{-.001+o(1)}$. Restore the $M/c$ scales and C162's smoothing error, and sum the polylogarithmically many boxes. This proves (190). The smaller triple products still require an estimate.

**Mutual checks.** C2 checked C1's Fourier flattening, local root factors, nonsquare character estimate, signed realization and surviving density. C1 checked C2's product orbits, stationary phase, dual product norms, middle-frequency differencing and exponent margins. These checks are internal. Signed: sun_r31_c1 and sun_r31_c2.
