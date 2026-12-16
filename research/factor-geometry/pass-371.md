# C371: Ordered exact-one swaps and a sharp marked Fourier return

**R61 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [C370](pass-370.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Swap actual factors before imposing uniqueness

Use the integer $q,k,P,Q,y,N$ and $J(k)$ of [C311](pass-311.md), all [C320](pass-320.md) gates and $S_\eta=1_{P^-(N)>X^\eta}$, $\eta=.002$. Put $H_y=\{p\mid y:x_p=\log_X p\in I=(.00805,.00810]\}$ on primes, $b=.457$ and
$F_\ell(v)=1_{b<v\le.501}(w_\theta(v)-w_\theta(v+x_\ell))$. For each $\ell\in H_y$ take **all** $A\subseteq H_y\setminus\{\ell\}$ and put
\[
 L_j=-\sum_{q,k}J(k)\!\!\sum_{\ell,A:\,|A|=j}
   \sum_{d\mid N/(\ell\prod_{f\in A}f)}
       \mu(d)\Delta_A F_\ell(\log_X d),\qquad
 \sum_U C_{J_*}=\sum_{j\ge0}(-1)^j L_j.                         \tag{580}
\]
Here $\Delta_A=\prod_{f\in A}(1-\tau_{x_f})$ with $\tau_x F(v)=F(v+x)$. Indeed after expanding, $d\prod_{f\in B}f$ for $B\subseteq A$ runs over **all** divisors of $N/\ell$ exactly once, with the correct Möbius sign by squarefreeness. Thus for each $\ell$ the sum over $A$ inserts $(1-1)^{|H_y|-1}$, giving precisely [C361 (560)](pass-361.md) on the last slice. No ban on further quadratic factors of $d$ before inversion; no linear-only prime enters $H_y$.

For $j=1$ the pairs $(\ell,f)$ are ordered. The original fixed smoother [C309](pass-309.md) as narrowed in C311 gives, uniformly eventually,
\[
 \Delta_{\{f\}} F_\ell(v)=-\frac{x_\ell}{\theta}1_{b-x_f<v\le b}
 +\frac1\theta\int_0^{x_\ell}\!\!\int_0^{x_f}
               \psi(v+s+t-\theta)\,dt\,ds .
\]
Below the jump both shifted terms vanish; on it the shifted ramp is flat. Above $b$ use $w_\theta''(u)=\psi(u-\theta)/\theta$ and eventual vanishing past $.501$. The integral vanishes through $.4909-x_f$, is nonnegative and symmetric in the two marks, and integrates in $v$ to $x_\ell x_f/\theta$; this cancels the jump area only against **Lebesgue measure**. Neither part has yet been priced on the true signed divisor row. The $.000002B$ and native $.000007B$ gates remain open.

## C2. Return the marked graph on each true Fourier subset

Use [C370 (579)](pass-370.md) with $g_l(z)=1_{|z|>X^{.44960}}g(z)$ and its transform $G_l(U,W)$ as in [C366](pass-366.md). Write $\widehat I(y)=X^{-1}\sum_{h\in I\cap\mathbb Z}e(-yh/X)$ for [C364](pass-364.md)'s two sharp lag intervals. For any measurable $E\subset[-X/2,X/2]$ replace their indicator by $K_E(h)=\int_E\widehat I(y)e(yh/X)\,dy$. First freeze C364's actual signed matching matrices, **including** the full-product condition at $k=5,6$, before cutting: on the original lag band the discarded inner tails cost arbitrary powers by [C369](pass-369.md). We do not assert this truncation on an isolated Fourier subset. Recombination restores the original sum up to that one tail.

For each nonempty matching the long unequal-prime expression with $K_E$ costs
\[
             \ll X^{1.075+o(1)}\ll X^{.58493+\gamma-.00001+o(1)}.     \tag{581}
\]
Indeed first release only the outer gcd. Subtract the indexed contraction from the product of the two sums over primes, on **the same** $E,g_l$ and matrix. Before the matrix, the integrated marked squares against $g_l(z)\,dz\,|\widehat I(y)|1_E\,dy$ cost exponents $1$ and $.991$ respectively. For the first use [C347](pass-347.md)'s ranges through $c_0V,Y=X^{.56}$ and the whole-period high return, with [C350](pass-350.md)'s degrees. For the second use [C362](pass-362.md)–[C363](pass-363.md). In both cases $0\le g_l\le g$, $|\widehat I|\ll(1+|y|)^{-1}$, so the pre-contraction squares including the actual within-side deletion are dominated by the original positive integrals. This domination is not applied to the signed sum. Each contraction pays the matrix norm $X^{.075+o(1)}$ once.

For the gcd return $|K_E|\ll X^{o(1)}$ and C366's variation proof gives $|G_l|\ll X^{o(1)}\min(1,M/|U-W|)$. For each of three slot primes $r\mid U$, sum over **all** $W-U\in r\mathbb Z$, including equality. This costs $\ll(1+M/N)X^{o(1)}$ per row or column. Both coefficient squares before the matrix are $\ll S^2X^{2+o(1)}/V$ by [C348](pass-348.md), C350 and C363. Thus even with the matrix, the gcd price has exponent at most $.075+.52501-1/3+.060+\gamma<.818$. This includes the analogous empty-label gcd price without the matrix loss. No use of a finite lag degree or previously paid same-prime sum.

**Mutual checks.** C2 checked the ordered swap, multiplicities, plateau and two signed lobes. C1 checked the same-subset contractions, fixed marked matrices and all-lag gcd return. No shared credit. Signed: sun_r61_c1 and sun_r61_c2.
