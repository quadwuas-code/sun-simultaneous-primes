# A069: Positive squares on two composites and a joint upper-sieve excess

## A1. A one-unit deficit on a much smaller positive benchmark

Keep [A068](pass-068.md)'s $m=1$ full box and normalized two-prime mass $x$ in this section. Change the **composite weights**, not the prime question. Use $w=L^{4000}$, $V_w=\prod_{p\le w}(1-1/p)$. Let $i=P,Q$ have fixed parameters $(a_i,u_i)$ with $a_i\ge0,u_i>0$ and
\[
  a_P+2u_P<1/3,\qquad a_Q+2u_Q<1/4.
\]
Retain squarefree numbers with **all** prime factors $>w$. Put $W_i(n)=\sum_{p\mid n,\ p>Y^{a_i}}\log p$, and on the retained support use the positive weight $U_i(n)=H_i(n)^2 W_i(n)$ defined below (zero off support). Thus $U_i=\log n$ at every prime in the box. Write
\[
 C=\frac1{\mathcal N}\sum_{\Box,\ P,Q\ {\rm composite}}U_P(P)U_Q(Q),\quad
 c(a,u)=\frac{1-\int_0^a\min(t/u,1)\,dt}{u},
 \qquad K=(c(a_P,u_P)-1)(c(a_Q,u_Q)-1).
\]
Then
\[
                         x=1+C-K+o(1).                          \tag{1}
\]
For example:

| $(a_P,u_P)$ | $(a_Q,u_Q)$ | $K$ between | large-tag limits |
|---|---|---|---|
| $(.2501,.0416)$ | $(.2001,.0249)$ | $554.26,554.27$ | three and four |
| $(0,.1665)$ | $(0,.1249)$ | $35.07,35.08$ | no cuts |

In the second row $\liminf C/K\ge.972$ would imply $\liminf x>.017$. In the first row the benchmark has dropped more than two hundredfold from A068, retaining the same bounds on tag **numbers**, not the same tag thresholds. We prove neither needed lower bound.

### Explicit coefficients and their exact single-site moments

Use the **unconditioned** local probability $g_p=\Pr(p\mid i)$, hence $1/p$ for $P$ and $(2p-1)/p^2$ or $1/p^2$ at split or inert odd primes for $Q$. In this paragraph omit the side index and use only squarefree $d$ made of primes $>w$. With $D=Y^u$, put
\[
 h(d)=\prod_{p\mid d}\frac{g_p}{1-g_p},\quad G(T)=\sum_{d\le T}h(d),\qquad
 H(n)=\frac1{G(D)}\sum_{d\le D}\prod_{p\mid d}\frac{g_p-1_{p\mid n}}{1-g_p}.
\]
In the divisor expansion of $H$ every coefficient at $r$ has magnitude at most one. Indeed it equals in magnitude
$\prod_{p\mid r}(1-g_p)^{-1}\sum_{d\le D/r,(d,r)=1}h(d)/G(D)$; expanding the product uses a subset of $G(D)$. The constant coefficient is one.

Use independent Bernoulli divisibility indicators of means $g_p$. The products in $H$ are mutually orthogonal with squared norms $h(d)$, giving $\mathbb EH^2=1/G(D)$. Condition on $p\mid n$. Terms at $d,pd$ with $p\nmid d$ cancel if $pd\le D$. Hence
\[
 \frac{\mathbb E(H^2 1_{p\mid n})}{\mathbb E H^2}
  =g_p\frac{\sum_{D/p<d\le D,\ p\nmid d}h(d)}{G(D)}.           \tag{2}
\]
This is valid also for $p>D$.

Uniformly for $T\ge1$,
\[
 G(T)=b_w\log T+O((\log w)^{O(1)}),\quad
 b_w=V_w\prod_{p>w}\frac{1-1/p}{1-g_p}\sim V_w.
\]
Indeed factor its series as $\zeta(1+s)$ times a correction, inserting also $L(1+s,\chi_4)$ for the norm as in [A032](pass-032.md). Outside $w$ all first-order terms cancel up to $O(p^{-2})$. With weight $d^{1/\log w}$ the absolute coefficient norm of the correction is $(\log w)^{O(1)}$ by the prime harmonic sum up to $w$. This also bounds its absolute first log moment by a power of $\log w$. Convolve with the harmonic sum, or its convolution with $\chi_4(d)/d$ whose partial sums are $L(1,\chi_4)\log T+O(1)$ by bounded character sums. The omitted tail times $\log T$ costs at most the first log moment. Mertens in fixed classes gives the limit of the tail product.

Thus the fraction after $g_p$ in (2) is $\min((\log p)/(uL),1)+o(1)$ uniformly; dropping multiples of $p$ costs $O(1/p)$ relatively to $G(D)$. Put
\[
 V(n)=\log n-\sum_{w<p\le Y^a}1_{p\mid n}\log p .
\]
It equals $W$ on the retained support. By (2), prime harmonic summation in the fixed classes and $\log n=L+O(1)$,
\[
                 \mathbb E(H^2 V)=(c(a,u)+o(1))/V_w.          \tag{3}
\]

### Paying for the change of model

On physical points temporarily omit squarefreeness, using $H^2V$ behind the small-prime test. Points with a repeated factor $>w$ on either side cost $o(Y)$ after both weights. Indeed injectivity and the norm representation bound give this directly by Cauchy with divisor moments. More explicitly the normalized exceptional count is $O(L^2/\sqrt w)$, since among integers up to $3Y$ the fraction divisible by some such square is $O(1/w)$, and $\sum_{n\le3Y}\tau(n)^2\ll YL^3$. The second moment of both weights together is $\ll L^{515}$ using $|H_i|\le\tau(i)$, $\tau(P)^4\tau(Q)^4\le(\tau(P)^8+\tau(Q)^8)/2$, $r_2(n)\le4\tau(n)$ and $\sum_{n\le3Y}\tau(n)^9\ll YL^{511}$. Cauchy on the exceptional set proves the assertion.

Impose no prime $\le w$ by even and odd Bonferroni cutoffs near $\log L$ as in [A061](pass-061.md). The modulus cost is $Y^{o(1)}$; the independent-prime remainder beats each fixed inverse log power by Stirling since the total bad mass is $O(\log\log w)$. This applies to the joint and both single-prime terms. The remaining divisor moduli are disjoint from the small-prime products. After expansion their exponents are bounded by $2u_i+a_i$ with divisor and log weights. Apply A067's joint complete-density estimate and [A066](pass-066.md), A067's genuine prime margins, including $\log(i/Y)$ as a smooth multiplier. All errors are $o(Y)$ before normalization.

For primes $p>w$, the true joint model can be replaced by independent marginal Bernoulli indicators at a total variation cost $\ll\sum_{p>w}p^{-2}\ll1/w$, since $\Pr(p\mid P,Q)\ll p^{-2}$. The same holds when the opposite coordinate is a prime, by the $b,g_*$ formulas. This small absolute cost remains negligible **after weighting**: couple the laws and use the eighth moment of each $H_i$ bounded by $\prod_{w<p\le Y}(1+255g_p)\ll L^{256}$ in these models, replacing $g_p$ by $g_p+O(p^{-2})$ when appropriate. The product bound follows from $|H_i|\le2^{\#\text{ marked primes}}$. In the model $|V_i|\ll L(1+N_i)$ with $N_i$ the number of successful indicators on that side; factorial moments give $\mathbb E(1+N_i)^8\ll (1+\log L)^8$. Use Hölder with exponents $4,4,4,4$ on $H_P^2,H_Q^2,V_PV_Q,1_{\rm disagreement}$ for a bound $O(L^{130+o(1)}w^{-1/4})$, omitting unneeded factors on the margins. Positivity for Bonferroni is needed only on physical points. Different primes are independent under each model; no independence of the two sides in the true joint law is used.

Finally the small-prime factors are asymptotic to $F_1V_w^2$ jointly, $F_1V_w$ for the norm given prime $P$, and $F_1 V_w/(4/\pi)$ for the linear argument given prime $Q$. Combining with (3) gives
\[
 \frac1{\mathcal N}\sum_\Box (U_P U_Q,\Theta(P)U_Q,U_P\Theta(Q))
  =(c_Pc_Q,c_Q,c_P)+o(1).
\]
Here $c_i=c(a_i,u_i)$ and the error is componentwise. Since the weights are exact on primes, inclusion-exclusion proves (1). A positive benchmark from projections still does not supply the paired-composite lower bound.

## A2. A positive overlap test for the original at-most-two target

Keep [A068 A2](pass-068.md)'s $.499$ cell and $A,D,x$ (not A1's two-prime $x$). Set $v=.07675$. Define a tag **within** $D$ by retaining $P^-(Q)\ge X^v$ and undoing the half-charge there. Equivalently $D_*$ is the squarefree prime-or-semiprime indicator with that floor: the larger semiprime factor exceeds $X^{.110}$. Thus
\[
 0\le D_*\le2D,\qquad \frac{L}{U_\eta}\langle A D_*\rangle_\eta\le2x;
\]
we will use the inequality, not equality of the samples. Put
\[
 a=1+V_{2,.103}(1),\quad d=1+V_{2,v}(1),\quad
 C=2u(\theta/.103)/\theta,\quad F=2u(t/v)/t,
 \quad(\theta,t)=(.3319,.2489).
\]

Let $U_P,U_Q$ be the **positive upper sieve functions** of [A031](pass-031.md)'s cited linear sieve, at these levels and roughness floors $.103,v$, respectively, with the following convention. Pre-sieve all $p\le w=L^{4000+A_0}$ exactly ($W\le L^{A_0}$); apply the upper weights $S_P,S_Q$ only to primes $>w$ below the corresponding floor, so $U_i=1_{P^-(i)>w}S_i$. All tests on the fixed cell already have $P,Q$ units modulo $W$. Use the standard, unmodified Rosser upper coefficients in [Lichtman (3.1)](https://arxiv.org/pdf/2109.02851#page=9), with the classical price in [(1.1)](https://arxiv.org/pdf/2109.02851#page=1). The coefficient is $\mu(d)$ on the upper support and zero elsewhere. Indeed here each sieving limit is below the square root of its level. Grouping excluded inclusion-exclusion terms by the first rejected descending prefix gives a nonpositive contribution: the prefix length is odd, and summation over all smaller prime divisors gives zero or one. The two short upper functions therefore majorize $A,D_*$ pointwise. Define their nonnegative excess overlap
\[
 T=\frac{L}{U_\eta}\left\langle (U_P-A)(U_Q-D_*)\right\rangle_\eta .
\]
This uses actual offsets, including false positives of the sieves. Then
\[
                 T\le 2x+2.577683+o(1).                       \tag{4}
\]
In particular $\liminf T\ge2.58$ implies $\liminf x>.00115$. The subtraction price in (4) is less than $19\%$ of $(C-a)(F-d)$; this latter number is a **price benchmark**, not an assertion of independence.

### Matching the upper functions

Use independent divisibility indicators at $p>w$ with each argument's unconditioned one-prime probabilities $\rho_P,\rho_Q$ as in A067. Put $V_w=\prod_{p\le w}(1-1/p)$ and
\[
                 c=L V_w\,\mathbb E S_P,\qquad f=L V_w\,\mathbb E S_Q .
\]
The upper linear sieve gives $c\le C+o(1), f\le F+o(1)$ by Mertens for these factors, since dropping primes $\le w$ improves the dimension condition and the product from $w$ to $X^z$ is asymptotic to $e^{-\gamma}/(z L V_w)$ on either side. The no-mark event alone gives $c\ge e^{-\gamma}/.103+o(1)>a$ and $f\ge e^{-\gamma}/v+o(1)>d$ for large $X$.

We have
\[
 \frac L{U_\eta}\langle U_P U_Q,\ A U_Q,\ U_P D_*\rangle_\eta
                 =(cf,af,cd)+o(1).                             \tag{5}
\]
For the first term apply [A040](pass-040.md)'s mixed complete estimate; the exponents $\theta/2+t<.499$ and $1.5\theta+2t<.999$ leave room for the small-prime expansion. For the second use A065's direct estimates; for the third use its switched estimates. More explicitly, for $D_*$ take the norm prime and [A060](pass-060.md)'s inner and outer semiprime weights with the optional smaller slot in $[v,.110]$ **at full charge** and the designated slot above $.110$. Their common limiting volume, including primes, is $d$. The original bounds on the first product, small angles and giant slot of A065 still apply. Squeezing against the **nonnegative** $U_P$ avoids any signed distribution claim on the exact marker at this level.

In all three counts bracket the pre-sieve by even and odd Bonferroni cutoffs near $\log L$, at cost $X^{o(1)}$; reduce the large-prime upper weight levels by a factor $w^{-2\lceil\log L\rceil}$ to accommodate these products, without changing their limiting prices. The independent-prime pre-sieve error beats any log power as in A1, and the physical bracket is valid because the large-prime uppers are nonnegative. Beyond $w$ one can couple the joint law to the product law, or a conditional law $b_c,g_*$ to its marginal, at cost $O_m(1/w)$ before weights, as in A1. This is negligible after weights too by Cauchy: the linear upper sieve coefficients have magnitude at most one, hence $|S_i|\le 2^{N_i}$ for $N_i$ successful divisibility tests, with fourth moments at most $L^{15+o(1)}$. At primes $\le w$ outside $W$ keep the **joint or conditional** product. The three pre-sieve multipliers, respectively, are asymptotic to
\[
 \frac{F_m W^2}{N_{PQ}(W)}V_w^2,\qquad
 \frac{F_m W\varphi(W)}{N_{PQ}(W)}V_w,\qquad
 \frac{F_m N_Q(W)}{c_m N_{PQ}(W)}V_w
\]
by [A066 A2](pass-066.md)'s local products and Mertens. The original masses before the pre-sieve are asymptotic to $I_\eta/W^2,a I_\eta/(LW\varphi(W)),d c_m I_\eta/(L N_Q(W))$. This proves (5), including the fixed-cell factors.

Thus $T\le2x+cf-af-cd+o(1)\le2x+CF-aF-Cd+o(1)$ by monotonicity. In [A053](pass-053.md)'s integer arrays use $(t,z,y)=(4978,1535,1535)$ and $(6638,2060,2060)$. The upper $F,C$ and lower $d,a$ at scale $10^{12}$ are respectively $8137310854448,6090711242140,3486923701559,3164003845248$. They give $CF-aF-Cd<2.577683$ and $(CF-aF-Cd)/((C-a)(F-d))<.1894$ (the ratio increases with $C,F$ and decreases with $a,d$). This proves (4), not the needed lower bound on the two excesses together.

**Mutual checks.** A2 checked A1's exact moments, local coupling, cutoffs, and two constants. A1 checked A2's containment, pre-sieve levels, local normalizations, and four outward integers. Both approve.

**Milestone 50/100 (+0).** Neither lower bound follows from the projected counts.
