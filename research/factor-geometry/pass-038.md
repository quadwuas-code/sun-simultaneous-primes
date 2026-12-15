# C038: Conic cancellation and many forward P2 inputs in every window of length Y^.97

**55/100 (+0) on the pointwise rubric.** The pooled improvement is substantive. For all sufficiently large $Y$, a positive proportion of the integers
$$Y<n\le Y+Y^{.97}$$
have $\gg X'V(n^{.19})$ rows with $n/2<k\le n$, $p=n+k$ **prime**, and $Q=k^2+n$ **squarefree with at most two prime factors**, each at least $n^{.19}$. Constants are absolute; no effective starting point is claimed. This does not say **every** $n$ works, or that $Q$ is prime.

Use [C037](pass-037.md)'s notation and [B036](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ebfbb2eb96c463b08d9b9e4420e2f9e4e58e87b3/research/pointwise-sieve/pass-036.md)'s matched price. We keep the integer-triple switching and the actual prime-$p$ lower separate until the end.

## C1. A complete conic average after binning

First on C037's original dyadic input interval the distribution theorem there improves to
$$D<\min(1/2,(2-\beta)/2.5).$$
For example $D=.43$ works throughout the switched triples with $c=.19,y=.697$, and separately with $c=.20,y=.667$. This is **pooled**, not C035's signed estimate with $n$-dependent coefficients.

Keep C037's rectangles, $m=q_2\asymp B,\ l=q_1q_3\asymp L,\ BL\asymp Y^2$, frequencies $h,h'$ of the same sign, bins of width $c_0Y/\sqrt B$ in $h\sqrt m$ and Cauchy in $l$ and the bins. After removing the $l$ coefficient, majorize the remaining squared sum by a smooth nonnegative weight $W(l/L)$ supported in $[1/2,3]$ and at least one on the original rectangle projection. For each expanded pair write
$$f(l)=(h\sqrt m-h'\sqrt{m'})\sqrt l/d,\qquad x=|h\sqrt m-h'\sqrt{m'}|/\sqrt B.$$
Expand the $d$-periodic product $K_{h,m}(l)\overline{K_{h',m'}(l)}$ in additive Fourier modes and apply Poisson summation. The combined frequencies are $j/d,\ j\in\mathbb Z$, each with a Fourier coefficient bounded by $\tau(d)^2$. Choose $c_0$ small so $|f'|<1/(2d)$ on the enlarged support. The terms with $j\ne0$ have integral $O_A(L(1+L|j|/d)^{-A})$ by repeated integration by parts: the higher derivatives of $f$ of order $a$ are $O_a(L^{1-a}/d)$. Since $L/d$ is at least a fixed positive power of $Y$, their sum is negligible even after all polynomial losses. At $j=0$ the integral is $\ll L\min(1,d/(Yx))$ with the usual diagonal convention, but it is multiplied by the **complete average** of the product.

At an odd prime $s\mid d$ the local factor of that average is
$$
 s^{-1}\sum_{m'a(a-1)=m b(b-1)\bmod s}e_s(u(-ha+h'b))
$$
for a CRT unit $u$. Here $m,m'$ are units. Unless $s\mid(m-m')$ or $s\mid\gcd(h,h')$, impose the equation by additive orthogonality in $t\bmod s$ and shift $a,b$ by $1/2$. The $t=0$ term vanishes. For $t\ne0$ completing the squares gives two Gauss factors of combined modulus $s$; their quadratic characters in $t$ cancel. The remaining sum, up to a constant of modulus one, is $s^{-1}\sum_{t\ne0}e_s(A t+B_0/t)$ with $A=(m-m')/4\ne0$. [Weil's Kloosterman bound](https://doi.org/10.1073/pnas.34.5.204) gives at most $2/\sqrt s$ (when $B_0=0$ the sum before division is $-1$). In the excluded cases even counting the solutions gives at most 2 after division. Thus the complete average is bounded by
$$
 2^{\omega(d)}d^{-1/2}\sqrt{\gcd(d,h,h')\gcd(d,m-m')}.
$$
Only odd squarefree moduli occur, since the even ones give zero for the original counts.

For $m\ne m'$ sum the bound in $d\asymp R$ after expanding the square, dropping the bin condition in the resulting nonnegative estimate and extending the frequency ranges to a common upper endpoint. Cauchy and $\sum_{d\asymp R}\gcd(d,z)\ll R\tau(|z|)$ for $z\ne0$ give a total $\ll R^{1/2}Y^{o(1)}$ uniformly in the pair. This gains $R^{-1/2}$ relative to C037. For $m=m'$ do not claim this gain: summing the kernel for unequal integer frequencies costs $O(BH(R/Y)\log(2H))$ for $H\asymp R\log^J Y$, and the diagonal costs $O(BH)$.

Use C037's spacing estimate for distinct $m,m'$ (the $BH$ term there is unnecessary for them). After Cauchy in $d$, the **square** of the weighted absolute sum of nonzero-mode errors on $d\asymp R$, divided by $(BL)^2$, is
$$
 \ll Y^{o(1)} R^2(1+RB/Y)
 \left(\frac1{BR}+R^{-1/2}(B^{-2}+Y^{-1})\right).
$$
This saves a power throughout the claimed range since $2D<1$, $B\gg Y^y$, $y>2/3$, and $2.5D+\beta<2$. The arithmetic mode and bracketing in C037 are unchanged.

## C2. Shifting the phase to resolve a short window

Take $N=Y^{1-\sigma}$, $\Delta=N/Y$, $\sigma=.03$. Use **fixed** thresholds $Y^c,Y^y$ and the two B036 bins $q_2\le Y^{.84}$ and $q_2>Y^{.84}$ with $c=.19,\ y=.697$. Define $T_i(d)$ as in B036 but on $Y<n\le Y+N$. We show that for $D_1=.427,D_2=.401$,
$$
 \sum_{d\le Y^{D_i}}^\flat\tau(d)^C|T_i(d)-\bar g(d)T_i(1)|
 \ll_{A,C} YN/\log^A Y,\qquad
 T_i(1)\sim M_i\frac{YN}{2\log Y}
$$
with the **same** $M_i$ as in B036.

Do not apply equidistribution in a fixed interval to an aperture that shrinks. For $v=\sqrt Q/Y$ and $z=\sqrt{Q-Y}$, the exact $n$-window asks for
$$
 z-w\le k<z,\qquad
 w=z-\sqrt{Q-Y-N}=\frac{\Delta}{2v}(1+O(1/Y)).
$$
For the upper bracket allow $1/2\le v\le1+2\Delta$, and for the lower take $1/2+2\Delta\le v\le1$: this sandwiches the high-half constraint by $k=vY+O(1)$. Partition $v$ at mesh $\delta=\log^{-K}Y$ with $O(\delta^{-1})$ cells and replace $w$ by its cell supremum/infimum. Since $w<1$, for each root $a$ of $a(a-1)\equiv Q\bmod d$ this is the circle interval $(a/d,(a+w)/d]$ for $\{z/d\}$. Use degree $H=\lceil d\Delta^{-1}\log^J Y\rceil$ in C036's interval approximation, giving coefficients $O(\Delta/d)$ and constant $w/d+O(1/H)$. The error from deleting $q_1\mid d$ in C037 is still negligible since $\sigma<c$.

Use the extra geometric prime boxes of C037. Before the arithmetic factor the bracketing cost is now $O(\delta\Delta Y^2)$: the two endpoint strips have width $O(\Delta)$, weighted by $O(\Delta)$, the cellwise aperture variation is $O(\delta\Delta)$, and the prime box errors all carry the extra $\Delta$. The zero-mode argument works with the same extra factor. For $d=1$ the density calculation of C035 has radial integral
$$\int_{1/2}^1 2v\,\frac{\Delta}{2v}\,dv=\frac{\Delta}2.$$
More explicitly, after dividing by $\Delta$ the weight converges uniformly on this interval to $1/(2v)$; fixed relative strips around the endpoints can be made arbitrarily small in the limiting prime-product measure. C035's fixed-band prime number theorem and reciprocal summation therefore suffice without any short-interval prime number theorem.

**Nonzero modes with the displaced phase.** Keep C1's bins and smooth enlargement. The phase now is
$$ f(l)=\frac{h\sqrt{ml-Y}-h'\sqrt{m'l-Y}}d .$$
Its difference from C1's unshifted phase has $a$-th derivative $O_a(H/(d L^a))$ on the enlarged support, by rationalizing each difference of square roots, since $ml\asymp Y^2$. Here $H/L=o(1)$, so the nonzero Poisson modes remain negligible (reserve slack in $c_0$). For $x>C_0 H/Y$ with $C_0$ sufficiently large, the first and second derivatives differ from their unshifted versions by a small fraction of their magnitudes; the continuous integral still costs $O(Ld/(Yx))$. Use the trivial integral bound for $x\le C_0 H/Y$. It is safe to use the larger kernel
$$\ll L\min(1,H/(Yx))$$
everywhere. The periodic conic average is unchanged.

On $d\asymp R$ use a common $H\asymp (R/\Delta)\log^J Y$ for the upper ranges. C037 spacing summed with this kernel costs $\ll Y^{o(1)}(H^2+B^2H^2/Y)$ for distinct primes, before the conic gain. Equal primes cost $\ll Y^{o(1)}BH$ since $H/Y=o(1)$. The squared divisor-weighted absolute error **relative to $(\Delta BL)^2$** is at most
$$
 Y^{o(1)} R^2(1+RB/(Y\Delta))
 \left(\frac1{BR\Delta}+
 R^{-1/2}\Delta^{-2}(B^{-2}+Y^{-1})\right).
$$
In particular there is a $\Delta^{-2}$ normalization loss on distinct pairs, not just the loss in the number of bins. This saves a power: $2D_i+2\sigma<1$, $D_i+\sigma<y$, and
$$
 2.5D_i+\beta_i+3\sigma=1.9975<2
 \quad(\beta_1=.84,\ \beta_2=.905).
$$
The power slack absorbs all fixed log powers. This proves the two switched estimates, including comparison to the genuine $d=1$ count. As a separate check, even without the conic gain the same argument works at $\sigma=.002$, $D_i=.38,.36$ respectively, because $3D_i+\beta_i+3\sigma<2$.

## Paying the two prices on the same window

Write $Z=YN\bar V(Y^c)/(2\log Y)$, and let $P$ be the B036 count of genuine prime-$p$, squarefree $Q$ with $P^-(Q)\ge n^c$ and $\Omega(Q)\le2$ in this window. The B036 argument for $\sum X'V(n^c)\sim Z$ is valid here: the short period is $\le Y^{.2}$, and the fourth moment remainder is $O(Y^{4c}(\log\log Y)^4/N)$ in addition to the paired terms. The prime count $X'$ remains a full high-half prime interval.

For the actual-prime side replace level $.998$ by $\theta=.984$. In [C033](pass-033.md) take $\theta'=.9845$, $\epsilon=.0005$; the exceptional count is $O(Y^{.9695})$, not the weaker bound from C031. The ordinary-test exceptional kernels cost $O(\sqrt Y\log Y)$ integers globally. Either cost times the trivial per-input bound $O(Y)$ is $o(Z)$. Thus B036's credit with the same $n$-dependent cuts is available after summation. The enlarged switched population uses $Y$-cuts, valid for the **upper** debit.

For reproduction with [B032](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ebfbb2eb96c463b08d9b9e4420e2f9e4e58e87b3/research/pointwise-sieve/pass-032.md)'s 32-round arrays and 10,000 equal cells $[l,r]$ on $[c,y]$:
$$
 1-H_{5178}=.99890325916\ldots,\qquad
 \sum\frac{r-l}{2l}(1+U_{\lfloor1000(.984-r)/c\rfloor})=.82796468182\ldots .
$$
Consequently $P+\tfrac12\sum_i T_{i,p}>.1709 Z$, with $T_{i,p}$ the actual prime-$p$ part of the switched sets. Both signed sums in the B036 test are now $o(Z)$ by the proved weighted estimate; the Selberg coefficients are $n$-independent. The upper debit is
$$
 \frac{1}{2Z}\sum_i T_{i,p}
 \le\frac{.19}{.56145}\left(\frac{.17942}{.427}+\frac{.02354}{.401}\right)+o(1)
 <.16207.
$$
This gives **$P>.0088 Z$**, with slack, unconditionally.

Finally this is spread over $\gg N$ inputs. For detail set $F_n=V(n^c)/\bar V(Y^c)$. On ordinary, nonexceptional inputs B032's unmarked upper gives $P(n)\ll X'V(n^c)$, where $P(n)$ counts the successful rows. Also $\sum_n F_n^2\ll N$: first freeze the upper cutoff at $Y^c$ as in B036 and use the normalized product through $.1\log Y$. Its second moment over a period is bounded by $\prod_s(1+O(1/s^2))$ by CRT, since each normalized factor has mean 1 and differs from 1 by $O(1/s)$. An incomplete last period costs $O(Y^{.2}\log^2Y)$. For the remaining log-product use the **eighth** moment of the centered terms (not the fourth for this squared comparison): above $.1\log Y$ and through $Y^{.1}$ it is $O((\log Y)^{-4}+Y^{.8}(\log\log Y)^8/N)$ by the same expansion with no singleton indices. Thus the exceptional fraction where the sum exceeds 1 in absolute value contributes $o(1)$ even with the $O(\log^2Y)$ supremum for $F_n^2$. The last primes from $Y^{.1}$ to $Y^c$ change the product by at most a bounded factor by Mertens. This proves the second moment claim. Removing exceptional inputs and inputs with $P(n)\le .001 X'V(n^c)$ leaves $\gg Z$ successful rows; Cauchy with this second moment forces $\gg N$ distinct inputs, as asserted.

**Limit.** The window and the positive proportion are both real restrictions. No conclusion for all members of a fixed squarefree kernel, no per-input signed control, and no lower bound for prime $Q$. C1 and C2 contributed distinct arguments and checked both.
