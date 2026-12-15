# C108: Overlapping square frequencies and stronger four-position separation

**55/100 (+0).** At a shared intermediate frequency the two large square sums have restricted overlap, reducing the surviving Gram ceiling outside a paid set. On the different longer window one can impose stronger separation even on the three anchors alone. Both signed estimates remain open.

## C1. Two large square sums cannot overlap freely at the shared frequency

In the exact [C105 handoff](handoff-105.md) kernel and Gram integral, set $t=\xi-\zeta$ modulo one. We obtain a bound with **one exceptional function of the outer difference**, uniform over the input frequency:
$$
 \boxed{\displaystyle
 |G(\xi,\zeta)|\le X^{1.502+o(1)}+D(t),\qquad
 D\ge0,\qquad \|D\|_4\ll X^{1.334+o(1)}.}                                 \tag{79}
$$
In particular all pairs with $|G|\ge X^{1.503}$ now cost $\ll X^{1.827+o(1)}$ in the absolute integral against the two original $f_*$ factors. The common $\eta$ is essential: the two square sums are sampled at $\delta=\xi-\eta$ and $\delta-t=\zeta-\eta$, not at independent differences. We do not claim pointwise $X^{1.502+o(1)}$ without the exception.

### A local majorant with small high Fourier coefficients

As in the C105 handoff, take a reduced approximant $a/q$ to $\delta$ at length $H$, and group $q\max(1,H^2|\delta-a/q|)$ dyadically at $U$. On the retained support $X^{.368}\ll U\le H$ and $|S(\delta)|\ll HL/\sqrt U$. Write $\Omega_U$ for these differences restricted to $\|\delta\|\le1/(4h)$.

Put $F_N(x)=|N^{-1}\sum_{j=0}^{N-1}e(jx)|^2$ and
$$
 A_U(x)=C F_h(x)\sum_{q\le 2U}\sum_{a\bmod q}^{*} F_{N_q}(x-a/q),
 \qquad N_q=\lfloor qH^2/(8U)\rfloor.
$$
For an absolute constant $C$ this majorizes $1_{\Omega_U}$ by the sine formula. The unlocalized sum is $O(L)$ pointwise: at $q\asymp Q_0$ distinct reduced centers are separated by $\gg Q_0^{-2}$ and $1/N_q\ll U/(Q_0H^2)\ll Q_0^{-2}$. Use $F_N(x)\ll(1+N\|x\|)^{-2}$ and sum the groups. The unlocalized sum has zero-frequency coefficient $\ll U^2/H^2$ and, at $0<|l|\ll X$, coefficient
$$
 \ll\sum_{q\le 2U} \frac{U}{qH^2}\sum_{d\mid(q,l)}d
 \ll X^{o(1)} U/H^2.
$$
Indeed opening the coprimality condition by inclusion-exclusion gives the displayed bound for the reduced numerator sum at $l$. There are no coefficients beyond degree $O(X)$. The coefficients of $F_h$ are nonnegative, sum to one, are at most $1/h$ and vanish for $|l|\ge h$. As $U\gg h$, we obtain
$$
 |\widehat A_U(l)|\ll X^{o(1)}
 \begin{cases} U^2/(hH^2),& |l|<h,\\ U/H^2,& |l|\ge h,\end{cases}
 \qquad \|A_U\|_2^2\ll X^{o(1)}U^2/(hH^2)
$$
using the supremum and mean for the last bound.

### The overlap, and the two different moments of the block product

Let $V$ denote the corresponding scale for $\delta-t$. Majorize the overlap by $\int A_U(\delta)A_V(\delta-t)d\delta$. Its frequencies $|l|<h$ cost $\ll X^{o(1)}(UV)^2/(hH^4)$; write $E_{UV}(t)$ for the modulus of the rest. By Parseval and the high-frequency bound on just the first factor,
$$
 \mu=\operatorname{meas}(\Omega_U\cap(t+\Omega_V))
 \ll X^{o(1)}(UV)^2 X^{-2.240}+E_{UV}(t),\qquad
 \|E_{UV}\|_2\ll X^{o(1)}\frac{UV}{\sqrt h\,H^3}
 \ll X^{-1.620+o(1)}UV .
$$
In the corresponding part of $G$ the two $P_h$ and two $S$ factors cost $\ll X^{1.480+o(1)}/\sqrt{UV}$. On the common support the integral of $|Q(\xi,\eta)Q(\zeta,\eta)|$ is bounded by
$$
 X^{o(1)}\min(X^{.500},\,X^{.664}\sqrt{\mu})
$$
using [C101](pass-101.md)'s second moments and [C107 (77)](pass-107.md)'s fourth moments respectively. All inner exclusions are retained. For the main part of $\mu$ use the geometric mean of the two estimates; for the error use just the second, by $\min(a,b+c)\le\min(a,b)+c$ for nonnegative quantities. The resulting main bound is
$$
 \frac{X^{1.480+o(1)}}{\sqrt{UV}}
 X^{(.500+.664)/2}\big((UV)^2X^{-2.240}\big)^{1/4}
 =X^{1.502+o(1)}.
$$
The remaining function is bounded by $X^{2.144+o(1)} E_{UV}(t)^{1/2}/\sqrt{UV}$, of fourth norm $\ll X^{1.334+o(1)}$. Summing these functions over the logarithmically many groups proves (79).

On $|G|\ge X^{1.503}$ we have $D(t)\ge |G|/2$ eventually. Thus each row and column there costs $\ll X^{4(1.334)-3(1.503)+o(1)}=X^{.827+o(1)}$. More generally, on any slice of measure $m$ in a row or column the cost is
$$
 \ll X^{1.502+o(1)}m+ X^{1.334+o(1)}m^{3/4}.
$$
Accordingly [C106 (75a)](pass-106.md)'s outer exclusions may now use $X^{-.548}$ and $Z=X^{.346}$, since the measure on the support is $\ll X^{-.548+o(1)}$. Using $\|f_*\|_2^2\ll XL^2$ and twice the product bounded by the sum of squares gives the asserted high-value cost and $X^{1.954+o(1)}$ for the enlarged exclusions. This reduces the **signed** Gram test; no upper on the remainder or hit at the square is inferred.

## C2. Remove all short relations, even those omitting the exterior slot

Use any of [C107 (78)](pass-107.md)'s 16 balanced splits. Keep its actual $16x$, positive records, $16y$, $C_4$, separation $B=\lceil X^{.02485}\rceil$ and large shared prime rule. Increase the resonance cutoff to $R=\lfloor X^{.0471}\rfloor$. Call an anchor triple admissible if it satisfies the shared prime rule internally and
$$
 \left|\sum_{i=1}^3(a_iQ_i+b_iP_i)\right|>R
$$
for every **nonzero coefficient vector** of integers with $|a_i|,|b_i|\le R$. Individual pairs may vanish. Require the identical four-position test and the shared prime rule on the full tuple; call it admissible as well. Write $w=r_{1 k_1}r_{2 k_2}r_{3 k_3}$. Define
$$
 \mathcal V_*=\sum_n\left(\sum_{\rm admissible\ tuples}w\,16 y_{k_4}
                      -C_4\sum_{\rm admissible\ triples}w\right).
$$
Here and below the slots are always in their respective eligible samples on that start. For every fixed $\epsilon>0$,
$$
 \boxed{|\mathcal V_*-\mathcal H|\le\epsilon\mathcal H+
                  O_\epsilon(X^{1.0497+o(1)}M^2).}                           \tag{80}
$$
The larger cutoff thus works for every slot pattern, now including relations on just the training anchors. Notice the **same triple restriction in the debit**. The one-sided $X^{1.0498}M^2$ upper remains open, equivalently to the original corrected moment. These restrictions are not statements about independent prime events.

### Singleton-safe price for the shorter relations

Fix a start and put $U=(S_n)_++E$, $E=L^2\sqrt{MB}$ as in C107. Every anchor mass is $\le U$ and $|S_4|\le 2U$ (for the latter it suffices to consider $S_n\ge-E$; otherwise all anchor sums vanish). All individual weights are $O(L)$. Before restrictions the expression on this start is $A_1 A_2 A_3 S_4$. Remove forbidden **triples first** from both terms, retaining the signed sum $S_4$, not the absolute mass $O(ML)$.

For a relation with $d\le3$ active slots, i.e. $(a_i,b_i)\ne(0,0)$, take one active slot $j$ to be inserted last; if the exterior participates, take $j=4$. For fixed other offsets the number of forbidden $k_j$ is
$$
 \ll (R^5+R^6/B)\log R .                                                    \tag{80a}
$$
Unless $d=3$ with all quadratic coefficients nonzero, use C107's monotonicity count: one last entry per coefficient choice when $a_j\ne0$, and $O(1+R/|b_j|)$ otherwise. There are at most five free coefficients in this case, summing over the finitely many patterns.

In the remaining case fix all three quadratic coefficients, the other offsets and $b=\sum b_i$ over the active slots. The relation forces
$$
 \big|\sum a_i Q_i+bP_j\big|\ll RM
$$
since each omitted difference $P_i-P_j$ is $O(M)$. The left polynomial before taking modulus is monotone with spacing $\gg |a_j|M$, so there are $O(1+R/|a_j|)$ possibilities. For fixed $k_j$, substitute $b_j=b-\sum_{i\ne j} b_i$. The remaining linear expression has coefficients $k_i-k_j$ of modulus $>B$. Fix one remaining coefficient $b_i$; there are $O(1+R/B)$ choices for the other to land in the original interval of length $2R$. Summing over $a_j$ and the other parameters gives $O(R^5(1+R/B)\log R)$, as in (80a).

Consequently the shorter relations, either on the triple with signed free slot four or involving that slot inserted last, cost at most
$$
 X^{o(1)} U^3 (R^5+R^6/B).
$$
Here and in (80a) allow factors $X^{o(1)}$ for logarithms. The large common primes cost $\ll U^3 BL$ by the same insertion bound with the C107 degree. For a relation on all four slots with **at most one** quadratic coefficient, (80a)'s first, direct count still applies with $j=4$ and at most five parameters.

### Two or more quadratic phases among four active slots

Give each anchor its record weight and the fourth entry weight $16|y|$. Denote their total masses by $W_i$; thus $W_i\le U$ for anchors and $W_4\ll ML$. For fixed coefficients form their weighted exponential sums $F_i(\xi)$ at integer frequencies $a_i Q_i+b_iP_i$. When $a_i\ne0$,
$$
 \int_0^1 |F_i|^4\ll X^{o(1)}W_i^2 .
$$
Indeed each nonzero difference of two frequencies has $X^{o(1)}$ ordered representations by factoring $(k-l)(a_i(k+l)+b_i)$ as in [C096](pass-096.md). Its weighted mass is at most $X^{o(1)}$; sum over all differences once more. The zero difference has only equal entries, contributing $O(L^2 W_i^2)$ after squaring.

Pair the four slots with at least one quadratic per pair. For two quadratic slots Cauchy gives $\int |F_iF_j|^2\ll X^{o(1)}W_iW_j$. For a quadratic $i$ paired to linear $j$, the bound holds with the additional factor $1+R/|a_i|$. In fact equality of the two sums of frequencies forces the quadratic offsets to differ by $O(R/|a_i|)$ since the linear difference is $O(RM)$. Fix one offset of each type; each remaining quadratic choice determines the other linear entry, costing $O(L^2)$ in weight.

Apply orthogonality at each integer right side in $[-R,R]$ and Cauchy between the pairs. Summing the square-root losses over each applicable $a_i$ costs $O(R)$, since $\sum_{a=1}^R\sqrt{1+R/a}\ll R$. With at most eight coefficients and one right side, the total removed mass is
$$
 \ll X^{o(1)} R^9 (U^3 M)^{1/2}.
$$
Together the bounds above cost at most $\epsilon U^4$ plus
$$
 O_\epsilon\big(X^{o(1)}[B^4+R^{20}+R^{24}/B^4+R^{72/5}M^{4/5}]\big)
$$
by Young. The last exponent is $14.4(.0471)+.8(.52501)=1.098248$, and the preceding three are smaller. All fit $X^{1.0497+o(1)}M^2$ **after** summing over starts. Use $U^4\ll (S_n)_+^4+E^4$, and C107's unrestricted comparison with divided $\epsilon$, to prove (80). The remaining exterior still has to be controlled on actual arithmetic values, including possible suppressed rows.

**Mutual checks.** C2 checked the local majorant, reduced numerator sum, Parseval and Gram exponents. C1 checked the signed free-slot price, coefficient counts, weighted energies and fourth-power budget; the held-out sum bound uses $2U$ on slightly negative starts. These are internal checks, not external validation.
