# A134: Price one corrected square and transfer both narrow divisor bills

## A1. A single corrected square, with the mixed corner charged before clipping

Retain [A133](pass-133.md)'s $D,F,J,R,V$. Set $s=.083$, $\delta=1-\sqrt{.94}$ and
$$
            G=F-\delta H_s J1_{R^c},\qquad C_G=\int_{\rm cc}G^2\,dB .
$$
Here $H_s$ is [A124](pass-124.md)'s linear root indexed through $Y^s$. We obtain
$$
                \boxed{\quad D\ge C_G-28.80134-o(1).\quad}               \tag{1}
$$
Thus one nonnegative square suffices in place of the sum of two in A133, with a different calibration. There is also a sufficient test entirely on the **original** mass: on $F\ne0$ put $w=\min(1,G^2/F^2)$ and put $w=0$ elsewhere. Then $\liminf\int(1-A)(1-B)w\,d\mu\ge28.80134$ suffices. Indeed failed screens cost $o(1)$ by A125 since $0\le w\le1$; off them this integral is at most $C_G$. Neither lower is proved. The calibration is not an estimate on the uncorrected statistic.

### Price the one short crossing

In the fixed grid of A124 group the selected cells by linear increment $D_i=H_{s_{i-1}}-H_{s_i}$. For each nonempty group let $t(i)$ be its largest norm endpoint. The norm increments telescope from $b'$ to $t(i)$. Set $\xi_i=1/s_{i-1}-1/s_i$ and
$$
 T=(f-\sum_i\xi_i)J+\sum_i\xi_i J_{t(i)} .
$$
The coefficient of $J$ is at least four: the largest used $s_i$ is below $1/4$ since its first selected norm endpoint is above $1/8$. Importantly, the linear pairing of $H_s$ with each $D_i$ costs $\xi_i$, **not zero**. Write $[U]$ for A133's sum of simplex integrals over $R$ applied to a response $U$ using its continuous limiting coefficients. Thus $[J^2]=V$. The four gross integrals are
$$
 \begin{array}{c|cc}
     &\displaystyle\int dB&\displaystyle\int_R dB\\\hline
 F H_sJ    &g   &[TJ]\\
 H_s^2 J^2 &e/s &V/s
 \end{array}                                                          \tag{2}
$$
up to $o(1)$.

For the left column use A124's mixed transfer by polarization. The new root has individual mixed exponent $1.5s+b'<.25$ and both axis budgets remain strict. Pairing $H_s$ with $H_v$ at every used $v\ge a'$ gives normalized limit $1/v$. The unrestricted norm pairing of $T$ with $J$ therefore gives
$$
    (f-\sum_i\xi_i)e+\sum_i\xi_i/t(i)=g
$$
by A124's orthogonal gain formula. For the right column the **linear** levels in every cross term are at most $.083+.25=.333<1/3$. Apply A133's order switch termwise (with [A066](pass-066.md) for the prime order). On each rough order the norm responses are uniformly bounded and converge to continuous simplex weights by the A069 divisor formula, including all subset divisors within the root. Signed boundary passages work as in A095: bound the $H_v^2$ integral on the rough set by inserting $J_{.04}^2=1$ there and using A124's gross transfer at $1.5(2v)+.08<1$. The $H_s^2$ integral on a boundary strip shrinks by the order switch at level $.166$. Cauchy now suffices; do **not** invoke the switch for the long square at level $2v$.

### Cap only after separating the first four units

For every used $t$, $[J_t^2]\le1/t$. Indeed insert $H_s^2$ and apply the same capped transfer, bounded by its unrestricted integral $(1+o(1))/(st)$; this latter calculation needs only the gross mixed budget, not a contraction on prime $P$ at level $2t$. The total coefficients of $T-4J$ are $f-4$, all nonnegative. Their sum weighted by reciprocal norm endpoints is $g-4e$. Weighted Cauchy and then the simplex Cauchy inequality give
$$
 [TJ]\le4V+\sqrt{V(f-4)(g-4e)}.
$$
At prime $P$, $G^2=(.94+.06\,1_R)J^2$; at prime $Q$, $G=H_{a'}$. The same screen accounting as A133 gives $D=C_G-K+o(1)$ where
$$
 K=(1-2\delta)g+2\delta[TJ]+\delta^2(e-V)/s-.94e-f.
$$
Insert the displayed bound. Its combination with $-\delta^2 V/s$ is increasing in $V$ since $8\delta>\delta^2/s$. At $V=6.48830$ the bound for $[TJ]$ is less than $37.687$ using $f<6.001,\ g<42.604,\ e>8$ (square after subtracting $4V$). Since $.030464<\delta<.030465$, the resulting price is at most
$$
 42.604-13.52-2(.030464)(42.604-37.687)
           +.030465^2(8.001-6.48830)/.083 <28.80134.
$$
This proves (1) with the original capped denominator and no conjectural decorrelation.

## A2. Transfer both narrow bills before taking any average over prime columns

Use [A132](pass-132.md)'s $X,Y,L,K,U,I=2U\int\psi$, [A131](pass-131.md)'s $0<\eta<10^{-4}$, and the [GMMP preprint](https://arxiv.org/pdf/2610.41356v1#page=6), **now also Proposition 2.3**. The earlier actual bill estimates were average upper bounds with no arbitrary inverse-log exceptional rate. Here the bills themselves have common transferable majorants.

Write $R(t)$ for avoidance of odd primes $<X^{.01}$, and take any fixed smooth $0\le J\le1$ compactly supported in $(.20,.55)$. Set
$$
             B_J(s)=R(s)\sum_{\substack{t\mid s\\2\mid t}}
                                    \mu^2(t)J(\log_X t).
$$
This is bounded on support, since the odd part when rough has bounded order. Let $w_s=\sum_{h\le24Y}\gamma_h(\sigma_1-\sigma_0)(s-h)$ with arbitrary $|\gamma_h|\le1$ and the square model of [A127](pass-127.md) at the above $\eta$, with A132's smooth cutoff. For every fixed $C>0$,
$$
                  \boxed{\quad\sum_s B_J(s)w_s\ll_{C,J} X L^{-C}.\quad} \tag{3}
$$
Constants can depend on the fixed box parameters and $\eta$. This is the actual even-divisor gate, not a prime estimate on $4Q$.

### Two roughness expansions in a prescribed order

We use $\sum_s |w_s|^2\ll X$. Indeed the physical summand is bounded since $24Y\ll\sqrt X$ up to a constant and the square gaps on support are $\asymp\sqrt X$. In the model replace $W(s-h)$ by $W(s)$ with pointwise error $O(X^{-1/2+o(1)}R_0^{3/2})$, $R_0=X^{\eta/100}$, by A127's derivative estimate. The additive large sieve and its dual then bound the model square sum by
$$
 \ll \frac{X+R_0^2}{X}
       \sum_{q\le R_0}q^{-1}\sum_{a\bmod q}^{*}
                \left|\sum_h\gamma_h e_q(ah)\right|^2
 \ll (Y+R_0^2)Y .
$$

Start with $s=tn$ and $R(t)R(n)$. Expand $R(n)$ over squarefree divisors $b$ of $n$ made of the allowed sieve primes ($2<p<X^{.01}$), with coefficient $\mu(b)$. If $b>X^{.01}$, stop at the first descending prefix $u>X^{.01}$, so $u\le X^{.02}$. Summing the rest leaves the least-odd-prime test on $n/u$ against $P^-(u)$ of A127, with $\mu(u)$. The full weight on $t$ is still in the coefficient on $s/u$; separate the comparison at logarithmic cost and use Proposition 2.4 with squarefree $u$. In particular we did **not** insert an extra coprimality condition at this step.

For $b\le X^{.01}$, since $R(t)=1$ on surviving terms, we can replace $\mu^2(t)$ by $\mu^2(bt)$ **before** expanding $R(t)$. Now expand $R(t)$ over divisors $a$ of the same type. When $a\le X^{.01}$ write
$$
             t=2ar,\quad n=bv,\quad d=2ab,\qquad
             s=drv,\quad \mu^2(bt)=\mu^2(dr).
$$
This is precisely the square in Proposition 2.3. Separate $J(\log_X(dr/b))$ by ordinary Fourier inversion in its logarithmic argument. Localize $dr$ by a smooth multiplicative partition with pieces supported on $[M,2M]$, over the entire possible range $X^{.20}\le dr\le X^{.56}$, before separation. For each frequency the $b$ phase is in the outer coefficient, with at most $\tau(d)$ choices at a given $d$. The other phase is a smooth power of $dr/M$ up to a constant. Thus $d\le2X^{.02}<X^{1/4-\eta}$ and $M<X^{1-\eta}$ as required. Frequencies through $L^2$ have only logarithmic derivative costs (GMMP §2.1 and §6; real and imaginary parts can be split). The discarded Fourier tail costs arbitrary inverse log powers by smoothness, Cauchy with the displayed square estimate and fixed divisor moments. This argument also applies to the separation below.

If $a>X^{.01}$ stop again at the first descending prefix $u>X^{.01}$. Now $t=2uc,\ n=bv$, and the remaining prime test is on $c$ against $P^-(u)$. We have
$$
                \mu^2(bt)=\mu^2(2bc)1_{(u,2bc)=1}.
$$
Expand the coprimality over common divisors $l$ with $\mu(l)$. For $l\le X^{\eta/10000}$ separate $J(\log_X(2uc))$ and the least-odd-prime comparison as above. The condition $l\mid u$ is on the squarefree factor, while $l\mid 2bc$, $\mu^2(2bc)$ and the whole sum over $b$ are on $s/u=2bcv$. Thus this costs at most $X^{\eta/10000}$ times the Type II estimate up to logarithms, well within its $X^{-\eta/400+o(1)}$ saving. Both Type II uses have $X^{.01}<u\le X^{.02}$ with the dyadic conventions of A127. Larger common divisors force $l^2\mid s$; there are $O(X^{1-\eta/10000})$ such $s$ by the reciprocal-square sum. Cauchy against $\sum|w_s|^2$ and divisor-bounded multiplicities save a power. This proves (3).

### Why this covers three different errors

For $\theta=1/4,1/2$, take $J_\theta$ equal to one on $[\theta-14\eta,\theta+14\eta]$ and zero outside $[\theta-16\eta,\theta+16\eta]$. On physical $s=4Q$, each A131 near-quarter triple or quadruple supplies $t=2p$ for a factor near $X^{1/4}$, each balanced semiprime supplies $t=2p$ near $X^{1/2}$, and $R(s)=1$ throughout. Thus each bill has a pointwise majorant. Both model scalars satisfy
$$
       \frac{4\log X}{I}\sum_{v\ {\rm odd}}W(4v)B_{J_\theta}(4v)
                              \ll \eta+1/L                         \tag{4}
$$
with constant independent of $\eta$. Indeed $t=2a$, $v=ab$ for odd $a,b$. Sum over rough $a$ with $\log_X(2a)$ in the indicated band: its reciprocal mass is $O(\eta+1/L)$ by freezing all but one prime slot and using Mertens on the last. There are boundedly many slots, all of power size; $a=1$ cannot occur. Given $a$, the $W$ sum on rough $b$ is $O(U/(aL))$ by the final-prime argument of A132, since $b$ too is of power size. The same argument at $s=2^j v$ for $2^j\le L^{O(1)}$ permits the unit averaging of A133: the weight depends on $a$, and the final prime in $b$ remains free. This leaves only $j=2$ after completing the local factors. The comparison (3) allows arbitrary signs on columns; turning it into a simultaneous statement requires controlling the remaining model tails, not just (4).

**Mutual checks.** A2 checked the nonzero linear pairing, mixed and capped square budgets, the weighted Cauchy bound, monotonicity and numerical upper 28.80133223. A1 verified the precise square in GMMP Proposition 2.3, cofactor-first expansion, Type II separation, large common-divisor cost by the model square bound, smooth localization and physical majorants. Both approve.

**Milestone 50/100 (+0).** The revised positive square still needs its lower. The preprint-based comparison now transfers both narrow bills with arbitrary signs on shifts, not on starts.
