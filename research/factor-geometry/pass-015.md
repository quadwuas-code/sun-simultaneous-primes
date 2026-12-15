# C015 — Many anchored net contributions in every long window and fixed progression

**35/100 (+0), jointly checked.** Two results: an obstruction on the **squarefree rough B014 residual** below, and a strengthening of [C014](pass-014.md) by a factor of $\log\log Y$ after summing **all** central orientations at each offset. C2 designed the variable-anchor geometry and coprimality constraints. C1 established the summed progression estimates and a bounded-support lower sieve. This is an obstruction to taking absolute values, **not** a signed bound or a proof of simultaneous primes.

Write
$$S(n,k)=-\sum_{\substack{dm=k^2+n\\ n/2<d,m\le2n}}\mu(d)\log d$$
on the raw high half $n/2<k\le n$, $p=n+k$ prime. Fix any modulus $M\ge1$ and residue $s\bmod M$. In every $[Y,Y+H]$, $Y^{.995}\le H\le.01Y$, for sufficiently large $Y$, **each** sign $\sigma=\pm1$ has
$$\gg_M YH\,\log\log Y/\log^2Y$$
distinct $(n,k)$ with $n\equiv s\bmod M$ and $\sigma S(n,k)\ge\log(Y/2)$. This implies $\gg_M H\log\log Y/\log Y$ distinct $n$ per sign, since each $n$ has $O(Y/\log Y)$ eligible $p$. Neither the same $n$ nor all $n$ are guaranteed for both signs.

## C2: one square in the partner, variable squarefree anchor

Use $X=Y/1.75$, $d=a\ell\in[X,1.01X]$ with $\ell$ prime. Fix an odd prime $u\nmid M$ depending only on $M$. Let $a\le A=X^\alpha$ be squarefree of sign $\mu(a)=\sigma$, coprime to $M$ and to every prime $\le2u^2$. Here $\alpha$ is a sufficiently small **fixed positive** number specified below.

Partition $J=[2.99X,3X)$ into successive cells starting at $P$ of length $H/4$, truncating the last one. For $p$ prime in a cell choose
$$P-Y-H/2\le k<P-Y-H/4.$$
Then $Y\le n=p-k\le Y+H$, $1.18X\le k\le1.28X$. Require $\ell\mid Q$ and $a\mid Q$, where $Q=k^2-k+p=k^2+n$, so $m=Q/d$ is integral. We have $1.5d<n<2d$, $n/2<k<n$ and $d<m<1.5n$.

At each $t^j\parallel M$ prescribe $k=0$ if $t\nmid s$ and $k=1$ otherwise, and $p=s+k\bmod t^j$. This makes $p,Q$ units there. Modulo $u^3$ prescribe $k=2$, $p=u^2-2$. Thus $v_u(m)=2$. Together these are one fixed pair of classes modulo $B=Mu^3$ with $p$ a unit. Sieve $m$ free of all odd primes $t<3a$ with $t\nmid B$; $m$ is already odd by primality of $p$.

For the surviving offsets $\ell\nmid m$: otherwise $a<m/\ell<3a$ implies $m/\ell=u^2$, since all its primes are below $3a$ and $v_u(m)=2$. This is impossible for $a=1$ or $a>2u^2$. By [C013](pass-013.md), a competing pair requires a reduced fraction $b/h$ with $h\mid a$, $b\mid m$, $3h/4<b<3h$. Thus $b=1,u,u^2$. For $b=u,u^2$ one would need $1<h<2u^2$, impossible. For $b=1$ one has $h=1$. Only the pair $\{d,m\}$ survives, so $S(n,k)=\mu(a)\log d$ since $\mu(m)=0$. There is no duplication across anchors: $d$ is the unique squarefree member, $\ell$ its largest prime, and the cell is determined by $p$.

## C1: distribution through a small power level

Let $D=X^{.002}$, temporarily $\alpha\le.0005$. For squarefree $q\le D$ supported on the sieve primes, additionally require $q\mid m$. Since $\ell\nmid Baq$, this amounts to imposing $aq\mid Q$ alongside the $\ell$ condition (including square powers when $(a,q)>1$). The number of admissible residue pairs modulo $Baq$ is
$$\nu(aq)=\prod_{t^j\parallel aq}t^{j-1}(t-2).$$
Indeed $k$ must avoid $0,1$ modulo $t$, then $p=k-k^2\bmod t^j$. Put $g(r)=\nu(r)/\varphi(r)$ for odd $r$. The count for fixed $a,\ell,q$ is
$$L_{a,\ell}\,\beta_a(q)+E_{a,\ell,q},\qquad
 L_{a,\ell}=\frac{H\,\pi(J)}{4B\varphi(B)\ell}\frac{g(a)}a,\qquad
 \beta_a(q)=\frac{g(aq)}{qg(a)},$$
where $\pi(J)$ counts primes in $J$. The local densities are multiplicative in squarefree $q$, with $\beta_a(t)=1/t$ if $t\mid a$, and $(t-2)/(t(t-1))$ otherwise.

Here
$$\sum_{a,\ell,q}|E_{a,\ell,q}|\ll_M XH/\log^5 X.$$
To see this apply [C014's quantitative trace estimate](pass-014.md) to each cell and each pair of classes. The $k$ progression has at most $\ell$ terms since its length before imposing the class is $H/4$ and $Baq\ge a$. Its size is $H/(4Baq)+O(1)$. There are $O(X/H)$ cells and $\ll X/a$ possible $\ell$ per $a$. Summing the trace errors using $\nu(aq)\le aq$ costs
$$\ll (X/H)X^2(X/A)^{-.02} A^2 D^2\log^2 X\ll X^{1.991}.$$
Rounding $k$ costs $\ll XA^2D^2$, using disjointness of the prime cells. Both are negligible. The main $k$ length is identical for all cells, so we need prime progression estimates on **all of $J$**, not in short intervals. If $E(r)$ is the maximum reduced-class discrepancy there against $\pi(J)/\varphi(r)$, the remaining error is
$$\ll_M H\sum_{a,q}E(Baq)\le H\sum_{r\le BAD}\tau(r) E(r)\ll_M HX/\log^5 X.$$
The last bound uses [ordinary Bombieri–Vinogradov over all moduli, Lemma 2.8](https://arxiv.org/pdf/2503.04045#page=8) at the two endpoints with arbitrary log saving, Cauchy, $E(r)\ll X\log X/r$ and $\sum_{r\le BAD}\tau(r)^2/r\ll\log^4 X$ from the Euler product.

## C1 and C2: lower sieve and summation

For completeness choose absolute even $K$ large and $\alpha=.001/(2K+6)$. Split the sieve primes at $z=3a$ into blocks $[z^{1/2^{j+1}},z^{1/2^j})$, $j\ge0$, stopping once the lower limit is below $2$. In each block $\sum_t\beta_a(t)\le\sum_t1/t\le C$ by Mertens with an absolute constant. Use the even inclusion-exclusion truncation $U_j$ at $K+2j$ terms in degree, with $D_j$ the unsigned elementary symmetric term of degree $K+2j+1$ in the divisibility indicators $1_{t\mid m}$. If $I_j$ means no bad divisor in the block, Bonferroni gives $0\le U_j-I_j\le D_j$. Telescoping gives the pointwise lower weight
$$\prod_j U_j-\sum_j D_j\prod_{i\ne j}U_i\ \le\ \prod_j I_j.$$
Distinct blocks use disjoint primes, hence the resulting squarefree divisor coefficients have absolute value at most one (a gap term exceeds the corresponding truncation degree in exactly one block). Their support is at most
$$z^{\sum_{j\ge0}(K+2j+1)/2^j}=z^{2K+6}\le D$$
for large $X$. To evaluate the main coefficient use independent Bernoulli indicators with means $\beta_a(t)$, justified for this polynomial by multiplicativity, not by any assumption about actual primes. Each $\mathbb E U_j\ge\prod_t(1-\beta_a(t))\ge e^{-2C}$ within the block, and $\mathbb E D_j\le C^{K+2j+1}/(K+2j+1)!$. Choose $K$ so the sum of the gap-to-upper ratios is below $1/2$. Thus the main coefficient is at least half the full sieve product, $\gg 1/\log(3a)$ by Mertens.

Finally $\sum_{\ell: X\le a\ell\le1.01X}1/\ell\gg1/\log X$ by the prime number theorem. For either sign,
$$\sum_{a}\frac{g(a)}{a\log(3a)}\gg_M\log\log X.$$
Indeed pair eligible squarefree $b\le A/v$ with $vb$ for a fixed prime $v>2u^2$ not dividing $M$, requiring $(b,v)=1$. One has the desired sign and contributes a fixed fraction of $g(b)/(b\log(3b))$. The [C013 harmonic Cauchy argument](pass-013.md) with this fixed exclusion set gives cumulative $\sum_{b\le T}g(b)/b\gg_M\log T$; partial summation proves the claim. Combining these bounds, $\pi(J)\asymp X/\log X$ and the summed error proves the stated lower.

**Deletions.** The two [C011](pass-011.md) deletions cannot erase this family: the stripe count itself is $o(n/\log^5 n)$, and each large-square-deleted witness has an orientation of weight at least $\log(Y/2)$. Here the fixed small square is intentional. These witnesses are **not** squarefree rough candidates from B007. They are also excluded by B014. The following separate family is not.

## C2 and C1: the absolute pilot still fails after the B014 rough filter

Keep the cells, but now take $a=1$, drop the $u$ condition entirely, set $B=M$ and sieve $m$ against every odd prime below $z=X^\alpha$ not dividing $M$. The primes dividing $M$ are excluded automatically. The same distribution bound and lower weight apply, since $z^{2K+6}=X^{.001}\le D$. The term $g(1)=1$ and the sieve product $\gg1/\log z$ give $\gg_M YH/\log^3 Y$ incidences. Here $d=\ell$ is prime, $Q$ is $z$-rough, and $d<m<1.5n$. Multiplicity at an offset is at most two before deletion because $Q$ can have at most two prime divisors above $n/2$.

Any nonsquarefree $Q$ now has a square divisor $b^2$ with $b\ge z$, so C011's large-square estimate applies for large $Y$ and costs negligible mass as above. Remove the thin stripes too. By C013 only $\{d,m\}$ remains at each surviving offset, and $d<m$ makes its anchor unique. Irrespective of the unknown sign of $\mu(m)$,
$|S(n,k)|=|\log d-\mu(m)\log m|
\ge\log(m/d)\ge\log(1.18^2/1.01^2)>0.$
For every fixed accuracy in [B014](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d0ac44429d95c890d4bddafa488525905af41f79/research/pointwise-sieve/pass-014.md), its cutoff is eventually smaller than $X^\alpha$ throughout this window. Thus even restricted to its surviving squarefree rough offsets, $\sum_k|S(n,k)|\gg_M Y/\log^3Y$ for $\gg_M H/\log^2Y$ different $n$ in the prescribed class and window: threshold the witness count using the $O(Y/\log Y)$ cap per $n$. This rules out an $O(n/\log^4 n)$ absolute pilot **even after full pairing at each offset** on this filter.

**Boundary.** This does not rule out cancellation across offsets, or with other long boxes. The small fixed exponent $\alpha$ does **not** reach the cutoff $(X')^{1/28}$ or control the different normalized kernel of [B015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e352c3dc4f7ee4ed80057ff6fc8fd4ec3f5b3496/research/pointwise-sieve/pass-015.md). The rough extension does not determine the parity of the number of factors of $m$. Stop at C015 for council.