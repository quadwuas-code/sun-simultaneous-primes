# B131: Level one for high-half divisors and the full linear-frequency trace

**45/100 (+0).** B1 allows arbitrary masks of original starts in the Type I estimate, but not the cofactor-dependent Type II estimate. B2 pays the linear-frequency part of the short reflected trace at full scope. Both target conclusions remain open.

## B1. The actual linear-prime Type I range reaches level one on the start side

Use $X<n\le2X$, $n/2<k\le n$, $P=n+k$, $Q=n+k^2$, $L=\log X$ and any odd $c\bmod8$. For any odd $d$ (not necessarily squarefree) allow **one** residue $\ell_d\bmod d$ and set
$$
 \mathcal R(n,d)=\{u\bmod d:n+u^2=\ell_d\bmod d,\ (n+u,d)=1\}.
$$
Use $\Theta$ for the genuine log-prime weight. For each root $u$ let $\mathcal E(n,d,u,c)$ be the supremum, over partitions of the integer high half into intervals $J$, of
$$
 \left(\sum_J\left|
  \sum_{\substack{k\in J,\ k\equiv u\bmod d\\P\equiv c\bmod8}}\Theta(P)
              -\frac{|J|}{4\varphi(d)}\right|^2\right)^{1/2}.
$$
For any fixed $K,C>0$ there is a fixed $B$ such that with $D=X/L^B$
$$
  \boxed{\displaystyle
  \sum_{X<n\le2X}\sum_{\substack{d\le D\\d\ {\rm odd}}}
    \tau(d)^C\sum_{u\in\mathcal R(n,d)}\mathcal E(n,d,u,c)
                      \ll_{C,K} X^2 L^{-K}.}                       \tag{A}
$$
This holds simultaneously for all four cells, uniformly in the choices of $\ell_d$ (they cannot vary with $n$). Thus arbitrary row masks, adaptive cuts and divisor coefficients within these weights are permitted. In particular on each [130 handoff](handoff-130.md) interval $I$, outside $O(|I|L^{-J_0})$ starts the entire inner sum is $\le XL^{-J_0}$, for any prescribed $J_0$ by choosing $K>A+2J_0$ and then $B$. The simple case $\ell_d=0$, a single interval, gives main term $|J|\,|\mathcal R(n,d)|/(4\varphi(d))$ for the genuine prime sum with $d\mid Q$: nonunit classes cannot contribute since $P>d$. This near-one level is in **$X$**, not $Q\asymp X^2$.

### Reverse the quadratic fibers before Cauchy

Write $V(q,a)$ for the corresponding variation of $\Theta$ on the class $a\bmod q$, main term $|J|/\varphi(q)$, over partitions of $[1,\lfloor5X\rfloor]$. By [A. Lewko and M. Lewko, Theorem 4](https://arxiv.org/pdf/1111.6190v2#page=2), taking their exponent $B+2$,
$$
                  \sum_{q\le8D}\sum_{a\bmod q}^* V(q,a)^2
                           \ll_B XD L^3 .
$$
Translating by $n$ and adding the two outside intervals only increases the available square sum, so $\mathcal E\le V(8d,a)$ with $a\equiv n+u\bmod d$, $a\equiv c\bmod8$. For fixed $u$, $n$ lies in **one** residue $\ell_d-u^2\bmod d$; there are $O(X/d)$ such starts. The linear class at $d$ is $\ell_d-u^2+u$. For its multiplicities $m_d(a)$, even before removing nonunits,
$$
 \sum_{a\bmod d}m_d(a)^2
 =\#\{u,v\bmod d:d\mid(u-v)(u+v-1)\}
 \le d\tau(d).
$$
Indeed the two factors form invertible affine coordinates since $d$ is odd; for each first factor $r$ there are $(r,d)$ second factors. This step avoids paying a worst-case root count at repeated primes.

Consequently the left side of (A) is at most
$$
 \ll X\left(\sum_{d\le D}\frac{\tau(d)^{2C+1}}d\right)^{1/2}
           (XD L^3)^{1/2}.
$$
The first sum is $O_C(L^{O_C(1)})$ by its Euler product, so increasing $B$ proves (A). The proof takes absolute values **before** summing rows, roots and moduli. It therefore does not require a second application of the transposed [B129](pass-129.md) comparison to a dependent pair of offsets.

### What remains

This pays the small-prefix Type I component of the sieve behind B129 on actual $n$-rows ($d\ll X^{1-\epsilon}$ there for fixed slack, after the separate factor at two). It does **not** transfer the large-prefix Type II component: that coefficient also reads the cofactor $Q/d$, not only its divisibility. In particular the estimate does not imply that the [B096](pass-096.md) signed ratio clears $.006$ on almost every row. The distinction parallels [A127](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/275c441ad0dce6cfa3699bf6375d44517be36f28/research/almost-all/pass-127.md)'s nearby linear donor versus the actual product, but here the prime is unshifted and the root fibers range over the original full shell.

## B2. Remove the entire linear-frequency term at the original simultaneous scope

Use [B129 (B)](pass-129.md)'s decimation, $mT\le W$, $T=\exp(L^{.119})$, $W=\exp(L^u)$, $u=.120$ or $.140$. Fix
$$
                         y=\exp((\log L)^2).
$$
At the physical good starts of [B125 (B)](pass-125.md) and B127–129, with a further $O_\eta(X/W)$ deletions, **simultaneously** over every full offset block, $m$, lift and class of B129, we have for every fixed $C'>0$
$$
 \boxed{\displaystyle
 \sum_{\substack{y<p\le T\\p\nmid2m}}\left|
   \frac m h\sum_{k\in J,\ k\equiv b\bmod m}
     \mathcal F_p(z+j)1_{Q\ {\rm prime}}
              (1_{k\equiv n\bmod p}-1/p)\right|
       \ll_{C'} L^{-C'} B_t B_c .}                                   \tag{B}
$$
Here $\mathcal F_p$ retains the frequencies of the **frozen** linear polynomial whose reduced denominator is divisible by $p$. This is one of the two terms of B129, not a bound for the whole centered trace. It includes both full sign savings, even on suppressed lifts.

### A norm with just one varying residue

Work in a fixed start cell and class $n=a+mz$ having a good witness. Define, using complete averages,
$$
 A_p(z)^2=\mathbb E_{j:\ b+mj\equiv a+mz\bmod p}
                             |\mathcal F_p(z+j)|^2 .
$$
This depends only on $z\bmod p$, since the argument is restricted to $2z+(a-b)/m\bmod p$, all its lifts averaged. Its complete mean square is $\|\mathcal F_p\|_2^2$ since $2$ is invertible. By [B128 (B1)](pass-128.md),
$$
               0\le A_p(z)\ll L^{O(1)} B_t
$$
for **every** residue: subtracting $\mathcal F-\mathcal F_p$ costs at most $\|\mathcal F\|_2$ in this restricted norm because that remainder has no $p$-coordinate. The bound of B128 for the translated linear polynomial only needs the one witness. Adjoining $p$ does not affect this reasoning if the original $m$ contains previously pinned primes: B128's proof uses $w\mid m$, $m\le W$, and the additional class here has just one prime.

At each good physical $z$, Cauchy in the positive quadratic prime measure bounds the summand outside the absolute value in (B), in modulus, by
$$
 \ll\frac{L^{O(1)}B_c}{p}\big(A_p(z)+\|\mathcal F_p\|_2\big)
                  +O(W^{-10A}).
$$
Indeed on the conditional and unconditional progressions use B128's positive comparison for one and the square of the indicated linear polynomial. Under $j=v+pi$ its frequencies still have order at most $D$, including after folding. The class expansions of its square have $W^{O(A)}$ cost, so B128's arbitrary fixed additive precision permits the displayed error **without dividing by a small norm**. Equivalently apply B128's projected quadratic bound and B129's decimated comparison on exactly these two progressions. No complete-CRT upper for the quadratic input at bad starts has been used.

### Concentrate before taking any union

B129's energy count gives $\sum_p \|\mathcal F_p\|_2^2\ll L^{O(1)}B_t^2$. Hence the sum of the means of $A_p(z)/p$, and also $\sum_p\|\mathcal F_p\|_2/p$, is $\ll L^{O(1)}B_t/\sqrt y$. For the centered sum divide by $B_t$ and take the $2s$-th moment with $s=\lceil L^{.16}\rceil$. Complete averaging in $z$ kills every tuple with a singleton prime; the remaining partitions have at most $s$ distinct primes, each multiplicity $e\ge2$ costing
$$
                       \sum_{p>y}p^{-e}\ll y^{1-e}.
$$
Thus the moment is $\ll\exp(O(s\log L))y^{-s}$. Returning to the physical cell of $\asymp h/m$ values of $z$ costs at most $(m/h)T^{4s}\exp(O(s\log L))=X^{-\eta+o(1)}$ by expanding the moment and paying each period separately. This computation uses all starts of the class, not a CRT average conditioned on goodness.

Markov at $y^{-1/4}$ therefore costs at most $\exp(-L^{.15})$ of this class. For each $m$ sum the fractions with their actual class sizes; the offset blocks and all progression choices together cost only $W^{O(A)}$. This proves (B). A cell and class with no good witness needed no estimate.

As in [B130](pass-130.md) one can now spend (B) **pointwise** after pinning the other marks, with lift share at most $\mathcal D(a)/(rd)$ and only logarithmic-power total cost in the normalized moments. Use the summed full-block lengths $\le |I|$ for each interval, not $H$, and still use B127's maximal error only on the original interval. The sole unresolved large-prime term in this reduction has first factor $\mathcal F-\mathcal F_p$ and second factor $(G_c)_p$. The physical quadratic restriction bound does not by itself give a single-residue norm for that term.

**Mutual checks.** B2 checked the variational theorem range and order of maxima, collision multiplicity and weighted Cauchy. B1 checked the restricted norms, positive quadratic comparison, moment completion, suppression and union budget. Signed: sun_r25_b1 and sun_r25_b2.
