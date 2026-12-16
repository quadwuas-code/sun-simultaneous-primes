# C316: A 399-factor cutoff and an intermediate spectral strip

**R55 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [C315](pass-315.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. For named use take only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified.

## C1. Reduce the rough midpoint comparison from 25,302 to 399 factors

Stay on [C314 (466)](pass-314.md)'s **original** smoother, $\alpha=.000080625$, $P^-(N)>X^\alpha$, counting each true $q$ mark. Put $h=\omega(N)$ and $\delta=1/2200000$. Uniformly eventually,
\[
 \sum_{q,k:\ P^-(N)>X^\alpha,\ h\ge400}
          J(k)|T_\psi(k)| < 10^{-6} B .                              \tag{470}
\]
This absolute estimate is not applied inside [C315](pass-315.md)'s alternative weighted test.

**Compress many labels.** We have $h\le25302$ and $|T_\psi|\le2^h$. Set $b=\lfloor.245h\rfloor$. The mean $\log_X d$ of the products of $b$ distinct primes of $N$ is at most $.245(2.04)=.4998$. Thus a fraction $>1/160$ fit $d\le X^{.503}$. For each such squarefree $d$ use [C309](pass-309.md)'s upper square through $X^\alpha$ with radius $X^{.004}$. It is disjoint from $d,q$; a repeated $q\mid d$ still has density $1/q$ after the original permitted root. On the integer list all rounding costs $X^{.011+.503+.008+o(1)}$ including logs, bounded $h$ weights and multiplicities. The square costs at most $1.1$ times its complete survival product since the dual mean log product is $\le3\alpha+o(1)$.

On fixed positive exponent intervals, [C293](pass-293.md)'s #384 prime estimate gives reciprocal character sum $o(1)$ uniformly, and primes dividing $2qn(n+1)$ there cost $o(1)$. Thus $\sum_q a_q\le\log(.011/.01003)+o(1)<.1$, and
\[
 \prod_{\ell\le X^\alpha}(1-v_\ell)
       =(e^{-\gamma}\delta/\alpha^2+o(1))G_z/L <50G_z/L
\]
by the linear product and $\prod_{z<\ell\le X^\alpha}(1-a_\ell)\sim\delta/\alpha$. Use $J\le1.1L$, $|V|=.1M$, and $B>7\cdot10^{-8}MG_z$ by (391) and [C291](pass-291.md).

**Tilt the truncated products.** With $x_\ell=\log_X\ell$ we have
\[
 \sum_{X^\alpha<\ell\le X^{.503}} v_\ell e^{-32x_\ell}
 = 2\int_\alpha^{.503} e^{-32v}\frac{dv}{v}+o(1)<11.25.
\]
Indeed the integral with factor two is at most $2(\log(1/(32\alpha))-.75+1/e)<11.16$, using $1-u+u^2/2$ through $u=1$ and $e^{-u}$ above one in the resulting upper. Consequently the total $v_d$ for these $b$-fold products is at most $e^{32(.503)}11.25^b/b!$.

After division by $B$, the complete upper for this $h$ is at most
\[
 2\cdot10^9\,2^h e^{32(.503)}11.25^b/(h)_b,
\]
where $(h)_b=h!/(h-b)!$ and the prefactor covers $160(1.1)^2(50)(.1)^2/(7\cdot10^{-8})$. By $\log(1-u)\ge-u/(1-u)$, the log of the part after the prefactor is at most
\[
 g(h)=h\log2+32(.503)+(.245h-1)\log(11.25/h)
                  +h(.245)^2/(2\cdot.755).
\]
Here $g(400)<-37$, $g'(400)<-.38$, and $g''<0$. Summation costs at most $2\cdot10^9 e^{-37}/(1-e^{-.38})<5.4\cdot10^{-7}$, proving (470) after rounding.

Restore [C310](pass-310.md)'s squarefree and exceptional-label cuts at fixed $\alpha$. A signed comparison through arity 399 still needs the $.25090B$ price; reserve (470) **inside** the original $.00004B$ error allowance and leave the $.72B$ complement separate.

## C2. An exact spectral strip for the unresolved first packet annulus

Use [C313](pass-313.md)'s centered arrays and take $I_j=[jh,(j+1)h)$, $h=\lfloor H\rfloor$. Put $K_D(\theta)=\sum_{X^{.00002}<|d|\le X^{.00010}}e(d\theta)$. With $\alpha\in\mathcal A_*$ write $\lambda_\alpha$ for the integral of the signed binomial coefficients times their actual moving retention indicators in $Y^c$, with the packet amplitude omitted. In particular $|\lambda_\alpha|\le2^{112}$. Keep
\[
 W_\alpha(r)=X^{-1/2}\sum_U z_{q,c}(U)R_{p,a}(U)e(rU),\qquad
 \mathcal P(\theta)=\sum_{\alpha\in\mathcal A_*}w_p|\lambda_\alpha|^2
                             |W_\alpha(\theta/h)|^2 .
\]
For the original full signed annulus of (467) we have
\[
 \Re\sum_\alpha w_p\sum_{(j,k)\in\mathcal D}
          Y^c_{\alpha,j}\overline{Y^c_{\alpha,k}}
  =\int_{X^{-.02533}<|\theta|<X^{-.00002}} K_D(\theta)\mathcal P(\theta)\,d\theta
                   +O(X^{.03477+o(1)}) .                              \tag{471}
\]
This returns the whole annulus, not its doubly exceptional part in isolation. Its expression here and the [C314](pass-314.md) deletion are alternatives.

**Pass from packet frequencies to physical frequencies.** In $Y^c$ remove only $e(w_\ell(U-u_j)/X)$ with all masks unchanged. This costs $.03023$ in the summed squared packet norm by (467)'s frame proof, so the annulus error by degree and Cauchy is at most $.00010+(.03023+.03475)/2=.03259$. Now each packet has the common multiplier $\lambda_\alpha$. Orthogonality on $[-1/2,1/2]$ gives the integral with $W_\alpha(\theta/h)$ initially replaced by $A_\alpha(\theta)$ using $e(j\theta)$ instead of $e(U\theta/h)$.

Both $A$ and $(W-A)/\theta$ cost $.03475$ in squared norm integrated over this interval and summed with $w_p$. For $A$ this is packet Parseval and the diagonal. For the quotient expand $(e(\theta(U/h-j))-1)/\theta$ in powers of $\theta$: at order $r-1$ the new packet coefficients contain $(U/h-j)^r$ bounded by one, and the norm multipliers sum absolutely by $(2\pi)^r/r!$. Hence $W$ itself has this price too. Since $|\theta K_D(\theta)|\ll1$, Cauchy gives replacement error $.03475$, and $|\theta|\ge X^{-.00002}$ costs $.03477$.

**Very low strip.** For $|\theta|\le X^{-.02533}$ we have $X|\theta|/h\ll X^{.46493}$. By [C306](pass-306.md)'s localized Plancherel proof each genuine nonprincipal three-prime product mod $p$ twisted by $e(\theta U/h)$ at the opposite height has squared $E$ norm $\ll X^{o(1)}$. After contracting against $D_{q,c}$ this bounds each such integral by $y_{q,c}X^{o(1)}$. The centered additive expansion over $a$ has no principal, and the character columns have squared norm $p/(p-1)$; after $w_p$ the whole $a$ sum therefore costs $\ll y_{q,c}^2X^{o(1)}$ per $p$. Sum over $p,q,c$ by (402)'s trace to get $\mathcal P(\theta)\ll X^{.060+o(1)}$. Thus this strip costs $.060+.00010-.02533=.03477$.

The intermediate strip retains the same actual labels, including $\lambda_\alpha$. Its signed upper, the other packet separations and the independent named and marked tests are not proved.

**Mutual checks.** C2 checked the compression fraction, conditional densities, tilted constants and tail in (470). C1 checked the moving-mask factor, packet quotient, very-low strip and signed return in (471). Each comparison retains its own residual. Signed: sun_r55_c1 and sun_r55_c2.
