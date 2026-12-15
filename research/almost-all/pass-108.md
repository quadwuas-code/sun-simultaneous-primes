# A108: Unequal divisor costs and genuine prime counts on short sparse blocks

## A1. Charge only the parabola divisors for the square-root loss

For [A107](pass-107.md)'s **same** $C=C_{2,10000}$, we obtain
$$
                       \limsup C<2330.                            \tag{1}
$$
This is still not $v^2+2.24$. We use the different costs of a prime dividing a linear value and one dividing a norm; the weights used for bounding $C$ do not modify which centers are counted.

### Keep separate prime labels in the square

Use A107's smooth majorant, exact tile conditions and pre-sieve through $w$. At each prime $q>w$ there are now two labels:
* $P$: one of the two linear values is divisible by $q$;
* $Q$: $q\equiv1\bmod4$, $q<Y^z$, $z=.066$, and one of the two norms is divisible by $q$.

Inert norm hits may be dropped for this upper. Use squarefree divisors $u,t$ of the respective labels, **allowing shared primes**, on the downward closed support $u^{3/2}t\le Y^\rho$ with fixed $\rho<1/2$ close to $1/2$. Form the Selberg square of [A022](pass-022.md) with independent model probabilities $2/q$ and $4/q$ on the available labels. The inversion works on this support as well: regard labels as different primes and use inclusion of label sets. Every subset of a supported set is supported. The mean in the model equals $1/G$, with
$$
 G=\sum_{u^{3/2}t\le Y^\rho}
    \mu^2(u)\mu^2(t)\prod_{q\mid u}\frac2{q-2}
                          \prod_{q\mid t}\frac4{q-4}
$$
on the indicated prime sets. The coefficients are $O(1)$ by A106's bound. Actual centers have no hits on any supported label, so the square is one there.

The complete-density model error in the quadratic form is $o(L^{-100})$ uniformly per shift. At each prime the true two marginal probabilities differ by $O(q^{-2})$ from the model; intersections also differ by $O(q^{-2})$ by A107's finite line-parabola intersections. Telescoping the density products in absolute value costs
$$
   \ll\left(\sum_{q>w}q^{-2}\right)
              \prod_{w<q\le Y}\left(1+18/q+O(q^{-2})\right).
$$
Indeed each single label can occur on the left, right or both sides of the expanded square, and joint labels cost $O(q^{-2})$. The pre-sieve Bonferroni errors still save arbitrary log powers.

For the physical discrepancy use A107 (2); imposing both labels at a prime needs only point terms. The square-root factor for a pair of indices is at most $\sqrt{uu'}$. Thus the entire cost per shift, apart from arbitrary log savings in the small sieve, is
$$
 Y^{o(1)}\left(\sum_{u^{3/2}t\le Y^\rho}\sqrt u\right)^2
                 \le Y^{2\rho+o(1)} .
$$
These are true joint-density and discrepancy bounds; independence of neighboring centers is not assumed.

### Estimate the denominator using the norm divisor's log size

Write $V_w$ as in A106. At fixed $t$, A106's Laplace proof with dimension two gives the inner $u$ sum as
$$
      (LV_w)^2\left[\frac{(\rho-\log t/L)_+^2}{2(3/2)^2}+o(1)\right]
$$
uniformly, taking it to be zero outside the support. The total unrestricted $t$ mass is
$$
       \prod_{w<q<Y^z,\ q\equiv1(4)} (1-4/q)^{-1}
                \sim(e^\gamma z L V_w)^2
$$
by fixed-character Mertens. Normalize this mass to a probability, with $U=\log t/L$. Primes enter independently with probabilities $4/q$ in **this divisor model**. Partial summation gives $\mathbb E U\to2z$, $\operatorname{Var}U\to z^2$, and
$$
       \log \mathbb E e^{35U}\ \longrightarrow\
                      2\sum_{j\ge1}\frac{(35z)^j}{j!\,j}<9.57 .
$$
Indeed the prime-power errors are $O(1/w)$ for this bounded tilt and the prime sum tends to $2\int_0^z(e^{35u}-1)\,du/u$. For the numerical bound sum through 20 and bound the remainder by twice term 21.

Let $\rho\uparrow1/2$ after the large-scale limit. The removed tail of the second moment obeys
$$
 \mathbb E (U-\rho)_+^2\le
       \frac{4}{35^2 e^2}e^{-35\rho}\,\mathbb E e^{35U}
$$
by maximizing $y^2e^{-35y}$ for $y\ge0$. Thus its limiting upper is below $10^{-6}$. With A107 (3) and its smooth limit this proves
$$
 \limsup C \le
 \frac{4.5}{(1.781\cdot.066)^2[(.5-.132)^2+.066^2-.000001]}<2330 .
$$
For an elementary check of $e^\gamma>1.781$, $\gamma\ge\sum_{j=1}^{20000}1/j-\log(20001)$; the sum exceeds $10.480728$ even rounding terms down to $10^{-12}$, while $\log(1.781\cdot20001)<10.480714$. For the latter split off $15\log2$ and use the odd series through degree 25 with geometric tail on both logarithms.

## A2. Genuine linear primes on the sparse blocks, and a smaller matching loss

Keep [A107 A2](pass-107.md)'s original matching test. In each block let $e$ count prime $P$ with squarefree $.045$-rough $Q$ (prime or composite), in the **same block units** as $a,b$. We obtain
$$
 e>10.50\quad\text{outside blocks of total weight }o(1),\qquad
 \boxed{M\le 9.120668-x+o(1).}                                     \tag{A2.1}
$$
This improves the $17.149$ upper, not to the $.70$ target. A prime $P$ does not imply a prime $Q$.

### A short AP estimate on the actual sampled intervals

Write $h=\lfloor X^{.45}\rfloor$ and let $y=mr^2+c$ run through the left endpoints of the complete linear-value blocks, omitting a possible final merged block. The shifts $c=O(X^{.499})$ are common to the rows. For each fixed smooth compactly supported $f$ and each fixed $A>0$ we have
$$
 \underset{y}{\operatorname{avg}}\sum_{q\le X^{.138}}
 \max_{(b,q)=1}\left|
 \frac{1}{h}\sum_{p\equiv b\bmod q}(\log p) f((p-y)/h)
                      -\frac{\int f}{\varphi(q)}\right|
               \ll_{A,f} L^{-A}.                                  \tag{A2.2}
$$
Here $p$ runs over primes, and the average is ordinary over the indicated row and block indices. The same holds with fixed powers of $\tau(q)$ inserted: Cauchy, the trivial $O_f(L/q)$ bound and $\sum_{q\le X}\tau(q)^C/q\ll_C L^{O_C(1)}$ suffice. All data in the fixed cell are implicit. A direct use of [A071 (3)](pass-071.md) on these intervals would lose a power $X^{.001}$. We account for this sparsity below.

Use [Koukoulopoulos, (1.2) and §2](https://arxiv.org/pdf/1405.6592#page=2), specifically the primitive zero-density estimate with $c_*=2.401$, removal (2.3), and the local zero count used after (2.9). We give the modifications for the discrete sample, **not** an application of his final AP theorem to sparse endpoints. Put
$$
 T=X^{.5502},\qquad \lambda=(2(.138)+.5502)c_*=1.9837062,\qquad
 \sigma_0=1-C\log L/L .
$$
Throughout take $C$ sufficiently large depending on the desired log saving. For primitive characters of conductors $\le X^{.138}$ including conductor one, the number of zeros of height at most $T$ and real part $\ge\sigma$ is
$\ll L^{O(1)}X^{\lambda(1-\sigma)}$ for $1/2\le\sigma\le1$.
Discard moduli divisible by any conductor having such a zero at $\sigma_0$. There are at most $L^{O(C+1)}$ such conductors, each larger than every prescribed fixed power of $L$ for sufficiently large $X$ by the zero-free region and Siegel argument of (2.3). Their multiples thus cost arbitrary log savings by the trivial bound. This is ineffective.

For a primitive character $\chi$ of remaining conductor $d$ put
$$
 Z_\chi(y)=
 \sum_{\rho=\beta+i\gamma,\ |\gamma|\le T}
            \int f(t)(y+ht)^{\rho-1}\,dt
$$
over its nontrivial zeros, with multiplicity. It suffices, on each dyadic conductor range, to show
$$
                  \sum_{d\asymp D}\sum_\chi^*
                         \operatorname{avg}_y|Z_\chi(y)|^2
                       \ll_B L^{-B}                                \tag{A2.3}
$$
for arbitrary fixed $B$, retaining only the indicated conductors. Indeed the smooth explicit formula for $\Lambda\chi$ divided by $h$ gives the pole term $1_{d=1}\int f$ minus $Z_\chi$ with error $O_f(L^2/h)$. For detail, in Mellin inversion shift $-L'/L$ to real part $-1/2$; the transform divided by $h$ is $\int f(t)(y+ht)^{s-1}dt\ll_{f,J} X^{\Re s-1}(1+|\Im s|h/X)^{-J}$ in the fixed strip. The functional equation bounds the logarithmic derivative on the left by $O(\log(2d(2+|\Im s|)))$, with a possible trivial-zero residue at zero of size $O_f(1/X)$. Horizontal edges can be taken a reciprocal-log distance from zeros by the local zero count and the standard partial fraction expansion, so their integrals vanish. The tail above $T$ saves arbitrary powers by choosing fixed $J$ large since $Th/X\gg X^{.0002}$. This is the smoothed form of the explicit-formula step before (2.9), including the zeta pole. Prime powers and induction to an imprimitive character cost $O_f(L^2/h)$ per character by the spacing of each order of powers. Character expansion, summing multiples with weight $1/\varphi(q)$ as in (2.7)–(2.8), costs only $O(L^2/D)$ per primitive character in a dyadic range. Apply Cauchy over the $O(D^2)$ characters and the endpoint average. This proves the sufficiency of (A2.3).

**Zeros with $\beta\le .93$.** The intervals of length $h$ are disjoint, since even the full offset range is $o(\sqrt X)$, and the sum of their lengths is $\asymp X^{.999}$. Enlarging them by a fixed factor has bounded overlap. By Cauchy inside each integral defining the low-zero part, its mean square is bounded by $O_f(X^{.001})$ times the continuous mean square of $\sum_\rho u^{\rho-1}$ on $[X/2,3X]$. On expanding the latter, integration gives the kernel $O(X^{\beta+\beta'-2}/(1+|\gamma-\gamma'|))$. The unit-height zero count $O(L)$ per character gives a row sum $O(L^2)$ for the frequency kernel, so the total cost over these characters is
$$
 \ll L^{O(1)}X^{.001}
 \left(X^{.8262-1}+X^{-(2-\lambda).07}\right)=o(L^{-B}).
$$
Indeed zeros below $1/2$ use the trivial count, the others use density on real-part strips of width $1/L$, and $(2-\lambda).07=.001140566>.001$.

**Zeros with $\beta>.93$.** Their total number is $\le X^{.138860}$ eventually by density. Use Cauchy in $t$ **without thickening the sample**, and hold $c,t$ fixed. For a pair of zeros of the same character put $\Delta=|\gamma-\gamma'|$. The normalized row average of their product, after factoring out $X^{\beta+\beta'-2}$, is
$$
              \ll (1+\Delta)^{-1}+X^{-.15}.                       \tag{A2.4}
$$
Indeed the phase is $\pm\Delta\log(mr^2+c+ht)$ and the amplitude on scaled rows is bounded with bounded variation. For $\Delta\le X^{.30}$, the sum in the fixed progression differs from the normalized integral by $O((1+\Delta)/\sqrt X)$; integration by parts gives the first term. For larger differences the absolute second derivative in that progression is $\asymp\Delta/X$ uniformly since $|c+ht|=o(X)$. The second derivative estimate and partial summation give $O(\sqrt{\Delta/X}+\Delta^{-1/2})=O(X^{-.15})$ up to $2T$.

Consequently the kernel in (A2.4) has row sum $O(L^2)$, since the extra cost is at most $X^{.138860-.15}$. Apply $2uv\le u^2+v^2$ and density on the same strips. After summing characters the cost is
$$
          \ll L^{O(1)}\sum_{.93<\beta\le\sigma_0}X^{2\beta-2}
          \ll L^{O(1)} X^{-(2-\lambda)(1-\sigma_0)} .
$$
Here the sum is over the actual zeros in these ranges, and the log powers before choosing $C$ are fixed. This proves (A2.3), since $(2-\lambda)C$ can be taken arbitrarily large. The key difference is that these zeros do **not** incur even the $X^{.001}$ sparsity loss.

### Apply the prime estimate before matching

Choose a fixed nonnegative smooth minorant of the unit interval with integral $>.9998$. Against prime $P$ the possible roots of $Q$ at each squarefree modulus $d$ coprime to $W$ select at most $2^{\omega(d)}$ reduced classes of $P\bmod Wd$; nonunits cannot occur since $P\gg X$. Thus (A2.2) pays the norm-side lower sieve at level $.1379$ with the small-prime cuts of [A070](pass-070.md). The extra $W$ and $X^{o(1)}$ pre-sieve fit, and log and divisor weights including the root counts are allowed. Markov puts its total normalized error at $o(1)$ outside blocks of negligible weight.

To check the units, conditional on $P$ being a unit at $\ell\nmid W$, the norm hit probability is $(\nu_r(\ell)-1)/(\ell-1)$ in A070's notation. The small-prime survival through $w=L^{4000}$ is therefore
$(1+o(1))\,\mathfrak S_{r,W}V_w\varphi(W)/W$ uniformly. Above $w$ the replacement by $(1+\chi_{-m}(\ell))/\ell$ has the $O_m(L/w)$ coupling cost of [A071 (1)](pass-071.md), absorbed by the sieve moments. The AP main term $h/\varphi(W)$ and division by $\log P\sim L$ give the same block units as A105. Repeated norm factors cost $o(1)$ there by A105. By the linear lower at $s=.1379/.045$ between three and four, this gives
$$
                 e\ge .9998\frac{2}{.1379}\log(s-1)-o(1)>10.50 .
$$
For instance the odd log series through degree nine already suffices.

Finally let $f_0$ count prime $Q$ with squarefree $.080$-rough $P$ and $x_0$ the local prime intersection. Then $a^\circ-a=e+f_0-x_0$. By A107, $a^\circ-b^\circ>10.487$ outside negligible blocks. Hence, on the simultaneous good blocks,
$$
        (b-a)_+\le e+f_0-x_0-10.487
$$
because this right side is nonnegative. Exceptional blocks cost $o(1)$ also in the mean of the right side: it is bounded below by $-10.487$ and $b$ is uniformly bounded. Sum using A106's global prime-union upper $19.607668-x+o(1)$ and A105's matching formula. This proves (A2.1) without localizing the genuine **norm-prime** margin.

**Mutual checks.** A2 checked A1's labelled support, joint local comparison, weighted discrepancy, tilt and numerical bounds. A1 checked A2's zero-density ranges, two distinct RMS estimates, AP normalization, lower sieve and shortage sign. Both approve.

**Milestone 50/100 (+0).** The matching upper substantially improves, but neither it nor the square collision upper reaches the open aggregate threshold. No pointwise prime-pair claim.
