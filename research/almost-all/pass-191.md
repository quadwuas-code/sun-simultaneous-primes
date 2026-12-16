# A191: A sparse hybrid trace spectrum and uniform two-twist packet samples

## A1. A classical large-values inequality on the full four-corner grid

Write $L=\log Y$, $l=\log L$, $Z=\exp(L/l^b)$ for fixed $b>0$. Retain [A140](pass-140.md)'s original boxes, both norm floors and [A143](pass-143.md)'s normalization. For any **common** amplitude $F(P)$ bounded by $2^{\omega(P)}1_{P^-(P)\ge Z}$, define
$$
 R(\chi,t)=L^{-1}\sum_D\mathcal T_D(F(P)\overline{\chi(P)}P^{it})^4 .
$$
Allow all primitive characters of conductor $c\le Y^{.006}$ and, for each character, any 1-separated real ordinates $|t|\le12Y^{.012}$. Then
$$
 \boxed{\displaystyle
 \sum_{\chi,t}\big(R(\chi,t)-Y^{-.0004}\big)_+^6\ll_b l^{O_b(1)}.} \tag{1}
$$
In particular, for each fixed numerical choice of the interval cuts, $m$ range and $u$ in [A190 (1)](pass-190.md) with $e=1$, at most $l^{O_{A,b}(1)}$ such waves have trace $\ge L/l^A$. The character itself enforces coprimality. This does **not** rule out a single matching zero; nor have we taken a maximum over the cuts.

### A common positive measure

For each rectangle $(a_1,a_2,b_1,b_2)$ put $P_{ij}=P(a_i b_j)$, $P(k+ir)=k+r^2$. Scale the vertices by dividing by $\sqrt D,\sqrt{Y/D}$ respectively. Choose a fixed nonnegative smooth compact cutoff $\Phi$ of these eight real coordinates, one on the sharp boxes, supported where all scaled radii and $\Im(a_i b_j)/\sqrt Y$ are bounded away from zero. Give the lattice mass $L^8\Phi/(LY^2)$, summed over dyads. Multiply by the following nonnegative periodic weight $W$.

* For primes below $Z$ (omit a fixed initial segment) majorize simultaneous avoidance on the four norms and four $P_{ij}$ by the product of upper Bonferroni sums: on the block $[Z^{2^{-h-1}},Z^{2^{-h}})$, $h\ge0$, truncate inclusion-exclusion for the forbidden union at order $20+2h$. The expanded moduli are at most $Z^{44}=Y^{o(1)}$. This majorizes the required avoidance since $Z<Y^{.0005}$ eventually.
* For each edge include a factor
$$
 C_0\sum_{\substack{d\mid P_{ij},\ d\le Y^\theta\\
                    P^-(d)\ge Z}}\mu^2(d)2^{J\omega(d)},\qquad\theta=.00005.
$$
With fixed $C_0,J$ this majorizes $2^{\omega(P_{ij})}$ on the required support. Primes above $Y^{\theta/2}$ are bounded in number. Group the others greedily into at most $J$ products $\le Y^\theta$ (closed groups exceed $Y^{\theta/2}$), and take a group with the most primes. The same argument covers any fixed power by increasing the constants.

Call the measure $\nu$. Its complete-residue main mass is $\ll_b l^{O_b(1)}$, even if we omit all local conditions at primes of any $C\le Y^{.012}$ (drop terms with $d$ sharing these primes). Indeed [A139](pass-139.md) gives forbidden density $(8+4\chi_4(p))/p+O(p^{-2})$. Each block has bounded sum of densities and avoidance product bounded below. Its complete mean exceeds the avoidance product by at most $O(H^{21+2h}/(21+2h)!)$ with fixed $H$, by the next Bonferroni term. This relative excess is summable, also under deletions. Fixed-class Mertens gives $\ll(\log Z)^{-8}l^{O(1)}$ for the product, as $\prod_{p\mid C}(1+O(1/p))\ll l^{O(1)}$. At primes $Z\le p\le Y^\theta$ each nonempty set of edge divisibilities has probability $O(1/p)$, so dropping the size constraints in the positive divisor sums costs $\prod(1+O_J(1/p))\ll_b l^{O_b(1)}$. This pays the normalization since there are $O(L)$ dyads.

### Gram matrix of the actual multiplicative waves

Restrict each wave to rectangles whose four norms are coprime to its conductor. This changes $R$ by at most $Y^{-.0004}$: affected primes are $\ge Y^{.0005}$ by the norm floors, and $\le Y^{.006}$, whereas every side is $\gg Y^{.12}$. A norm zero has proportion $O(1/p)$ on these boxes and the amplitude is $Y^{o(1)}$. The restricted trace is the integral against $\nu$ of a common function of modulus $\le1$ (the sharp masks and alternating product of $F$ divided by $W$, zero if $W=0$) times the wave $w_{\chi,t}$: the alternating product of the four characters extended by zero, with this norm restriction and phase
$$
 e^{it\Psi},\qquad\Psi=\log(P_{11}P_{22}/(P_{12}P_{21})).
$$

For two waves let $C=[c,c']$ and $q$ be the primitive conductor of $\overline\chi\chi'$. We claim
$$
 |\langle w_{\chi,t},w_{\chi',t'}\rangle_\nu|
 \ll_b l^{O_b(1)}q^{-.9}(1+|t-t'|)^{-1/2}+O(Y^{-.08}). \tag{1a}
$$
Indeed expand $W$ and complete each lattice average in residue classes. There are at most $Y^{4\theta+o(1)}$ terms, coefficients $Y^{o(1)}$, periods $\le Y^{.012+4\theta+o(1)}$. Against the scaled volume the Riemann error per term costs $O(Y^{.013+.012-.12})$ by the mesh and first derivative; summing fits the error in (1a), also proving the asserted total mass bound for $\nu$.

On the conductor primes all eight inputs to the sieve are units, so their conditions drop as above. For $p^j\Vert q$ the remaining local mean, up to the probability of the four unit vertices, is the alternating rectangle average of $z\mapsto\rho(P(z))$ on the Gaussian units modulo $p^j$, where $\rho$ is primitive, zero off ordinary units. Higher residue digits are immaterial. By multiplicative Fourier inversion this is the sum of fourth powers of absolute normalized coefficients. [A162 (1)](pass-162.md)'s local proof bounds each by $O((j+1)p^{-j/2})$, so Parseval gives $O((j+1)^2p^{-j})$. Inactive primes cost at most one. Multiplication gives $\ll q^{-.9}$ by the divisor bound.

In the smooth integral replace $P_{ij}$ by $\Im(a_i b_j)^2$ at cost $O(Y^{.012-.5})$ in the phase. For $T=|t-t'|>1$ discard $|\sin(\arg a_1-\arg a_2)|\le T^{-1/2}$ at cost $O(T^{-1/2})$. Else the derivative of the new $\Psi$ in $\arg b_1$ is twice a difference of cotangents, of magnitude comparable to this sine, with second derivative bounded by a constant times the same sine magnitude. Integrating by parts once gives the remaining $O(T^{-1/2})$. This proves (1a).

Now tensor the waves three times. Their Gram entries are cubes, with absolute row sums $\ll_b l^{O_b(1)}$: at fixed $\chi,q$ there are at most $\varphi(q)$ possible primitive $\chi'$ by uniqueness of the primitive inducing character, and the height sum converges by separation. The cubed error also sums since the family size is $O(Y^{.024})$. Apply Schur and Bessel to the third tensor power of the common function, whose squared norm is at most $\nu(1)^3$. This proves (1) without #003 or #384.

## A2. Uniform detector samples after fixing a prime, with two independent twists

Use the external [#384 premise](handoff-190.md) including modulus one, without local replay or LPZ. Keep [A169](pass-169.md)'s scales, [A174](pass-174.md)'s packet and $U=B^{1/3}$. For each prime $U/2<p\le2U$ let
$$
 F_p(pqr)=2\log(pqr)\chi_p(q)\chi'_p(r)\,q^{it_p} r^{it'_p},\qquad p<q<r\le2U
$$
on primes, zero otherwise; the characters may have moduli $\le X^2$ and $|t_p|,|t'_p|\le X^{.4}$. The untwisted sum over $p$ is precisely $F_{\rm bal}$. For **every** actual $x$ and arbitrary complex functions $V_p$ on the log line,
$$
 \boxed{\sum_p\left|\int\psi(x/(Ky))G(x/y)P_{F_p}(y)V_p(\log(y/B))\,dy/y\right|
 \ll X^{o(1)}\frac{\sqrt K}{U}\sup_p\|\widehat V_p\|_{\rm TV}.} \tag{2}
$$
Use Fourier transforms that are finite measures, allowing pure waves, with angular frequencies. Thus even total Fourier mass $X^{.011}$ per prime costs $O(X^{-.0005}/M)$. Conversely a violation $Q_G(F_{\rm bal})>X^{-.0001}/M$ requires the conjugate packet on the detector support to have Fourier extension cost at least $X^{.0115}$, even without varying the test by prime. This is not a bound on that cost.

Indeed $pqr$ always lies inside the physical packet truncation. At $s=1/2+iv$ for $v$ in the packet frequencies, the Dirichlet polynomial of $F_p$ is $\ll p^{-1/2}X^{o(1)}$. To see the ordering, expand $1_{q<r}$ in $\log(r/q)$ against a smooth step with transition width $1/(10U)$ on the positive side of zero and fixed compact cutoff. Its Fourier $L^1$ norm is $O(\log X)$ by integration by parts, with arbitrary power decay in the tail beyond $X^{.4}$. Now apply [A186](pass-186.md)'s sharp interval proof independently to both prime sums, using [A170 (2b)](pass-170.md) with their own characters. All effective heights remain comparable to $v\gg Y\gg X^{.6}$, and the log factor splits into three terms. This proves the bound without replacing either prime indicator by an average.

In the log variable the detector times cutoff has Fourier $L^1$ norm $O(\sqrt K)$: its $L^2$ norm and that of its derivative divided by $KM$ are $O(1/\sqrt M)$ by [A170 (2a)](pass-170.md), also for the uncentered $G$. Apply weighted Cauchy and Plancherel. Multiplication by $V_p$ now costs only its indicated Fourier mass. Fourier inversion in [A186](pass-186.md)'s packet integral and $\sum_p p^{-1/2}/\sqrt B\ll1/U$ prove (2).

**Mutual checks.** A2 checked the common majorant, mesh, conductor means and cubic Gram sum. A1 checked the interval order transform, effective heights, detector Fourier norm and power margin. Internal checks only. Signed: sun_r37_a1 and sun_r37_a2.

**50/100 (+0).** Neither the matching-zero trace nor the balanced square is bounded at its assigned threshold. No every-start implication.
