# A074: One genuine prime with a seven-factor partner and a paired marker charge

## A1. Price the genuine-prime margin on one explicit part of the signed norm tail

For the full $m=1$ box of [A073](pass-073.md) set
$$
 D=.1666,\qquad z=D/4=.04165,\qquad y=.1645,\qquad b=8y-1-.00005.
$$
Write $a_p=\log p/L$ and
$$
 W(Q)=1_{Q\ {\rm squarefree},\,P^-(Q)\ge Y^z}
      \left(1-b^{-1}\sum_{p\mid Q}(y-a_p)_+\right)_+ .
$$
Here $P^-$ means the least prime factor. This is one on primes and zero at $\Omega(Q)\ge8$ since $Q\le3Y$. Use $s=t=.0416$ in A073 and define
$$
 C_7(E)=-\mathcal N^{-1}
 \sum_{\substack{r\in E,\,k\in\Box_r\\2\le\Omega(Q)\le7}}
            \Theta(P) W(Q) E_Q(Q).
$$
This mass is nonnegative: on its retained support all prime factors exceed $S,T$, and for every prime $p\mid Q$ the sum of $\mu(d)$ over $d\mid Q/p,\ d>S$ is $-1$. Hence $E_Q(Q)=-\log Q$ there. This is a **genuine linear-prime** test, not A073's two-composite sum itself. We obtain
$$
 x(E)+C_7(E)\ \ge\ 4.92\,\omega(E)-o(1)                         \tag{1}
$$
uniformly even on the actual pair-free selections. Thus on these selections the real $P$-prime side must carry at least this much **negative** long-norm mass in six composite factor counts. A strict saving below $4.92\omega(E)$ for $C_7(E)$ by a fixed positive amount on sets of nonvanishing local mass would give genuine pairs there. No such saving is proved.

There is also a rowwise conclusion **for every fixed positive squarefree kernel** $m$. Replace $r^2$ in $n,P,Q$ by $n=mr^2$ and keep the same $P$ and $k$ windows. For every fixed $A>0$, all but $O_{A,m}(\sqrt Y L^{-A})$ full rows have
$$
 \sum_{k\in\Box_r}\Theta(P)\log Q\,W(Q)>4.92\,\ell_r\,\sigma_{\infty,m}(r),
 \qquad
 \sigma_{\infty,m}(r)=\prod_p
 \frac{1-\#\{k\bmod p:p\mid PQ\}/p}{(1-1/p)^2}.                  \tag{2}
$$
In particular these rows have $\gg_m\sqrt Y/L^2$ offsets with $P$ prime and $Q$ squarefree with at most seven factors. We do **not** use a Gaussian-prime theorem at $m\ne1$, nor transfer an ambient exceptional count to this sparse sample.

### Derivation

The left side of (1) is exactly the selected sum in (2) divided by $\mathcal N$ at $m=1$. Use [A071 (3)](pass-071.md) with a level strictly between $D$ and $1/6$. The row endpoints $mr^2+\lfloor H/2\rfloor$ are still spaced by $\gg\sqrt Y$; all full-row thickening intervals lie in $[Y,2Y]$. Thus with any fixed divisor power on the error and any fixed $B$, on each full row except $O_{A,m}(\sqrt Y L^{-A})$ of them the total error is $\ll\ell_r L^{-B}$ by Markov with larger saving. At squarefree $d$ the law of $d\mid Q$ against $\Theta(P)$ is consequently the multiplicative model $g_r$ conditional on $P$ being a unit, with the remaining error bounded by $2^{\omega(d)}$ times the AP error. In particular $1-g_r(p)=(1-\nu_r(p)/p)/(1-1/p)$ with $\nu_r(p)$ the root count in (2).

Pre-sieve at $w=L^{4000}$ as in A071 using adjacent Bonferroni brackets of level $Y^{o(1)}$. For $p>w$, outside primes dividing $2n(n+1)$ the model has $g_r(p)=(1+\chi_{-m}(p))/(p-1)$, where the character is the quadratic symbol of $-m$. Exceptional primes above $w$ cost $O_m(L/w)$ in the reciprocal sums. Thus for fixed $c>0$,
$$
 \prod_{p<Y^c}(1-g_r(p))\sim
   \frac{e^{-\gamma}}{c L}\sigma_{\infty,m}(r)
$$
uniformly, by the fixed-field prime number theorem and Mertens. Above $w$ the dimension-one sieve product condition has error tending uniformly to zero, by the same estimates on every subinterval. The singular factor is bounded below in terms of $m$: for $p\ge5$ the root count never exceeds $2+\chi_{-m}(p)$, and at 2 and 3 it is strictly below $p$. The lower product converges by the fixed character. The upper factors at exceptional primes cost at most a log power. No uniformity in growing fields is asserted.

Apply the dimension-one linear sieve with the normalization of [A053](pass-053.md) and [A070](pass-070.md), in units $\ell_r\sigma_{\infty,m}(r)/L$ for counts weighted with $\Theta(P)$ alone. The gross lower on $Q$ rough at $z$ at level $D$ is $2\log 3/D+o(1)$ since $D/z=4$. Subtract the untruncated factor bill. After tagging $p$ in a fixed prime-log bin $[a,a')\subset[z,y]$ use the upper sieve at level $D-a'$; its normalized price per unit of $g_r(p)$ is $2/(D-a')+o(1)$ since $0<(D-y)/z\le(D-a')/z\le3$. If $(D-a')/z<1$ one may relax the sieving floor to exponent $(D-a')/2$, giving ratio 2 and the same upper price. All tag, sieve and pre-sieve terms together have level $Y^{D+o(1)}$ and at most divisor/log losses on their coefficients, so the same row discrepancy suffices. Removing the tag itself from the sieve changes no main factor. The sums of $g_r(p)$ in each fixed bin tend to $\log(a'/a)$ uniformly, including the exceptional-prime bound above.

The limiting lower after refining the bins is therefore
$$
 \frac{2\log3}D-\frac2b\int_z^y\frac{y-a}{a(D-a)}\,da
 =\frac{2\log3}D-\frac2b
 \left[\frac yD\log\frac yz+
   \left(1-\frac yD\right)\log\frac{D-y}{D-z}\right]
 =4.9291458\ldots .
$$
For example these decimals can be enclosed by summing $2\sum_{j=0}^{999} t^{2j+1}/(2j+1)$ at $t=(x-1)/(x+1)$ for each logarithm, with error $\le2|t|^{2001}/(2001(1-t^2))$. A sufficiently fine **fixed** partition retains the stated slack. The positive part only increases the lower. Repeated factors on the rough support cost $o(\ell_r/L)$ even with the prime weight by A070's individual-row removal, now with floor $.04165$, length $\asymp\sqrt Y$ and the same split at $Y^{.44}$. Finally $\log Q\ge L$. This proves (2); at $m=1$ the excluded and partial rows have $o(1)$ normalized local mass by A070's bounded moments, proving (1).

## A2. No exceptional rows for a nine-factor total: a paired marker bill

For [A072 A2](pass-072.md)'s fixed-$m$, $.499$ window, **every** sufficiently large eligible row has the following lower bounds on the original marked count, in the same $J_r$ units.

| Restriction, $i=\Omega(P),j=\Omega(Q)$ | Strict lower |
|---|---:|
| $i,j\le6,\ i+j\le9$ | .80 |
| $i\le5,\ j\le6,\ i+j\le9$ | .17 |
| $i\le6,\ j\le5,\ i+j\le9$ | .14 |

This reduces A072's total by one, including on rows still inside [A073 A2](pass-073.md)'s exceptions. The last two bounds need not hold on the **same offsets**. We do not infer two primes, nor even five factors on each side of one offset.

### Pay the zero marker only when there is a pair

Restrict further to the submask with norm floor $.060$; keep the linear floor $.103$ and the exact half-marker through $.110$. This only discards nonnegative terms from the original count. Starting at $.050,.050$ and levels $.24945,.24945$ as in A072, raise **both** floors to $.060$ together, then only the linear floor. In each simultaneous peel bin the two tagged uppers with floors at the left endpoint cover all removals, including any tie. A072's least-factor argument with the replay below leaves $>41.9068 J_r$ in unmarked squarefree gross mass.

Use parameters $(A,B,C)$ from the three rows of the table below. For a prime factor with $a=\log p/L$ set
\[
 c_P(a)=\frac{(A-Ba)_+}{100(1-.00005)},\qquad
 c_Q(a)=\frac{(A-Ca)_+}{100(1-.00005)}.
\]

| $(A,B,C)$ | $P$ failure | $Q$ failure |
|---|---:|---:|
| $(30,100,100)$ | $i\ge7$ | $j\ge7$ |
| $(36,116,144)$ | $i\ge6$ | $j\ge7$ |
| $(36,144,116)$ | $i\ge7$ | $j\ge6$ |

Let $D$ be the sum of all single charges **plus**, for each unordered pair of distinct $Q$ factors in the marker interval $[.060,.110]$, the surcharge
\[
                  (1-c_Q(a)-c_Q(a'))_+ .
\]
Then $(1-D)/2$ lies below the desired weight pointwise on the gross support. Indeed:

* Either individual failure costs at least one since $Af_P-B\ge100,\ Af_Q-C\ge100$ at the indicated failure thresholds. A total of ten or more also costs one since $10A-B-C=100$. The slack covers $(B+C)\log3/L$ in the numerator eventually.
* Two marked prime factors already cost at least one **with** their pair surcharge. With at most one marked factor the actual half-marker is at least $1/2$.

Thus we avoid insisting on a half-charge on every isolated small tag. The factor $1/2$ **outside** the lower is essential. This is not a lower estimate for the discarded submask.

### The two-tag price

For two different norm tags in bins with upper endpoints $a',b'$, use [A071 A2](pass-071.md)'s coupled square with **both** tags omitted at radius exponent $(.4989-a'-b')/2$. Their tagged divisor product with the square is still at most $X^{.4989}$ before the pre-sieve. The tag pair is independent in the model; the total cost uses half the ordered double sum and may include a nonnegative diagonal in the product of harmonic masses for an upper. The actual diagonal is **not** treated as independent. Coupling and CRT errors remain negligible: two tags only add a divisor power in physical coefficient counts, and the model observable is bounded by a constant times $(1+N_*)^2 4^{N_*}$ in A071's notation. The pair surcharge is increasing in either argument, hence is upper bounded at both right endpoints, unlike the single charges.

Integer replay: start with A072's initialization through the definition of `vol`, including `base` and $T=9978$. The simultaneous peel counts twice up to the new norm floor. One- and two-tag harmonic masses are bounded above at the left endpoints, and the volume below at the rounded-down radius.

~~~python
z,w=2060,1200
peel=0
b=2
for j in range(1000,z,b):
 lo=vol(j,min(j,w))
 t=(T-j-b)//2
 peel+=up((1+(j<w))*b*N*N*S*S,j*t*t*lo[t])
lo=vol(z,w)
gross=base-peel
assert gross==41906807182847
d=100*(N-1)
def one(A,B,h):
 return sum(up(max(A*N-B*j,0)*N*N*S*S,d*j*t*t*lo[t]) for j in range(h,up(A*N,B)) for t in [(T-j-1)//2])
def two(A,B):
 a=0
 for j in range(w,2200):
  for k in range(w,2200):
   t=(T-j-k-2)//2
   c=max(0,d-2*A*N+B*(j+k+2))
   a+=up(c*N*N*S*S,2*d*j*k*t*t*lo[t])
 return a
out=[]
for A,B,C in [(30,100,100),(36,116,144),(36,144,116)]:
 p=one(A,B,z);q=one(A,C,w);r=two(A,C)
 out.append((gross-p-q-r)//2)
assert out==[809049894042,177065332473,146699217367]
~~~

This pays a larger part of the factor-count union on the actual rows. The remaining event $i\ge3$ or $j\ge3$ inside the table is still unpriced.
