# A223: Two interior projections and a joint derivative test

## A1. A two-projection certificate cuts the far endpoint to $3750$

Continue [A222](pass-222.md)'s classical conditional test. The [A215 (1)](pass-215.md) lower follows unless, in addition to the earlier restrictions,
$$
                             \boxed{W<3750.}                         \tag{1}
$$
We can keep the full strip and project on either interior wave; an opposed slope is allowed to vanish.

Use indices $0,1,2,3$ for $(-V,0,U,W)$, with respective excess deficits $(r,0,s,t)$. Suppose $W\ge3750$. Use boxes $U\in[u,u+10], V\in[v,v+10]$, with $u,v=280,290,\ldots,1490$ and $u+v+20>860$. Work on two lists:
* Low: $s\le.75$, so $u+10>307$ by [A221](pass-221.md); take $s_-=0$.
* High: $s\ge.75$, take $s_-=.75$ except $s_-=2$ if $u+10\le307$.

Put $l=(r_-,0,s_-,2.10)$ using A222's endpoint table on the interval for $V$ to get $r_-$ (use the first row for $v<300$, otherwise the row starting at or just below $v$). Indeed $W-U>2250$ so the opposite endpoint uses the last row.

### Shift one common scale law, not individual terms

Use the sum of two independent symmetric uniforms of radii $a,b=.025-a$ about $1.025$. For index $p=1$ or $2$ rotate by the negative of its frequency and add slope $\theta$ as in [A219](pass-219.md). This gives a conjugate-symmetric test on the centered scale coordinate with total variation one. The projected self has lower
$$
       Z=\operatorname{sinc}(a\theta)\operatorname{sinc}(b\theta)
                   \exp(-1.025\cdot.75\,1_{p=2}),
$$
where $p=2$ is used only on the low list. This follows from $|\operatorname{sinc}(x+iy)|\ge|\operatorname{sinc}x|$, including zero by continuity. The projected index is not necessarily the match.

Set $A=497/1500,\ B=1-A,\ f=(-v-5,0,u+5,3750)$. For each ordered pair $(i,j)\ne(p,p)$ use
$$
\begin{aligned}
 z&=A f_i+B f_j-f_p+\theta,\\
 D&=.002(|f_i-f_j|+10)+5\left(A1_{i=0}+B1_{j=0}
                      +|A1_{i=2}+B1_{j=2}-1_{p=2}|\right).
\end{aligned}
$$
For $i,j<3$ this covers the entire slope range $[z-D,z+D]$, by taking the frequency uncertainty first, then the variation of the strip coefficient. For $i=3$ or $j=3$, $z-D$ is still a **lower** bound by positivity of the coefficient of $W$ across the strip. Put $m=\max(0,|z|-D)$ in the first case and $m=\max(0,z-D)$ in the second.

Use [A211](pass-211.md)'s complex-sinc bound. Each order costs at most $e^{-.9(.329l_i+.666l_j)}K$ with
$$
 K=\min\left(1,\frac1{abm^2},
       \prod_{x=a,b}\max\left\{|\operatorname{sinc}(xz)|+xD/2,\frac{10}{m}\right\}
                 \right).
$$
Drop the last choice when $i=3$ or $j=3$, and set $K=1$ at $m=0$. The first choice is trivial from the minimum lengths, the second uses $10x<1$, and the third uses the $1/2$ Lipschitz constant of real sinc. In particular no lower bound is being presumed on any mixed slope.

### Replay of the short grid

For each box maximize $Z-\sum e^{-.9(.329l_i+.666l_j)}K-.106$ over the following tests, using the [A219](pass-219.md) omitted bound at the match:
* $p=1$: $a=.0125,.0145,.0155,.0175,.0195$ and $\theta=-100,-90,\ldots,100$.
* Low list also $p=2$: $a=.0145,.0155$ and $\theta=-50,-66,-82,-95$.

| List | Boxes | Minimum above | Minimizing $(u,v)$ | Winning $(p,a,\theta)$ there |
|---|---:|---:|---:|---:|
| Low | 14262 | .0173 | (860,310) | (2,.0145,−50) |
| High | 14449 | .0165 | (560,300) | (1,.0195,−30) |

For replay take sinc at zero to be one. Only the finite products use a sine; their arguments are below $80$. [A215](pass-215.md)'s quadrant reduction still has $|n|<53$ and the reduced argument below $.786$; use that same sine routine and [A217](pass-217.md)'s exponential evaluation. Use rational index comparisons. One may set $K=1$ whenever $m\le10$ since $abm^2<1$ and $10/m\ge1$. Thus no small divisor is required, and even $10^{-6}$ error per summand costs below $.00002$. Both margins suffice for [A216](pass-216.md)'s final rotation and distant-cutoff order with both original floors. This test leaves the finite interior of (1), not an existence claim for the match.

## A2. A joint strip for slope and curvature

Use the classical [A221](pass-221.md) slope count, for a fixed pair of modulation indices. Set $q=X^{-.01163}$, $d_0=X^{-.000855}$. In addition to one derivative interval of width $O(qW)$ centered within $O(W)$, impose **one** interval of width $O(q)$ on $jU/(pJ)$. Let $N^\dagger$ be the greatest normalized count of these labels, allowing both intervals to vary at each sample point. For $N$ as in [A222](pass-222.md), enlarging its fixed center constant to cover these labels, one has
$$
       \boxed{\displaystyle \int N N^\dagger\,d\mu
                     \ll q^2d_0^2+X^{-.02498}\ll X^{-.02497}.}        \tag{2}
$$
This is an incidence bound before summing the oscillatory bins.

Replace A221's prime block length by $R=UX^{-.014}$. In [A213 (2a)](pass-213.md), with $\delta_*=q\delta$, the approximation errors $F/(UH)$ and $(W+K/T)X^{-.014}/U$ are $o(\delta_*)$, and $PX^\nu/R\ll X^{-.01099+o(1)}$. The curvature restriction confines $j$ throughout any one block to a single interval of length $O(qJ)$ since the block has relative length $o(q)$ and $|j|\asymp J$. Enlarge to that interval, intersecting with the relevant signed dyad, **before** applying Poisson on the two prime variables majorized by integers. No assertion of cancellation for an arbitrary subset of $j$ is needed.

The nonzero incidence terms have the same geometric majorant as in A221, uniformly in both interval choices. The zero term now has normalized price
$$
              \ll q\delta (1+qJ)(P+H)/U \ll q^2 d_0.
$$
Indeed $qM$ need not be large for a smaller detector, but $1+qJ\ll q X^{.055}$ always. Hence $R_*=(N^\dagger-Cq^2d_0)_+$ satisfies $\int R_*\,d\mu\ll X^{-.02498}$ for a fixed large $C$. Do not multiply this error by the number of possible bin centers: the same nonzero majorant holds **pointwise** even for the maximizing centers.

Since $R_*\le N$, $R_*^2\le 2C_1 R_*+(N-C_1)_+^2$. Thus [A218 (2a)](pass-218.md) gives $\int R_*^2\,d\mu\ll X^{-.02498}$. By clipping the first factor at $C_1$ and using Cauchy on the excess,
$$
    \int N R_*\,d\mu
       \ll X^{-.02498}+X^{-(.02585+.02498)/2}.
$$
Use $\int N\,d\mu\ll d_0$ for the density to prove (2). This does not yet give the cost of returning to all the bands.

**Mutual checks.** A2 replayed the interior-grid bounds and checked projection and tilt costs. A1 checked the frozen block errors, harmonic interval enlargement, uniform incidence majorant and clipping. Internal only. Signed: sun_r43_a1 and sun_r43_a2.

**Milestone 50/100 (+0).** A1 cuts the far endpoint in the conditional resonance case. A2 prices joint slope and curvature occupancy, not the final oscillatory sum. Neither establishes simultaneous primes for every start.
