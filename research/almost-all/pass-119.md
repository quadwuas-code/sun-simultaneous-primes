# A119: A pointwise moving-start rectangle and a reflected fixed-start test

## A1. A square-root exceptional budget on every interval, on every start

Write $P=n+k$, $Q=n+k^2$, $C(n,k)=1_{\{P,Q\ \mathrm{both\ composite}\}}$, $N(n,k)=1_{\{P,Q\ \mathrm{both\ prime}\}}$. Instead of [A118](pass-118.md)'s marginal estimates keep either $P$ or $Q$ **identical** by moving the start. The linear move uses the coordinate $Q=P+k(k-1)$ as in the [B117 linear dual](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b08ee0d8ffd2b5dc93d6079219af3063a433fa21/research/pointwise-sieve/pass-117.md). No distribution of primes is needed.

For every $n>1$, every interval of $H$ consecutive integers in $[0,n)$ and $2\le Z\le\sqrt H/8$, one can mark all but $O(H/Z)$ positions, with an absolute constant, using just congruences. For each marked $k$ choose positive integers $u\le Z$, $v\le Z^2$ as below. Put $t=v(2k-v)$. **All four corners are legitimate positive offsets smaller than their starts**, and
$$
 \boxed{N(n,k)=C(n,k)-C(n+u,k-u)-C(n+t,k-v)+C(n+u+t,k-u-v).}       \tag{1}
$$
In particular:

* At $Z=\sqrt H/8$ this misses $O(\sqrt H)$ positions, **not** exceptional rows. The error is absolute, even after any further selection of the original offsets. On $k\asymp X^{.499}$, $H\asymp X^{.45}$, the auxiliary starts differ by $O(X^{.949})$ and the missing count is $O(X^{.225})$ on every block.
* Alternatively for fixed $A>0$ one can lose $O_A(H/\log^A H)$ positions with $u+v=O_A((\log\log H)^4)$ as $H\to\infty$. No long sector estimate is used.

These are one-sided readouts: summing (1) only where marked gives a lower bound on the actual count, with the stated error also bounding the gap. **This is not a lower bound above zero.** In fact each off-diagonal corner reads one original compositeness bit exactly. The auxiliary starts need not be squares or in the same kernel. It would be circular to treat the four counts as independent or to import an almost-all conclusion such as [C117](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f5fced62430775580f1fa02b89f0374d0130dc2b/research/factor-geometry/pass-117.md) on the changed starts.

### Build an actual parallelogram

Seek **distinct** odd primes $p,q\le Z$ at which respectively $1-4P$ and $1+4Q$ are squares (zero allowed). Solve
$$
 P+(k-u)(k-u-1)\equiv0\bmod p,\quad
 Q-(k-v)(k-v-1)\equiv0\bmod q,\quad v\equiv0\bmod p
$$
with $1\le u\le p$, $1\le v\le pq$. We impose $u+v<k$ by the local cutoff below. The first moved point has linear value $P$ and norm divisible by $p$; the second has norm $Q$ and linear value divisible by $q$. The last has that same linear value and its norm differs from the first moved norm by $2uv$, divisible by $p$. All forced divisors are proper since all values exceed $Z$. Thus the last bit is one and (1) follows by inclusion-exclusion.

### Save the logarithm in the exceptional budget

For an interval of length at most $h$, either discriminant has fewer than two usable primes $31<\ell\le R$ on at most
$$
                        O((h+R^2)/R)                                \tag{2}
$$
positions. Here $R\ge2$. For $1-4P$ the local nonsquare set $B_\ell$ has size $(\ell-1)/2$. For $1+4Q=4k^2+4n+1$ it is empty if $\ell\mid4n+1$ and otherwise has size at most $(\ell+1)/2$: the equation $y^2-4k^2=4n+1$ then has exactly $\ell-1$ solutions by factoring. If two local sets are empty there are no exceptions; otherwise discard at most one such prime.

Let $S$ be the exceptional positions. For every remaining prime use the mean-zero function $g_\ell=1$ on $B_\ell$ and $-\nu_\ell/(\ell-\nu_\ell)$ off it, with $\nu_\ell=|B_\ell|$. For each squarefree $d\le R$ composed of these primes put $g_d=\prod_{\ell\mid d}g_\ell$, including $g_1=1$. For each $k\in S$,
$$
                        \sum_d g_d(k)\gg R.
$$
Indeed before deleting multiples of the possible discarded prime the number of indices is at least
$(\prod_{\ell\le31}(1-1/\ell)-1/31)R-O(1)>(.152-1/31)R-O(1)$,
by the fixed wheel and the union bound over squares. Discarding a prime costs at most $R/32$. At most one remaining prime can be good, costing at most $(1+33/31)R/32$ in this lower bound. This leaves a positive multiple of $R$ for large $R$; bounded $R$ in (2) is trivial.

Each $g_d$ has additive Fourier support only at reduced fractions of denominator $d$ by CRT and mean zero at each prime. The sum of squared normalized coefficients over all $d$ is at most
$$
 \sum_{d\le R}\prod_{\substack{\ell\mid d\\\ell\ {\rm prime}}}
 (1+2/(\ell-1))\le R\prod_\ell(1+2/(\ell(\ell-1)))\ll R
$$
by Parseval and expansion. The frequencies are $R^{-2}$-separated. For completeness, for $F(\alpha)=\sum_{k\in S}e(k\alpha)$ shift the indices to $[0,h]$ without changing $|F|$. On the disjoint arcs of length $R^{-2}$ centered at these frequencies, bound each central square by its arc average plus the integral of $2|FF'|$. Summing gives $\sum |F(a/d)|^2\ll(R^2+h)|S|$ by Parseval. Cauchy now gives $R|S|\ll\sqrt{R(R^2+h)|S|}$, proving (2).

Use $h=H$ on $k\ge H$ and $h=K$ on dyadic $K\le k<2K$ below $H$. Take $R=\min(Z,\sqrt h/8)$ locally; bounded $h$ and $k=0$ may be omitted. Thus $u+v\le R+R^2<k$. Sum (2) for each discriminant, obtaining $O(H/Z+\sqrt H)=O(H/Z)$. With two usable primes for each, distinct choices exist.

For the smaller moves take $R=(\log\log H)^2$ and omit $k\le R+R^2$. The product of primes in $(31,R]$ is $H^{o(1)}$ even by the factorial bound. By CRT the fraction with at most one usable prime for either specified discriminant is at most $(1+\pi(R))(.52)^{\pi(R)-\pi(31)-1}$ for large $R$, by a union bound. This beats every inverse power of $\log H$ by the elementary prime count lower bound $\pi(R)\gg R/\log R$. One incomplete period is harmless.

## A2. Same-start reflections on the actual short blocks

Keep [A118 A2](pass-118.md)'s fixed squarefree $m$, $n=mr^2$, $P(k)=n+k$, $Q(k)=n+k^2$, $.499$ cell, legal offset $k\equiv b\bmod W$, complete blocks of length $h=\lfloor X^{.45}\rfloor$ and $U=\mathfrak S_{r,W}h/(WL^2)$. We use [A118 A1](pass-118.md)'s $C(k)$ at **this same $n$**, including $C(-k)$. The reflected coordinate is only an auxiliary composite test, not an admissible offset in Sun's problem. The longer-window Gaussian-prime estimate is not used here.

Fix $A>0$, put $J=A+20$, $D=100(J+1)$ and $T=X^{1/(40D\log L)}$. Take a prime $q\asymp_m L$ split for $-m$, $q\nmid 2mn(n+1)W$. A fixed sufficiently long constant multiple interval of $L$ suffices by the fixed-character prime theorem: the product of split primes there exceeds $2mn(n+1)W$. Choose $j\bmod q$ with $j^2\equiv-n$, so $P(j)$ is a unit there. Let $\mathcal B$ consist of $a\bmod q$ where $P(a),Q(a)$ are both units. Define
$$
 E(k)=1_{\{\exists\text{ prime }p\le T:\ p\nmid 2Wq,\ p\mid n-k\}},\qquad
 B_a=\sum_{\substack{k\ \text{in block}\\ k\equiv b\bmod W,\ k\equiv a\bmod q}}
 E(k)\big(C(k)-C(-k)\big).
$$
Form $R=U^{-1}\sum_{a\in\mathcal B}|B_a-B_j|$. For $x_0$ the genuine pair count in this block divided by $U$ we obtain, off a set of complete blocks of weight $O_A(L^{-A})$,
$$
         -O_A(L^{-A})\le x_0-R\le O_{A,m}((\log L)^2/L).
$$
Constants can depend on the cell. Thus $x=\mathbb E R+o(1)$ taking $R=0$ on the final merged block: trivially $R\ll L^2$ even with reuse of $B_j$, the proof supplies exceptional weight $O_J(L^{-J})$ with $J=A+20$, and the merged weight is power-small. This does not bound the actual mean away from zero.

### Only one prime margin survives

On $E(k)=1$ the value $n-k\asymp X$ is composite, while $Q(-k)=Q(k)$. Thus each difference equals the pair indicator minus the prime-$P$ indicator. In class $j$ the pair indicator vanishes. We claim the prime-$P$ counts with this same trigger agree to $O_J(hL^{-J})$ between every class $a\in\mathcal B$ and $j$ simultaneously outside weight $O_J(L^{-J})$. Indeed use [A108 (A2.2)](pass-108.md) on the complement of the trigger as well as on the total. Truncate the no-hit indicator by adjacent Bonferroni bounds near depth $D\log L$. The moduli are $Wq$ times squarefree products of trigger primes, below $X^{.026}$ for large $X$. Each such product $d$ picks $P\equiv 2n\bmod d$; a nonunit contributes nothing. Otherwise the AP main terms coincide, with relative factor $1/\varphi(d)$, independent of the allowed class mod $q$. The boundary main terms are $O(L^{-J-10})$ by the factorial estimate $(e(1+o(1))/D)^{D\log L}$ since $\sum_{p\le T}1/(p-1)\le(1+o(1))\log L$.

For sharp blocks smooth the ends over relative width $L^{-J-3}$, charging the strips on the actual bounded trigger. The derivatives of fixed order cost log powers; A108's transform truncation still saves any power at fixed $J$ since $Th/X$ there grows as a power (with A108's own height $T$), and both zero mean-square arguments need only bounded support and supremum. Pass from log primes to primes by replacing $\log P$ by $\log n$ with power-small relative error. Markov with spare log savings pays all classes and the $O(L)$ possible auxiliary primes. The choice of $J$ gives the first side of the inequality and an absolute $O_A(L^{-A})$ normalized error against the **triggered** pair count, since taking absolute values preserves the precision on a nonnegative main term.

### Pay for pairs lost by requiring a small factor of the reflection

Uniformly per block, sieve $P,Q$ through $X^{.01}$ and $n-k$ just at trigger primes. At primes $p\nmid W$ through $T$ take the union of the indicated hits and the same even Bonferroni upper. There are at most four roots per prime, so the model boundary has the stated small cost with $4e$ replacing $e$ in the preceding factorial bound. On $T<p\le X^{.01}$ let $I_p=1_{p\mid PQ}$, with independent-model probability $g_p=\nu_r(p)/p$ in [A070](pass-070.md)'s notation. Use the nonnegative square
$$
 \left(G^{-1}\sum_{d\le X^{.10}}\prod_{p\mid d}\frac{g_p-I_p}{1-g_p}\right)^2,
 \qquad G=\sum_{d\le X^{.10}}\prod_{p\mid d}\frac{g_p}{1-g_p},
$$
with squarefree indices on these primes. It is one on no hits, with model price $1/G$ by [A114 (3)](pass-114.md). Moreover $1/G\le2\prod(1-g_p)$: in the unrestricted product for $G$ the mean log index under normalized weights is $\sum g_p\log p\le(.03+o(1))L$, so Markov retains at least half. Transfer both factors together on this row by CRT. Before squaring the absolute coefficient on $\prod_{p\mid d_0}I_p$ is bounded by $\prod_{p\mid d_0}(1-g_p)^{-1}$, since the remaining positive sum is at most $G$. The levels cost at most $.026+.20<.45$; divisor multiplicities, absolute coefficients and residue counts cost $X^{o(1)}$, so the rounding error is power-small relative to $U$.

The base product for $P,Q$ through $X^{.01}$ is $\ll\mathfrak S_{r,W}/L^2$ by A070. At each trigger prime not dividing $n(n+1)$, $k=n$ gives one additional forbidden residue, multiplying the local survival by at most $1-1/p$. Hence the extra factor is
$$
 \ll\frac1{\log T}\prod_{p\mid 2Wqn(n+1)}(1-1/p)^{-1}\ll_A (\log L)^2/L
$$
by Mertens through $L$ and the $O(L/\log L)$ prime divisors above $L$. This proves the second side. No individual row estimate of the reflected prime marginal is assumed.

**Mutual checks.** A2 verified the parallelogram coordinates, proper factors where forced, conic count, fixed-wheel constants, Fourier support, dyadic sum and tiny CRT alternative. A1 checked the fixed-start reflected identity, AP levels and trigger depth, positive square price, rounding cost, local collisions and normalization.

**Milestone 50/100 (+0).** A1 has no exceptional starts but uses other starts to read the original two bits; A2 preserves the start, using negative auxiliary offsets and a sampled margin estimate. Neither shows there must be a simultaneous hit.
