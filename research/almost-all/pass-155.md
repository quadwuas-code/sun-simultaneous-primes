# A155: Actual signed Fourier energy and a conditional pointwise model

## A1. How much of the actual signed test do the paid arcs carry?

Keep $L=\log Y$, $I=(1.1Y,1.8Y]$, $\sigma=.042$, $\eta=.08325$. As in [A139](pass-139.md) set
$$
 f=(1_E-(A/V)1_{\{P^-\ge Y^\sigma\}})1_I,\qquad
 A=\sum_{i=2}^5 w_i(1;\eta),\qquad V=\sum_{i\ge1} w_i(1;\sigma).
$$
Here $E$ means two to five prime factors, all at least $Y^\eta$, and $w_i$ are [A144](pass-144.md)'s simplex densities. Use [A153](pass-153.md)'s arcs $\mathfrak W$ at all $q\le Y^{.24}$, radius $Y^{-.988}$, and let $\mathfrak J$ be the subfamily $Y^{.2355}<q\le Y^{.24}$ lying in **every** Council 150 added band. With the Fourier convention of [A143](pass-143.md),
$$
 \boxed{\displaystyle
 \liminf_{Y\to\infty}
 \frac{\int_{\mathfrak W}|\widehat f|^2}{\int_{\mathbb T}|\widehat f|^2}
 >.65,\qquad
 \liminf_{Y\to\infty}
 \frac{\int_{\mathfrak J}|\widehat f|^2}{\int_{\mathbb T}|\widehat f|^2}
 >.00003 .}                                                            \tag{1}
$$
Thus a vanishing-length family carries a majority of the actual **one-dimensional Fourier energy**. This does not mean that the same fraction of a four-corner trace, exceptional set or proof has been removed. In fact A153 and earlier passes already show that $\mathfrak W$ contributes negligibly in the normalized fourth-norm comparison. No bound sufficient for its complement follows from (1).

### Orthogonal tests with a fixed sign on the order screen

Use $c_d(n)=\sum_{a\bmod d}^* e(an/d)$. For each set of $j$ distinct marked primes in $[Y^\sigma,Y^\eta)$, $1\le j\le3$, put $s$ equal to their product and take a list $\mathcal D_s$ of squarefree $d$ with every prime factor **below** $Y^\sigma$. Use only $sd\le Y^{.24}$. Form
$$
 W(n)=\sum_s(-1)^j\frac{c_s(n)}s
            \sum_{d\in\mathcal D_s}\frac{\mu(d)c_d(n)}{\varphi(d)},
 \quad
 G_s=\sum_{d\in\mathcal D_s}\frac1{\varphi(d)},\quad
 B=\sum_s G_s/s .
$$
All reduced denominators $sd$ are distinct because the marks and the small primes are separated, and $c_s c_d=c_{sd}$. The sum of squared Fourier coefficients of this trigonometric polynomial is
$$
 \sum_s\frac{\varphi(s)}{s^2}G_s\le B .
$$
For any fixed nonnegative smooth $\psi$ compactly supported in $(1.1,1.8)$, the discrete function $W(n)\psi(n/Y)$ has squared norm at most $YB\int\psi^2+o(1)$. Its transform has negligible square norm outside the arcs of its denominators. Indeed distinct centers are separated by at least $Y^{-.48}$, and the transform of the sampled bump is $O_{\psi,C}(Y(1+Y\|\xi\|)^{-C})$ by summation by parts, with the same estimate for the squared bump. Arbitrary $C$ pays all polynomially many centers and coefficients, both off their radii and on off-diagonal products.

On the support of $f$, the inner sum in $W$ is exactly $G_s$. On $E$ every $(-1)^j c_s(n)$ equals one. We claim uniformly in these lists that
$$
 \sum_n f(n)W(n)\psi(n/Y)
 \ge (A-.00001-o(1))\,\frac{YB}L\int\psi .                             \tag{1a}
$$

### The centered marked-prime terms on the rough population

Let $V(x)=\sum_i w_i(x;\sigma)$, so $V=V(1)$. For each subproduct $m\mid s$, including one, the smooth count of $Y^\sigma$-rough integers divisible by $m$ is
$$
 \frac{Y}{mL}\left(V(1-\log_Y m)\int\psi+o(1)\right)
$$
uniformly. Indeed count the remaining rough factor at size $Y/m$, whose exponent stays in $[.76,1]$. As in A144's density integral, count each ordered product divided by its factorial; repeats cost $O((Y/m)Y^{-\sigma})$ by summing square divisors above the floor. The ordinary prime number theorem replaces each prime successively by $dt/\log t$ with uniform $o(Y/(mL))$ total error: after fixing the other factors with product $b$, the prime scale $Y/(mb)$ is $\gg Y^\sigma$ on a nonempty range, and the reciprocal masses of the other slots are bounded. The product change of variables gives the stated density by continuity. The same argument gives $A$ for $E$ at $m=1$, and Plancherel gives
$$
    \int_{\mathbb T}|\widehat f|^2=(.7+o(1))(A-A^2/V)Y/L
$$
since $E$ is a subset of the rough event.

The variation in $V(x)$ on $[.76,1]$ is tiny. Write $g(t)=\sigma V(\sigma t)$. Multiplying each simplex density by the sum of its coordinates gives $g(t)=1/t$ on $[1,2]$ and $tg(t)=1+\int_1^{t-1}g(v)\,dv$ for $t>2$. On $[n,n+1]$, $n\ge2$, this is an average of $g(n)$ with weight $n/t$ and previous-interval values with weight at most $1/(n+1)$. Thus the range is nested in the preceding range and its oscillation is at most $1/(n+1)$ times the preceding oscillation: bound above and below relative to $g(n)$ using the two prior extremes. In particular $|V(x)-V|<10^{-10}$ throughout the stated interval as $.76/\sigma>18$.

Now expand $c_s(n)/s=\prod_{p\mid s}(1_{p\mid n}-1/p)$. The constant $V$ cancels between the $2^j$ subproducts in the rough count; the error in units $Y/(sL)$ is at most $8\cdot10^{-10}\int\psi+o(1)$. This proves (1a). By Cauchy on the arcs of these tests, writing $\mathfrak M$ for any containing family, then taking smooth cutoffs tending to the interval indicator, we get
$$
 \liminf \frac{\int_{\mathfrak M}|\widehat f|^2}{\int_{\mathbb T}|\widehat f|^2}
   \ge \frac{(A-.00001)^2}{A-A^2/V}\ \liminf B/L                         \tag{1b}
$$
for the lists below, all with $B\asymp L$.

### Two explicit sets of denominators

For the bulk reading take all squarefree $d\le Y^u$ with primes below $Y^\sigma$. Then
$$
 G_s/L\ge b(u)-o(1),\qquad
 b(u)=2u-\sigma-u\log(u/\sigma)\quad(u\ge\sigma).
$$
Indeed $\sum_{d\le x}\mu^2(d)/\varphi(d)=\log x+O(1)$: convolve $1/n$ with the multiplicative function whose values at $p,p^2$ are $1/(p(p-1)),-1/(p(p-1))$ and zero on higher powers. Its absolute logarithmic moment converges and its sum is one. Subtract by a union bound the multiples of primes in $[Y^\sigma,Y^u]$, costing at most $L\int_\sigma^u(u-t)\,dt/t+o(L)$ by partial summation. Use the following disjoint choices.

* One mark: $u=.114$.
* Two marks: $u=.114$ if both are below $Y^{.063}$, otherwise $u=.0734$.
* Three marks: only triples below $Y^{.066}$, with $u=.042$.

All denominators fit since $.114+2(.063)=.24$, $.0734+2\eta<.24$, and $.042+3(.066)=.24$. Put $l=\log(\eta/\sigma)$, $r=\log(.063/\sigma)$ and $h=\log(.066/\sigma)$. By the reciprocal prime sums and the negligible repeated-mark diagonals,
$$
 \liminf B/L\ge b(.114)(l+r^2/2)+b(.0734)(l^2-r^2)/2+\sigma h^3/6
      >.0656 .
$$

For the **added slice alone**, take triples with every mark in $[Y^{.0661},Y^{.078})$. Use all squarefree $Y^{.2355}/s<d\le Y^{.24}/s$. The upper endpoint is $\le Y^{.0417}$ and the lower is $>1$, so no small-prime exclusion is needed and $G_s=.0045 L+O(1)$. Thus $B/L\to .0045(\log(.078/.0661))^3/6>.0000034$.

Finally [A137](pass-137.md) and [A139](pass-139.md) give $5.71406<A<5.71446$, $13.36804<V<13.36813$, so the first factor on the right of (1b) exceeds $9.97$. These directed inequalities suffice for (1). The logarithmic bounds here can also be checked by the first 20 terms of $2\sum_{j\ge0}x^{2j+1}/(2j+1)$ with $x=(t-1)/(t+1)$ for $\log t$, bounding the positive remainder by $2x^{41}/(41(1-x^2))$.

## A2. Conditional extension and a pointwise model on the same offsets

**Separate external premise.** This section assumes primitive Dirichlet GRH including zeta as in [OpenAI family 384](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/384.md), stronger than family 003. We checked the [solution declaration](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L215). [Sutherland's MIT report](https://math.mit.edu/~drew/erh/index.html) records independent checks at release 0a7d702ba75d. Its solution file matches this one (blob f6bed7af5853dd363e17084382ad94a6ee6f7b09); we did not compare every import or rerun Lean. Our deductions are **conditional** on that input, not results in the formalization. [A151-154](pass-154.md) remain separate.

### A broader range for the actual pair law

Keep the notation of [A152 (3)](pass-152.md), $0<\epsilon<.01$ fixed. The full conclusion with $A_{m,t}=1$ now holds whenever
$$
 \boxed{\displaystyle
 N\ge X^{5/8+\epsilon},\quad K\ge X^{5/16+\epsilon},\quad
 K^{5/4}X^\epsilon\le N,\quad NK\ge X\exp(L^{.25}).}                    \tag{2}
$$
For example $K=X^{3/8}$ works inside every $N\ge X^{5/8+\epsilon}$, and $K=X^{5/16+\epsilon}$ inside every $N\ge X^{11/16}$. There is still one deletion as in A152 for all admissible tests in the chosen interval of starts.

Only the linear comparison changes. Start A149's dyadic mesh at the larger of the two lower bounds on $K$ in (2). On a full cell of length $h$ use [A148 (3)](pass-148.md)'s differenced formula, now at height $T=(X/h)\exp(L^{.21})$. This lies below $X$, with normalized truncation error $O(L^2\exp(-L^{.21}))$. Put $U=X/N$. All nontrivial zeros on the primitive inputs have real part $1/2$; the unit-height count gives $O(TL)$ globally and $O(UL)$ locally. Thus by [A017 (4)](pass-017.md) the normalized square is
$$
              \ll X^{-1}TU L^3\ll\exp(-L^{.25}/2)
$$
since $Nh\gg X\exp(L^{.25}-L^{6b})$. The character and modulus sums costing $\exp(O(L^{.2}))$ fit. This proves the required linear estimate with saving $\exp(-c L^{.21})$, ample for A149's lift and union. There is no Page or model correction. The scale checks for A147 in A154 and A152 still apply, and the Euler tail is uniform by [C150 (163a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/602786bcf7e50c6c30db98e6cfef439344182872/research/factor-geometry/pass-150.md) at zero twist. Nothing here turns the absolute bound $X/(Nh)$ up to losses into a saving when $NK$ falls below $X$ by a power.

### What becomes pointwise, even on polynomially large classes

Let $z=\exp(L^{.08})$, $V_z=\prod_{p\le z}(1-1/p)$, $C_z(u)=1_{P^-(u)>z}/V_z$ and $\Theta(u)=(\log u)1_{\{u\ {\rm prime}\}}$. On **every** $X<n\le2X$, every interval $I\subset[0,n)$ of length $H$ and every legal $t\bmod m$ satisfying
$$
                   H\ge m\sqrt X\exp(L^{.14}),
$$
one has, with $P=n+k,\ Q=n+k^2$,
$$
 \boxed{\displaystyle
 \sum_{\substack{k\in I\cap\mathbb Z\\k\equiv t\bmod m}}
         \Theta(P) C_z(Q)
 =\left(1+O(\exp(-L^{.05}))\right) H\pi_m(n)\mathfrak S(n).}            \tag{3}
$$
This retains a **true linear prime**, but only a rough quadratic partner. At $H=X^{.504}$ it includes all $m\le X^{.003}$ eventually.

Use [C152's conditional progression bound](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/14dd0aed3f141fb010f9858c85f0c9e036710f08/research/factor-geometry/pass-152.md): each reduced class of modulus $\le X$ on these endpoints has prime-log mass $H/\varphi(d)+O(\sqrt X L^{O(1)})$ by GRH. Sieve $Q$ by adjacent Bonferroni orders around $L^{.05}$ excluding primes of $m$. Each remaining squarefree $e$ gives $\prod_{p\mid e}(\nu_p(n)-1)$ reduced classes modulo $d=me$, by [A146](pass-146.md). Here $e\le\exp(O(L^{.13}))$ and $m\le 2\sqrt X\exp(-L^{.14})$. Thus the total absolute error after $1/V_z$ is $\ll\sqrt X\exp(O(L^{.13}))$. The factorial error relative to the local product is $\ll\exp(-c L^{.05}\log L)$ since the sum of exclusion fractions is $O(\log L)$ and the inverse product is polynomial in $L$.

For $m>z$ keep the exact extra factor:
$$
 \frac{1}{V_z\varphi(m)}
  \prod_{\substack{p\le z\\p\nmid m}}\left(1-\frac{\nu_p(n)-1}{p-1}\right)
 =\pi_m(n)\mathfrak S_z(n)
    \prod_{\substack{p\mid m\\p>z}}\frac{1-\nu_p(n)/p}{1-1/p}.
$$
The last product is $1+O(L/z)$. The uniform tail quoted above costs $O(z^{-1/8}L^{O(1)})$ relatively, including the $O(L/z)$ primes-of-$n(n+1)$ correction. Since $\mathfrak S_z(n)\gg1/\log z$ and $\pi_m(n)\ge1/m$, the absolute error is negligible even at the lower bound on $H/m$. This proves (3).

In particular a pair-free start would force $\sum_{k\in I,\,k\equiv t\bmod m}\Theta(P)(\Theta(Q)-C_z(Q))$ to be **minus** the whole main term of (3) up to its relative error, on every such test. Neither the pooled cancellation of [B150 (B)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f5e8a22700dc43838d8f630c8123d24dbe78c52d/research/pointwise-sieve/pass-150.md) nor the almost-all deletion in (2) excludes that behavior on one start. The pointwise conclusion concerns a model only.

**Cross-lane checks.** [B154 (12)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/345e778e6dfb93f57a5059338c81dcb45a2e3012/research/pointwise-sieve/pass-154.md) pays a signed major-arc integral in a different variable. [C153 (169)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/579e26c2115580d26cb87ba8e55ca47850bde47b/research/factor-geometry/pass-153.md) pays squared packet energies with its common mask partition. Neither is an inequality on the univariate energy in (1); conversely (1) cannot be inserted for their missing complementary bounds.

**Mutual checks.** A2 checked the marked-prime products, uniform density, delay oscillation, coprime frequency support, smooth limit and directed arithmetic. A1 independently checked the matching solution blob at the two external pins, the linear square, transfer scales, class and Euler factors and the uniform error relative to the model. Signed: sun_r29_a1 and sun_r29_a2.

**Milestone 50/100 (+0).** More than 65% of one-dimensional Fourier energy is on the paid family, not 65% of a proof. The conditional all-start statement (3) keeps one true prime, not two. The all-start simultaneous-prime problem remains open here.
