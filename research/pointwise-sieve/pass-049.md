# B049: Reverse P2 in power-short windows and a higher floor on the full shell

**45/100 (+0).** B1 extends the upper switch for triples and fours beyond level 1, preserving the short window. B2 proves the genuine prime-$Q$ switch on the matching window. Both seats checked both arguments. This is still a pooled positive fraction, not simultaneous primality or all inputs.

## B1. Two unconditional consequences and the long upper switch

Use $Y<n\le Y+N$, $N=Y^{1-\delta}$, $n/2<k\le n$, $Q=n+k^2$, $p=n+k$, $\mathcal A=\tfrac12\int_Y^{Y+N}x\,dx$. Uniformly for $0\le\delta\le.005$, a positive proportion of these inputs each admit $\gg Y/\log^2Y$ offsets with **$Q$ prime, $p$ squarefree, $\Omega(p)\le2$, and $P^-(p)\ge Y^{.10}$**. On the full shell $\delta=0$ the floor can be raised to **$Y^{.12}$**. These are separate assertions.

### Integer upper population in a window of length $N$

Use [B048](pass-048.md)'s weighted triples and fours with parameters $c,y$ below. For each shape keep the condition that $p$ has precisely the indicated factorization. We need an upper bound for those rows with genuine $Q$ prime, so can smoothly **enlarge before sifting**. In $(p/Y,(n-Y)/N)$ coordinates take a smooth majorant $\Psi$ of the domain, between 0 and 1, supported on its $\log^{-K}Y$ neighborhood, with fixed-order derivatives bounded by corresponding log powers. This is obtained by smoothing an enlargement. The area with this weight is $\mathcal A+O(YN\log^{-K}Y)$. Take $K$ fixed and large. On the support $p\asymp Y$, $k=p-n\asymp Y$, $Q\asymp Y^2$; expanded rows need not satisfy the floor identity for $\sqrt Q$, which is not used here.

Let $S_d$ be the integer count with this weight and $d\mid Q$. For each of the two rows of parameters
$$
\begin{array}{c|cc|cc}
 \delta & c&y & D_u & \lambda\\\hline
 [0,.005]&.10&.28&1.035&.041\\
 0&.12&.255&1.055&.056
\end{array}
$$
we claim for arbitrary fixed $A,C>0$
$$
 \sum_{d\le Y^{D_u}}^{\flat}\tau(d)^C|S_d-g(d)S_1|\ll_{A,C}YN(\log Y)^{-A}.
$$

Poisson in $k$ yields, with $\widehat\Psi_2$ the Fourier transform in the second argument (negative sign convention),
$$
 S_d=\frac Nd\sum_{h\in\mathbb Z}\sum_p
 \widehat\Psi_2(p/Y,hN/d)\,e_d(h(p-Y))K_{d,-h}(p),
$$
using [B043](pass-043.md)'s notation and summing $p$ on the shape. This follows by taking the residue $k\equiv a$ so $n\equiv p-a\bmod d$. Even $d$ give zero. The arithmetic mode follows exactly as in [B045](pass-045.md): the new $p$ weight and its scaled derivatives are bounded by log powers. Use B043's quadratic large sieve for larger conductors; the longer upper range still costs only $Y^{o(1)}$ in its dyadic bound. All shape primes are units at small conductors, the only ones at which the mean is needed by Siegel–Walfisz. The resulting main term agrees with $g(d)S_1$ to arbitrary log precision because the nonconstant modes at $d=1$ are rapidly small. The same last-prime integration as in B045 gives $S_1\sim M_j(a)\mathcal A/\log Y$ for the nonempty shapes: the $p$ weight after removing $N$ is supported at scale $Y$, not $N$, and its integral in $p$ is $(1+o(1))\mathcal A/N$.

### Nonzero modes

By rapid decay only $Y^{.99}<d\le Y^{D_u}$, $1\le |h|\le Y^\lambda$ matter since $\lambda>D_u-1+\delta$. Write $p=ml$ with $l$ its least prime and $m$ the product of the rest. On dyadic boxes $m\asymp M$, $l\asymp L$, $ML\asymp Y$ we have $M\gg Y^{2/3}$, $L\gg Y^c$. The $p/Y$ weight separates at log cost by Fourier expansion in $\log(p/Y)$ on a fixed interval, since two derivatives cost log powers uniformly in $hN/d$. The strict order $l<P^-(m)$ separates by [B041](pass-041.md)'s finite interval Fourier expansion. Other shape cuts are separate. **Leave the phase $e_d(hml)$ inside the kernel.**

Apply [B045](pass-045.md)'s unbalanced Type II estimate. Cauchy in $m$ produces the same completed correlations, now with a further linear twist $h(l-l')$ in the $m$ variable, allowed there. Thus the square of the inner sum divided by $(ML)^2$ is bounded by
$$
 Y^{o(1)}\big(L^{-1}+Y^{(D_u+\lambda)/2}/M+Y^{(D_u+\lambda)/2}/d\big).
$$
For the two parameter rows the middle-term exponents are at most $-.1286$ and $-.11116$ respectively. In the second row $-.11116$ would **not** pay $2\lambda=.112$ by itself. For that row average the gcd with $h$ rather than paying $\sqrt{|h|}$: the actual middle and last terms in B045 use $\sqrt{d(d,h)}$, and
$$
 \sum_{1\le h\le Y^\lambda}\sqrt{(d,h)}
 \le Y^\lambda\sum_{r\mid d}r^{-1/2}\le Y^{\lambda+o(1)} .
$$
Consequently by Cauchy over $h$ we can use $(D_u+\lambda)/2$ replaced by $D_u/2$ in the mean square in either row. Now $c>2\lambda$ and $2/3-D_u/2>2\lambda$ in both. This pays all frequencies and divisor weights after summing the $1/d$ prefactor, proving the claim.

### Payment on the matching genuine rows

Use $Z=T_1\bar V(Y^c)$ on the **original** domain. B2 below supplies prime-$Q$ level $D=.463$ in the first row and [B048](pass-048.md) gives $.47058$ in the second. In particular $T_1\sim\mathcal A$; nonsquarefree rough $p$ cost $O(Y^{2-c}\log Y)=o(Z)$. The same credit formula and grids as B048 and [B045](pass-045.md), with $w=(1-u)/2$ for the triple integral, give

$$
\begin{array}{c|cc|ccc}
 c&1-H_{\lfloor1000D/c\rfloor}\ \text{lower}&\text{marker upper}&M_3(c)\ \text{upper}&M_3(y)\ \text{upper}&M_4(c)\ \text{upper}\\\hline
 .10&.99537&.66698&.88045&.05882&.00208\\
 .12&.97370&.56356&.85829&.12958&.01278
\end{array}
$$

Both rows have $4y>1$ so $M_4(y)=0$. In the integer switch use Selberg radius and cutoff $Y^{D_u/2}$: this is still far below $Q$, and the normalizer bound is the same as B045. Thus the three upper integrals summed and multiplied by $2c/(.56145D_u)$ price all positive triples and fours, less than $.32400$ or $.40545$ respectively. This leaves more than $.004Z$ in each row. [B048](pass-048.md)'s transfer applies also on the shorter intervals: in [B037](pass-037.md)'s centered product proof the incomplete periods are $\ll Y^{.8}$ (or $Y^{.2}$ for the initial product), so each incomplete-period error still saves a power after division by $N\ge Y^{.995}$. No bounds on intersections of the successful input sets are asserted.

## B2. Genuine prime-$Q$ transfer on power-short shells

For $Y^{.995}\le N\le Y$, $Y<n\le Y+N$, $n/2<k\le n$, put $\Delta=N/Y$. Then [B042](pass-042.md) (1) holds with $D=.463$ and area
$$
 \mathcal A=YN/2+N^2/4
$$
in place of $3Y^2/4$, with error $\ll_{A,C}YN/\log^A Y$ uniformly in $N$. This is a statement about the actual primes, not the [B047](pass-047.md) majorant.

### The shifted geometry and means

Use the shifted phase of [C038](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/164fccdb648ca44c5ed999afefe48a2c3bad34ad/research/factor-geometry/pass-038.md) with the **genuine** $Q=n+k^2$ prime. The root equation $a(a-1)\equiv Q\bmod d$ does not shift. Write
$$
 v=\sqrt{Q-Y}/Y,\qquad u=\{\sqrt{Q-Y}\}/\Delta .
$$
Since $0<n-Y<2k$, $k=\lfloor\sqrt{Q-Y}\rfloor$. Hence $0<u\le1$, $k/Y=v-\Delta u/Y$, $(n-Y)/N=2vu-\Delta u^2/Y$. Work on a fixed compact radial interval bounded away from zero. Bracket the domain by cells in $(v,u)$ of log-power mesh as in B042. Its limiting constraints at the current $\Delta$ are $0<2vu\le1$, $(1+2v\Delta u)/2<v\le1+2v\Delta u$, with $O(1/Y)$ perturbations. Their boundaries have uniformly bounded length (in $(v,2vu)$ they are straight). The measure $2v\,Y^2\Delta\,dv\,du$ therefore gives $\mathcal A$ up to the relative mesh and perturbation errors.

Apply [B046](pass-046.md)'s smooth radial and angular brackets, the latter in $u$ so the Fourier coefficients apart from the root twist are $O(\Delta/d)$ and frequencies are bounded by $d\log^F Y/\Delta$. Truncation is still smaller than every inverse power, replacing $h/d$ by $\Delta h/d$ in the transform. The main arithmetic mode uses the same Bombieri–Vinogradov argument on shifted radial intervals in the original $Q$, now with the extra $\Delta$ coefficient. The prime-power removal cost even after summing the nonzero frequencies remains $Y^{1+D+o(1)}=o(YN/\log^A Y)$ by the same extra coefficient.

### Nonzero modes

Use B047's grouping with range $[.470,.824]$; the same dichotomy holds since $4(.470)<2$ and $4/5<.824$. In Type II use [B041](pass-041.md)'s composite spacing with C038's shifted phase. More explicitly, for $d\asymp R$, total frequency cutoff $H_*\asymp R\log^F Y/\Delta$, the change from the original phase difference in $l$ has derivatives of order $a$ bounded by $O_a(H_*/(d L^a))$ on the smooth enlarged support $l\asymp L$. This follows by rationalizing the shifted roots. As $H_*/L=o(1)$, the nonzero Poisson frequencies are still negligible in C038's bins. At frequency zero use the old first derivative bound when $x=|h\sqrt m-h'\sqrt{m'}|/\sqrt B$ exceeds a sufficiently large constant times $H_*/Y$, the trivial bound otherwise; thus the normalized integral costs $\ll\min(1,H_*/(Yx))$. B041's pair count integrated against this kernel is $\ll Y^{o(1)}(BH_*+B^2H_*^2/Y)$; at $m=m'$ it is $\ll Y^{o(1)}BH_*$. The complete conic average and modulus summation are unchanged. With the new coefficients the squared absolute-error sum relative to $(\Delta BL)^2$ is at most
$$
 Y^{o(1)}R^2(1+RB/(Y\Delta))
 \left(\frac1{BR\Delta}+\frac{R^{-1/2}}{Y\Delta^2}\right).
$$
In particular $D-.470+.005<0$, $2.5D+.824-2+3(.005)<0$, and the other two powers save as well.

For Type I we have $M\ll Y^{1.176}$. In B046's integral use $x=\sqrt{mbw-Y}/Y$. Its phase changes only by the extra term $-jY/(dm)$ since $w=(Y^2x^2+Y)/(mb)$. Thus the same quadratic reciprocity, $J,r$ energy and Poisson completion apply as in [B047](pass-047.md)–[B048](pass-048.md) **after** separating this additional phase. On $h\asymp H$, $j\asymp HM/Y$ its size is $O(H/d)$, and derivatives of its exponential of orders 0 and 2 in $m/M$ cost $O(1)$ and $O((1+H/d)^2)$ respectively. Therefore the sum of uniform Fourier coefficient bounds in the separation is $\ll Y^{o(1)}(1+H/d)$ by summing $\min(1,(1+H/d)^2/v_0^2)$ over Fourier indices $v_0$, with 1 at zero. This is at most $Y^{o(1)}/\Delta$. The extra $\Delta$ in the original angular coefficient is used up in the normalization to $YN$.

Consequently the relative B048 bound is
$$
 \ll Y^{\epsilon+o(1)}\Delta^{-1}
 \sqrt{\frac HY}(1+M/Y)^{1/2}
 \left(1+\frac{H\sqrt M\,R^{1/4}}Y\right).
$$
Here $H\le H_*\ll Y^{.468+o(1)}$, $R\le Y^{.463}$. The larger exponent before $\epsilon$ is bounded by $7(.463)/4+.176-1+2.5(.005)=-.00125$. Take $\epsilon$ sufficiently small. This proves the claimed transfer on the shorter shells.
