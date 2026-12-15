# A029: Switching the residual four- and five-factor shapes to a sieve on Q

**Proposed result, subject to independent replication.** For each fixed squarefree positive integer $m$ and all sufficiently large $X$, a positive fraction of rows $X<mr^2\le2X$, $r>0$, have $\gg_m X^{.49}/(\log X)^2$ offsets $1\le k\le X^{.49}$ with **$Q=mr^2+k^2$ prime, $P=mr^2+k$ squarefree with at most three prime factors**. This is the reverse orientation of a sieve starting with $P$ prime. It neither asserts simultaneous primality nor covers every row.

Use [A024](pass-024.md)'s smooth nonnegative nonzero weight $W_X$ and $T=\sum W_X\Theta(Q)$, $L=\log X$, $I_X=\int_{\mathbb R^2} W_X(k+r\sqrt{-m})\,dr\,dk$. Keep $V$, $K$, $c_m$, $F_m=c_m/K$ as in [A025](pass-025.md) and [A027](pass-027.md). Fix
\[
 \theta=.3232,\quad z=\theta/4=.0808,\quad y=.210,\quad Z'=X^z.
\]
On [A028](pass-028.md)'s squarefree rough sample $P^-(P)\ge Z'$ charge $1/2$ for each prime factor $\le X^y$, and keep the **positive part** of one minus this charge. The aim is to subtract the entire weighted mass where $P$ has at least four factors. At most one factor on the positive support is $\le X^y$; six factors would force $P\ge X^{z+5y}>3X$. So only four and five need switching.

## A1. Distribution of Q on the selected products of primes

For $j=4,5$ and $\ell=0,1$, form tuples of $j$ labelled primes. The first $\ell$ primes are in $[X^z,X^y]$, the others above $X^y$. Allow repetitions. Give each tuple weight $(1-\ell/2)/(\ell!(j-\ell)!)$ and let $\lambda(P)$ be the total over these four possibilities with product $P$. This is bounded, and reproduces the positive charge weight for the squarefree residual exactly. Define
\[
 W(P,r)=W_X(P-mr^2+r\sqrt{-m}),\quad N(P)=\int_\mathbb R W(P,r)\,dr,\qquad M=\sum_P\lambda(P)N(P).
\]
Now $Q=mr^2+(P-mr^2)^2$. On squarefree $d\le D=X^{.15}$ with prime factors $\le X^{.075}$, put
\[
 g_*(p)=\Pr_{r,k\bmod p}(Q\equiv0\mid P\not\equiv0)
 =\begin{cases}
 2(p-2)/(p(p-1)), &p\nmid 2m,\ (-m/p)=1,\\
 0,&\text{otherwise},
 \end{cases}
\]
extended multiplicatively. We claim for every fixed $A_0>0$, $B_0\ge1$
\[
 \sum_{d}B_0^{\omega(d)}\left|\sum_{P,r}\lambda(P) W(P,r)1_{d\mid Q} -g_*(d)M\right|
 \ll_{m,W,A_0,B_0} X^{.99} L^{-A_0}. \tag{1}
\]
All the moduli here, including $d=1$, are coprime to all products of the indicated primes. The factor cutoff in $d$ is essential in this presentation.

### Poisson in the row and a finite mixed sum

Write $e(t)=\exp(2\pi i t)$. For each $P$ the Poisson expression for the row sum is
\[
 \frac1d\sum_{h\in\mathbb Z} R_d(P,h)\widehat W(P,h/d),
\quad R_d(P,h)=\sum_{r\bmod d:\ d\mid Q}e(hr/d),\qquad
 \widehat W(P,\xi)=\int W(P,r)e(-\xi r)\,dr.
\]
Here $P$ is a unit modulo $d$. At $p\mid 2m$, $Q\equiv0$ forces $P\equiv0$, and at any inert odd prime only the origin has zero norm. At a split odd $p\nmid m$, the two lines $k=cr$, $c^2=-m$, are disjoint on $P$ units. On each $P=mr^2+cr$ has exactly two excluded roots $r=0,-c/m$. Hence $R_p(P,0)$ has mean $pg_*(p)$ over $P$ units. CRT scales $h$ by a local unit and gives mean $dg_*(d)$ at $h=0$.

Expand $R_d(P,h)$ in multiplicative characters of $P$ modulo $d$. For $h\ne0$, each normalized coefficient satisfies
\[
 |\widehat R_d(\chi,h)|\ll_\epsilon d^{-1/2+\epsilon}(d,h)^{1/2}. \tag{2}
\]
Indeed the unnormalized sum at a split prime is a sum over the two $c$ of
$\sum_{r}\bar\chi_p(mr^2+cr)e(h' r/p)$ with $h'$ the local frequency. Unless $\chi_p$ is principal and $h'=0\bmod p$, each line costs at most $2\sqrt p$. To see this, put $r=1/u$, $w=-m/c$, and use the function-field character modulo $U^2(U-w)$ given on units by
\[
 f\ \longmapsto\
 \bar\chi_p\!\left(\frac{f(w)}{f(0)^2}\right)
 e\!\left(\frac{-h' f'(0)}{p f(0)}\right),
\]
where in the additive character the fraction $f'(0)/f(0)$ is evaluated in $\mathbb F_p$. The logarithmic derivative is additive on products. CRT allows independent choice of $f(w)$ and the two coefficients modulo $U^2$, proving nonprincipality in those cases. On $f=U-u$ the two factors match the summand up to the fixed scalar from $mr^2+cr=-c(w-u)/u^2$; excluded roots give zero. The degree-one sum bound follows exactly as in [A024](pass-024.md) from [function-field RH, (20)](https://arxiv.org/pdf/1903.05491#page=20) and the degree-at-most-two polynomial. That statement allows repeated modulus factors; induced characters have additional inverse roots of modulus one. In the exceptional case use the trivial bound. Dividing by $p-1$ and multiplying gives (2); for $d=1$ the sole coefficient is one.

### The smooth transform and bilinear boxes

Set $v=P/X$ and $t=(P-mr^2)/X^{.49}$. Only the positive branch of $r$ occurs. In these coordinates $v$ lies in a fixed compact subinterval of $(0,\infty)$ and $t$ in a fixed bounded interval. Here
\[
 r=\sqrt{X/m}\sqrt{v-X^{-.51}t},\qquad
 |dr/dt|=X^{-.01}/(2\sqrt m\sqrt{v-X^{-.51}t}).
\]
The smooth scaled weight and all its fixed-order derivatives in $(v,t)$ are bounded uniformly: the radial argument is $v-X^{-.51}t+X^{-.02}t^2$ and the angular argument is $X^{.01}\arctan(X^{-.01}t/\sqrt{v-X^{-.51}t})$. Consequently $N(P)=X^{-.01}n_X(v)$ with $n_X$ uniformly smooth. Similarly
\[
 \widehat W(P,h/d)=X^{-.01} e(-h\sqrt{P/m}/d)\,\psi_{h,d}(v),
\]
where $\psi_{h,d}$ is uniformly smooth with the same compact support and decays to any power of $1+|h|X^{-.01}/d$, also with any fixed number of $v$ derivatives. Indeed the remaining phase uses $r-\sqrt{P/m}$, which divided by $X^{-.01}$ is smooth with $t$ derivative bounded away from zero on the support. Integrate by parts in $t$ after differentiation. Thus $|h|>d X^{.01+\epsilon}$ is negligible even after all sums.

Split every prime into dyadic intervals intersected with its original range. This costs powers of $L$. On a nonempty box order the **intervals**, not the primes, by their sizes. For $j=4$ group the first and last into $a$ and the others into $b$; for $j=5$ group the two largest into $a$. Then $P=ab$, with independent bounded tuple coefficients $\alpha_a,\beta_b$ supported on $a\asymp A,b\asymp B$, $AB\asymp X$, and
\[
 X^{.38}\le A,B\le X^{.62}
\]
for large $X$. Indeed in the four-factor case the smallest and largest exponents sum to at least $z+(1-z)/3+O(1/L)$, and the other two to at least $2y+O(1/L)$. In the five-factor case the largest two sum to at least $2/5+O(1/L)$ and the other three to at least $z+2y+O(1/L)$. Dyadic ties cost only $O(1/L)$ in exponents. Multiplicities for a product of a fixed number of primes are at most the corresponding factorial.

### A mean square and the zero frequency

For any coefficients $c_n$ on $n\asymp Y$ and $H_0\ge1$,
\[
 \sum_{\chi\bmod q}\int_{-H_0}^{H_0}
 \Big|\sum_n c_n\chi(n)n^{it}\Big|^2\,dt
 \ll (qH_0+Y\log(2Y))\sum_n|c_n|^2.                   \tag{3}
\]
Orthogonality leaves $n\equiv n'\bmod q$ with both units. The diagonal costs $O(qH_0)$ per squared coefficient. The integrated off-diagonal kernel for $|n-n'|=kq>0$ costs $O(Y/(kq))$ before the character factor, and $2|c_nc_{n'}|\le |c_n|^2+|c_{n'}|^2$ proves (3). Without integration the bound $(q+Y)\sum |c_n|^2$ up to constants follows by the same residue classes and Cauchy, uniformly for any additional unit phases.

For $h=0$ the principal character gives precisely $g_*(d)M$ after division by $d$. Group all other characters by the product $q>1$ of primes where the local component is nonprincipal. Since $P$ is a unit, the other components may be dropped. Including the factor $1/d$ and the divisor weight, the total absolute coefficient for each such character on $q$, summed over $d$ divisible by $q$, is
\[
 \ll L^{O_{B_0}(1)} C_{B_0}^{\omega(q)}q^{-3/2}.
\]
This follows from the same local sum as (2) on $q$, while $g_*(p)\le2/p$ otherwise.

The sum over the characters on $q$ of the absolute tuple sums with weight $N(ab)$ on each box is $\ll X^{.99}$. Indeed separate $n_X(ab/X)$ by Fourier inversion in $\log(ab/X)$ with uniformly bounded integrated absolute coefficients; then apply Cauchy in characters and the fixed-phase bound following (3), using $q\le X^{.15}\le A,B$. Thus all $q>L^{C_0}$ cost the required error for sufficiently large fixed $C_0$, since $C_{B_0}^{\omega(q)}\ll_{B_0} q^{.01}$. For $1<q\le L^{C_0}$ use the [Siegel-Walfisz theorem in prime-counting form](https://arxiv.org/pdf/1603.00743#page=10) on any one of the original prime intervals after fixing the others. That interval lies at scale $Y\ge X^z/2$, so character cancellation saves arbitrary powers of $L$ relative to $Y$. Partial summation costs $O(X^{-.01})$ by the bound and total variation of $N$. These savings absorb all polylogarithmic choices and divisor weights.

### Nonzero frequencies

For $1\le |h|\le dX^{.01+\epsilon}$ let $F=|h|\sqrt X/d\ge X^{.35}$. Separate $e(-h\sqrt{ab/m}/d)\psi_{h,d}(ab/X)$ by Fourier inversion in $\log(ab/X)$. Each Fourier coefficient is $O_m(F^{-1/2})$ on $|t|\le C_m F$ for a sufficiently large field-dependent constant; the phase has second derivative of fixed sign and magnitude $\asymp_m F$ on the compact support. Equivalently the interval where its first derivative has size $\le\sqrt F$ has length $O(F^{-1/2})$, and on the two remaining pieces one integration by parts gives the same bound. Outside $|t|\le C_mF$ use repeated integration by parts to save any power of $|t|$.

Before multiplying by $X^{-.01}/d$, the absolute contribution for a box, $d$ and $h$ is consequently at most
\[
 \ll_\epsilon X^\epsilon\frac{\sqrt{(d,h)}}{\sqrt{dF}}
 \sqrt{(dF+A)(dF+B)AB}
 \ll_\epsilon X^\epsilon\sqrt{(d,h)}
          (X^{.75}\sqrt{|h|}+X^{.81}).                 \tag{4}
\]
Indeed use (2), Cauchy in the joint variables $(\chi,t)$ and (3) at height $C_mF$ for the separated sums on $a,b$. The second inequality uses $dF=|h|\sqrt X$, $AB\asymp X$ and the box bounds. As
$\sum_{1\le h\le H_1}\sqrt{(d,h)}\le H_1\tau(d)$
by counting multiples of divisors, restoring $X^{-.01}/d$, summing frequencies and moduli, and absorbing the fixed weights gives a bound
\[
 \ll_\epsilon X^{O(\epsilon)}
 \big(X^{.755}D^{3/2}+X^{.81}D\big)
 =X^{.980+O(\epsilon)}+O(X^{.96+O(\epsilon)})
\]
up to constants. Taking $\epsilon$ sufficiently small proves (1). The saving is modest; dropping the mixed character cancellation or paying separately for all Mellin frequencies would not give this level.

## A2. Converting the distribution into a same-offset debit

Here $\theta=.3232$, $z=.0808$, $y=.210$, $\delta=.15$ and $L=\log X$. Use [A028 (1)](pass-028.md) on the genuine prime-$Q$ sample with squarefree $P$, least factor $\ge X^z$, charging $1/2$ per prime of $P$ in $[X^z,X^y]$. If there are $\ell$ such primes retain the weight $(1-\ell/2)_+$. Normalize **all** masses here by the original $TV(Z)$ with $Z=X^{.08}$. The weighted survivors have liminf at least
\[
 .08 e^\gamma B,\qquad
 B=\frac{\log(3(\theta-y)/y)}{\theta}>1.487,
 \tag{L}
\]
because $V(X^z)/V(Z)\to.08/z$ and the reflected integral in A028 applies with this shorter cutoff. There is at most one small prime, so six prime factors would require exponent sum $\ge z+5y>1$. To force at most three it suffices to debit four and five. This survivor mask need not be contained in the earlier restricted pool **before** the debit. After the debit, the remaining $\le3$ primes with at most one small give $J_{.319}\le(1-z/.319)+2(1-y/.319)<1.70$.

The labeled tuples in $\lambda(P)$ count each squarefree survivor with four or five prime factors exactly at its retained weight: $\ell=0,1$ small prime slots, remaining slots large, divide by $\ell!(j-\ell)!$ for $j$ factors. Any extra tuples with repetitions contribute nonnegatively. Thus they majorize the entire required debit.

### The real-volume factor

For integers $j\ge1$ define $D_j(t)$ to be zero for $t<j$, $D_1(t)=1/t$ for $t\ge1$, and for $j\ge2$, $t\ge j$, put
\[
 D_j(t)=\int_{\substack{x_i\ge1\\ \sum_{i=1}^j x_i=t}}
 \frac{dx_1\cdots dx_{j-1}}{x_1\cdots x_j}
 =\frac{j}{t}\int_{j-1}^{t-1} D_{j-1}(u)\,du .
\]
The last coordinate is eliminated, not a surface-measure factor. For the recurrence multiply by $t=\sum x_i$, cancel one denominator in each summand and use symmetry. We claim
\[
 M=\sum_P\lambda(P)N(P)\sim \frac{I_X}{L}\mathcal V,
 \qquad
 \mathcal V=\frac{D_4(1/y)}{24y}
 +\int_z^y \frac{D_3((1-a)/y)}{12ay}\,da
 +\int_z^y \frac{D_4((1-a)/y)}{48ay}\,da
 <.105 . \tag{V}
\]
Here $I_X=\int_{\mathbb R^2}W_X(k+r\sqrt{-m})\,dr\,dk$. To see the smooth factor, change the variable in $N(P)$ from $r$ to $k=P-mr^2$ on the positive branch. Uniformly on $P\asymp X$, with $t=P/X$,
\[
 N(P)=X^{-.01}\left(\frac1{2\sqrt m}\int W(t,v)\,dv+o(1)\right).
\]
Indeed put $k=X^{.49}\sqrt t\,v$; the scaled angle tends to $v$ and $Q/X=t+o(1)$ uniformly on the bounded support. The integral of $N(P)$ over real $P$ equals $I_X$ exactly by translation in $k$.

Fix all but the last large prime and denote their product by $a_0$. The ordinary prime number theorem, uniformly when $X/a_0\gg X^y$, sums the limiting smooth factor over the last prime with density $1/\log(X/a_0)$. More explicitly, away from the last-prime exponent boundary the contribution is
\[
 \frac{I_X}{a_0L}\left(\frac{1}{1-\sum_i t_i}+o(1)\right),
 \qquad t_i=\log_X p_i,\qquad 1-\sum_i t_i>y
\]
for the fixed other slots, and zero below that boundary by a fixed margin. This follows by scaling the last prime by $X/a_0$, since the support lies in a fixed compact interval of positive $P/X$. The boundary strip is bounded by $O(I_X/(a_0 L))$ per tuple by the prime number theorem; its total after normalization tends to zero as the strip shrinks because Mertens gives the product limit $\prod_i dt_i/t_i$ on bounded exponent boxes away from zero. Thus the unrestricted large slots give the simplex above after scaling by $y$. There is no all-large five-factor term since $5y>1$. With one small prime at exponent $a$, the weight $1/2$ and the remaining factorials give precisely $12,48$ in (V).

Here is an exact rational upper calculation. On $[i/N,(i+1)/N)$ use $U_j[i]$ to bound $D_j$ from above; for $j=1$ take the left endpoint and in the recurrence take $j/t$ at the left and the integration limit at the right. For the $a$-integrals use $1/a$ at the left and the largest bound in all intersected cells.

```python
from fractions import Fraction as R
N = 500
z, y = R(808, 10000), R(21, 100)
U = {1: [R(N, i) if i >= N else R(0) for i in range(5*N)]}
for j in range(2, 5):
    U[j] = [R(0)]*(5*N)
    s = 0
    for i in range(j*N, 5*N):
        s += U[j-1][i-N]
        U[j][i] = s*R(j, i)
h = (y-z)/N
def one(j, den):
    total = 0
    for i in range(N):
        a, b = z+i*h, z+(i+1)*h
        lo, hi = int(N*(1-b)/y), int(N*(1-a)/y)
        total += h*max(U[j][lo:hi+1])/(a*y*den)
    return total
v = [U[4][int(N/y)]/(24*y), one(3, 12), one(4, 48)]
assert sum(v) < R(105, 1000)
print([float(t) for t in v])
```

The respective upper values are below $.007575,.097104,.000144$. The logarithm in (L) can be bounded from below by A025's positive series.

### Sieve and final subtraction

Given $P$ a local unit, the residue probability of $Q=0$ is $g_*(p)$. Write $F_m=\prod_p\bar f_p=c_m/K$ as in [A022](pass-022.md) and [A025](pass-025.md). The joint probability of surviving both $P,Q$ equals $(1-1/p)(1-g_*(p))$, so
\[
 \prod_p\frac{1-g_*(p)}{1-1/p}=F_m .
\]
For clarity, the Selberg normalizer at radius $R=X^{\delta/2}$ satisfies
\[
 \sum_{d\le R}\mu^2(d)\prod_{p\mid d}\frac{g_*(p)}{1-g_*(p)}
 \sim F_m^{-1}\log R .
\]
Indeed outside $2m$ the local ratio is $(1+\chi_K(p))/p+O(p^{-2})$. As in [A027](pass-027.md), multiply its local series by $(1-U/p)(1-\chi_K(p)U/p)$ to obtain absolutely summable residual coefficients. The base convolution has partial sum $L(1,\chi_K)\log R+O_m(1)$, and the resulting product constant is the reciprocal displayed above. Omitting a possible single prime equal to $R$ costs $o(1)$ in the sum.

Apply the nonnegative Selberg majorant [A022 (2)](pass-022.md) to the sequence weighted by $W_X\lambda(P)$ on integer points $r$, forbidding divisibility of $Q$ by primes $p<R$. Terms with $g_*(p)=0$ may be omitted. Products in the square use only squarefree moduli $\le X^\delta$ composed of primes below $R<X^z$; hence **all** these primes see $P$ as a unit. The coefficients after grouping by lcm are bounded by a fixed exponential in the number of prime factors (bounded local inverses, at most three allocations per prime). Thus A1's summed remainder estimate applies. Since the prime weight is at most $(1+o(1))L$, the full four- and five-factor contribution is at most
\[
 \left(\frac{2 F_m}{\delta}+o(1)\right)M+o(I_X/L).
\]
But $TV(Z)\sim F_m e^{-\gamma} I_X/(.08 L)$. Combining (L) and (V), the liminf of the residual normalized mass is at least
\[
 .08 e^\gamma\left(B-\frac{2\mathcal V}{\delta}\right)
 > .08 e^\gamma\big(1.487-2(.105)/.15\big)>.012 .
\]
The retained weight is at most one. This yields genuine $Q$ prime with squarefree $P$ having at most three prime factors and $P^-(P)\ge X^{.0808}$ on the **same offsets**. Since $W_X\Theta(Q)\ll_W L$ and $V(Z)\asymp_m1/L$, the mean unweighted count per row is $\gg H/L^2$. The bounded row second moment from [A025](pass-025.md) applies unchanged, giving a positive fraction of rows with that order of magnitude. No primality of $P$ follows.

**Mutual checks and limits.** A1 checked the matched sample, local normalization and rational shape bound. A2 checked the row transform, nonprincipal character sums, dyadic grouping and frequency estimates. The use of [A026](pass-026.md)'s thin-strip level and [A028](pass-028.md)'s reflected lower bound makes this a research deduction conditional on the correctness of that chain of arguments, not a novelty claim or independent external verification.

**Milestone 50/100 (+0).** This would achieve the three-factor target on a positive proportion of the fixed-kernel rows. The two-prime condition and the all-row problem remain open.
