# B021: Which two-small-prime configurations can matter?

**35/100 (+0).** B1 rechecked [B020](pass-020.md) and obtained an all-input alternative for seven factors. B2 rechecked [B019](pass-019.md) and bounded a specific portion of the three- and four-factor debit on restricted inputs. Both checked the arguments and certificates. These are bounds on the actual high-half samples, not the prime-pair count.

Take $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$ before sieving $Q$, $z=(X')^{1/28}$, $D=z^{1.3}$, $A=n^{.08}$. Use $f_\ell$ from [B001](pass-001.md), $W_D=X'\prod_{\ell\le D}(1-f_\ell)$, $W_A=X'\prod_{\ell<A}(1-f_\ell)$ (prime indices). Let $\mathcal U_r$ denote the squarefree $P^-(Q)>D,\ \Omega(Q)\le r$ rows, and $\mathcal T_r$ the squarefree $P^-(Q)\ge A,\ \Omega(Q)\le r$ rows. Write $E_b$ for the event that **two distinct prime factors** have product $\le n^b$.

1. **Every sufficiently large input:** either $|\mathcal U_6|\ge .005 W_D$ or more than $.070 W_D$ rows in $\mathcal U_7$ have **exactly seven** factors and avoid $E_{.112}$.
2. **B019 inputs only:** $|\mathcal T_4\cap E_{.175}|<.0086 W_A$ and $|\mathcal T_4\setminus E_{.21}|>.0026 W_A$. Here the quantifiers are those of B019, outside $O(\log Y)$ squarefree kernels in $[Y,2Y]$, and also for every sufficiently large square. We use the finite-test argument of [B017](pass-017.md) with slack; if necessary enlarge the exceptional list by another $O(\log Y)$ kernels.

## Two-prime incidence estimate

Put $a=1.3/28$ in the first case, $a=.08$ in the second. Normalize by the corresponding $W_D,W_A$. Drop the $\Omega$ ceiling and squarefree restriction for purposes of upper bounding incidences. For a pair of primes $q<r$ above the respective floor with $t=\log_n(qr)\le b$ use the B019 actual-prime Selberg square with $R=(n^{.499}/(qr))^{1/2}$, sieving at the original floor. The two largest prime divisors of the grouped modulus $qr[d,e]$ recover $q,r$. Thus the weighted [B013](pass-013.md) Bombieri–Vinogradov argument still applies, with normalized aggregate error $o(1)$ even for bounded pair weights. The normalized main term is at most
$$
 f_q f_r\left(\frac{1}{F_\#((.499-t)/(2a))}+o(1)\right)
$$
using $F_\#=F_2$ of B020 or $F_\#=F$ of B019 respectively; all denominators here stay bounded away from zero. In the first case the interval $(D,n^a)$ costs $o(1)$ by ordinary Mertens and $f_q\le2/(q-1)$; $\log_n D\le a$ is favorable in the denominator.

For a nonnegative continuous weight $h(t)$, a limsup bound for the normalized sum over pairs is therefore
$$
 I_b(h)=\kappa^2\int_{2a}^b
 \frac{h(t)\log(t/a-1)}{t\,F_\#((.499-t)/(2a))}\,dt,
$$
with $\kappa=2$ uniformly by ordinary Mertens, or $\kappa=1$ on restricted inputs by the B017 slab tests. Indeed the majorizing or limiting product measure is $\kappa^2\,du\,dv/(uv)$ for $u=\log_n q,v=\log_n r$. The boundary lines and the finitely many jumps have zero measure. At $t=u+v$ the inner integral $\int_a^{t/2}du/(u(t-u))$ gives the logarithm divided by $t$; no extra factor of two is needed. Diagonals also cost $o(1)$.

## B1: uniform audit and alternative

The B020 coupling uses a discrepancy with expectation $O(1/\log C)$ and a **fixed** shift: the positive difference $e^{-\gamma}-.56145$ gives slack on the finite grid; at running maxima use the earlier maximizing grid point. Recomputing its 70 entries gives $F_2(4.85)=.9834764258$. The block cost is $.8(16.25+1)/28<.499$, the limiting error majorant $.0010459231\ldots$ (sum through $j=12$, then geometric domination by successive ratios $<.01$). The rough lower expression using $.0011,.983$ is $.96872234\ldots$. The small-marker modulus limit is $n^{.499}$; on $.39<u\le .47$ the integer square indeed has $D<R<\ell$ and costs $O(n^{.999}\log^{82}n)$ in total errors. The two 10,000-cell upper sums recompute to $3.233420$ and $.165175$ within $.000002$. Hence B020's weight on the full unmarked squarefree pool satisfies eventually
$$
 \sum w/W_D\ \ge .9687(8-2/.47)-3.3987>.228 .
$$
Now $I_{.112}(1)<.138$. Each row in $\mathcal U_6$ contributes at most $3.75$, a seven-factor row at most $1$, and rows with more factors at most zero. If the first alternative fails, the required separated seven-factor count divided by $W_D$ exceeds $.228-3.75(.005)-.138>.070$. This is a necessary condition for failure to reach six, not an exclusion of that condition.

## B2: restricted debit

On rechecking B019, the least-prime lower expression is $.98853884\ldots$; the two upper sums are $1.45664154\ldots$ and $.37762220\ldots$. The lcm convolution allows shared primes: two products with common prime still contribute its mixed term, and $de\le R$ is a sufficient restriction for $[d,e]\le R$. For the large markers the sieve acts on integer offsets, with at most three forbidden classes per prime; the BV transfer is only for the small markers. The resulting full squarefree $A$-rough weight sum still exceeds $.0184375 W_A$ eventually, with individual contributions below $1.88$ and nonpositive beyond four factors.

We have $I_{.175}(1)<.0086$. For the wider cutoff $.21$ charge only **positive** weight lost in discarding $E_{.21}$. The two indicated marks alone force
$$
 w\le 5-\frac{2}{.64}-2+\frac{t}{.64}+o(1)=\frac{t-.08}{.64}+o(1)
$$
uniformly. Taking $h(t)=(t-.08)/.64$ gives $I_{.21}(h)<.0135$. Thus the remaining count in $\mathcal T_4$ divided by $W_A$ exceeds $(.0184375-.0135)/1.88>.0026$. As $Q>n^2/4$, the discarded rows in $\mathcal T_4$ necessarily have three or four factors.

**Reproduction.** Use 10,000 equal cells $[l,r]$ on $[2a,b]$ in each pair integral. Multiply the width by $\kappa^2h(r)\log(r/a-1)/(l F_\#((.499-r)/(2a)))$, using B019's rational log brackets and B020's grid rounding. For $F$ one can always use the underlying probability's monotonicity at the right endpoint. In the order $.112,.175,.21$ the upper sums are $.13716394,.00852823,.01344938$ within $.000002$.

**Limit.** A large population with no such small pair can be entirely composite. Even on the smaller restricted sample, the remaining three-factor count and Möbius imbalance are not paid. No effective threshold or positive prime-pair lower bound is claimed.
