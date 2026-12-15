# C083: A signed middle bound on sparse square families and real losses on longer rows

**55/100 (+0).** The first test uses actual linear primes and a modified rational taper on the **raw medium** deposit. It locates almost the entire required cancellation beyond that taper if a row has no hit. The second identifies real composite losses in a **different**, longer window. Neither is an upper bound on the remaining adverse exterior or a proof of Sun. As before, prime starts succeed at $k=0$; $F_s^0$ includes that test.

## C1. Keep exceptional-conductor multiples together before subtraction

Take $X<n=ms^2\le2X$ with $m$ fixed squarefree, $H=\lfloor\sqrt X\rfloor$, $L=\log X$, $Z=X^{10^{-8}}$. Use the medium case of [C080](pass-080.md), $\tau=0$, its smooth cutoff $v$, raw deposit $R_n$ of $W_2(k)\Theta(P)$ at $Q$, model $M(n)=\langle R_n,V B_Z\rangle$, $g=v(\cdot/X)\Theta$ and $h_s=v(\cdot/X)(\Theta-V B_Z)$. Choose
$$
 T=Z^{260},\quad U=Z^{50},\quad D'=TZ,\quad F=(D')^6 .
$$
Use the [C077](pass-077.md) common quadratic list with conductor and height $\le F$ and $a_\rho=1-\Re\rho<.00016$. Single out the possible simple real quadratic zero $\beta$ with $a_\rho<1/(50\log F)$, character $\psi$, conductor $w$, and set $\eta=1-X^{\beta-1}$; absent it, set $\eta=1$ and omit its terms. Put $w_0=w$ if present with $w\le Z$, and $w_0=1$ otherwise.

Use C077's smooth taper at width $T/X$ **once at each** reduced numerator of denominators
$$
 \{q\le T\}\ \cup\
 \{a r:a\mid w_0,\ (r,w_0)=1,\ r\le T\}.                                   \tag{25}
$$
Call the multiplier $\widetilde\Pi$. The supports are disjoint and all denominators are $\le D'$. We do not assert the same estimate for a truncation that drops the added multiples of $w_0$.

**Claim.** Outside $O_m(H/Z)$ rows of this kernel, with an asymptotic, not numerical, threshold,
$$
 \boxed{\quad |\langle R_n,\widetilde\Pi h_s\rangle|\le .001 M(n),\qquad
          M(n)\gg_m H Z^{-1/2}/L .\quad}                                    \tag{26}
$$
On any selected subset of these rows the absolute errors can be added. In particular, if $E\subseteq F_s^0$ consists of **actual zero-hit medium rows** and $N=|E|\gg H/Z$ with sufficiently large implied constant, at least half survive the exclusions. On the surviving set $E'$,
$$
 -\langle R_{E'},(1-\widetilde\Pi)h_s\rangle
       \ge .999\sum_{n\in E'}M(n).
$$
This also holds on a single surviving zero-hit row. It is a **necessary** exterior loss, not its exclusion. The power allowance in (26) can still contain all the marked rows.

### Renew the costs and match the arithmetic cutoff

Write $\nu=\log F/L=.00001566$. The C077 repulsion bounds apply at this scale: $99\nu<.002$, $1/(100\nu)>638$, $704\nu<.012$, $1/(44\nu)>1450$. Thus $10^{90}\exp(-1/(100\nu))$ in the case $\eta\ge1/2$, or $10^{90}(704\nu\eta)^{1/(44\nu)}$ otherwise, is less than $10^{-8}\eta$. These bound all the remaining quadratic mass $\sum' X^{-a_\rho}$ by [C068](pass-068.md), [C074](pass-074.md). The enlarged list is a **bound**, not an instruction to insert unrepresented conductors. In particular $B_Z$'s other waves obey it too; when $w_0>1$ this same outlier occurs in $B_Z$ and the [C078](pass-078.md) completion contains its exact unit factor.

Repeat [C082](pass-082.md)'s linear AP test up to $D'$ with threshold exponent $.000006$, mesh exponent $.000012$, linear height $X^{.51}$. The whole-shell cost is
$\ll X^{1-.0000448+.000024+.00000522}L^{O(1)}\ll X^{1-.000015}$.
Thicken at $HX^{-.000007}$ to lose $O(X^{.499992})$ rows on this kernel. We may also exclude the C081 AP failures, ensuring C079 applies to the original model. For the actual prime projection, use explicit-formula height $F$; as in C082 the pointwise inversion error is $O((D')^{-1}L^2)$ since the width is at most $D'/X$. Linear AP insertion costs $\ll H X^{-.000006}(D')^{2+o(1)}=o(HZ^{-3})$ even with the full variation cost $T$.

For a linear and quadratic wave with primitive conductors $j,d$ let $D=[j,d]$. In (22) of C082 replace the cutoff and product as follows. Write $b_\parallel$ for the part of an integer $b$ supported on primes of $w_0$ and $b_\perp=b/b_\parallel$.

* If $d_\parallel\nmid w_0$, there are no added denominators supporting that conductor, so use (22) unchanged.
* Otherwise use $D^+=[D,w_0]$ in the product and the coprimality condition in (22), with upper limit $T/D_\perp$ for the remaining sum. Indeed each admissible denominator after primitive inversion is $d r$ with $r$ squarefree and $(r,d)=1$. At primes of $w_0$ not dividing $d$ the two choices of $r$-exponent now sum to $1+a_p(Q)=p1_{p\nmid Q}/(p-1)$. At primes of $w_0$ dividing $d$ the conductor already supplies exactly that factor times the character. Outside $w_0$ the original forced-prime argument applies. A linear exponent above the available one still gives zero on unit lifts, also for the legal average. This proves the formula with the **same** legal character average as before.

In either formula the absolute arithmetic cost apart from that average is $\ll L^{O(1)}$. For $D>U$, C082 (23), with $D\le (D')^2<X^{.000006}$, gives $O_m(H^2 L^C U^{-1/8})$ summed absolute errors, including the same estimate for any extension to a full legal-average coefficient times $\mathfrak S(n)$. The harmless enlargement of the range of (23) follows from its proof: $D\ll H$ still holds. At threshold $HZ^{-3}$ this loses $O_m(H/Z^3)$ rows. Use one common majorant over all the actual and extended lists, each within C074's budget. For $D\le U$ both cutoffs are $\ge T/U$; [C081](pass-081.md) (19) gives $\mathfrak S(n)$ times the exact legal average to every inverse log power. This is **not** a power error. In the suppressed case it must be applied after the following matching.

### The signed low waves

Let $b_n=\mathcal E_n[\psi(Q)]$ when $w_0>1$, otherwise $b_n=0$. Set
$$
 B(n)= I_2^{-1}\int W_2(t)\left(1-b_n(n+t^2)^{\beta-1}\right)dt ,
$$
with the correction absent when $b_n=0$. When $w_0>1$ and $b_n=1$, $\eta\le B(n)\le(1+\log(4.5)/L)\eta$, $\eta\gg Z^{-1/2}/L$ by C068. Otherwise $B(n)\ge1/2$ by C067's legal sign bound.

If $w>Z$ we must price the possible **extra** real wave rather than omit it. At $w>U$ its whole contribution, if present, is already in the large-$D$ cost. For $Z<w\le U$ put $u$ equal to the product of the odd primes of $w$ not dividing $n$. The mean of the sign on legal offsets is $O(u^{-1/2})$ by CRT: each such prime has complete sign sum $-1$ before deleting at most one linear nonunit and normalizing by at least $p-3$ legal offsets, using a trivial bound at small primes. Thus $|\mathcal E_n\psi(Q)|<10^{-6}$ unless $u$ is bounded by an absolute constant. In this latter case the odd squarefree part of $w$ divided by $u$ divides $n$. For fixed $m$ each of the boundedly many choices costs $O_m(H/w+1)$ rows, hence $O_m(H/Z)$ overall. The linear twists of this real sign cost $o(1)$ in normalized mass by C067's uniform $j^{-1/3}$ estimate, C074's joint budget and C068's small-conductor argument. This uses (19) to arbitrary log accuracy and extends to all linear waves by the preceding large-$D$ estimate.

When $w_0>1$ and $b_n=1$, **combine the constant and exceptional wave first**. For each $j$ the formulas at $d=1,w_0$ have identical product, cutoff, coprimality and legal averages, since $\psi(Q)=1$ on the legal set. Equivalently their arithmetic functions before AP coincide on all $P$-unit offsets: the saturated unit factor kills nonunits for $Q$ and we only need $P$-units. Thus for $[j,w_0]\le U$ the signed integral contains the factor $1-(n+t^2)^{\beta-1}$ of size $O(\eta)$, up to smoothing error $O(T^{-1})$ from C077. For $[j,w_0]>U$ charge **both** by (23) with $[j,w_0]$ since the coefficients coincide. This justifies the arbitrary-log replacement *relative to* $\eta$; no subtraction of independent log errors against a power-small floor is used. Linear twists of the constant and the real wave are $o(B(n))$ after normalization, by the same C067 argument (in the matched case with the common small factor). Without suppression use separate log errors.

For all other quadratic waves with $d\le U$, apply the full legal contraction of [C067](pass-067.md) to the smoothed amplitude $X^{a_\rho}U_{\rho,T}(n+t^2)$ times the residue character, divided by 3. It has sup norm at most one by C077's choice $\|\widehat\omega\|_1\le3$ and variation $O(T)$. In that proof the reverse AP classes have modulus $\le U X^{o(1)}<D'$ and their total error after normalization is $\ll H X^{-.000006}UTX^{o(1)}=o(H)$. The small-prime cutoff $L^{100}$, retained unit probability $\gg L^{-O(1)}$ (in fact $\gg L^{-2}$), and positive Bonferroni comparison are unchanged. Extend the linear list as above. These waves therefore cost at most $(3+o(1))10^{-8}\eta I_2\mathfrak S(n)$ plus the stated large-$D$ cost; their arithmetic replacement errors contain the same mass factor. Higher conductors are already covered. We obtain
$$
 \langle R_n,\widetilde\Pi g\rangle
     = I_2\mathfrak S(n) B(n)(1+\epsilon_1),\qquad |\epsilon_1|\le .00002
$$
eventually, using $HZ^{-3}=o(HB(n))$.

### Compare to the precise C080 model

By [C079](pass-079.md) the corresponding formula for $M(n)$ has $\mathcal J(n)$ in place of $\mathfrak S(n)$ and relative error at most $.0001$ eventually. Indeed the constant and real wave each cost at most $(4+5+o(1))10^{-6}$ in coefficient and linear-wave errors in units of $I_2\mathcal J$, and $B(n)\ge1/2$ unless suppressed. Under suppression use their single grouped transfer with the same $O(\eta)$ factor. The remaining mass is bounded by $1.01\cdot10^{-8}\eta$ by the positive majorant.

Here $\mathcal J(n)/\mathfrak S(n)=1+o_m(1)$ uniformly. In C081's product the tail correction costs $O(1/Z+\sum_{p\mid 2n(n+1),\,p>Z}1/p)=o(1)$, and the fixed-character Euler product converges at 1. For the latter, the C067 explicit formula for $\chi_m$ up to height $\exp(\sqrt{\log y})$ and C068's fixed-conductor zero-free estimates give $\sum_{p\le y}\chi_m(p)\log p\ll_{m,A} y(\log y)^{-A}$ for each $A$: sum $1/|\rho|$ by unit-height counts, using a fixed gap from 1 at bounded heights and $\gg_m(\log y)^{-3/8}$ at larger ones. Partial summation and the limit from the right suffice.

Finally $\widetilde\Pi(v V B_Z)$, with $v=v(\cdot/X)$, differs from $v V B_Z$ by $O(Z^{-10})$ uniformly. Use C080's finite-difference estimate with all centers of denominator $\le Z^{230}$ included, at most $Z^{459}$ modes per wave, $30$ differences and $T/Z=Z^{259}$; extra disjoint taper centers cannot increase the discarded multiplier above one. Pair with the raw deposit of mass $O(HL)$. This proves (26). Since the original inner arcs in C080 cost $O(HZ^{-5}L^{O(1)})$ per row, even the remaining tapered middle costs at most $.002M(n)$ in absolute value.

**Sensitivity.** Removing one genuine hit at fixed deposit changes the signed middle by $O(\|R_n\|_1 L (D')^2 T/X)$ at most, by arc measure, but the full pairing by the entire weight of that hit. This estimate is not a certificate of primality on any row. It isolates rather than controls the exterior.

## C2. A large part of the longer-window signed loss is real, even without assuming failure

Keep [C081](pass-081.md)'s $\mathcal C^*$ on either longer window, **before** any other cuts. Let $Y_0=X^{.008}$ and
$$
 J(k)=\#\{q\text{ prime}: z<q\le Y_0,\ q\mid Q\}.
$$
Outside boundedly many squarefree kernels per shell, for every sufficiently large start in the remaining kernels the following are simultaneous **upper fractions of these candidates**, not of all offsets:
$$
 \begin{array}{c|cccc}
 j&0&1&2&3\\\hline
 \#\{k\in\mathcal C^*:J(k)\le j\}/\#\mathcal C^*
   &<.0011&<.016&<.115&<.56 .
 \end{array}
$$
The same holds eventually for each fixed kernel and on the [C080 handoff](handoff-080.md)'s hypothetical aligned **nonmatching** branch. In particular more than $98.4\%$ have at least two such small prime factors, hence at least **three** factors in all, since $Y_0^2<Q$. A prime or semiprime has $J\le1$. This is a warning about the candidate metric, not a lower bound for the exceptional fraction. We use neither a synthetic erasure nor the spectral comparison of C082 for this test.

**Proof with a rowwise test.** Write $h=M/10$, $f_q=g_n(q)$ for the probability $q\mid Q$ given $P$ a unit. Let $J_0$ count independent Bernoulli successes with probabilities $f_q$ in the same band. We first show on **every** row
$$
 \#\{k\in\mathcal C^*:J(k)\le j\}/\#\mathcal C^*
 \ \le\ 850\Pr(J_0\le j)+o(1),\qquad 0\le j\le3 .
$$
Indeed C080 (16)–(17), with its explicit $\lambda_y\ge .01/L$ and gap $\le2\cdot10^{-27}G_z(n)/L$, and C081's square and collision cost give $\#\mathcal C^*\ge .0099 hG_z(n)/L$.

For the upper, fix a set $A$ of at most $j$ primes in the band and force the events $e_q=1_{q\mid Q,\ q\nmid P}$ for $q\in A$. Use [C082](pass-082.md)'s nonnegative block uppers through $Y_0$:
* $U_Q$ for $e_q$ at all other primes $\le Y_0$, with truncations $6+2i$;
* $U_P$ for $q\mid P$ at every prime $\le Y_0$, with truncations $4+2i$.

Use a further Selberg square on $P$ with radius $D=X^{.13}$, supported on squarefree divisors composed of primes $Y_0<q\le D$. With probabilities $1/q$, the [B004 diagonalization](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/42c8839300bf87f6a8465a6aedf7de27d73a4eee/research/pointwise-sieve/pass-004.md) gives coefficients bounded by $2^{\omega(d)}$, leading coefficient one and complete mean $1/G$ where
$$
 G=\sum_{\substack{d\le D\\P^-(d)>Y_0}}\mu^2(d)/\phi(d)
 \ \ge\ (\log D+O(1))\prod_{q\le Y_0}(1-1/q).
$$
Include $d=1$. For the inequality split the unrestricted sum of C077 into small and large prime parts and extend the small part without a size limit. All three upper factors are one for the desired primes with exact marker set $A$ and nonnegative elsewhere. After summing over $A$, replacing each interval sum by $h$ times its complete mean costs only
$$
 \ll D^2 Y_0^{12+16+3} X^{o(1)}=X^{.508+o(1)}.
$$
Indeed the two block expansions have the indicated support bounds, forced primes cost at most $Y_0^3$ choices, and each joint test cuts out $X^{o(1)}$ residue classes on its modulus by CRT and the two-root bound.

The Selberg square is independent of the rest in the complete mean. For the small primes first condition on **all** $e_q$. As in C080 the divisibility events for $P$ are independent with probabilities zero or $1/(q-b_q)$, $b_q=(q-1)f_q\le2$, at most $1/2$. Thus the conditional mean of $U_P$ is at most $1.01$ times the true conditional survival. On averaging the remaining nonnegative weight with this exact survival inserted, the $e_q$ are now independent with probabilities $f_q$. The mean of $U_Q$ in that space is also at most $1.01$ times exact survival off $A$. For the constants, the sums of event probabilities in each **fixed** block have limsups at most $\log2$ and $2\log2$ by Mertens. Their survival probabilities have liminfs at least $1/2$ and $1/4$ since the largest event tends to zero there. The limsup sums of relative Bonferroni errors are therefore at most
$$
 \sum_{i\ge0}\frac{2(.7)^{5+2i}}{(5+2i)!}<.003,\qquad
 \sum_{i\ge0}\frac{4(1.4)^{7+2i}}{(7+2i)!}<.009 .
$$
The bound by a constant on each block sum and individual probabilities $\le1/2$ give a uniform summable factorial majorant also for the final small blocks. Exponentiating proves both claims. The total upper is consequently
$$
 \le (1.01)^2 h\, G_z(n)\Pr(J_0\le j)\,
          \prod_{q\le Y_0}(1-1/q)/G +O(X^{.508+o(1)}).
$$
Dividing by the lower proves the rowwise test. No assumption about the distribution of actual primes inside a selected root class was used.

**Kernel coverage.** It suffices that $\sum_{z<q\le Y_0} f_q\ge13.59$. Indeed $\sum f_q^2=o(1)$ on this band, and expansion by the exact set of successes gives
$$
 \Pr(J_0\le j)=e^{-\lambda}\sum_{i=0}^j\lambda^i/i!+o(1),\qquad
 \lambda=\sum_{z<q\le Y_0}f_q.
$$
The expression decreases in $\lambda$. At $13.59$ the four upper bounds after multiplication by 850 are below $.00107,.01554,.11389,.5595$. For $n=ms^2$, the ordinary value of $\lambda$ is $\log(.008/\delta)$ plus the prime harmonic sum of $\chi_m$ over this band, up to $o(1)$ by C081's root counts: primes dividing $2n(n+1)$ cost $O(L/z)$. Since $\delta\le10^{-8}$ and $\log(800000)>13.592$, [B038](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/42c8839300bf87f6a8465a6aedf7de27d73a4eee/research/pointwise-sieve/pass-038.md)'s fixed-band test at tolerance $.001$ suffices outside boundedly many kernels. The fixed-character prime theorem gives the test eventually for fixed $m$. The hypothetical nonmatching case uses [B080](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/42c8839300bf87f6a8465a6aedf7de27d73a4eee/research/pointwise-sieve/pass-080.md)'s zero-repulsion argument for its (A). This neither assumes such a zero in the ordinary result nor makes a bounded list of kernels a bounded list of inputs.

**A debit on true primes.** With $R^*,g,\Pi_z$ from C081 let $R_{\ge2}$ keep only $J(k)\ge2$. On covered rows, whenever C079's outlier term is absent at $z$ or has a common sign throughout $\mathcal C^*$,
$$
 -\langle R_{\ge2},(1-\Pi_z)g\rangle
   =\langle R_{\ge2},\Pi_zg\rangle
   >.983\,\langle R^*,\Pi_zg\rangle .
$$
The equality is exact because all these outputs are composite. For the fraction, C079's formula gives a maximum-to-minimum ratio $<1.002$ for $\Theta(P)(\Pi_zg)(Q)$ here. Indeed the center $C(z)-\psi(Q)Q^{\beta-1} C_w(z)$ is at least $\eta C(z)$, varying by $O(\eta C(z)/L)$ at fixed sign since $u e^{-u}\le1-e^{-u}$ at $u=(1-\beta)\log(M^2)$. With the term absent use $C(z)$. The wave errors are at most $.0003\eta C(z)+o(1)$, the centers are bounded below by C077, and $\Theta(P)$ has ratio $1+o(1)$. Thus the removed fraction on $J\le1$ is $<1.002(.016)<.017$. This comparison includes the hypothetical aligned nonmatching sign, but is **not** asserted for mixed signs. The true signed mass on the tiny remainder still has to win; a small share of candidates can contain every actual prime pair.

**Mutual checks.** C2 checked the saturated denominator list, weighted wave estimates and suppression before subtraction. C1 checked the two small-prime filters, Selberg mean and size cutoff, numerical candidate fractions and common-sign restriction. The tests have distinct windows and cannot be combined into a prime lower.
