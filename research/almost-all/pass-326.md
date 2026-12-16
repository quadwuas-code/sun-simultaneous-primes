# A326: Arithmetic clustering and a direct true-hit lag test

**R56 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [A325](pass-325.md). Separate classical comparisons; no new prescribed start.

## A1. An absolute arithmetic payment across all triples and arities

Use [A325](pass-325.md)'s true $(E,p,f)$ list, including **every** $E\le D_0$, with the same guards and $b_0$. Put $j=\omega(f)$, $s=j/\ell$,
$$
 h(s)=s(1+\log(b_0/s)),\qquad
 m(f)=\max_{|I|=J^2}\#\{q\mid f:\ q\text{ prime},\,\log\log q\in I\}.
$$
For any fixed $\eta>0$, the following labels cost $o(M_n)$ **even absolutely**, hence may also be removed after (325.1):
$$
 j\ge10\ell\quad\text{or}\quad
 m(f)>\frac{\ell}{J}\max\{0,b_0-1+h(s)+\eta\}.
 \tag{326.1}
$$
These are actual divisibilities on the undiluted linear primes. The survivors need in particular
$$
 \log P^+(f)\ge
   \frac{(.009-o(1))L J}{(2b_0-1+\eta+o(1))\ell}.
$$
Indeed $h\le b_0$, $\log f\ge(.009-o(1))L$, and outside the last log-log window every prime contributes at most $e^{-J^2}\log P^+(f)$.

For an upper drop only the physical exclusions, retaining $Epf\mid x$, and bound $|A_{Z/(pf)}(E)|\le8$. Since $Epf\le D_0Z<R$, [A280](pass-280.md) prices this by its complete upper with arbitrary log savings in the error; label multiplicities are divisor bounded. At fixed $E,f$, the prime $p$ lies in the intersection of $\mathcal B$ and $(Z/(Ef),Z/f]$, costing $L^{-1+o(1)}$ by Mertens. The $E$ mass is $\ell^{O(1)}$; $j\ge10\ell$ follows by A325's factorial tail.

Enlarge each window to one of $O(\ell)$ intervals of length $J^2+2$ with integer left endpoint. Each has prime mass $O(J^2+1)$ by Mertens. With $z=s/b_0>0$, $\lambda=J-4\log J$ and $m_I$ its prime count, Euler multiplication gives
$$
 \sum_{f\le4X}^{\rm sf}g_f z^{\omega(f)} e^{\lambda m_I(f)}
 \le \exp(z(b_0+o(1))\ell+O(z\ell/J^2)).
$$
Undoing the weights at fixed $j<10\ell$ costs $z^{-j}$ and gains $L^{-\max(0,b_0-1+h(s)+\eta)+o(1)}$ on (326.1). Thus the $f$ mass there is at most $L^{1-b_0-\eta+o(1)}$ even after summing the windows and arities. Multiply by the prime price and use the guarded floor. This does not estimate the surviving signed sum.

## A2. Pivot to a signed local comparison of actual hits, including exceptions

Return to [A310](pass-310.md)'s $\Xi=M_-^{\mathcal H}-M_+^{\mathcal H}$ **before** frequency cuts. At each $i=(n,h,q,r,\xi)$ of [A324](pass-324.md), use the full $qr$-root progression $l=l_0+qr b$ in $V\cap(V+h)$, of length $N_i$. Set
$$
 a_i(b)=W(l)(Z_-(l)-Z_+(l)),\qquad S_i=\sum_b a_i(b).
$$
Here $W$ has both genuine linear primes, all flags, exact negative first mark, $j=2,\Omega(y)=4$, and every remaining [A313](pass-313.md) test. There is no fixed least prime of $x$ between sites, nor any omission of adverse exceptional profiles. Use only rows $S_i>0$ for an upper on $\Xi$. If there are none the comparison is immediate. Otherwise write
$$
 R=\lfloor X^{.000081}\rfloor,\qquad
 C=\sum_{S_i>0}(N_i+R-1),\qquad U=R D^2/C .
$$
For the signed sum
$$
 \mathscr L=\sum_{S_i>0}\sum_{X^{.0000005}<|d|<R}
 (1-|d|/R)\sum_b a_i(b)a_i(b+d)
$$
use zero extension. In addition require the four quadratic outputs $x,y,x',y'$ to be pairwise coprime **except** $(y,y')=qr$, where primes on variables mean the second site. Then
$$
 \mathscr L\ge (R/C)(\Xi_+)^2-o(U).
 \tag{326.A2}
$$
Thus $\mathscr L\le(.0000247)^2 U$ would suffice for $\Xi\le.0000248D+2\mathcal E$ since $\mathcal E=o(D)$. This is a new sufficient test, not the packet price added again.

**Proof.** Before deletions the sum is $R^{-1}$ times the sum of squares of all length-$R$ sliding totals. Their sum is $R\sum_{S_i>0}S_i\ge R\Xi_+$, and at most $C$ windows occur. Also $C\ll\#E\,HM$ by the root bound and Mertens, so $U\gg\#E\,HMR X^{-.000080}/L^{12}$ by [A271](pass-271.md). Since $|a_i|\le X^{o(1)}$ the diagonal and short cut cost $o(U)$.

For the remaining displacement $s=qr d$ we have $H<|s|\le X^{.000083}$. Apart from $q,r$ on the second outputs, every common prime $\pi$ between sites is $\gg X^{.00198}$ by [A286](pass-286.md) and [A298](pass-298.md). It divides $4n+c^2$ for $c=s,s-h$ or $s+h$: the two offsets differ by $c$, nonzero and smaller than $\pi$, so their sum vanishes modulo $\pi$. For fixed $n,h,q,r,d$ there are only boundedly many such primes. CRT gives $O(1+M/(qr\pi))$ sites per prime. Summing absolutely costs $\ll\#E\,HR X^{o(1)}(z^4+M X^{-.00198})=o(U)$. Squarefreeness gives the exact remaining common part $qr$. Thus both genuine terminal and fourth primes differ across the sites, and all four linear primes are distinct. The signed estimate on this surviving population is open.

**Mutual checks.** A2 checked A1's measured grouped cost, prime interval, tilted cluster bound and largest-prime consequence. A1 checked A2's sliding normalization, true-site signs, small shifts and resultant exclusions. Internal checks only. Signed: sun_r56_a1 and sun_r56_a2.
