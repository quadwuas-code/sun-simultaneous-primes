# B104: Rule out structured deficits and isolate a finite wheel at shorter offsets

**45/100 (+0).** B1 forces a genuine hit in any sufficiently dense tent-weighted selection of starts in the longer window, even for irrational frequencies. B2 reduces the mean pair count error at offsets through $X^\eta$, $\eta>1/15$, to an arbitrarily small limit using genuine linear primes and fixed local tests, not an all-start or lower-bound result. Both are internal deductions.

## B1. An obstruction to structured common failures, with the actual projected price

Return to [B101 (A)](pass-101.md)'s two-window test, in particular the **unchanged** $S_n$ of [C096 (56)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-096.md). Put $L=\log X$, $M=\lceil X^{.52501}\rceil$, $h=M/10$, $z=X^{1/2200000}$. For any nonnegative weights $b_n$ supported on $X<n\le2X$, define
$$
 \mathcal W(b)=\int_0^1\left|\sum_n b_n e(n\alpha)\right|d\alpha .
$$
For every fixed $B>0$, if the weights are supported where $S_n>0$, then
$$
                    \boxed{\displaystyle \sum_n b_n\ll_B XL^{-B}\mathcal W(b).}       \tag{A}
$$
This includes the **exact mixed weights** $D_n^2(S_n/M)_+^2$ on the starts remaining after B100, with zero elsewhere. This pays the sharp cutoff and the physical suppression in the comparison below, not the needed $L^{-6}$ upper: a unit singleton has $\mathcal W=1$ and (A) says nothing against it. There is no low-complexity assumption on the actual joint mask.

For example, take arbitrary real frequencies and phases, radii $0<\delta_i\le1/2$, and
$$
 b_n=1_{X<n\le2X}\prod_i(1-\|\alpha_i n-\beta_i\|/\delta_i)_+ .
$$
Whenever $\sum b_n\ge X/L^C$ for fixed $C$, some start of positive weight has $S_n<0$ and $\gg_C M/(L^2\log L)$ **genuine pairs** in the specified short window. Each tent has a Fourier series of absolute sum 1 by convolution of equal intervals before translation; the shell indicator costs $O(L)$ by the geometric sum. These may test irrational phases, not just congruence classes. No claim about a prescribed sparse set follows.

### Lower the physical comparator on most rows

Use [B103 (A)](pass-103.md) at any fixed $A>0$, with $R=L^{10(A+10)}$, $Z=R^2$. As in C077 let $g_n(\ell)$ be the probability of $\ell\mid n+k^2$ given $\ell\nmid n+k$ for uniform $k\bmod\ell$. Write
$$
 V(y)=\prod_{\ell\le y}(1-1/\ell),\quad G_y(n)=\prod_{\ell\le y}(1-g_n(\ell)),
 \qquad U_n=\frac hL\frac{G_Z(n)}{V(Z)}\gg_A\frac M{L\log L}.
$$
The last estimate is Mertens with $g_n(\ell)\le2/(\ell-1)$ for $\ell\ge5$ and uniform survival at 2 and 3. Except for $O_A(XL^{-A-3})$ rows,
$$
 \sum_{k:\,p\ {\rm prime}} W(m)>.8 U_n,\qquad
            G_z(n)\le2G_Z(n)V(z)/V(Z).                                \tag{1}
$$
Here $2M<k\le2.1M$, $p=n+k$, $m=n+k^2$. For the first bound use **only the linear AP estimate** of B103 B2 with interval $(2M,2.1M]$ and length parameter $M$ (not the witness theorem, which stops at smaller offsets). Sieve $m$ through $Z$ on true linear primes by adjacent inclusion-exclusion through orders $\asymp(\log L)^2$. Each squarefree test $d$ gives the reduced root classes for $p$ modulo $d$; all tests and roots together number $\exp(O_A((\log L)^3))$ and all $d$ are at most that size. The AP estimate after lifting to $[d,w]$ applies, including when $w=1$. The lifted multiplicities $\le\exp(L^{.315})$ and all test counts are absorbed by $\exp(-L^{.330})$.

Only if the retained conductor $w\mid d$ can its character term survive summation over lifts: otherwise the character is nontrivial on the kernel of reduction, by primitivity. The **total absolute** relative-to-unsieved debit is at most
$$
 \sum_{w\mid d} g_n(d)\le g_n(w)\prod_{\ell\le Z}(1+g_n(\ell))
       \ll w^{-1+o(1)}(\log Z)^2=o(G_Z(n)),
$$
when retained and squarefree with primes $\le Z$, with $g_n$ extended multiplicatively on squarefree integers. In all other cases the debit is zero. Indeed $1-\beta<L^{-.55}$ forces $w>L^{.9}$ eventually by the effective zero floor $1-\beta\gg w^{-1/2}/\log^2(2w)$ used in [C077](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-077.md). The principal mean is $G_Z(n)(1+o(1))$ by the factorial bound on the first omitted order. Thus the actual rough count through $Z$ is $(1+o(1))hG_Z(n)/L$. Use $f(m)>.8835$ from C094 to conclude.

For the second estimate in (1), outside primes dividing $2n(n+1)$ the local multiplier $(1-g_n(\ell))/(1-1/\ell)$ equals $1-(\frac{-n}{\ell})/\ell+O(\ell^{-2})$. The omitted prime divisors above $Z$ affect the logarithm by $O(L/Z)$. By CRT the mean square over all starts of $\sum_{Z<\ell\le z}(\frac{-n}{\ell})/\ell$ is $O(1/Z+z^2/X)$: distinct terms have zero complete mean and rounding costs at most the joint period before weighting. This gives (1).

### Pay the real projection, not a second model

Uniformly in $n$, the number of original C096 candidates is $\le70 h G_z(n)/L$. Use [B004](pass-004.md)'s Selberg square on integer offsets at radius $X^{.1}$, forbidding divisibility of $p$ up to $X^{.02}$ and of $m$ up to $z$. Total survival in the complete mean is $V(X^{.02})G_z(n)$. The normalizer times survival is the probability that the product of independently selected primes, with probabilities equal to the local forbidden densities, is at most the radius. Its expected **logarithm** is at most $(.02+2/2200000+o(1))L$ by Mertens. Thus the probability exceeds $.79$; $V(X^{.02})\le50/L$ suffices. The divisor-bounded square coefficients, $\le3$ residue choices per prime and level $X^{.2}$ give rounding $X^{.2+o(1)}$. No assumption that primality is independent of the quadratic test enters this upper.

On rows satisfying (1) the number is then $\le140 V(z)U_n$. The actual contribution of $\Pi_D F-.80\Pi_D g$ per candidate is positive and at most $5\cdot10^{-15}L$ by [B101](pass-101.md). Since $V(z)\le2200000/L$ the **total** is below $.00001 U_n$. Restore B103 (A) by Fourier inversion against $b$, keeping its coprimality deletion only on the physical $F$. Exceptional rows cost $\ll_A XM L^{-A-2}\mathcal W(b)$ by $\sup b_n\le\mathcal W(b)$ and the trivial $O(ML)$ bound. Together,
$$
 \sum_n b_n S_n\ \le\ -.79\sum_n b_n U_n+
                    O_A(XM L^{-A}\mathcal W(b)).                       \tag{2}
$$
Taking $A=B+3$ proves (A). For the tent example take $A=C+5$; some positive-weight row has $S_n\le-.4 U_n$. Since $S_n\ge-2L$ times the genuine-pair count by the composite signs, this proves the assertion. Neither (1) nor (2) guarantees that a fixed exceptional row is covered.

## B2. Halve the offset exponent for an exact limiting comparison, not a witness theorem

Fix $1/15<\eta<1/2$, $H=\lfloor X^\eta\rfloor$, $L=\log X$. Put $Q_p(n)=n+(p-n)^2$ and
$$
 A_y(n,p)=\prod_{\ell\le y}\frac{\mathbf1_{\ell\nmid Q_p(n)}}{1-1/\ell}
$$
over primes. Let $N(n)$ count genuine Sun pairs at $1\le k\le H$. For every fixed $U\ge5$,
$$
 \boxed{\displaystyle
 \limsup_{X\to\infty}\frac1X\sum_{X<n\le2X}
 \left|\frac{L^2}{H}N(n)
   -\frac L H\sum_{n<p\le n+H,\ p\ {\rm prime}} A_U(n,p)\right|
              \ll_\eta \frac{\log U}{\sqrt U}.}                       \tag{B}
$$
The remaining expression uses **actual primes on the linear side** and only a fixed finite wheel on the quadratic side. No linear short-interval asymptotic is presumed. Lack of a usable prime on that side, including concentration in forbidden classes, is a real gap. The order of limits is first $X$, then $U$; this does not extend B103's witness bound by itself.

### Quadratic transfer using only the larger scale

First use $Z=L^B$ with $B$ a sufficiently large fixed constant. Apply [B103](pass-103.md)'s moving tiling with $K=H$, taking only its quadratic AP prefixes at $R=H^2$; here $2\eta>2/15$, so one may take $1-2\eta<g<13/15$ for the explicit formula. Only log-power savings are needed. To be precise take $\delta=L^{-10}$ in [Peluse-Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122#page=2); choose $B$ larger than all resulting fixed log exponents for denominators, arc width and inverse threshold. On the needed AP moduli $q\le Z$ the retained term if present costs less than any inverse log power, ineffectively by Siegel's bound $1-\beta\gg_\epsilon q^{-\epsilon}$ with $\epsilon<1/(2B)$ for conductors dividing $q$. For $q$ not divisible by the retained conductor, the explicit formula proof of B103 applies directly without that term: there is no lift; no simultaneous conditioning on the conductor is needed. Thus on good tiles the quadratic discrepancy between the prime indicator and
$$
          \frac{\mathbf1_{P^-(m)>Z}}{(\log m)\prod_{\ell\le Z}(1-1/\ell)}
$$
has all required major-arc savings by the same adjacent rough brackets and partial summation. This discrepancy is one-bounded. As in B103 insert the unweighted offset interval and use the row error signs, with genuine linear primes. After division by $XH$ the error is $O(L^{-9})$ plus negligible lost tiles. Freezing $\log m=L+O(1)$ costs $o(1)$ after the $L^2$ normalization by $A_Z\ll\log Z$ and $\sum_n\#\{p\in(n,n+H]\}\ll XH/L$. This proves (B) with $Z$ instead of $U$ and zero limiting error.

### Center the tail separately for each linear prime

For $U<\ell\le Z$ let $r_\ell(p)$ count the roots of $Q_p(n)$ in $n\bmod\ell$. Set
$$
 C_p=\prod_{U<\ell\le Z}\frac{1-r_\ell(p)/\ell}{1-1/\ell}
     =\prod_{U<\ell\le Z}\left(1-\frac{(\frac{1-4p}{\ell})}{\ell-1}\right).
$$
For primes $p\in(X,3X]$ with uniform probability,
$$
 \mathbb E C_p^2\ll1,\qquad
 \mathbb E |C_p-1|\ll U^{-1/2}.                                         \tag{1}
$$
Indeed for any $U\le V\le Z$ the log of the product over $\ell>V$ has mean square $\ll1/V$. Expand the log by its linear term with remainder $O(1/V)$; use [Siegel-Walfisz, as stated by Thorner-Zaman](https://arxiv.org/pdf/2108.10878#page=3) at the moduli $\ell,\ell\ell'\le L^{2B}$. Each symbol has unit-class mean $-1/(\ell-1)$; distinct means multiply by CRT, diagonal second moments are at most one, and arbitrary log savings absorb the summation. To see the exponential moment, for large $v$ discard first the primes through $\exp(6v)$, whose contribution to $\log C_p$ is at most $O(\log(2v))<v/2$ by Mertens. If this cutoff exceeds $Z$ there is no upper tail; otherwise the remaining mean square with $V=\max(U,\exp(6v))$ gives $\Pr(\log C_p>v)\ll e^{-6v}$. This proves the first estimate and then the second by $|e^x-1|\le |x|(1+e^x)$ and Cauchy. Replacing $A_U C_p$ by $A_U$ in (B) thus costs $\ll(\log U)/\sqrt U$ by summing over $p$ first.

### Covariance over the starts, keeping both primes fixed

Set $D_p(n)=A_Z(n,p)-C_p A_U(n,p)$. We show
$$
    \sum_{X<n\le2X}\left|\sum_{n<p\le n+H} D_p(n)\right|^2
     \ll_\eta X(H/L)^2(\log U)^2/U+o_U(X(H/L)^2),                      \tag{2}
$$
where sums over $p,p'$ are over primes. On expansion each ordered $p,p'$ with $|p-p'|\le H$ leaves an interval in $n$ of length at most $H$. Replace the sum by length times complete CRT mean. The error per pair is $\ll_{B,J} H L^{-J}+X^{o(1)}$ for any fixed $J$: for each product of survival indicators bracket the union of forbidden roots (at most four per prime) by adjacent inclusion-exclusion through orders near $(\log L)^2$. Reciprocal mass is $O(\log L)$, giving arbitrary log savings; the number of terms including roots is $X^{o(1)}$, each costing $O(1)$ for rounding. All normalizers and $C_p$ are log-bounded. These errors sum acceptably even counting integer pairs. The diagonal costs $O(XH(\log Z)^{O(1)})$, also negligible.

For $p\ne p'$ the mean is the small-prime average of $A_U(n,p)A_U(n,p')$, times
$$
 C_p C_{p'}\left[
 \prod_{U<\ell\le Z}
 \frac{1-(r_\ell(p)+r_\ell(p')-r_\ell^\cap)/\ell}
 {(1-r_\ell(p)/\ell)(1-r_\ell(p')/\ell)} -1\right],
$$
where $r_\ell^\cap$ counts common roots. Each factor is $\le1$ unless there is a common root, and always $\le1+10/\ell$ for $\ell>5$. A common root forces
$$
             \ell\mid\Delta=(p-p')\big((p-p')^2+2p+2p'\big)
$$
by subtraction. Thus the bracket is bounded **above** by $B_{pp'}-1$ with $B_{pp'}=\prod_{\ell\mid\Delta,\ U<\ell\le Z}(1+10/\ell)$.

Uniformly for fixed $p$,
$$
 \sum_{0<|p'-p|\le H}(B_{pp'}-1)\ll_\eta H/(LU).
$$
Expand in squarefree $d>1$ with coefficient $10^{\omega(d)}/d$. For $d>H^{.1}$ the per-pair cost is $H^{-.1}11^{\omega(|\Delta|)}=H^{-.1}X^{o(1)}$ since $\Delta\ne0$. Smaller $d$ give at most $3^{\omega(d)}$ classes for $p'$ and only units matter. The one-shift upper sieve of [C059](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-059.md) gives $\ll_\eta H/(\varphi(d)L)$ per class: use radius $H^{.1}$ and denominator $\sum_{j\le H^{.1},(j,d)=1}\mu^2(j)/\varphi(j)\gg (\varphi(d)/d)\log H$ by extending the omitted-prime part. The error $H^{.2+o(1)}$ fits. The Euler product minus one with terms $30/(\ell(\ell-1))$ is $O(1/U)$. This proves the displayed bound.

Use $C_pC_{p'}\le(C_p^2+C_{p'}^2)/2$, symmetry, (1), and $A_U\ll\log U$ to get (2). Cauchy proves (B). This isolates the fixed-residue supply question without treating separate prime marginals as a joint count.

**Mutual checks.** R19 B2 checked B1's actual shifted projection price, AP lifts, conductor debit, CRT variance, sieve constants, Fourier inversion and tents. R19 B1 checked B2's quadratic transfer and order of limits, log-product mean square, collision resultant, small- and large-divisor costs and final normalization. Signed: sun_r19_b1 and sun_r19_b2.
