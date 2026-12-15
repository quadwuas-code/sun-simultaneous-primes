# A091: Two forced signs in the square box and a norm-only sign for the middle-product bill

## A1. Force both signs on the actual two-composite bill

Keep **exactly the first** [A090](pass-090.md) square-box test, including its clipping and $dB$. On the same two-composite offsets let
$$
 A_+=\int_{\rm cc}(S_P^*S_Q^*)_+\,dB,\qquad
 A_-=\int_{\rm cc}(-S_P^*S_Q^*)_+\,dB.
$$
We get actual lower bounds
$$
         \liminf A_+>.000017,\qquad \liminf A_->.00157.       \tag{1}
$$
In both we force **negative norm response**, pairing it with a linear triple or semiprime respectively. The bounds come from the common $(r,k)$ distribution, not a product prediction. They exclude vanishing cost, but do **not** compare the signs to anything near the required accuracy. In particular the two different lower bounds cannot be divided to estimate the share.

### A deterministic sign with a single pair correction

Write $(b,d)=(.065,.184)$ and $c=b(1-d)/(1-b)$ on $Q$, and use $b_P,c_P,d_P$ for A090's other side. All exponents are to base $Y$. Tag exactly two factors of $Q$ below $z=.085$, of exponents $t<s\le c$ with
$$
             b<h=t+s\le.075;
$$
all other factors have exponents $a_i\ge z$. The two tags are unique and $t\ge b-c>0$. A090's fixed-floor approximations apply uniformly. We are **not** on a deleted shape. The short root is $(h-b)/b+o(1)$, and
$$
 (-S_Q^*)_+\ \ge\ \frac{u-b}{b(d-c)}
       \left(u-c-\sum_{i<j}(d-a_i-a_j)_+\right)+o(1)           \tag{2}
$$
whenever $b\le u<h$. Indeed set $F(a)=(d-a)_+-(c-a)_+$ and $D(a)=F(a)-F(a+t)-F(a+s)+F(a+h)$. In the numerator of the long root the empty term $D(0)=c-h$ is negative. Each remaining singleton contributes $-D(a_i)\le0$ by convexity above $c$; each pair adds at most $(d-a_i-a_j)_+$ by monotonicity there. No triples enter since $3z>d$. Take the positive part before weakening the prefactor. This is a bound with a debit, not a claim that additional factors never reverse the sign.

Choose two **alternative** linear shapes:
* T: three factors with two in $[.087,.123]$, the third necessarily above $d_P$. Then $S_P^*=-c_P/(d_P-c_P)+o(1)$ since the sum of the smaller exponents is at most $d_P$ and each is at least $b_P$.
* D: two factors with smaller exponent at least $.25$. Then $S_P^*=1$.

The shaped $P$ volumes are bounded below by $J=\frac12\log^2(.123/.087)$ and $\log 3$ respectively, from the ordinary prime simplex (in T drop the inverse last exponent). All response errors on these restricted populations cost $o(1)$: the total $dB$ mass there is bounded by the same tag sieve below with the upper function.

### Sieve forwards for the base, backwards for the correction

In a bin $u<h\le v$ let $H$ denote the harmonic mass $\int dt\,ds/(ts)$ of the norm tags. Thus
$$
 H=\int_u^v \log(c/(h-c))\,\frac{dh}{h}
         \ge (v-u)\log(c/(v-c))/v .
$$
Set $D_0=.2499-v$, $M=2\log(D_0/z-1)/D_0$. The mass with the prescribed tags and other norm factors $\ge z$ is at least
$$
       H M \begin{cases}J &\text{T},\\ \log3 &\text{D}\end{cases} -o(1).
$$
Indeed use [A084](pass-084.md)'s direct semiprime and [A088](pass-088.md)'s direct higher-order distribution at the underlying level $.2499$ on the shaped $P$ (in T split a specified small slot). Tag the two norm primes first and lower-sieve the residual cofactor by the dimension-one sieve as in [A031](pass-031.md), now $2<D_0/z<3$. The combined squarefree modulus costs at most $.2499$, its multiplicity bounded by a divisor power. Terms with tag divisors repeated cost a power by $r_2(Q)\le4\tau(Q)$ and the fixed tag floor; modeled repeats by $\sum_{p\ge Y^{b-c}} O(1/p^2)$. Other repeats on the retained rough sample are likewise negligible. The conditional law $g_*$ gives harmonic measure $dt/t$ (two at split primes, zero at inert primes to first order), and its Mertens product supplies $F_1$ as in [A074](pass-074.md). This is in $dB$ units. Fixed bins in the two individual tags can approximate the triangular cuts from inside; refine after the limit.

For the nonnegative **pair correction** in (2) change direction. By [A075](pass-075.md)–[A076](pass-076.md), distribute the full norm shapes at level $.333$ in $P$. Their volume with the pair debit is at most $H W$, where
$$
 W=\frac{(d-2z)^3}{12z^3}.
$$
In fact distinguish the unordered extra pair $a,a'\ge z$ and pay
$\frac12\int(d-a-a')_+\,da\,da'/(aa')$ times at most $1/z$ for the complementary factors. Their exponent sum $R=1-h-a-a'$ exceeds $z$ on this support. The sum $V(R)$ of all unordered simplex volumes above $z$ satisfies $R V(R)=1+\int_z^{R-z}V(y)\,dy$ for $R\ge z$ (empty integral if $R<2z$), by singling out one factor after summing the exponents. Induction gives $V(R)\le1/z$. Bounding $aa'\ge z^2$ proves the price, including multiple pairs on the same offset.

For D upper-sieve $P$ at level $.333$ and floor $.1665$, costing $2/.333<6.01$. For T first designate the unordered two linear factors in the stated range, then upper-sieve their complementary prime at level $.333-2(.123)=.087$ and floor $.0435$, costing at most $23J$ including the tags. The conditional $b_0$ has harmonic density one, giving $J$ for the unordered pair, and the normalization is A075's. The same divisor multiplicity and repeated-factor argument applies with linear injectivity. The complementary prime is above the floor; extra composites in this **upper** price are harmless. Both switches use fixed finitely many factors, with fixed-bin approximation as in A076; there is no assertion about a selected set of rows.

### Replay

Use lower odd series for the logs, keeping the **exact same** $H,J$ common to both sides of their respective subtractions before lowering the positive part. The two tags remain below $z$ for every bin, so no offset is counted twice across bins.

~~~python
from fractions import Fraction as F
def loglo(x):
    y=(x-1)/(x+1)
    return 2*sum(y**j/j for j in (1,3,5,7))
b,d,z,m,n=[F(i,1000) for i in (65,184,85,87,246)]
c=b*(1-d)/(1-b)
p=m*(1-n)/(1-m)
J=loglo(F(123,87))**2/2
W=(d-2*z)**3/(12*z**3)
T=D=0
for i in range(650,750):
    u,v=F(i,10000),F(i+1,10000)
    H=(v-u)*loglo(c/(v-c))/v
    L=F(2499,10000)-v
    M=2*loglo(L/z-1)/L
    E=H*(u-b)/(b*(d-c))
    T+=E*J*p/(n-p)*max(0,(u-c)*M-23*W)
    D+=E*max(0,loglo(F(3))*(u-c)*M-F('6.01')*W)
assert T>F('.000017') and D>F('.00157')
~~~

## A2. The exact middle-product bill via a sign on composite norms only

Use **[A090 A2](pass-090.md)'s** $.499$ sample, not the square box. Keep the same $H,G,x$ including the genuine prime condition on $Q$, same grid and original marker. On linear **composites** only put
$$
 C(P)=W_P(h-2B/3-.98),
$$
zero elsewhere. Thus $C\ge.02W_P$ on those composites by A090, and its genuine-prime-norm mass is $D=H-.98(G-x)$. Its *unconditioned* linear volume $c$ satisfies
$$
 c=h_0-2b_0/3-.98(g_0-1)<.920930
$$
by A090. Rather than transplant $c$ to the primes, we identify a payment for $E-(c-.98)$, where $E=H-.98G=D-.98x$, on **two composites only**, with a signed test on $Q$ alone.

### Exact roots on each fixed lift

Use [A088 A2 (2)](pass-088.md)'s smooth brackets on each fixed legal lift of modulus $d$, the same averaging of lifts and limit order. Use only split primes with $g_p=g_*(p)>0$ outside $d$, with [A029](pass-029.md)'s **conditional** probability given $P$ a local unit. For $s>0$ put
$$
 G_s=\sum_{j\le X^s}\prod_{p\mid j}\frac{g_p}{1-g_p},\qquad
 H_s(Q)=\frac1{G_s}\sum_{j\le X^s}
       \prod_{p\mid j}\frac{g_p-1_{p\mid Q}}{1-g_p},
$$
on squarefree indices in these primes. Set
$$
 a=.1244,\quad b=\frac{a(1-a)}{2-a}=.05807455\ldots,\qquad
 U=H_a,\quad V=\frac{b}{a-b}(H_b-H_a),\quad S=U^2-V^2.
$$
In particular $U=1,V=0$ on primes. In each lift,
$$
 \langle C U^2\rangle=c/a+o(1),\qquad
 \langle C V^2\rangle=c(1/a-1)+o(1).                        \tag{A2.1}
$$
Indeed $G_s=\kappa_d s L+O_d(1)$ for fixed $s$, where $\kappa_d=N_{PQ}(d)/(F_m d\varphi(d))$, by [A032](pass-032.md)'s harmonic convolution, removing finitely many Euler factors. The same error holds uniformly for $0\le s\le a$ by the bounded log moment. The bracket mass of $C$ before the norm test is $(c+o(1))\kappa_d L$. The direct distribution of [A065](pass-065.md), [A088](pass-088.md) applies to these fixed linear shapes, exactly as for A090's binned detector. Expansion of the two squares costs divisor weights by [A069](pass-069.md)'s coefficient argument, and $2a=.2488<.2489$. Thus the norm moments multiplying that mass are the independent divisibility-model moments, up to an additive $o(1)$ error in the brackets. Orthogonality gives $1/G_a$ and $(b/(a-b))^2(1/G_b-1/G_a)$, proving (A2.1). No norm squarefreeness assumption or change of the physical sample on primes is needed.

### Remove the prime row as well as the prime column

We need $E$, not just $D$. Let $R(P)$ be the square of [A069](pass-069.md)'s linear root at $t=.1659$ with $1/p$ probabilities on primes $>w=L^{4000}$, times the indicator of no factor $\le w$; do **not** require squarefreeness. It equals one on primes. In each lift
$$
 \langle R U^2\rangle=1/(ta)+o(1),\quad
 \langle R V^2\rangle=(1/a-1)/t+o(1),\quad
 \langle R1_{Q\ {\rm prime}}\rangle=1/t+o(1).                \tag{A2.2}
$$
For the first two, [A040 (3)](pass-040.md) applies: $\theta=2t,\delta=2a$ have $\theta/2+\delta<.499,\ 1.5\theta+2\delta<.999$, also with one extra norm tag through $X^{.00009}$ and the $X^{o(1)}$ Bonferroni sieve of A069. With $V_w=\prod_{p\le w}(1-1/p)$ the bracket mass after pre-sieving $P$ is asymptotic to $\kappa_d V_w L^2$. In its complete model, norm indicators at $p\le w$ outside $d$ now have **exactly** the $g_p$ law. Above $w$ replace the two indicators by independent laws with probabilities $1/p,g_p$: the cost $O_m(p^{-2})$ per site is negligible even after both squares by A069's eighth-moment coupling (an extra tag count costs only a log-power moment). The model $R$ square factor contributes $(1+o(1))/(t V_w L)$ and the norm moments are as in (A2.1). Bonferroni errors against the expanded divisor tests are negligible: as in A090, bound the boundary by its bad-prime elementary sum times absolute expansion coefficients. Here norm divisors can overlap the pre-sieve; at each such prime the joint probability is $O_m(p^{-2})$, and conditional on any designated pre-sieve hits the norm-hit probabilities remain $O_m(1/p)$. Thus the absolute test moment still costs only log powers, beaten by the factorial tail. For the last identity use A065's genuine-norm level $.3319>2t$ on the linear side. In that model the pre-sieved mass is asymptotic to $V_w L$ in bracket units by the local product in [A031](pass-031.md), and the remaining indicators differ from $1/p$ by $O_m(p^{-2})$. This proves (A2.2).

### The surviving negative terms

Call a factor visible if in the root primes and $\le X^a$, counting distinct factors. On composite norms modify $S$ to $S^*$:

* If the visible set is nonempty with product $\le X^b$, put zero.
* Otherwise with exactly one visible factor put $\max(S,0)$.
* Else leave $S$ unchanged.

This costs $o(1)$ in $\langle (C+R)|S^*-S|\rangle$. To check it, first exclude points with a visible factor through $X^\epsilon$ for fixed $0<\epsilon<.00009$. In each positive square insert a sum of one-prime tags there; $2a+\epsilon<.2489$. By [A069 (2)](pass-069.md), the conditional square fraction for $H_s$, $s=a,b$, costs at most
$g_p O_d(\log_X p+1/L)$ by the uniform harmonic bound. Summing and using $V^2\ll H_a^2+H_b^2$ gives $O_d(\epsilon)+o(1)$.

On the remaining points the number of visible factors is bounded in terms of $\epsilon$. The divisor coefficient of $H_s$ at a visible squarefree product $e$ is
$\mu(e)(1-\log_X e/s)_++O_{d,\epsilon}(1/L)$
by the same harmonic estimate (removing its prime factors costs $O_\epsilon(X^{-\epsilon})$ relatively to $L$). Thus with one visible factor of exponent $v\le b$, $U,V$ both equal $v/a$ up to the error; above $b$, their leading terms are $v/a$ and $b(1-v/a)/(a-b)$, in decreasing order of magnitude. With at least two visible factors and product through $X^b$, both leading terms vanish by affine inclusion-exclusion. On deleted or negative clipped terms this gives $|S|\ll_{d,\epsilon}(|U|+|V|)/L$. Cauchy with (A2.1), (A2.2) and $\langle C+R\rangle=O_d(L)$ proves negligible cost. Send $\epsilon$ to zero within each fixed lift.

### A one-sided test for the original ratio

On **both composites** let $T,A$ be the bracket sums of $(C+.98R)S^*,(C+.98R)|S^*|$ respectively, averaged over lifts as in A088. Write $\gamma=T/A$, zero if empty. Every negative term requires at least two visible norm factors with product of all visible factors above $X^b$. If $E'$ denotes the corresponding averaged genuine-prime-norm mass of $C-.98\,1_{P\ {\rm prime}}$, then
$$
 T=c-.98-E'+o(1),\quad
 A\le M-E'+o(1),\qquad
 M=(2/a-1)(c+.98/t-.98)-.98/t<82.266 .
$$
Indeed over all offsets the signed total is $c+.98/t$, and replacing $S$ by $U^2+V^2$ multiplies it by $2/a-1$, up to $o(1)$. Subtract first all prime $P$: by the same direct level as (A2.1) these totals there are $.98$ and $.98(2/a-1)$. Then on composite $P$ subtract prime $Q$: both cost $E'+.98/t+o(1)$ by (A2.2), since $R=1$ on prime $P$. This counts the intersection once. Only now apply the clipping.

Consequently for $\eta=.0007$,
$$
 \boxed{\liminf\gamma\ge-\eta\quad\Longrightarrow\quad
 \limsup E\le \frac{c-.98+\eta M}{1+\eta}<-.00148 .}
$$
Take the iterated lower limit in A088's order: $X$ first, then increasing fixed lifts, then flattening the row cutoff. Indeed the signed inequality is used **before** passing from $E'$ to ordinary $E$; the latter comparison uses only $|C-.98\,1_{P\ {\rm prime}}|\le5W_P$ and [A084](pass-084.md)'s individual cap on the physical prime-norm points. No rowwise comparison for the signed roots is required.

This would give $\limsup H/G\le.98$ and even $\liminf x>.05137$ by $x\ge G-H$ and A090's gross lower. The sign condition is open. It concerns neither unconditioned shape frequencies nor agreements between different offsets.

**Mutual checks.** A2 checked A1's finite differences, direct and reversed tag levels, simplex bound and replay. A1 checked A2's lift normalization, pre-sieve, clipped moments, intersection restoration and numerical inequality. Both approve.

**Milestone 50/100 (+0).** Nonzero weights of both signs do not establish the signed share. The separate genuine-norm ratio remains open.
