# A098: Cyclic record pressure and separating true pair mass from price excess

## A1. Overrepresentation would have to persist at real anchors, through every window length

Keep [A097](pass-097.md)'s $F(Q)$ on the original four norm orders. Here we use [A095 (1)](pass-095.md)'s **prime-column representation** of the same signed $T$, not a new signed root. Put $v=\sum_{j=2}^5 v_j(.066)$ and $p=\mathcal N^{-1}\sum_\Box\Theta(P)F(Q)$, so $T=v-p+o(1)$. For $w=L^{4000}$ write
$$
 \eta_w(r)=\prod_{\ell\le w\ {\rm prime}}
 \frac{\Pr_{k\bmod\ell}(\ell\nmid Q)}{1-1/\ell},
 \qquad b_r=\sigma_w(r)/\eta_w(r)
$$
with [A070](pass-070.md)'s two-value local factor. On a full row, traverse its $m$ offsets cyclically by any stride coprime to $m$, chosen separately per row. Call a prime-$P$ offset with $F(Q)>0$ a **record** when for **every** length $j=1,\ldots,m$ the $j$ consecutive offsets ending there in this traversal satisfy
$$
               \sum \Theta(P) F(Q)>1.01 b_r \sum F(Q).           \tag{1}
$$
Every term pairs the original $P,Q$ at one offset. This is enrichment among the selected composite norms, not a count of prime pairs.

Write $R$ for the part of $p$ on records and $\rho=R/p$ (zero for $p=0$). Uniformly in the strides,
$$
 \boxed{\limsup\rho\le.01\quad\Longrightarrow\quad
               \liminf T>-.14953,\qquad\liminf x>.01361.}
$$
If $x\to0$, we must have $\liminf R>.08912$, $\liminf\rho>.01178$, and the rows containing records must have local mass $>.00742$ in the limit. Moreover, **the same anchors** of at least $.0068$ of the $p$ mass must each be records for at least $.005$ of all coprime strides on their row. A bound on these records is open. The first condition concerns only one choice of strides, e.g. natural order.

### Price the local baseline on these very norm orders

We claim
$$
                    \mathcal N^{-1}\sum_\Box b_r F(Q)=v+o(1).   \tag{2}
$$
For a fixed prime cutoff $z$ replace $b_r$ by $b_r(z)=\sigma_z(r)/\eta_z(r)$. In [A075](pass-075.md)–[A076](pass-076.md)'s unsieved Gaussian shape count the mass $(4/\pi)c_* RHv$ before normalization and up to $o(Y)$ is equidistributed among residue pairs modulo $\prod_{\ell\le z}\ell$ on which $Q$ is a unit. Here $R$ in $c_* RH$ means the shell's row count, not record mass. Indeed all Gaussian slots have norms above the fixed primes, and the fixed-ray argument of [A022](pass-022.md) on one slot gives equal unit classes; multiplication by the other generators permutes them. The signed factor here is not needed: $b_r(z)$ is bounded and positive at fixed $z$. By CRT the resulting multiplier is $\prod_{\ell\le z}\bar f_\ell/\bar g_\ell$ in A022's notation, since conditioning on $Q$ a unit weights $r$ by the local $\eta$ factor. As $z\to\infty$ this gives (2) for the iterated limit.

To restore $w$, let $B_r=\prod_{\ell\mid r(1+r^2)}(1+C/\ell)$ over primes, with a sufficiently large absolute $C$. At $\ell>2$ away from these divisors the local ratio is $1+O(1/\ell^2)$: the extra forbidden linear root among norm units costs $1/(\ell-\#\{Q=0\})$. On the divisors the ratio is $1+O(1/\ell)$. Thus
$$
 |b_r-b_r(z)|\ll B_r\left(z^{-1}+
              \sum_{\substack{\ell>z\\\ell\mid r(1+r^2)}}1/\ell\right).
$$
The parenthesis has row mean $O(1/z)+o(1)$ by counting the at most three roots per prime, and $B_r$ has bounded moments of every fixed order by A070. Also $\sum_{k\in\Box_r}F(Q)\ll H B_r$ by [A022 (2)](pass-022.md)'s Selberg argument with only $Q$ sieved through $H^{.005}$: the same dimension-one product and modulus rounding apply on the whole interval up to $H$ here, and the $.066$ floor is higher. Cauchy or truncation now gives vanishing error as $z\to\infty$ (the parenthesis itself is $\ll1+B_r$). Partial rows cost $o(1)$. This proves (2) without modeling the prime rate within any row.

### The record calculation

Accumulate increments $(\Theta(P)-1.01 b_r)F(Q)/\mathcal N$ round the chosen cyclic order. On a row of positive total, extend the cumulative sum to all integer times by periodic increments. It tends to $-\infty$ backwards, so its running maximum is finite and increases by exactly the row total per period. A strict increase occurs precisely at (1): maxima over earlier times need only inspect the preceding period. Its size is bounded above by the prime charge there. Rows with nonpositive total can be ignored. Thus, **for each traversal**,
$$
                  R\ge p-1.01v-o(1).
$$
By A095's replay $v\le7.401265752047$. Therefore $\limsup\rho\le.01$ gives $\liminf T\ge-.02v/.99>-.14953$ and the stated $x$ bound. Conversely $x\to0$ forces $p\ge v+.163142-o(1)$ by A095. Hence $R\ge.163142-.01v-o(1)$ and $\rho\ge(.163142-.01v)/(v+.163142)-o(1)$. Averaging over the strides on each row gives the same bound on the $p$-weighted mean record frequency. Its part with frequency at least $.005$ has share at least $(.01178-.005)/.995>.0068$.

Finally on any selected set of full rows of local mass $\omega$, the corresponding $p$ is at most $(2/.1666)\omega+o(1)$. Apply [A071 (3)](pass-071.md) and [A074](pass-074.md)'s conditional upper sieve to the larger population of all $.066$-rough norms against prime $P$, at level $.1666$, ratio between two and three. The same row product is $\sigma_w(r)$ up to uniform relative $o(1)$, and the total discrepancy is absolute before selecting rows. Taking the record rows gives the claimed local mass. None of these necessary conditions implies that such an excess occurs.

## A2. A blind direction of the original test, even with the pair count fixed

Use the $.499$ notation of [A095](pass-095.md) and [A096 A2](pass-096.md). There is an important distinction between **proving the original charge bound** and **forcing prime pairs**. The latter may not need a good upper on the excess paid for triples. We first separate the charges on the physical offsets, then show the separation is real in a projection model.

### An exact positive subcharge on those same two composites

On composite $P$ only put $J=W_P(f-1)$, zero elsewhere. It is nonnegative by [A090](pass-090.md), supported on orders three to six. Write $J_{\rm pr},J_Y$ for its actual masses on prime norms and on [A095](pass-095.md)'s retained composite norms respectively, with the usual row normalization. Define
$$
  Y^\flat=Y-J_Y,\qquad E^\flat=E-J_{\rm pr}=.02G-x .
$$
In particular $Y^\flat$ still uses exactly the offsets in $Y$, with positive weight $.98+.02W_P$ instead of $F$. The unconditioned linear volume $v^\flat=.98V_{.055}+.02g_0-1$ lies between $9.088277$ and $9.089194$. We get
$$
 \liminf Y^\flat/v^\flat>12.2494,\qquad
 \boxed{\liminf Y^\flat/v^\flat\ge12.27\ \Longrightarrow\
                      \liminf x>.05616.}
$$
The implication is open. It does **not** claim $E\le o(1)$ or $Y/v\ge12.3642$. The normalization has changed, so comparing $12.2494$ to [A096](pass-096.md)'s $11.9496$ as a gain in actual $Y/v$ would be wrong.

Indeed [A095 (A2.1)](pass-095.md) holds with the flat weights throughout, keeping $T$ unchanged. They are bounded by the whole $.055$-rough indicator, so the tail costs at most $t_9u_P+o(1)$ with $t_9=.002465596300$. The same direct levels apply on each fixed pattern. With the prices of A095, up to $o(1)$,
$$
 l_Q-\frac{.98u_P+.02(6.01308)+t_9u_P}{v^\flat}\le
 \frac{Y^\flat}{v^\flat},\qquad
 E^\flat\le v^\flat(u_Q-Y^\flat/v^\flat)-.98l_P.
$$
Use [A092](pass-092.md)'s bounds on $G$. Conversely on a sequence with $x\to0$, $\limsup Y^\flat/v^\flat<12.26383$.

The removed layer is not negligible on the actual offsets: $\liminf J_Y>7.3914$. Its unconditioned volume is $v-v^\flat$, its high-order norm debit costs at most $4(6.090693)t_9+o(1)$ by $J\le4$ on the $.103$-rough support, and $J_{\rm pr}=E+x-.02G\le3.99431-.02(2.494819696238)+o(1)$ by [A096](pass-096.md). Subtract those from $l_Q(v-v^\flat)$.

### Change the excess without changing any prime-pair record

Here **only** use [A096 A1](pass-096.md)'s artificial integer-pair model, replacing its scale $Y$ by $X$ to free $Y$ for the A095 test. A hat denotes the corresponding model integral, with no physical row assertion. Use that pass's $R,D_p,g,u_p$, write $b_0'$ for the linear invisible-semiprime mass and $K=\int_R g\,d\nu_P$. Change the annihilator on $P$ as follows:
$$
 h=K/b_0'\ \text{on invisible semiprimes},\quad
 h=-u_p\ \text{on }D_p,\quad h=g\ \text{on }R,\quad h=0\ \text{elsewhere}.
$$
In particular it vanishes on primes. It has $|h|\le1$ for large $X$ since $K\to\frac12\log^2(5/2)$ and $b_0'\to\log 2$. Its total is exactly $K-2K+K=0$ and each visible-prime integral vanishes as in A096. Keep A096's norm annihilator $h_Q$ unchanged and use the nonnegative family
$$
                      (1+\lambda h h_Q)\,d\nu_Pd\nu_Q,\qquad |\lambda|\le1.
$$
All short projections through $1/3$ on $P$ or $1/4$ on $Q$ against arbitrary opposite observables are preserved **exactly**, as is the entire prime-$P$ column. Every modified linear value has $W_P=1$, so even the gross marker against any norm observable, $\widehat Y^\flat$ and $\widehat G$ are unchanged. In particular $\widehat x=1+o(1)$ for every $\lambda$.

But $\int hF\,d\nu_P=\int hJ\,d\nu_P=\int_R g(f-1)\,d\nu_P=:d_*$ since the modified semiprimes have $f=1$. On triples $f\ge4/3$ even with the exact bins, so $\liminf d_*>.1399$. Writing $a'$ for the norm-prime mass, the changes from the product law are exactly
$$
       \Delta\widehat E=\lambda a'd_*,\qquad
       \Delta\widehat Y=-\lambda a'd_* .
$$
All the norm-side composite change is in the semiprime region of A096. The baseline $\widehat E=g_0(r-.98)+o(1)$ lies asymptotically between $-.062$ and $-.060$, and the baseline $\widehat Y/v$ between $12.36482$ and $12.36888$ by [A092](pass-092.md) and A095. Thus at $\lambda=+1$ we have $\liminf\widehat E>.077$ and $\limsup\widehat Y/v<12.355$; at $\lambda=-1$ we have $\limsup\widehat E<-.199$ and $\liminf\widehat Y/v>12.378$. These are opposite verdicts on both original tests despite identical prime pairs, even point by point. No such edit to the actual arithmetic is asserted.

### Rational checks

~~~python
from fractions import Fraction as R
p,q,l,u,t=map(R,['10.207365596950','10.209355759103','13.366315309875',
                 '13.369871872801','.002465596300'])
a,b=R('9.088277'),R('9.089194')
assert a<R('.98')*R('10.207890248143')+R('.02')*R('4.227249640346')-1
assert b>R('.98')*R('10.208818280351')+R('.02')*R('4.227559913310')-1
g=R('.02')*R('2.494819696238')
assert l-(R('.98')*q+R('.02')*R('6.01308')+t*q)/a>R('12.2494')
assert g-b*(u-R('12.27'))+R('.98')*p>R('.05616')
assert u-(R('.98')*p+g)/b<R('12.26383')
assert l*(R('9.94178')-b)-4*R('6.090693')*t-R('3.99431')+g>R('7.3914')
assert (2*sum(R(3,7)**j/j for j in range(1,18,2)))**2/6>R('.1399')
assert R('12.36888')-R('.1399')/R('9.94459')<R('12.355')
assert R('12.36482')+R('.1399')/R('9.94459')>R('12.378')
~~~

**Mutual checks.** A2 checked A1's local ratio and Gaussian normalization, tail moments, cyclic maxima, conditional upper and all thresholds. A1 checked A2's exact subtraction, two sieve transfers, six numerical bounds and the finite null law including its marked support. Both approve.

**Milestone 50/100 (+0).** The record bound and the flat-charge target are open. The exact model obstruction is not an arithmetic edit to the actual values.
