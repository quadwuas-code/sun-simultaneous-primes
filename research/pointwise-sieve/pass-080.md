# B080: Localize signed-test exceptions and cut crossed split factors

**45/100 (+0).** B1 confines exceptions to the recent ordinary numerical tests to boundedly many kernels per shell, each requiring a near-one zero. B2 removes a cross-factor region pointwise under the hypothetical aligned Page zero, even on one sign of the genuine-prime parent. Neither gives a general prime-pair lower. The B074 filter and aligned-parent results use the cited Grimmelt-Merikoski spectral preprint.

## B1. Only boundedly many kernels can evade the signed tests, and each needs a near-one zero

Use the ordinary high-half setup of [B077](pass-077.md)–[B079](pass-079.md), with one fixed sufficiently large $h$ chosen at the outset. Their **numerical** conclusions for $Z_n$, the balanced four-factor upper, the mixed table and the resulting necessary failure charges all hold for $Y<n\le2Y$ outside **$O(1)$ squarefree kernels** $m_0$ of $n=m_0 j_0^2$. This replaces the $Y^{o(1)}$ exclusion for these tests, not for all earlier estimates. Moreover every kernel actually violating any of these conclusions has a nontrivial zero
$$
 |1-\rho|\le R/\log Y                                                     \tag{1}
$$
of its primitive quadratic character $\xi_0$ for $\mathbb Q(\sqrt{-m_0})$, for some fixed $R$. This zero need not be real. The constants here are not made explicit. A kernel is **not** an input, and a hypothesis on failure is **not** proof that the input succeeds.

### Transfer with weak prime measures, rather than log-power precision

Consider any sequence on which the local means of B075 satisfy, on all fixed bands $0<u<v\le1$,
$$
 \sum_{Y^u\le s<Y^v,\ s\ {\rm prime}} f_s=\log(v/u)+o(1).               \tag{A}
$$
For any fixed $c'>0$ through one, $V_n(Y^{c'})=\prod_{s<Y^{c'}}(1-f_s)\sim e^{-\gamma_{\rm E}} C/(c'L)$ by Mertens, (A) and $1-f_s=(1-1/s)(1+a_n(s))$, with $C=C_z(n)$ at B069's fixed power. This is a **relative** statement: small-prime biases have not been discarded.

In $T$ on $I=1$ first restrict $d$ to $P^-(d)\ge Z_0=Y^\alpha$, calling the result $T_\alpha$. In particular $|T_\alpha|\le\tau$. Replacing $I$ by the B074 filter in this modified test costs at most $.00005 C$ by its (1), for sufficiently large fixed $h$. Its moduli now separate: the filter uses primes $<Z_0$ and $T_\alpha$ primes $\ge Z_0$. Weighted BV as in B077 gives
$$
 Z_n=\ell_n V_n(Z_0)
   \sum_{\substack{d\le Y^{.4945}\\P^-(d)\ge Z_0,\ P^+(d)\le Y^{.49}}}
        \mu(d) f(d)+O_*(.0001 C),
$$
where $O_*(x)$ means absolute size at most $x$. Indeed replacing the filter mean by $V_n(Z_0)$ incurs relative factorial error $\ll C_1^h/h!$ by B015's blocks (enlarge the constant for the fixed window). The remaining sum in absolute values is $\le\prod_{Z_0\le s\le Y^{.49}}(1+f_s)\ll\alpha^{-2}$ and $\ell_n V_n(Z_0)/C\ll1/\alpha$ along (A). As $\alpha=.004/(2h+5)$, the loss is absorbed before fixing $h$.

For fixed $\alpha$ the normalized main term divided by $C$ therefore has the **same limit** along every sequence (A). In fact the sum is a finite alternating sum of products of the prime measures with total exponent $\le .4945$, divided at order $k$ by $k!$. Repeated-prime diagonals are negligible and the limiting measure $dt/t$ has no mass on the relevant boundaries in these products. Compare with the sequence $n$ a square, where B071 gives (A) and B077's arithmetic center before the physical error is $\ge(2/.4945-o(1))C$. Even allowing B077's $.0005 C$ replacement loss and the two $.0001 C$ comparisons, $Z_n>4.043 C$ follows on (A).

For B078 and B079 the needed replacement for the earlier log-power normalizer proof is
$$
 \sum_{d\le Y^x}g(d)\sim xL/C
$$
uniformly on compact subintervals of $0<x<1$. Indeed multiply by $\prod_{s\le Y^x}(1-f_s)$: the result is the probability that the product of independent primes selected with probabilities $f_s$ has logarithm $\le xL$. By (A) the log product divided by $L$ has the **same limiting law** as with probabilities $1/s$: use the Laplace argument in B078, estimating the part below $Y^\delta$ by $O(\delta)+o(1)$ for fixed Laplace parameter. The latter law has continuous cdf at $x$ with value $e^{-\gamma_{\rm E}}$ by the harmonic estimate there. For continuity, the known cdf up to $x$ has left limit $e^{-\gamma_{\rm E}}$, and for $x+\epsilon$ the unrestricted harmonic sum gives upper limit $\le e^{-\gamma_{\rm E}}(x+\epsilon)/x$. Subsequence squeezing gives uniformity as $x$ varies. This proves the formula. The remaining integrals in B078–079 involve only fixed positive exponent ranges and boundary-null tests against (A). Their strict numerical slack is therefore preserved.

### Two restrictions on the exceptions

First, (A) differs from vanishing of $\sum_{Y^u\le s<Y^v}\xi_0(s)/s$ over primes by $o(1)$ after subtracting $\log(v/u)$: the primes of $2n(n+1)$ in this band cost $O(L/Y^u)$. Only **finitely many** rational bands and a fixed tolerance are needed to guarantee all the stated numerical conclusions eventually. Otherwise enumerate the rational bands, take violating starts tending to infinity passing the first $j$ tests to $1/j$, and use Mertens and the bound $f_s\ll1/s$ to get (A) by squeezing. This contradicts the transfer. Apply [B038](pass-038.md)'s dual bound to this finite family to get $O(1)$ kernels per shell.

Second, if no fixed $R$ in (1) sufficed, a sequence of violations would have all the zeros at distance $\gg R'/L$ for each fixed $R'$ eventually. Repeat B077's logarithmic derivative argument for the primitive $\xi_0$ of conductor $\le8Y$, now **without** a subtracted pole. Explicitly at $1+R'/L$ the reciprocal squared zero distances sum to $O(L^2/R')$, with constant independent of fixed $R'\ge1$, by the same explicit formula. Moving back to $1+u/L$, $0\le u\le A<R'$, changes the derivative $L'/L$ from its value at $1+A/L$ by $O(AL/R'+1)$. The latter value is $O(L/A+1)$. Let $R'$ and then $A$ grow after taking limsups. The Laplace argument of B077 thus gives the vanishing harmonic character sums on fixed bands, contradicting violation. This proves (1).

**Conditional corollary, not used above.** Under B077's hypothetical close zero for $\chi$ with $w\le\exp(L^{.30})$, apply Zaman as there at common modulus $4nw$. This excludes (1) for every nonmatching $\xi_0$, **even if $w\nmid n$**. The matching kernel already has genuine high-half pairs by [C019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/023103b8d8f96c1b3b4030dbbce3e9781080f112/research/factor-geometry/pass-019.md) since $(1-\beta)\log n=o(1)$. Thus on this hypothetical branch B079's ordinary necessary budgets cover every all-offset failure. This does not extend B2's aligned weights to unaligned starts. Without the close-zero hypothesis one must still handle any exceptional kernels, or use B077–079's unevaluated centers and prices on them. In all cases the complementary signed charge remains open.

## B2. A cross-factor cut with zero relative cost, including on the actual prime parent

Stay on [B076](pass-076.md)'s **hypothetical aligned, nonmatching** branch. No assertion of a Page zero. On its retained cells write $p=rs$ whenever $s\mid p$ is split prime. Let $q$ be **any** prime factor of $Q$ (necessarily split). The additional deletion
$$
             r q^{3/2}\le C_0Y
$$
for any fixed $C_0$ costs $o(N_n)$ at each eligible start, so [B079](pass-079.md)'s four positive cuts still hold with the same rounded constants. For example at $C_0=4$ one can insist that a surviving split factor satisfy
$$
 B_n/q_1<s<q_1^{3/2}
$$
where $q_1=P^-(Q)$. The upper cut bites the $i=2$ cell, not $i=4$, since in the latter $r\ge Y^{.27}$.

**Application with genuine linear primes.** In [B061](pass-061.md)'s actual-prime parent $M_n$ the same deletion with $s=p$ costs $o(\Delta H_n)$, in that parent's units including $(\log Q)/2$. Consequently the part of its composite debit with $\chi(p)=+1$ is, up to that error, carried **only** by squarefree split semiprimes with $q_1>2Y^{2/3}$. Indeed first use B073, then $r=1$, $C_0=4$ here; a triple has $q_1^{3/2}\le\sqrt Q<3Y$. This gives no lower for $M_n$, no removal of the triple debit at $\chi(p)=-1$, and no bound on the surviving semiprimes.

### A progression estimate for the linear cofactor

Take prime $q\ge\sqrt Y$, a nonzero class $a\bmod q$, $Y^{.70}\le X\le Y$ and a fixed smooth nonnegative majorant $U$ of $[1,4]$ compactly supported in $(0,6)$. Then
$$
 \sum_{m\equiv a\bmod q} U(m/X)\lambda_\chi(m)
   \ll_U \frac{X}{q}\Delta L^{-.4}+Y^{o(1)}\sqrt q
 \quad(q\le 4Y).
$$
First, $L(1,\chi)\ll(1-\beta)\log^2(2w)\ll\Delta L^{-.4}$: on $[\beta,1]$ bound the derivative up to $w$ absolutely, and the tail by partial summation and periodicity, using $w^{1-\beta}=O(1)$.

Here are details for the progression error. Write $m=de$ with weight $\chi(d)$, splitting by $V(d/\sqrt X)$ and $1-V(d/\sqrt X)$ where $V$ is smooth, one below one and zero above two. In the first piece hold $h=d\le2\sqrt X$ fixed and Poisson-sum $e\equiv a\bar h\bmod q$ with period $q$. Its zero mode is
$$
 \frac{X\int U}{q}\!
  \sum_{(d,q)=1}\frac{\chi(d)}d V(d/\sqrt X)
   =\frac{X\int U}{q}\big(L(1,\chi)+O(w/\sqrt X)\big),
$$
since $q\ge\sqrt X$ and $\chi$ is periodic with zero mean. In the second piece hold $h=e\le6\sqrt X$ fixed and sum the long $d$ with period $qw$, using $d\equiv a\bar h\bmod q$ and each class modulo $w$ with weight $\chi$. This time the zero mode vanishes.

At $h\asymp J\ll\sqrt X$, period $M=q$ or $qw$, a nonzero frequency $l$ has smooth coefficient and total variation in $h$ of size
$$
 \ll_{U,V,A}\frac{X}{JM}\left(1+\frac{|l|X}{JM}\right)^{-A}
$$
per auxiliary class. This follows by scaling the long variable by $X/h$ and integration by parts; derivatives of the partition are on fixed ratio ranges. Multiples $q\mid l$ are negligible by $|l|X/(JM)\gg\sqrt X/w$ and arbitrary decay. Otherwise the oscillatory factor is $e_q(b\bar h)$ with $b\ne0$ modulo $q$, where $e_q(x)=\exp(2\pi i x/q)$: $b=la$ or $la\overline w$ by CRT, up to the Fourier sign. The first piece has the additional $\chi(h)$, expandable into $w$ additive phases with coefficients bounded by one. On any such block,
$$
 \left|\sum_{h\in I,\ (h,q)=1}e_q(b\bar h)\exp(2\pi i\alpha h)\right|
        \ll\sqrt q\log(2q)
$$
uniformly in real $\alpha$ and subinterval $I$, by completion modulo $q$: $|I|\ll q$, the absolute sum of geometric-series coefficients divided by $q$ is $O(\log(2q))$, and the complete sums obey [Weil's bound, Harcos Theorem 1](https://www.renyi.hu/~gharcos/weil.pdf#page=1) (zero linear coefficient gives $-1$). Partial summation, summing the displayed coefficient bounds over $l\ne0$, and $w=Y^{o(1)}$ prove the estimate. This is a divisor-sum majorant, not a prime number theorem in these progressions.

### Count the actual marked rows

Use either B076's support or B073's reduced rows with **prime** $p$. We only need $p$ to be $Y^{.09}$-rough and $Q$ split squarefree with all factors $>\sqrt Y$ and at most three of them. A shared prime or a $q\mid2n(n+1)$ costs $O(\sqrt Y+1)$ offsets in total by root counting. Otherwise $q\mid Q$ gives at most two roots and $p$ is nonzero modulo $q$. In particular $(r,q)=1$.

Fix small $\epsilon>0$. For $r q^{3/2}\le Y^{1-\epsilon}$ take $X=Y/r$. Each root forces $s=p/r$ into one nonzero class, and every split prime $s$ is counted by the nonnegative majorant since $\lambda_\chi(s)=2$. Summing the progression estimate over $r$ and split $q$ gives at most
$$
 \ll Y\Delta L^{-.4}\sum_{r\le Y}1/r
                  \sum_{\sqrt Y<q\le 4Y,\ \chi(q)=1}1/q
       + Y^{1-\epsilon+o(1)}
 \ll Y\Delta^2 L^{.6}+Y^{1-\epsilon+o(1)}
 =o(N_n).
$$
Here $q$ denotes primes; the error sums by $\sum_q\sqrt q\,Y^{1-\epsilon}/q^{3/2}\ll Y^{1-\epsilon}\log Y$. Use B061's reciprocal estimate, $N_n\gg\Delta Y/L^3$ and $\Delta\le L^{-4}$. No cancellation across different starts is required.

**Boundary layer.** For $Y^{1-\epsilon}<r q^{3/2}\le C_0Y$ drop the condition on $s$ but retain the roughness of **both** outputs. On each class modulo $rq$ given by $r\mid p$, $q\mid Q$, [B073](pass-073.md)'s elementary upper sieve costs
$$
 \ll H_n/(rqL)+Y^{.1}
$$
offsets, using auxiliary primes below a sufficiently small fixed power $<.09$ coprime to $rq$. Constants are independent of $\epsilon$. The summed rounding error is $O_{C_0}(Y^{.85})$ by $\sum_{q>\sqrt Y}Y/q^{3/2}\ll Y^{.75}$. For fixed $q$ the reciprocal sum over $r>1$ in this layer is $O_{C_0}(\epsilon+1/L)$: $r\le C_0Y^{.25}$ is $Y^{.09}$-rough, hence has at most two factors. Fix all but one prime, use Mertens on an interval of ratio at most $C_0Y^\epsilon$ above $Y^{.09}$, then sum the other reciprocal weights, of bounded total. For $r=1$ the split reciprocal sum over $q$ in the layer is $O_{C_0}(\Delta(\epsilon+1/L))$ by B073's Page argument near exponent $2/3$. Thus the boundary costs $\ll(\epsilon+1/L)\Delta H_n/L+O_{C_0}(Y^{.85})$. Take the limsup first, then $\epsilon\downarrow0$.

The cell weights are bounded, and B061's weights on its reduced rows are $O(L)$. This yields both asserted relative errors, also on any further restriction by positivity. The two applications have different selectors and are **not** additive.

**Mutual checks.** B2 verified the rough restriction, factorial error, square calibration, weak normalizers, B038 finite tests, zero-distance transfer and matching-kernel source. B1 verified the Kloosterman estimate, two Poisson pieces, conductor losses, relative scale, boundary layer and sign-specific claim. Joint B1/B2 signoff. Stop at 080 for council.
