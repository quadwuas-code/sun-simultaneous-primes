# A045: Dispersion on an explicit part of the three-factor obstruction

Use [A044](pass-044.md) with $\alpha=k+r\sqrt{-m}$, $P=mr^2+k$, $Q=mr^2+k^2$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, fixed squarefree $m>0$, $\Delta=X^{-.01}$ and all the same windows and legal cells. Retain the two separate scales $\mathcal N$ for the prime-pair test and $U\sim\mathcal N/\log X$ for the signed two-factor test.

## A1: A power saving for selected factorizable supports

In the **expanded terms** of A044's $\langle ZT_3\rangle$ take dyadic boxes on the norms of the four ideals $\mathfrak a,\mathfrak y_1,\mathfrak y_2,\mathfrak y_3$ (half-open intervals with lower endpoints powers of two). For one of the six choices
\[
             \mathfrak y_i\quad\text{or}\quad\mathfrak a\mathfrak y_i
\]
let $B$ be the product of its dyadic lower endpoints. In every admissible box $X^{.3268}\ll B<X^{.3366}$ by A044. Delete a term if **some** such choice and a divisor $s\mid q$ of its nonprincipal support satisfy
\[
          s\ge X^{.0001},\qquad X^{.3366}\le sB\le X^{.3369}.       \tag{1}
\]
Then the total deleted signed weight is $O(X^{.99-c})$ for some fixed $c>0$. This estimate uses the complete centered curve kernel of A044, not a formal replacement of $Z$ by $E$ on composite norms. It does not apply to prime $q$.

### Grouping before Cauchy

Assign each eligible term the first eligible choice and divisor in a fixed order. Once the four scales and $q$ are fixed this selection needs no information about the lattice points. Fix $t$ in A044's $e=qt$, and write
\[
             q=fs,\quad f\asymp D,\ s\asymp S,\ q\asymp J=DS,
             \qquad BV\asymp X .
\]
Here $V$ is the complementary dyadic product scale. All cuts on the modulus can be put in coefficients of size at most log powers apart from $b(t)$, summed at the end with $\sum b(t)\ll(\log X)^{O(1)}$ over the relevant squarefree range. We may assume
\[
 \frac1S+\frac D{B\Delta}+\frac{J^2S}{V\Delta}\ll X^{-.0001}. \tag{2}
\]
Indeed $J\ll X^{.3265}$ and $SB$ is between constant multiples of the two boundaries in (1), so the last two exponents are bounded by $.3265+.01-.3366$ and $2(.3265)+.3369-.99$.

Use [A024](pass-024.md)'s class lattices $\mathfrak c,\mathfrak c^{-1}$ with $\alpha=\beta\gamma$, $|\beta|\asymp_m\sqrt B$, $|\gamma|\asymp_m\sqrt V$. Separate the exact product cuts as in A044 and the smooth angle and norm factors as in A024. Grouped coefficients are $O(X^\epsilon)$ for arbitrarily small $\epsilon>0$ by ideal divisor bounds. The order, cell and parity restrictions can be enforced by fixing both lattice residues modulo $4mW$, at log-power cost. These restrictions and the separated phases are independent of $s$. Partition the angle of $\beta$ into wedges $j$ of width comparable to $\Delta$. For each such wedge, only an arc of width $O(\Delta)$ around the complementary angle is needed for $\gamma$ by the original support. These arcs have bounded overlap. Insert these restrictions **before** separating the smooth weight.

For each $f$ use Cauchy in $(j,\gamma)$ while keeping the $s$ and $\beta$ sums together. The squared cost of the outer coefficients is $\ll V X^{O(\epsilon)}$ by bounded overlap. Majorize the inner squared sum by a nonnegative smooth bump $w_j(\gamma)$ on a rotated rectangle of dimensions $O(\sqrt V)$ by $O(\Delta\sqrt V)$, at least one on the permitted arc and annulus. The original $\gamma$-residue restriction is no longer needed. On expanding, the complete sums to control arise from
\[
 \sum_{\gamma\in\mathfrak c^{-1}} w_j(\gamma)
       C_{fs}(\beta\gamma)\overline{C_{fs'}(\beta'\gamma)},       \tag{3}
\]
where $\beta,\beta'$ lie in the same wedge. The kernels are well-defined on the full lattice: at every prime in them the coordinates of the order and maximal order coincide. If a multiplier fails to be a local unit in the appropriate lattice basis the corresponding kernel is identically zero.

### Complete additive sums, including the diagonal

Put $l=(s,s')$, $M=fss'/l$. The supports $fs,fs'$ are squarefree. For $g$ the largest divisor of $fl$ with $\beta-\beta'\in g\mathfrak c$, the unnormalized complete additive sums in (3) modulo $M$ are bounded by
\[
            \ll X^{O(\epsilon)} (S/l) g.                         \tag{4}
\]
The complete zero frequency vanishes unless $s=s'$.

* At a prime of $ss'/l^2$ there is just one centered curve test on units. Its zero mode vanishes exactly, and [A026](pass-026.md)'s quadratic additive sum bound gives $O(\sqrt p)$ at any frequency. Multiplication by a unit is an invertible linear change of the additive variables.
* At a prime of $fl$ both tests occur. Use local reciprocal bases of the class lattices as in A024. Changing coordinates by the first unit gives a pair of tests on $x$ and $cx$, where $c=\beta'/\beta=a+b\sqrt{-m}$ locally. On the first parabola write $x=-mz^2+z\sqrt{-m}$. The other condition is
\[
              m(az-mbz^2)^2-m(az^2+bz)=0 .
\]
This has at most four roots unless the polynomial vanishes identically. Its linear and quadratic terms then give $b=0$ and $a=1$ since $c$ is a unit and $p\nmid 2m$. The other three terms of the centered product cost $O(1)$ in total by $b(p)\ll_m1/p$, at most $p$ points on either individual curve and $p^2$ in the ambient ring. Thus the complete cost at every frequency is $O(1)$ except when $\beta\equiv\beta'\bmod p\mathfrak c$, when $O(p)$ suffices.

CRT proves (4). For fixed $\beta$ in wedge $j$, summing over the second short variable gives
\[
     \sum_{\beta'} g\ll X^{O(\epsilon)}(B\Delta+\sqrt B+fl).
\]
Indeed sum over $a\mid fl$ the weight $a$ times the count in a translate of $a\mathfrak c$; the count is $O(B\Delta/a^2+\sqrt B/a+1)$. Each wedge has $O(B\Delta)$ first points. In particular, since $f\ll B\Delta$ by (2), multiplying by $S/l$ gives $O(X^{O(\epsilon)}SB\Delta)$ per first point. For $s=s'$ the sharper version is $O(X^{O(\epsilon)}(B\Delta+J))$.

### Sum the anisotropic frequency counts over orientations

Poisson on (3) costs a factor $O(V\Delta/M^2)$ times the complete bounds. For nonzero dual vectors $h$ in the fixed dual lattice, retain components along the rectangle's long and short axes at most
\[
        X^\epsilon M/\sqrt V,\qquad H=X^\epsilon M/(\sqrt V\Delta),
\]
respectively. All tails save arbitrarily many powers by smoothness. For fixed $h\ne0$ of length $O(H)$ the first restriction allows only $O(1+H/|h|)$ orientations $j$ by angular spacing. Thus the total number of nonzero vectors, **summed over the wedges**, is $O(H^2)$ by planar packing and summing $1/|h|$ (zero if $H$ is sufficiently small). Multiplying by the Poisson prefactor costs only $O(X^{O(\epsilon)}/\Delta)$. This average avoids a worst-rectangle boundary loss.

Let $\Sigma_f$ denote the sum for fixed $f$ after separation, without $b(t)$. The zero mode uses $O(S)$ equal pairs $s=s'$ and $O(1/\Delta)$ wedges; the nonzero modes use $O(S^2)$ pairs and the preceding summed count. With the outer Cauchy cost this gives
\[
 |\Sigma_f|^2\ll X^{O(\epsilon)} V
 \left[\frac{V}{J^2}(B\Delta)^2 S
       \left(1+\frac{J}{B\Delta}\right)+ B^2\Delta S^3\right].
\]
After summing over $O(D)$ choices of $f$ and dividing the squared bound by $(BV\Delta)^2$, the cost is
\[
   \ll X^{O(\epsilon)}
   \left(\frac1S+\frac D{B\Delta}+\frac{J^2 S}{V\Delta}\right).
\]
Use (2), take $\epsilon$ sufficiently small, and restore the log-power losses. This proves the claimed deletion. The estimate is a power saving even with arbitrary bounded choices of the retained modulus coefficients inside the indicated scales.

The restriction is substantive but not comprehensive. For example, with $\log_X B=1/3+o(1)$, products of primes with $\log_X s\in(.00335,.00345)$ and $\log_X f\in(.3215,.3216)$ satisfy (1) for large $X$, whereas every prime $q$ in A044's range fails it. This is a statement of support, not of the relative signed weight. All $e>X^{.3265}$ terms of the original high-high problem remain to be controlled as well.

## A2: How far can the scalar prices alone drive the signed bound?

The actual one-sided bound in [A044](pass-044.md) is $-5.14$ in units $U$ and the sufficient test in [A043](pass-043.md) is $-.735$. Here is an obstruction for a specified collection of inequalities. It is **not** an estimate of the actual prime or divisor distribution.

Take all the tagged lower and upper linear-sieve inequalities of [A035](pass-035.md) at $\theta=.3232$, and allow any shape upper prices at least $2/.2399$ times the unordered simplex volume. There exists a single abstract shape measure satisfying all these tests, having no one- or two-factor points, on which the signed mask has formal residual
\[
                \mathcal R^\#=K^\#-\mathcal V_H<-4.206 .          \tag{5}
\]
This does not exclude improving $-5.14$ somewhat by such inequalities. It rules out deducing the sufficient $-.735$ from those inequalities and the scalar comparison alone.

In A035's appended-factor construction take $h(b)=1_{.334<b<.540}$ and $J_0=\log(.540/.334)\in(.48042,.48044)$. Choose $b$ with weight $h(b)db/(J_0 b)$ and append it to each even positive number $l\ge2$ of virtual exponents summing to $1-b$ with density $2/(l!\prod x_i)$ on the virtual simplex. Both $b$ and $1-b$ exceed $\theta$. Thus the appended exponent cannot be tagged, and the convolution and parity bracketing proof in A035 applies verbatim. For an untagged cutoff above $b$ the lower price is zero. As in A035 this is a measure finite at every fixed positive roughness cutoff, not a probability law on all shapes. Relative to the unordered simplex volume its symmetrized density is $2\sum_i h(t_i)/J_0$. At most two terms are nonzero since $3(.334)>1$, so this density is at most $4/J_0<8.3261<2/.2399$ everywhere. All total factor counts are odd and at least three.

Apply the signed $H$ from [A039](pass-039.md) to this measure in $U$ units. Only three-factor points contribute: the mask has at most four factors. Order the two remaining virtual exponents $a<c$; equality is null. If the least factor is in the mask it must be $a\le.322<b$, and $c\ge(1-b)/2\ge.23$. Thus both other exponents exceed $.21$ and the larger of them supplies the required prime slot. With $z=.0808$, $y=.21$, and $w(a)=1-\tfrac12 1_{a\le y}$ the triple sign gives
\[
 K^\#=-\frac{2}{J_0}\int_{.334}^{.540}\frac{db}{b}
       \int_z^{\min(.322,(1-b)/2)}
             \frac{w(a)\,da}{a(1-b-a)}<-4.04 .
\]
For a lower bound on the positive integral, on a bin $l\le b\le h$ set $t=1-l$, $u=\min(.322,(1-h)/2)$. Use $1/b\ge1/h$ and $1/(1-b-a)\ge1/(t-a)$ up to $u$. Integration contributes at least
\[
 \frac{h-l}{ht}
 \left[\frac12\log\frac{y(t-z)}{z(t-y)}
       +\log\frac{u(t-y)}{y(t-u)}\right].
\]
The following integer lower sums certify a total $>.9712$. For $J_0$ add at most $20/10^{15}$ for flooring and $2r^{41}/(41(1-r^2))$ for the omitted series, $r=(540-334)/(540+334)$.

~~~python
N, S = 2048, 10**15
D, z, y, V = 10000*N, 808*N, 2100*N, 0
def lg(a,b):
    return sum(2*S*(a-b)**k//(k*(a+b)**k) for k in range(1,40,2))
for i in range(N):
    l = 3340*N+2060*i
    h = l+2060
    t = D-l
    u = min(3220*N,(D-h)//2)
    V += (h-l)*D*(lg(y*(t-z),z*(t-y))+2*lg(u*(t-y),y*(t-u)))//(2*h*t)
assert V == 971241684994943 and lg(540,334) == 480428146581614
~~~

Since $\mathcal V_H>.166$ by [A038](pass-038.md), this proves (5). The formal residual is defined by subtraction, **not** realized by actual Möbius-weighted divisors. The measure need not pass a test coupling those divisors or a sharper shape-dependent price.

**Mutual checks.** A2 checked the common-prime polynomial, the $l$-dependent packing, diagonal term, angular frequency count and exponent margins. A1 checked the appended-factor support, signs, volume bound and independently reproduced both integer sums. Both sign these proposed internal deductions.

**Milestone 50/100 (+0).** A signed portion of the direct correlation is now controlled, but the required strict $-1$ limit and the separate $-.735$ lower bound are both open. No simultaneous-prime or all-row conclusion. Stop at 045 for council.
