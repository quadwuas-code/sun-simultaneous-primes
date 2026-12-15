# C089: A higher oriented level and an actual mixed-sign calibration

**55/100 (+0).** In the medium square box the signed bill is now paid through the tag level $X^{.0902}$ and on every repeated prime-power tag, outside an absolute exceptional set. In the longer window the projected mass is calibrated on the actual rough population even with both outlier signs. The surviving terms can still cancel the required signal. These are separate statements, not a lower for genuine simultaneous primes.

## C1. Raise the oriented level above $.09$ and pay the corresponding signed prime tags

Use the medium square box, notation and FI inputs of [C086](pass-086.md) and [C088](pass-088.md). Estimate (39) holds with $X^{.03}$ replaced by $Y=X^{.0902}$, still for all moduli, arbitrary fixed divisor powers, and absolute errors **inside** the root sum. Moreover for every fixed $A_*>0$, outside $O_{A_*}(H L^{-A_*})$ roots, the actual signed bill of [C087 (37)](pass-087.md) satisfies
$$
 \sum_{p\le Y}\log p\,|V_s(p)|
   +\sum_{j\ge2,\ p\ {\rm prime}}\log p\,|V_s(p^j)|
     \ll_{A_*} H L^{-A_*}.                                                  \tag{41}
$$
Here and below $p$ is prime. This is a cancellation on whole progressions with the orientation $k\equiv-s^2$, not an upper on the sum of absolute individual terms. In particular it does not remove an offset's **other** prime tags.

### Combine the Poisson frequencies before the large sieve

Keep C088's proof of (39), changing the Vaughan cuts to $X^{.591},X^{.136}$, and now truncate the coordinate gcd at $h\le X^{.11}$. The latter tail costs $X^{.89+.0902+o(1)}$. In the linear estimate use the C086 variables $h,m,d',T$, with $m\mid h$, $d'\asymp T$, $T\ll X^{.727}$, and $U=\sqrt X/h$. To avoid a class-count loss do **not** split $s$ modulo $q$. For each $s=hS$ the target and comparator together prescribe weights $c_{S,b}$ on $K=k/h\equiv b\bmod q$, $0\le b<q$, with total zero and absolute sum $\le2$. This includes the row sign. As before $(h,q)=(d',q)=1$ on contributing terms.

Take $\epsilon_0=.0001$ and $R=Tq X^{\epsilon_0}/U$. For each $d'$ choose $\bar q=(1+j d')/q$ with $0\le j<q$. The nonzero Poisson frequencies $1\le|\ell|\le R$ have phase at root $u^2\equiv-1\bmod d'$
$$
 e\!\left(\frac{u\bar q}{d'}\,\ell S\right)
 e\!\left(-\frac{\ell b j}q\right)
 e\!\left(-\frac{\ell b}{q d'}\right)e\!\left(\frac{\ell b}{q d'}\right).
$$
Indeed the solution $K=b+q t$, $t\equiv(uS-b)\bar q\bmod d'$, supplies the last character from the shift by $b$. The last two factors cancel identically. The discarded tail is negligible by arbitrary fixed smoothness, and $R<1$ leaves just that tail.

Split $d'$ by $j$. Apart from prefactor $U/(qT)$, the smooth transform amplitudes on $x=d'/T\in[1,2]$ have uniformly $O_i(L)$ derivatives of every fixed order, by Schwartz decay at $\ell U/(qTx)$, including the possible $\log Q$ weight. Use a smooth extension in $x$ and Fourier inversion to separate these amplitudes from $d'$, paying $O(L)$ in integrable norms. For fixed Fourier variable and $j$ combine terms with the same integer index $\ell S$, treating the signs of $\ell$ separately. The factor $\sum_b c_{S,b}e(-\ell b j/q)$ is bounded by two. The resulting polynomial has length $\ll RU$ and squared coefficient norm $\ll RU X^{o(1)}$ after extracting the uniform Fourier majorant, since each index has at most divisor-many representations.

Use [FI's spacing before Lemma 2](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=4) on $u\bar q/d'$ as in C086. The large sieve costs $O(qT+RU)$ per $j$ in squared norm, and the total root count over **all** $j$ is $O(T X^{o(1)})$, including lifts. Cauchy gives the aggregate per $h,m,q$
$$
 \ll X^{o(1)}\frac{U}{qT}\sqrt{Tq(qT+RU)RU}
 \ll X^{\epsilon_0+o(1)}U\sqrt{qT}.
$$
Sum over $m\mid h$ and $h$ using $\sum_{h\le X^{.11}}U\tau(h)\ll\sqrt X L^2$, and over $q$ by $\sum_{q\le Y}\sqrt q\ll Y^{3/2}$. The final exponent is $.5+.727/2+1.5(.0902)+.0001=.9989<1$. This is the gain over treating each Fourier frequency separately.

### Bilinear adjustments for the new scales

In C088's bilinear notation $V=4A/B\gg X^{.091}L^{-O(1)}$, $B\gg X^{.068}L^{-O(1)}$, and now the dyadic squarefree modulus scale $R$ is at most $Y$ (unrelated to the Poisson truncation). Two bounds in the dispersion argument must change:

* On the diagonal count the admissible $Z$ for each unit $W$ first. There are at most $d$ classes modulo $d$ since $Z\bar W$ lies on the oriented parabola. Thus the diagonal summed over $d\sim R$ is $\ll A^2 B^2\sum_{d\sim R}1/d\ll A^2B^2$, smaller by a power than $A^3B/R$. This needs $R\ll V$ with a power margin, not $R^2\ll V$.
* At **large** lifted conductor $t>L^E$, $mt$ need no longer be below $A$. Use $S_{mt}\ll A^4/(mt)^2+A^2$ by counting lattice occupancy. The first term is unchanged. In C088's bound with $K=L^k$, the second costs at most
$$
 K A^2\sum_{d\sim R}\sum_{\substack{0<|c|\le V\\d\mid c}}
          \sum_{b\le K}\sum_{t\mid d}\frac{4^{\omega(t)}t^{3/2}}d
 \ll K^2 A^2 V R^{1/2} L^{O(1)},
$$
since $\int h_A\ll A^{-2}$. Relative to $A^3B/R$ this is $\ll L^{O(1)} R^{3/2}/B^2\ll L^{O(1)}X^{-.0007}$.

At small $t$ the largest modulus $KVL^E$ remains $\ll A/B$ times a fixed log power, enough for [FI Proposition 15](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=38). The exceptional-divisor and tail steps of C088 are unchanged: $d\ll A$, the sum over centered tests before any Fourier separation still costs only $\tau(P)+L^{O(1)}$, and the discarded powerful moduli are charged with $H/q+1\ll H/q$. This proves the higher-level (39).

### A matching projected estimate, not just the true prime marginal

Write $\mathcal P(Q)=(\widetilde\Pi g)(Q)$, $N=n(n+1)$, and $U_e=\sum_{e\mid P}W_2(k)\mathcal P(Q)$ for any $e$. Use C087 through $L^D$ for a sufficiently large fixed $D$ and for all repeated tags. For $L^D<p\le Y$, $p\nmid N$, the new (39) and Markov give actual $\Theta(Q)$ sums equal to $T_s/p$ up to total absolute error $O(HL^{-A_*-2})$ on the stated good rows: $N_s(p)^{-1}=p^{-1}+O(p^{-2})$ and $T_s\ll HL$. No actual $\Theta(Q)$ is lost to collisions. Deleting the proper powers $P$ costs $X^{o(1)}$ even after summing their prime tags.

We claim that over this same prime range, on **every** square row,
$$
 \sum_p\ \sum_{\substack{e\mid N\\ e\ \mathrm{squarefree}}}
       |U_{ep}-U_e/p|\ll H L^{-A_*-2}.
$$
For $e>Z=X^{10^{-8}}$, sum first over all $p\mid P$ at an offset, or use $\sum_{p\le Y}1/p\ll L$ on the comparator. The cost is $X^{o(1)}(H/Z+1)$ by [C084](pass-084.md). For smaller $e$ use [C083 (25)](pass-083.md)'s inversion with denominators $\le D'=Z^{261}$ and width $T_0/X$, $T_0=Z^{260}$. The pointwise error $O((D')^{-1}L^2)$ sums to $o(H L^{-A_*-2})$ by counting the offsets in each progression. Replace every wave and denominator term by its complete mean times the bump integral including the wave. Even a cost $O(ep(D')^2 T_0 L^{O(1)})$ per $e,p$ suffices by periodic summation and the C083 variation bound, since $Y^2 Z^2(D')^2 T_0\ll X^{.181}$.

For a primitive wave of conductor $j$ the denominator is $jr$ with $r$ squarefree, $(r,j)=1$, and arithmetic factor $(j/\phi(j))\bar\chi(Q)a_r(Q)$ as in [C082](pass-082.md). The two means cancel exactly if $p\nmid jr$. Otherwise both have the density $1/(ep)$ before their conditional averages. The absolute sum over $r$ of the conditional bounds is $\ll 2^{\omega(e)}L^{O(1)}$: at primes of $e$ use $|a_l(Q)|\le1$, elsewhere use the complete mean $\mathbb E|a_l(Q)|\ll1/l$ by the two-root bound, with $1/(p-1)$ at an imposed $p$ since $p\nmid N$. These are CRT averages; extending the allowed $r$ to all squarefree combinations through $D'$ only enlarges this upper. If $p\mid j$ sum $1/p$ over those large divisors of $j$ at cost $O(L^{1-D})$. If $p\mid r$ the last bound has an **additional** $O(1/p)$ from that forced local factor, so the total over $p$ is $O(L^{-D})$ times the same product bound. Sum over $e$ using $\sum_{e\mid N}\mu^2(e)2^{\omega(e)}/e\ll L^{O(1)}$ and over waves by the C083 budget. Choosing $D$ last proves the claim.

Finally $\sum_{e\mid N}\mu(e)U_e=T_s+O(HL^{-A_*-5})$ on the good rows by C084 (31)-(32) and the same large-$e$ bound. Restore $\log p\ll L$ in the preceding estimates. For $p\mid N$ the coprime sum is empty. This proves (41). The remaining signed obligation on the selected ordinary square rows is now entirely on **distinct prime tags $p>X^{.0902}$**, with the same $.998\sum_E M(n)$ target and the same warning about exceptional sets.

## C2. Calibrate the actual signed population even when both signs occur

Use the longer [C088](pass-088.md) definitions. At $\theta=.52501$, **outside** $O(X^{1-.000025})$ starts,
$$
 .9995 < \frac{\sum_{k\in\mathcal C_z^*}\Theta(P) W(Q)}
                 {\overline B\,hG_z(n)} < 1.0005.                            \tag{42}
$$
On each **fixed** squarefree kernel the exclusions here cost $O_m(H X^{-.000025})$ rows. This step does not discard any whole kernels. On intersecting the surviving rows with C088's extra test, the actual offsets of $\mathcal S$ with $5\le\Omega(Q)\le28$ alone contribute **more than $.9528$** in the same units. Every such offset is composite and its exterior is exactly the negative of that contribution. The legal-mean comparison now holds on these rows even in the mixed-sign case; the exclusion can still contain all marked failures.

### Charge the AP errors in one norm

Set $D=X^{.0000097}$ and $T=X^{.51}$. On each unit class $u\bmod d$, $d\le D$, approximate $\sum_{k:P\equiv u\bmod d}\Theta(P)$ on $2M<k\le2.1M$ by
$$
 \frac1{\varphi(d)}\int_{2M}^{2.1M}
 \left(1-\sum_{\chi\bmod d}\overline\chi(u)\sum_{\rho}^{*}(n+v)^{\rho-1}\right)\,dv,
$$
using the primitive zeros at $|\Im \rho|\le T$, $1-\Re\rho<.00016$. Write $\mathcal R(n)$ for the Euclidean norm of all class errors divided by $h$. Then
$$
 \sum_{X<n\le2X}\mathcal R(n)^2\ll X^{1-.0000448+.0000097}L^{O(1)}.
$$
Indeed difference the [Thorner-Zaman explicit formula before (4.2)](https://arxiv.org/pdf/2108.10878#page=9) as in [C067](pass-067.md), using modulus 2 for modulus 1. The per-class remainder $O(\sqrt X L^2)$ including powers costs $O((D\sqrt X L^2/h)^2)$ per start, negligible here. For each character the omitted integral, divided by $h$, has square sum $\ll X^{1-.0000448}L^{O(1)}$ by [C074 (23),(25)](pass-074.md) and Cauchy in $v$; the proof works uniformly here since $n+v\asymp X$ and the height is unchanged. **Sum over the classes**: orthogonality gives the character average of these squares, not their sum. Thus we pay $D$ once, with no prefix grid.

The rows with $\mathcal R(n)>X^{-.000005}$ cost $O(X^{1-.000025})$ by Markov (the exponent before logs is $1-.0000251$). To restrict the allowance to a fixed kernel, keep the class $u$ fixed in **prime** coordinates. A shift by at most $r=h X^{-.000015}$ changes each prime sum by $O((r+1)L)$, and each retained integral by $O(r L^8)$ by shifting endpoints at fixed conductor and using (23). Thus the norm changes by $o(X^{-.000005})$ on that neighborhood, since $D X^{-.000015}=X^{-.0000053}$. Each excluded kernel start gives $\gg r$ neighbors at half threshold, with overlap $O(1+r/H)$ by the square spacing. Here $r\gg H$, proving the claim.

### Saturate at the conductor before sieving

Use $b(k)=B(k)/\overline B$ from C088, imposing $(Q,w)=1$ exactly. In [C085](pass-085.md)'s quadratic upper and telescoped lower omit **all** primes of $w$. Multiply each polynomial by $b(k)1_{(Q,w)=1}$ on $P$-units. This is nonnegative as a multiplier, so it preserves the bracket (no signed linear minorant is needed). The product of the modulus of each term and $w$ is at most
$$
 z^{21.3}w\le X^{21.3/2200000+10^{-8}}<D.
$$
Each squarefree tag $d$ away from $w$ has at most $2^{\omega(d)}w$ classes, all units for $P$. As $dw$ determines $d$, the squared coefficient sum in the AP error is at most $D L^{O(1)}$, including the bounded weights and the block corrections. On good rows the aggregate error is therefore $\ll hD^{1/2}X^{-.000005}L^{O(1)}=o(hG_z(n))$.

For either weighted polynomial $V$ denote its uniform $P$-unit mean twisted by $\bar\chi(P)$ by $c_\chi$. As in [C079](pass-079.md) include all primitive characters in the list: those not induced on a given modulus give zero for its term by unit lifts. The retained expression divided by $h$ is
$$
 c_1-\frac1h\int_{2M}^{2.1M}\sum_{\chi,\rho}^{*}c_\chi(n+v)^{\rho-1}\,dv .
$$
The constant coefficient differs from $G_z(n)$ by at most $.000043\,G_z(n)$ by C085's block estimates (omissions only reduce the block mass bounds), because the mean on $w$ is exactly $\prod_{p\mid w}(1-f_p)$ under the $P$-unit measure. For small primitive conductors $\le L^{100}$ we have $|c_\chi|\ll G_z(n)$ by the same upper and absolute gap. Their weighted zero mass is $o(1)$: use [C068](pass-068.md)'s linear small-conductor argument with (23), and [C084](pass-084.md)'s ineffective real-zero gap for the possible remaining conductor, with fixed log exponent 100. This includes zeta zeros.

For larger conductor $j$ split $j=j_1j_2$ according to primes on and off $w$. On $w$, either $b=1$ on the legal set, or $b$ is a combination of $1,\psi(Q)$ with coefficients of modulus at most two. Thus C067's legal character estimate bounds this factor by $O(j_1^{-1/3})$. Off $w$ a prime power of exponent above one kills the average by unit lifts. Every prime of $j_2$ must occur in a mark, costing $f_p$ there. Dropping the degree restriction gives a bound
$$
 |c_\chi|\ll j_1^{-1/3} L\prod_{p\mid j_2}f_p\prod_{p\le z}(1+f_p)
 \ll j^{-1/3}L^3,
$$
allowing a factor $L$ for the number of corrections; any unsupported prime gives zero. With the $O(L^8)$ budget in (23) the total is $o(G_z(n))$. No comparison with a power-small absolute center was made: suppression was absorbed into $b$ **before** the errors.

The bracket now gives the $b$-weighted $\Theta(P)$ sum relative to $hG_z(n)$ within $.000044$ of one eventually. [C081](pass-081.md)'s repeated-factor and collision removal costs $o(hG_z(n))$ since $b\le4$. The uniform $.0004$ relative comparison between $W$ and $B$ proves (42). For the final claim remove the C088 weighted tails $.01090$ and $.03370$, and the central union at most $.00201$ by its $.0005U$ count, $b\le4$ and $\log P/L=1+o(1)$. The difference exceeds $.9528$; equivalently the actual 5-to-28-factor composites alone have over $95\%$ of the uncut projected mass on these starts. This is a real cancellation of a projection by the exterior, **not** a claim that the genuine prime values outside these factor counts are absent.

**Mutual checks.** C2 verified the CRT phase cancellation, combined-frequency bound, diagonal and lifted-modulus costs, and signed projection comparison. C1 verified the character-orthogonality norm, thickening, saturation and conductor costs, the mixed-sign estimate and the disjoint tail charges. Both keep the nonuniform and ineffective exclusions attached to their stated populations.
