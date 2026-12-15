# C098: The middle prime spectrum and an even-moment test for a single hit

**55/100 (+0).** Near squares, the remaining Fourier error can be restricted to the middle range of the true prime transform. Separately, a cover of every longer-window offset recovers an exact one-start criterion from a combination of even moments away from the low frequencies. The estimates needed on these two different tests remain open.

## C1. Remove both extremes of the true output spectrum and arbitrary very small sets

On the residual circle $\mathfrak M=(\mathfrak D\cup\mathfrak W)^c$ of [C097 (57)](pass-097.md), write $F=\sum_j A_j K_j$. We have, uniformly in the cell signs, for **every** measurable $\Omega\subset\mathfrak M$ of measure at most $X^{-.604}$,
$$
 \int_\Omega |BF|\ll X^{1.2385+o(1)}.                                    \tag{59}
$$
Thus the outstanding signed integral need only use
$$
 \mathfrak M_*=\{\xi\in\mathfrak M:X^{.498}<|B(\xi)|<X^{.802}\},
$$
with $B$ still the log-weighted genuine-prime transform in C095. Indeed the upper tail has measure $O(X^{-.604}L^2)$ by Parseval and the same proof accepts this log loss. For the lower tail, $\|F\|_2\ll X^{1/2+o(1)}h$: a physical output $p+d_k=s^2+k^2+w$, $0<w\le2h$, has at most $O(hX^{o(1)})$ preimages since each sum of two squares has at most $4\tau(s^2+k^2)$ ordered integral representations (factor in the Gaussian integers), and $p$ and its block are fixed given the output and $k$. There are $O(Xh)$ terms before collecting equal outputs. Thus $\int_{|B|\le X^{.498}}|BF|\ll X^{1.238+o(1)}$. This argument alone saves nothing at typical square-root size.

### A restricted Gram bound with no spacing assumptions on the test set

For each fixed $j$ let $T$ map coefficients on the full rectangular support $p=s^2+u_j+v$, $h<v\le2h$, to their exponential sum on $\Omega$. The kernel of $TT^*$ is bounded at difference $\delta$ by
$$
 \min(h,1/\|\delta\|)\,|S(\delta)|,\qquad S(\delta)=\sum_{X<s^2\le2X,\ s>0}e(\delta s^2).
$$
Choose an approximant $\delta=a/d+\eta$, $d\le H$, $|\eta|\le1/(Hd)$, in lowest terms. For $V=d\max(1,H^2|\eta|)$, [C096](pass-096.md)'s shifted quadratic estimate gives $|S|\ll HL/\sqrt V$. For $1\le Z\le H$, $0<r\le1$, the set $\|\delta\|\le r,V\le Z$ has measure
$$
 \ll\sum_{d\le Z}(dr+1) Z/(d H^2)\ll (Z^2r+ZL)/H^2 .
$$
This counts eligible centers and their full widths, with no distribution hypothesis. Hence integrating the minimum factor on $V\le Z$ costs $O(L^2(Z^2+hZ)/H^2)$ by shells from $1/h$ to one. For any row, intersection with the translated set $\Omega$ also costs at most $h|\Omega|$ for that factor.

Put $Z_0=X^{.318}$. In dyadic groups through $Z_0$ use the first estimate and the quadratic bound; above $Z_0$ use the second estimate. The absolute row integral is
$$
 \ll L^3\left((Z_0^{3/2}+h\sqrt{Z_0})/H+
          Hh|\Omega|/\sqrt{Z_0}\right)\ll X^{-.023} L^{O(1)}.
$$
The column bound is the same, so Cauchy gives $\|T\|^2\ll X^{-.023} L^{O(1)}$. Summing over $j$ and applying (53b) and Parseval for $B$ gives (59) with exponent $1.25-.023/2$. The remaining middle band is neither known to have this small measure nor to cancel sufficiently. The neighborhood width is still $X^{.24}$ and there is no statement about a hit at the square.

## C2. An exact singleton test using only even Fourier moments away from the low frequencies

Keep the **uncut** [C096](pass-096.md) coefficients $x_k$ on the entire longer window, including all of the actual $P$ prime, $Q$ squarefree, $z$-rough, $(Q,n+1)=1$ filters and the possible suppression. Write $a_k=x_k/\log Y$, $Y=4.5M^2$, $L=\log X$, $m=\lceil L^{10}\rceil$, $r=\lceil 2\log L\rceil$. There is a fixed family of lists $I$, $m\le |I|<2m$, covering **every** offset at least once and at most twice. No rowwise deletion is used here.

Delete from the unit circle any measurable set of measure $\ll X^{-.1}$, writing $\mathfrak m$ for the part left. For instance delete **all** arcs through denominator $X^{.25}$ of width $X^{-.6}$ on each side, which includes the C093 tapered supports. Use
$$
 D_0(u)=\sum_{\ell\ge0}\frac{u^\ell}{(\ell!)^2},\quad
 \lambda_r=[u^r]\log D_0(u),\quad
 V_I(\xi)=\sum_{k\in I}a_k e(\xi Q).
$$
Define the following normalized coefficient using a **formal** logarithm, constant term one inside:
$$
 \mathcal K_I(n)=\lambda_r^{-1}[u^r]\log\left(
  1+\sum_{\ell=1}^r\frac{u^\ell}{(\ell!)^2}
        \int_{\mathfrak m}|V_I(\xi)|^{2\ell}\,d\xi\right).
$$
Uniformly on all starts and lists,
$$
 \boxed{\quad
 \mathcal K_I(n)=\sum_{k\in I}|a_k|^{2r}+O(X^{-.1+o(1)}),\qquad
 \exists\text{ genuine pair in the window}
 \ \Longleftrightarrow\ \max_I\mathcal K_I(n)>L^{-1}.
 \quad}                                                               \tag{60}
$$
In particular the signed four-offset comparison in C096 is not necessary for detecting a hit. The alternative requires moments up to a growing order, and their **specific cancellation after taking the logarithm**. We do not prove the right side.

### Keep every possible hit while imposing balanced uniqueness

Take two independent partitions as in [C097](pass-097.md). Discard whole lists that admit any nonzero integer relation
$$
 \sum_{k\in I}c_k k^2=0,\qquad \sum c_k=0,\qquad \sum |c_k|\le 2r.
$$
For any fixed offset, conditional on its position, the probability its list is discarded is at most
$$
 \frac{\sum_{j\le2r}(4m)^j}{N-2m}=X^{-.52501+o(1)},\qquad N=\#\{2M<k\le2.1M\}.
$$
Indeed list a relation by at most $2r$ signed positions including repeats. Some nonzero coefficient is at a different position from the fixed offset by balance. Expose all entries of the list except one such position; its positive value is uniquely determined if it exists. Independence and a union bound over the $N$ offsets give the asserted cover with probability tending to one. Thus the simultaneous sampling conclusions of C097 **before** its greedy repairs may also be imposed. We do not require its pairwise coprimality after deleting lists. A genuine hit always lies in $\mathcal C_z^*$: $Q$ prime exceeds both $z$ and $n+1$.

### The coefficient isolates one high power without a prime-count input

On a full circle the two ordered $\ell$-tuples in each even moment must have identical multiplicities, since $n$ cancels by balance and no forbidden relation occurs. Thus through degree $r$ the series inside the logarithm with full-circle integrals is exactly
$$
 \prod_{k\in I}D_0(|a_k|^2u).
$$
Also $\lambda_r\ne0$: if $uD_0'/D_0=\sum_{j\ge1}c_j u^j$, then $uD_0''+D_0'=D_0$ gives $c_1=1$ and $j c_j=-\sum_{i=1}^{j-1}c_i c_{j-i}$ for $j>1$. The signs alternate, so $|c_j|\ge1/j!$ by induction. Therefore $|\lambda_r|^{-1}\le r\,r!$.

Deleting the arcs perturbs each coefficient of degree $\ell$ by $O(X^{-.1}(C m)^{2\ell})$ using $|a_k|\ll1$, with either original or changed coefficient bounded by $(C m)^{2\ell}$. In the formal log sum over compositions of $r$ telescope each product. This costs at most $O(X^{-.1}r 2^r(Cm)^{2r})$ before division by $\lambda_r$, hence $X^{-.1+o(1)}$ after division. This proves the first assertion.

### The amplitude gap survives even on a suppressed start

On the actual support [C093 (50)](pass-093.md) gives
$$
 0<\frac{(\Pi_D F)(Q)-.80(\Pi_D g)(Q)}{\log Y}<10^{-10}
$$
eventually. For the upper use its same expansion: $B(Q)\le2 C(D)$, $C(D)\sim10^{-15}L$, the principal simplex sum is bounded by $2$ in modulus and the other errors are $\ll10^{-6}C(D)$ eventually. At a prime $F(Q)/\log Y=\sqrt{\log_Y Q}=1+o(1)$, so $|a_k|>.99$. At a composite $F$ vanishes at even orders and order three, and at odd order $j\ge5$ its modulus divided by $\log Y$ is at most
$$
 \tfrac12(j-3)j^{-j/2}\le 5^{-5/2}<.018
$$
by AM-GM and the decreasing bound. Thus $|a_k|<.02$ everywhere else, including off the support. On a hit-free list the power sum is at most $2m(.02)^{2r}=o(L^{-5})$; on a list containing even one hit it is at least $.99^{2r}\gg L^{-.041}$. This proves (60). The separation uses **actual amplitudes**, not a model of independent signs. The calculation recovers essentially a test for a large coefficient, not a lower bound on any row's supply of them.

**Mutual checks.** C2 checked the restricted Gram measure, dyadic split, both spectrum tails and sum-of-squares preimage count. C1 checked the balanced cover, log-coefficient recurrence, arc-deletion cost and amplitude gap under suppression. Both distinguish exact detection from proving existence.
