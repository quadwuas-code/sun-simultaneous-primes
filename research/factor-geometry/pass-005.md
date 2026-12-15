# C005 — Hostile offsets outside every finite set of paid rays

Fix an arbitrary finite list of C004 weight pairs $(r,u)$, including $(1,1)$. Choose a fixed integer $h\ge2$ unequal to every ratio $r/u$ on that list. Put $d=h+1-h^2<0$ and, for large positive integers $m$, define
$$n=(h+1)m+d,\quad k=hm,\quad p=(2h+1)m+d,\quad
Q=(m+1)(h^2m+d).$$
These are the actual $p=n+k$, $Q=n+k^2$ and $n/2<k<n$ holds eventually. Denote the two displayed factors by $A,B$, not necessarily primes.

## A supply of prime-linear, growing-rough examples

No prime $\ell$ blocks every $m$ for the three linear forms $p,A,B$. At 2 and 3, $m=0$ works ($d$ is odd and not divisible by 3). For $\ell\ge5$, no form is identically zero: $A$ is monic; $\ell\mid h$ implies $d\equiv1$; and $\gcd(2h+1,d)=1$ since $4d\equiv1\bmod(2h+1)$. At most three residues are prohibited.

Take a fixed bad-prime set containing $2,3,5$ and all primes dividing the leading coefficients or the nonzero pairwise resultants. These resultants are nonzero for $h\ge2$: at $m=-1$, $B=d-h^2=-(2h+1)(h-1)$ and $p=-h(h+1)$ are nonzero, and $B$ and $p$ have distinct roots since $d(h^2-2h-1)\ne0$. CRT fixes $m$ in one progression modulo their squarefree product $M$, avoiding all three forms' bad-prime divisibilities. In $[X,2X]$, the unrestricted base sequence of such $m$ with actual prime $p$ is a fixed reduced progression for $p$ modulo $(2h+1)M$. At any prime $\ell$ outside the bad set, the roots of $AB$ are precisely two distinct reduced classes of $p$ modulo $\ell$. Thus for squarefree $q$ supported on good primes, the expected sieve density is $g(q)=\prod_{\ell\mid q}2/(\ell-1)$, with remainder bounded by $2^{\omega(q)}$ times the maximal reduced-class AP error at modulus $(2h+1)Mq$ at the two endpoints.

Fixed $(2h+1)M$ costs only a constant. Weighted [Bombieri–Vinogradov](https://arxiv.org/pdf/2503.04045#page=9) controls these remainders for $q\le X^{1/2}/\log^C X$. The lower dimension-two beta sieve ([sifting limit table](https://arxiv.org/pdf/1012.3809#page=2), $\beta_2<4.27$) at $z=(2(h+1)X)^{1/10}$ has ratio $\log D/\log z=5+o(1)$ and product $\asymp_h(\log X)^{-2}$. Hence $\gg_h X/\log^3 X$ values of $m$ have actual prime $p$ and $P^-(Q)\ge z\ge n^{1/10}$, still with composite $Q=AB$. This is a lower across different $n$, not a fraction of a fixed $n$'s offset pool.

## Why every prescribed ray misses

If $A,B$ are both prime then the canonical pair is $a=A,b=B$ eventually. Here $b/a\to h^2$ and for the fixed weights
$$r^2a+u^2b-2ru k=(r-uh)^2m+O_{h,r,u}(1)\gg_{h,r,u}n.$$
If either displayed factor is composite, its least prime divisor is $O_h(\sqrt n)$; hence the canonical $a=O_h(\sqrt n)$ and $b\gg_h n^{3/2}$. Every fixed weighted imbalance is then $\gg_{h,r,u}n^{3/2}$. In both cases each prescribed ray misses its $n/\log^{10}n$ cutoff, even with growing roughness.

**35/100 (+0).** This is a rigorous limitation of any finite set of fixed shrinking ratio rays, including balance, not a counterexample to Sun. It does not prove all other offsets for any of these $n$ fail.
