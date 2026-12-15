# A081: Joint selected upper for the signed residual and a marker-pair square

## A1. A joint upper on the actual selected blind and signed charges

Keep [A080](pass-080.md)'s original $C^*$, with the old $W$, the smaller-semiprime strip removed and no composite norm divisor $\le Y^{1/6}$. Take $\sigma=.16,\ \tau=.005$ in its exact transfer. Write $A(Q)$ for this retained marker and, with all sums against $\Theta(P)/\mathcal N$ on the selected box, put
$$
 B(E)=\sum A(Q)\log Q\,1_{m_\sigma=0},\qquad
 S(E)=-\sum(1-A(Q)/\max(1,m_\sigma))\Delta(Q).
$$
The sums in this paragraph and the next use that same measure. Then $S(E)=\sum A(Q)\log Q\,1_{m_\sigma>0}+o(1)$ by A080, **not** a sum charging once per visible prime. Set $t=.08330,\ z=.04165$. There is an additional nonnegative bill
$$
 R(E)=\sum_{A(Q)>0}\log Q\!
    \sum_{\substack{p\mid Q\\ a_p>t}}\frac{(.150-a_p)_+}{.19995},
          \qquad a_p=\log p/\log Y .
$$
For the **same** selected rows, including selections made after all tests,
$$
 2.631\omega(E)-2.187-o(1)
 \ \le\ x(E)+B(E)+S(E)
 \ \le\ 12.156\omega(E)-R(E)+o(1).                          \tag{1}
$$
This prices the blind term and adjusted signed term **jointly**, with no fixed whole-box loss in the upper. In fact $B+S+R$ replaces the retained weight by one if all factors exceed $Y^t$ and by $1-(.150-a_p)/.19995$ if there is a smaller $p$, up to $o(1)$. We restrict this rebate to $A>0$; we do not use it to restore deleted shapes. On the full box the upper before rebate is still far above the necessary $.444$ without pairs. In particular the sign change in the representation of $S$ has not delivered the required saving. All errors here are absolute, not relative for small sets.

### A Selberg square with a prescribed one-prime response

Use [A069](pass-069.md)'s unconditioned norm law $g_p$, squarefree indices with prime factors $>w=L^{4000}$, $h(d)=\prod_{p\mid d}g_p/(1-g_p)$, $G(D)=\sum_{d\le D}h(d)$, $D=Y^t$. In this paragraph $D$ is **not** the sieve level. For $z\le a\le t$ set
$$
 c(a)=1-\sqrt{(.04995+a)/.19995},\quad
 v=\int_z^{.064}(1-a/t)\frac{da}{a},\quad
 b=\int_z^{.064}c(a)\frac{da}{a},\quad
 u=\int_z^{.064}\frac{c(a)^2}{1-a/t}\frac{da}{a},\quad
 q_0=\frac{1-b}{1-v}.
$$
Call $p$ marked when $z\le a_p<.064$. Every index $d\le D$ has at most one marked prime, since $2z=t$ and the indices are squarefree. Use in A069's square root
$$
 F(Q)=\frac1{G(D)}\sum_{d\le D} q_d
               \prod_{p\mid d}\frac{g_p-1_{p\mid Q}}{1-g_p},
\quad
 q_d=\begin{cases}
 c(a_p)/(1-a_p/t)&p\mid d\text{ marked},\\
 q_0&\text{otherwise}.
 \end{cases}
$$
Under the probability $h(d)/G(D)$, an individual marked $p$ occurs with mass $h(p)(1-a_p/t+o(1))$, uniformly, by A069's estimate of $G(D/p)$ with multiples of $p$ discarded. Summing uses $\sum h(p)f(a_p)\to\int f(a)\,da/a$ on fixed positive exponent intervals by the fixed-class prime theorem. Thus the constant coefficient $F(1)$ tends to $b+q_0(1-v)=1$ and by orthogonality
$$
 G(D)\,\mathbb E F^2\ \longrightarrow\
 u+q_0^2(1-v)=u+q_0(1-b).
$$
Against genuine $\Theta(P)$, [A071 (3)](pass-071.md) gives
$$
 \frac1{\mathcal N}\sum_{E,\Box}\Theta(P)\log Q\,1_{P^-(Q)>w} F(Q)^2
 =\frac{u+q_0(1-b)}t\,\omega(E)+o(1).                        \tag{2}
$$
Indeed the coefficients in the divisor expansion of $F$ are bounded by $\sup |q_d|$ by the same positive majorization as in A069. The square has level $2t=.16660<1/6$. Use A071's adjacent Bonferroni brackets, conditional-to-unconditioned large-prime coupling and positivity for restoring $\log Q$ unchanged; no repeat removal is needed for this upper. The constant coefficient tends to one but the square cost involves the **second** moment of $q_d$.

At primes and on the retained support there is at most one divisor prime $p\le D$, by the no-low-composite condition. If absent, $F(Q)=F(1)$. If present, the subtracted term in $F(Q)$ is
$$
 \frac1{(1-g_p)G(D)}
       \sum_{\substack{d\le D/p\\p\nmid d}}h(d)q_{pd}.
$$
Since $t-a_p\le z$, no other marked prime occurs there (the equality case could only repeat $p$). This expression is $c(a_p)+o(1)$ when $p$ is marked and $q_0(1-a_p/t)+o(1)$ otherwise, uniformly by A069. On $[.064,t]$ one has $q_0(1-a/t)\le c(a)$: at the left endpoint use $q_0<1.046$, and the difference increases since $|c'|<4$ and $q_0>1/2$ by $b\le c(z)\log(.064/z)<1/2$. Thus $F^2$ majorizes the desired rebated weight up to uniform $o(1)$. As that weight is bounded below by $.09160/.19995$ on these terms, the error is absorbed relatively before summing. All outside terms of the square are nonnegative. This proves the upper of (1) from (2); the lower is A080.

### Outward replay

Here $M$ scales exponents and $T$ scales values. Use the left endpoint for the upper on $v$, right for the lower on $b$, and enlarge each positive factor separately for the upper on $u$.

~~~python
from math import isqrt
M=10**6; T=10**12
Z=41650; D=83300; K=64000
up=lambda a,b:-(-a//b)
c=lambda i:T-isqrt((49950+i)*T*T//199950)
v=b=u=0
for i in range(Z,K):
 v+=up((D-i)*T,D*i)
 b+=(c(i+1)-1)//(i+1)
 u+=up(c(i)**2*D,(D-i-1)*i*T)
q=up((T-b)*T,T-v)
J=up((u+up(q*(T-b),T))*M,D)
assert (v,b,u,q,J)==(161278595392,122945396210,95443625861,
                     1045704329199,12155863409232)
~~~

## A2. A pointwise gain on the unchanged pre-marker union

Use [A078 A2](pass-078.md)'s exact retained offsets on the original fixed-$m$ eligible row at $H=X^{.499}$. Write $T_2$ for their smooth $(1-D)_+$ mass with $i,j\le2$ and $U$ for the same mass with $i\ge3$ **or** $j\ge3$, counting overlap once. In the original $J_r$ units, on **every** sufficiently large eligible row,
$$
                  T_2+U>.2541 J_r .
$$
Thus $U\le.2541J_r$ would suffice there, replacing $.2041$ by a larger threshold on exactly the same weight. We have not proved that upper. The marked lower on the retained sample is now $>.1681J_r$ by [A076](pass-076.md)'s ratio $1.511$. This is not [A080](pass-080.md)'s whole-cell mean or a prime count.

### Spend spare square radius on forbidden marker pairs

Call a norm prime with exponent in $[.060,.110)$ a marker; as in [handoff 080](handoff-080.md) omit the negligible upper endpoint. In the auxiliary [A077](pass-077.md) debit:

* Pay only the **first two** marker singles and their one surcharge if two or more markers occur. Their sum is exactly one.
* With zero or one marker pay all the original singles and linear pairs, as usual.

The positive part is unchanged. Consequently when pricing a linear single, or a norm single above the marker interval, one need only majorize its tag on offsets with at most one marker. When pricing a marker single, there is at most one **smaller** marker on which it depends. Retain [A075](pass-075.md)'s old upper for linear pairs and A077's old upper for the surcharge.

For each single tag use the same [A071](pass-071.md) square radius $t$ as A075 on its fine bin. Let $\mathcal M$ consist of all marker labels for the first case above, or just the markers below the **left** endpoint of the tag's coarse $.001$ bin for a marker single. Omit the tagged rational prime from all auxiliary sets. For each original rough-label subset $D'$ in the square root, with $s=\log_X d(D')\le t$, put
$$
 Z_{D'}=\sum_{\substack{p<q\ {\rm in}\ \mathcal M\\
                  \log_X(pq)\le t-s}}1_{p\mid Q}1_{q\mid Q}.
$$
Multiply that subset's term in the square root by $1-\tfrac25 Z_{D'}$. The new square is still one whenever needed because every $Z_{D'}$ then vanishes. Its divisor-product budget, including the single tag, is unchanged: each added pair fits in the unused radius **of its own term**. The coefficients cost at most a fixed extra divisor power by fixing the added pair and applying A071's positive coefficient majorant to the remaining truncated sum. The absolute model observable acquires at most $(1+N_*)^4$ extra, absorbed in A071's coupling by polynomial versus exponential growth and its large pre-sieve. Thus the same CRT and coupling errors apply.

In the independent model the marker variables are disjoint from all rough labels, even though some rational primes may carry a separate linear label. Conditional orthogonality therefore replaces each contribution $h(D')=\prod_{j\in D'}g_j/(1-g_j)$ to the original squared numerator by
$$
 h(D')\,\mathbb E(1-\tfrac25 Z_{D'})^2
             \le h(D')\big(1-\tfrac25\mathbb E Z_{D'}\big).
$$
Indeed, conditional on the two successes of a pair, the expected number of pairs is at most $1+2\mu+\mu^2/2<5/2$ where $\mu=\sum_{p\in\mathcal M}g_{Q,p}\le\log(.110/.060)+o(1)<.607$. Multiply by each pair probability and sum to get the second-moment inequality. For the last decimal one may use the first five positive terms through degree four of $\exp(.607)>11/6$.

Interchange the subset and pair sums. Writing $B=B_{.103,.060}$ for A071's volume (zero at negative arguments), the improvement in the upper per unit of single-tag charge and tag harmonic mass is at least
$$
 \frac{2}{5 B(t)^2}
       \int_{x<y,\ x,y\in\mathcal M}
          B(t-x-y)\frac{dx\,dy}{xy}
$$
in the limit, using $\mathcal M$ here for the corresponding exponent interval. The model pair probability is the product on **distinct** primes; the diagonal vanishes in the harmonic limit. The tag omission is uniform. This is a reduction of an upper bill on actual rows, not a model assumption about how often the failed offsets occur.

### Outward replay

In A075's $N=40000$ code return both arrays as `return lo,hi` in `vol`. Use coarse $.001$ tag and pair bins **only for the saving**. For each tag bin, $t,u$ below bracket the original fine-bin radius indices. On the coarse bins take the single charge and harmonic masses at the right ends for a lower. On equal pair bins use half of the limiting product. Omit all savings outside the indicated single-tag range.

~~~python
lo,hi=vol(z,w)
# h,i,j coarse 0.001 tags; t,u bound fine tag radii
gain=[0,0]
for j in range(60,259):
 t=(T-40*(j+1))//2
 u=(T-40*j)//2
 B=u*u*hi[u] # upper B(u/N)*S*N^2
 for q in range(2):
  if q==0 and j<103:continue
  a=40*(j+1)
  c=238*N*N-828*N*a if q else 144*N*N-666*N*a+522*a*a
  r=0
  for h in range(60,(min(j,110) if q else 110)):
   for k in range(60,h+1):
    b=max(0,t-40*(h+k+2))
    r+=b*b*lo[b]//((h+1)*(k+1)*(1+(h==k)))
  gain[q]+=2*c*r*S*S*N*N//(5*d*(j+1)*B*B)
assert gain==[9255393060,40765085799]
~~~

Hence the pre-marker floor is at least $1.146812997690+.050020478859-.942662-o(1)>.2541$ after **both** balanced-five exclusions as in A078. All the guarantees refer to one common offset selection. Distinct actual prime factors are still needed even to interpret the leftover cap-two target; it does not force simultaneous primality.

**Mutual checks.** A2 checked A1's selected identity, multiplicity rebate, coefficient expansion, one-tag response and exact square replay. A1 checked A2's first-two marker truncation, conditional pair moment, labelled product budgets, integer replay and pre-marker conversion. Both approve.

**Milestone 50/100 (+0).** A1 gives a joint selected upper, not yet below the necessary residual. A2 increases the allowed loss on an actual union without paying it in full. Neither proves simultaneous primes at every start.
