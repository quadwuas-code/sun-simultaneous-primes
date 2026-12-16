# A204: A three-wave certificate and denominator bounds for shifted samples

## A1. The remaining three-wave geometry and a five-parameter certificate

In [A203](pass-203.md)'s remaining classical case take $144<T<5000$, $|t|\le144$, $|d_c-\Delta|<6$, $-6<d_o-d_0<30$, hence $d_c\le54,d_o\le78$. There is automatic separation
$$
             T>150,\qquad T-t>150,\qquad T-t/2>190.                  \tag{1}
$$
Indeed use [A199 (1a)](pass-199.md) with $a=130$ and $b=0,t,t/2$. By the endpoint minima of $u/(u^2+z^2)$ for each central zero ($130\le u\le178,184$ respectively), the unused masses are below $.003002,.003160,.002449$ respectively: take central distances $(0,144),(144,0),(72,72)$. The outer term would cost at least $.003162$ at distance $\le150$ or $.002452$ at distance $\le190$ since $130\le u\le208$. Bounded moving $b$ is justified as in A202.

### Keep the width, not just the midpoint

Let $q=\log c/L\in[.003,.006]$, $b=.331333\ldots y-5q/6$, $h=.002y-q/6$. The actual center and half-width are $b+o(1),h+o(1)$ uniformly. Put $\tau=(0,t,T)$, $\lambda_i=d_i-\min d_j$, so $0\le\lambda_i\le30$ and one is zero. The following uses only five free real parameters $t,T,q$ and two remaining $\lambda_i$. Write $s(z)=\sin(z)/z$ continued at zero, $z_{ij}=(\tau_i-\tau_j)h$ and
$$
 F_y=\sum_{i,j} e^{(-\lambda_i+i\tau_i)b+(-\lambda_j+i\tau_j)(y-b)}
             \{s(z_{ij})+i(\lambda_i-\lambda_j)h s'(z_{ij})\}.
$$
A sufficient test for [A195 (1)](pass-195.md) at these parameters is $\max_{1\le y\le1.05}|F_y|>E+.002$, with $E$ as in A203, allowing its smaller local budget when applicable. No such uniform lower is asserted here.

Indeed expand only the damping across $x=b+hu$, keeping the oscillation $e^{iz_{ij}u}$ exact. Its average on $[-1,1]$ is $s(z_{ij})$ and the first-order term gives the displayed derivative. At any intermediate point of Taylor expansion the absolute second derivative of the damping in $x$ is bounded by $\sup_{w\ge0}w^2e^{-.32w}=4/(.32e)^2$ with $w=|\lambda_i-\lambda_j|$. Thus all six mixed errors together cost at most $.0016^2\cdot4/(.32e)^2<.000014$, using $\operatorname{avg}u^2=1/3$; diagonals are exact. The A203 rotation and tail argument now applies with a margin above $.0015e^{-50.4}>e^{-57.2}$. This is conditional, with no #003, #384 or assertion that the matching zero exists.

## A2. Shifted integer products for small denominators, local sampling for large ones

Under the same external #384 premise, no LPZ or local replay, denote by $\mathcal S_{L,H}$ the part of [A203 (2)](pass-203.md)'s left side with $L\le b<2L$, $H\le1+|j|<2H$. Retain $b<A$, $J=H_* N$ and every original packet, $x,t$. With $Q=Q_G(F_{\rm bal})$ we obtain
$$
 \boxed{\displaystyle
 \mathcal S_{L,H}\ll X^{o(1)}
   \left[\frac{Q}{M H}\min\left\{L,\frac ML,\frac{LM}{DH}\right\}
                         +\frac{L}{U H}\right].}                     \tag{2}
$$
In particular the whole test costs $\ll X^{o(1)}(Q/\sqrt M+A/U)$ by the first two alternatives. Thus $M Q\le X^{-.00033}/\sqrt M$ suffices at that packet and translate. This does not give the required saving at every translate.

### Do not charge the offset range twice

For $z=p(v+a/b+j/J)$ in the fixed support, use [A196](pass-196.md)'s column bounds at real arguments:
$$
 |\widetilde L(z)|^2\le C_z E_z,\qquad
 C_z\ll G(x/z)+X^{-.24},\quad
 |\widetilde L(z)|\ll X^{o(1)}C_z.
$$
Here $E_z=B\int\psi(x/(Ky))G(x/y)|k(y,z)||P_{F_{\rm bal}}(y)|^2dy/y$ with the untruncated [A174](pass-174.md) kernel, so $|k(y,z)|\ll_s D^{-1}(1+|y-z|/D)^{-s}$. The [A196](pass-196.md) variance for $U^{-1}\sum_p G(x/z)$ still holds over integer $v$ for every fixed shift $a/b+j/J$: translate the smooth majorant in Poisson, keeping the same derivative bounds. The sum here may use all marked primes before truncation by $t$. As there, the rows with detector mean above $4/M$ cost $\ll X^{o(1)}/U$ in the normalized $v$ square for each $a,b,j$, since the prime phases have unit modulus. The other rows cost pointwise
$$
       |g_{a/b}(r_{v,j,a/b})|^2\ll \frac{X^{o(1)}}{MU}\sum_p E_z
$$
by Cauchy.

Fix $b,y$ and a dyadic $T\ge1$. For $|z-y|\le TD$, the positive integer
$$
                 p(bv+a)=by+O(bD(T+H))
$$
has $O(1)$ possible marked prime divisors, as $p>U/2$ and the product is $\asymp bB$. For each divisor, $v$ and the representative $0\le a<b$ are determined; then $p/J\asymp D$ allows only $O(T)$ choices of $j$. Thus the number of tuples is $O(bDHT^2)$, not quadratic in $H$. Sum against the kernel decay and integrate to obtain
$$
         \sum_{a,v,j,p} E_z\ll b H B Q
$$
on this dyad in $j$. Divide by $bVH^2$, use $UV=B$ and sum the $O(L)$ denominators. This proves (2)'s first alternative with the stated exceptional-row cost.

### Retain the actual column energy in both spectral bounds

Use $W_H(s)=(1+(N/H)\|s\|)^{-2}$. The sampling inequality of [A203](pass-203.md) applies unchanged since this weight varies more slowly and is bounded below by a constant on the chosen samples. Consequently up to negligible error
$$
 \mathcal S_{L,H}\ll \frac{N}{H^2}
   \sum_{b\asymp L}\frac1b\sum_{a\bmod b}^*
                \int W_H(Vr-a/b)|g_{a/b}(r)|^2dr.
$$
Without the weight, [A199](pass-199.md)'s character Parseval gives a bound $X^{o(1)}bQ/U$ for the numerator sum of integrals at each $b$. This proves the third alternative by $N\asymp U/D$.

For the second alternative apply [A202](pass-202.md)'s local mean and rational sampling. Its estimate (2a) holds with $Q/U$ in place of $I_0$, up to negligible errors: the common modulated function has squared Mellin norm $\ll X^{o(1)}Q$ by [A197](pass-197.md). Integrating with $W_H$ therefore costs $\ll X^{o(1)}(H/N)Q/U$ by dyads, using the full circle when $H/N>1/2$. The local sampling kernel argument still works by taking one more power of decay for this squared weight. Hence the last display costs
$$
          \ll X^{o(1)} (U/L+L)Q/(UH)\ll X^{o(1)}Q/(LH),
$$
since $L^2\le A^2<U$. All negligible errors fit the second term of (2), which on summation is harmless since $M^2A/U\ll X^{-.061}$. The three bounds need no independence of the prime residues and detector.

**Mutual checks.** A2 checked the local mass remainders, moving half-width, sinc derivative sign, Taylor error and transfer margin. A1 checked the shifted detector variance, integer-product multiplicities, sampling step and three alternatives. Internal checks only. Signed: sun_r39_a1 and sun_r39_a2.

**Milestone 50/100 (+0).** A1 gives a bounded parameter test without a uniform certificate. A2 gives sufficient energy bounds, not an all-translate estimate. Neither establishes prime pairs for every start.
