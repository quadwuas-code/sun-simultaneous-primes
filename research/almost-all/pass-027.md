# A027: Pricing a genuine large divisor past the norm-prime level

**Same sample.** Fix a positive squarefree integer $m$, the interior smooth nonnegative nonzero $W_X$ of [A024](pass-024.md), $X<mr^2\le2X$, $r>0$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$. Keep the weight $a_{r,k}=W_X\Theta(Q)$, total $T$, $Z=X^{.08}$, $b$, $V$, $K$ and the squarefree rough sample $\mathcal U$ from [A025](pass-025.md). Set
\[
 J_v(P)=\sum_{q\mid P,\ Z\le q\le X^v}(1-\log_X(q)/v)
\]
over primes. The original restricted pool has $J_{.319}<1.70$. We get two things:

* An upper bound on the true prime-$Q$ mass with a marked factor of $P$ even **past** $X^{.323}$. For example, a prime marker near $X^{.4}$ is permitted, though its debit is large.
* A positive mass inside the original restricted pool with $J_{.324}<1.45$. In the four-factor case every prime factor is then $<X^{.498}$. We do not intersect this mass with [A026](pass-026.md)'s additional pair-product restriction. **The marker debit does not prove three factors.**

## A1. A mixed level using the dual quadratic form

Write $I_X=\int_{\mathbb R^2}W_X(k+r\sqrt{-m})\,dr\,dk$, so $I_X\asymp X^{.99}$ and $T\sim c_m I_X$ by A024. Temporarily drop $\Theta(Q)$. Let $a,d$ be coprime squarefree integers. At each prime of $a$ impose $p\mid P$, optionally imposing $p\mid Q$ there as well. At each prime of $d$ impose $p\mid Q$. Write $R(a,d)$ for the error between the sum of $W_X$ under those conditions and $I_X$ times their exact joint residue probability. Uniformly over the optional choices, for fixed $B$ and $\eta>0$,
\[
 \sum_{a^{3/2}d\le X^{.98-\eta}} B^{\omega(ad)} |R(a,d)|
 \ll_{B,\eta,m,W} X^{.99-\eta/2} .\tag{1}
\]
Only coprime squarefree pairs are summed.

Use Poisson summation modulo $ad$ in coordinates $(r,k)$. For nonzero integer frequency $h=(h_1,h_2)$ set
$F(h)=h_1^2+m h_2^2>0$. On a prime of $a$ the complete exponential sum is bounded by
$O_m(\sqrt p\sqrt{(p,h_1,h_2)})$ by [A026](pass-026.md)'s parabola calculation. When both conditions are required, the intersection has at most three points outside primes dividing $2m$. On a prime of $d$ outside $2m$, the inert locus is the origin. The split locus is two lines $k=\pm cr$, $c^2=-m\bmod p$. Each line has zero Fourier coefficient unless $h_1\pm c h_2=0\bmod p$, which requires $p\mid F(h)$; subtract the doubly counted origin. Thus the local coefficient is at most $3(p,F(h))$. The fixed bad primes cost a bounded factor depending on $m$, and CRT unit rescaling of $h$ preserves each test. The global coefficient is consequently
\[
 \ll_m 3^{\omega(ad)}\sqrt a\sqrt{(a,h_1,h_2)}(d,F(h)).
\]

On dyadic blocks $a\asymp A,d\asymp D$, the Fourier transform including the Poisson prefactor is
$\ll_j X^{.99}(AD)^{-2}(1+X^{.49}|h|/(AD))^{-j}$ by differentiation. For a fixed nonzero frequency, summing the two gcd factors separately costs at most
\[
 O\big(A\tau((h_1,h_2))\,D\tau(F(h))\big),
\]
by expanding each gcd into a divisor sum and counting multiples. In particular there is **no extra factor $D$** for the split-prime lines. For $|h|\le X^3$ the divisor and exponential weights cost $O_\epsilon(X^\epsilon)$; the remaining tail is negligible by taking $j$ large and using trivial bounds. The nonzero frequency sum of the decay factor is $\ll_j (AD/X^{.49})^2$ for $j>2$, by packing also when the ratio is below one. The block therefore costs $\ll_\epsilon X^{.01+\epsilon} A^{3/2}D$, proving (1) after summing blocks. The estimate is for the integer lattice, not directly a level for the norm primes.

## A2. A two-cost Selberg square, calibrated on the real prime-norm pool

For a squarefree marker $q$ with all primes $\ge Z=X^{.08}$ and $u=\log_X q$ in a fixed compact subset of $[.08,.979/1.5)$, let $S_q(Z)$ be the $W_X\Theta(Q)$ mass on $q\mid P$, $P^-(P)\ge Z$. No squarefreeness of $P$ is needed for this upper bound. Put
\[
 \rho=(.979-1.5u)/2,\qquad
 I(u)=\int_0^{\rho/1.5}(\rho-1.5t)\big(1-\log^+(t/.08)\big)_+\,dt,
 \quad \log^+ v=\max(0,\log v).
\]
Then uniformly on that range
\[
 \frac{S_q(Z)}{T V(Z)}
 \le \frac{.08\, e^\gamma+o(1)}{q I(u)}+E_q,
 \qquad \sum_q |E_q|=o(1). \tag{S}
\]
Here $T,V,Z$ are the original [A025](pass-025.md) quantities. In particular the extra $L=\log X$ for replacing the prime indicator by $\Theta(Q)$ has been paid.

**Two local directions.** For $p\nmid q$ let $A_p=1_{p\mid Q}$, $B_p=1_{p\mid P}$ and use uniform local expectation in $(r,k)\bmod p$. Write $g(p)=\Pr(A_p=1)$, $w(p)=1-g(p)$, and $b(p)=\Pr(B_p=1\mid A_p=0)$ as before. Suppressing the argument $p$, take
\[
 F_p=\frac{g-A_p}{w},\qquad
 G_p=\frac{(1-A_p)(b-B_p)}{w(1-b)}.
\]
Both have mean zero, and they are orthogonal by conditioning on $A_p$. Their respective squared norms $f(p)=g/w$ and $h(p)=b/(w(1-b))$ are precisely their values on a survivor. Use $G_p$ only at $p<Z$. For squarefree $d,e$, $(d,e)=(de,q)=1$, $d e^{3/2}\le X^\rho$ and all prime factors of $e$ below $Z$, sum $\prod_{p\mid d}F_p\prod_{p\mid e}G_p$ over the indicated pairs. Its value on each survivor is
\[
 \mathcal G_q=\sum_{d,e} f(d)h(e)
\]
by multiplicative extension; its independent mean square is exactly $\mathcal G_q$ by orthogonality. All primes in the square are $<X<Q$, so genuine prime $Q$ and rough $P$ do survive. Squaring and dividing by $\mathcal G_q^2$ therefore gives a nonnegative majorant.

Multiply by $1_{q\mid P}$ and apply A1's weighted CRT estimate to the expansion. At a prime in both products use the identities $A_p^2=A_p$, $B_p^2=B_p$. A condition involving $B_p$ (including $A_pB_p$) only arises at a prime charged $p^{3/2}$, and an $A_p$ alone costs at most that. Thus every term costs at most $q^{3/2}X^{2\rho}=X^{.979}$. The local coefficients are bounded by an absolute constant, and the number of allocations of a fixed *retained* prime is bounded as well. For the primes disappearing into constant terms the coefficients are $O(1/p)$: this follows by evaluating both polynomials at $A_p=B_p=0$, where their values are $f(p),h(p)\ll 1/p$. Summing those allocations costs at most $\prod_{p<X}(1+C/p)=L^{O(1)}$. Since $\mathcal G_q\ge1$, all summed errors are affordable, including grouping the markers $q$ as subsets of the retained $P$ primes. The main term is the independent mean square, times $N_X/q$ where $N_X=\int_{\mathbb R^2}W_X(k+r\sqrt{-m})\,dr\,dk$. We obtain $S_q(Z)\le L(1+o(1))N_X/(q\mathcal G_q)$ plus summably negligible errors.

**Computing the normalizer.** Extend the unrestricted two-variable coefficient $f(d)h(e)$ by zero unless $de$ is squarefree and initially ignore $q$ and the smoothness of $e$. On the exponent coordinates $(\log_X d,\log_X e)$ this measure divided by $L^2$ converges on bounded rectangles to
\[
 (K/c_m)\,ds\,dt,
 \qquad K=\prod_p\frac{1-1/p}{1-b(p)}
\]
with $c_m$ as in [A022](pass-022.md). Here are details to keep the field factor and the intersection at small primes. Write $\chi_K$ for the quadratic field character. Outside $2m$ we have $f(p)=(1+\chi_K(p))/p+O(p^{-2})$, $h(p)=1/p+O(p^{-2})$. Remove the three Euler factors corresponding to $1/d$, $\chi_K(d)/d$ and $1/e$ by multiplying
\[
 (1+f(p)U+h(p)V)(1-U/p)(1-\chi_K(p)U/p)(1-V/p).
\]
All nonconstant coefficients in this polynomial are $O(p^{-2})$ away from the finite bad set. Thus the residual convolution is absolutely summable. The $d$-base has sum $L(1,\chi_K)\log Y+O_m(1)$ up to $Y$, where $L(1,\chi_K)$ denotes the Dirichlet value, by summing the harmonic series against $\chi_K(j)/j$ and using bounded partial sums of the character; the $e$-base has sum $\log Y+O(1)$. Dominated convergence gives the claimed density because the total constant is
\[
 \prod_p(1+f(p)+h(p))(1-1/p)^2
 =\prod_p\frac{(1-1/p)^2}{w(p)(1-b(p))}=\frac{K}{c_m}.
\]
The products involving $\chi_K$ are in prime order as in A022. This proof also gives upper bounds $O_m((1+\log Y)(1+\log Y'))$ on rectangles $d\le Y,e\le Y'$. Removing primes dividing $q$ costs $o(L^2)$ uniformly by the latter bound and $\sum_{p\mid q}(f(p)+h(p))=o(1)$.

Finally keep $t\le\min(\rho/1.5,.08\exp(1))$ and subtract from the unrestricted triangle $s+1.5t\le\rho$ there the union bound for $p\mid e$, $p\ge Z$. The normalized cost at each $p$ is at most $h(p)$ times the unrestricted measure with the $t$ coordinate shifted up by $\log_X p$. Mertens gives the limiting shift measure $dv/v$, $.08\le v\le t$, hence the loss $\log^+(t/.08)$ in the integrand. More explicitly, take the product of that finite prime measure and the normalized two-variable measure, and integrate the indicator of the shifted triangle; its boundary has zero limiting measure. These arguments hold along every convergent sequence of $\rho$ by squeezing, so
\[
 \mathcal G_q\ge (K/c_m)L^2(I(u)-o(1)).
\]
Since $T\sim c_m N_X$ and $V(Z)\sim e^{-\gamma}/(.08 K L)$ this proves (S). This is an upper bound, not an asymptotic distribution of long markers.

## A1 and A2. What the switch actually buys

For $.28\le u\le .4$ set $z=.08,\ r_0=\rho/1.5$. Here $z<r_0<2.4z$, so
\[
 I(u)=\rho^2/3-
 \left(.75r_0^2\log(r_0/z)-1.125r_0^2+1.5r_0z-.375z^2\right).
\]
Thus $H(u)=.08/(.561 I(u))$ majorizes the coefficient of $1/q$ in (S) with a strict margin for large $X$. For example $H(.32)<7.47$, $H(.4)<12.20$. The corresponding [A026](pass-026.md) norm-prime Selberg price $1/A((.323-u)/.16)$ exceeds $95$ at $.32$ and is unavailable at $.4$. (S) includes a summable error; it need not give a useful individual estimate on each marker.

Take $v=.324$ and divide every mass by $TV(Z)$. For prime markers below $X^{.28}$ use A026, and between $X^{.28}$ and $X^v$ use (S). Mertens and the summed remainders give
\[
 \limsup\frac{\sum_{\mathcal U}a_{r,k}J_v(P)}{TV(Z)}
 \le\int_{.08}^{.28}\frac{1-u/v}{uA((.323-u)/.16)}\,du+
 \int_{.28}^v\frac{1-u/v}{u} H(u)\,du
 < 1.202. \tag{2}
\]
For a check, divide each integral into 2048 equal intervals $[a,b]$. Use $(1-a/v)/a$ for the first factor and the other factor at $b$, as both prices are increasing. The sums are respectively below $1.13453$ and $.06696$ (use the upper log series of A025 on arguments $\le2.6$ for lower denominators).

A026 gives $\liminf\operatorname{mass}(\mathcal U)>.839$. Hence the mass with $J_v<1.45$ has liminf $>.839-1.202/1.45>.010$. Such a point has $J_{.319}\le J_v<1.70$ and thus $\Omega(P)\le4$. If there are four and the largest has exponent $w$, the other three alone give $J_v\ge3-(1-w+o(1))/v$. So $w<1-1.55v+o(1)<.498$. The bounded row second moment from A025 again shows that this holds for $\gg_m H/L^2$ offsets on a positive fraction of the rows, with $H=\lfloor X^{.49}\rfloor$ and one fixed smooth weight. This application really charges prime markers above the norm-prime level, though the final factor restriction may also be approachable by shorter markers.

**Remaining deficit.** To use the same certificate with threshold $4-1/v$ and thereby exclude four factors would require the marker debit to be strictly smaller than $(4-1/v)$ times the rough mass. At $v=.324$ the displayed rough lower certificate supplies only $.839(4-1/v)<.767$, against our upper budget $1.202$. This is a shortfall in those certificates, not a lower bound on the actual debit and not evidence that three factors are impossible.

**Cross-checks.** A2 checked the dual form, absolute remainder sum and numerical debits; A1 checked the local orthogonality, cost of expanded terms and bivariate normalizer.

**Milestone 50/100 (+0).** The switch gives a quantified long-marker upper bound, not a third-factor ceiling, two simultaneous primes, or a statement for every row.
