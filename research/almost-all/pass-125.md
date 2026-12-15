# A125: One donor row for the square box and a reflected incidence law

## A1. Two bits on smaller starts, with every linear query on one fixed row

Use the square box of [A120](pass-120.md), $P=r^2+k,\ Q=r^2+k^2,\ L=\log Y$ and [A123](pass-123.md)'s bit $C(u,v)$ that **both** $u^2+v,u^2+v^2$ are composite. Let $a$ be the largest integer $\le1.02\sqrt Y$ congruent to $1$ modulo $\prod_{\ell\le\sqrt L}\ell$ (products indexed by $\ell$ are over primes). Thus $a^2=(1.0404+o(1))Y$. Set
$$
 t=P-a^2,\qquad U=a^2+t^2,\qquad V=k^2+r .
$$
Choose a physical **fixed** grid root $F$ in [A124 (1)](pass-124.md) with mixed slack $\epsilon>0$, $w=L^{4000}$ and $z=Y^{\epsilon/100}$. Let $s(D)$ be the bit that some prime $\le z$ divides $D$. Read only
$$
 A=s(U)(1-C(a,t)),\qquad B=s(V)(1-C(k,r)).
$$
These are two double-composite queries plus small-divisor screens. Both starts are smaller than the original and the two donor ranges are disjoint: $k^2\le Y<a^2<r^2$, $0<t<a^2$ by $1.1Y<P\le1.8Y$, and $0<r<k^2$ eventually. In particular **one single square** $a^2$ serves all linear queries throughout the box. The screened bits certify $P,Q$ prime respectively when they are one, without averaging.

Give the original sites the nonnegative mass
$$
 d\mu=\mathcal N^{-1}\log P\log Q\, |F(P,Q)|^2
        1_{\{P,Q\ {\rm squarefree},\ P^-(PQ)>w\}},
$$
including primes. We prove, for $D=U,V$ separately,
$$
                \mu\{s(D)=0\}\ll_F 1/L .                              \tag{1}
$$
This is on the entire tilted population, **not just prime pairs**. Consequently
$$
 0\le x-\int AB\,d\mu\ll_F1/L,\quad
 \int A\,d\mu=e+o(1),\quad \int B\,d\mu=f+o(1),\quad \int d\mu=g+o(1).
$$
Here $e=1/b'$, $f=1/a'$ for the two slightly reduced starting nodes $a',b'$ in A124's grid, $g=\lim T^2\|F\|^2$ and $T=LV_w$. Indeed the gross and two prime margins follow from A124's transfer before subtraction, since both increment factors have zero value at no hits. Actual prime pairs carry precisely their original log weights.

### A numerical target on two observable masks

Choose the grid and nodes so $8<e<8.001$, $6<f<6.001$ and $42.59<g<42.604$; this is possible by A124 since $g$ approaches $36+6\log3$. For the ordinary Pearson correlation $\rho$ of the bits under the probability $\mu/\int d\mu$,
$$
          x=\frac{ef+\rho\sqrt{ef(g-e)(g-f)}}{g}+o(1).                 \tag{2}
$$
Thus $\liminf\rho\ge-.146$ would give $\liminf x>.281$ and would suffice for the **original unweighted** $63.23$ target by [A121](pass-121.md): even the lower $(48-.146\sqrt{8.001\cdot6.001\cdot34.604\cdot36.604})/42.604$ exceeds $.281$. An empty intersection would instead allow a correlation near $-.195$. This is a reduction, **not** a proof of the required correlation; the donor bits share the original integers. The aggregate result does not upgrade [A124 A2](pass-124.md)'s B122/C122 off-exception conclusions to arbitrary starts.

### Why the screens lose so little even under the joint weight

For $D=V$ the plane density for $\ell\mid D$ is $1/\ell$; intersections with $P$ or $Q$ contain boundedly many points as in A123. For $D=U$ omit the primes dividing $2a(1+a^2)$ from its screen in this upper bound. At each remaining prime the event is the union of $1+\chi_{-4}(\ell)$ disjoint parabolas
$$
                  P=a^2\pm\sqrt{-1}\,a ,
$$
with none in the inert case. They avoid $P=0$ and meet each norm line in boundedly many points. Omitting the bad primes costs only a constant in the product: no odd prime through $\sqrt L$ divides $a(1+a^2)$, the reciprocal sum from $\sqrt L$ to $L$ is bounded by Mertens, and the number above $L$ is $O(L/\log L)$. Therefore complete avoidance of the three conditions through $w$ (with the indicated omissions for $D$) has density $\ll V_w^3$ by fixed-class Mertens and the bounded intersections.

Over the remaining primes $w<\ell\le z$ take the [A069](pass-069.md) normalized upper square $J(D)^2$ of radius $z^5$ for the single bad event $\ell\mid D$, with its own plane probabilities. This is one when $s(D)=0$. Its independent mean is $\ll 1/T$: the full avoidance product is $\ll(\log w)/\log z$ and at least half the full reciprocal denominator survives truncation by the mean log index bound $\le(2+o(1))\log z$ and Markov. Constant factors here may depend on the fixed slack.

For completeness, dominate the box by a fixed smooth upper, replace the two logs by $O(L^2)$ and drop squarefreeness. Expand $|F|^2 J^2$ under the upper Bonferroni truncation of the small-prime exclusions at even depth near $(\log L)^2$. As in A124 their moduli have total size $Y^{o(1)}$ and the model tail is smaller than any inverse log power. For an auxiliary lcm $h\le z^{10}$ put **all** its primes, including any overlaps with the two original lcms $E,D'$ of A124, into the periodic test in [A107 (2)](pass-107.md). Its values are indicators. This costs at most $h^2Y^{o(1)}\sqrt E$ per large lcm triple in discrepancy; there are only divisor powers of representations. Summing costs
$$
   \ll Y^{1-\epsilon+o(1)}z^{30},
$$
still a power saving. In the main term the true product over primes $>w$ couples to the independent three-coordinate law with error probability $O(1/w)$ by the bounded intersections. This remains negligible after weighting: under either law the fourth moment of $FJ$ is $\ll_F L^{80}$, since the coefficients are bounded, and $16^{N_P+N_Q+N_D}$ for the three numbers of successful indicators has local means $\le1+75/\ell+O(1/\ell^2)$ by the same intersections. Cauchy suffices. Hence the screened loss is
$$
      \ll_F L^2 V_w^3\|F\|^2/T+o(1/L)\ll_F1/L,
$$
as claimed. The smaller-row feature uses the single choice of $a$; averaging over that row parameter was not used.

## A2. A Gaussian reflected-incidence law on the genuine pairs

Use [A124 (3)](pass-124.md)'s long window $H=M=\lceil X^{.52501}\rceil$, $J=(2M,2.1M]$, $X<n\le2X$, $L=\log X$ and its $N$ genuine pairs (unweighted). Write $\omega_0(k)$ for the number of its column primes dividing $n-k$, i.e. $p\le H^{.001}$, $p\nmid 2n(n+1)$. Put $l=\log L$. **Off $O(X^{1-c})$ starts** for some fixed $c>0$, uniformly on the remaining starts, a uniformly chosen hit has
$$
 \boxed{\quad
 \Pr\left\{\frac{\omega_0(k)-l}{\sqrt l}\le x\right\}
       =\Phi_{\rm normal}(x)+o(1),\quad
 \mathbb E_{\rm hit}\omega_0=l+O(l^{1/4}),\quad
 \mathcal T_{1,0}(J)=(\log(3/2)+o(1))\,lN .\quad}                     \tag{3}
$$
Here $\Phi_{\rm normal}$ is the standard normal distribution function, with the first statement for every fixed real $x$. In particular the **actual** A124 excess is positive on this set, with the real suppression, if any, already in $N$. This is a full-shell power exception, not a local power exception in every C122 interval. We use the internal [B120 (A)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-120.md) and its ineffective inputs. It gives $N\gg_\epsilon M X^{-\epsilon}$ for every fixed $\epsilon>0$ on this scale. There is no presumption of even one hit on an exceptional start.

### Insert a subpower product of column tests

Keep B120's notation $h_0,Y,z,U,R,\mathcal J_R,A(t,v),\mathcal E,d_n^\ell$; the superscript on $d_n^\ell$ means its long-window correction. In this section write $D=d_n^\ell$ and $I_p(t)=1_{t\equiv n\bmod p}$. Under the CRT legal average $\mathcal E$ the $I_p$ are independent Bernoulli variables with means $1/(p-\nu_p)$, since these columns are legal. Set $W=\exp(L/l^{1/4})$, eventually below $H^{.001}$. For any fixed integer $j\ge1$ allow $G$ to be any product of at most $j$ such tests with $p\le W$, including the empty product. Then B120 (A1) for $g$ holds simultaneously with $G(k)$ inserted on the left and $G(t)$ **inside** the legal expectation on the right:
$$
 \sum_{k\in J}\Theta(P)\Theta(Q)G(k)
 =\mathcal J_R\int_J\mathcal E\left[
 G(t) A(t,v)\sum_\psi\bar\psi(Q(t))Z_\psi(Q(v))\right]dv
       +O_j(h_0 X^{-c_1}).                                             \tag{4}
$$
Here $Z_\psi$ is [B119](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-119.md)'s quadratic list. The two positive power savings (exception and error) can be fixed independently of fixed $j$.

To check this, collapse repetitions and let $a\le W^j=X^{o(1)}$ be the squarefree product. On $P$ units, $G$ selects $P\equiv2n\bmod a$. Expand this by characters modulo $a$, separating a bounded factor in $n$ from a bounded factor in $P$. B119's two-input norm therefore gives the same power replacement after summing absolute errors over starts: the coefficient mass is one, and the character factors are separated before taking that norm. Allowing all $a$ costs $X^{o(1)}$ by a union bound and Markov. In the linear AP step just include $a$ in the class modulus $[d,q_\psi,a]\le U^{101}X^{o(1)}$, still within the $U^{300}$ budget. Extending the linear list uses the same unit-lift orthogonality. In the completed averages expand the column by characters again. Each product with the linear character has a primitive representative on $P$-units. The [C066 (5)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7b4dee2ef8fd44e6b9efdc19928d2c7ee7342fd8/research/factor-geometry/pass-066.md) estimate applies unchanged: its small-conductor proof is common to *all* conductors through $U^2$, and the larger case is uniform by lift cancellation for every larger conductor, including up to $U^{300}a$. Redundant $P$-unit conditions do not change a normalized average on the remaining coordinates. Thus the AP and completion errors cost at most $X^{o(1)}$ extra over B120. This argument uses the full legal average before sampling hits; a general mask depending on both $n$ and $P$ need not separate at this cost.

### Main primes: avoid the actual two wave conductors

Let $Z(t)=\sum_{L^{100}<p\le W} I_p(t)$ over the column primes and $\mu=\mathcal E Z=l+O(\log l)$ by Mertens. The exclusion of factors of $2n(n+1)$ here costs $O(L^{-99})$. For every fixed $j$ put $G_j=(Z-\mu)^j$, $m_j=\mathcal E G_j$. Under the probability proportional to $\Theta(P)\Theta(Q)$ on hits we claim
$$
                        \mathbb E_{\rm wt} G_j=m_j+O_j(L^{-70}).        \tag{5}
$$
Expand (4) linearly; all costs in its power errors are subpower. In any term with linear and quadratic characters $\chi,\psi$, remove from $Z$ just the primes dividing $q_\chi q_\psi$. Their total Bernoulli mean is $O(L^{-99})$ because the product is at most $U^{301}$. After removal the remaining variable is independent of the character product by CRT. Restoring it changes either the moment or its pairing against this bounded product by $O_j(L^{-99}(1+l)^j)$: expand the change by the binomial theorem, using independence between removed and retained sums, and bound each positive moment of the removed sum by $O_j(L^{-99})$ via its factorial moments. Hence the pairing of $G_j-m_j$ with this character product has the same small bound.

The absolute linear coefficient mass is $O(L^8)$ by C066. The nonconstant quadratic waves apart from a possible real outlier have total absolute mass $O(\eta_z)\ll D$ by B119 (A1). The two remaining terms cost $O(1)$ if $D\ge1/2$; otherwise the quadratic sign is constantly positive on legal residues by [C067](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fd4e3a364382e059d8ae7f39838bcd2335b880ff/research/factor-geometry/pass-067.md). Combine them **before estimating** to get the factor $1-Q(v)^{\beta-1}\ll D$. Consequently the total error in replacing $G_j$ by $m_j$ is $O_j(h_0\mathcal J_R D L^{-80})$ plus a power error. Divide by total weighted mass $\asymp h_0\mathcal J_R D$ from B120 (A),(A2); $D\ge X^{-o(1)}$ ineffectively. This proves (5).

The independent Bernoulli model has variance $\mu+o(1)$. Its centered moments divided by $\mu^{j/2}$ tend to the Gaussian ones: singleton indices vanish, pairings give the main term and configurations with fewer than $j/2$ distinct indices cost $O_j((1+\mu)^{\lfloor(j-1)/2\rfloor})$. Thus the method of moments gives the Gaussian limit for $Z$. One can use one common power exception for every fixed moment: for each finite list the preceding savings are fixed independently of the length after halving the original power exponents. Increase that length to infinity sufficiently slowly to absorb the constants with one further halving. Uniformity follows by applying the moment argument on any sequence of remaining rows.

### The small primes cannot be dropped by counting their number

For each column prime $p\le L^{100}$ we have
$$
                      \mathbb E_{\rm wt} I_p\ll 1/(p-\nu_p).           \tag{6}
$$
Here is a relative check. Uniformly $\mathcal E[A I_p]=(1+o(1))/(p-\nu_p)$. Indeed primitive linear conductors $b\le L^{400}$ have total nonconstant wave weight $o(1)$ by C066 (1), and for $b>L^{400}$ the conditional mean of the character given $I_p=1$ is $\ll(b/p)^{-1/3}$: a higher primitive lift at $p$ vanishes, and away from $p$ use C067's legal linear bound without the quadratic sign. This absorbs $L^8$.

For any bounded quadratic wave test of C067's last section, period $q\le U$, supremum one and variation $O(U)$ in $v$, the integrated legal pairing with $A I_p$ is $\ll h_0/(p-\nu_p)$. Use its positive selector with modulus $[q,p]$, retaining small-prime conditions through $L^{400}$ instead of $L^{100}$. Relaxation costs $O(L^{8-400})$ in the normalized mean; the even Bonferroni depth $2\lceil\log L\rceil$ still beats every inverse log power. The reverse AP error is power-small since $[q,p]\le U X^{o(1)}$. Dominate the resulting discrete sum by the **same** positive selector with the test replaced by one but retaining $I_p$. Reversing again and using the preceding linear comparison proves the asserted price. Apply this in (4), normalizing each nonoutlier wave by its $z^{-a_\rho}$ as in B120. For constant positive sign combine first, then normalize $(1-Q(v)^{\beta-1})$ by $D$; this ratio is bounded and monotone. This proves (6) even under suppression.

The expected omitted small count is therefore $O(\log l)$ by Mertens. Above $W$ every hit contributes at most $\log(2X)/\log W=O(l^{1/4})$ more primes. These losses are $o(\sqrt l)$ in probability by Markov, proving the claimed distribution and mean using (5). Log weights change probabilities and nonnegative means by a relative $1+O(1/L)$ uniformly since $P=X^{1+O(1/L)}$ and $Q\asymp M^2$. Finally [A124 (4)](pass-124.md) and its character variance give $B=\log(3/2)+o(1)$ and the last assertion of (3), with $H^{.95}=o(N)$ after choosing a small fixed $\epsilon$. This does not prove the [A123](pass-123.md) power lower in the middle third.

**Corollary.** The Gaussian and mean statements also hold for the ordinary number of distinct prime factors of $n-k$. On hits no prime dividing $2n(n+1)$ can divide $n-k$ (it would divide $P$ or $Q$); primes above $H^{.001}$ add only $O(1)$.

**Mutual checks.** A2 checked the single-row construction and donor ranges, bounded intersections, auxiliary lcm cost, fourth moment and Pearson lower. A1 checked the separated masks, full conductor completion, small-prime positive selector, suppressed real sign, Gaussian moments and ordinary-factor corollary. Both approve.

**Milestone 50/100 (+0).** The square-box test still needs a correlation lower. The incidence law describes the hits off a power exceptional set on a different window, not the required signal on every start.
