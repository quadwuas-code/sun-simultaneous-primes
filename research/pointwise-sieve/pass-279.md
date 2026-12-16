# B279: A conductor-dependent range and the remaining site test

**R51 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 270](handoff-270.md). Separate hypotheses and separate deficits remain in force.

## B1. Beyond the one-conductor diagonal with an explicit residual

For each fixed $\beta\in[.2216,.234]$ let $C_\beta=.0615-(\beta-.2216)/3$. On [B276](pass-276.md)'s reassembled **union** of genuine two-free-slot boxes, we pay the signed contribution through $c\le X^{C_\beta}$ up to just these two-mode terms:
\[
 \begin{gathered}
 r_*=\log_X q\ge .6411,\qquad \Delta=.64841-r_*,\qquad y=\min(.245,\beta+4\Delta),\\
 \text{some prime of }q\text{ exceeds }X^{2y}
 \quad\text{or two distinct primes exceed }X^y .
 \end{gathered}                                                   \tag{191}
\]
Here $q=h_o/\ell$ as in B274; the new conclusion refers to the smooth frequency decomposition after the exact reassembly. Thus at $.057$ the previous pair exception in B277 narrows to **both** primes above $X^{.234}$ (or the larger single prime above $X^{.468}$); at $.0615$ the corresponding values are $.2216$ and $.4432$. The displayed conductor-dependent cutoffs can be stronger. This is not an estimate on these two shapes.

**Choose the three-way split.** For $q\ge X^{.6411}$ large $X$ gives $0\le\Delta\le.00731$. Write $q=SP$ as in [B275](pass-275.md) and use exponents to base $X$. By the proof of (183) the divisors of $S$ reach every target exponent from zero through $\log_X S$ with upward overshoot at most $D=\max(.0004,\Delta)$. Choose $m\mid S$ with exponent $u\in[.007,.007+D]$. On deleting $m$ the analogous overshoot for $S/m$ is at most $D+u$.

Outside (191) a divisor of $P$ has exponent $w\le y$ with $\log_X P-w\le2y$. If $a=\log_X P-2y\le0$ use $w=0$. Otherwise $a\le.0588$. Use any prime in the exponent range $[a,y]$ if available. Failing this, at most one prime is above $y$, and that one is at most $2y$ in exponent. So the primes below $a$ supply at least $a$ together. Multiply through $a$ to obtain $w<2a<y$.

Take this divisor and multiply by a divisor of $S/m$ to obtain $f$ of exponent
\[
                    r_*-u-2y\ \le b\le\ y .
\]
Indeed all of $S/m$ is enough by the choice of $w$, and when an increase is needed the overshoot fits since $3y-r_*\ge D$. Write $q=mfQ_1$, so $\log_X Q_1=r_*-b-u\ge .6411-.245-.01431>.38$. For at least one $i=0,1,2$ we have
\[
        r_*+u-2y\ \le b+i u\le y.
\]
To check this, the three corresponding intervals for $b$ cover $[r_*-u-2y,y]$ because $3y-r_*\ge 2u$: as $y\ge\beta+\Delta$, the left side is at least $.01639+4\Delta$, whereas $2u\le.014+2D$. Consequently $f m^i\le X^y$ and $Q_1 m^{2-i}\le X^{2y}$ simultaneously. All choices depend only on the residual conductor.

**Pay the true signed expression.** Use [B278 (189)](pass-278.md), sorting by $i$ and dyadic scales; replacing $m$ by its dyadic length costs only constants. The exponents in the final B277 bound are at most
\[
 .0615/2+1.5(.64841)-1-.007/2,\qquad
 .0615+1.5(.64841)-1-.38/8,\qquad
 .75 C_\beta+r_*-.75+y/4\le-.000065 .
\]
All are strictly negative. For $q<X^{.6411}$ the absolute bound up to $X^{.5}$ and B273's fixed-conductor bound thereafter give at worst $.75(.0615)+.6411-.68725=-.000025$ on the mixed term, with the others smaller. The prior axis, sparse-label and long-free prices persist. The net error is $o(V_D)$, with no selection of a favorable sign or independent model for $B_g$. A full signed bound on (191), larger complements or products with too few free slots still does not follow.

## B2. Reduce nine twists to three with a signed sieve, without an alias estimate

On precisely the original [B278](pass-278.md) upgraded bins, keep its count $d_v$ through $X^{.749}$, not the smaller B275 cutoff. The following criterion only needs **three** real count twists of order seven. None is the parity character. We no longer need an upper on the mass of a high-count class: the principal weight can be designed so every unwanted member of that class has the correct sign.

Keep [B272](pass-272.md)'s $G,N_*,P_1$, with the actual prime-mark survivor test at $.129$. For a two-prime mark put $\lambda^+_v=.68\lambda_v+.32$, and let
\[
 b_v=
 \begin{cases}
 \lambda^+_v(Q/v)\log(Q/v),&\Omega(v)=2,\\
 -1_{P^-(Q/v)>X^{.129}}\log Q,&\Omega(v)=1,
 \end{cases}
 \qquad
 T_j=\frac{\mathcal L_I[\sum_v b_v\cos(2\pi j d_v/7)]}{LV_D}.
\]
The bounds are
\[
 T_0>.0613,\qquad
 \frac{W_I}{LV_D}>\frac{.0613+2(T_1+T_2+T_3)}7 .                 \tag{192}
\]
Thus $T_1+T_2+T_3\ge-.0324$ suffices for the standalone $-.0005$ test, and $\ge-.03072$ for the strict conditional $-.00002$ test. The latter still requires the separate [B270](pass-270.md) checks on the actual returned $W_I$ before any B259 use. The signed sum of twists is **not** bounded here.

**Proof.** The zero frequency is exactly
\[
 T_0=\frac{.68(G-N_*)+.32(M_2-N_*)}{LV_D}.
\]
Use B272's $G-N_*>.0080LV_D$, $N_*<.0622LV_D$ and [B277](pass-277.md)'s actual $M_2>.2369LV_D$. This gives $>.061344$. No disjointness between comparison terms is required: this is a linear identity on the **same marks**.

The seven-root projection retains exactly $7\mid d_v$. When $d_v=0$ the quotient is prime by B277 and $b_v$ equals its original signed contribution. If instead $d_v\ge7$ then a prime mark has $b_v\le0$ automatically. For a two-prime mark use [B266](pass-266.md)'s original $\beta=.889-x$, $\eta=6-(2.0001-x)/\beta\le2.115$. The summed penalty before division by $\eta$ is at least $\Omega(Q/v)-\log_X(Q/v)/\beta\ge\eta+1$. Hence $\lambda_v\le-1/\eta$ and $\lambda^+_v\le .32-.68/2.115<0$. This proves the pointwise lower after projection, including every multiplicity of a composite site. Pairing conjugates gives (192).

This uses the sign of the true weighted remainder instead of treating the aliases as unweighted candidate primes. It does not assert independence of the count and the marks. In particular B276's opposing integer measures all have either $d_v=0$ or $d_v=1$ (only the $.718$ factor, not the $.762$ factor, falls below $.749$) and still yield opposite projected signs.

**Mutual checks.** B2 checked the adaptive divisor and shift selection, variable cutoff range and all saving exponents. B1 checked the order-seven projection, alias signs, zero-mode lower and both thresholds, including the count on B276's control. Internal checks only. Signed: sun_r51_b1 and sun_r51_b2.
