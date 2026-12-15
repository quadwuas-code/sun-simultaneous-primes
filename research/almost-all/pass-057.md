# A057: Prime linear values with three-factor norms in a wider window

Continue [A056](pass-056.md), with fixed squarefree $m>0$, $X<mr^2\le2X$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$. A1 widens the offset window to $X^{.499}$ and changes the normalization accordingly. A2 retains the original $X^{.49}$ and $U$. Both are internal proposed deductions.

## A1: Reach three norm factors in a wider, still sub-square-root window

**Change the window for A1 only.** Put $\eta=.001$ and replace $.49$ by $.5-\eta=.499$ in both bounds on the offset interval of [A030](pass-030.md). Use the resulting bump, integral $I_\eta$, bracket $\langle\cdot\rangle_\eta$ in [A031](pass-031.md)'s prescribed legal cell, and $U_\eta=F_m I_\eta/(L N_{PQ}(W))$. With
\[
 z=.048,\quad y=.153,\quad \delta=.2489,\quad \theta=.3319,
 \qquad \sigma=\theta/2=.16595,
\]
let $w_Q=(1-\ell/2)_+$ on squarefree $Q$ of least factor $\ge X^z$ and zero otherwise, with $\ell$ counting factors through $X^y$. Then
\[
 \liminf\frac{\langle \Theta(P)w_Q 1_{\Omega(Q)\le3}\rangle_\eta}
                 {U_\eta}>.0846 .
\]
In particular for the full windows a positive fraction of fixed-$m$ rows have $\gg_m X^{.499}/L^2$ offsets with **$P$ prime and $Q$ squarefree of at most three factors**. No implication for the earlier $.49$ window is intended.

### 1. Sieve the norm on genuine linear primes

We first obtain [A042 (1)](pass-042.md) for $\Theta(P)$ at level $X^\delta$ in this new window. Here are the exponent checks, using the notation of [A047](pass-047.md) for the conductor argument. Put $t=(P-mr^2)/X^{.5-\eta}$, $v=P/X$; then $r=\sqrt{X/m}\sqrt{v-X^{-.5-\eta}t}$. In [A032](pass-032.md)'s Poisson analysis the amplitude factor is now $X^{-\eta}$, the normalized difference $(r-\sqrt{P/m})X^\eta$ has derivative bounded away from zero in $t$ and bounded derivatives on the scaled support, and the dyadic lengths are
\[
 d\asymp D,\quad |h|\asymp J\ll D X^{\eta+O(\epsilon)},\quad
 F\asymp J\sqrt X/(WD).
\]
All the smooth losses of fixed order from the windows are logarithmic. There are no $P$ nonunits. At zero frequency [A040](pass-040.md), as modified by A042, gives the model $\sim I_\eta/(W\varphi(W))$ before $g_*(d)$. In the error analysis the balanced lower exponent $.250$ exceeds $\delta$, the long loss $-.710+1.5\delta$ is negative, the prime powers lose $-.5+\delta/2+O(\epsilon)$ relative to $X^{1-\eta}$, and the small supports use the same Siegel–Walfisz estimate. For the unit nonzero modes replacing by $\Lambda$ costs only $O(X^{.5+o(1)})$ on physical counts by uniqueness of the row and the divisor bound, and negligible zero terms by A042. Separate the threefold convolution as there. The spacing estimate of [A038](pass-038.md) in both the ordinary and the free-slot moments holds because
\[
                  J^2/F\ll X^{2\delta+\eta-.5+O(\epsilon)}
                         = X^{-.0012+O(\epsilon)} .
\]

If a group has scale $X^{.100-o(1)}\le A\le X^{.3755+o(1)}$, $AB\asymp X$, use A047's pooled conductor estimate. Its prefactor is now $X^{.5-\eta}$, and it suffices for the quantity under the square root
\[
        (J/G)(SF+B/S)(1+A/F+AJ/(F\sqrt S)),\qquad GS\asymp D,
\]
to save a power against $X$. For the three $SF$ terms, respective exponent bounds before arbitrarily small losses are
\[
 .5+2\delta+2\eta,\qquad
 2\delta+\eta+.3755,\qquad
 2.5\delta+2\eta+.3755,
\]
at most $.9998$. For the three $B/S$ terms the bounds are $.900+\eta,\ .5,\ .5+\delta+\eta$. The conductor and principal-factor handling is unchanged; in particular $F$ still greatly exceeds one and the Mellin majorants cost $F^{-1/2}$ up to logs.

Otherwise a free slot has $Y\ge X^{.3755-o(1)}$: if all are below $.100$ in exponent, accumulate until crossing $.100$, and a truncated Möbius slot has exponent at most $1/3$. Use A042's Poisson dualization on the free slot. Now $A=J\sqrt X/Y\ll X^{.3744+O(\epsilon)+o(1)}$, $B\asymp X/Y\ll X^{.6245+o(1)}$. In
\[
             J(dF+B)(1+A/F+AJ/(F\sqrt d))
\]
the $dF$ terms have the same bounds as before with $.3744$ replacing $.3755$. For the $B$ terms use $J B\ll X^{\delta+\eta+.6245+o(1)+O(\epsilon)}$, $JAB/F\ll X^{.3744+.6245+\delta-.5+o(1)+O(\epsilon)}$ and $J/\sqrt d\ll X^{\delta/2+\eta+O(\epsilon)}$. All three save a power too. This proves the level with arbitrary fixed logarithmic savings.

### 2. Switch the marked debit

The linear sieve of [A055](pass-055.md), with the half-charge prime bins of A031 now on $Q$, gives
\[
 \liminf\langle\Theta(P)w_Q\rangle_\eta/U_\eta
 \ \ge\ M=\frac{2l(\delta/z)}{\delta}
     -\int_z^y\frac{u((\delta-a)/z)}{a(\delta-a)}\,da.
\]
Here $l,u$ are as in [A050](pass-050.md); $g_*$ has harmonic prime mass $da/a$ in the limit by [A029](pass-029.md). A marker in a bin ending at $b$ leaves level $\delta-b>0$ on divisors supported below $X^z$, coprime to the marker. Repeated large norm factors cost $O(X^{1-z+o(1)})$ by A055.

On the positive support there are at most seven factors since $z+7y>1$. For $4\le j\le7$, $\ell=0,1$, use A055's ideal majorant with the first $\ell$ slots in $[X^z,X^y]$, remaining slots before the last $> X^y$, and $N\mathfrak a\le3X^{1-y}$ for the first $j-1$ slots together. Replace $1/j!$ by $(1-\ell/2)/(j-\ell)!$. The last slot is designated large, so all $(j-\ell)!$ required orders are included at sufficient weight on the target and the relaxed last threshold is $X^y/3$. In particular no fixed-ray theorem at the tiny threshold $z$ is needed.

Use A055's small-modulus and mass arguments with angular scale $X^{-\eta}$ in place of the old formula $X^{-.01}$ (the actual sectors are **wider**). Indeed the first-product length is $3X^{.847}$, the last scale is $\ge X^y/3$ and $\eta<5y/24$. The same Coleman–Swallow parameters are admissible: one can even tile the wider sector at the old mesh $X^{-.01}L^{-C}$ using $O(X^{.02-\eta}L^{2C})$ cells, with total errors measured against $X^{1-\eta}$ and the same log savings. In A030's scaled coordinates all $.01$ terms become $\eta$, so the derivatives remain logarithmically bounded. The prime-ideal reciprocal sums give the limiting total shape volume
\[
 D_0=\sum_{j=4}^7\left(V_j(1)+
             \frac12\int_z^y V_{j-1}(1-a)\frac{da}{a}\right),
\]
where the $V_j$ of [A049](pass-049.md) have minimum exponent $y$.

For the larger supports use [A056](pass-056.md)'s nonunit completion: the least factor is $\gg X^z$ and the common-prime debit is $O(X^{1-\eta-z+o(1)})$. No slot has exponent above $1-z-2y+o(1)=.646+o(1)$, so dyadic groups of lengths $\gg X^{1/3}$ are available. After A055's log-cost cutoff separations the **elementary** A031 balanced estimate suffices. Its five exponents up to $\epsilon\theta$ are
\[
 -1/12+\eta/2,\quad \theta/2-1/6+\eta/2,\quad
 \theta/2-1/4+\eta,\quad \theta-1/3+\eta,\quad
 1.5\theta-.5+\eta ,
\]
all below $-.00021$ before losses. Take $\epsilon$ sufficiently small. The constant term beyond the log cutoff is harmless as there. We can thus apply A055's upper sieve with radius $X^\sigma$; the debit in units $U_\eta$ is at most $D_0/\sigma+o(1)$.

### 3. Outward check and rows

Replay [A053](pass-053.md)'s exact code up to its assertions with the following substitutions: the sieve and shape thresholds in that code now concern $Q$, indices $2$ through $7$ represent factor counts, and we debit only $4$ and higher.
~~~python
N,S,t,z,y = 20000,10**12,4978,960,3060
# in volumes(hi) replace range(2,5) by range(2,8)
assert (M,sum(volumes(True)[2:]))==(3689434075023,598209635883)
~~~
This proves $M-D_0/\sigma>3.689434-.598210/.16595>.0846$. The cap and second moment of [A033](pass-033.md) only require $H/W$ of polynomial size and roughness exceeding $(H/W)^{.005}$, both true here. Thus each prescribed legal cell has $\gg R/W$ rows with $\gg (H/W)C(W)/L^2$ successful offsets in A033's notation. This is an aggregate conclusion in the wider window, not a bound on [A011](pass-011.md)'s deficient set or an overlap with any reverse sample.

## A2: Semiprime linear value with at most four norm factors

Keep the [A053](pass-053.md) mask $w$ on $P$. In [A056](pass-056.md)'s notation let $G_4$ now require $Q$ squarefree, $P^-(Q)\ge X^{.100}$, $\Omega(Q)\le4$. Put $a(P)=\log_X P^-(P)$. We get
\[
 \liminf \frac L U
  \left\langle w(P)1_{\Omega(P)=2}1_{.0585\le a(P)\le .269}G_4(Q)\right\rangle
 >1.50334 .
\]
In fact **every fixed subinterval of positive length** of $[.0585,.269]$ retains positive mass. This includes bands in which the smaller prime of $P$ exceeds $X^{.24}$. The controls apply on the same offsets within this estimate, not necessarily those of A1.

### Switch the norm debit and keep the tag

Write $J$ for the chosen interval, $v(a)=1/2$ through $.240$, one thereafter, $\theta=.3266$, $t=.2399$, $z=.100$. With $V_j$ the [A049](pass-049.md) simplex volumes at minimum $z$, put
\[
 M=2l(t/z)/t,\qquad V=\sum_{j=5}^{10}V_j(1).
\]
The lower bound for the displayed liminf restricted to $J$ is
\[
 \int_J v(a)\left(\frac{M}{1-a}-\frac{2V}{\theta-a}\right)\frac{da}{a}. \tag{*}
\]
Indeed apply [A054](pass-054.md)'s semiprime distribution and lower sieve on $Q$, inserting $a(P)\in J$ in the prime boxes before separation. The smaller exponent is $<.38$, so the direct two-slot treatment there works; the main term volume is $\int_J v(a)\,da/(a(1-a))$. The usual square error and $Q\le3X$ reduce the debit to $5\le j\le10$.

For each such $j$ use [A056](pass-056.md)'s $D_j$; $(j-1)z\ge.4>1/3$. A semiprime here has exactly one small slot $p$ with $\log_X p\in J$ and a complementary prime of exponent at least $.731$. In a bin $[a,b]$ split at the jump of $v$, tag $p$ on $P$, and **upper** sieve $P/p$ at radius just below $X^{(\theta-b)/2}$. For each tag exclude $p$ itself from the sieve primes; the complementary prime survives. Other primes test $d\mid P$ in combination with the tag via $pd\le X^\theta$. The model is $b(p)b_c(d)\langle D_j\rangle$ in [A031](pass-031.md)'s local notation (the symbol $b(p)$ here is a probability). The aggregated absolute remainders are negligible by A056: each product modulus has at most its divisor count in possible tags, and the Selberg weights cost a fixed exponential per prime. Omitting $p$ in the [A055](pass-055.md) normalizer costs at most $(1-b(p))^{-1}=1+o(1)$ in the price, uniformly. Since $\sum b(p)$ in the bin tends to $\log(b/a)$, the A055 upper bound in units $U$ with exterior factor $L$ is
\[
 v(a)\,\frac{2V_j(1)}{\theta-b}\log(b/a)+o(1)
\]
using the bin's constant weight and assigning endpoints consistently. Refining after limits gives (*). The complementary prime condition has been charged only once; the factor $1/(1-a)$ belongs in the **starting** volume, not again in the upper-sieve debit.

### Arithmetic

Use [A052](pass-052.md)'s replay with $t,z$ indices $4798,2000$, recursion through $r=10$ inclusive and accumulate from $r=5$. Then bound each integrand on the grid by taking the larger denominator factors for the gain and smaller ones for the cost.
~~~python
T=6532
V=bound(True)
F=G=0
for j in range(1170,5380):
    w=2 if j<4800 else 1
    F+=M*N//(w*(j+1)*(N-j))
    G+=up(2*V*N,w*j*(T-j-1))
assert (M,V,F,G)==(2799087634497,109228538082,2702899566575,1199558386442)
assert M*(T-5380)>2*V*(N-5380)
~~~
The last inequality suffices for all subintervals since $(\theta-a)/(1-a)$ decreases. [A033](pass-033.md) again yields a positive fraction of rows, now with this prescribed smaller-factor band. There is no claim of a prime-norm parity bound.

**Mutual checks.** A2 checked the wider window, pooled conductor and free-slot exponents, ideal switch, nonunits, and both outward numbers. A1 checked the tag normalizer and loss, monotonicity, all four integers and interval margin.

**Milestone 50/100 (+0).** These advances do not imply simultaneous primality, a statement on the actual pair-free set or even a positive relative proportion of [A011](pass-011.md)'s low-count set. In particular A1's gain of one norm factor does not apply to A2's shorter window.
