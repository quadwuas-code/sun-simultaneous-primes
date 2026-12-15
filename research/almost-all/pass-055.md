# A055: Genuine linear primes with four-factor norms, and more actual modes removed

Use [A054](pass-054.md)'s fixed squarefree $m>0$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$, same smooth windows and prescribed legal cell. These are internal proposed deductions.

**New forward population.** In the notation of [A031](pass-031.md), $U\sim F_m I_X/(L N_{PQ}(W))$, we obtain
\[
 \liminf \frac1U\left\langle \Theta(P)
       1_{Q\ {\rm squarefree},\ P^-(Q)\ge X^{.117},\ \Omega(Q)\le4}
                         \right\rangle>.03574 .
\]
A2 found the switch and the surviving numerical margin. A1 establishes the switched ideal distribution below, and separately improves the reverse signed Gram reduction. These are different samples.

## A1: Switch a tuple of norm factors back onto the linear value

Set $z=.117$, $\sigma=.1169$. For $5\le j\le8$ construct a nonnegative majorant $D_j(\alpha)$ for the indicator that $Q=N\alpha$ is squarefree with exactly $j$ rational prime factors all $\ge X^z$, $\alpha=k+r\sqrt{-m}$. Work in [A022](pass-022.md)'s maximal order. Count ordered factorizations
\[
       (\alpha)=\mathfrak p_1\cdots \mathfrak p_{j-1}\mathfrak p,\qquad
       \mathfrak a=\mathfrak p_1\cdots\mathfrak p_{j-1},\qquad
       N\mathfrak a\le 3X^{1-z}.
\]
All slots are prime ideals of rational prime norm, the first $j-1$ have norms $\ge X^z$. Weight by
\[
          \frac{\log N\mathfrak p}{j!\log(X/N\mathfrak a)} .
\]
For the target shape all $j!$ orders occur, each weight at least $1/j!$ since $Q>X$. For any term $N\mathfrak p\ge X^z/3>X^\sigma$ eventually. The relaxed cutoff avoids needing a sharp last-prime boundary. The majorant is bounded by a constant, since the number of slots is bounded and the logarithms are comparable.

For [A049](pass-049.md)'s unordered simplex volumes $V_j(1)$ with minimum exponent $z$, we claim
\[
 \begin{split}
  \langle D_j\rangle&=(V_j(1)+o(1))T_c/L,\\
  \sum_{e\le X^{2\sigma}}^{*} B^{\omega(e)}
   \left|\langle D_j 1_{e\mid P}\rangle-b_c(e)\langle D_j\rangle\right|
   &\ll_{B,N} I_X L^{-N} \qquad (B\ge1,\ N>0\ {\rm fixed}).
 \end{split}                                                     \tag{1}
\]
The star restricts to squarefree $e$ whose prime factors are below $X^\sigma$. In particular every relevant norm slot is **automatically a unit** at the primes tested. No suppression of principal factors at nonunits is required.

### Small moduli: use the convolution theorem, not a principal-prime estimate

For any fixed log-power range we have equidistribution over reduced element classes in the full order to arbitrary log precision. Apply [Coleman–Swallow, Theorem 4(a), (2.1)–(2.2)](https://eprints.maths.manchester.ac.uk/298/1/BomVin.pdf#page=5) to the ideal convolution with
\[
 h(\mathfrak a)=
 \frac{\#\{\text{ordered first }j-1\text{ slots as above with product }\mathfrak a\}}
      {j!\log(X/N\mathfrak a)}
\]
inside the cutoff, zero outside. This has a uniform harmonic square bound by elementary ideal counting. Replacing the last rational-prime log weight by the ideal von Mangoldt weight here costs $O(X^{1-z/2+o(1)})$ in total: for last norms $\ge X^z/3$ which are higher rational powers, sum $O(X/p^a)$ over $a\ge2$ and $p^a\ge X^z/3$, allowing divisor and log losses. Equivalently dyadically there are $O(M^{1/2+o(1)})$ such last ideals of norm $\asymp M$. The error is negligible even after log costs.

Take the upper scale $3X$, sector parameter $y=X^{-.01}L^{-C}$, smoothing parameter $\Delta=L^{-D}$ with fixed large $C,D$, and cell half-width $y$. In the theorem's notation the bounds on modulus norm and convolution length permit respectively $X^{.48-o(1)}$ and $X^{.976-o(1)}$, while $y^2 X\gg X^{9/14}\Delta^{-2}L^{O(1)}$. We need only polylogarithmic modulus norm and length $3X^{.883}$. Tile as in [A023](pass-023.md) using $O(X^{.01}L^{2C})$ cells. Smooth weight variation costs $O(L^{-C+O(1)})$ per point; the smoothing strips have total lattice count $O(X^{.99}\Delta + X^{.51}L^{O(C)})$ by area and boundary, with the same permissible log losses. The convolution is bounded on this annulus (each possible last prime power has norm $\gg X^z$, so there are boundedly many, with bounded weights). Choose $C,D$ then the theorem's log saving sufficiently large. This proves the assertion. Restricting to the suborder and cell uses the same lifts as A031.

### Main term: fixed ray, then small-modulus equidistribution

First ignore the cell. Use the finitely many permitted residues $\beta$ of the suborder modulo $4\mathcal O$ with odd norm as in A022. For each first product $\mathfrak a$ the last ideal is required in ray class $[(\beta)][\mathfrak a]^{-1}$. This gives exactly one generator of the product congruent to $\beta$ since the unit exponent is one. Its angle is the angle of the last ideal under the angular Hecke character, up to a fixed rotation depending on $\beta,\mathfrak a$. By [Coleman's fixed-ray estimate as stated by Khale et al., p. 1](https://arxiv.org/pdf/2008.09677#page=1), the prime log-weighted count in this class has the same sector density as A022, with the norm variable scaled by $1/N\mathfrak a$. At scale $Z=X/N\mathfrak a\ge X^{.117}/3$ both a relative radial length and an angular width $X^{-.01}L^{-C}$ exceed $Z^{-5/24+\epsilon}$ for small fixed $\epsilon$. Thus the estimate is uniform over the rotations and scales here. The smooth window comparison can use inner and outer step functions with this mesh, whose integrals differ by $o(I_X)$ even for the logarithmically shortened windows. Summing cells gives relative $o(1)$; only relative precision is needed for the main term.

Hence relative to the true norm-prime log mass divided by $L$, the factor is
\[
 (1+o(1))\frac1{j!}\sum_{\mathfrak p_1,\ldots,\mathfrak p_{j-1}}
 \frac{1}{N\mathfrak a}\frac{L}{\log(X/N\mathfrak a)}
 \longrightarrow V_j(1).
\]
Indeed the reciprocal norm measure on rational-prime-norm ideals tends to $du/u$ for $u=\log_X N\mathfrak p_i$ in fixed intervals away from zero, by the prime ideal theorem (or split-prime PNT). The last exponent $1-\sum u_i$ is bounded below by $z-o(1)$, so the relaxed boundary has the same limiting integral. Small-modulus equidistribution gives the factor $1/N_Q(W)$ for the prescribed cell as in A031, proving the first part of (1).

### Larger supports

Expand the centered divisibility condition on the units as in [A024](pass-024.md), using the auxiliary modulus of A031. Terms at primes dividing $2mW$ vanish. All norm factors are above the sieve primes, so the principal components can be dropped after extracting their means. The coefficient per character of nonprincipal support $q$ costs $L^{O_B(1)}q^{-1.499}$ after summing the omitted components, exactly as in A024. For $q\le L^D$ apply the convolution estimate above with arbitrarily large log savings. For $q>L^D$ keep the actual prime ideals in the slots.

Every norm slot is at most $X^{1-4z+o(1)}=X^{.532+o(1)}$. On dyadic boxes split the slots into two balanced groups of scales $\gg X^{1/3}$, $\ll X^{2/3}$, by taking one slot if it reaches $X^{1/3}$ or accumulating to the first crossing otherwise. The sharp product cutoff on $N\mathfrak a$ and its smooth reciprocal logarithm separate at log cost by [A044](pass-044.md)'s half-integer smoothing in log coordinates. The tuple coefficients have bounded multiplicity up to fixed log powers. Apply A024 (3)–(4) with the same linked sectors, class-lattice bases and the auxiliary log costs of A031. The five nonconstant exponents there are strictly negative even at $.32>2\sigma=.2338$; the constant term saves arbitrary logs by taking $D$ sufficiently large. This proves (1).

## A2: Pay the five-through-eight-factor debit

Set $\delta=.2399$. By [A047](pass-047.md)'s genuine $\Theta(P)$ distribution applied to $Q$ and A054's dimension-one product for $g_*$, the lower sieve gives
\[
 \liminf\langle\Theta(P)1_{P^-(Q)\ge X^z}\rangle/U
          \ge 2l(\delta/z)/\delta>.409919
\]
with [A050](pass-050.md)'s $l$. Indeed the initial mass is $\sim I_X/(W\varphi(W))$, and the product outside $W$ is $\sim e^{-\gamma} F_m\prod_{p\mid W}(1-g_*(p))^{-1}/(zL)$, with $N_{PQ}(W)=W\varphi(W)\prod_{p\mid W}(1-g_*(p))$. Repeated prime factors $\ge X^z$ of $Q$ cost $O(X^{1-z+o(1)})$ by counting multiples of prime squares and the norm representation bound. Nine factors are impossible.

Apply the upper Selberg sieve on $P$ to each $D_j$ with radius $X^\sigma$. Its divisor products lie in (1). In the unrestricted normalizer the local weights are $b(p)/(1-b(p))$. The sum through radius $Z$ on squarefree integers is asymptotic to $(c_m/F_m)\log Z$, since [A023](pass-023.md) gives
$\prod(1-b(p))/(1-1/p)=F_m/c_m$
and $b(p)=1/p+O(p^{-2})$ outside finitely many primes. Equivalently factor the Dirichlet series by $\zeta(1+s)$ with absolutely summable remaining coefficients at $s=0$. Omitting primes of $W$ reduces the lower bound by at most the factor $\prod_{p\mid W}(1-b(p))$ in [A032](pass-032.md)'s divisor argument. Use radius just below the cutoff if necessary. As $\Theta(P)\le L+O(1)$, $T_c\sim c_m I_X/N_Q(W)$ and $N_{PQ}(W)=N_Q(W)\prod_{p\mid W}(1-b(p))$, we get
\[
             \limsup\langle\Theta(P)D_j\rangle/U\le V_j(1)/\sigma .
\]
The [A052](pass-052.md) outward grid replay with only these substitutions
~~~python
# N=20000, S=10**12 as there, t and z are grid indices
t,z = 4798,2340
# recompute M,R using the same delay arrays
# in bound(hi) use range(2,9) and accumulate if r>=5
assert (M,R,bound(False),bound(True)) == (
    409919499691,8336807002918,43629119626,43740910537)
~~~
gives $\sum_{j=5}^8 V_j(1)<.043741$. The resulting margin is
\[
                    .409919-.043741/.1169>.03574.
\]
Both values now have least factor $\ge X^{.117}$, so the row cap, second moment and extraction of [A033](pass-033.md) apply unchanged. In particular in the full windows a positive fraction of rows have $\gg_m X^{.49}/L^2$ such offsets; the individual legal-cell and fixed-grid versions of [A033](pass-033.md) and [A035](pass-035.md) hold with this new success condition.

## A1: On the separate reverse problem, delete $X^{.361}$ actual modes

In A054's full restricted Gram test improve $K\le X^{.3249}$ to $K\le X^{.361}$ arbitrary modes per sector $j$ and denominator $q$. Keep $H=\sqrt Y$, $A=Y/T$, and use $S_d$ as in A054 **with the additional requirement that the short multiplier $\beta$ be a unit at $d$**. This is legitimate since the original short kernel requires units at $q$. Only unit spatial arguments $n\bmod q$ matter. Choose a sufficiently large fixed $C$ exceeding the coordinate diameter constant of the short annulus. For $d\le CH$ the contribution $(d/q)S_d$ is $O(Y/J)$ as before.

### A third moment over moduli

For a fixed sector, writing $n$ only over the at most $K$ chosen modes per $q$, we get
\[
 \sum_{q\asymp J,n}|F_{j,q}(n)|^3
 \ll X^{O(\epsilon)}
       \big(A^3+JA^2H^{2/3}+JKA+JK(Y/J)^3\big).               \tag{2}
\]
By the divisor bound it suffices to sum $(d/q)^3 S_d^3$ over $q,n,d\mid q$ with $d>CH$, besides the last term. The triples with a repeated short lattice point cost the third term, by $S_d^2\ll X^{o(1)}A$ from A054.

Fix three distinct short points $\beta_i$. In integral coordinates on the long lattice write $k_i,r_i$ for the two linear coordinates of $\beta_i v$ in a variable long vector $v$. Clear the fixed factor 2 if needed for the maximal order; the same scalar is used throughout. Introduce binary cubics
\[
                 E_{1i}=k_1r_i^2-k_i r_1^2,\qquad i=2,3.
\]
At every prime dividing a contributing $d$ the two cubics have the common projective root of $n$ since the three products are on the parabola and $n$ is a unit. Thus $d$ divides the integer resultant, of size at most $X^{O(1)}$ when nonzero. Any two $\beta_i$ proportional over the rationals cannot contribute: locally the two unit multiples must be equal since a unit point of the parabola has nonzero $r$ and its only nonzero scalar multiple on the parabola is itself. Therefore $d$ would divide their difference, impossible by size.

At a prime of $d$ where not all three short residues coincide, two distinct short units suffice to allow at most four choices of $n$ by [A045](pass-045.md)'s intersection calculation. Otherwise the cost is at most $p$. Put $e$ equal to the gcd of $d$ with all coordinates of both differences $\beta_2-\beta_1,\beta_3-\beta_1$. CRT bounds the number of possible $n\bmod d$ by $X^{o(1)}e$. At fixed $d$ the $(q/d)^2$ lifts and $O(J/d)$ choices of $q$ are absorbed by $(d/q)^3$. For nonzero resultant there are $X^{o(1)}$ candidate $d$ per triple. Majorizing $e$ by summing over common coordinate divisors, the total contribution is at most
\[
       X^{o(1)}A\sum_{e\ll H} e(A/e^2+H/e+1)^2
             \ll X^{o(1)}A^3 .
\]

For zero resultant charge $O(J)$ candidate divisors. Fix $\beta_1,\beta_2$. The nonzero cubic $E_{12}$ has at most three complex projective roots. In fact $k_1,r_1$ are independent forms and $r_1,r_2$ are not proportional; evaluating at $r_1=0$ proves nonvanishing, and $k_1,k_2$ are likewise not proportional. Thus both $k_1,r_1$ are nonzero at a root. An isotropic root (zero norm) would restrict the products $\beta_i v$ to one split line over $\mathbb C$, so the equation forces equality of their nonzero coordinates. This is impossible for distinct points because multiplication by the nonzero field element $\beta_2-\beta_1$ is invertible, even after complexification.

For each remaining root $v$, $E_{13}(v)=0$ is a genuine irreducible parabola in $\beta_3$ by the invertible change to $(k_3,r_3)$. If not proportional to its complex conjugate it has at most four real points by intersection with the conjugate. Otherwise it is a real parabola. In the class $\beta_3\equiv\beta_1\bmod e$ there are at most $O(1+(H/e)^{2/3})$ points: translate and rescale to a unit lattice, split the arc in a disk of radius $O(H/e)$ into boundedly many coordinate-monotone pieces, each of length $O(H/e)$. Consecutive chord directions on each piece are distinct by strict convexity. For $s$ such chords the sum of lengths is $\gg s^{3/2}$ by counting the distinct nonzero lattice vectors in a disk. Hence the zero-resultant debit is at most
\[
 X^{o(1)}JA\sum_{e\ll H}e(A/e^2+H/e+1)(1+(H/e)^{2/3})
       \ll X^{o(1)}JA^2 H^{2/3},
\]
since $T\ll H^{2/3}$. This proves (2).

### Normalize the sparse part

For $Y\le X^{.374}$ use Hölder and A054's restricted operator bound: the sparse Gram value in units $YX/T^2$ costs, up to arbitrarily small powers,
\[
    \frac{\rho(JK)^{1/3}}{J^2 A}
    \big(A^3+JA^2H^{2/3}+JKA+JK(Y/J)^3\big)^{2/3}.
\]
Indeed the squared Fourier projection cost per sector is $O(J^{-2})$ times the selected physical second moment. Write $y=\log_X Y$, $a=y-.01$, $b=\log_X J$, $k_0=.361$. The four exponents are
\[
 4b/3-.98+a+k_0/3,\quad
 2b-.98+a/3+2y/9+k_0/3,\quad
 2b-.98+k_0-a/3,\quad k_0+y-.97 .
\]
All are negative, the second at most $-.000222$.

For $Y>X^{.374}$, complete the count $S_d$ for $d>CH$ after dropping the unit condition on $\beta$ and majorizing by a nonnegative bandlimited bump on the short rectangle. We have $S_d\ll X^{o(1)}(A/d+\sqrt d)$. Indeed the zero frequency costs $O(A/d)$. Nonzero dual frequencies $h$ lie in a rotated rectangle of sides $O(d/H),O(dT/H)$. A complete parabola sum with unit multiplier $n$ is $\ll\sqrt{d(h_1,h_2,d)}$ by the quadratic Gauss estimate at each prime. Frequencies divisible by $e\mid d$, excluding zero, number $O((d/e)^2/A+dT/(eH))$ by lattice packing; if any exist the second term absorbs the constant. Sum with weight $\sqrt{de}$ and Poisson prefactor $A/d^2$ to obtain $O(X^{o(1)}\sqrt d)$. Therefore $F_{j,q}(n)\ll X^{O(\epsilon)}(\sqrt J+Y/J)$. The sparse cost now is
\[
 \ll X^{O(\epsilon)}\frac{\rho K}{A}(1+Y^2/J^3),
\]
with exponents at most $-.0005$ and $-.109$ before losses. Take $\epsilon$ sufficiently small. As in A054, positivity of the restricted Gram form makes the residual power-saving test equivalent after these mode deletions. The residual is **not** estimated here.

**Mutual checks.** A2 checked the convolution theorem parameters, fixed-ray normalization, sharp cuts, resultant degeneracies, completion, and exponents. A1 independently reproduced the four sieve and volume integers and checked the switched normalizer, row extraction, and margin. Both approve these proposed deductions.

**Milestone 50/100 (+0).** The new forward result concerns a positive fraction of the fixed-kernel rows. It does not control [A011](pass-011.md)'s actual deficient set. No common successful offset with the reverse sieve or high-half routes, two-prime conclusion, or all-input theorem is inferred. Stop at 055 for council.
