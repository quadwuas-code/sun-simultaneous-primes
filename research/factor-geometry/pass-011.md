# C011 — Two uniform absolute debits on the raw signed-divisor pilot

**35/100 (+0).** Two independently derived, mutually checked estimates on the actual unfiltered high half. Both save more than the council's pilot scale on their stated regions. Neither estimates the full signed sum.

Use the [B010 raw rows](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02988571f687d76866e0fefd2a6e07cd0455c12b/research/pointwise-sieve/pass-010.md): $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$. In the central pilot $Q=dm$ with $n/2<d,m\le2n$, count ordered incidences with coefficient $-\mu(d)\log d$. No roughness, squarefreeness or canonical least factor is assumed. On these rows $(Q,n)=(Q,k)=1$ and $Q$ is odd for large $n$.

## C1 — Simultaneous rational stripes through the divisor hyperbola

Let positive integers $T,H$ satisfy $T\sqrt n\le H$ and $TH\le n/\log^9 n$. Flag a central tuple whenever
$$ |tk-jd|\le H,\qquad 1\le t\le T,\quad j\in\mathbb Z.$$
The divisor $d$ may be composite; there need not be any preassigned ratio or denominator. The number of flagged ordered tuples is
$$\ll TH\log^3 n\,(\log\log n)^2.$$

**Proof.** Divide $t,j$ by any common factor; this only shrinks the error $w=tk-jd$. We cannot have $w=0$ because $(k,d)=1$ and $d>t$ for large $n$. Put $g=(w,t)=(d,t)$, using $(j,t)=1$, and write $w=gx,t=gu,d=gv$. Now $(u,v)=1$, $uk-jv=x$, and $v\mid x^2+u^2n$. For each $(g,u,x,v)$ the congruence for $j$ modulo $u$ and $|j|=O(gu)$ give $O(g)$ possibilities. Each determines $k$, hence $m$.

Put $U=H/g$ so $u\sqrt n\le U$. For fixed $(g,u)$ the needed divisor sum is
$$\sum_{|x|\le U}\tau(x^2+u^2n)\ll U\log^2(2n)(\log\log n)^2.$$
Indeed, count twice the divisors $h\le 2U$ using $0<x^2+u^2n\le 2U^2$. Each root modulo $h$ contributes $O(U/h)$ integers. As in [C003](pass-003.md), the prime-power root bound and CRT give at most
$$2^{\omega(h)+1}\sum_{a^2\mid h,\ a^2\mid u^2n}a$$
roots. Write $h=a^2b$. Summing $2^{\omega(b)}/b$ costs $O(\log^2(2U))$; $\sum_{a^2\mid u^2n}2^{\omega(a)}/a\le (u^2n/\varphi(u^2n))^2\ll(\log\log n)^2$ uniformly since $u^2n\le n^2$. Summing $O(g)$ times the divisor bound over $g\le T$, $u\le T/g$ gives the asserted extra harmonic logarithm.

Thus the total **absolute** contribution on this union is $O(TH\log^4 n(\log\log n)^2)=o(n/\log^4 n)$. For example, take $T=\lfloor n^{1/4}/\log^5 n\rfloor,\ H=\lfloor n^{3/4}/\log^4 n\rfloor$. Generic rational approximation only forces width of order $d/T$; these thinner stripes are not a cover. This is a raw ordered-divisor refinement of [C008](pass-008.md), not an extrapolation of its least-prime-factor estimate.

## C2 — Absolute signed-weight transfer for sparse rows

For an arbitrary subset $E$ of these prime-first rows, even across all divisor ranges, one has
$$\sum_{k\in E}\sum_{d\mid Q}|\mu(d)\log d|\ll\sqrt{n|E|}\log^6 n.$$

**Proof.** Let $r=\omega(Q)$ and $s=\lfloor r/2\rfloor$. Among size-$s$ subsets of the distinct prime factors at least half have product $d\le n$. Indeed choose two uniformly sampled disjoint such subsets, exchangeable under swapping them; both products cannot exceed $n$ since their product is at most $Q<(n+1)^2$. Hence
$$4^r\ll\sum_{\substack{d\mid Q,\ d\le n\\d\ {\rm squarefree}}}5^{\omega(d)},$$
using $\binom rs\ge2^r/(r+1)$ and $2\sqrt5>4$. Each such $d$ is odd and coprime to $n$, with at most $2^{\omega(d)}$ root classes for $k^2=-n\bmod d$. Summing over actual $k$ using the interval upper bound therefore gives
$$\sum_k4^{\omega(Q)}\ll n\sum_{\substack{d\le n\\d\ {\rm squarefree}}}10^{\omega(d)}/d\ll n\log^{10}n$$
by Mertens. Cauchy–Schwarz and the $2^r$ squarefree divisor count prove the transfer.

Apply [C006](pass-006.md) at $D=(\log n)^{22}$ to the rows with any square divisor $b^2\mid Q$, $b\ge D$. Their entire absolute cost is $\ll n\sqrt{\log\log n}/\log^5 n=o(n/\log^4 n)$. This includes all central incidences with $(d,m)\ge D$ and also handles products of small repeated primes with large square part. It does **not** remove every small repeated prime.

## Residual

Both debits remain valid after restricting the summands, and the union bound needs no disjointness. The unrestricted $m=1$ signal, other long boxes and central tuples outside these two exclusions remain untreated. In particular nothing here proves cancellation on the widely separated coprime products or positivity on each starting row. Both researchers checked the log powers and the non-coprime denominator step before publication.
