# C008 — Growing family of thin rational residue stripes

Fix $0<\alpha<1$. Keep $n/2<k\le n$, actual prime $p=n+k$, $Q=n+k^2$ composite, with canonical least prime factor $a\ge n^\alpha$. For integers $1\le T<n^\alpha$ and $0\le H\le n$, flag offsets for which some integer $1\le t\le T$ has
$$\|tk\|_a\le H,\qquad \|x\|_a=\min_{j\in\mathbb Z}|x-ja|.$$
This flags small-width stripes near $k/a=j/t$ of potentially polynomially growing denominator, not a fixed ratio list. It can be applied with any additional roughness or factor-count gate.

Take an integer $w$ with $|w|\le H$, $tk\equiv w\bmod a$. Then $a\mid(w^2+t^2n)$, an integer in $[1,2n^3]$. For fixed $(t,w)$ this integer has $O_\alpha(1)$ prime divisors $\ge n^\alpha$ by multiplying the distinct factors and taking logs. Each possible $a$ is prime and $a>t$, so there is exactly one $k$ residue class mod $a$. It contains $O(n^{1-\alpha})$ integers in the high-half interval. Summing over $(t,w)$ gives
$$\#\{\text{flagged offsets}\}\ll_\alpha T(H+1)n^{1-\alpha}.$$
Neither independence nor any distribution of quadratic roots in varying moduli is assumed. It is an upper overcount; overlapping stripes must not be charged twice if making an exact ledger. When $w=0$, an actual active offset is impossible: $a\mid k,n$ would imply $a\mid p$, while $a<p$. Removing this class is optional for the bound.

In particular, impose $T(H+1)\le n^\alpha/(\log n)^5$; the count is $o(n/\log^3n)$, even with $T$ a fixed positive power $n^\gamma$, $\gamma<\alpha$. This is distinct from merely refining the C003 logarithmic balance cutoff: the allowed denominators grow and the proof is divisor reconstruction, not discriminant counting. The standard pigeonhole/Dirichlet guarantee is only $\min_{1\le t\le T}\|tk\|_a\le a/(T+1)$ (using $T+1$ positions on the circle). At $a\ge n^\alpha$ this does not force entry into the paid thin stripe width. A finite sanity check with $\alpha=1/2,T=4,H=2$: $n=42,k=25,a=23$ is flagged; same $n,k=31,a=17$ has centered distances $3,6,8,5$ and is missed, with actual $p=73,Q=17\cdot59$.

**35/100 (+0).** Pays a different family which grows with the row, not a covering assertion or a new lower on actual pairs.
