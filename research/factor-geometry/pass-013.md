# C013 — Opposite signs at full average scale; exact within-offset pairing

**35/100 (+0).** C1 proves both signs separately carry order **at least** $X^2$ in total log-weight, not just the $X^2/\log X$ prime-divisor lower of [C012](pass-012.md). C2 identifies exactly what else can cancel at a selected offset, with a particularly simple criterion for prime anchors. Jointly checked. These are raw central results, not an estimate of signed cancellation or a result on the rough denominator.

## C1: two large opposing populations

Write $W_\sigma(n)$ for the sum of $\log d$ over the [C011](pass-011.md) ordered central tuples with $-\mu(d)=\sigma$, for either $\sigma=\pm1$. For all large $X$,
$$ \sum_{X\le n\le4X} W_\sigma(n)\gg X^2.$$
Thus for each sign some $n$ has $W_\sigma(n)\gg n$; the same $n$ for both signs is **not** asserted. The bounds survive C011's absolute exclusions.

**Choice of divisors.** Keep C012's intervals $d\in[X,(1+\delta)X]$, $p\in J=[(3-\delta)X,3X)$, $p$ prime. Now let $d=a\ell$ where $a\le A=X^{1/10}$ is odd squarefree, $\mu(a)=\sigma$, and $\ell$ is prime. The decomposition is unique because $\ell\ge X^{9/10}$. For each $a$ there are $\asymp\delta X/(a\log X)$ such primes by the prime number theorem, with absolute comparison constants for each fixed small $\delta>0$ and sufficiently large $X$.

Let $\rho_a(p)$ count roots of $r^2-r+p=0\bmod a$. Its size is at most $\tau(a)$, and its mean over unit $p\bmod a$ is
$$g(a)=\prod_{q\mid a}\frac{q-2}{q-1},$$
since precisely $q-2$ choices of $r\bmod q$ give a nonzero $r-r^2$. The total number of roots modulo $d$ over our pairs equals
$$\sum_{a}\sum_{\ell}\sum_{p\in J\ {\rm prime}}\rho_a(p)\left(1+\left(\frac{1-4p}{\ell}\right)\right).$$

For the constant term use the [B001 weighted Bombieri–Vinogradov input](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02988571f687d76866e0fefd2a6e07cd0455c12b/research/pointwise-sieve/pass-001.md) at both endpoints. If $E_a$ is the max unit-class error against $\#\{p\in J\}/\varphi(a)$, the error for each $\ell$ is at most $\tau(a)\varphi(a)E_a$. Summing gives $\ll (X/\log X)\sum_a\tau(a)E_a\ll X^2/\log^6 X$. For each sign,
$$\sum_{a}\frac{g(a)}a\gg\log X.$$
Indeed pair each squarefree $b\le A/3$ coprime to $6$ with $3b$; one has the required sign and contributes at least $g(b)/(6b)$. The harmonic mass of such $b$ is $\gg\log A$ by positive squarefree density in that set; $\sum_b1/(bg(b))\ll\log A$ by the Euler product since $1/g(q)=1+O(1/q)$ for $q\ge5$. Cauchy proves the claim. Hence the main term is $\gg\delta^2 X^2/\log X$.

The character term is negligible. At fixed $a$ put $L=X/a$; by Cauchy in $p$, extension of the second moment to all integers of $J$ and the [C012 Burgess argument](pass-012.md), its absolute value is
$$\ll_\varepsilon\tau(a)\left(X\sqrt L+X^{3/4+\varepsilon}L^{19/16}\right).$$
Indeed the diagonal costs $O(LX)$ in the second moment, and each distinct prime pair costs $O_\varepsilon(X^{1/2+\varepsilon}L^{3/8})$. Summing in $a$ gives $O_\varepsilon(X^{31/16+2\varepsilon})$.

**Composite-modulus edge control.** Again discard roots within $8\delta d+2$ of $0,d/2,d$. The Selberg argument of C012 works for odd squarefree $d$ after restricting the weights to $(h,d)=1$ and changing $G$ to $G_d$ with $(s,d)=1$. We have $G_d\ge(\varphi(d)/d)G$ by splitting off the part of $s$ supported on $d$ and dropping its size constraint. For nonzero frequency $j$ the completed quadratic sum is at most $\sqrt{d(j,d)}$ by CRT, including degenerate local frequencies. Since $\sum_{1\le j\le d/2}\sqrt{(j,d)}/j\ll\tau(d)\log d$, the discarded count for this $d$ is
$$\ll\frac{\delta^2 X}{\log X}\frac d{\varphi(d)}+R^4\sqrt d\,\tau(d)\log^2 d,\qquad R=\lfloor d^{.08}\rfloor.$$
The second term is $O(X^{.82+o(1)})$. The sum of $d/\varphi(d)$ over the chosen divisors is $\ll(\delta X/\log X)\sum_{a\le A}1/\varphi(a)\ll\delta X$ by the harmonic Euler product. Thus the edge cost is $O(\delta^3 X^2/\log X)+o(X^2/\log X)$, absorbed for fixed sufficiently small $\delta$.

Pair roots by $r\leftrightarrow d+1-r$; $0,1$ are impossible and a fixed point is discarded. Dropping also the mates of discarded roots costs at most twice the preceding debit. Each remaining smaller representative gives the C012 lift $k=d+r$, $n=p-k$, $m=(k^2+n)/d$. Multiple root pairs per $(p,d)$ are allowed: $n,k,d$ recover $p,r$, so they are distinct ordered incidences. Multiplying by $\log d$ proves the assertion.

## C2: exact local competitors

For those lifts $1.5d<n<2d$ and $d<m<(3/2)n$ for large $X$, since $r/d<1/2-8\delta$ and $m\le(1.5-8\delta)^2 d+2$. Remove $\ell\mid m$ at negligible aggregate cost by C011, since $\ell^2\mid Q$. Now **all** central unordered pairs at this $k$ have exactly one factor carrying $\ell$, and are precisely
$$\{\ell c,\,am/c\},\qquad c\mid am,\qquad n/2<\ell c,\,am/c\le2n$$
where both factors must satisfy both bounds. Necessarily $3a/4<c<3a$ by the two lower bounds. Writing $c/a=b/h$ in lowest terms gives $h\mid a$, $b\mid m$ and $3h/4<b<3h$. Thus only divisors $b<3a$ of $m$ need testing against the exact windows.

If $m$ has no prime below $3a$ (automatic at $a=1$ because $Q$ is odd), then $b=1$ forces $h=1$ and only $\{d,m\}$ survives. The **complete central sum at this offset** is
$$ \mu(a)\log d-\mu(m)\log m.$$
It has sign $\mu(a)$ and magnitude at least $\log d$ if $\mu(m)\ne\mu(a)$; otherwise it is $\mu(a)\log(d/m)=O(1)$. No distribution of $\mu(m)$ is assumed. The offsets must not be summed over multiple anchors without deduplication.

The two populations above count **orientations**, not offsets classified by this net sign. In particular the opposite large lower bounds do not imply a large difference, nor do they establish the cancellation needed by B010.