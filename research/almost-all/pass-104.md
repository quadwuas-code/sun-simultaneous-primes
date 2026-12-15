# A104: Force nearby collisions and compare disjoint composite bands

## A1. A signed bound from collisions at logarithm-squared distances

Work on the **same** [A100](pass-100.md) square box. Write $v=v(.066)$, $p=p(.066)$ as in [A101](pass-101.md). Set $w=L^{4000}$ and use [A070](pass-070.md)'s joint row factor $\sigma_w(r)$. Divide each allowed row into consecutive blocks, beginning at its first offset, of length
$$
                       H_r=\left\lfloor10 L^2/\sigma_w(r)\right\rfloor
$$
and one possible shorter block. Use the following **unweighted** centers:
* $P$ prime; $Q$ squarefree with least prime factor $\ge Y^{.066}$ and order two to five;
* retain [A103 (1)](pass-103.md)'s isolation for $\beta=1$ and all nonzero shifts in a two-dimensional square of radius $\lfloor L^{.4}\rfloor$.

Count ordered distinct centers $k,k+h$ in the **same** block with all four values $P,Q,P_{0,h},Q_{0,h}$ pairwise coprime. Discard also any list of $o(\sqrt Y L^2)$ row-shift pairs $(r,h)$, even chosen after examining the outcomes. For example one may omit all $|h|\le L^2/\log L$. Denote the resulting count times $L^2/(10\mathcal N)$ by $C$. We obtain
$$
 \boxed{\begin{aligned}
 C&\ge p^2-p/10-o(1),\qquad C\ll 1,\\
 \mathcal N^{-1}\Re\int_{\mathfrak D} SZ
 &\ge v-\frac{.1+\sqrt{.01+4C}}{2}-o(1).
 \end{aligned}}                                                  \tag{1}
$$
This yields the **open** sufficient condition $\limsup(C-v^2)\le1.487$ for $\liminf T(.066,5)>-.15$, hence $\liminf x>.01314$. Under $x\to0$, necessarily $\liminf(C-v^2)>1.6848$. Indeed [A101](pass-101.md)'s replay gives $v>7.40036$, and for $b=.15,.163142$, the difference $(v+b)^2-(v+b)/10-v^2$ exceeds $1.4875,1.6848$, respectively. We do not assume a Poisson model, or claim the constant in $C\ll1$ is small enough. These are collisions of **prime-linear, composite-norm** offsets, not prime pairs.

### Use the actual row factors before taking a second moment

Uniformly $1\ll\sigma_w(r)\ll(\log L)^2$. For the lower bound the local root count at odd primes is at most $2+\chi_{-4}(q)$: at inert primes even when $q\mid r$ the two roots coincide at zero. At 2 there is one forbidden residue. Use the fixed-character Mertens product as in [A070](pass-070.md). For the upper just drop the numerators. Hence $H_r\ll L^2$ and $H_r\to\infty$ uniformly. By A070 (3a)'s normalization the total number of blocks is
$$
                (1+o(1))\mathcal N/(10L^2).
$$
Rounding and last blocks cost only $O(\sqrt Y)$ extra blocks besides the uniform relative floor error. The total number of centers is $(p+o(1))\mathcal N/L^2$ by [A103](pass-103.md) and $\log P,\log Q=L+O(1)$, since $p=O(1)$ by [A095](pass-095.md). Apply Cauchy to the block counts and subtract the diagonal **exactly** to get the first lower bound before the additional deletions.

Distinct linear primes are larger than every factor of the two composite norms for large $Y$. If $q$ divides both norms it exceeds $|h|$, hence divides $2k+h$ and $4r^2+h^2$. There are $O(1)$ possible such primes per $(r,h)$ since $q\ge Y^{.066}$. Each permits only $O(\sqrt Y/Y^{.066}+1)$ centers. Summing over all rows and shifts costs $o(\mathcal N/L^2)$.

### Uniform integrability in the physical row and shift

At nonzero $|h|\le C_0 L^2$ for a fixed large $C_0$, the number of center pairs per $(r,h)$, even before imposing a block boundary, is
$$
 \ll \sqrt Y L^{-4}\kappa(r,h)+Y^{.06},\qquad
 \kappa=\prod_{q\mid B(r,h)}(1+c/q)
$$
with an absolute $c>0$, the product over primes, and
$$
 B=r h (r^2+1)((r^2-h)^2+r^2)((r^2+h)^2+r^2)(h^2+4r^2).
$$
Indeed apply A103's Selberg proof with the four polynomials, all sifted through $Y^{.0001}$. At primes above 11 not dividing $B$ the number of forbidden residues is $4+2\chi_{-4}(q)$. The extra factors at discarded primes are bounded by the displayed product, and the normalization now uses $6(.0001)L+O(1)$ in the log budget. This proves the upper.

Moreover $\sum_{r,h}\kappa(r,h)^2\ll\sqrt Y L^2$ on this range. First extract the factors at primes dividing $2h$. At all other primes $B/h$ is a polynomial in $r$ of bounded degree with leading coefficient 4. In the remaining product expand the square as a sum over squarefree $d\mid B/h$ of terms $\le c_1^{\omega(d)}/d$. By CRT the number of rows for each $d$ is $\ll c_2^{\omega(d)}(\sqrt Y/d+1)$. Thus the main series converges and the rounding is log-power sized, using $d\le Y^{O(1)}$ and Mertens. The extracted product has bounded average over $h$ by the same expansion and the elementary count of multiples. This gives the second moment.

Cauchy now makes the contribution from any allowed deletion list $o(\mathcal N/L^2)$; summing the full upper gives $C\ll1$. This proves the first line of (1). Solve its quadratic inequality for $p$ and use $T=v-p+o(1)$ and [A100](pass-100.md) for the second. The subtraction $p/10$ cannot simply be dropped at this block length.

## A2. A 99-to-100 comparison of two disjoint, unpriced groups

There is a simpler gate for the **same** [A100 (4)](pass-100.md) $K_8$ target. Keep its fixed legal $.499$ cell, smooth offset bump and ordinary mean with division by $J_r$ inside. Among its squarefree **two-composite** offsets first insist that $P^-(Q)\ge X^{.045}$. Compare just these **disjoint unit counts**, with no order cut:
$$
 \begin{array}{ll}
 A:&P^-(P)\ge X^{.080},\\
 B:&X^{.04125}\le P^-(P)<X^{.0739}.
 \end{array}
$$
Ignore the middle strip. Neither an order parity nor a tag multiplicity is in the observation. Then
$$
 \boxed{\begin{array}{ll}
 \liminf A/B>.98289&\text{unconditionally},\\
 \liminf A/B\ge .990&\Longrightarrow\quad\liminf x>.02413
                     \quad\text{and}\quad\liminf K_8>214.82062,\\
 \liminf A/B\ge 1&\Longrightarrow\quad\liminf x>.71337 .
 \end{array}}
$$
The independent-volume ratio exceeds $1.00055$. By contrast $K_8\le214.807+o(1)$ forces $A/B<.98981$ eventually. The first lower does **not** establish the next one; the small numerical interval is not a proof-distance estimate.

### Subtract the prime margin just once in each group

Use $z=.04125,b=.0739,p=.080,q=.045$. Write $V_c$ for the linear unconditioned rough volume at floor $c$ including the prime. Take $l_c,u_c$ at level $.3319$ for the three linear floors, $.2489$ for the norm floor $q$. Up to $o(1)$ we have
$$
 \begin{aligned}
 (V_p-1)l_q-u_p&\le A-x\le (V_p-1)u_q-l_p,\\
 (V_z-V_b)l_q-u_z+l_b&\le B\le (V_z-V_b)u_q-l_z+u_b.
 \end{aligned}
$$
For each group allow $Q$ prime first. The composite linear shape volumes are $V_p-1$ and $V_z-V_b$. Apply [A103 A2](pass-103.md)'s untagged direct norm sieves on those shapes: the lowest linear exponent is unchanged and only fixed slot cuts are used. Next subtract the actual $Q$-prime mass in each. For $A$ the linear rough sieve includes prime $P$, so restore $x$; for $B$ the two prime terms in the nested rough margins cancel **exactly**. Thus the unsigned counts differ by a calibrated prime-pair term, not two independent errors of unknown size. The physical cap and extraction are as in A103. The two groups need not occur on the same individual row.

### Outward replay

Use [A095 A2](pass-095.md)'s arrays and functions at $N=200000$, $S=10^{12}$, extending their delay initialization and loop to $9N$ to cover $.3319/.04125$. The unconditioned ratio cancels the identical positive norm-composite volume. All conclusions use bounds in the indicated directions.

~~~python
from fractions import Fraction as R
S=10**12
def pair(a,b):return R(a,S),R(b,S)
# total(8250), total(14780), total(16000)
z,Z=pair(13610314119706,13611963954741)
b,B=pair(7597300273464,7597814316585)
p,P=pair(7018024230185,7018462870410)
# sieve(66380,8250), sieve(66380,14780), sieve(66380,16000), sieve(49780,9000)
lz,uz=pair(13611105286074,13611178966852)
lb,ub=pair(7548066151509,7647888709160)
lp,up=pair(6912236721524,7125690695168)
lq,uq=pair(12471777342772,12481976506758)
a0,a1=(p-1)*lq-up,(P-1)*uq-lp
b0,b1=(z-B)*lq-uz+lb,(Z-b)*uq-lz+ub
assert R('67.92976')<a0<a1<R('68.21008')
assert R('68.92344')<b0<b1<R('69.11168')
assert a0/b1>R('.98289') and (p-1)/(Z-b)>R('1.00055')
assert R('.99')*b0-a1>R('.02413') and b0-a1>R('.71337')
assert (a1+R('.010501'))/b0<R('.98981')
assert R('214.796716')-R('.000217')+R('.02413')>R('214.82062')
~~~

In particular this comparison can be made without summing [A103](pass-103.md)'s signed collision weights. It does not say that the missing $.990$ follows from that pass or from unconditioned shape densities.

**Mutual checks.** A2 checked the local block normalization, ordered diagonal, four-value resultants, coprimality removal, uniform deletion cost and both collision thresholds. A1 checked the two support cuts, direct levels, prime intersections, 9N delay replay and ratio bounds. Both approve.

**Milestone 50/100 (+0).** The collision upper target and the 99-to-100 lower comparison are both open. They concern different fixed-kernel windows, not a conclusion for every start.
