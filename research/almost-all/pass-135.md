# A135: Two-sided five-order prices and simultaneous sharp intervals by column

## A1. A two-sided bracket on the original $M_5$ and a forced loss off its support

Use [A130](pass-130.md)'s **unchanged** $M_h$ at $b=.2499,\ z=.062475$, including both actual screens. We obtain
$$
 \boxed{\quad\liminf M_4>3.9079,\qquad
    4.8863<\liminf M_5\le\limsup M_5<e-.00177<7.99923.\quad}             \tag{1}
$$
The upper is a strict loss from the actual $e$ margin, not just $M_5\le e+o(1)$. It comes from a set of true linear primes on which the norm root cannot concentrate at zero. The lower means an actual weighted incidence $\liminf\int AB\,d\mu/M_5\ge.05778$ would now suffice for A125's Pearson target, since $.05778(4.8863)=.282330414$. This **does not assert** that rate or the requested $.060$; indeed $.060$ now requires $\liminf x>.29317$. All estimates are aggregate.

### Use a quadratic charge at each individual prime

At prime $P$ work with the actual squared initial root $J^2=J_{b'}(Q)^2$, $1/b'=e\in(8,8.001)$, as in [A129](pass-129.md). Write $y=.125,\ a_p=\log_Y p,\ u_p=(1-a_p/y)_+$. On squarefree rough $Q$ use
$$
             T=1-\sum_{p\mid Q}(2u_p-u_p^2),\qquad S=\sum_{p\mid Q}u_p.
$$
Then $J^2\ge T-o(1)$ uniformly. If $T>0$, $S<1$ since $2u-u^2\ge u$ here. Thus no pair of factors has exponent sum through $y$, the root is at least $1-S-o(1)$ by A129, and $(1-S)^2\ge T$. Also $\Omega(Q)<1+1/y+o(1)$ on positive terms; in fact $2u_p-u_p^2\ge1.4998u_p$ so order nine is excluded. Apply A129's genuine linear-prime sieve before clipping. The gross price is
$$
 C=\frac{2\log3}{b}
       -2\int_z^y\frac{1-(t/y)^2}{t(b-t)}\,dt>4.97289,
$$
since every marked residual ratio is at most three. The integral equals
$b^{-1}\log(y/z)+(1/b-b/y^2)\log((b-z)/(b-y))+(y-z)/y^2$; use A129's log replay.

As in A130 subtract only $T_+$ on excess orders, at rate $2/.333$ from [A076](pass-076.md). At fixed $S<1$ the largest possible $\sum u_p^2$ fills one slot up to $.5002$ before the second by convexity. This gives the decreasing upper function coded below. Use the A130 `cells` definitions through `return R` with the same `F,N,S,Z`. In the mixed convolution use the lower end for $S$ and hence the upper end for the small-prime sum. In the all-small case only order eight can reach total one. The two prices prove the lower estimates; both failed screens cost $o(1)$ on the **actual** $J^2$ by A125.

~~~python
W,V=cells(Z,5000),cells(5000,N)
def top(u):
    if u<=2501:return (5000-u)**2
    if u>=5000:return 0
    return max(0,5000**2-10000*u+2501**2+(u-2501)**2)
for h in (4,5):
    q=F(0)
    for m in range(9):
        for n in range(9-m):
            if not h<m+n<=8:continue
            if not m:q+=F(V[n][N],S)
            elif not n:q+=F(W[m][N],S)*F(top(5000*(m-8)),5000**2)
            else:
                q+=F(sum(W[m][i]*V[n][N-1-i]*top(5000*m-i-1)
                         for i in range(N)),5000**2*N*S*S)
    assert F('4.97289')-F(2000,333)*q>F({4:'3.9079',5:'4.8863'}[h])
~~~

### Thin slices pay for a nonzero part of the deleted mass

For $i=20,\ldots,98$ take $a=i/1600,\ a'=(i+1)/1600,\ l=y-a,\ d=b-a'$. In this paragraph $a'$ is a bin endpoint only. Use prime $P$ and one factor $p\mid Q$ with exponent $t\in[a,a')$, all others of exponent at least $l$. The chosen factor is unique, the bins are disjoint and $a'<z<l$. Work first with unrooted $dB$ in the full square box. The mass in this bin is at least
$$
       \log(a'/a)\,p_i-o(1),\qquad
       p_i=\frac2d\log((d-l)/l).
$$
Indeed use [A067 (2)](pass-067.md) at level $b$ with $p$ marked and lower-sieve all other primes below $Y^l$ omitting $p$, since $2l<d<3l$. This is the lower analogue of A129's bin charge: $\sum g_*(p)\to\log(a'/a)$ and the omitted factor in the product is $1+o(1)$ uniformly. Each modulus costs only divisor multiplicity. Repeats and the floor endpoints are negligible by the norm representation bound.

No two factor exponents sum below $y$. Therefore, with $m$ other factors of exponents $t_j\in[l,b']$, the limiting root is
$$
           J_0=t/b'-\sum_{j=1}^m(1-t_j/b') .
$$
The error is $o(1)$ uniformly. For $0<\epsilon\le.0625$, put $x_i=8.001a'$. The unordered volume of the strip $|J_0|\le\epsilon$ in this bin is bounded by $\log(a'/a)B_i(\epsilon)$ with
$$
 B_i(\epsilon)=8.001\left(\frac{\epsilon}{1-i/200}
       +\sum_{m=2}^{15}
           \frac{(x_i+\epsilon)^m-(x_i-\epsilon)^m}
                {(1-x_i-\epsilon)(m!)^2}\right)
             +16\sum_{m=8}^{15}\frac{.7^{m-1}}{m!}.                  \tag{2}
$$

To see this, first suppose at least one factor lies above $b'$. For their residual sum $v\le1$ the sum of unordered densities $R(v)$ at floor $b'$ is at most $1/b'$: it is zero below $b'$ and $v R(v)=1+\int_0^{v-b'}R(s)\,ds$ above by A130's recursion. Induct in intervals of length $b'$. Among the $m$ visible companions use variables $h_j=1-t_j/b'$, measure $dh_j/(1-h_j)$. Each $h_j\le i/200\le t/b'$ and $t/b'>\epsilon$, so $m=0$ is impossible and $m=1$ has width at most $\epsilon$. For $m\ge2$ use $\prod(1-h_j)\ge1-\sum h_j\ge1-x_i-\epsilon$. The Euclidean simplex shell volume is largest when centered at $x_i$, giving one factorial; unordered slots give the other. If there is no factor above $b'$, we need at least eight companions. Bound the last density by $1/l<16$ and each other integral by $\log(b'/l)<.7$. This explains the last sum including potentially flat slices. No more than fifteen companions fit. The A076 upper applies to this strip, with the all-visible case charged without its cutoff and the remaining boundary faces null.

Consequently off the strip at least $\log(a'/a)(p_i-(2/.333)B_i(\epsilon))_+-o(1)$ unrooted mass remains. Integrate by lower steps in $\epsilon^2$, using $|J|^2=J_0^2+o(1)$ there. This lost **weighted** mass is part of $e-M_5+o(1)$, since it lies below the roughness floor and the original linear-prime contraction is $J^2$. The $U$ screen removes $o(1)$ by A125. Here is a rational lower replay using $\log(a'/a)\ge1/(i+1)$ and the positive odd-power log series.

~~~python
from fractions import Fraction as F
from math import factorial
D=F('.2499')
c=F(2000,333)
total=F(0)
for i in range(20,99):
    a=F(i,1600);b=F(i+1,1600)
    y=F(1,8)-a;d=D-b; r=(d-y)/y
    assert 2*y<d<3*y
    u=(r-1)/(r+1)
    p=4/d*sum(u**j/j for j in range(1,10,2))
    t=F('8.001')*b
    for h in range(1,26):
        e=F(h,400)
        thin=e/(1-F(i,200))+sum(((t+e)**m-(t-e)**m)/factorial(m)**2
                    for m in range(2,16))/(1-t-e)
        tail=16*sum(F(7,10)**(m-1)/factorial(m) for m in range(8,16))
        total+=F(2*h-1,160000*(i+1))*max(0,p-c*(F('8.001')*thin+tail))
assert total>F('.00177519')
~~~

## A2. One exceptional set for all logarithmically short intervals in the transposed direction

Fix $A,C>0$, $L=\log Y$, $z=L^{1/2}$ and use [A133](pass-133.md)'s $g_\ell,H_j$ but with the **new** product
$$
                  G_*(P)=\prod_{2<\ell\le z}(1+g_\ell(P)).
$$
The following deduction uses the [GMMP preprint, Propositions 2.1–2.4](https://arxiv.org/pdf/2610.41356v1#page=5). Outside $O_{A,C}(Y/L^C)$ **odd integers** $P\in(Y,5Y]$, simultaneously for every interval $J\subset(Y/3,3Y]$ of length $\ge Y/L^A$ and $1\le j\le43$, writing $Q=P+k(k-1)$,
$$
 \boxed{\quad
 \#\{k\in J\cap\mathbb Z:P^-(Q)>Y^{.0464},\ \Omega(Q)=j\}
      =\frac{|J|G_*(P)}{L}\big(H_j+o(1)\big).
 \quad}                                                               \tag{3}
$$
In particular $H_1=1$ counts genuine prime $Q$. A133's raw ratio $>.0302$ applies on all those intervals, with flat weights. Primality of $P$ was not needed for (3) but is required for simultaneous primes.

Here is an original-start consequence, still **aggregated**. For any fixed $B>1$, take any interval $I\subset(Y,2Y]$ of length $\ge Y/L^A$ and any set $\mathcal S$ of $\ge Y/L^B$ primes in $(Y,5Y]$ with $P-I\subset(Y/3,3Y]$ and $P<2\inf I$ for each $P\in\mathcal S$. Then
$$
 \#\{(n,k):n\in I,\ 0\le k<n,\ n+k\in\mathcal S,\ n+k^2\ {\rm prime}\}
     =(1+o(1))\,\frac{|I|}{L}\sum_{P\in\mathcal S}G_*(P).              \tag{4}
$$
The set can be chosen **after seeing the columns**. Indeed use $J=P-I$ in (3), and the trivial bound $O(|I|)$ per exceptional column with $C>B+2$. Mertens gives $1/\log L\ll G_*(P)\ll\log L$ for all $P$. A single $n$ or an arbitrary subset of the starts is not an interval of the required kind.

### Complete the model over all odd shifts, not just primes

Use smooth boxes of common width $U=Y/L^{A+3}$, $K\asymp Y$, $X=(2.2K)^2$, $I_f=2U\int\psi$ as in A132. Take any of the tests $T$ in [A133 (4)](pass-133.md) or [A134 (3)](pass-134.md). All physical-to-model comparisons hold against arbitrary signs on $h=4P-1$ for odd $Y<P\le5Y$, without a prime condition. Neither the bounds $Y/2<P-k<3Y$ nor a fixed linear class enter these comparisons: the smooth support, shift size, and $h\equiv3\bmod8$ suffice. For any prescribed $E>0$, outside $O(Y/L^E)$ such $P$ we get
$$
 \frac{\log X}{I_f}\sum_k\psi((k-K)/U)T(4Q)
        =G_*(P)\frac{4\log X}{I_f}\sum_{v\ {\rm odd}}W(4v)T(4v)
             +O(L^{-1/16}).                                          \tag{5}
$$
Here $\eta>0$ in the tests and $\psi$ are fixed. Indeed the signed comparison, smooth weight replacement and large-denominator tail give arbitrary inverse-log savings in mean after taking $q\le L^D$ for sufficiently large fixed $D=D(A,E)$ in the model. The loss normalizing the box is only $O(L^{A+4})$. Average $v$ on units by Siegel-Walfisz there as in A133–134. Up to the bounded two-adic increments at $2^b$, $0\le b\le3$, the odd multiplier is now
$$
                S_b(P)=\sum_{\substack{r\le L^D/2^b\\r\ {\rm odd\ squarefree}}}g_r(P),
                 \qquad g_r=\prod_{\ell\mid r}g_\ell.
$$
The scalar weights summed over the powers of two are absolutely bounded after normalization as in A133. It remains to replace **each** $S_b$ by $G_*$; the two-adic increments will then select precisely $4v$.

Use the uniform law on all odd integers in $(Y,5Y]$. At each odd prime the complete mean of $g_\ell$ is **zero**, since $1-4P$ ranges over all residues. Separate the difference into:

* Products supported on primes $\le z$ above the cutoff $L^D/2^b$. Their sum has second moment $\ll L^{-D/2}$ by orthogonality on the full odd primorial, since $\sum_{r>L^D/8}1/\varphi(r)^2\ll L^{-D/2}$ on squarefree indices. The period is at most $z^z=Y^{o(1)}$, so averaging the nonnegative square on the interval costs at most a bounded factor.
* Products below the cutoff with a prime above $z$. For any fixed positive integer $t$ their sum has $2t$-th moment
$$
     \ll_t z^{-t/2}+O_t(L^{4Dt}/Y).
$$
Indeed expand over $r_1,\ldots,r_{2t}$. Each joint period is at most $L^{2Dt}$, giving the displayed total rounding error. In a nonzero complete average each prime occurs in at least two indices. Since each $r_i>z$, majorize by $z^{-t/2}\prod_i r_i^{1/4}/\varphi(r_i)$. The remaining sum over tuples is bounded by the convergent product with local terms
$1+\sum_{j=2}^{2t}\binom{2t}j(\ell^{1/4}/(\ell-1))^j$.

Taking $D,t$ large in terms of $A,E$, Markov gives the desired error $O(L^{-1/16})$ except on $O(Y/L^E)$ columns. No prime progression estimate at primorial size was used. Together with the two-adic calculation and Markov on the earlier absolute errors this gives (5).

### The actual bills and simultaneous intervals

Use (5) on the two order brackets; their normalized scalar gap is $O(1/L)$. For the three narrow physical bills apply the nonnegative majorants of A134 and their $O(\eta+1/L)$ scalar prices. Repeated factors above $Y^{.0464}$ cost $O(Y^{2-.0464})$ sites even over all these $P$: each $Q$ determines only boundedly many $k\asymp Y$ by spacing, then determines $P$. Thus their normalized column contribution is $\le L^{-1}$ outside $O(Y/L^E)$ columns. Recover the prime and all other orders exactly as in A133. Since $G_*\gg1/\log L$, division by it leaves, for each smooth box, the normalized shape $H_j+O(\eta)+o_\eta(1)$ outside that exceptional count, with the $O(\eta)$ constant independent of $\eta$. Normalize here by $I_f G_*/\log X=(1+O(1/L))\,U(\int\psi)G_*/L$.

Partition the $k$ range into cells of length $U$, extending the final cell if necessary. On each use fixed nonnegative smooth lower and upper brackets of the unit interval, with integrals $1+O(\epsilon)$, real supports inside $(-.1,1.1)$ and values at most one. After rescaling, the support in $t/X$ is still strictly inside $(1/2,1)$ and derivative costs are logarithmic powers. There are $O(L^{A+3})$ cells, so choose $E>C+A+5$ and take a union bound. Positivity sandwiches any interval by its contained and intersecting cells with relative length error $O(L^{-3})$. First fix $\epsilon$, then $\eta$ sufficiently small and let $Y$ grow. Choosing successively smaller tolerances slowly gives the stated uniform $o(1)$ while retaining $O(Y/L^C)$ exceptions by the spare log powers. These exceptions are still on $P$; no transposition of a pointwise guarantee back to $n$ is implicit.

**Mutual checks.** A2 replayed the individual quadratic charge, both ordered-density upper costs and the rational loss $>.00177519$, checking the single-slot width, eight-visible case and factorials. A1 checked the zero-mean odd-shift model, both high-moment and primorial tails, simultaneous interval bracketing, and arbitrary selected-prime consequence. Both approve.

**Milestone 50/100 (+0).** The original square-grid numerator is still open. The column theorem gives genuine pairs in aggregate using preprint inputs, not a statement for each start.
