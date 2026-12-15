# C093: A large signed slice and a pointwise two-phase projection

**55/100 (+0).** On good square starts a genuine part of the signed two-long remainder exceeds five arithmetic centers, but its complement can still cancel it. In the separate longer interval two phases suppress every positive composite contribution while retaining over 88% of the prime projection, not necessarily of the actual prime mass. Neither result proves a pair for every start.

## C1. A favorable end-marker worth over five centers, and why that is not a net bound

Use the **original** $R_s(.045,.045)$ on [C092](pass-092.md)'s good square starts. Keep $a=.045$, $S=X^a$, $t_q=\log_X q$, $B(P)=\sum_{q\mid P,\ t_q>a}t_q$, $F(P)=\sum_{d\mid P,\ d\le S}\mu(d)$. Now set
$$
 c=.0000015,\quad z=X^c,\quad
 \mathcal T=\{P\text{ squarefree},\ P^-(P)>z\},\qquad
 m=\#\{p\mid P:\ a-c<t_p\le a\}.
$$
Use fraction $\alpha(P)=.5/B(P)$ if $\mathcal T$, $m=1$, $B(P)\ge.5$, zero otherwise. Denote this fraction of the original signed sum by $R_s^\alpha$, and the exact complement by $R_s^{\rm rest}$. Then
$$
 \boxed{\quad R_s^\alpha>5.4 D_s.\quad}                                    \tag{49}
$$
This is **gross, not net**. For a zero-hit root the other part necessarily has $-R_s^{\rm rest}> (6.4-o(1))D_s$. An upper $-\sum_E R_s^{\rm rest}<6.398\sum_E D_s$ would suffice for the requested $.998$ test; it is open. The new fraction replaces (47); do not add them.

### The mark subtracts exactly one

Write $\lambda=\log(a/(a-c))<.00003334$, $K=e^{-\gamma}\lambda/c>12.47$, and define the positive marked functional
$$
 \mathcal A[f]=\frac{L}{K D_s}
     \left\langle 1_{\mathcal T}\sum_{p\ {\rm marked}} f(P,p)\right\rangle_s .
$$
The brackets still include $\Theta(Q)$ with its true orientation. Every marked $p$ leaves less than $c$ exponent to a divisor through $S$, so $F(P)=F(P/p)-1$. [C092](pass-092.md)'s exact coefficient on this support is $-LB(P)F(P)$. We prove
$$
 \mathcal A[-F(P)]>.999,\quad \mathcal A[1_{m>1}]<.000034,\quad
 \mathcal A[1_{B<.5}]<.000064,\quad \mathcal A[F(P)^2]<130.                 \tag{49a}
$$
Cauchy then gives $R_s^\alpha/D_s\ge .5K(.999-\sqrt{130\cdot.000098})>5.4$. The multiplier tests size and divisibility only, never the sign of $F$.

### Short rough sieve and the signed first moment

On the rough support expand $F(P/p)$ only over squarefree indices of primes $q>z$, $q\ne p$. For $1,F(P/p),m-1$ the forced product including $p$ has exponent at most $2a$. Impose roughness by [C077](pass-077.md)'s upper and telescoped lower with blocks $z^{2^{-i-1}}<q\le z^{2^{-i}}$, $i\ge0$, even orders $58+2i$. The total exponent is at most $2a+122c=.090183<.0902$, so [C089](pass-089.md) pays all the absolute errors with any fixed divisor multiplicity, on the usual good roots. Repeats above $z$ cost a power saving by C091, even with fixed divisor weights.

In the product model the block mass $\sum b_s(q)$ is at most seven since $b_s(q)\le5/(3q)$ and $\sum_{q\le y}(\log q)/q\le2\log y$. The relative gap from exact survival is at most $\sum_{i\ge0}e^{14}7^{59+2i}/(59+2i)!<10^{-22}$, using $b_s(q)\le1/3$. Apply the brackets **term by term** with the appropriate sign. The total absolute divisor cost for $F(P/p)$ in the model is at most $\prod_{z<q\le S}(1+b_s(q))=a/c+o(1)=30000+o(1)$. The rough density is $(1+o(1))e^{-\gamma}C_s/(cL)$ and the mark mass $\lambda+o(1)$ by Mertens. Hence $\mathcal A[1]$ and $\mathcal A[m-1]$ differ from $1,\lambda$ by less than $10^{-12}$ eventually, and $\mathcal A[F(P/p)]$ has the same precision against the signed model below. All local prime laws above $z$ can use $1/q$ instead of $b_s(q)$ in these limiting moments: the total difference is $o(1)$ uniformly, by the reciprocal-square tail and the primes of $n(n+1)$. Removing one marked prime does not change the limits.

Here are the requisite independent moments. Take independent indicators $I_q$ of means $1/q$ for $z<q\le S$, omitting the mark. Let $J$ be the divisor sum for $F(P/p)$ with indicators of divisibility replaced by these variables. In the coordinate $u=(\log_X q)/c$ put $d\nu=1_{u>1}\,du/u$. Mertens and the negligible diagonal give
$$
 \mathbb EJ\longrightarrow \rho(a/c),\qquad
 \rho(t)=\sum_{j\ge0}(-1)^j\nu^{*j}([0,t])/j!,
$$
where $j=0$ denotes the unit mass at zero. The sum is finite on compact sets. Multiplication by $t$ in each convolution gives $t\rho'(t)=-\rho(t-1)$ for $t>1$, hence $t\rho(t)=\int_{t-1}^t\rho(v)\,dv$ there, with $\rho=1$ on $[0,1]$. This gives positivity by a first-zero argument, monotonicity and $\rho(t)\le1/\lfloor t\rfloor!$. It proves the first two bounds of (49a).

For later use, expand $J$ in products of $I_q-1/q$. The coefficient on a squarefree set of product $d\le S$ is $\mu(d)$ times the signed model sum through $S/d$ omitting primes of $d$ as well. It is $\mu(d)(\rho((a-\log_X d)/c)+o(1))$ uniformly: omitted primes have negligible total density, and the finitely many nonconstant convolutions have continuous cumulative mass on the fixed compact range. Squared norms of the centered products are $\le1/d$. With **positive** signs the limiting measure $\sum_j\nu^{*j}/j!$ is a unit atom at zero plus density $b(t)\le1$ on $t>1$, since $t b(t)=1+\int_1^{t-1}b(u)\,du$ with empty integral zero. Orthogonality gives
$$
 \limsup\mathbb EJ^2\le1+\int_0^\infty\rho(t)^2dt
 \le 1+\sum_{j\ge0}1/(j!)^2<4,\qquad \limsup\mathbb E(J-1)^2<5 .
$$

### Pay the variance and the few bad gates by integer squares

Use [C092](pass-092.md)'s integer Selberg upper on $k$, with the forced product $d$ of distinct primes above $z$ dividing $P$. Omit those primes from the square, forbid $q\mid P$ through $z$ and $q\mid Q$ through $X^v$. With radius $X^r$, the Bernoulli log mean is at most $c+2v+o(1)$ by the root counts. As in C092 the complete surviving product is $(1+o(1))e^{-2\gamma}\mathfrak S(n)/(cvL^2)$, also at unequal endpoints by the fixed $\chi_4$ product. Omitting boundedly many forced primes has negligible relative cost. Thus before rounding, in units $K D_s/L$, the price per forced product is at most
$$
 \left(\frac{e^{-\gamma}}{v(1-(c+2v)/r)}+o(1)\right)\frac{1}{\lambda d}.
$$

For the variance force only the mark $p$, take $(r,v)=(.18,.045)$, and multiply the square pointwise by $(J-1)^2$ evaluated on actual divisibilities of $P$ above $z$, excluding $p$. This is legitimate on the target, and retains both signs in its expansion. In computing the complete CRT mean its extra two divisor indices may be treated as independent of the **square's tests**, with the two indices sharing the same $I_q$ with each other. Indeed only overlaps at $q>z$ matter. There the actual joint density of $q\mid P,q\mid Q$ is zero unless $q\mid n(n+1)$, when it is $1/q$; the independent term is $\le2/q^2$. The absolute summed difference costs
$$
 \ll L^{O(1)}
  \left(\sum_{q>z}q^{-2}+\sum_{q\mid n(n+1),\,q>z}q^{-1}\right).
$$
To see this, telescope at one overlap, bounding the other local absolute sums by $1+O(1/q)$ using the divisor-bounded square coefficients and four index choices (two square and two divisor indices); one may drop all size cuts for this error. The forced mark itself is omitted from both tests. This power saving absorbs all normalization logs. The total rounding costs $O(X^{3a+2r+o(1)})$ with exponent $.495$. The price coefficient is $<26$, so the independent second moment gives the bound $130$ in (49a).

Finally, for $B<.5$ the other primes of $P$ in $(z,S]$ have total exponent $>.455$. Their ordered distinct eight-tuples, weighted by the product of exponents, have sum at least $\prod_{i=0}^7(.455-ia)$ by successive choices. Force the mark and that tuple in the integer square with $(r,v)=(.047,.018)$, price coefficient $<135$. The rounding exponent is $9a+2r=.499$. The mark harmonic mass cancels $\lambda$ and the weighted harmonic mass per other slot is at most $a+o(1)$ by Mertens. Consequently
$$
 \mathcal A[1_{B<.5}]\le135\prod_{i=0}^7\frac{a}{.455-ia}+o(1)<.000064.
$$
All costs in (49a) are on the same roots. This sizeable favorable piece still survives [C091](pass-091.md)'s low-hit erasure **unchanged** since those edits touch no mark. A large cancellation within the bill is not evidence that the net bound has been won.

## C2. Keep two full multiplicative phases, remove the positive leakage and price the actual low frequencies

Stay on **all** of [C092](pass-092.md)'s $\mathcal C_z^*$, $z=X^{1/2200000}$, $M=\lceil X^{.52501}\rceil$, $Y=4.5M^2$. No ordinary-kernel test or AP-good exception is needed in this part. Write $X'=M^2$, $u_p=\log p/\log Y$. Use a new fixed angle $\alpha=\pi/2500000$ and completely multiplicative functions $h_\pm(p)=\pm e^{-i\alpha}\sqrt{u_p}$. For $m$ squarefree and $z$-rough define
$$
 F(m)=v_2(m/X')\log Y\,
  \frac{\Im(e^{3i\alpha}(h_+(m)-h_-(m)))}{2\sin(2\alpha)},
 \qquad g(m)=v_2(m/X')\Theta(m),
$$
setting $F=0$ elsewhere and using $g$ on all primes. Here $v_2$ is [C077](pass-077.md)'s smooth cutoff supported in $(1,5)$ and one on $[3,4.5]$. The real multiplier of $\prod_{p\mid m}\sqrt{u_p}$ at order $j=\Omega(m)$ is
$$
 b_j=1_{j\ {\rm odd}}\sin((3-j)\alpha)/\sin(2\alpha).
$$
On this support $j\le2400000$ eventually. Thus $b_1=1$, $b_3=0$ and **every** odd $j\ge5$ present is negative, with $|b_j|\le(j-3)/2$ by the integer sine inequality. Unlike C092, no positive tail is left, even on a suppressed row. An actual positive sum of $F$ now forces a prime.

Use C077's tapered multiplier $\Pi_D$ at scale $X'$ with $D=X^{10^{-15}}$, all rational centers of denominator through $D$, width $D/X'$. On **every** integer $4X'<x\le4.5X'$ free of primes through $z$ we obtain
$$
 \boxed{(\Pi_D F)(x)>.8835\,(\Pi_D g)(x),\qquad (\Pi_D g)(x)\gg\log L.}       \tag{50}
$$
In particular put $\mathcal M=\sum_{k\in\mathcal C_z^*}(\Pi_D g)(Q)$. This is positive by C085 and (50). The **open** comparison
$$
 \sum_{k\in\mathcal C_z^*}((1-\Pi_D)F)(Q)\ge-.883\,\mathcal M
$$
would force a genuine hit on that row. One can sum the same inequality over any nonempty selection with a conclusion somewhere in the selection. This prices the center of a new sign test, not its exterior.

### Uniform expansion on the actual outputs

Use [B088](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b3a8fffb2121464c53f98758a38bd9a0a816341e/research/pointwise-sieve/pass-088.md)'s ordered products but with one output, **no linear replacement**, and the common prime lower endpoint $z$. The following details check the new scales. Put $T=D^{10}$, $\tau=\log T/\log z=2.2\cdot10^{-8}$. Keep primitive zeros through conductor $D$, height $T$, $a_\rho=1-\Re\rho<.00004$. Apply C077's repulsion and counting proof at base $z$, enlarging the conductor to $T$ only in the bound. For the possible simple real outlier $\beta$ of conductor $w$, write $\eta=1-z^{\beta-1}$, or one if absent. For the rest
$$
 \sum' z^{-a_\rho}<10^{-12}\eta.
$$
Indeed C077's upper bounds are $10^{90}e^{-1/(100\tau)}$ for $\eta\ge1/2$, and $10^{90}(704\tau\eta)^{1/(44\tau)}$ otherwise.

For order $j$ use ordered primes with factor $1/j!$; repeated primes cost $O(X'L/z)$ in physical absolute mass by the reciprocal-square sum with constants depending on the fixed degree bound. Their projected cost is $O(D^3L/z)$. In each unit class modulo $q\le D$ replace one prime variable at a time, at fixed others; the product class imposes a single class. On a dyadic segment of size $A\gg z$ the differenced [Thorner-Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) for log primes has cumulative error
$$
 \ll AL^3/T+\sqrt A L^2 + A^{1-.00004}TL\ll AD^{-9}
$$
after discarding the other zeros, using modulus two for modulus one. Divide the density by the prime logarithm. The arc modulation and smooth weights cost $O(D)$ in variation, with fixed logarithmic factors harmless. Other modeled prime variables have total absolute density over classes $O(dt/\log t)$ by the wave bound; use trivial bounds for original ones. Summing dyadic boxes gives error $O(X'D^{-8}L^{O(1)})$ per product class. Even after $D$ classes and total arc measure $O(D^3/X')$ this is $O(D^{-4}L^{O(1)})$.

Summing free unit classes forces the same primitive character in all $j$ slots. Summing all numerators **before** absolute values gives exactly the coefficient $\bar\chi(x)C_{w_\chi}(D)$ of [C073](pass-073.md), [C077](pass-077.md), with $0\le C_{w_\chi}(D)\le C(D)$. Put $t_0=\log_Y z$, $t=\log_Y m$. Changing the last prime variable to the product $m$ gives the principal density
$$
 H_j(t)=\frac1{j!}\int_{\substack{u_i\ge t_0\\\sum u_i=t}}
       \prod_i u_i^{-1/2}\,du_1\cdots du_{j-1}.
$$
Indeed $\log Y\,\prod_i\sqrt{u_i}\,dp_i/\log p_i$ becomes $dm\prod_i u_i^{-1/2}\,du_1\cdots du_{j-1}$. A zero in slot $i$ adds $-Y^{u_i(\rho_i-1)}$. If any nonexceptional zero occurs, the sum of the absolute products of these wave factors is bounded by $(1+10^{-12}\eta)^j-1$: once such a character is specified, each remaining slot has at most one zero-free or exceptional choice. The inverse kernel has $L^1$ norm at most three. For $t=1+O(1/L)$,
$$
 H_j(t)\le t^{j/2-1} A_j,\qquad A_j=\frac{\pi^{j/2}}{j!\Gamma(j/2)}
$$
by extending to the full simplex. Thus all such errors together are $<10^{-7}\eta C(D)$, using $A_1=1$, $A_{j+2}/A_j=2\pi/(j(j+1)(j+2))$ on odd indices and $\sum_{j\ {\rm odd}}j|b_j|A_j<3$. Here all orders are fixed independently of $X$.

### Combine before estimating the possible suppression

The surviving tuples are all principal or all outlier. All active orders are odd, so their common real factor after numerator summation is
$$
 B(x)=C(D)-1_{w\le D}\psi(x)x^{\beta-1}C_w(D),
$$
with the second term omitted if absent. Consequently
$$
 (\Pi_D F)(x)=B(x)\sum_j b_j H_j(\log_Y x)+O(C(D)/D+D^{-4}L^{O(1)}+D^3L/z)
                   +E,\qquad |E|<10^{-7}\eta C(D).
$$
Here inversion of the smooth real waves costs $O(C(D)/D)$ by C077's first-moment estimate: the densities are uniformly Lipschitz near one for fixed $j$, by scaling the shifted simplex by $(t-jt_0)_+$ for $j\ge5$; $t_0$ stays bounded below. The same proof gives $B(x)$ for $\Pi_D g$ with the same error bounds, using unit principal density. Now $B(x)\ge\eta C(D)$, and if the outlier occurs in the formula $\eta\gg D^{-1/2}/L$ by C077. If it does not occur, $B=C(D)$. Thus the power errors are negligible **relatively**. Also $B\gg\log L$ by C077 (5) for $w>L$ and the effective zero floor for $w\le L$.

Finally $\log_Y x\le1$ gives $H_1\ge1$. The above recurrence yields $\sum_{j\ {\rm odd},\,j\ge5}(j-3)A_j/2<.11635$ (sum through 13 using $\pi<3.141593$, then a geometric tail of ratio $<.004$). These estimates prove (50). The argument does not infer cancellation merely from positivity of these low frequencies.

**Mutual checks.** C2 checked the end-mark identity, rough product budget, signed and positive convolution limits, CRT overlap, variance and eight-tuple prices. C1 checked the phase signs, common real wave, conductor and zero bounds at the changed scales, simplex normalization and odd tail (below .116349). Both distinguish the gross favorable term or low frequencies from the required total.
