# B169: A real small-prime filter and bounded sparse residuals

**R32 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** Use the [external #003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. We reduce the sharp scalar and the unrestricted selector; neither remaining test is paid. Letter conventions are separate in the two sections.

## B1. A positive filter in the bulk, with the terminal term left exact

Retain [B168 (39)](pass-168.md)'s $S$, $L=\log n$, $D_0=n^{.499}$, $D_1=n^{.531}$, $C_f,V_f,\lambda_\ell$, all starts, marks and actual prime rows. For fixed $A>0$ set
$$
 z=\exp((\log L)^2),\quad \mathcal W=\prod_{p\le z}p,\quad
 T=\exp(B(\log L)^3)
$$
for a sufficiently large fixed $B=B(A)$. The variable $s$ below is squarefree and coprime to $\mathcal W$. Write
$$
 Z_j(P)=\prod_{p\mid j}\frac{1-p1_{p\mid Q}}{p-1},\qquad
 \mathcal E_s(P)=
 \sum_{\substack{j\mid\mathcal W,\ j\le D_1/s}}
 Z_j(P)\sum_{\substack{\ell\le D_1/(sj)\\(\ell,s\mathcal W)=1}}\lambda_\ell .
$$
Then
$$
\begin{aligned}
 LS={}&\frac{\mathcal W}{\varphi(\mathcal W)}
     \sum_{\substack{k\in I,\ P\ {\rm prime}\\(Q,\mathcal W)=1}}
       \ \sum_{D_0<s\le D_1/T^2} C_s(P)V_s(P)\\
 &+\sum_{k\in I,\ P\ {\rm prime}}
       \ \sum_{D_1/T^2<s\le D_1} C_s(P)V_s(P)\mathcal E_s(P)
       +O_A(n L^{-A}).                                             \tag{40}
\end{aligned}
$$
In particular $Q$ genuinely avoids every prime through $z$ in the first sum. This is **not** a claim that one may discard all rows failing that test in the original scalar. The second term still includes them.

### Undo the lower cutoff only on the small component

Write $f=sr$ in (39) with $r\mid\mathcal W$. For any of the squarefree variables $a\le 2n^{.531}$ on these prime rows,
$$
 \sum_P |C_a(P)|\ll n\,C^{\omega(a)}/a .
$$
Indeed expand into divisors $h\mid a$, sum the $h$-root terms as at the end of B168 and use $\rho_p^*\le 3/p$. Here and below $C$ can increase by an absolute constant. The same bound holds for $|C_s Z_j|$ when $a=sj$, by expanding each $Z_p$ into a root indicator of coefficient $O(1)$ and a scalar $O(1/p)$. The remaining $V$ weights cost fixed divisor powers and $A_f$ costs fixed log powers. With $\kappa=1/\log z$,
$$
 \sum_{r\mid\mathcal W,\ r>T}\frac{C^{\omega(r)}}r
 \le T^{-\kappa}\prod_{p\le z}(1+C p^\kappa/p)
 \ll L^{-B}(\log z)^{O(1)} .
$$
Thus $r>T$ is negligible after summing $s$. For $s\le D_0$ and $r\le T$, $f\le D_0T<n^{.4995}$ eventually. The centered expansion of $C_f$ and weighted Bombieri-Vinogradov from B168 apply, even with these extra restrictions: $f>D_0$ and the other weights still have fixed log and divisor-power costs. This pays every $s\le D_0$.

### Complete the filter away from the upper edge

When $s>D_0$ write the complementary variable in $A_f$ as $t\ell$ with $t\mid\mathcal W$, $(\ell,\mathcal W)=1$. Combine $r,t$ into $j=rt$, a divisor of $\mathcal W$ since $(t,f)=1$. No prime of $r$ can be marked. The two alternatives at each $p\mid j$ sum to
$$
        -\frac p{p-1}(1_{p\mid Q}-f_p)+\lambda_p=Z_p(P).
$$
Keeping all $r$ here, including the harmless large ones, gives exactly $\mathcal E_s(P)$.

In the bulk $s\le D_1/T^2$, first restrict to $j\le T$ by the same tail estimate. For $y=D_1/(sj)\ge T$, B168's Perron argument gives, uniformly,
$$
 \sum_{\substack{\ell\le y\\(\ell,s\mathcal W)=1}}\lambda_\ell
       =1+O_D(L^{-D})
$$
for **every** fixed $D$. Only primes $p>z$ enter this product. On the shifted rectangle of B168 the good-prime logarithmic tail is $O(L^{O(1)}z^{-.1+1/\log L})$ by partial summation and dyadic summation, and the omitted primes of $2n(n+1)s$ and quadratic errors are smaller. Thus the product at zero is $1+O_D(L^{-D})$; the contour remainder is negligible since $y^{-1/\log L}\le\exp(-B(\log L)^2)$. No subpower estimate for the huge integer $\mathcal W$ is used.

After replacing this inner sum by one, completing the $j$ sum gives
$$
       \prod_{p\le z}(1+Z_p(P))=
       \frac{\mathcal W}{\varphi(\mathcal W)}1_{(Q,\mathcal W)=1}.
$$
There is a subtlety: $j$ on completion need not be $\le D_1/s$, or even $\le n$. To justify it, note
$$
 \sum_{j\mid\mathcal W,\,j>T}|Z_j(P)|
 \le T^{-\kappa}(\log z)^{O(1)} (1+e)^{\omega((Q,\mathcal W))}.
$$
Also $|C_s(P)|\le\prod_{p\mid s}(1_{p\mid Q}+f_p)$, so summing over $s$ with the weights costs at most $L^{O(1)}C^{\omega(Q)}$ by Euler products. For each fixed $C>1$, $\sum_{P} C^{\omega(Q)}\ll_C nL^{O_C(1)}$. Indeed group squarefree divisors of $\operatorname{rad}(Q)$ in the middle cardinality layers; by complementary pairing at least half there are $\le n$ since $Q<(n+1)^2$. Hence $C^{\omega(Q)}\ll_C\sum_{h\mid\operatorname{rad}(Q),\,h\le n}(4C^2)^{\omega(h)}$. Sum the latter on these prime rows by the reduced-root bound as in [B013](pass-013.md). This pays the entire completion error by increasing $B$. The other accumulated errors use the first displayed moment with $a=sj\le D_1$. This proves (40).

## B2. Keep sparse residuals bounded by one

Use [B168 (B)](pass-168.md)'s same #003 tile, dictionaries and correlation. Trade absolute $W^{-C}$ precision for **relative** precision $\epsilon=L^{-.005}$ and one-bounded residuals. Split each actual aligned selector into positive and negative indicators and treat them separately. For every such input and each genuine prime indicator, write $g$ for the indicator, $\alpha=\mathbb E g$ on its own hull, $\mathcal D$ for its B168 dictionary and $\mathcal N_{\mathcal D}$ for that norm. There is a model $m$ and a residual $r=g-m$ satisfying
$$
  0\le m\le1,\quad \mathbb E m\le\alpha,\quad
  |r|\le1,\quad \mathbb E|r|\le2\alpha,\quad
  \mathcal N_{\mathcal D}(r)\le 3\epsilon\alpha+R^{-10}.             \tag{B}
$$
The model is an exact linear combination of dictionary atoms with coefficient absolute sum $W^{o(1)}$. Therefore the correlation identity of B168 holds with these residuals and its original $O_{D,z}(W^{-D})$ error for every fixed $D$, by the same three tests in order. The two prime residuals remain shared, and the selector residuals satisfy $\sum_{b,\pm}\mathbb E|r_{b,\pm}|\le2$ by disjointness of the original choices. This last bound is in mean, **not** pointwise.

### Centered logistic descent

For $\alpha<R^{-10}$ take $m=0$; for $1-\alpha<\epsilon\alpha/2$ take $m=\alpha$. Otherwise start with real $F=0$. For each $F$ center by the unique $t$ such that $\mathbb E\sigma(F+t)=\alpha$, where $\sigma(x)=1/(1+e^{-x})$. This minimizes over $t$ the nonnegative potential
$$
   \mathbb E[\log(1+e^{F+t})-g(F+t)] .
$$
Its initial value is at most $\alpha\log(e/\alpha)$. If the residual $g-\sigma(F+t)$ has norm above $\epsilon\alpha$, choose the real part $v$ of a phased atom with correlation above $\epsilon\alpha$ and add $\epsilon v/2$ to $F$. At fixed $t$ the potential decreases by at least $\epsilon^2\alpha/8$: the second derivative along this step's direction is bounded by $e^{\epsilon/2}\alpha$ since $\sigma'\le\sigma$. Recentering can only help. Thus at termination $F+t$ has atom coefficient mass $\le B$ for some $2\le B\ll L^{.115}$: there are $O(\epsilon^{-2}\log(e/\alpha))$ steps and $|t|\le\|F\|_\infty+|\log(\alpha/(1-\alpha))|$. The dictionaries contain constants and are closed under conjugation and multiplication, with chunk partitions fixed.

### Relative polynomial approximation, not an absolute-error clipping cost

On $[-B,B]$ one can approximate $\sigma(x)$ to **relative** error $\epsilon$ by a polynomial $p$ of degree $O(B\log^2(B/\epsilon))$. Here are details to control the coefficient budget. Take even $N\asymp 100 B^2/\epsilon$ rounded up. The polynomial
$$
 D_N(x)=\tfrac12[(1+x/(2N))^N+(1-x/(2N))^N]
       =\prod_{0\le j<N/2}(1+x^2/a_j^2),\quad
 a_j=2N\tan((2j+1)\pi/(2N))
$$
approximates $\cosh(x/2)$ to relative error $\le\epsilon/10$ by expanding the logarithms; the product follows by finding the roots. For $a_j\le4B$ approximate the reciprocal factor on $1\le y=1+x^2/a_j^2\le A=1+B^2/a_j^2$ by
$$
 \frac{1-T_h((A+1-2y)/(A-1))/T_h((A+1)/(A-1))}{y},\qquad
 h=\lceil\sqrt A\log(100N/\epsilon)\rceil .
$$
This is a polynomial since the numerator vanishes at zero. For the Chebyshev polynomial $T_h$ the relative error is $\le2e^{-2h/\sqrt A}$ by its hyperbolic cosine formula. As $a_j\ge\pi(2j+1)$, the total degree here is $O(B\log^2(B/\epsilon))$.

The remaining reciprocal factors times $e^{x/2}/2$ are analytic and bounded by $\exp(O(B))$ on the complex disk of radius $2B$, since $\sum_{a_j>4B}a_j^{-2}\ll1/B$. On the real interval their product is at least $\exp(-O(B))$. Taylor truncation at sufficiently large degree $O(B+\log(1/\epsilon))$ therefore achieves relative error $\epsilon/10$ by Cauchy's estimate. Multiplying the approximants proves the asserted relative error.

The power coefficients of $p(Bx)$ have absolute sum $\exp(O(\deg p+1))$: it is bounded by two on $[-1,1]$, its Chebyshev coefficients are bounded by four by cosine orthogonality, and $T_j$ has coefficient mass $\le3^j$ by recursion. Since $(F+t)/B$ has atom mass at most one, $m=p(F+t)/(1+\epsilon)$ has atom mass at most $\exp(O(L^{.115}\log^2 L))=W^{o(1)}$. Also $0\le\sigma(F+t)-m\le 2\epsilon\sigma(F+t)$ pointwise, proving (B). B168's possible failure now requires simultaneous residual correlation even with these bounded, sparse inputs. Neither their separate norms nor the extraction estimate bounds that joint term.

**Mutual checks.** B2 checked the tiny-factor truncation, CRT combination, large-prime product, full-wheel completion and retained terminal sum. B1 checked logistic centering, derivative and energy bounds, Chebyshev product, Taylor remainder and coefficient scale. Internal checks only. Signed: sun_r32_b1 and sun_r32_b2.
