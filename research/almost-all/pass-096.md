# A096: A sparse exact projection obstruction and higher actual composite retention

## A1. The full four-order deficit can hide in one interior semiprime region

Use [A095 (1)](pass-095.md)'s signed test. The following is a **limitation of the projections**, not an estimate on the square box. In [A087](pass-087.md)'s integer-pair model there is a nonnegative law which:

* has **exactly** the product law's one-coordinate marginals and all divisor projections on $P$ through $Y^{1/3}$ or $Q$ through $Y^{1/4}$, against **arbitrary** tests on the other coordinate;
* has no prime pairs, and has $T(.066,5)=-1+o(1)$, the entire discrepancy in **semiprime** $Q$ with both factors $>Y^{.268}$. Every other fixed part of the **composite** norm-shape distribution outside this semiprime region has its product-law prime-$P$ mass exactly.

A087's parity change was spread across many orders and only asymptotically invisible. Here the cancellation at these two levels is finite and exact, and does not need small primes on either side. In particular eliminating orders three to five as a source of excess, even completely, would not suffice by these projections alone.

### A sparse annihilator on the linear integers

Take A087's $\nu_i$ on squarefree integers $Y<n\le2Y$ with no factor $\le w$. These are **not** the physical $(r^2+k,r^2+k^2)$. Let $a$ be the $\nu_P$ mass of primes, $b$ that of semiprimes with both factors $>Y^{1/3}$. By the prime theorem $a\to1$, $b\to\log2$. Write $I=(1/6,1/3]$ for exponents to base $Y$. Use two further disjoint classes:

* $D_p$: semiprimes with one prime $p$ of exponent $s\in I$, the other above $Y^{1/3}$;
* $R$: triples with two prime exponents $s,t\in I$ and the last above $Y^{1/3}$.

On $R$ put $g=(1-s-t)/((1-s)(1-t))\in[0,1]$. Set
$$
 G=\int_R g\,d\nu_P,\qquad
 u_p=\frac{\int_{R,\ p\mid n}g\,d\nu_P}{\nu_P(D_p)},\qquad
 c=(a-b)/G.
$$
In defining $u_p$ take only primes of exponent in $I$. Uniformly in them,
$$
 u_p=\int_I\frac{dt}{t(1-t)}+o(1)=\log(5/2)+o(1),\quad
 G=\tfrac12\log^2(5/2)+o(1).
$$
Indeed at fixed $p$, the semiprime denominator is $(1+o(1))/(p(1-s))$. In the triples the last prime ranges over $(Y/(pq),2Y/(pq)]$ where $q$ has exponent $t$ and $q\ne p$; this interval starts at least at $Y^{1/3}$. Its prime count cancels the numerator $1-s-t$ of $g$ after normalization. The remaining sum is $(1+o(1))/(p(1-s))$ times $\sum_q 1/(q(1-t))$, uniformly by the prime theorem and partial summation. Deleting $q=p$ costs $o(1)$ in that last sum. Summing the numerator over $p$ counts each triple twice. Thus every $D_p$ is nonempty and $0<c<1$, $0<u_p<1$ for large $Y$.

Set $h_P$ equal to $1$ on primes, $-1$ on the $b$ class, $-cu_p$ on $D_p$, $cg$ on $R$, and zero elsewhere. Its integral is exactly $a-b-2cG+cG=0$. For every $1<d\le Y^{1/3}$ the integral against $1_{d\mid n}$ vanishes: only a single $p$ in $I$ can occur, since two already exceed the level, and its charge cancels by construction.

### A single norm region and the actual signed response in this model

Let $a'$ be the $\nu_Q$ mass of primes, $b'$ that of semiprimes with both factors above $Y^{.268}$. Then $a'\to1$ and $b'\to\log(.732/.268)>1$: the split-prime multiplicities cancel the half density as in A087. Put $h_Q=1$ on primes, $-a'/b'$ on this semiprime region and zero elsewhere. This too is bounded by one in magnitude and annihilates all divisors through $Y^{1/4}$, including one. Use
$$
                 d\nu=(1-h_P h_Q)\,d\nu_P d\nu_Q .
$$
This proves positivity and the exact projection claims by separation. In particular every mixed level with $1.5\theta+2\delta<1$ fits on at least one side. The claim concerns the divisor tests themselves, **not** arbitrary further weights on the short side, nor the physical cross-congruences.

The original $S_P$ of [A090](pass-090.md) has divisor level $.333$, so its $h_P$ integral vanishes. On the altered support $S_P^*=S_P$ for sufficiently large $Y$: there is no nontrivial short divisor in the $U$ range. Use A090's fixed-floor approximation: a single visible exponent is $\ge1/6>c_P$ and its limiting $V$ response is uniformly strictly positive, while a pair has product above $Y^{1/3}$. Thus no clipping changes these values for sufficiently large $Y$. Removing primes from this zero integral gives $-a$. On the four composite norm orders the integral of $h_Q$ is $-a'$. Consequently the change in $T(.066,5)$ is exactly $-aa'$.

For the product-law baseline $\int S_P^*\,d\nu_P=1+o(1)$ by A090's mixed moment and clipping on one coordinate, with A087's ordinary interval count: even the longer square uses level $.492<1$ and allows a tiny tag. Removing primes gives $o(1)$, times bounded rough norm volume. Hence the stated model value of $T$. The genuine square-start inequality $\liminf T(.066,5)\ge-.15$ remains open; it needs information absent from this model.

## A2. Increase actual retention by charging the whole rough shell first

Keep **exactly** [A095 A2](pass-095.md)'s positive-composite $Y/v$ test, $.499$ cell, original $W_P,f$ and ordinary row means. On the genuine prime-$Q$ column only, write $U$ for the squarefree $.103$-rough linear mass **without** the half-marker, $S$ for its semiprimes, and $M$ for its portion where $W_P=0$. The following are actual bounds, not the product benchmark:
$$
 \limsup\big(E+1.49x+.49S+.51M\big)<3.99431,\qquad
                    \boxed{\liminf Y/v>11.9496.}
$$
This improves [A095](pass-095.md)'s $11.839$ but is still short of $12.3642$. Here $S$ is unmarked, unlike $D_2$ in [A093](pass-093.md). The three subtracted populations are disjoint: two factors both through $X^{.1635}$ cannot give $P>X$.

### One price before the marker, a different excess afterwards

On the whole $U$ pay $.51$ per offset. For primes the true $E$ charge is $-.98$; for semiprimes it is at most $.02$; on $M$ it vanishes. For $i=\Omega(P)\ge3$ with $W_P>0$, switch only
$$
                 \big(W_P(f-.98)-.51\big)_+.
$$
This is **not** $W_P(f-1.49)_+$. With one small factor the new residual vanishes for every triple, even when the rebate misses completely. With no small factor it sees the joint rebate as before. By [A087](pass-087.md) the whole $U$ costs at most $6.090693+o(1)$. The residual uses [A093](pass-093.md)'s direct price $2/.2489$ on its nonnegative original-grid patterns. The sixth order costs at most $4.02$ times [A084](pass-084.md)'s marked sixth-order volume, and no higher orders remain. All these physical charges are bounded by fixed multiples of the unmarked rough count, so [A086](pass-086.md)'s ordinary extraction applies.

The total switched residual is at most $.88805+o(1)$ by the enclosure below. Thus $.51(6.090693)+.88805<3.99431$ proves the first claim. Use [A095 (A2.1)](pass-095.md) without any change of populations:
$$
 \liminf Y/v\ge 13.366315309875-
 \frac{.08504+.98(10.209355759103)+3.99431}{9.94178}>11.9496.
$$
Neither this nor the prime-column cap establishes $E\le o(1)$.

### Integer replay

Use [A093](pass-093.md)'s sorted-cell upper density $N/(\ell\prod_i a_i)$ with the same original $4000$ bins. Here $b$ is a lower on $NB$; in the last-slot check use its lower index $\ell$ for the left endpoint and upper $r$ for the right endpoint and price. $1/(1+e)$ bounds the marker above, including bins straddling the cutoff, and $[q]_+/(300N(1+e))$ bounds the residual even if $f-.98<0$. The arrays are scaled by $10^{15}$.

~~~python
from itertools import combinations
def price(j,N):
 m=4000//N
 z,y=412//m,654//m
 S=10**15
 D=[0,0]
 R=[N-h-2 if m*h>=1640 and m*(h+2)<=2800 else 0 for h in range(N+1)]
 def run(a,r):
  k=j-len(a)
  if k>1:
   for i in range(max(y,a[-1]) if a else z,r//k+1):
    run(a+[i],r-i)
   return
  l=max(a[-1],r-j+1)
  b=sum(R[i+h] for i,h in combinations(a,2))
  b+=sum(N-r-i-2 for i in a if m*(l+i)>=1640 and m*(r+i+2)<=2800)
  e=int(m*(a[0]+1)<=654)
  q=3*N*(100*(j-1)-98-51*(1+e))-200*b
  if q<=0:return
  den=300*l*(1+e)
  for i in a:den*=i
  D[e]+= -(-q*S//den)
 run([],N)
 return D
A=price(3,4000)
B=price(4,2000)
C=price(5,800)
assert A==[85019886688552,0]
assert B==[9182664795891,10129430717593]
assert C==[1993623189004,4169703302965]
v=100*sum(A+B+C)+402*5586534000
assert 20000*v*100000<88805*2489*100*10**15
~~~

**Mutual checks.** A2 checked A1's uniform prime sums, finite null law, crossed levels, clipping and exact signed displacement. A1 checked A2's disjoint populations, sorted cells, cutoff, sixth order and replayed the six integers and both bounds. Both approve.

**Milestone 50/100 (+0).** The first calculation limits the projections, not the physical values. The second raises a physical lower bound, but neither sufficient target nor a prime-pair lower bound has been attained.
