# A227: Actual-strip square means and thin incidence at the wider band

## A1. Recover both slot budgets on the original strip

Retain [A226](pass-226.md)'s notation and [A225](pass-225.md)'s classical hypothetical match. In [A200 (1)](pass-200.md) use the smaller increment
$$
 f(v)=8+(25/8)\log\min(v,v_0)+(25/16)\max(0,\log(v/v_0))
$$
above the central deficit $\Delta$, unique by [A213](pass-213.md). Let $\mathcal O$ be all entries in the fixed cutoffs other than the match and the competitors under this new ceiling (including equality as competitive). Put $S(w)=\sum_{\mathcal O}e^{(-d+D+i\tau)w}$. Uniformly on the actual slices,
$$
 \boxed{\displaystyle
 (E_y|S(x)|^2)^{1/2}<p=.03395,\qquad
 \sum_{\mathcal O} e^{-.65(d-D)}<q=.00057 .}                    \tag{1}
$$
In particular the long-slot RMS is also below $q$. This does not assert pointwise control of the short slot by $p$.

For $|\tau|\le10^4$ use [A219](pass-219.md)'s match-centered subtraction: the sum of $e^{-.32(d-\Delta)}$ over those omitted entries is below $129.15 e^{-2.56}(.00339957)<.03395$. All have $d-\Delta>12.4$ by A213 and the ceiling. Thus their short and long charges are at most $.03395 e^{-.005\cdot12.4}$ and $.03395 e^{-.33\cdot12.4}$ respectively. In the far part $F$ use A226's bin bounds $B a_m$, $B=.0000673$, $a_m=13/(13+m)\ge1/(1+.08m)$, for the sums of $e^{-.325(d-D)}$. The extra $.325$ for the long factors gives a total far charge at most
$$
 2B e^{-.325 f_0}(1.000113)\sum_{m\ge0}a_m^2<3\cdot10^{-8},
$$
since $.325(25/16)>1/2$. This proves the long bound including both wings.

For the short square, on one wing pair two bins $k$ apart. Each pair of entries costs at most the product of its short bounds times $w_k$, where $w_0=w_1=1$ and $w_k=\min(1,1.25/(k-1))$ for $k\ge2$. Indeed the phase now has **difference** frequency with **sum** damping; apply A226's antiderivative to the same slice. Write $C_k=\sum_{m\ge0}a_m a_{m+k}$. Then $C_0\le14$ by integral comparison, and for $k\ge1$
$$
 C_k\le C_0,\qquad
 C_k=169(H_{k+12}-H_{12})/k\le169\log(1+k/12)/k .
$$
The wing square divided by $B^2$ is therefore bounded by
$$
 \begin{aligned}
 C_0+2\sum_{k\ge1}w_kC_k
 &\le14(1+2(1+1.25H_{12}))\\
 &\quad+2(1.25)(169)(14/13)
 \left(\frac{\log(25/12)}{13}+\frac{\log(25/13)}{12}\right)<202.
 \end{aligned}
$$
Here $k\ge14$ uses $1/(k-1)\le14/(13k)$ and the integral of the decreasing $\log(1+t/12)/t^2$ from $13$ to infinity. By the norm triangle inequality the total short RMS is at most
$$
 .03395e^{-.005\cdot12.4}+2B\sqrt{202}<.03383 .
$$

For any leading short and long sums $P,Q$ in this same normalization the mixed error in the product mean is at most
$$
 p(E_y|Q|^2)^{1/2}+q(E_y|P|^2)^{1/2}+pq.
$$
This includes far against far, by Cauchy on the actual strip, and works also after a probability average in $y$ with the corresponding joint norms. It does not yet supply the leading comparisons, a matching zero or an every-start result. Both original $.0005$ floors are unchanged.

## A2. Joint incidence on the retained cells

At [A226](pass-226.md)'s new scales put $q=X^{-.01496}$ and $R=UX^{-.019}$. For a fixed modulation pair use [A223](pass-223.md)'s greatest normalized count $N^\dagger$ over one derivative interval of width $O(qW)$ centered within $O(W)$ and one interval of width $O(q)$ for $jU/(pJ)$ at each sample point. Classically, for a sufficiently large fixed $C'$,
$$
 \boxed{\displaystyle\int(N^\dagger-C'q^2d_0)_+\,d\mu\ll X^{-.02498}.} \tag{2}
$$
Both centers can vary with the sample point and entry. This is a first moment, not a square.

Indeed [A213 (2a)](pass-213.md)'s frozen-intercept test still holds with $\delta_*=q\delta$. Before division by $U$ the two errors are bounded by $O(F/H)$ and $O((W+K/T)X^{-.019})$, of exponents at most $.1734$ and $.185$, both below $qW=X^{.18665}$. The relative block length is $o(q)$ and $PX^\nu/R\ll X^{-.00599+o(1)}$. Thus, as in A223, enlarge the allowed $j$ on each prime block to a single interval of length $O(qJ)$ intersected with the signed dyad **before** applying Poisson. The resulting incidence frequency zero has pointwise normalized cost
$$
 \ll q\delta(1+qJ)(P+H)/U\ll q^2d_0,
$$
since $1+qJ\ll qX^{.055}$ even for small $J$ and $(P+H)/U\ll X^{-.025+o(1)}$. This nonzero density is not the constant detector mode of A226.

For the remaining frequencies the absolute geometric bound in [A221](pass-221.md) is independent of both centers. Its reduced-determinant count up to $P$ and consecutive block count beyond $P$ apply since $P\gg T$, $PX^\nu/R=o(1)$ and $F/(VP)=o(1/H)$. Their combined cost is
$$
 \ll X^{o(1)}\frac P U\big(X^\nu+\delta_*(1+TV^2/x)\big)\ll X^{-.02498},
$$
using $\delta TV^2/x\ll X^{-.00239+o(1)}$. This proves (2), without summing separate errors over possible bins. In particular on $N\le 2Cd_0$ from A226, $q^{-1}\int N N^\dagger\,d\mu\ll qd_0^2+q^{-1}d_0 X^{-.02498}\ll X^{-.00506}$, with the integral restricted to those cells.

**Mutual checks.** A2 independently checked the short-square bin correlations, long-slot tail and Cauchy transfer. A1 checked the frozen-intercept widths, integer block and dyad enlargements, zero-incidence density and integrated error. Internal only. Signed: sun_r44_a1 and sun_r44_a2.

**Milestone 50/100 (+0).** A1 pays both omitted slot means under the smaller conditional curve. A2 pays thin incidence on the retained cells at the wider band. No every-start conclusion.
