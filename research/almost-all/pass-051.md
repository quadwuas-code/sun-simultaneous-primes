# A051: A line restriction for the signed Gram problem and actual triple savings

Continue [A050](pass-050.md): fixed squarefree $m>0$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, same smooth windows and prescribed legal cell. These are proposed internal deductions.

## A1: Remove resonant centers and thin correlations

Use the exact [A050](pass-050.md) Gram reduction for the proposed $.3275$ level, including the full short Fourier coefficients $f_{j,q}(a)$ of [A048](pass-048.md), modulus weights allowed. Keep $X^{.3266}\le J\le X^{.3275}$, $X^{1/3}\ll Y\ll X^{1/2}$, $YV\asymp X$, $D=\sqrt V$, $T=X^{.01}$, $R=D/J$, $\rho=J^3T^2/X$. Only $g=(q,q')<X^{.003}$ remains.

When $Y\le X^{.364}$ flag a center $(j,q,a)$ if for **any** $g\mid q$, $g<X^{.003}$, the congruence
\[
                 w\cdot a=0\bmod q/g
\]
has a primal lattice solution $0<|w|\le X^{.015}$. Otherwise flag none. We obtain:

* The total short energy at flagged centers is $O(X^{-.067}Y)$. All Gram edges incident to them save a power even absolutely. This includes all A050 small-gcd rows with dual count $u\ge2$.
* On the remaining centers, for **each row independently** take any straight strip of width $X^{-.008}$ in the scaled coordinates $(q'/J)(D x_{\rm rad},D x_{\rm tan}/T)$ of the difference $x=a/q-a'/q'$ lifted locally. All edges in the selected strips together save a power absolutely. No symmetry in these selections is needed.

### Restrict the Fourier energy to a rational line

Fix $j,q,g,w$ as above. Let $h$ be the product of primes of $q/g$ other than $3$ at which $w$ is nonzero modulo $p$ in lattice coordinates. Since the product of the omitted divisors of $w$ divides a nonzero coordinate,
$h\gg J X^{-.018}\ge X^{.308}$ for large $X$, with constant slack in the exponent. On $p\mid h$ the allowed primitive frequencies are nonzero multiples $\lambda$ of a fixed covector. CRT rescaling does not change that set.

Work in the local reciprocal bases of [A024](pass-024.md). For each short multiplier $\beta$ that is a unit, changing variables from $\gamma$ to $\beta\gamma$ sends this covector to
\[
 (c_1,c_2)=(L_1(\beta),L_2(\beta))/N\beta
\]
in the real and $\sqrt{-m}$ coordinates, by multiplication by $\bar\beta/N\beta$ in the local algebra. Both $L_i$ are nonzero linear forms, possibly dependent: each is obtained by applying a fixed nonzero covector after conjugation and multiplication by a fixed unit. A nonunit gives the zero kernel.

Write $F_\beta(\lambda)$ for this local normalized coefficient, with negative sign in the Fourier transform. On $k=-mr^2$ the phase is $\lambda(mc_1r^2-c_2r)$. Removing excluded points and the unit correction costs $O(p^{-2})$ by A048. For $c_1=0$ the linear sum vanishes. Otherwise completion of the square gives
\[
 F_\beta(\lambda)=p^{-3/2}\epsilon_p
 \left(\frac{m\lambda c_1}{p}\right)
 e_p\left(-\frac{\lambda c_2^2}{4mc_1}\right)+O(p^{-2})
\]
with $|\epsilon_p|=1$. Thus for unit $\beta,\beta'$ the sum of $F_\beta(\lambda)\overline{F_{\beta'}(\lambda)}$ over $\lambda\ne0$ is
\[
 \ll p^{-5/2}+p^{-2}1_{H_p(\beta')=0},\qquad
 H_p(b)=L_2(b)^2 L_1(\beta) N\beta - L_2(\beta)^2 L_1(b) Nb .
\]
Indeed the two Legendre factors lose their $\lambda$ dependence in the product, and the leading phase sum is $-1$ off equality. If either leading term is absent just use the first bound. With fixed unit $\beta$, the polynomial $H_p$ has nonzero leading homogeneous form of degree three when $L_2(\beta)\ne0$, degree two otherwise. In the latter case $L_1(\beta)\ne0$ by invertibility.

For $d\mid h$, count the $\beta'$ satisfying $H_p(\beta')=0$ for every $p\mid d$. Choose an integral direction $(1,t)$ avoiding zeros of each leading form. Each prime forbids at most three residues of $t$, and $p\ge5$. Inclusion-exclusion up to $K$ gives $K\prod_{p\mid d}(1-\nu_p/p)+O(4^{\omega(d)})$ admissible choices, where $\nu_p\le3$, so $t=X^{o(1)}$ suffices. There are $O(X^{o(1)}\sqrt Y)$ parallel lattice lines meeting the short annulus; on each, at most $3^{\omega(d)}$ residue classes of the line parameter modulo $d$ are allowed, in length $O(\sqrt Y)$. This bounds the count by $X^{o(1)}(Y/d+\sqrt Y)$, also valid for $d=1$.

Open the short square, summing the frequencies **before** taking absolute values on the $\beta,\beta'$ pairs. At each prime outside $h$ enlarge the frequency set to all primitive vectors before opening, costing $O(p^{-1})$ in the local correlation by A048's pointwise transform bound. CRT and expansion of the displayed product give
\[
 \begin{split}
 \sum_{a:\ w\cdot a=0\bmod q/g}|f_{j,q}(a)|^2
 &\ll X^{O(\epsilon)}J^{-1}h^{-3/2}(Y/T)
           \sum_{d\mid h}\sqrt d\,(Y/d+\sqrt Y)\\
 &\ll X^{O(\epsilon)}J^{-1}(Y/T)
              (Y/h^{3/2}+\sqrt Y/h).
 \end{split}
\]
The parentheses cost $O(X^{-.098})$. Sum over $O(X^{.030})$ vectors, the divisors $g$, $O(J)$ moduli and $O(T)$ wedges, taking $\epsilon$ sufficiently small, to obtain the flagged energy claim.

### Gram cost in units $YX/T^2$

By A050 the maximum absolute row or column sum of the Gram kernel divided by $X/T^2$ is $\ll X^{o(1)}\rho(1+R)\ll X^{.0093}$, since $R\ll X^{1/3-.3266}$. Cauchy (or the row-column norm bound) therefore disposes of all edges incident to flagged centers, using A048's total energy $X^{O(\epsilon)}Y$.

For a remaining row, apply [A047 (3)](pass-047.md)'s bandlimited count in $a',q'/g$ for each $g\mid q$, enclosing the intersection with the chosen strip by a rotated rectangle of widths $O(1), O(X^{-.008})$ in the scaled coordinates. The $q'/J$ factor makes the box in $q'a/q-a'$ independent of $q'$; translations therefore contribute only harmless phases. Poisson now costs
\[
 \ll (J^3T/(Vg))X^{-.008}
\]
because the dual vectors must satisfy $w\cdot a=0\bmod q/g$ and $|w|\ll RX^{.008}\ll X^{.01474}$. Only zero survives: the center is unflagged, or $Y>X^{.364}$ and then $RX^{.008}\ll X^{-.0006}$. The full box gives the same count without $X^{-.008}$. Multiplying by A050's $O(V/T)$ kernel bound and summing over $g\mid q$, the normalized maximum row and column bounds are $\ll X^{o(1)}\rho X^{-.008}$ and $\ll X^{o(1)}\rho$ respectively. Their geometric mean saves since $\rho\ll X^{.0025}$. This proves the second claim; unstructured off-diagonal correlations remain open.

## A2: Subtract a genuine disjoint population from the triple majorant

Keep A050's $z=.061$, $y=.210$, $\theta=.32665$, $\delta=.2399$, $U$, $S_z$ (all rough $\Theta(Q)$ mass), $T_y$ (squarefree triples with least exponent above $y$) and $A_3$ (weighted squarefree triples). Let $B$ be the genuine $\Theta(Q)$ mass on rough squarefree $P$ with two least prime-factor exponents $z\le a<b$ satisfying $a+3b<\theta$. Then $b<.089<y$, so this is disjoint from the positive triple mask. On the actual offsets,
\[
             2 A_3\le S_z+T_y-B.
\]

Use [A033](pass-033.md)'s two distinct prime tags of exponents $a,b$ with residual level $\theta-a-b$ and sift the cofactor below exponent $b$. Each point is counted at most once since these are its two least factors. Use the right endpoint of the $b$ bin for the sifting threshold, omitting the tags from the cofactor sieve and removing repeated slots as in A031/A033. Take fixed bins inside the strict region, then refine. The parameter $s=(\theta-a-b)/b$ lies between $2$ and $3.36$, so the lower linear sieve gives
\[
 \liminf B/U\ge\iint_{\substack{z\le a<b\\a+3b<\theta}}
       \frac{2\log((\theta-a-2b)/b)}{ab(\theta-a-b)}\,da\,db
       >.184674 .
\]
Here is the lower replay: take the smallest logarithm ratio, apply $\log x\ge2(x-1)/(x+1)$ there, and bound the positive denominator above by separate endpoint maxima.

~~~python
N,S,t,z = 20000,10**12,6533,1220
A = 0
for i in range(z,(t-z)//3):
    for j in range(i+1,(t-z)//3):
        e = t-i-j-2
        h = e-2*(j+1)
        if h > 0:
            A += 4*N*h*S//(e*(i+1)*(j+1)*(t-i-j))
assert A == 184674942625
~~~

Consequently A050's actual upper bound improves from $6.029$ to
\[
 \limsup A_3/U\le 4.6053+.34136/.2399-.184674/2 <5.936.
\]
This remains far above the sufficient comparison. It is not a measurement of the enrichment.

**Mutual checks.** A2 checked the projected Gauss phases, local polynomial roots, CRT costs and row/column exponents. A1 checked the disjointness, tag multiplicity, linear-sieve range and independently reproduced the integer and final inequality. Both approve these internal deductions.

**Milestone 50/100 (+0).** No new level, two-factor or simultaneous-prime theorem. These estimates are only on the fixed-kernel family. Neither controls [A011](pass-011.md)'s actual deficient set or implies any overlap with the high-half routes.
