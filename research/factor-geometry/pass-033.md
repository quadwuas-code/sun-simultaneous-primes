# C033: A moving-root collision bound reaches thin families; a separate triple-shape debit

**55/100 (+0), jointly checked.** Use [C032](pass-032.md)'s exact high half: $n/2<k\le n$, $p=n+k$ prime, $Q=n+k^2$, $A=n^{.08}$, $W_A=X'V(A)$. All P3 counts below are squarefree $Q$ with **at most** three prime factors, $P^-(Q)\ge n^c$, so they lie in $\mathcal R$. No $\mathcal H_K$ assumption. Neither statement proves simultaneous primality or treats every sufficiently large input. The two exceptional sets are different.

## C2: a collision argument for thin exceptional sets

In [C031](pass-031.md)'s moving-root bound replace $O(Y^{\theta+\epsilon})$ by
$$O(Y^{2\theta-1+\epsilon})\qquad(1/2<\theta<1,\ \epsilon>0).$$

Keep C031's primitive split. The small conductors are already paid uniformly; for the rest put $Z_{d,a}=\max_{Y<n\le2Y}|E_n^>(d,a)|$. There we proved
$$\sum_{d\le Y^\theta}\sum_a^\times Z_{d,a}^2\ll Y^{1+\theta+o(1)},$$
with squarefree $d$. Let $S$ be the bad inputs for the large-conductor part with threshold $Y/(\log Y)^{A_1}$, $s=|S|$, and let $N_{d,a}$ count $n\in S$ with $(a-n)^2+n\equiv0\bmod d$ for a unit $a$. The key improvement is
$$\sum_{d\le Y^\theta}\sum_a^\times N_{d,a}^2\le Y^{o(1)}(sY^\theta+s^2).$$
Indeed for each $d$ group $S$ by residues $b=n\bmod d$, with multiplicities $s_b$. Each $a$ involves at most $\tau(d)$ such classes by the monic quadratic in $b$. Cauchy bounds the square by $\tau(d)\sum_b s_b^2$ over the related classes; each $b$ occurs in at most $\tau(d)$ sums by the monic quadratic in $a$. Now $\sum_d\sum_b s_b^2$ counts diagonal pairs at most $sY^\theta$ times and each off-diagonal pair $n,n'$ at most $\tau(|n-n'|)=Y^{o(1)}$ times.

By Cauchy applied to $\sum_{d,a}\tau(d)^{B_1}N_{d,a} Z_{d,a}$,
$$
 s^2 Y^{2-o(1)}\le Y^{1+\theta+o(1)}(sY^\theta+s^2).
$$
Since $\theta<1$ the last term can be absorbed. This proves the improved exponent, **without any split-prime profile assumption**.

### Consequence for P3 on the actual inputs

For both lines in the table, outside $O(Y^{1/2-\delta'})$ integers $Y<n\le2Y$ for some absolute $\delta'>0$, the P3 count exceeds the specified lower times $W_A$. In each **fixed squarefree family** $n=mr_0^2$ only the tabulated moving-root exceptions are needed. These are $o_m(\sqrt Y)$, whereas the family has order $\sqrt{Y/m}$ inputs in the interval.

| $\theta$ | $c$ | $b$ | C032 $J$ | $K$ | $m$ (weight) | lower in $W_A$ | moving-root exceptions |
|---:|---:|---:|---:|---:|---:|---:|---:|
| .734 | .135 | .723 | .69970132 | 1.18960772 | .00514477 | .002 | $O(Y^{.470})$ |
| .739 | .135 | .730 | .69924436 | 1.19840106 | .02261461 | .010 | $O(Y^{.480})$ |

Use the improved bound with level exponent $\theta+.0005$ and $\epsilon=.001$ to cover $n^\theta$. C032's 10,000-cell certificate gives the displayed values on ordinary inputs. The $O(\log Y)$ exceptional **kernels** from [B017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-017.md) cannot simply be counted at the cost of $O(\sqrt Y\log Y)$ if we want the stronger global assertion.

Instead, off the moving-root exceptional set, all $m\le n^\delta$ for some absolute $\delta>0$ also satisfy the two P3 bounds. Otherwise one can extract failures with $m=n^{o(1)}$. By [B023](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-023.md), B2, the limit profile has $0\le h\le1$ and the $.9885 W_A$ rough lower and canonical normalizer lower bounds still hold. In C032's subtraction to reach $n^c$ retain the telescope $\sum_{A\le q<n^c} f_q V(q)=V(A)-V(n^c)$ exactly over primes. For the excess $1/F-1$ use $V(q)/V(n^c)\le c/\log_n q+o(1)$ and the prime measure at most $du/u$. Thus the resulting normalized lower is at least
$$
 1-(1-.9885)c/.08-\big[J-(c/.08-1)\big]=.9885c/.08-J .
$$
The marker upper $K$ only uses $h\le1$ and the normalizer lower, and $V(n^c)/V(A)\ge.08/c-o(1)$ is in the right direction. Hence the same strict bounds hold, a contradiction. Each remaining exceptional kernel $m>Y^\delta$ contributes $O(1+Y^{1/2-\delta/2})$ inputs. Taking $\delta'=\min(.019,\delta/3)$ suffices. The proof does not specify $\delta$.

## C1: repricing *all three actual marks* kills the large-minimum triple shape on most inputs

Separately, on the ordinary C032 sample, a survivor with **exactly three** factors can be forced to have a smaller least prime than in C032, while retaining P3 mass. Semiprimes are **not** required to avoid C032's strip in this new test.

| $\theta$ | $c$ | $b$ | $\alpha$ | $B$ | initial P3 lower | lower after deletion | exceptions |
|---:|---:|---:|---:|---:|---:|---:|---:|
| .949 | .120 | .934 | .35 | .880 | .181 | .0145 | $O(Y^{.900})$ |
| .989 | .118 | .974 | .27 | .935 | .194 | .0055 | $O(Y^{.980})$ |

All lower bounds are in units of $W_A$. Use the preceding collision estimate with the same $.0005$ level reserve and $.001$ exponent slack, absorbing B017's $O(\sqrt Y\log Y)$ exceptional inputs. No thin-family inference for this section.

Apply the P3 weight $w$ of C032 at the indicated parameters. Its total normalized lower before deleting triples is $m_A=(.08/c)[(4-2/b)U-K]$. Every triple with all primes at least $n^\alpha$ pays at least $1-O(1/(n\log n))$ via the sum of **additional** charges
$$
 g(u)=\frac{(B-u)_+}{3B-2},\qquad u=\log_n\ell,\quad \ell\mid Q.
$$
Indeed the sum is at least $(3B-\log_nQ)/(3B-2)$, and $Q\le n^2+n$. Its original $w$ is at most 1. To price the deletion we can therefore use all $\ell$ in $[n^\alpha,n^B]$ dividing $Q$ on the $n^\alpha$-rough sample. Non-triples in this upper bound only increase the cost. Sieve each actual prime-marked row to $n^\alpha$ at radius $n^{(\theta-u)/2}$ as in C032. The marker remains the largest prime of the grouped modulus; when the radius is below the cutoff the normalizer still uses $F$ with argument below one. The normalized limsup of the debit is at most
$$
 D=\frac{.08}{\alpha}\int_\alpha^B \frac{g(u)}{uF((\theta-u)/(2\alpha))}\,du .
$$
C032's bound $w\le4-2/b+o(1)$ gives a surviving liminf at least $(m_A-D)/(4-2/b)$, since nonpositive weights can be dropped.

| $\theta$ | $J$ | $K$ | $m_A$ | $D$ | retained lower before rounding down |
|---:|---:|---:|---:|---:|---:|
| .949 | .50294716 | 1.31426611 | .33791090 | .31080081 | .01458573 |
| .989 | .47779883 | 1.34878104 | .37922931 | .36837511 | .00557595 |

Reproduce with C032's 10,000 equal cells per integral; in $D$ use $g(u)/u$ at the left endpoint and the normalizer lower at the right. Values within $.00000002$. In the second line every remaining triple has smallest exponent in $[.118,.27)$ and largest exponent above $.8649$ for sufficiently large inputs, by summing to $2+o(1)$. The first line instead gives $[.12,.35)$ and largest above $.8249$. Surviving rows could all be semiprimes or these remaining triples. No parity gain is assumed.
