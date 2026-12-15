# C165: A rough three-factor partner in short start intervals and rational dual packets

**55/100 (+0) on the every-start prime-pair target.** C1 gets a classical positive-fraction result for prime plus squarefree three-almost-prime in the exact offset window, on every physical interval of at least $X^{.494}$ starts. C2 removes further three-factor boxes from the conditional signed comparator. Neither proves two primes on each start.

## C1. A sheared divisor estimate and a physical-start consequence

This section is **without #384 or #003**. Use $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $\mathcal N\subset(X,2X]$ an interval of $N$ integers, $P=n+k$, $Q=n+k^2=P+k(k-1)$, $L=\log X$. For all sufficiently large $X$,
$$
 \boxed{\displaystyle N\ge X^{.494}\ \Longrightarrow\
 \#\left\{n\in\mathcal N:
 \#\left\{k\in V:
 \begin{array}{l}
 P\ {\rm prime},\ \mu^2(Q)=1,\\
 p_{\min}(Q)\ge M^{.5002},\ \Omega(Q)\le3
 \end{array}\right\}\gg M/L^2\right\}\gg N .}                           \tag{193}
$$
The two implicit positive constants are absolute. We prove this also for $N\ge X^{.494}/2$ up to $N\le .02M$; longer intervals can be partitioned into pieces of this size range. In the short case choose a central interval $\mathcal P\subset\bigcap_{n\in\mathcal N}(n+V)$ of $\lfloor .05M\rfloor$ columns. For each such column take **exactly** $k\in P-\mathcal N\subset V$. No start gets removed by freezing a moving endpoint.

### 1. Keep the shear in the Fourier coefficients

Put $z=M^{.5002}$. For any $|a_d|\ll X^{o(1)}$ supported on squarefree products of primes below $z$ with $d\le M^{1.001}$, we have, with [C164](pass-164.md)'s notation,
$$
 \sum_{P\in\mathcal P}
 \left|\sum_d a_d\left(\sum_{k\in P-\mathcal N}1_{d\mid Q}
                         -N\rho_d(P)/d\right)\right|^2
              \ll M^{2.878}X^{o(1)}.                                \tag{193a}
$$
This is not (191) with a free maximum. In the Fourier expansion replace $S_{d,h}(P)$ by $e(-hP/d) S_{d,h}(P)$, with fixed coefficients $d^{-1}\sum_{n\in\mathcal N}e(hn/d)$ still bounded by $O(1/|h|)$. The extra local linear phases leave only constant phases in C164's shifted correlations. Thus no endpoint mesh is needed.

Discard $d\le M^{.93}$ by the period error $O(2^{\omega(d)})$ at squared cost $M^{2.86}X^{o(1)}$. In the remaining square pairs with $g=(d,d')>M^{.125}$ cost $\ll M^{1+2.002-.125}X^{o(1)}$. Otherwise find $g\mid B\mid d$ with
$$
           \min(M^{.498},\sqrt d)\le B\le M^{.751}.
$$
Indeed start at $g$ and insert the primes of $d/g$ in decreasing order until crossing the lower threshold. If this overshoots the upper bound, the last prime $p$ is $>M^{.253}$. There has been at least one previous insertion since $g z<M^{.751}$, so $p$ is below the lower threshold. Then $d/p$ contains $g$, is at least $\sqrt d$, and is $\le M^{.498+1.001-.751}$ by multiplying the previous partial product by the still unused primes. Use it as $B$.

Take $H=\lfloor M^{.249}\rfloor$ and periodic remainder $L_0=[d,d']/B$, with
$M^{.984}\le L_0\le M^{1.504}$ (use $d/B\le\max(M^{.503},\sqrt d)$). Since $BH\le M$, C164's shift argument applies. Allow $O(1+M/L_0)$ copies in the completion, so the incomplete cost before the gcd factor is
$$
       X^{o(1)}(\sqrt{L_0}+M/\sqrt{L_0})\ll M^{.752}X^{o(1)}.
$$
The same shift and frequency divisor sums therefore give a correlation after summing the two Fourier indices of $\ll X^{o(1)}(M^2/H+M^{1.752})^{1/2}\ll M^{.876}X^{o(1)}$ per pair. This proves (193a) since $.876+2.002=2.878$. Consequently for any subset of these columns the total absolute discrepancy for this **one signed polynomial** is at most
$$
       M^{1.939}X^{o(1)}=o(MN/L^2),
       \qquad .52501\cdot .939=.49298439<.494.                       \tag{193b}
$$

### 2. Supply regular prime columns

There are $\gg M/L$ primes in $\mathcal P$ by [Alweiss-Luo, Theorem 2.3](https://arxiv.org/pdf/1707.05437#page=8), as in [C080](pass-080.md), using only modulus one, $y=\max\mathcal P$, $x=2y$ and short length $|\mathcal P|\ge x^{.525}$ eventually. We use the actual primes below, not their signed minorant. Write $g_P(p)=\rho_p(P)/p$ and $w=L^{20}$. We retain $\gg M/L$ prime columns on which
$$
 \prod_{p<z}(1-g_P(p))\gg 1/L,\qquad
 \prod_{u\le p<v}(1-g_P(p))^{-1}
 \le \frac{\log v}{\log u}\left(1+O(1/\log u)\right)
                      \quad(w\le u<v\le z).                         \tag{193c}
$$

For odd $p$ put $\chi_p(P)=(\frac{1-4P}p)$ so $g_P(p)=(1+\chi_p(P))/p$. Except on $o(M/L)$ integer columns the sums $\sum_{u\le p<v}\chi_p(P)/p$ for $w\le u<v\le z$ are all $O(L^{-2})$. Indeed on $p\asymp T$ each summand has zero additive mean, squared Fourier coefficient mass $\le1/p^2$, and distinct reduced frequencies on the block are separated by $\gg T^{-2}$. The geometric-sum Gram bound and binary decomposition into prime subintervals thus bound the sum over columns of the squared maximum by
$$
       \ll L^4\sum_{T\ {\rm dyadic}}(M/T+T)
                       \ll L^4(M/w+z)
$$
with $w/2\le T\le z$: at a fixed tree depth the squared masses add, and the logarithms cover the Gram row sum, two binary losses and the dyads. Use Chebyshev. Mertens' estimate now gives the second assertion of (193c) and a product $\asymp (\log w)/L$ from $w$ to $z$.

For smaller primes let $b=.01\log M$, $W=\prod_{p\le b}p\le M^{.02}$ eventually. On uniform units modulo $W$, $\sum_{2<p\le b}\chi_p(P)/p$ has bounded second moment by independence, since each unscaled mean is $-1/(p-1)$. Each unit class contributes $O(M/(\varphi(W)L))$ prime columns by the elementary upper sieve detailed below. Therefore with a sufficiently large fixed threshold, at most half the prime supply exceeds it in absolute value. Between $b$ and $w$ the sum of $1/p$ is bounded by Mertens. Taking logarithms, noting $g_P(2)=0$ and the summable $O(p^{-2})$ errors, gives the remaining lower bound in (193c).

### 3. Apply one signed lower polynomial

For divisibility by primes $w\le p<z$ use Rosser lower and upper weights $B^-,B^+$ at level $D=M^{1.0008}$. Use the [linear sieve](https://matwbn.icm.edu.pl/ksiazki/aa/aa37/aa37127.pdf#page=2) in the explicit form [Kumchev-Tolev (4.15)-(4.21)](https://arxiv.org/pdf/math/0412220#page=33) as in [C062](pass-062.md). The coefficients depend only on the level and prime range. For each retained $P$, let $\mathbb E_P$ evaluate a squarefree divisor polynomial in the independent divisibility model with rates $g_P(p)$, its exact CRT mean. By (193c) the dimension-one condition holds with an absolute constant, extending the rates by zero outside the band. Zero rates within it may likewise be omitted in this evaluation without changing the other coefficients. Since $1.0008/.5002>2$ is fixed,
$$
 c\prod_{w\le p<z}(1-g_P(p))\le \mathbb E_P B^-
 \le\mathbb E_P B^+\ll\prod_{w\le p<z}(1-g_P(p)),\quad c>0.
$$
For $p<w$ take adjacent Bonferroni lower and upper bounds $A^-,A^+$ through odd and even orders near $(\log L)^2$. Their model means equal $\prod_{p<w}(1-g_P(p))$ up to relative $o(1)$: their gap at order $j$ is at most $(\sum_{p<w}g_P(p))^j/j!$, with $\sum_{p<w}g_P(p)\ll\log\log w$ and survival $\gg1/\log^2 w$. Their support is $w^{O((\log L)^2)}=M^{o(1)}$.

Use the common polynomial
$$
          A^- B^+ + A^+ B^- - A^+ B^+ .
$$
It minorizes joint survival by nonnegativity of the upper weights and their domination of both indicators. Its model mean is $\gg1/L$ by independence on disjoint bands, the bounds above and (193c). The coefficients are bounded and supported as in (193a) since $D M^{o(1)}\le M^{1.001}$ eventually. Sum the lower over the retained actual prime columns: (193b) leaves $\gg MN/L^2$ pairs with $Q$ free of primes below $z$. As $Q\le6M^2<z^4$ eventually this implies $\Omega(Q)\le3$. The map $(n,k)\mapsto Q$ is injective here since consecutive $k^2$ differ by more than $4M>N$. Thus square divisors $p^2$ with $p\ge z$ cost at most $\sum_{p\ge z}6M^2/p^2=O(M^2/z)=o(MN/L^2)$.

### 4. A positive fraction, not just a pooled lower

For clarity the two upper sieves here use only the elementary square of [B147 (B)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/294de229d96f333bab9119a087e8c4affa8dce23/research/pointwise-sieve/pass-147.md) and the last paragraph of [C160 (183)](pass-160.md), **not** its conditional prime asymptotic. Take primes $p\le X^{.001}$, bad-event probabilities $u_p<1$ in the uniform residue model, omit zero rates, and radius $R=X^{.01}$. For squarefree products write $u(d)=\prod_{p\mid d}u_p$, $v(d)=\prod_{p\mid d}u_p/(1-u_p)$, $G=\sum_{d\le R}v(d)$. Square the sum of simultaneous bad-event indicators for $d\le R$ with coefficients
$$
 \lambda_d=\frac{\mu(d)}G\prod_{p\mid d}(1-u_p)^{-1}
               \sum_{\substack{e\le R/d\\(e,d)=1}}v(e).
$$
Here $\lambda_1=1$ and $|\lambda_d|\le1$ by counting the products of such $e$ with all divisors of $d$ in $G$. This majorizes survival. Its model mean is $1/G$: expand $u([d,e])=u(d)u(e)\sum_{l\mid(d,e)}1/v(l)$ and use $\sum_{d\le R:l\mid d}\lambda_d u(d)=\mu(l)v(l)/G$ by divisor inversion. In each use the expected log of the independent random divisor is $\sum u_p\log p\le(.004+o(1))L$, so Markov bounds $1/G$ by twice the survival probability. With shortest box side $J$, rounding a residue event of modulus $q\le R^2$ costs $O(q/J)$ relative to box volume in these fixed dimensions. Sum over at most $R^2$ pairs.

* For the unit class modulo $W$ in step 2 use one progression index, $J\asymp M/W$, and $u_p=1/p$ away from $W$, zero on $W$. Survival is $\ll W/(\varphi(W)L)$, giving the asserted class bound.
* Let $H_n$ count the witnesses specified in (193). For $\sum H_n^2$ use independent $n,k,l$ in $\mathcal N,V,V$, forbidding divisibility of any of $n+k,n+k^2,n+l,n+l^2$. All counted triples survive. Each bad density is $4/p+O(p^{-2})$: within a pair the two forbidden values for $n$ agree only for offsets $0,1\bmod p$, and across pairs fix $n$ and count at most two roots per offset. Survival is possible at $n=1,k=l=0\bmod p$. Mertens gives a model survival bound $O(L^{-4})$; $J\gg X^{.494}$ absorbs all rounding costs. Thus $\sum H_n^2\ll NM^2/L^4$, including the diagonal.

Together with $\sum H_n\gg NM/L^2$, Cauchy on the starts above a sufficiently small multiple of $M/L^2$ proves (193). These can still all have composite $Q$. The prime-column maximal discrepancy for actual primes, and the [C155](pass-155.md) same-lag price, are not estimated here.

## C2. Couple a dual frequency to the cofactor as a rational number

Under [C162](pass-162.md)'s separate external #384 premise, in its exact residual after [C163](pass-163.md) and [C164](pass-164.md), **discard every box with three free scales of product at least $X^{.932}$**, with the same total error $O(M X^{-.00008})$. More generally, take three such scales $U,T,Z$, put $UTZ=X^\sigma$, and allow any one of them to play $T=X^\beta$. We can discard the box if
$$
 \boxed{\qquad 3.047-3\sigma\le\beta\le\sigma-.550 .\qquad}          \tag{194}
$$
Indeed for $.932\le\sigma<.975$ take the middle scale. Then $\sigma-.680\le\beta\le .340$ by (192), giving (194). Larger triples were covered by (190). The test also eliminates, for example, three equal scales with $\sigma=.915$.

### Three-frequency reduction

We may assume $.899\le\sigma<.975$ by (194) and (190). Use the full notation and three-variable transform from C163 (190), except that $T$ need not be the middle scale. The remaining product $c\asymp C=X^{1-\sigma}$ has arbitrary divisor-bounded weights; fixed constant dyad enlargements are harmless. With $F_f$ the complete coefficient there at cofactor one, its value at cofactor $c$ with $(c,f)=1$ is $F_f(\bar c rjl)$ as in (192). Set
$$
 t=\delta+\tau,\quad \eta=2t-\sigma,\qquad Q=R_1R_3=X^{\beta+\eta},\qquad
 N=JC/f=X^\mu,\quad \mu=\tau-\beta+1-\sigma .
$$
The largest scaled frequency $\Omega=X^\tau$ is now $\gg X^{.269}$ by the largest free scale. Thus C163's first absolute term $f\sqrt{\Omega/(UTZ)}$, and the stationary errors gaining $\Omega^{-1}$ on the absolute bound, remain negligible ($\eta\le.112$). We need only handle $\eta>-.001$ and then $Q\gg f$ by (194). As in (192) separate the smooth stationary amplitude by Fourier series, now including $c/C$, and absorb $C/c$ into the cofactor weight.

### Packets of separated rational frequencies

Combine $m=rl\asymp Q$. Group the other variables by $a\equiv j\bar c\bmod f$ on the units, then within this class by
$$
                      x=\frac{jC}{cJ}\asymp1.
$$
Let $B_{a,x}$ be the sum of the separated weights for this pair of labels and $E_a=\sum_x|B_{a,x}|^2$. We have
$$
 \sum_a E_a\ll JC X^{o(1)},\qquad
 |x-x'|\gg 1/N\quad\text{for distinct values in the same class}.
$$
For the first bound, the number of representations of $j/c$ in the box is $O((j,c))$ by reducing the fraction. Sum this gcd by divisors. For the second, $jc'-j'c$ is a nonzero multiple of $f$.

For fixed $a$, Cauchy over $m$ removes its coefficients at squared cost $\ll X^{o(1)}Q f^{-4}$ as in C163. What is left under the other square root is
$$
 \sum_{m\asymp Q}\left|\sum_x B_{a,x} e\left(\pm 3(myJx/C)^{1/3}/f\right)\right|^2
$$
with $m$ running over a full interval.

Write $H=X^\theta$, $\theta=2\max(\eta,0)+.002$. Then $H\le N$: for $\eta\ge0$ use $\mu-2\eta=1+\sigma-\beta-3\tau-4\delta\ge.0035$; otherwise $\tau>(\sigma-.001)/2-.030$ and (194) suffice.

Partition $x$ into intervals of length $H/N$ and apply Cauchy at cost $O(N/H)$ before expanding within intervals. Group distinct pairs by $h=\lceil N|x-x'|\rceil\le\lceil H\rceil$. By spacing their total absolute weight for each $h$ is $O(E_a)$ using $2|B B'|\le|B|^2+|B'|^2$. The phase difference in $m$ is proportional to $m^{1/3}$ with size $\asymp\Omega h/N=X^\lambda h$ up to constants, $\lambda=\beta+\sigma-1$. The second derivative test, summed over $h$ as in C164, bounds the last display by
$$
 \ll QNE_a\left(H^{-1}+X^{(\lambda+\theta)/2}/Q+X^{-(\lambda+\theta)/2}\right).
$$
Now $\sum_a\sqrt{E_a}\ll\sqrt{fJC}X^{o(1)}$. Thus before the stationary prefactor we have at most $X^{o(1)}QJC/f^2$ times the square root of the parentheses. Restoring $\Omega^{-1}$, the normalization by $C$ and the dyad of $f$ gives $X^{\eta+o(1)}$ times that same root. The three exponents are
$$
 \eta-\theta/2,\qquad (2\eta+\sigma-1-\beta+\theta)/4,\qquad
 (4\eta-\beta-\sigma+1-\theta)/4,
$$
all $\le-.00025$ by (194) and $\eta\le1.011-\sigma$. This proves (194) with room for smoothing and dyad summation, not a bound on all residual configurations.

**Mutual checks.** C2 checked C1's sheared root sums, modulus selection, regular prime columns, sieve support and model, squarefree discard and physical second moment. C1 checked C2's rational spacing and multiplicities, class norms, curvature and the three exponent inequalities. These checks are internal. Signed: sun_r31_c1 and sun_r31_c2.
