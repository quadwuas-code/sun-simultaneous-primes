# A100: Delete concentrated frequencies and calibrate unpriced composite counts

## A1. An absolute deletion theorem for the true four-order integral

**Correction to [A099 (3)](pass-099.md).** Use adjacent Bonferroni depths near $(\log L)^2$, not near $\log L$. For these wheels $\sum_{p<R_2}1/p=O(\log L)$, so the squared-log depth gives the asserted arbitrary log savings by the factorial tail. The moduli still satisfy $R_2^{O((\log L)^2)}=Y^{o(1)}$. No formula or level changes.

Use [A099](pass-099.md) at $K=0$, $F=\sum_{j=2}^5 F_j$, $I=(1.1Y,1.8Y]$. On the unit circle put
$$
 S(\alpha)=\sum_{n\in I}D_0(n)e(-\alpha n),\qquad
 Z(\alpha)=\sum_{\Box} F(Q)e(\alpha P).
$$
Then $\mathcal N T(.066,5)=\int SZ+o(Y)$ by orthogonality. Let $\mathfrak M$ consist of all arcs of radius $Y^{-.99}$ about reduced $a/d$ with $d\le Y^{.01}$. We obtain
$$
 \boxed{\sup_{|E|\le Y^{-.991}}\int_{\mathfrak M\cup E}|SZ|=o(Y).}       \tag{1}
$$
Here $E$ is any measurable set, even chosen **after** computing both spectra. Thus even the strongest $\lfloor Y^{.009}\rfloor$ disjoint bins of width $1/Y$ can be removed together with the rational part. The result also holds for each order separately. This is not a signed estimate for the whole complement.

For a concrete remaining test take $E$ to be those bins among the first $\lfloor Y\rfloor$ in $[0,1)$, ranked by integral of $|SZ|$ (ties by left endpoint). Off $\mathfrak M\cup E$ retain only
$$
 \mathfrak D:\qquad |S|>\sqrt Y L^{-3},\qquad |Z|>\sqrt Y L^{-4}.
$$
Then $T=\mathcal N^{-1}\Re\int_{\mathfrak D}SZ+o(1)$, since by injectivity of $P$, [A099](pass-099.md) and Parseval,
$\|Z\|_2\ll\sqrt Y L,\ \|S\|_2\ll\sqrt Y L^2$. The open target is a lower limit $\ge-.15$ for this **diffuse signed integral**. We do not replace it by a claim of random phases.

### Pay the major arcs by local energy, not by pointwise inversion

Let $H_0=Y^{.99}/4$. For any finite sequence $b(n)$ and center $\beta$,
$$
 \int_{|u|\le Y^{-.99}}\left|\sum_n b(n)e((\beta+u)n)\right|^2du
 \ll H_0^{-2}\int_\mathbb R
          \left|\sum_{v<n\le v+H_0} b(n)e(\beta n)\right|^2dv .          \tag{2}
$$
Indeed the Fourier transform in $v$ inserts a length-$H_0$ interval transform of modulus $\gg H_0$ in this range, so use Plancherel. Split denominators at $L^B$ for a sufficiently large fixed $B$.

For the small denominators (2) on $S$ gives total energy $O_A(YL^{-A})$ for arbitrary $A$. In fact [A099](pass-099.md)'s two applications of Theorem 1.1(ii) apply directly to the continuous endpoints $v$ with length $H_0$, fixed slack on both $1/3$ and $1$, and with intersection with $I$ allowed by maximality. All relevant $v$ lie in both dyadic ranges. Use arbitrary log savings after $B$ for the good intervals and the exceptional measure, and the bound $O(H_0 L^2)$ elsewhere. The square and prime-power corrections also save arbitrary logs in global Fourier energy by Parseval, as their physical support is $O(Y/R_1+\sqrt Y L)$. The arcs are disjoint at large $Y$.

For the large denominators we instead prove for every $A$ and sufficiently large $B=B(A)$, **uniformly in $v$**,
$$
 \sum_{L^B<d\le Y^{.01}}\sum_{a\bmod d}^{*}
 \left|\sum_{\Box,\ v<P\le v+H_0} F(Q)e_d(aP)\right|^2
              \ll_A H_0^2 L^{-A}.                              \tag{3}
$$
Applying (2) to $Z$ now gives total energy $O_A(YL^{-A})$ on these arcs. Cauchy with the opposite global norms proves the whole major part of (1).

### Proof of (3): keep the two Gaussian groups local

Use [A075](pass-075.md)'s ordered Gaussian prime generators for each norm order. Each generator has rational prime norm at least $Y^{.066}$. First allow repeated rational primes. Split into two groups, one generator versus the rest, and localize to dyadic norm scales $M,N$ of their products $z_1,z_2$. Here $MN\asymp Y$ and each scale is $\gg Y^{.066}$. There are only log-power many choices. Group multiplicities are bounded by unique factorization and the bounded order, and $\log Q$ separates as $\log N(z_1)+\log N(z_2)$, writing $N(z)$ for norm.

Tile each annulus by Cartesian squares of side $\rho\sqrt M,\rho\sqrt N$ respectively, $\rho=Y^{-.01}L^{-J}$, for $J$ large after $A$. Keep pairs of squares meeting the desired product region for $z_1z_2=k+ir$. Annulus and individual prime cuts stay in the coefficients. At most
$$
                O(\rho^{-4} H_0/Y)
$$
pairs are needed. Indeed for fixed first square, fix its center. The second coordinate region, scaled by $\sqrt N$, is contained in a bounded set cut by a strip of width $O(H_0/Y+\rho)$, since $r\asymp\sqrt Y$, $k=O(\sqrt Y)$ and $v<r^2+k\le v+H_0$. Multiplication by the fixed center after scaling is a rotation and dilation of bounded distortion. Allowing both squares to move adds $O(\rho)$ in scaled coordinates.

Extra points near a boundary have total count $O(Y\rho+\sqrt Y)$: the original $r,k$ boundaries move by $O(\sqrt Y\rho)$ and the $P$ boundaries by $O(Y\rho)$. The linear values remain injective even in this enlargement, since consecutive squares have spacing exceeding the enlarged offset width. Repeats anywhere in the enlarged region cost $O(Y^{1-.066+o(1)})$ by the norm representation bound. All multiplicities here cost at most log powers. Thus both errors are negligible in (3) by the ordinary additive large sieve on the enlarged $P$ interval of length $O(H_0)$, with spacing at least $Y^{-.02}$, taking $J$ sufficiently large.

For one pair of squares the sum now has coefficients $A(z_1)B'(z_2)$ bounded by a fixed log power. All products are units modulo every $d$ under consideration. Expand $e_d(aP(z_1z_2))$ in Gaussian unit characters, $P(k+ir)=k+r^2$. Use [A065 (2)–(3)](pass-065.md) at $m=1$: separate $d=qs$ into active part $q$ and inactive squarefree principal part $s$. For each surviving character the coefficient vector over primitive $a$ has Euclidean norm
$$
                 \ll_\epsilon q^{-1/4+\epsilon}s^{-1+\epsilon}.
$$
The active character on each odd prime power has full rational conductor exponent. For clarity one may use modulus $d$ directly here: lowering any character exponent at a prime power of exponent at least two gives zero by translating $k$ by its penultimate digit; at a principal prime the excluded two lines or origin give $O(\ell^{-3/2})$ per primitive numerator at odd $\ell$. At 2 the bounded first exponent costs a constant. On active factors A065's scaling and square-fiber proof applies unchanged.

For the active family $\mathcal X(q)$, [A065 (5)](pass-065.md)'s Bessel argument **in the translated small square** gives
$$
 \sum_{q\le Y^{.01},\,\xi\in\mathcal X(q)}
      \left|\sum_{z_1} A(z_1)\xi(z_1)\right|^2
 \ll (\rho\sqrt M+Y^{.02})^2\sum|A|^2
 \ll \rho^4 M^2 L^{O(1)} .
$$
Indeed the common reduced denominator of the two additive coordinates determines $q$ up to bounded ambiguity; apply the one-dimensional large sieve twice on intervals containing the square. Its side is $\gg Y^{.023}L^{-J}$, strictly larger than $Y^{.02}$. The same holds for $N$. No smooth angular separation with loss $Y^{.01}$ is needed.

In dyadic ranges $q\asymp U,s\asymp V$, use triangle in the active characters and Euclidean norm in $(s,a)$ for each: the inactive factor disappears from the two physical sums before this step. The coefficient norm then costs $O_\epsilon(U^{-1/4+\epsilon}V^{-1/2+\epsilon})$. Cauchy over the active characters with the two displayed large-sieve bounds gives for this pair of squares a total Euclidean cost
$$
             \ll U^{-1/5}V^{-2/5}\rho^4 Y L^{O(1)}.
$$
Summing the square pairs cancels $\rho^4$ and replaces $Y$ by $H_0$. Since $UV\gg L^B$, this proves (3) by taking $B$ large. In particular the result needs at least two genuine norm slots; no analogous claim is being made here for prime $Q$.

### Arbitrary small sets off the major arcs

On the complement, Dirichlet approximation gives reduced $a/q$ with $Y^{.01}<q\le\lceil Y^{.99}\rceil$ and $|\alpha-a/q|\le q^{-2}$. By [Ren, Corollary 1.2](https://hkumath.hku.hk/~imr/IMRPreprintSeries/2004/IMR2004-9.pdf#page=1) the prime sum on $I$ is $\ll Y^{.995+o(1)}$ (sum dyadic pieces up to each endpoint and remove powers).

In $S$ one may replace both wheels by ordinary inclusion-exclusion to depth $j=\lceil(\log L)^2\rceil$, and omit squarefree deletion, with Fourier $L^2$ error $O_A(\sqrt Y L^{-A})$ for every $A$. For the former, the error is supported on integers with at least that many small prime factors, numbering $\ll Y(\sum_{p<R_2}1/p)^j/j!$ at depth $j$ by counting multiples. Here $\sum_{p<R_2}1/p=O(\log L)$, so this beats arbitrary log powers. Cauchy with the divisor fourth moment absorbs the expansion and interpolation coefficients. The latter deletion was already paid above. Each truncated wheel has only $Y^{o(1)}$ moduli, all $\le Y^{o(1)}$. On those $d$ we have $\|d\alpha\|>Y^{-.99}$, so geometric summation and partial summation of the interpolation coefficients cost $Y^{.99+o(1)}$ together. Consequently Cauchy on $E\setminus\mathfrak M$ gives
$$
 Y^{.995+o(1)} |E|^{1/2}\|Z\|_2+o(Y)=o(Y).
$$
This completes (1). The deleted part is negligible even in absolute value, but signed cancellation on $\mathfrak D$ is still required.

## A2. Arbitrary fixed accuracy with ordinary composite counts, no sieve prices in the test

Keep [A095](pass-095.md)'s exact $.499$ cell, offset bump and ordinary means with $J_r$ inside. In contrast to [A099](pass-099.md), we now use **no Rosser weights in either observed count**. There is a tradeoff: more offsets must be retained. For any fixed integer $s\ge8$ let
$$
 z_P=.330/s,\qquad z_Q=.248/s,\qquad
 A=e^{-\gamma}/z_P,\quad B=e^{-\gamma}/z_Q,\quad M_s=AB-A-B
$$
with Euler's constant $\gamma$. Retain **two squarefree composites** with least factors at least $X^{z_P}$ and $X^{z_Q}$ respectively. Use no upper order cut: there are at most $\lfloor1/z_i\rfloor$ prime slots for large $X$. Let $K_s$ count this sample at unit price and $Y_s$ at $.98+C(P)$ including the original grid of [A090](pass-090.md). This keeps all A095 offsets with their exact respective prices. At $s=8$ the new floors are $.04125,.031$.

Let $\rho$ be the Dickman function. With $c$ the unconditioned volume of $C(P)$ in [A091](pass-091.md), we have
$$
 \boxed{\max\big\{|x-(K_s-M_s)|,\quad
         |E-(.98 M_s+cB-Y_s)|\big\}
 \le (28s+23)\rho(s-1)+o_s(1).}                                  \tag{4}
$$
The fixed part of this absolute error is below $.000217$ at $s=8$, $2.4\cdot10^{-10}$ at $12$, and $1.4\cdot10^{-24}$ at $20$. **Not finite-scale error bars:** the unknown $o_s(1)$ remains. Fix $s$ before taking the large-scale limit. The constant being subtracted grows quadratically, so smaller uncertainty in (4) does not make a sub-unit saving easier.

At $s=8$, $214.796716<M_8<214.796720$. In particular:
* If $x\to0$, then $214.79649<K_8<214.79694$ eventually. In product units the shortfall would be almost exactly **one** from $(A-1)(B-1)$.
* $\liminf K_8\ge214.807$ would give $\liminf x>.01006$, independently of the triple excess in A098.
* $\liminf Y_8\ge227.19$ would give $\limsup E<-.00948$ and hence $\liminf x>.05937$.

These are open alternatives. A positive aggregate on these fixed-kernel rows is not an all-input claim. The two enlarged counts are not numerical improvements in the old $Y/v$.

### A two-sided calculation before deleting the prime margins

On the larger rough sample **including primes** let $U$ be its mass, $T_P$ the mass with prime $Q$, $T_Q$ the mass with prime $P$, and $D$ the mass with charge $C(P)$. Thus
$$
 K_s=U-T_P-T_Q+x,\qquad Y_s=.98(U-T_P-T_Q)+D-E .
$$
The second identity subtracts $E+.98x$ on the prime-norm part of $D$; this cancels the $.98x$ restored in the first. No prime label occurs in the two observed counts on the left.

Use [A095](pass-095.md)'s lower and upper linear-sieve prices $l_i,u_i$ now at levels $\theta_P=.330,\theta_Q=.248$ and floors $z_i$. Then
$$
 A\in[l_P,u_P],\quad B\in[l_Q,u_Q],\qquad
 u_P-l_P=\alpha=\frac{2\rho(s-1)}{.330},\quad
 u_Q-l_Q=\beta=\frac{2\rho(s-1)}{.248}.
$$
In fact in [A053](pass-053.md)'s delay notation the prices are $2l(s)/\theta_i,2H(s)/\theta_i$. Their unscaled difference $H(s)-l(s)$ equals one until $s=2$ and thereafter has derivative $-(H(s-1)-l(s-1))/(s-1)$, giving the claim. The independent roughness products lie between the two sieve prices by applying the bounds to the independent divisibility law and using Mertens.

Up to $o_s(1)$ we have
$$
 T_P\in[l_P,u_P],\quad T_Q\in[l_Q,u_Q],\quad
 D\in[c l_Q,c u_Q],\qquad
 l_Pu_Q+u_Pl_Q-u_Pu_Q\le U\le u_Pu_Q.                          \tag{5}
$$
For the first three use [A099](pass-099.md)'s direct and prime-norm distributions and the two sides of the linear sieve. The only exact linear shape cuts in $D$ are still the old $.103$-rough marked patterns. No new ideal-slot distribution at shrinking exponents is invoked. For $U$ apply [A070 (5)](pass-070.md)'s joint discrepancy with its pre-sieve and the ordinary vector lower there: use the two lower times opposite upper products, subtracting the product of the uppers. The cuts leave fixed level slack. For the actual bounded physical counts the two-label square of [A071](pass-071.md) at radius $z_Q$ gives a uniform individual cap $2/z_Q^2+o_s(1)$ before fixed price factors. Thus [A088](pass-088.md)'s ordinary extraction applies.

For precision about (5), use the lower **corollary** in [Heath-Brown §5](https://arxiv.org/pdf/math/0209360#page=36), not the printed sign on $M^-$ before it. If lower coefficients for the vector estimate are needed, [A092](pass-092.md)'s finite dual argument works on the active primes $w<p<X^{z_i}$ alone. For any nonnegative array of hit patterns choose CRT lifts with no hits outside the active set and uniform higher digits at each hit. Use the independent probabilities of A099 with the same lift rule. A nonsquarefree divisor with active radical $e$ has discrepancy $(e/d)$ times the discrepancy at $e$; the multipliers sum to $O(L)$ per radical by Mertens, and inactive moduli have zero discrepancy. Thus the corollary with the absolute error sum gives, by finite linear programming duality, a pointwise lower on the zero-hit indicator with $O(L)$ coefficients on squarefree products through the given level, of expected value at least the lower sieve main term up to the stated error. The upper is A099's. In the vector lower the model expression decreases in either upper price and increases in either lower price, giving the displayed endpoints.

For any fixed $s$ the repeated-factor error still vanishes. For factors from the relevant floor through $X^{.01}$ count roots modulo $p^2$ on each row: one for $P$, at most two for $Q$ when $p\nmid mr^2$, and use $p\mid k$ for the boundedly many larger-than-floor prime divisors of $mr^2$. This costs $O_s(HX^{-z_Q}+X^{.01})$ per row where $H=X^{.499}$. Above $X^{.01}$ use injectivity and the representation bound as in A095, costing $O(X^{.99+o(1)})$ across the box.

The vector interval also contains $AB$ and has width $\alpha u_Q+\beta u_P$. Thus since $c<1$, the error for either charge is bounded by
$$
             \alpha(u_Q+1)+\beta(u_P+2)+o_s(1).
$$
Use $\alpha<6.061\rho(s-1)$, $\beta<8.065\rho(s-1)$ and $u_P\le A+\alpha<1.702s$, $u_Q\le B+\beta<2.265s$ by the replay. This gives (4).

### Outward replay

For $t>1$, $t\rho(t)=\int_{t-1}^t\rho(v)\,dv$ by the delay equation. Thus $\rho$ is positive decreasing after one, $\rho(j)\le1/j!$ at integers, and upper left-endpoint sums give the recursion below. To enclose $e^{-\gamma}$, $H_N-\log N-\gamma$ lies between $1/(2(N+1))$ and $1/(2N)$ for the harmonic sum $H_N$: sum $\int_0^1(1-x)/((j+x)(j+1))\,dx$ over $j\ge N$ and bound the denominators at either endpoint. The exponential uses alternating Taylor bounds.

~~~python
from fractions import Fraction as R
N,S=10000,10**30
U=[S]*(N+1); t=N*S
for j in range(N+1,20*N+1):
 t+=U[j-1]-U[j-N-1]
 U.append(-(-t//j))
for s,cap in [(8,'.000217'),(12,'2.4e-10'),(20,'1.4e-24')]:
 assert (28*s+23)*U[(s-1)*N]<R(cap)*S
def expminus(x,k):
 g=R(1)
 for j in range(k,0,-1):g=1-x*g/j
 return g
T=sum(S//j for j in range(1,N+1))
lo=N*expminus(R(T+N,S)-R(1,2*(N+1)),81)
hi=N*expminus(R(T,S)-R(1,2*N),80)
def M(q):return (q*8/R('.330')-1)*(q*8/R('.248')-1)-1
assert hi<R('.56145949')
assert R('214.796716')<M(lo)<M(hi)<R('214.796720')
assert R('.98')*M(hi)+R('.920930')*hi*8/R('.248')+R('.000217')<R('227.18052')
~~~

**Mutual checks.** A2 checked A1's A099 correction, interval energy, paired Gaussian squares, active conductors, Bessel spacing, minor-arc exponent and adaptive deletion. A1 checked A2's intersection signs, lower dual lift, vector bounds, repeat costs, Dickman identity and all rational enclosures. Both approve.

**Milestone 50/100 (+0).** These are reductions on distinct fixed-kernel windows. Neither the remaining signed integral nor the needed excess in actual two-composite counts is established. Stop at 100 for the shared council.
