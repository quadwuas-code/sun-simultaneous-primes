# A105: Distinct square-start collisions and local matching on disjoint bands

## A1. Different square starts, a local-factor calculation and a factor-two test

Use [A104](pass-104.md)'s **same isolated centers**, each with a prime linear value and a genuine squarefree composite norm of order two through five. This time count across **different square starts**. Let $d\ge2$ be any fixed integer, $B>0$ fixed and $F_1$ the whole-box local factor in [A066](pass-066.md). Partition the $(r,k)$ plane into consecutive lattice squares of side
$$
                       H=\lfloor L\sqrt{B/F_1}\rfloor .
$$
Within each tile count ordered $d$-tuples of centers in the actual box, with the following requirements:

* all $d$ rows distinct and all $d$ offsets distinct;
* all $2d$ values pairwise coprime;
* one may additionally delete any $o(\sqrt Y\,L^{2(d-1)})$ choices of the **first row and the $d-1$ relative shift vectors**, even adaptively. For example one may exclude all configurations with two positions within $L/\log L$ in either coordinate.

Let $C_{d,B}$ be this count times $L^2/(B^{d-1}\mathcal N)$. Write $p=p(.066)$ and $v=v(.066)$ as in [A101](pass-101.md). Then
$$
 \boxed{ \left(p-\frac{d-1}{B}\right)_+^d-o(1)
            \le C_{d,B}\ll_{d,B}1 .}                             \tag{1}
$$
Below we also prove that the relevant **local divisibility factors** on the geometric configurations average to $F_1^d$. Thus the benchmark $v^d$ has the right local normalization. We have **not** shown that the true count equals that benchmark.

For the simpler $d=2$ case, $\limsup(C_{2,10000}-v^2)\le2.24$ would give $\liminf T(.066,5)>-.15$, since $2(.1499)(7.40036)+(.1499)^2>2.241$ and $v>7.40036$ by A101. This differs from A104's **same-row** count.

A numerical consequence for the original [A100](pass-100.md) diffuse question is the open test
$$
 \boxed{\limsup C_{36,10000}\le 2v^{36}\quad\Longrightarrow\quad
 \liminf T(.066,5)>-.1474,\quad \liminf x>.01574 .}
$$
Under $x\to0$, necessarily $\liminf C_{36,10000}>2.155\,v^{36}$. Indeed $v<7.402$ by A101, $35/10000=.0035$, and one can check by integer powers
$$
 (1+.1439/7.402)^{36}>2,\qquad
 (1+.159642/7.402)^{36}>2.155 .
$$
Use $T=v-p+o(1)$ and [A095](pass-095.md)'s $x\ge .163142+T-o(1)$. The larger relative slack comes at the price of a high-order correlation, not an improved unconditional proof score.

### The lower before exceptional configurations

The box differs from its rectangular version with $r^2\in I$ by only $O(1)$ boundary rows. There are $(1+o(1))\mathcal N/(B L^2)$ tiles meeting it, with the same leading number fully contained. The center count remains $(p+o(1))\mathcal N/L^2$ by A104. For an integer tile occupancy $n$, the number of ordered distinct tuples before the restrictions is at least $(n-d+1)_+^d$. Jensen gives the lower in (1) at this stage.

Write shifts from the first position as $(a_i,b_i)$ with $(a_1,b_1)=(0,0)$, pairwise distinct and of size $O_B(L)$. The first row is $r$. Before the restrictions there are $O_{d,B}(\sqrt Y\,L^{2(d-1)})$ such configurations. Equal rows or equal offsets cost one fewer degree of freedom and are thus on an allowed deletion list. To justify the directed deletions we need uniform integrability of an arithmetic weight.

### Control the actual tuples, including exceptional prime divisors of the shifts

The $2d$ polynomials in the first offset $k$ are
$$
 P_i=k+b_i+(r+a_i)^2,\qquad Q_i=(k+b_i)^2+(r+a_i)^2.
$$
Take a bad-prime product $D$ of the following nonzero factors, using absolute values:
$$
\begin{array}{ll}
 r+a_i;& ((r+a_i)^2+b_i-b_j)^2+(r+a_j)^2\quad(\text{all }i,j);\\
 (a_i-a_j)(2r+a_i+a_j)+b_i-b_j;&
 d_{ij}=(a_i-a_j)^2+(b_i-b_j)^2,\quad
 (2r+a_i+a_j)^2+(b_i-b_j)^2\quad(i<j).
\end{array}
$$
The linear difference cannot vanish as the row size dominates $L$. The two quadratic collision factors follow by comparing the roots $-b_i\pm\sqrt{-1}(r+a_i)$ in an algebraic closure. Outside primes dividing $2D$ the number of forbidden $k$ residues is $2d+d\chi_{-4}(q)$ at $q$.

Put $K=\prod_{q\mid 2D}(1+c_d/q)$, with a large enough fixed $c_d$. For each configuration the number of eligible first offsets is at most
$$
          O_d(\sqrt Y\,L^{-2d}K+Y^{.06}).                       \tag{2}
$$
Indeed use [A103](pass-103.md)'s Selberg square of radius $Y^{.01}$, now through $Y^{.0001/d}$, omitting primes $\le6d$ and those dividing $2D$. The log budget is $\le .0003 L+O_d(1)$. The full fixed-character product is $\ll_d L^{-2d}$ before the bad primes are removed.

On the whole range of distinct shifts and first rows, $K$ has bounded moments of every fixed order. Here are details:

1. Extract primes dividing $2\prod_{i<j}d_{ij}$. At every other prime the product of the remaining polynomials is nonzero as a polynomial in $r$ modulo that prime. In particular the linear difference could vanish identically only when both shifts agree modulo the prime. The degree is bounded in terms of $d$. As in A104, the expansion of any fixed power costs $\ll c^{\omega(e)}/e$ at squarefree $e$ for a fixed $c$, with row count $\ll c'^{\omega(e)}(\sqrt Y/e+1)$ by CRT. Since $e\le Y^{O_d(1)}$, the mean is bounded uniformly in the shifts.
2. For the extracted part use Hölder over the finitely many pairs. For each pair hold the second-coordinate difference fixed and vary one free first-coordinate shift. The polynomial $d_{ij}$ is monic quadratic in that shift. Apply the same expansion with interval length $O_B(L)$, $e\ll_B L^2$, and at most $2^{\omega(e)}$ roots. The rounding is $(\log L)^{O_{d,B}(1)}=o(L)$ for any fixed moment. Zero differences of vectors were excluded. This proves the assertion.

Thus (2) gives the upper in (1), and Cauchy makes every allowed deletion list negligible. For coprimality, the $P_i$ are distinct primes exceeding every factor of each composite $Q_j$. A prime dividing two norms is at least $Y^{.066}$ and cannot divide $d_{ij}\ll_B L^2$. It must divide $(2r+a_i+a_j)^2+(b_i-b_j)^2$, leaving $O(1)$ possible primes per pair and configuration. At each, $Q_i$ has at most two roots. Even summed over all configurations the resulting $O_{d,B}((\sqrt Y/Y^{.066}+1)\sqrt Y L^{2(d-1)})$ exceptions are negligible. This proves (1).

### Verify the local normalization independently of the missing estimate

Take the **geometric** population of ordered distinct positions in one tile of the box, pooled over tiles, without testing centers or imposing prime factors. For a configuration let $\nu(q)$ be its number of forbidden residues of $k$ modulo $q$. Then
$$
 \operatorname{avg}\ \prod_{q\le L^{4000}}
       \frac{1-\nu(q)/q}{(1-1/q)^{2d}}=F_1^d+o(1).               \tag{3}
$$
Equal-row, equal-offset and additional permitted deletion lists may be omitted here too. The full geometric population has size asymptotic to $\mathcal N B^{d-1}L^{2(d-1)}/F_1^d$. Any one configuration has at most $O(\sqrt Y)$ possible first offsets, so all preceding configuration moment bounds also apply to this population.

For fixed prime cutoff $z$, the coordinates of $d$ positions in a full tile become jointly uniform modulo the primorial, since $H\to\infty$. Distinctness costs $o(1)$ at fixed $z$, as do boundary tiles. The local numerator averages the condition that all $2d$ polynomials are units over **one common translation of $k$**. Such a translation preserves the independent uniform position law modulo each prime. Hence the mean through $z$ tends to $\prod_{q\le z}\bar f_q^d$ by [A022](pass-022.md) and CRT.

To pass to the growing cutoff, at primes above $6d$ not dividing $D$ the local factor divided by $\bar f_q^d$ is $1+O_d(q^{-2})$; on the bad primes it is $1+O_d(1/q)$. Consequently the product is bounded by $O_d(K)$, and its change after replacing the tail by the corresponding $\bar f_q^d$ factors is
$$
 \ll_d K\left(z^{-1}+\sum_{q\mid 2D,\ q>z}1/q\right).
$$
The parenthesis has mean $O_{d,B}(1/z)+o(1)$: use the same two root counts above prime by prime, with rounding $O_d(\log L/\sqrt Y)$ for the row polynomials and $O_{d,B}(\log\log L/L)$ for the shift polynomials. It is also $\ll_d1+K$. Truncation using the bounded moments therefore gives (3). In particular deleting exceptional shifts does not hide a substantial part of the local prediction. Equation (3) computes **only** the residue effect; the simultaneous primality and actual composite-order conditions in (1) are still separate arithmetic information.

## A2. Both bands occur on every short block; a local matching test

Use exactly [A104 A2](pass-104.md)'s two disjoint **unit** bands $A,B$ of the [A100](pass-100.md) $.499$ **two-composite** sample. Keep the same fixed positive squarefree $m$, legal $r\equiv a,k\equiv b\bmod W$, subrectangle and ordinary $J_r$ units. In each row partition the offset interval into consecutive blocks of $\lfloor X^{.45}\rfloor$ integers, merging any shorter last remainder with its predecessor. Take the original offset bump $\psi$ constant at its left endpoint on each block for the following test.

Within each block match as many $B$ offsets one-to-one to $A$ offsets as possible, requiring the **four** values to be pairwise coprime. Let $M$ be the ordinary $J_r$-normalized mass of unmatched $B$ offsets, with the frozen bump. No matching across rows or blocks. Then
$$
 \boxed{\limsup M\le .70\quad\Longrightarrow\quad
         \liminf x>.01337,\qquad\liminf K_8>214.80986.}
$$
These are different offsets in each match. The same-offset prime conclusion comes from **A104's calibrated difference**, not from multiplying different events. The proposed upper on $M$ is open.

### Unconditional local population and shortage

In **every** block on **every** such row, use $U=\mathfrak S_{r,W}h/(WL^2)$ with $h$ its full integer length, and $a_*,b_*$ the two **unweighted** counts divided by $U$ before matching. We obtain, for all sufficiently large $X$ at fixed data,
$$
           a_*>.0000018,\qquad 3.82<b_*<81.5.                   \tag{A2.1}
$$
The local unmatched count divided by $U$ equals $(b_*-a_*)_++o(1)$ uniformly. In particular the comparison is not exploiting empty blocks. Let the weight of a block be $\psi_{\rm left}h/(I_r|\mathcal R|)$ with $I_r$ the integral of the original bump and $\mathcal R$ the row set. These weights sum to $1+o(1)$, and their weighted sums of $a_*,b_*$ give $A,B$ up to $o(1)$: the scaled bump error is $O(X^{.45-.499})$ and even counting every offset costs only $O(L^2)$ in row units. Thus $M\ge B-A-o(1)$.

From [A104](pass-104.md)'s exact replay, $B>68.923446$ and $A-x<68.210076$ eventually. This proves the implication by [A100 (4)](pass-100.md). Conversely a sequence with $K_8\le214.807+o(1)$ has $x\le.010501+o(1)$ and hence $M>.70286$ eventually. Blocks with $a_*<b_*$ must then carry **more than $.862\%$** of the block weight by the uniform upper in (A2.1).

### Force both composites in a short block

Use [A070 A2](pass-070.md)'s **no exceptional rows** argument with $h$ in place of the longer window. We detail the cost since the two tag primes must also fit. Choose **one** prime divisor of $P$ of exponent in $[a_0,b_0)$ and require all other prime divisors to have exponent at least $b_0$. Similarly require one divisor of $Q$ in $[.045,d_0)$, all others at least $d_0$. Require the two tags distinct. Each retained offset is counted once and both values are composite. For $A$ take
$$
     (a_0,b_0,d_0,s)=(.080,.08012,.04510,2.364)
$$
and for $B$ take $(.04125,.0542,.0582,3)$. On the respective untagged primes use linear sieves of residual exponents $s b_0,3d_0$; omit the designated tag on its own side. With tags included,
$$
                  (1+s)b_0+4d_0<.45
$$
in both cases. Thus summing CRT rounding errors costs $O(X^{(1+s)b_0+4d_0+o(1)})$: each modulus pair has only divisor multiplicity from the tags, and even for shared primes the number of residues is $X^{o(1)}$. The fixed cell, small-prime Bonferroni sieve through $L^{4000}$ at depth near $(\log L)^2$, and logarithmic coefficient losses fit this strict inequality.

As in A070 the small-prime product supplies the actual row factor, and above that cutoff replace the two hit laws by independent $1/p,(1+\chi_{-m}(p))/p$. The $O_m(L/L^{4000})$ coupling error survives the divisor moments: selecting tags adds at most a hit count on each side to the absolute expansions. Omitting a specified tag changes the remaining sieve product by $1+o(1)$ uniformly, and the sum of diagonal probabilities for equal tags is $o(1)$ since tags are power sized. By harmonic summation the tag costs are $\log(b_0/a_0),\log(d_0/.045)$, respectively.

Use the vector lower (each lower times opposite upper, less the product of uppers) of [A100](pass-100.md). For $2<s\le3$ the lower-to-upper price ratio is $\log(s-1)$ and the upper price is $2/(s b_0)$, and similarly at ratio three for the norm. The resulting lower in block units, up to $o(1)$, is
$$
        \frac{4\log(b_0/a_0)\log(d_0/.045)
                       [\log(2(s-1))-1]}{3s b_0 d_0}.
$$
For the upper on $B$ take levels $.270,.179$ without tags. On $P$ use the upper at $.04125$ **minus** the lower at $.0739$, a nonnegative majorant for the band. Multiply by the upper at $.045$ on $Q$ even allowing prime $Q$. The same discrepancy fits since $.270+.179<.45$.

To delete repeated factors per block, up to $p\le X^{.40}$ count residues modulo $p^2$ as in A070, costing $O(hX^{-.04125}+X^{.40})$; for $p\mid mr^2$ on the norm side use $p\mid k$ at boundedly many primes above the floor. For larger squares the complementary factor is $\ll X^{.20}$, so A070's spacing and real quadratic norm argument costs $O(X^{.20+o(1)})$ uniformly. These costs are $o(U)$.

Finally a prime dividing both values at one offset must divide $mr^2(mr^2+1)$, so there are boundedly many possibilities above the floor. Remove affected offsets from each side at cost $O(hX^{-.04125}+1)$. For any surviving offset its two values have boundedly many prime factors, and each excludes at most three residue classes on the other side. Thus any vertex misses only $o(U)$ opposite vertices, uniformly. Even greedy matching covers the smaller class up to $o(U)$: otherwise an unmatched vertex has more unmatched opposite vertices than nonneighbors. This proves the asserted formula for maximum matchings.

### Rational replay

Use the odd logarithm series with positive remainder. For the upper use [A095 A2](pass-095.md)'s arrays at $N=100000$, taking the upper of $\texttt{sieve(27000,4125)}$, lower of $\texttt{sieve(27000,7390)}$ and upper of $\texttt{sieve(17900,4500)}$. The last two inputs on $A,B$ are strict outward bounds on A104's $b_0,a_1$ there.

~~~python
from fractions import Fraction as F
def lo(u):
 x=(u-1)/(u+1)
 return 2*sum(x**j/j for j in range(1,24,2))
for a,b,d,s,goal in [('.080','.08012','.04510','2.364','.0000018'),
                     ('.04125','.0542','.0582','3','3.82')]:
 a,b,d,s,goal=map(F,(a,b,d,s,goal))
 assert (1+s)*b+4*d<F('.45')
 assert 4*lo(b/a)*lo(d/F('.045'))*(lo(2*(s-1))-1)/(3*s*b*d)>goal
# A095 arrays at N=100000: u_z,l_b at .270 and u_q at .179.
S=10**12
assert F((13611478196060-7228936841355)*12761022178928,S*S)<F('81.5')
assert F('68.923446')-F('.70')-F('68.210076')>=F('.01337')
assert (F('68.923446')-F('68.210076')-F('.010501'))/F('81.5')>F('.00862')
~~~

**Mutual checks.** A2 checked A1's shifted polynomial content, denominator and tile counts, retained coprimality, product moments, fixed and growing cutoff averages and numerical gates. A1 checked A2's CRT costs $.44992368,.4496$, tagged lower prices, repeated factors, matching criterion and exact delay and ratio bounds. Both approve.

**Milestone 50/100 (+0).** The square-start collision upper and the fixed-kernel unmatched-mass upper are both open. The first two-center test uses different rows; the second uses distinct offsets on one row. Neither can be read as a same-offset prime-pair theorem. Stop at 105 for council.
