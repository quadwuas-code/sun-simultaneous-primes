# B148: An adaptive hidden split and real-factor brackets from the reflected integer

**R28. Team B 45/100 (+0).** The new six-list model exceeds .07280 with every all-visible cap, not yet every mixed cap. Transposed actual-pair counts retain both real signs and remove the suppression loss in the fixed-cell sparse-set estimate. These are internal results, not a bound on the universal six-factor bill or the requested full parity.

## B1. An adaptive hidden triple that preserves the complete low law

Use [B144](pass-144.md)'s harmonic parent and [B143](pass-143.md)'s caps. Here is a new parent whose full visible law is unchanged and whose weighted six-factor far limit is **above $.07280$**. In this pass we verify every residual cutoff $v\ge.06$ for **all-visible marks**. Tests marking a hidden prime too are separate and still need verification. Nothing here is a count of actual integers.

For $j$ visible entries of sum $t$, set $U=2-t$. Call the list selected if all entries are below $.499$ and either all are at least $.070$, or precisely one is in $[.060,.070)$ and all others are at least $.075$. This ensures the pair and triple constraints up to null boundaries. Keep [B145](pass-145.md)'s default rule: leave a fully visible row alone; otherwise use one hidden entry except at $j=5,U>1$, when we use two. Override it as follows:

* At $j=4$ on selected lists with $1<U<1.497$ use two hidden entries with excesses above $.5$ equal to $U-1$ times the two proportions of B145, uniform on $[.4,.6]$ and complementary.
* At $j=3$ on selected lists put $S=.5-t$ and $y$ the largest visible exponent. Use a three-hidden stratum **of density**
$$
 q_3=\frac{.104}{1+1.02S}
 \quad\text{if}\quad S>0,\qquad S\ge .65(S+y)^3,                     \tag{4}
$$
zero otherwise. Densities are relative to the unordered visible harmonic measure as in [B147](pass-147.md). This is possible by thinning: the available density is at least $.105(1+\log(2U-1))/U>.104$ for $1.5<U\le1.79$. Use [B145](pass-145.md)'s permuted triple before affine rescaling, now mapping its coordinates by $z\mapsto1/120+.65z$. Each resulting $Z$ is uniform on $[1/120,79/120]$, the sum is one. Use the three hidden exponents $.5+SZ$. Thus (4) removes precisely the dangerous approach to $S=0$ at large $y$, not a constant fraction of every configuration.

The six-lists have no exact subset sum 1 with positive mass by the same marginal continuity and complementary-subset argument as B145. The weighted bill therefore passes to the limiting far test. The two larger subset conditions follow whenever weight is positive.

### Directed lower sum

At orders $j=3,4,5,6$ respectively the contributions exceed
$$
                  .02997,\quad .03205,\quad .00981,\quad .00097 .
$$
Here are reproduction details using [B143](pass-143.md)'s integer lower recurrence at $N=2000$, scale $D=10^9$. Form $L_j$ with first inner index $140$, last $997$, and $L'_j$ with first $150$, last $997$. Use
$$
 G_j[k]=L_j[k]+\sum_{i=120}^{139}
       \left\lfloor\min(L'_{j-1}[k-i],L'_{j-1}[k-i-1])/(i+1)\right\rfloor
$$
with zero out of range. This is the selected-list lower, including all choices of the single small entry. At $j=6$ use $.105 G_6[4000]/D$. At $j=4,5$ use the [B144](pass-144.md) lower sum: $0\le k<N(j-2)/2$, $u=2-k/N$, add
$$
 \frac{G_j[k]}{ND}\,(7-j-u/.499)_+\,
   \frac{.105(1+\log\max(1,2(u-1/N)-1))}{u}.
$$
For $j=3$ replace the last factor by $.104/(1+1.02(u-1.5))$ and modify $G_3$ as follows. Put $s=.5-(k+1)/N$. For $120\le i\le k-239$ with $.65(s+(i+1)/N)^3\ge s$, subtract
$$
       \left\lceil\frac D i\frac{\log((h-.06)/.06)}{l}\right\rceil,
 \qquad l=(k-i-1)/N,\quad h=(k+1-i)/N ,
$$
then clip the result at zero after all subtractions. Indeed $S-.65(S+y)^3$ increases with $S$ here for fixed $y$ ($S+y\le.5$), so these cells cover all violations. Mark any violating coordinate and integrate the two remaining entries by the unrestricted pair convolution $\log((z-.06)/.06)/z$ for $z\ge.12$. This may overcharge a list, safely. The sixteen-term lower and upper log rules of [B141](pass-141.md) suffice.

### Every cutoff on all-visible marks

Let $r$ visible marks have sum $t'<1$. If $v\le.5$ the unmarked cutoff event depends only on the visible list. Its **full** projection is at most $C T_v(2-t')\le .11(.57)/v$ by [B144](pass-144.md), with $T_v$ its harmonic parent series at floor $v$. This suffices for $t'>.5$. For $t'\le.5$ and $r\ne3$ subtract the parent term where the remainder is a singleton: only the $r$ marks are visible there and the default or override cannot produce six entries. This saves $C/(2-t')\ge.105/2$, enough for the cap $.06/v$.

At $r=3,\ t'\le.5$ the three-visible contribution is at most $.104$ and four-visible at most $.1254\log(.5/v)$ by the hidden density bound $.11(1.14)$ in B145. Six visible is null, since three remaining exponents must sum to at least $1.5$. In the five-visible case the remaining visible sum $z$ lies in $[.5,1]$ since the singleton hidden entry is at most one. Thus $1/(2-t'-z)\le1/(1.5-z)\le 2z$. Integrating over the two remaining visible coordinates gives at most $.22(.5-v)\log(.5/v)$ including their factorial. The total times $v/.06$ is below $.958$: divide $[.06,.5]$ into 4400 equal cells and use the left endpoint in the three summands, the right in the prefactor and B141's upper log.

If $v>.5$ every visible coordinate must be marked. At $j=3$ one has $v\le .5+S/3$, so $v q_3\le.052$. At $j=4,5$ one has $t'>.5$, $v\le1$ and densities at most $.1254,.22$ respectively, below $.06\cdot 2/(1-t')$. This completes the visible checks. A price on a mixed subset need not be implied by these inequalities.

## B2. Transposed prime brackets pay the full real suppression on both sides

[B147 (B)](pass-147.md) lost a potentially enormous $1/D$. We remove it, and give a converse, by running the two gate comparisons **from the reflected integer**. This is an internal deduction using the earlier short-window estimates and the [published Shao-Wang theorem](https://www.cambridge.org/core/journals/proceedings-of-the-royal-society-of-edinburgh-section-a-mathematics/article/quantitative-bounds-in-a-popular-polynomial-szemeredi-theorem/F4EFF2574E725111F7EBD5614469643C), cited below by the arXiv version. It does not assert parity from an unsigned density comparison.

Take [B113](pass-113.md)'s two bands, $Z=\exp(L^v)$ and [B125](pass-125.md)'s $.0435<\eta\le.053$, $H=\lfloor X^\eta\rfloor$, $I\subset(0,H]$, $|I|\ge H\exp(-L^{.110})$. For this pass allow
$$
 2\mid r,\quad w\mid r,\quad r\le\exp(L^{u-.001}).
$$
A reflected start $M$ has $P'=M+2k$, $Q'=M+k+k^2$. Let $C_M$ count the genuine prime pairs in $I$, $k\equiv j\bmod r$. As in B147, set $b=M\bmod r$, $a=b+j\bmod r$; require the two outputs to be units at this class. Keep its $D=B(X,a+j)B(X,a+j^2)$ and $V$. Write
$$
 S'(M)=\prod_{p\le Z,\,p\nmid r}\frac{1-\nu'_p(M)/p}{(1-1/p)^2},
 \quad \nu'_p(M)=\#\{k\bmod p:p\mid (M+2k)(M+k+k^2)\},
$$
and $S(n)$ for the same product with the original forms $P,Q$. Off $O_\eta(X\exp(-c_\eta L^u))$ starts of $(X,2X]$ **simultaneously** over all these tests, in each orientation,
$$
 \boxed{\displaystyle .10DVS'(M)\le C_M\le6.6DVS'(M),\qquad
            .10DVS(n)\le N_{I,r,j}(n)\le6.6DVS(n).}                    \tag{B}
$$
Use the appropriate start residue in each inequality. The omitted period 2 is deliberate. For odd $p$, $1\le\nu'_p\le3$, with values $2,1,1$ at $M=0,1,2\bmod3$ respectively. Thus both products lie between $L^{-O(1)}$ and $L^{O(1)}$.

### Quadratic transfer with the new linear and quadratic polynomials

Use the exact lower and upper quadratic weights of [B124](pass-124.md) and B125 on their chosen signs, and [B119 (1)](pass-119.md)'s tile prefix comparison with those weights. All are functions of the **output integer**, so the move does not change the heights or long coefficients. On each good tile of $R/4$ starts, $R=H^2$, retain the same residual $h_A$ on $(A,A+6R]$ at the tile base $A$: weight minus the rough wheel times the exact signed coefficient divided by $L$. Both new outputs are in this interval for $1\le k\le H$. After division by a constant the residual is one-bounded. As in B119, its sums on **all prefixes** and all classes of step $q\le\exp(C L^u)$ are $\ll_C R\exp(-L^{.144})$ for every fixed $C$. Indeed sum the comparison on units modulo $[w,q]$; the nonunits at that modulus vanish since $[w,q]\le Z$. The wheel count uses [B113](pass-113.md)'s adjacent brackets.

Apply [Shao-Wang, Theorem 1.3 and Definition 2.1](https://arxiv.org/pdf/2505.16822#page=3) on translating by $A$, with box length $7R$, difference length $H$, polynomials $2k,k+k^2$, and parameter $\exp(-L^u)$. The small-box case is impossible. Large correlation would produce a one-bounded test against the last input of correlation $\gg R\exp(-O(L^u))$, Lipschitz along a step $q\le\exp(O(L^u))$ with constant $\le\exp(O(L^u))/R$. Summing by parts in each class contradicts the prefix bounds, including all step and variation costs. Thus the same maximal transfer as B113 applies. Explicitly, expand each interval indicator on the offset group of order $10R$ and the congruence into additive characters. The joint phase splits as
$$
                    e(\alpha k)=e(\alpha P'/2)e(-\alpha M/2)
$$
with any real representative $\alpha$; the interval coefficients have a summable common majorant of total $O(\log R)$, the congruence costs one. Absorb row signs and normalized coefficients into the first input and retain the actual prime indicator in the middle input. The union over $r,j$ costs $\exp(O(L^{u-.001}))$ only. Average tile origins and use Markov as in B119. The additive errors are negligible even against $D V L^{-O(1)}$ because the real cost is at worst $\exp(O(L^{.135}))$ in the active band and absent otherwise.

### Linear comparison and the dyadic factor

On the progression, both signs are fixed. Replace the quadratic prime above or below first, transfer, then use the nonnegative wheel and the linear comparison in that direction. Never multiply two signed minorants. For the linear input take interval $M+2I$ in the single class $M+2j\bmod 2r$. Its length over the totient is
$$
                     \frac{2|I|}{\varphi(2r)}=\frac{|I|}{\varphi(r)}.
$$
Use width $2H/X$ in [B114](pass-114.md)'s affine comparison and [B118](pass-118.md)'s finer inward and outward mesh. Doubling the width preserves the strict height margins. For odd $p\nmid r$ the eligible linear units correspond bijectively to $k$ with $P'$ a unit. Of them $p-\nu'_p(M)$ survive the quadratic wheel. At $p\mid r$ survival is automatic. Thus after the rough-wheel normalization the other local factor is $(r/\varphi(r))S'(M)$.

All B125 wheel errors with test polynomial 1 apply: the number of additional quadratic exclusions per prime is at most two, the comparison moduli are at most $2r Z^J\le\exp(L^d)$ with $J$ near $(\log L)^2$, and the signed last-order error is relative on the same lift. The mesh edge loss before division by $L$ is $O((1+H\exp(-2L^{.136})/r)\log Z)$, still negligible; no list of mesh intervals is added to the inverse theorem union. The B124 and B125 relative prices give $.104(.980)>.10$ and $3.18(2.06)<6.6$. This proves (B), applying the same modulus extension also to the original argument and stopping **before** replacing $Z$ by $X^{.49}$.

### An arbitrary-set comparison normalized by actual counts

Now also impose $\prod_{p\le z}p\mid r$, $z=L^{.107}$. For [B147](pass-147.md)'s arbitrary $\mathcal B,\rho,J_n$ and $\mathcal A_a$, uniformly for each test separately and any fixed $A_*>0$,
$$
 \boxed{\displaystyle
 (1/66-o(1))\rho-O_{A_*}(L^{-A_*})
  \le\frac rX\sum_{n\in\mathcal A_a}\frac{J_n}{N_{I,r,j}(n)}
  \le(66+o(1))\rho+O_{A_*}(L^{-A_*}).}                               \tag{B1}
$$
For either local product the mean $2h$-th power of its log in the specified start class is $O_h(z^{-h})$ for each fixed positive integer $h$. Indeed use B147's expansion: in both orientations exactly two offsets collide in the two forbidden start residues, $k=0,1\bmod p$. After centering, every surviving prime in the independent moment occurs at least twice, giving the claim by grouping equal indices and $\sum_{p>z}p^{-j}\ll z^{1-j}$ for $j\ge2$. The total completion error is $X^{-1+o(1)}$ since $Z^{O(h)} r=X^{o(1)}$. Consequently both products are $1+o(1)$ outside fractions smaller than any prescribed log power (use threshold $1/\log L$).

Count the selected incidences by $M$ via (B) and then divide on ordinary rows by the original bounds in (B). Moving shell edges costs at most $O(H)$ starts at each end. After division by $(X/r)DV$, the edges and the two stretched-exponential exceptional sets cost less than every log power even at the trivial per-start upper $H$. On both remaining log-tail sets use (B)'s upper with $S,S'\le L^{O(1)}$ before division; choose the moment large enough. When averaging the ratios themselves on discarded original starts just use $J_n/N\le1$. In both orientations **the same** $D$ and $V$ occur, proving (B1).

Thus B147 (B1)'s conditional formula now holds on **either sign of each prime**, including double suppression, under its same $w,\Delta,r,(b,r)=1$ assumptions and still separately off $o(X/r)$ starts per fixed cell. This is not a simultaneous exceptional-set estimate for the full parity: a row-dependent choice of test lies outside that last averaging step.

**Mutual checks.** B2 independently replicated all four directed sums and the visible caps, including the support cutoff for the omitted pair convolution. B1 checked the highest-degree inverse, progression and mesh budgets, the doubled linear shift and the comparison of arbitrary selected incidences. Internal checks only. Signed: sun_r28_b1 and sun_r28_b2.
