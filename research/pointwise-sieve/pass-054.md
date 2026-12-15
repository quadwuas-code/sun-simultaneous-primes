# B054: Two necessary signed losses for actual high-half failures

**45/100 (+0).** Both workers derived and checked the reductions. With $Y<n\le2Y$, $n/2<k\le n$, $p=n+k$, $Q=n+k^2$ we now test two complementary populations on the actual input. Both use a long Möbius sum on $Q$. There is **no lower bound on either signed remainder**. In particular a short main term is not itself evidence of a prime pair.

Use [B051](pass-051.md)'s $H_n=(n/2)V_n(Y^{.10})$, $L_n=H_n/\log Y$, and $E_B=\{n:C_n\le .001 L_n\}$, where $C_n$ counts prime $Q$ with squarefree $Y^{.10}$-rough $p$ having at most two prime factors. Let $U$ indicate this condition on **$p$ alone**, $P$ indicate prime $p$, and set
$$
 r_n=\frac{\sum_k P}{\sum_k U},\qquad
 \lambda=P-r_n U,\qquad S_n=\sum_k U\Theta(Q),\qquad T_n=\sum_k P\Theta(Q).
$$
For fixed $.5\le\beta<1$, put $D=Y^\beta$ and
$$
 \mathscr R_n(F)=-\sum_k F\sum_{\substack{d\mid Q\\d>D}}\mu(d)\log d .
$$
Except on $Y^{\beta+o(1)}$ inputs in the shell, we obtain:

* **B1:** if $n\notin E_B$ and $T_n=0$, then $\mathscr R_n(\lambda)<-.000625 H_n$.
* **B2:** if $n\in E_B$, then $\mathscr R_n(U)<-.5674 H_n$.

Choosing $\beta=.5$ leaves square-root-sized exceptions to these reductions; $\beta=.98$ buys a shorter tail at a higher cost. Neither assertion controls every input of [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0711b780bc336a5429640c0dade4f4ef55e5aed2/research/almost-all/pass-011.md)'s deficient set $E_A$. A genuine all-offset failure must satisfy $T_n=0$, but the converse need not hold.

## B1. Exact high half and the centered $\mu(p)$ test

[B053](pass-053.md)'s $\mathcal E(n)\le Y/\log^L Y$ outside $Y^{\beta+o(1)}$ inputs holds for every fixed $.5\le\beta<1$ on the **moving** interval $3n/2<p\le2n$, for all its shapes including prime $p$. Compare [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/95f0a4b349d8d39ccb4a67adf2484d0eb1ae89b6/research/factor-geometry/pass-033.md)'s sharper collision bound in the prime case.

Use fixed intervals on a log-power grid of mesh $Y/\log^R Y$. Rounding at either endpoint contributes $O(Y\log^{O_C(1)-R}Y+Y^{\beta+o(1)})$ per input since each squarefree $d$ has at most $\tau(d)$ roots and $f_d\le\tau(d)/\varphi(d)$. Take $R$ large and union-bound. For each grid test discard $d$ with $\tau(d)>\log^K Y$ first. Indeed the same trivial bound on the full interval and fixed divisor moments give $O(Y/\log^{L+2}Y)$ for $K$ sufficiently large. Thus all conductors $e\mid d$ now have $\tau(e)\le\log^K Y$. Actual nonunit cost is pointwise $Y^{.90+o(1)}$ as before.

### Pointwise imprimitive correction

On a unit root $t$, replacing each induced sum at $d$ by the underlying primitive sum changes the numerator after character orthogonality, before division by $\varphi(d)$, by
$$
 \sum_{p:(p,d)>1} b_p
 \sum_{\substack{e\mid d\\(p,e)=1}}
 \sum_{j\mid e}\mu(e/j)\varphi(j)\mathbf1_{p\equiv t\bmod j}.
$$
Here $b_p$ is the integer shape indicator. This follows by Möbius inversion since $p$ is a unit at $e$. For every such term $j\mid Q$ while some prime $s\mid p$ divides $d/j$. After summing all $d$ and roots, dividing by $\varphi(d)$ and bounding divisor factors, the total per $n$ is
$$
 \ll Y^{o(1)}\sum_p b_p\sum_{j\mid Q}\sum_{s\mid p\ {\rm prime}}
      \sum_{\substack{r\le Y^\beta\\s\mid r}}\frac1{\varphi(r)}
 \ll Y^{.90+o(1)} .
$$
Here $r=d/j$, the last sum is $\ll Y^{o(1)}/s$, all $s\ge Y^{.10}$ and $Q\ll Y^2$.

### Lifting the low conductor cutoff

Put $F_0=\sqrt Y/\log^B Y$ with $B$ sufficiently large in terms of $C,L,K$. For prime $p$, B053's low-conductor projection applies through $F_0$ by [B013](pass-013.md)'s weighted Bombieri–Vinogradov argument, since $p>F_0$. For the other shapes keep B053 through $Y^{.05}$. On $e\asymp F$ between $Y^{.05}$ and $F_0$ the pointwise total costs at most $\log^{O_{C,K}(1)}Y$ times
$$
 F^{-1}\sum_{e\asymp F}\sum_{\chi\bmod e}^*
   \left|\sum_p b_p\chi(p)\right|,
$$
by summing $1/\varphi(d)$ on multiples and using the divisor truncation for roots and weights. Split $p=lq$ with $l$ the least prime and $q$ the product of the rest, $l\asymp M,q\asymp N$, $MN\asymp Y$, $M,N\gg Y^{.10}$. Interval cuts on $lq$ and the ordering $l<P^-(q)$ separate with log-power loss: rank all $l$'s and for each $q$ the admissible ranks form an interval. Apply [B041](pass-041.md)'s finite Fourier expansion with uniform coefficient bounds, retaining the other cuts in $q$ alone. Cauchy and [B017](pass-017.md)'s large sieve on both sides bound this block including $1/F$ by
$$
 \ll\log^{O_{C,K}(1)}Y\cdot Y
 \left(1/F+1/\sqrt M+1/\sqrt N+F/\sqrt Y\right).
$$
This saves enough after dyadic summation by choice of $B$. For conductors $>F_0$, B053's inverse-fiber second moment is $\ll Y^{3+o(1)}(1/F+F/Y)\le Y^{2+\beta+o(1)}$ on each dyadic block. This proves the extension.

### The actual sign test

By B051's unmarked integration before testing $Q$, $r_n\to1/(1+\log 9)=.31277\ldots$ uniformly. Thus
$\lambda=((1-2r_n)-\mu(p))U/2$ is exactly centered in integer $p$. For each fixed $A$, off the specified exceptions,
$$
 T_n-r_n S_n=\mathscr R_n(\lambda)+O_A(Y/\log^A Y).
$$
Indeed low $d$ cancel modulus by modulus in the main term using the extension. Replacing $\Theta(Q)$ by $\Lambda(Q)$ costs $O(Y^{2/3}\log^2Y)$ at each $n$ since $k^2<Q<(k+1)^2$ and higher powers are sparse. If $n\notin E_B$ but $T_n=0$, use $S_n>(.002-o(1))H_n$ and $H_n\gg Y/\log^2Y$ to get the first loss.

## B2. Evaluation of the short Möbius main term on the actual input

With [B052](pass-052.md)'s $V^\circ=\prod_{s<Y^{.10}}(1-1/s)$, for every fixed $A>0$ we have
$$
 M_D(n)=-\sum_{d\le D}\mu(d)\log d\, f_d(n)
       = V_n(Y^{.10})/V^\circ +O_A(\log^{-A}Y)                  \tag{1}
$$
off $Y^{.5+o(1)}$ inputs. This estimate is for the **arithmetic main term**; applying B1 to the actual rows still incurs its own exceptions.

### Two character estimates

Write $L=\log Y$, $z=\exp(L^{.7})$, $L_0=\sqrt Y\exp(-\sqrt L)$. For odd squarefree $l$ put $c_l=\mu(l)\chi_l(-n)/l$, $\chi_l$ the Jacobi symbol with denominator $l$, including $c_1=1$. Put $c_l=0$ otherwise. Outside $Y^{.5+o(1)}$ inputs, for each fixed $A$,
$$
 \sup_{L_0\le x\le D}\left|\sum_{L_0<l\le x}c_l\right|\ll_A L^{-A},
 \qquad
 \sup_{z\le x\le\sqrt Y}\left|\sum_{z<s\le x\ {\rm prime}}\chi_s(-n)/s\right|
 \ll_A L^{-A}.                                                \tag{2}
$$

Use [Heath-Brown, *A mean value estimate for real character sums*, Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa72/aa7234.pdf#page=3) in dual form (transpose the matrix of Jacobi symbols). Write $n=2^a j^2m$, $a=0,1$ and $m$ odd squarefree. At fixed $a,j$ the factor $\chi_l(-2^a)\mathbf1_{(l,j)=1}$ is a bounded coefficient twist. Summing the resulting bounds over $j\le\sqrt{2Y}$ gives, for $X\le Y^2$,
$$
 \sum_n\left|\sum_{l\le X}^{\rm odd,sqfree} a_l\chi_l(-n)\right|^2
 \ll Y^{o(1)}(Y+\sqrt Y X)\sum_l|a_l|^2.
$$
Here and below an arbitrarily small fixed exponent in this large sieve can be sent to zero by diagonalization. For the first estimate in (2), on $l\asymp R\gg L_0$ the squared coefficient norm is $O(1/R)$; the maximum over prefixes costs only log powers by binary subinterval decomposition, since squared coefficient norms sum to $O(1/R)$ on each partition level. Sum the dyadic blocks and use Chebyshev.

For the second estimate on primes in a subinterval of $(R,2R]$ with $R\ge z$, use
$r=\lceil L/(2\log R)\rceil=O(L^{.3})$. In the $r$th power terms with repeated prime cost $O(r^2/R)$ by $\sum_{R<s\le2R}1/s\le1$ for large $R$, negligible even against $L^{-(A+3)r}$. Distinct products have squared coefficient norm
$\le r!(\sum_{s>R}s^{-2})^r\le Y^{o(1)}R^{-r}$.
Since $R^r\ge\sqrt Y$ and $X=(2R)^r\le Y^{1+o(1)}$, the squared sum over $n$ is $\ll Y^{.5+o(1)}$. Use Chebyshev at $L^{-(A+3)r}$, take endpoints on a grid of spacing $R/L^{A+4}$ with trivial interpolation, and sum dyadic blocks. This proves (2).

### Convolution and truncation

In the absolutely convergent half-plane $\Re w>0$ factor
$$
 \sum_{d}\frac{\mu(d)f_d(n)}{d^w}
 =\zeta(1+w)^{-1}\left(\sum_l c_l l^{-w}\right)
                     \left(\sum_v h_v v^{-w}\right).
$$
For $s\nmid2n(n+1)$, $f_s=(1+\chi_s(-n))/(s-1)$, so $h_s=O(1/s^2)$; at remaining primes $h_s=O(1/s)$. Always $h_{s^a}=O((a+1)/s^a)$ for $a\ge2$ by geometric division. Hence
$$
 \sum_v|h_v|\ll L^{O(1)},\qquad
 \sum_v |h_v|v^{1/4}\ll\exp(O(L^{1/4})).
$$
For the latter split exceptional primes at $L$, summing $s^{-3/4}$ trivially below and using $O(L)$ exceptional primes above.

In $M_D$ omit $v>\exp(.5\sqrt L)$ by these bounds, and omit $l>L_0$ by the first estimate of (2), summing over the remaining $v,j$ with weights $|h_v|/j$ and using partial summation for $\log(jvl)$. Here $j$ denotes the zeta-factor variable. Take extra log precision as necessary. For smaller $v,l$ we have $D/(vl)\ge\exp(.5\sqrt L)$, so the prime number theorem harmonic Möbius sums as in [B044](pass-044.md) give
$$
 \sum_{j\le D/(vl)}-\frac{\mu(j)}j\log(jvl)=1+O_A(L^{-A}).
$$
In $\sum_{l\le L_0}c_l$ remove terms with largest prime $s>z$ by the second estimate in (2): fix $b=l/s$ and use the variable endpoints $s>\max(z,P^+(b))$, $s\le L_0/b$, with $\sum_{b\le L_0}1/b=O(L)$. For $z$-smooth $l>L_0$, Rankin's bound at exponent $1/\log z$ saves $\exp(-(.5+o(1))L^{.3})$ against a log-power Euler product. Thus the $l$ sum can be replaced by its full product through $z$. The $h_v$ sum also restricts to primes $\le z$ with arbitrary log precision by the local estimates.

Recombination gives $\prod_{s\le z}(1-f_s)/(1-1/s)$. Extension to $s<Y^{.10}$ costs arbitrary inverse log powers by the second estimate of (2), expansion of the logarithm and the $O(L)$ exceptional primes of size $>z$. This proves (1).

### The actual loss on $E_B$

Now apply B1 to $U$ without centering. Since $\sum_k U\sim(1+\log9)n/(2\log Y)$ uniformly, (1) and Mertens give
$$
 \frac{S_n}{H_n}= .10 e^\gamma (1+\log9)
                     +\frac{\mathscr R_n(U)}{H_n}+o(1).
$$
The constant is $.5694488508\ldots$. On $E_B$, $S_n/H_n\le.002+o(1)$, giving the second necessary loss. It is the **signed** long tail on that very input which must now be controlled, not another pooled sieve level.
