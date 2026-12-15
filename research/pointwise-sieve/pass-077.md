# B077: A signed test on zero or three-plus small factors, and a sharp conditional normalization

**45/100 (+0).** B1 changes the ordinary signed weights, keeping the prime coefficient and narrowing which composite configurations can pay a failed row. B2 evaluates the hypothetical aligned scale with relative precision. These are different tests, not an all-input lower bound. The previous spectral steps still rely on the cited Grimmelt-Merikoski preprint.

## B1. Force the remaining positive charge onto zero or at least three small factors

Use [B076](pass-076.md)'s **ordinary** setup, $D=Y^a$, $D'=Y^b$, $a=.49$, $b=.4945$, $L=\log Y$. As before take $h$ large enough for the finite list of B074 filter replacements, here at cost $.0005 C$ with $C=C_z(n)$. On the same physical prime-linear rows put
$$
 T(m)=\sum_{\substack{d\mid m,\ d\le D'\\P^+(d)\le D}}\mu(d),\qquad
 Z_n=\mathcal F_n[I(m)(\log m) T(m)] .
$$
Include $d=1$. At every input outside [B071](pass-071.md)'s exceptional kernels,
$$
 Z_n>4.043\,C.                                                         \tag{1}
$$
This is a **different** signed test with the same prime coefficient: $Z_n-\mathcal F_n[\Theta(m)]$ is entirely composite. Its larger number does not measure proof progress. In particular on a failed high-half window, $Z_n$ itself is a composite charge; one cannot add it to B076's budget.

Let $j$ count the prime factors of $m=Q$ at most $D$ on $I=1$. For $j=0$, $T=1$ and $\Omega(m)\le4$ eventually; $j=1$ gives zero, $j=2$ gives zero or $-1$. For $j\ge1$ the test vanishes if the product of these factors is $\le D'$. Thus only two kinds of composite rows can contribute **positively** on a failure:
* two to four factors, all $>D$;
* at least three factors $\le D$, with their product $>D'$ and $T>0$.

### Arithmetic transfer with the sharp filter

Use the filter coefficients $b_r$ and root densities $f$ of B076. The arithmetic center on **all** kernels is
$$
 Z_n^*=\ell_n\sum_r b_r
       \sum_{\substack{d\le D'\\P^+(d)\le D}}\mu(d) f([r,d]),
 \qquad |Z_n-Z_n^*|\le .0005 C .
$$
This follows just as in B076 from [B074](pass-074.md) (1), $|T|\le\tau$, $[r,d]\le Y^{.4985}$ and weighted progression estimates including the varying $\log m$. Here $b_r=\mu(r)$ on the allowed block products, zero otherwise. Retain this unevaluated center on the excluded kernels.

Off those kernels, without $P^+(d)\le D$ the sum is negligible by B076's restricted Möbius estimate (write $d=ij$, $i=(d,r)$). Subtract the terms with the unique prime $s>D$. Putting $H=D'/D$, this gives
$$
 \frac{Z_n^*}{\ell_n}
 =\sum_r b_r\sum_{d\le H}\mu(d)f([r,d])
       \log\frac{b-\log d/L}{a} + O_A(L^{-A}).
$$
Indeed $s\nmid rd$ and $\sum_{D<s\le D'/d}f(s)$ equals the displayed logarithm to arbitrary log precision by B071's uniform character estimate and the ordinary prime number theorem with its classical error. Absolute outer weights cost only $L^{O(1)}$.

### The sign of the additional filter terms

Write the logarithm as
$$
 \int_0^\infty \big(e^{-av}-e^{-bv}d^{v/L}\big)\,\frac{dv}{v}.
$$
Restrict to $L^{-B}\le v\le B\log L$ for sufficiently large fixed $B$; the lost tails are negligible even after the polylogarithmic outer cost, by the mean value theorem at zero and $d\le H$ at infinity. Take all following error exponents arbitrarily large after fixing $B$. The term constant in $d$ contributes negligibly by the same restricted Möbius estimate, since $H/r\ge Y^{.0005}$.

For the other term put $u=v/L$ and $Z=\exp(L^{.7})$. Uniformly in the indicated range,
$$
 \sum_{d\le H}\mu(d)f([r,d])d^u
 = f(r)\left\{\prod_{s\mid r}(1-s^u)\,
     \frac{E_r(u)}{\zeta(1-u)}+O_A(\tau(r)L^{-A})\right\},
$$
$$
 E_r(u)=\prod_{s\le Z,\ s\ {\rm prime}}
 \frac{1-\mathbf1_{s\nmid r} f(s)s^u}{1-s^{-1+u}}
 \prod_{s\mid r,\ s>Z}(1-s^{-1+u})^{-1}.
$$
To verify this write $d=ij$, $i=(d,r)$. Apply B076's largest-marked-prime replacement and Euler convolution to $j\le H/i$, $(j,r)=1$. Partial summation handles the tilt, which is at most $L^{.0045B}$. The convolution multiplier now sums to $E_r(u)$, and its tail past $Y^{.0002}$ still saves every log power since $u=o(1/\log Z)$. For each remaining cutoff $Y^{.0003}\le x\le H$ use
$$
 \sum_{j\le x}\frac{\mu(j)}{j^{1-u}}
 =\frac{1}{\zeta(1-u)}+O_A(L^{-A}).
$$
This is **not** Dirichlet-series convergence left of one. Expand $j^u$ through an arbitrary fixed order $J$. The ordinary PNT bound for the Möbius summatory function, $O(x\exp(-c\sqrt{\log x}))$, gives all fixed logarithmic moments at one by partial summation, with arbitrary log-saving tails. They are the Taylor coefficients after including the factorials, by continuity from the right. The Taylor error in the finite sum costs $O_{J}(u^{J+1}L^{.0045B})$: after partial summation the derivative of the exponential remainder in $\log j$ is at most $u^{J+1}(\log j)^J j^u/J!$. Choose $J$ sufficiently large, and use analyticity of the reciprocal at one for its Taylor error. Summing $\mu(i)i^u$ gives the claimed product.

Now $E_r(u)>0$ since $f(s)$ stays uniformly below one and $s^u=1+o(1)$ for $s\le Z$. Also $1/\zeta(1-u)=-(1+o(1))u$. The minus sign in the integral makes **every** surviving main term nonnegative because $b_r\prod_{s\mid r}(1-s^u)\ge0$. For $r=1$,
$$
 E_1(u)=(1+o(1))C
$$
by B071's character tail and $u\sum_{s\le Z}(\log s)/s=o(1)$ over primes. Keeping just this term gives
$$
 Z_n^*\ge(1-o(1))\frac{\ell_n C}{L}\int_{L^{-B}}^{B\log L}e^{-bv}\,dv
       = (2/b-o(1))C.
$$
Since $2/b=4.04448\ldots$, (1) follows. Every bound is pointwise and hence valid on any nonempty subset of covered failures, including the all-offset mask with $k=0$ in the search. Neither positive composite class has yet been excluded.

## B2. Calibrate the conditional weighted floor against the ordinary roughness product

Keep the **hypothetical** aligned, nonmatching branch and $N_n$ of [B076](pass-076.md), with $t=.09$, $w\mid n$. No assertion of a zero. Write $V_n(y)$ for [B001](pass-001.md)'s ordinary unit-root survival product and $P_\nu(y)=\prod_{s<y}(1-\nu_s/s)$ for avoidance of both outputs. Here $s$ ranges over primes. Uniformly at each eligible start,
$$
 N_n\sim \frac{e^{\gamma_{\rm E}} t\Delta}{2}Y\int W\,P_\nu(Y^t)
     \sim \frac{\Delta}{2L}Y\int W\,V_n(Y^t)
     \sim \frac{10Y}{9n}\int W\,\frac{\Delta H_n}{L}.                    \tag{2}
$$
Thus, for instance, B076's retained composite cells on each eligible high-half failure carry at least $.2314(Y/n)\int W\,\Delta H_n/L$ eventually. This uses [B054](pass-054.md)'s $H_n=(n/2)V_n(Y^{.10})$. The point of (2) is a constant for **comparing** an ordinary upper sieve on a split factor to the small aligned budget, not a new prime-count lower.

**The character tails.** With $\xi(d)=(\frac{-n}{d})$ on odd arguments and zero on even ones, set $\psi=\chi\xi$ and take $\omega=\chi,\xi,\psi$. All three are nonprincipal and distinct on units modulo $4n$ by nonmatching and the sign of the discriminant. Put $b_\omega=\mathbf1_{\omega=\chi}$. For every fixed $a>0$ we claim
$$
 \frac{L(1,\omega)}{\prod_{s<Y^a}(1-\omega(s)/s)^{-1}}
   =(1+o(1))(e^{\gamma_{\rm E}}a\Delta/2)^{b_\omega},\qquad
 \sum_{Y^a\le s<Y^c}\frac{\omega(s)}s=-b_\omega\log(c/a)+o(1)
                                                                    \tag{3}
$$
for fixed $c>a$. Only harmonic statements are needed, not a pointwise prime number theorem for a modulus of order $Y$.

Apply [Zaman, Theorem 1.4](https://arxiv.org/pdf/1502.05679#page=4) over the rationals at common modulus $4n$. His exceptional parameter is $O((1-\beta)L)=O(\Delta)$. For every fixed $R\ge1$, eventually all nontrivial primitive zeros in question other than the single $\beta$ have $|1-\rho|\ge R/L$ (use a sufficiently large constant multiple of $R$ in the theorem). Inducing the characters to $4n$ loses none of these zeros. For primitive inducing characters use [Zaman, Lemma 2.2](https://arxiv.org/pdf/1502.05679#page=7) on the real axis. At $\sigma_R=1+R/L$, the Euler bound $|L'/L|\le L/R+O(1)$ and the explicit formula give
$$
 \sum_{\rho\ne\beta}\Re\frac1{\sigma_R-\rho}\ll L,\qquad
 \sum_{\rho\ne\beta}\frac1{|\sigma_R-\rho|^2}\ll L^2/R .
$$
The constants here are independent of fixed $R$ for sufficiently large $Y$. For $\sigma\in[1,\sigma_R]$ the distances decrease by a factor at most two, since $|\sigma-\rho|\ge |1-\rho|\ge R/L$. Consequently the pole-subtracted logarithmic derivative
$$
 D_\omega(\sigma)=L'/L(\sigma,\omega)-b_\omega/(\sigma-\beta)
$$
varies by $O(AL/R+1)$ on $[1,1+A/L]$ for fixed $A<R$, by the difference of the two zero sums; the gamma term is bounded. The omitted Euler factors contribute $o(L)$ uniformly, by splitting $\sum_{s\mid4n}(\log s)/(s-1)$ at $L^2$. Taking $R$ arbitrarily large **after** the large-$Y$ bound shows this variation is $o_A(L)$. At $1+A/L$ the Euler bound gives $|D_\omega|\le2L/A+O(1)$. Letting $A$ grow after taking the limsup proves $D_\omega(1+u/L)=o(L)$ uniformly on every fixed compact $u$-interval in $[0,\infty)$.

For clarity set $x_s=\log s/L$. The signed measures $\sum_s\omega(s)x_s\,\delta_{x_s}/s$ have Laplace transforms tending to $-b_\omega/u$ for each fixed $u>0$, by the derivative just proved (higher powers cost $O(1/L)$). Hence they converge locally to $-b_\omega\,dx$: multiply by $e^{-x}$, transport by $e^{-x}$ to $[0,1]$ and use polynomial approximation with bounded total variation. The unsigned measures converge to $dx$ locally by Mertens, so fixed jump boundaries are harmless. This proves the second assertion of (3). Testing against $(e^{-x}-\mathbf1_{x<a})/x$ gives
$$
 \log L(1+1/L,\omega)-\log\prod_{s<Y^a}(1-\omega(s)/s)^{-1}
    = b_\omega(\gamma_{\rm E}+\log a)+o(1).
$$
Indeed higher powers differ by $o(1)$ by domination, the test function is bounded near zero and its tail is integrable uniformly by the unsigned Laplace bound. Use $\int_0^\infty(e^{-x}-\mathbf1_{x<a})\,dx/x=-\gamma_{\rm E}-\log a$. Integrating $D_\omega$ back to $1$ adds $b_\omega\log((1-\beta)/(1+1/L-\beta))+o(1)=b_\omega\log(\Delta/2)+o(1)$. This proves (3) with **relative** error even on the small character.

**Return to the same cells.** Between [B075](pass-075.md)'s $z_0$ and $Y^t$, replacing its linear survival $1-f_s^*$ by $1-g_s$ costs a relative $1+o(1)$. Off $s\mid2n(n+1)$, [B062](pass-062.md) gives
$$
 g_s-f_s^*=(1+\chi(s))(1+\xi(s))/s+O(1/s^2);
$$
the split reciprocal sum there is $O(\Delta\log L)$ by B075, and excluded primes cost $O(L/z_0)$. For the resulting joint product, use B062's Euler factors exactly as in [B063](pass-063.md), now inserting (3) for $\chi,\psi$. All correction factors above $Y^t$ multiply to $1+o(1)$ and $s\mid w$ has $\nu_s=1$. This gives the first equivalence of (2). Next $P_\nu(y)=V_n(y)\prod_{s<y}(1-1/s)$ exactly. Finally (3) for $\xi$ gives $V_n(Y^t)/V_n(Y^{.10})\sim.10/t$ by the unit-root formula outside the negligible primes of $2n(n+1)$ in this band. All comparisons are pointwise, so they survive arbitrary selection of these starts, including singletons. Neither a lower on the genuine-prime parent nor a claim on the unaligned branch is implied.

**Mutual checks.** B2 checked B1's unique large factor, cutoff room, tilted Möbius moments, signs and numerical lower. B1 checked B2's common-modulus zero repulsion against Zaman Theorem 1.4 and Lemma 2.2, pole removal, Laplace calculation and conversion of the cell floor. Joint B1/B2 signoff.
