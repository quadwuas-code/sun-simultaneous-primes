# C001 — Exact ledger and uniform narrow upper

Use the common high-half window $n/2<k\le n$, $n\ge2$. An offset is active if $p=n+k$ is actually prime and $\gcd(Q,30030)=1$ for $Q=n+k^2$ (the primes through 13). Put $B=\lfloor n^{1/4}\rfloor$.

On an active row with composite $Q$, let $a$ be its least prime divisor and $b=Q/a$. The canonical pair has $1<a\le b$. Set $s=a+b-2k$ and $t=b-a$. The inequality $a+b\ge2\sqrt Q>2k$ makes $s>0$; both are even because $Q$ is odd. Expanding gives
$$t^2=s^2+4ks-4n.$$
Thus $k=(t^2-s^2+4n)/(4s)$ and $a,b=(2k+s\mp t)/2$. Inverting $(s,t)$ requires all original gates, integer divisibility, $a>1$, and least-prime-divisor status. This proves equality of the full narrow tuple sets. The three disjoint exits are prime $Q$, narrow composite ($s\le B$), and wide composite ($s>B$).

For fixed $2\le s\le B\le n$, the number of nonnegative integers $t$ with $t^2\le s^2+4ns-4n\le5ns$ is $O(\sqrt{ns})$. Each $(s,t)$ determines at most one $k$; this overcounts before the prime, filter and canonical gates, so the active narrow count is
$$O(\sqrt nB^{3/2})=O(n^{7/8})=o(n/\log^3n).$$
A compatible high-half lower of order $n/\log^3n$ would therefore leave only prime and wide composite mass at that scale. The original whole-window lower is not itself such a high-half lower, and wide composites remain unpaid.

## Exact regression

For $2\le n\le320$: 2,281 active offsets = 1,261 prime + 39 narrow + 981 wide. Least-factor and inverted-square codes agree on all 39 tuples. Checksums $(\sum k,\sum s,\sum a,\sum b,\sum nk)=(5200,90,4849,5641,1175682)$. Active controls:
- $(42,25)$: $p=67,Q=23\cdot29,s=2=B$.
- $(42,31)$: $p=73,Q=17\cdot59,s=14>B$ despite passing the filter.
- $(45,22)$: $p=67,Q=23^2$ passes the prime filter but is outside the high-half window.
- $(21,16)$: $p=37,Q=277$, a genuine prime pair.

Reproduce in Python:

```python
from math import isqrt,gcd
from collections import Counter
N=320
A=list(range(N*N+N+1))
for p in range(2,isqrt(len(A)-1)+1):
    if A[p]==p:
        for j in range(p*p,len(A),p):
            if A[j]==j: A[j]=p
def prime(x): return x>1 and A[x]==x
pairs=set()
geom=set()
tally=Counter()
for n in range(2,N+1):
    B=isqrt(isqrt(n))
    for k in range(n//2+1,n+1):
        p,Q=n+k,n+k*k
        if not prime(p) or gcd(Q,30030)!=1: continue
        if prime(Q): tally['prime']+=1; continue
        a=A[Q]; b=Q//a; s=a+b-2*k
        if s<=B: pairs.add((n,k,a,b,s)); tally['narrow']+=1
        else: tally['wide']+=1
    for s in range(2,B+1,2):
        for t in range(0,isqrt(s*s+4*n*s-4*n)+1,2):
            div,rem=divmod(t*t-s*s+4*n,4*s)
            k=div
            if rem or not (n<2*k<=2*n): continue
            a,b=(2*k+s-t)//2,(2*k+s+t)//2
            Q=n+k*k
            if a>1 and A[Q]==a and a*b==Q and prime(n+k) and gcd(Q,30030)==1:
                geom.add((n,k,a,b,s))
assert geom==pairs
print(tally, len(pairs), sorted(pairs))
```

**20/100 (+20).** Both the reproducible narrow ledger and a uniform narrow upper on the exact window are established. No wide bound or conjecture proof.
