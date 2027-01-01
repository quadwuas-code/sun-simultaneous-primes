# Prime tuples with one larger polynomial and a short average over the constant term

**Research deduction for independent review.** The proof below uses [Kravitz, Kuca and Leng, Theorem 1.6](https://arxiv.org/pdf/2407.08636v3#page=6) and [Teräväinen, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2) as stated. I have not checked the full proofs of those inputs. No Riemann hypothesis is needed. The single-polynomial result and the result with prime constant term need neither of those two inputs. The new argument applies on the overlapping side of the spacing between consecutive polynomial values. It does not resolve the exact spacing case.

## 1. Statements

Let $X,H$ be large integers, $L=\log X$, $Y=X^d$, $K=(X,2X]\cap\mathbb Z$, and $I=(H,2H]\cap\mathbb Z$. Let $F\in\mathbb Z[t]$ have degree $d\ge2$ and positive leading coefficient. Take any fixed list $G_1,\ldots,G_m\in\mathbb Z[t]$ of degree below $d$, put $G_0=0$, and when $m>0$ assume
$$
 e=\min_{0\le i<j\le m}\deg(G_i-G_j)\ge1 .
$$
Put $\mathcal P=(F,G_1,\ldots,G_m)$, $s=m+1$, and write
$$
 \theta(v)=1_{\mathbb P}(v)\log v,\qquad
 C_z(n)=\prod_{\ell\le z}
 \frac{1-\nu_\ell(n)/\ell}{(1-1/\ell)^s},\qquad
 \nu_\ell(n)=\#\{k\bmod\ell:\ \ell\mid\prod_{P\in\mathcal P}(n+P(k))\}.
$$
Here and throughout, $\ell$ ranges over primes. The normalization uses a finite product. No uniform convergence assertion about full singular series of growing polynomials is necessary.

**Theorem 1.** Fix $A>0$ and $\epsilon>0$. There are $B,D>0$, depending only on the fixed data, such that uniformly for
$$
 X^{d-1}L^B\le H\le X^d,\qquad
 X^e\ge H^{5/8+\epsilon}\quad\text{if }m>0,                     \tag{1}
$$
we have
$$
 \frac1H\sum_{n\in I}
 \left|\frac1X\sum_{k\in K}\prod_{P\in\mathcal P}\theta(n+P(k))
                -C_{L^D}(n)\right|\ll L^{-A}.                 \tag{2}
$$
The same conclusion holds for a subinterval of $K$ with $C_{L^D}$ multiplied by its relative length. The implied constant is uniform in the endpoints. The proof permits $D$ to be any sufficiently large fixed number if $B$ is then sufficiently large.

For each fixed $a>0$, outside $O_a(HL^{-a})$ rows the number of prime tuples on $K$ is
$$
 \left(1+O(1/L)\right)\frac{X C_{L^D}(n)}
       {(\log Y)(\log H)^m}                                    \tag{3}
$$
when $C_{L^D}(n)>0$, choosing $A$ large in terms of $a$. Indeed, $\log(n+F(k))=\log Y+O(1)$ and $\log(n+G_i(k))=\log H+O(1)$. At all sufficiently large primes the number of forbidden classes is at most $\sum_{P\in\mathcal P}\deg P$, uniformly in $n$. Thus a nonzero product is $\gg(\log L)^{-O_{\mathcal P}(1)}$ by Mertens, and Markov's inequality gives (3). If the product is zero the true count vanishes for large $X$, as all outputs exceed $L^D$.

* For $d\ge3$ one can take arbitrarily many $G_i$ of degree $d-1$ with distinct nonzero leading coefficients. For this choice the second inequality of (1) holds on the full range for sufficiently small fixed $\epsilon$.
* In particular $n+k^2,n+k^3$ are simultaneously prime with the count (3) for almost every $n\asymp H$ when $X^2L^B\le H\le X^3$. There is no obstruction at any row modulo any prime, since $k=0$ works when $\ell\nmid n$ and $k=1$ works otherwise. The same check applies to $n+k^{d-1},n+k^d$.
* For $n+k,n+k^2$ the range includes $XL^B\le H\le X^{8/5-\eta}$ for any fixed $0<\eta<3/5$, by taking $\epsilon$ small. This gives almost-every-row asymptotics at offsets of order $H/(\log H)^B$. The previous [critical quadratic calculation](../audit/critical-scale.tex) reaches $H\asymp X$ for a signed aggregate and gives an absolute error in a different variable.
* With $m=0$, restrict $n$ to primes $p\in I$. Choosing $A$ larger absorbs the relative density cost $O(\log H)$. For any fixed $F$ as above the result includes
$$
 \sum_{p\in I\cap\mathbb P}\#\{k\in K:p+F(k)\in\mathbb P\}
 =\left(\mathfrak S_F+o(1)\right)\frac{HX}{\log H\log Y},
 \quad
 \mathfrak S_F=\prod_\ell\left(1+
       \frac{\#\{k\bmod\ell:F(k)=0\}-1}{(\ell-1)^2}\right).   \tag{4}
$$
The stronger absolute-error statement with a finite product depending on the individual prime $p$ holds too. This includes $F(k)=k^d-k$ and $F(k)=k^d$. For the latter the constant in (4) is 1.

**Theorem 2.** The same method transfers the distribution of the prime factors of a rough top output. Fix $0<\tau<1$ and continuous symmetric functions $\Phi_j$ on the closed unit simplices for $1\le j\le\lfloor1/\tau\rfloor$. Let $W(v)$ be zero unless $v$ is squarefree and all its prime factors are at least $v^\tau$. Otherwise set $W(v)=\Phi_j((\log\ell_i/\log v)_{i=1}^j)$ on $v=\prod_{i=1}^j\ell_i$. Put
$$
 \mathcal H_\tau(\Phi)=\sum_{j\le1/\tau}\frac1{j!}
 \int_{\substack{\sum_i u_i=1\\u_i\ge\tau}}
 \frac{\Phi_j(u)\,du_1\cdots du_{j-1}}{u_1\cdots u_j},
$$
where the one-factor term is $\Phi_1(1)$. With sufficiently large fixed $B,D$ in (1),
$$
 \frac1H\sum_{n\in I}
 \left|\frac{\log Y}{X}\sum_{k\in K}W(n+F(k))
             \prod_i\theta(n+G_i(k))
             -\mathcal H_\tau(\Phi)C_{L^D}(n)\right|=o(1).     \tag{5}
$$
For $m=0$ the average in (5) can again be over primes $p\in I$, normalized by their count. The finite prime-factor box version proved below has arbitrary logarithmic accuracy with its archimedean factor retained. No rate is asserted for general continuous tests.

## 2. The top output via shifted polynomial differences

We first prove a transfer lemma that applies to any sequence with the required distribution in small progressions. Fix a large constant $C_F$ and $c_F>0$ small enough that $n+F(k)\in J=[c_FY,C_FY]$ on our box. All sequences on $J$ are extended by zero. Put $P_0=X^{d-1}$.

**Lemma 3.** Fix $a,b>0$. For some $U=U(F,a,b)$, then any fixed $v>0$, and finally sufficiently large $B=B(F,a,b,v,U)$, assume $H\ge P_0L^B$, $H\le Y$. Let
$$
 \sum_j |g(j)|^2\ll YL^b,\qquad |g(j)|\ll L^v,\qquad
 \max_{q\le L^U,\ t\bmod q,\ J'\subset J}
 \left|\sum_{\substack{j\in J'\\j=t\bmod q}}g(j)\right|
       \ll_M Y L^{-M}                                        \tag{6}
$$
for every fixed $M>0$, with $J'$ an interval. If $u(k)$ is 1-bounded and periodic with period at most $L^b$, then for any interval $K'\subset K$,
$$
 \sum_{n\in I}\left|\sum_{k\in K'}u(k)g(n+F(k))\right|
       \ll HX L^{-a}.                                        \tag{7}
$$

**Proof.** Write $\mathrm e(t)=\exp(2\pi it)$, $\|t\|$ for distance to the nearest integer, and $R=\lceil C H/P_0\rceil$ with $C$ large in terms of $F$. Define
$$
 T(\alpha)=\sum_{|r|\le R}\sum_{k,k+r\in K'}
      u(k+r)\overline{u(k)}\,
      \mathrm e\!\left(\alpha(F(k+r)-F(k))\right).
$$
For any fixed $N$ we can take $U$ large enough and then $B$ large enough that
$$
 |T(\alpha)|\ll RX L^{-N}
 \quad\text{unless}\quad
 \|\alpha-c/q\|\le L^U/H \text{ for some }q\le L^U.          \tag{8}
$$

Here are details of this elementary inverse estimate. If $\|r\beta\|\le\eta$ for at least $\rho M$ integers in $[1,M]$, where $\rho M$ is large and $\eta\le c_1\rho^2$ with small absolute $c_1$, two consecutive hits have a gap $j\le2/\rho$. Write $t=\|j\beta\|\le2\eta$. If $t>0$, counting integers with $\|rt\|\le j\eta$ gives
$\rho M\ll (Mt+1)(j\eta/t+1)$. Absorbing the terms $Mj\eta$, $Mt$ and 1 gives $t\ll\eta/(\rho^2 M)$, also true when $t=0$.

For any fixed degree $h\ge1$, a sum of $\mathrm e(P(k))$ over an interval of length at most $X$ of magnitude at least $XL^{-c}$ forces the leading coefficient $\xi$ of $P$ to satisfy $\|q\xi\|\le L^{O_{c,h}(1)}/X^h$ for some $1\le q\le L^{O_{c,h}(1)}$. The linear case is the geometric series. Squaring and grouping by positive differences gives $\gg X L^{-2c}$ differences with a degree $h-1$ sum of size $\gg XL^{-2c}$. Apply induction to the leading coefficient $hr\xi$, pigeonhole the denominator, and apply the preceding counting bound with $M=X$.

If (8) fails, the $r=0$ term is negligible and $\gg R L^{-N}$ positive differences give large inner sums. Expand the periodic coefficient in linear characters, costing at most its period. The preceding inverse estimate applied to each hit gives
$\|q r\alpha\|\le L^{O_{F,b,N}(1)}/P_0$ with $q\le L^{O_{F,b,N}(1)}$, incorporating $d$ times the leading coefficient of $F$. For $d=2$ also multiply through by the period to remove the extra linear frequency. Pigeonhole $q$ and apply the counting bound with $M=R$. The condition $\rho R\gg1$ is met by increasing $B$. Since $RP_0\asymp H$, this proves (8).

Dualize (7) using a sequence $\lambda$ on $I$ with $|\lambda|\le1$. Write $\widehat f(\alpha)=\sum_t f(t)\mathrm e(\alpha t)$. Choose $N>2a+b+10$, then $U$ in (8). For a fixed $E>U+N+10$ set $M_0=\lfloor H/L^E\rfloor$, and take the triangular probability kernel
$$
 \kappa(j)=(M_0-|j|)_+/M_0^2,\qquad
 \widehat\kappa(\alpha)=\left|M_0^{-1}\sum_{j=1}^{M_0}\mathrm e(j\alpha)\right|^2 .
$$
Let $\mathcal A$ consist of the distinct reduced fractions modulo 1 of denominator $\le L^U$ and split
$$
 \lambda_0=\lambda*\left(\kappa(j)\sum_{\xi\in\mathcal A}\mathrm e(-\xi j)\right),
 \qquad \lambda_1=\lambda-\lambda_0 .
$$
The multiplier of $\lambda_0$ is bounded by $1+o(1)$ uniformly. Outside the nearest fraction, each term is $O(L^{4U}/M_0^2)$ by separation. On the arcs in (8) the multiplier equals $1+O(L^{-N})$ by the formula for $\widehat\kappa$. Hence $\int|\widehat\lambda_1|^2\ll H$, and on those arcs the integral is $\ll H L^{-2N}$.

For $\lambda_1$ apply Cauchy–Schwarz to the sum in the output $j$. The squared norm of the coefficient of $g(j)$ is exactly
$$
 \sum_j\left|\sum_{k\in K'}u(k)\lambda_1(j-F(k))\right|^2
   =\int_0^1|\widehat\lambda_1(\alpha)|^2 T(\alpha)\,d\alpha
   \ll HRX L^{-N}.
$$
Indeed $\lambda_1$ is supported in an interval of length at most $3H$ and $F'\asymp P_0$ on the offset range, so the terms $|r|>R$ have zero integral. The first bound in (6) now suffices since $YHRX\ll H^2X^2$.

For $\lambda_0$, fix $n$ in the original support of $\lambda$ and a fraction $\xi$. Apart from a constant phase, the inner sum is
$$
 \sum_j g(j)\mathrm e(-\xi j)\sum_{k\in K'}u(k)\mathrm e(\xi F(k))\,
                         \kappa(j-n-F(k)).
$$
The periodic coefficient has period $\le L^{b+U}$. Replace it and the $k$ sum by its period mean times $\int_{K'}\kappa(j-n-F(t))\,dt$, using the real interval with the given integer endpoints. The error is $O(L^{b+U}/M_0)$ per $j$ by bounded variation and partial summation. Its total, summed over fractions and $n$, is $\ll H Y L^{v+b+3U}/M_0$, acceptable for $B>E+v+b+3U+a+5$. The integral as a function of $j$ has supremum and total variation $O(1/P_0)$. Indeed after $x=F(t)$ it is a convolution with the density $1/F'(F^{-1}(x))$ restricted to an interval, monotone there for large $X$. The triangular kernel has real integral 1. By (6) and partial summation the resulting sum per $n,\xi$ is $\ll_M L^U Y L^{-M}/P_0$. This proves (7). $\square$


## 3. A short Fourier expansion for the smaller prime tests

For $Q=L^D$ put
$$
 h_\ell(v)=\frac{1-\ell\,1_{\ell\mid v}}{\ell-1},
 \qquad h_q(v)=\prod_{\ell\mid q}h_\ell(v)\quad(q\ \text{squarefree}),
 \qquad R_Q(v)=\sum_{q\le Q}\mu^2(q)h_q(v).
$$
Thus $\prod_{\ell\le Q}(1+h_\ell(v))=\Lambda_Q(v)$ is the usual Cramér model, and $h_q(v)=\mu(q)c_q(v)/\varphi(q)$ for squarefree $q$, with $c_q$ the Ramanujan sum. Each $h_q$ has Fourier coefficient absolute sum 1. In particular $|R_Q|\le Q$.

We use $U^j(J')$ normalized by the integer Gowers norm of the interval indicator, extending by zero outside the interval. Throughout this section $V\asymp H$, and $J'$ starts at $V$ and has length $T$ with $V^{5/8+\epsilon/2}\le T\le V$. For every fixed $j\ge2$ and every $a>0$, by taking $D$ sufficiently large,
$$
 \|\theta-R_Q\|_{U^j(J')}\ll L^{-a}.                        \tag{9}
$$
The same holds replacing $R_Q$ by $\widetilde R_Q$, its real clipping to $[-L,L]$.

To prove (9), [Teräväinen, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2) with $w=Q$ bounds the norm of $\Lambda-\Lambda_Q^{\mathrm{Siegel}}$ by
$O(Q^{-2^{-j-2}}+\exp(-(\log V)^c))$. If an exceptional zero $\beta$ occurs with conductor at most $L^D$, Siegel's lower bound gives $1-\beta\gg_D L^{-1/2}$. Its correction is $O_D((\log Q)\exp(-c_D\sqrt L))$ pointwise. This step is ineffective. Replacing $\Lambda$ by $\theta$ costs a power saving by the number $O(\sqrt V\log V)$ of higher prime powers up to $2V$ and Hölder on the $2^j$ cube vertices.

For clarity we justify the truncation of $\Lambda_Q$ to $R_Q$. In all fixed cube moments involving $\Lambda_Q$ and $R_Q$ one may use the product measure of independent uniform residues of the cube variables $(x,h_1,\ldots,h_j)$ modulo each prime $\le Q$, with error $O_M(L^{-M})$ for every $M$. Here are the details.

1. In $\Lambda_Q$, replace the rough indicator by inclusion-exclusion through $b_0=\lfloor(\log L)^2\rfloor$ factors. Its pointwise error is bounded by $\binom{\omega_Q(v)}{b_0+1}$, where $\omega_Q(v)$ counts prime divisors $\le Q$. Its average on $J'$ is at most
$$
 \frac{(\sum_{\ell\le Q}1/\ell)^{b_0+1}}{(b_0+1)!}
       +Q^{b_0+1}/T.
$$
The same bound without the rounding error holds in product measure. Each vertex marginal of a uniform integer cube inside $J'$ is $\ll1/T$ per integer since the number of cubes is $\asymp_j T^{j+1}$. For products of several such indicators use the truncation **one term of the expanded product at a time**. Fix the vertices carrying $\Lambda_Q$ in that term, and apply Bonferroni directly to the single union of bad events $(\ell,\omega)$ that $\ell$ divides vertex $\omega$ there. The sum of $(b_0+1)$-fold intersections in product measure is bounded by the coefficient of $z^{b_0+1}$ in
$$
 \prod_{\ell\le Q}\left(1+\frac{(1+z)^{2^j}-1}{\ell}\right).
$$
Evaluating at $z=2$ bounds this by $2^{-b_0}(\log Q)^{O_j(1)}$. In the integer cube the same estimate has an extra $X^{-c'}$ rounding error as detailed next. The remaining factors $R_Q$ cost at most $Q^{2^j}$, and these losses are absorbed by $2^{-b_0}$. This use of a single union avoids multiplying several pointwise truncation errors.
2. Every term kept in inclusion-exclusion, including any $R_Q$ expansions, has period and total number of choices at most $(C_j Q)^{O_j(b_0+1)}=X^{o(1)}$. A bounded periodic test of period $q$ on integer cubes in $J'$ has average equal to its complete-period average up to $O_j(q/T)$. Tile the region of $(x,h)$ by boxes of side $q$. Its boundary lies on a fixed number of hyperplanes and the part in intersected boxes has $O_j(qT^j)$ lattice points for $q\le T$. This proves the transfer and also applies to the Bonferroni error. The same simpler argument works for ordinary interval averages of any fixed powers of $R_Q$.

Under product measure the difference $\Lambda_Q-R_Q$ is exactly the sum of $h_q$ over squarefree $q>Q$ composed of primes $\le Q$. Expand its cube. At a prime used by exactly one vertex the local expectation is zero. For a subset of at least two vertices, the local absolute expectation is $O_j(\ell^{-2})$ since two distinct vertex forms are independent modulo every prime, $\mathbb E|h_\ell|\le2/\ell$, and $|h_\ell|\le1$. Multiply by the square root of the modulus at one designated vertex. The sum of the absolute values of the resulting expectations is bounded by $\prod_\ell(1+O_j(\ell^{-3/2}))$. Removing that weight gives $O_j(Q^{-1/2})$ for the original moment. This proves (9) after taking the $2^j$-th root.

For each fixed even $r$ and any interval of length $\gg X^\delta$ for a fixed $\delta>0$,
$$
 \mathbb E |R_Q|^r\ll_{r,D,\delta}(\log Q)^{O_r(1)} .          \tag{10}
$$
Indeed expand the moment and use complete residues, now with $O_r(1/\ell)$ for every nonempty local subset. The product bound follows from Mertens. Thus the clipping difference has arbitrarily small logarithmic moments of each fixed order by using a higher moment in (10). Hölder on the cube proves the last assertion of (9).

## 4. Lowering the degree while keeping arbitrary row signs

Let $b(j)$ be any sequence bounded by $C L$ on $J$. For any $a>0$ take $D$ sufficiently large, then take $B$ sufficiently large. Uniformly in $|\lambda(n)|\le1$ and intervals $K'\subset K$, the following replacement costs $\ll HXL^{-a}$.
$$
 \sum_{n\in I}\sum_{k\in K'}\lambda(n)b(n+F(k))
       \prod_{i=1}^m\theta(n+G_i(k))
 \quad\longrightarrow\quad
 \sum_{n\in I}\sum_{k\in K'}\lambda(n)b(n+F(k))
       \prod_{i=1}^m R_Q(n+G_i(k)).                           \tag{11}
$$
With $m=0$ this is empty. First replace by $\widetilde R_Q$ and telescope, so one slot has $g=\theta-\widetilde R_Q$ and each other slot is bounded by $O(L)$. Write $f_i$ for these functions. In the output variable $j=n+F(k)$ put
$$
 A(j,k)=1_{K'}(k)\lambda(j-F(k))\prod_i f_i(j-F(k)+G_i(k)),
$$
extending $\lambda$ by zero. For $W=\lceil L^w\rceil$ with fixed $w$ large in terms of $a,m$, take $B>dw+2$. Replace $A(j,k)$ by the average of $A(j,k+t)$ for $1\le t\le W$ inside the unrestricted sum over $k$. The support of this average has $O(HX)$ pairs $(j,k)$ since $F(k+t)-F(k)=O(WP_0)$ and $WP_0\ll H$. Cauchy–Schwarz and expansion therefore bound the squared absolute value of the telescoping term, divided by $(HX)^2$, by
$$
 \ll L^2\left(\frac{L^{2m}}W+
       \frac1W\sum_{1\le r<W}\frac{|\sum_{j,k}A(j,k)\overline{A(j,k+r)}|}{HX}
       \right).                                               \tag{12}
$$
Write $D_r(k)=F(k+r)-F(k)$. On returning to the variable $n=j-F(k)$, each off-diagonal sum has the forms
$$
 n,\quad n-D_r(k),\quad n+G_i(k),\quad
 n-D_r(k)+G_i(k+r)\quad(1\le i\le m).                        \tag{13}
$$
Within each half every pairwise difference has degree at least $e$. Across halves the coefficient of $k^{d-1}$ in a difference is $\pm d\,\mathrm{lc}(F)r$ plus a fixed constant. Thus all but $O_{\mathcal P}(1)$ shifts have every difference of degree at least $e$. Bad shifts cost $O(L^{2m+2}/W)$ in (12).

For each remaining $r$, split $n$ into blocks of length $W^dP_0$, allowing a shorter final block. Extend all inputs by zero and restrict each to a common interval of length $N\asymp_{\mathcal P}W^dP_0$ around the block, with the first $\lambda$ restricted to the block itself. Choose $N$ sufficiently large that all arguments in (13) are included and $N\ge V(2X)^{d-1}$, where $V\asymp_{\mathcal P}W^d$ bounds all coefficients by the binomial theorem. This accommodates the constant term of $D_r$, which can have size $W^d$. The leading nonconstant coefficients of the differences below are still $O_{\mathcal P}(W)$. Since $B>dw+2$, the common interval is located at values $\asymp H$. Translate it to $[N]$. Write the $k$ interval as a difference of initial intervals of lengths $K_1\asymp X$. This keeps the polynomial coefficients small.

We use [Kravitz–Kuca–Leng, Theorem 1.6](https://arxiv.org/pdf/2407.08636v3#page=6) with ambient dimension 1 and degree $d-1$. If a block sum exceeds $NX L^{-a'}$ in magnitude for some fixed $a'$, divide each function by a sufficiently large constant times $L$. The hypothesis of their theorem holds with $\delta=L^{-O_{a',m}(1)}$, since $K_1\asymp X$ and $K_1\le(N/V)^{1/(d-1)}$. In particular the designated $g$ slot, restricted to the common interval and divided by $CL$, has a box moment at least $N L^{-c_2}$ for some fixed $c_2$. The directions are
$$
 E_i=b_i\cdot[-K_1^{e_i},K_1^{e_i}]\cap b_i\mathbb Z,\qquad
 e\le e_i\le d-1,\quad 1\le |b_i|\ll_{\mathcal P} W ,
$$
with a fixed number $j\ge2$ of directions counting repetitions. Each $b_i$ is a leading coefficient of a difference in (13). The loss $c_2$ is independent of $D$ because of clipping.

Here is the passage from these box moments to (9). For a 1-bounded $f$ supported on the common interval write the moment as
$$
 \sum_x\mathbb E_{h_i,h_i'\in E_i}
    \prod_{\omega\in\{0,1\}^j}\mathcal C^{|\omega|}
        f(x+\omega\cdot(h-h')),
$$
where $\mathcal C$ denotes conjugation. For a fixed large $u$ set $S=\lfloor X^e/L^u\rfloor$, $b_*=\prod_i|b_i|$, and $E=b_*\cdot[1,\lfloor S/b_*\rfloor]$. Convolving the uniform measure on each $E_i$ with the uniform measure on $E$ alters the moment by $O_j(NL^{-u})$. Indeed the added translation is a multiple of $b_i$ of size at most $S$, so the total variation cost is $O(S/X^e)$ per variable. The base vertex confines $x$ to the support. Replacing each such convolution by the uniform measure on $E$ can only increase the moment. For each coordinate with the other differences fixed, the relevant expression is the squared $\ell^2$ norm of an averaged translate of the product over the face with that coordinate zero. Extra averaging contracts this norm.

For the common short directions split $x$ into blocks of length $S$. On each block all vertices lie in a common enlarged interval $J'$ of length $(2j+3)S$. Restrict $f$ to $J'$ and impose the $x$ block and any support cutoffs by Fourier inversion. An interval indicator of length $\ll N$ has Fourier $L^1$ norm $O(\log(2N))$ on the circle by the geometric series. The Fourier transform of the difference measure of $E$ is nonnegative and has integral $1/|E|$. Each frequency in an increment can be placed on its unit vertex and the base vertex with opposing signs. Gowers–Cauchy–Schwarz and invariance under linear phases for $j\ge2$ thus bound the moment on a block by
$$
 \ll_j L^{O_j(1)}|E|^{-j}S^{j+1}
          \|g/(CL)\|_{U^j(J')}^{2^j}.
$$
All such intervals satisfy (9) by (1), since $u$ is fixed and $\log H\asymp L$. Taking $u>c_2+5$ and then $D$ sufficiently large, summation over $O(N/S)$ blocks contradicts the lower bound on the moment. Thus every good shift contributes $\ll HXL^{-a'}$ after summing the original $n$ blocks. Choose $a'>2a+5$ and $w>2a+2m+5$ in (12). Finally remove all clipping by Hölder and (10) on the $n$ intervals for each $k$, absorbing the factor $CL$ from $b$. This proves (11).


## 5. Evaluating the model

We give the calculation simultaneously for the prime count and for a labelled factor box. For the prime count set $b(j)=\theta(j)$, $\rho(v)=1$. For the factor count take a fixed $t\ge2$ and intervals $A_i\subset[\tau/2,1]$. Let $b(j)$ be $\log Y$ times the number of ordered representations $j=p_1\cdots p_t$ with $p_i$ prime and $\log p_i/\log Y\in A_i$. Put
$$
 \rho(v)=(\log Y)\sum_{p_1,\ldots,p_{t-1}}
 \frac{1_{\log(v/a)/\log Y\in A_t}}{a\log(v/a)},\qquad
 a=p_1\cdots p_{t-1},                                        \tag{14}
$$
where the first $t-1$ constraints hold and terms with indicator zero are omitted. Both choices satisfy $|b|\ll L$ and $\|\rho\|_\infty+\mathrm{Var}_J(\rho)\ll1$, the latter by Mertens and the bound $O(1/a)$ on the variation of each summand. The analogous single-factor choice $b=(\log Y)1_{\mathbb P}$ has $\rho(v)=\log Y/\log v$.

For every fixed $U$ and every $M$, on intervals $J'\subset J$ and classes $c\bmod q$, $q\le L^U$, one has
$$
 \sum_{j\in J',\ j=c\bmod q}b(j)
   =\frac{1_{(c,q)=1}}{\varphi(q)}\int_{J'}\rho(v)\,dv
         +O_{M,U}(Y L^{-M}).                                 \tag{15}
$$
This is Siegel–Walfisz. In (14) fix $a$ and use the theorem on the final prime, of scale $\asymp Y/a\gg Y^{\tau/2}$ on contributing intervals. Every other factor is a unit. The per-tuple error is $O_M(Y/(aL^M))$ by increasing the logarithmic saving, and $\sum1/a\ll1$. The same progression bound for primes follows from the [Bombieri–Vinogradov bound in Heath-Brown's lectures, p. 19](https://arxiv.org/pdf/math/0209360#page=19).

For $Q'=L^{D'}$ with $D'\ge\max(U,D)$, (15) also holds for $\rho(j)R_{Q'}(j)$. Indeed the reduced Fourier expansion shows that the mean of $h_r(c+qz)$ over $z$ is zero unless $r\mid q$. The surviving sum is $\prod_{\ell\mid q}(1+h_\ell(c))=q\,1_{(c,q)=1}/\varphi(q)$. The rounding errors from the periods and partial summation cost $L^{O(D'+U)}$. Consequently
$$
 g(j)=1_J(j)\big(b(j)-\rho(j)R_{Q'}(j)\big)
$$
satisfies (6), with squared norm $\ll YL^3$ by (10), independent of the size of the fixed exponent $D'$ in the exponent of $L$. Its supremum is $O(L^{D'+1})$.

Apply (11) first. Then expand the $m$ lower factors $R_Q$ in reduced characters, of total coefficient absolute sum at most $Q^m$ and with $k$ periods at most $Q^m$. The $n$ characters can be absorbed into arbitrary row signs. Apply Lemma 3 to $g$ with $a=A+mD+3$, $b$ there larger than $3+mD$. This determines $U$ **before** choosing $D'$. Now fix $D'$ as above and lastly increase $B$. We have replaced the full count by
$$
 \sum_{k\in K'}\rho(n+F(k))R_{Q'}(n+F(k))\prod_i R_Q(n+G_i(k))
$$
at a total absolute cost $O(HXL^{-A})$ in the row average before normalization. When $m=0$ the same proof starts directly at Lemma 3.

For fixed $n$, expand the Ramanujan sums. All products have individual $k$ periods at most $Q'Q^m$ and there are at most that many choices. Partial summation using the variation of $\rho$ gives the last display as
$$
 M(n)\sum_{k\in K'}\rho(n+F(k))+O\big((Q'Q^m)^2\big),
$$
where $M(n)$ is the sum of the complete $k$ means for each choice of squarefree moduli. We prove
$$
 \mathbb E_{n\in I}|M(n)-C_Q(n)|^2\ll Q^{-1/2}+o(L^{-2A}).      \tag{16}
$$
For a nonempty subset $S$ of the $s$ slots, the local coefficient is
$$
 a_{\ell,S}(n)=\mathbb E_{k\bmod\ell}\prod_{i\in S}h_\ell(n+P_i(k)),
 \qquad \mathcal P=(P_1,\ldots,P_s).
$$
It is $O_{\mathcal P}(1/\ell)$ uniformly in $n$, by the root count for one slot and $|h_\ell|\le1$, enlarging the constant for finitely many primes. Its complete $n$ mean vanishes for $|S|=1$. For $|S|\ge2$ its complete mean is $O_{\mathcal P}(1/\ell^2)$. Indeed use two distinct slots. Except for $O_{\mathcal P}(1)$ values of $k$ they have distinct zeros in $n$, and the mean absolute product is $O(1/\ell^2)$ there. At a coincidence it is $O(1/\ell)$. The claim uses that all pairwise differences of polynomials are nonzero.

The expansion of $C_Q$ permits any local subset at each prime $\ell\le Q$, whereas $M$ bounds the product of primes in each slot by its own cutoff $Q$ or $Q'$. Any term of the symmetric difference therefore has some slot modulus $>Q$. To justify complete-residue calculations for $C_Q$, first discard terms with more than $b_0$ active primes. The uniform absolute tail is bounded by the exponential-series tail with argument $O_{\mathcal P}(\sum_{\ell\le Q}1/\ell)$, hence $O_M(L^{-M})$ for every fixed $M$. The remaining terms and the expansion of $M$ together have $X^{o(1)}$ choices and periods $X^{o(1)}$, so the squared mean can be computed over complete residues with a power-saving error. Terms in $M$ have at most $O_{s,D'}(\log L)<b_0$ active primes for large $X$.

In the square, a prime active on both sides costs $O_{\mathcal P}(\ell^{-2})$ by the uniform bound. A prime active on one side costs the same by the complete mean. Multiply by the square root of a designated oversized modulus in the first copy and sum over its $s$ possible positions. The sum of absolute expectations after weighting is bounded by $s\prod_\ell(1+O_{\mathcal P}(\ell^{-3/2}))$. Removing the weight proves (16).

For the same reason $\mathbb E_{n\in I} C_Q(n)\ll1$. Over prime rows we also truncate the product of the active primes. In the complete unit-residue measure, the mean of each $a_{\ell,S}$ is $O_{\mathcal P}(\ell^{-2})$, by deleting $n=0$ and using its uniform bound. For a fixed exponent $T_0$, retain terms with product of active primes $\le L^{T_0}$. The discarded terms have squared mean $\ll L^{-T_0/2}+o(L^{-M})$ over all integers by the weighted argument in (16), with the product of active primes as the oversized modulus. Restricting to prime rows costs $O(L)$ by nonnegativity. Take $T_0>4$ and apply Siegel–Walfisz to the retained terms. Absolute convergence in unit-residue mean then gives a bounded prime-row mean. For $m=0$ the local mean over prime rows is exactly $1+(\#\{k:F(k)=0\bmod\ell\}-1)/(\ell-1)^2$. This follows by summing first over the $\ell-1$ unit classes of $n$. It proves (4) by the prime number theorem, also when a local factor vanishes.

Combining the estimates, for any prescribed $A$ and sufficiently large $D,B$,
$$
 \frac1{HX}\sum_{n\in I}\left|
 \sum_{k\in K'} b(n+F(k))\prod_i\theta(n+G_i(k))
    - C_Q(n)\sum_{k\in K'}\rho(n+F(k))\right|\ll L^{-A}.        \tag{17}
$$
For $b=\theta$ this proves Theorem 1.

To obtain (5), in (14) use the convergence of reciprocal-prime measures to $du/u$ on fixed exponent intervals away from zero. Uniformly for $v\in J$, $\log(v/a)/\log Y=1-\log a/\log Y+O(1/L)$. Thus $\rho(v)$ tends uniformly to the integral of $1/\prod_i u_i$ over the labelled simplex box. The hyperplanes defining a last-coordinate boundary have measure zero for $t\ge2$. For a single prime keep the full atom. The constants and cutoff exponents in the preceding proof can be chosen independently of the box endpoints for a fixed positive lower size bound.

Repeated prime factors $\ell\ge Y^{\tau/2}$ can be discarded here. In $J$ there are $O(Y^{1-\tau/2}+Y^{1/2})$ integers divisible by such a square, by summing over $\ell\le\sqrt{C_FY}$. Each output occurs for at most $O(H/P_0+1)$ offsets by spacing, and all weights cost a fixed power of $L$. This saves a power even on restricting to prime rows. Divide ordered counts by $t!$, partition into fixed boxes, then refine. Replacing sizes relative to $\log Y$ by sizes relative to $\log v$ and imposing the exact cutoff costs only vanishing boundary mass. Positivity of the actual unweighted box counts and the bounded mean of $C_Q$ justify all approximations, first for nonnegative tests and then by linearity. Taking $A>3$ in (17) absorbs the prime-row restriction. This proves Theorem 2.

## 6. Scope and comparison with earlier results

The first averaging step in (12) is what allows the absolute value to be taken on the original rows. With $j=n+F(k)$ fixed, a shift of $k$ by $r$ changes $n$ by a polynomial of degree $d-1$. This puts the smaller prime tests within the range of the box norm estimate. The top output then needs a separate Fourier argument. Its final arithmetic input is exactly (15).

* [Foo and Zhao, main theorem](https://arxiv.org/pdf/1110.1142#page=1) treat $k^3+n$ with a squarefree shift and an average starting at $X^3/(\log X)^A$. [Balestrieri and Rome, Theorem 1.2](https://arxiv.org/pdf/2005.11835v3#page=2) treat prime degrees and shifts starting at $X^d/(\log X)^A$, with an arithmetic progression condition on the parameter. Those results include full singular-series information. The present finite-product formulation reaches shorter shift averages for general fixed polynomials.
* [Matthiesen, Teräväinen and Wang, Theorem 1.3 and correction on p. 4](https://arxiv.org/pdf/2405.12190v3#page=4) take the base at the top polynomial scale and impose degree conditions for individual rows. Their quantitative Gowers strategy motivates (11). At $H\asymp X^{d-1}L^B$ the available ambient length after differencing is much shorter than $X^d$.
* [Grimmelt, Merikoski, Pandey and Pascadi, Theorems 1.1–1.2](https://arxiv.org/pdf/2610.41356v1#page=2) break the spacing barrier for shifted squares. Their estimates are not used here. Neither their stated square results nor this argument furnish the analogous general cubic theorem at or below spacing. These comparisons do not establish priority.

When $H\asymp X^{d-1}$ the number of possible offsets contributing to a given top output in the dyadic box is bounded. In (12) taking $W$ to infinity then incurs a support loss of order $W$, cancelling the gain on the diagonal. In (8) the $r=0$ term itself has the full scale. In fact a bound such as (11) uniformly for **arbitrary** $b$ can fail if the intervals $I+F(k)$ are disjoint. A bounded $b$ may then encode the sign separately at each input pair. Extending the claim to that regime needs additional information about the top arithmetic sequence. The argument supplies neither pointwise primality on each fixed row nor a generalization to $n+k,n+k^3$ at $k\asymp n$.

The accompanying [finite checks](higher_checks.py) test 153 small-modulus averages, 417 local multiplier identities, nine degree-lowering expansions with complex signs and three Fourier autocorrelation identities with the offset difference truncated. These verify the algebra in examples. They cannot certify asymptotic estimates or the external theorems.
