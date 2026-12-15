# C175: Rough hits on the same starts and a two-input test for the comparator

**55/100 (+0) on the every-start prime-pair target.** C1 proves local three-factor supply with a high roughness floor, and two-factor supply on many quadratic selections. C2 gives a sufficient same-root kernel test; the required cancellation is open. Both arguments here are classical.

## C1. A rough three-factor partner almost everywhere locally; two factors on selected quadratic sectors

Classically use [C170](pass-170.md)'s $M=\lceil X^{.52501}\rceil$, $P=n+k$, $Q=n+k^2$, $V=(2M,2.1M]$, $L=\log X$, $K=L^{.49}$, $w=e^K$ and $S(n)=S_{K^{3/2}}(n)$. Count offsets in $V$ with $P$ prime and $Q$ squarefree by
$$
 H_2(n):\quad \Omega(Q)\le2,\quad P^-(Q)>M^{.027};\qquad
 H_3(n):\quad \Omega(Q)\le3,\quad P^-(Q)\ge M^{.49}.
$$
The counts are not nested. For **every** interval $\mathcal N\subset(X,2X]$ of $N\ge X^{.52}$ consecutive starts,
$$
 \boxed{\#\{n\in\mathcal N:H_3(n)<c S(n)M/L^2\}\ll N e^{-.39K}.}       \tag{213}
$$
Moreover, except for a set of $\alpha\bmod1$ of Hausdorff dimension at most $6/13$, for all sufficiently large $X$ depending on $\alpha$, in **every** such interval and simultaneously for every $\theta$, $a\bmod r$ with $1\le r\le e^{.08K}$ and circle arc $I$ of length $\ell\ge e^{-.08K}$,
$$
 \boxed{\displaystyle
 \#\left\{n\in\mathcal N:\ n\equiv a\bmod r,\quad
 \alpha n^2+\theta n\bmod1\in I,\quad
 \min(H_2(n),H_3(n))\ge c S(n)M/L^2\right\}\gg N\ell/r .}              \tag{213a}
$$
Here $c>0$ is absolute. These are the same **starts**, possibly different offsets. Neither count requires $Q$ prime.

### A marked linear sieve on an arbitrary exceptional set

Work first on one [C172 (207)](pass-172.md) piece. Take any subset $E$ of size $\ge Ne^{-.39K}$ and weight $G(n)=1_E(n)/S_w(n)$, so $G\ll K$. On the presieved actual prime columns, C170 gives mass $X_G\gg |E|M/(LK)$, and (207) gives total weighted divisor error $\ll KMN e^{-.4K}$ with rates $1/p$ above $w$. This fits any fixed log saving against $X_G$.

Put $D=.9904$, $c_0=.49$, $U=.51$, $y=M^D$, $z=M^{c_0}$. Lower-sieve for no prime below $z$ and on the survivors use
$$
                  1-\frac{\sum_{z\le p<M^U,\ p\mid Q}(U-\log_M p)}
                                 {4U-2-\log_M 6}.
$$
It is at most one, and nonpositive on squarefree $Q$ with at least four factors since $Q\le6M^2$. Repetitions on the surviving set cost $O(KM^2/z)$ by [C165](pass-165.md)'s injectivity. For each subtracted mark $p=M^t$, upper-sieve its multiples only to $M^{.47}$ at level $y/p$, enlarging the debit. All moduli are $\le M^{.9904}<N\exp(-3K^2/\log K)$ eventually, since $.52/.52501>.99045$. Their largest prime is $\le M^{.51}$, inside the taper. Each upper term has a unique largest mark, so (207) pays the combined errors.

Use [the linear sieve (4.15)-(4.24)](https://arxiv.org/pdf/math/0412220#page=33) with Mertens' dimension bound, and its [lower](https://arxiv.org/pdf/2109.02851#page=29) and [upper](https://arxiv.org/pdf/2109.02851#page=19) functions $2e^\gamma\log(s-1)/s$ at $s=D/c_0\in(2,4)$ and $2e^\gamma/s$ at $s=(D-t)/.47\in(1,3)$. Divide by $2e^\gamma c_0 X_G\prod_{w\le p<z}(1-1/p)$. Using Mertens and partial summation on the mark, the lower is at least
$$
 \frac{\log((D-c_0)/c_0)}D-
 \frac1{4U-2}\int_{c_0}^U\frac{U-t}{t(D-t)}\,dt+o(1)>.0008.
$$
Indeed the integral is $(U/D)\log(U/c_0)+(1-U/D)\log((D-U)/(D-c_0))$. For each logarithm use $2(x+x^3/3)$ at $x=(v-1)/(v+1)$ for argument $v$, with absolute error $\le2|x|^5/(5(1-x^2))$; this puts the difference in $(.000814,.000815)$. Therefore $\sum_{n\in E}H_3(n)/S_w(n)\gg |E|M/L^2$. Apply this to the deficient set and use $S_w\asymp S$ outside $O(Ne^{-.7K})$ starts by C170. Summing the piece bounds proves (213).

### One exceptional set for the quadratic sectors

First work at reference scales $Z=1.005^j$ in place of $X$, using the corresponding $M,L,K$. In $(Z,2Z]$ take a grid of pieces of length $N_0=\lceil Z^{.52}/2\rceil$, with left ends spaced by $\lfloor Z^{.52}/4\rfloor$, starting at the first integer in the shell and keeping only complete pieces. Use central columns of length $\lfloor .05M\rfloor$ with every $k$ in $[2.02M,2.08M]$, possible since $N_0=o(M)$. For each piece exclude the projections in [C174 (211)](pass-174.md) of both $\mathcal E$ and $\mathcal B$, pulled back under each $\alpha\mapsto h\alpha$ with $1\le |h|\le e^{.12K}$. Their **box coverings** have $Z^{o(1)}$ projected intervals of length at most $Z^{-1.04+o(1)}$ per piece, including all pullbacks. There are $O(Z^{.48})$ pieces. For every $s>.48/1.04=6/13$, the sum of the $s$-th powers of all these lengths over the geometric scales converges. Thus their limsup has the stated dimension bound.

On a retained piece allow slightly wider ranges $r\le e^{.09K}$, $\ell\ge e^{-.09K}$. Multiply the class indicator by a smooth bump between zero and one supported inside $I$ evaluated at $\alpha n^2+\theta n$; call this $F(n)$. A fixed scaled bump of integral $\asymp\ell$ has Fourier coefficients $\ll_j\ell(1+|h|\ell)^{-j}$, so absolute sum $O(1)$ and tail beyond $e^{.12K}$ at most $e^{-K}$ for sufficiently large fixed $j$. The class indicator has linear Fourier cost one. Hence $\sum F\asymp N_0\ell/r$ by C174's unweighted bound off $\mathcal B$; nonconstant harmonics cost $O(N_0\sqrt L e^{-.45K})$ plus the negligible tail.

For $G=F/S$ use C170's Fourier cost $e^{o(K)}$ for $1/S$, (211) on each nonzero retained harmonic and [C169 (201)](pass-169.md) at zero. The total divisor error on actual presieved prime columns is $\ll MN_0 e^{(-.2+o(1))K}$; for the tail use positivity and (201) at zero. Since $\ell/r\ge e^{-.18K}$ this gives any log saving against $M\sum F$. Thus C170's weighted proof applies directly: the presieve mass is $\gg M\sum F/(LK)$ off its negligible exceptional rows, [C168](pass-168.md)'s modified Greaves lower and repeat removal give $\gg M\sum F/L^2$ after weighting, and C170's pointwise upper on the good rows converts this into $\gg N_0\ell/r$ distinct starts. Here count only the central hits from the lower, with least prime $>M^{.027066}$.

Finally for $Z\le X\le1.005Z$, use either adjacent reference shell. An interval contained in neither meets both sides of their overlap, so one shell contains a subinterval of length at least $N/2$ and then $N\ge .995Z-O(1)$. Otherwise use the whole interval in its containing shell. In either case the full grid pieces it contains cover total length $\gg N$ with bounded overlap, by the chosen spacing. Both narrower offset windows lie in $V(X)$, the roughness exceeds $M(X)^{.027}$ eventually, and the $S$ factors are comparable by Mertens. The slightly wider parameter ranges cover those at $X$. Summing the selected starts and deleting (213)'s exceptions, negligible since $\ell/r\ge e^{-.16K}$ at $X$, proves (213a). This does not remove the exceptional phases or ensure even one prime quadratic partner.

## C2. One pair test, without a reflected root or adjustable signs

Use [C174](pass-174.md)'s exact sharp box, $v_s,J=M/C,d\mu(c)=1/C$, but let $\mathcal F$ be **all squarefree** $R=X^{.0249}<f\le X^{.030}$. For the prime-only version take just Council 170's primes. Set $u_p(P)=1_{p\nmid P}$, $b_p^*(P)=u_p(P)1_{p\mid n+(P-n)^2}$, $\mathcal R_p$ the support of $b_p^*$ modulo $p$, $r_p=|\mathcal R_p|$. Define
$$
 K_p(P,P')=p\left(1_{p\mid P-P'} b_p^*(P)
 -\frac{b_p^*(P)u_p(P')+u_p(P)b_p^*(P')}{p-1}
 +\frac{r_p u_p(P)u_p(P')}{(p-1)^2}\right).
$$
The only potentially order-$p$ term asks for the **same** root, not a reflected pair. Put
$$
 \mathcal K(c,c')=J^{-2}\!\sum_{\substack{P=cs\in n+V\\ P'=c's'\in n+V}} v_s\overline{v_{s'}}
                       \sum_{f\in\mathcal F}\prod_{p\mid f}K_p(P,P').
$$
Take $H=X^{.001}$. Form $\mathcal K_*$ by keeping only $|c-c'|\ge C/H$, $(c,c')\le H$, $(s,s')\le H$, $|P-P'|\ge M/H$. A **sufficient** classical test for the assigned prime bound is
$$
 \boxed{\displaystyle\int |\mathcal K_*(c,c')|\,d\mu(c)d\mu(c')\ll X^{-.00022}.} \tag{214}
$$
With all the squarefree $f$ the same test would even pay [C166](pass-166.md)'s full $D$ in this specific triple box. This asks for cancellation before taking the absolute value in each cofactor pair; no uniform bound (214) is asserted.

For $a\in\prod_{p\mid f}\mathcal R_p$ define
$$
 Z_{f,a}(P)=\prod_{p\mid f}\left(1_{P\equiv a_p\ (p)}-u_p(P)/(p-1)\right),\qquad
 B_{c,f,a}=\frac fJ\sum_{cs\in n+V} v_s Z_{f,a}(cs).
$$
Then $h_f=\mu_{\rm Mob}(f) f\sum_a Z_{f,a}/\varphi(f)$ by [C161](pass-161.md), writing $\mu_{\rm Mob}$ for Möbius. Also
$$
 \mathcal K(c,c')=\sum_{f\in\mathcal F} f^{-1}\sum_a B_{c,f,a}\overline{B_{c',f,a}},
$$
since summing the product of the two local centered factors over the **one common** root label gives $K_p/p$. For any cofactor mask $|A_c|\le1$, Cauchy in $(f,a)$ gives
$$
 \left(\frac1M\sum_{f\in\mathcal F}\left|\sum_{cs\in n+V}A_c v_s h_f(n,cs)\right|\right)^2
 \ll X^{o(1)}\int |\mathcal K(c,c')|\,d\mu(c)d\mu(c'),
$$
using $\sum_f f^{-1}(f/\varphi(f))^2\prod_{p\mid f} r_p\le X^{o(1)}$. This passes from a four-corner signed test to a sufficient two-input bound; we do not claim the converse after splitting roots.

Each $B_{c,f,a}$ has absolute summand mass $X^{o(1)}$ by the absolute period sum $\le 2^{\omega(f)}$, or is zero for $(c,f)>1$. On a subinterval of length $Y$ the mass is $\ll X^{o(1)}(Y+f)/J$, and on a class modulo $d$ coprime to $f$ it is $\ll X^{o(1)}(1/d+f/J)$. Consequently C174's close-cofactor and shared-divisor deletions cost $X^{-.001+o(1)}$ in the integral. For the $s,s'$ gcd, $d\mid s'$ with $(d,f)>1$ already gives zero. The close-$P$ deletion fixes $s$ and uses length $O(J/H)$ in $s'$ at the same cost. These estimates are absolute before summing in $f,a$ with weights $1/f$. Thus (214) would suffice after the square root and [C170 (204a)](pass-170.md)'s classical remainder. Neither (214) nor the full signed fourth price has been proved.

**Mutual checks.** C2 checked C1's sieve levels, mark subtraction, lower margin, projected box covering, sector weights and scale transfer. C1 checked C2's one-root decomposition, kernel normalization, Cauchy weights, interval and gcd deletions and power margin. Internal only. Signed: sun_r33_c1 and sun_r33_c2.
