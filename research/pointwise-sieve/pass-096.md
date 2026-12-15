# B096: Price the raw debit and synchronize the conditional split classes

**45/100 (+0).** B1 pins down the actual rough debit on every ordinary high-half cell at log scales, but the requested lower bound still needs many prime pairs. B2 resolves the 095 simultaneous contamination test in its separate square-root box under the hypothetical Page zero. Neither result excludes a single arbitrary failure.

## B1. Trap the actual unsigned debit on both sides of the proposed threshold

In every log-power cell of [B095](pass-095.md), take its **unchanged** $F_0,\kappa_c,R_0,G_c$. Put $s_c=M_c/P$ and $Z_c=s_c L V_D$, retaining this input's suppression and B025 cutoff throughout. Choose the projection powers sufficiently small. For every sufficiently large input, without exceptions, I get
$$
 .06085<\frac{\kappa_c\,\mathcal L_c[R_0]}{Z_c}<.06153.                 \tag{1}
$$
This is the unsigned part of the **raw** sum on the genuine linear primes, not its projected surrogate. In particular
$$
 -.06153-.08370/s_c
   <\mathcal L_c[G_c]/Z_c,\qquad
 \mathcal L_c[G_c]/Z_c<-.06085\quad\text{on a failure}.                 \tag{2}
$$
The first bound is unconditional but does **not** reach $-.059$. In fact reaching the council threshold on a given cell requires $\mathcal L_c[\Theta(m)]>.00185 Z_c$, hence $Y^{1-o(1)}$ simultaneous prime pairs in that cell, not just one. The sufficient signed test $\mathcal L_c[F_0]\ge .00253 Z_c$ and the necessary one $\mathcal L_c[F_0]>.00185 Z_c$ now differ by $<.0007 Z_c$. Here $\Theta(m)$ is $\log m$ on actual quadratic primes and zero otherwise. The assertion about the number follows from $s_c\ge Y^{-o(1)}$, $V_D\gg L^{-2}$ and individual exterior-weighted terms $\le Y^{-1+o(1)}$.

**Two-sided calibration.** At $u=1250/29$ both parity sums of $H_j(u)$ over $1\le j\le43$ lie in $(12.095,12.106)$. With $a_j=5\Im((i/5)^j)-(1-(-1)^j)/1250$, one has
$$
                  .73925<\sum_j a_j H_j(u)<.73945 .
$$
To reproduce use the two integer arrays of [B089](pass-089.md), grid $N=1250$, $K=53880$, $Q_*=10^{20}$, through order 43; use the lower at $K-1$ and the upper at $K$. Both lower parity sums after scaling are in $(12.09573,12.09574)$ and both uppers in $(12.10519,12.10520)$. For the last sum only $a_1$ is positive, $a_1=.9984$, $a_3=-.0416$, $a_5=0$, and the higher odd terms are negative. Thus use the upper array for its lower and conversely; the endpoints are in $(.73928,.73929)$ and $(.73940,.73941)$.

By [B093](pass-093.md) the odd shape estimates have arbitrarily small fixed errors **relative to $M_c$**. For the denominator bracket *both* parity sums above and below before averaging, so the two opposite quadratic corrections cancel in each bracket and the remaining linear real factor averages to $1+o(1)$ as in B095. Thus
$$
 .03052 <\kappa_c/s_c <.03058,
$$
using $.73925/(2\cdot12.106)>.03053$ and $.73945/(2\cdot12.095)<.03057$, with margin for the errors.

**Two-sided rough mass.** In the normalization of B095,
$$
                 1.994<\mathcal L_c[R_0]/(L V_D)<2.012 .
$$
The lower retains $2\cdot.99717$ before losses in B095's argument. For the upper use the Selberg square at radius $n^{.499/2}$ with probabilities $f_\ell$ through $Y^{.0464}$. The radius in log-cutoff units is $\ge .499/(2\cdot .0464)>645/120$. The two-copy tail certificate of [B025](pass-025.md) with the full allowance gives $Q[645]=443275673570$ on scale $10^{14}$, so the normalizer times $\prod_{\ell\le Y^{.0464}}(1-f_\ell)$ exceeds $.9954$ eventually. The sieve errors use exactly B095's weighted BV estimate: square expansion gives divisor-bounded multiplicity, the largest odd test is $\le n^{.499}$ before adjoining the dyadic class. The ratio of this survival product to $V_D$ is at most $((1.3/28)/.0464)^2+o(1)$ by [B001](pass-001.md). Thus the limsup is at most $2((1.3/28)/.0464)^2/.9954<2.012$.

Multiplication proves (1), then $-.0416 R_0\le F_0\le .9984\Theta$ gives (2) and the stated necessary and sufficient tests. Even removing **all** negative composite terms from $F_0$ cannot close the gap between $-.06085$ and $-.059$ without a genuine positive prime term. Conversely the slightly looser raw threshold $-.06085$ would already exclude a failed high half in one cell; no such lower or signed moment is proved here.

## B2. One exceptional set for every split-linear class, conditionally

Assume [B095](pass-095.md)'s **hypothetical** real zero with $w\le\exp(L^{.30})$, $\Delta=1-Y^{2(\beta-1)}\le L^{-4}$, $L=\log Y$. Keep $1.41Y<n\le1.49Y$, $K=\sqrt Y$, $J=(K,1.1K]$, $H=.1K$, $z=\exp(L^{.64})$, and $V,X_n$ there. Set $a=n\bmod w$, $p=n+k$, $Q=n+k^2$. Simultaneously for **all** $b\bmod w$ with $( (a+b)(a+b^2),w)=1$ and $\chi(a+b)=1$, outside one set of $O(Y\exp(-c L^{.31}))$ starts,
$$
 C_{n,b}=(1+o(1))\frac{HwX_n}{\varphi(w)^2L^2}\,
                  \frac{\Delta}{2}(1-\chi(a+b^2)Y^{\beta-1}).                \tag{B}
$$
Here $C_{n,b}$ counts genuine prime pairs at the same $k\in J$, $k\equiv b\bmod w$. The exceptional bound is even $o(Y/w)$ before restricting to any one $a$. This answers the [095 handoff](handoff-095.md)'s conditional test, not the all-start conjecture or the high-half test.

In fact the handoff's actual contamination satisfies
$$
 E_{n,b}=\sum_{\substack{k\in J,\ k\equiv b\bmod w\\
       P^-(pQ)\ge z,\ p\ {\rm composite}}}\lambda_\chi(p)/2
       \ll L^{-.66} U_n,\qquad
 U_n=\frac{H\Delta}{2\varphi(w)L} V X_n,                              \tag{C}
$$
on that common set of good starts. Here $\lambda_\chi=1*\chi$. By [B056](pass-056.md) and [B001](pass-001.md), $\Delta^{-1}\le\exp(O(L^{.30}))$ and $VX_n\gg(\log z)^{-2}$, so $U_n\ge H\exp(-O(L^{.30}))$. A union of B095's final Markov bounds would not do this.

### A sliding discrepancy inequality

For a list of progressions $p\equiv c_j\bmod l_j$, $l_j\le R$, with fixed coefficients of modulus at most one and at most $D$ entries per modulus, subtract from each count on $n+J$ its mean $|J\cap\mathbb Z|/l_j$. The sum of the resulting weighted discrepancies has squared norm over $Y<n\le2Y$ bounded by
$$
            \ll (Y+R^2)\,H D^2 L^{O(1)}                              \tag{D}
$$
for $R\le Y$, also for the maximum over prefixes in any fixed order. Indeed at frequency $a'/r$ in lowest terms, $0<a'<r$, only $r\mid l_j$ contributes. The absolute grouped coefficient is
$$
 \ll \sum_{r\mid l_j} l_j^{-1}\min(H,r/\min(a',r-a'))
 \ll D L\min(H/r,1/\min(a',r-a')) .
$$
Sum its square over numerators at fixed $r$ to get $\ll (DL)^2\min(1,H/r)$; sum over $r$ and apply the dual of [Montgomery–Vaughan, Theorem 1](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1), spacing at least $R^{-2}$. Binary prefix decomposition costs only log powers for our polynomial-size lists: at each depth the sum of squared absolute coefficient bounds of disjoint blocks is at most the square of the full absolute grouping. This proves (D) and permits additional multipliers of uniformly bounded variation in the list order, even varying with $n$, by partial summation. Replacing the integer length by $H$ in the means costs $O(DL)$.

### Small and intermediate split marks

Rough nonsquarefree $p$ cost $\ll YHL/z$ in total over all starts, even ignoring progressions: use $\tau(q^2j)\le3\tau(j)$ for each prime $q\ge z$ and count a given $p$ at most $O(H)$ times. This is negligible in (C) outside $O(Y\exp(-cL^{.64}))$ starts. Positive squarefree terms have only split prime factors. Put $\sigma=L^{-.66}$ and $T=Y^{1/2-\sigma}$. For each split prime $z\le q\le T$ dividing $p$ charge $\lambda_\chi(p/q)$, dropping all other roughness conditions. This overcounts the desired weight when at least one such mark occurs.

Use [B094](pass-094.md)'s smooth switch at $M=p/q$, $X=Y/q$, since $\chi(M)=1$. Each divisor $d\ll\sqrt{Y/q}$ prime to $w$ gives one class $p\equiv a+b\bmod w$, $qd\mid p$, of modulus $wqd$, with coefficient $\chi(d)$. Freeze $p$ to $n$ in the smooth multiplier: the change per hit is $O(H/Y)$ by bounded scaled derivative on its transition, hence $O(H^2Y^{-1+o(1)})$ in total by the divisor bound. Both pieces now have bounded variation in $d\sqrt q$ for each $n$, uniformly. Order the list by that variable. At each modulus the number of choices is at most $\omega(qd)\ll L$, since $q$ determines $d$ **even if** $q\mid d$. In (D) take $R\ll w\sqrt{YT}$. The squared norm is
$$
       \ll Y^2\exp(-(1+o(1))L^{.34}),
$$
so errors are $\ll H\exp(-L^{.32})$ except on $O(Y\exp(-c L^{.34}))$ starts, simultaneously over the $w^{O(1)}$ classes.

For the means the two pieces sum to $2L(1,\chi)+O(w\sqrt{q/Y})$ after harmonic weighting in $d$, by periodicity and partial summation at their transition. Thus the charge apart from negligible errors is
$$
 \ll \frac{H}{w} L(1,\chi)\Delta\log L+H Y^{-1/4+o(1)}.
$$
Here the split reciprocal estimate of [B075](pass-075.md) applies since $\sqrt{\log z}\gg L^{.32}>\log w$ with a growing ratio to $\log w$. The normalization in B095 and the lower bound $\prod_{s<z}(1-1/s)(1-\chi(s)/s)\gg(\log z)^{-2}$ give $L(1,\chi)\ll \Delta(\log z)^2/L$. Relative to $U_n$ the first term is $\ll\Delta(\log z)^4\log L=o(L^{-.66})$.

### The thin balanced layer

Otherwise the least factor $q$ is a split prime in $(T,2\sqrt Y]$, and $p$ is a product of two split primes with weight two. On $q\mid p$ multiply two nonnegative upper bounds:

* the even Bonferroni bracket through order $\asymp(\log L)^2$ on all tests $s\mid pQ$ for primes $s<z$, $s\nmid w$;
* the [B075](pass-075.md) Selberg square of radius $Y^{.08}$ on **linear divisibility alone** by primes $z\le s<Y^{.01}$, density $1/s$.

Both are one on the charged rows. The second has coefficients independent of $n$ and main density $\ll(\log z)/L$: in the full normalizer $\prod(1+1/(s-1))$ the independent divisor has expected log $\le(.01+o(1))L$, so a fixed fraction lies within the radius by Markov, and use Mertens. The first has main density
$$
 (1+o(1))\prod_{\substack{s<z\\s\nmid w}}(1-(1+\rho_n(s))/s)
         =(1+o(1))\,V\,(VX_n).
$$
Indeed zero and $\rho_n(s)$ nonzero residues of $p\bmod s$ are forbidden, and the bracket error $(O(\log L))^j/j!$ is negligible at order $j$.

To justify multiplying these densities, fix each first-bracket modulus $e$ and residue $c'\bmod e$ **before** applying (D), allowing all $Y^{o(1)}$ choices whether or not forbidden for a particular $n$. The second-bracket divisors $d_1,d_2$ and mark give a single class by CRT of modulus $weq[d_1,d_2]\le Y^{.66+o(1)}$. Here $q$ is the unique large prime, the remaining allocations have divisor-bounded multiplicity and each Selberg coefficient has modulus at most one. Thus (D) costs $Y^{1.82+o(1)}$ in squared norm. Errors $\le Y^{.46}$ per choice hold outside $Y^{.90+o(1)}$ starts after all class unions. Now select the actual roots and sum: the total additive error remains negligible. The coprime supports give precisely the factored means above.

Finally the split reciprocal mass on $(T,2\sqrt Y]$ is $O(\Delta(\sigma+1/L))$: in [B073](pass-073.md)'s Page calculation the density per unit length is $\ll\Delta/L$ there, with exponentially small cumulative errors absorbed even for this shrinking layer. Thus this charge is
$$
 \ll\frac{H}{w}\Delta(\sigma+1/L)\,V\,(VX_n)\frac{\log z}{L}
       \ll \sigma U_n
$$
using $V\asymp w/(\varphi(w)\log z)$. This proves (C). B095's surrogate evaluation (D) there already had a power-saving exceptional count, and the quadratic replacement has summed absolute cost $\ll YK L\exp(-L^{.31})$ per class. Markov at relative error $L^{-1}$ on the scale in (B) and union over $w^2$ choices preserve the stated exceptional bound. Subtract (C) **after** the quadratic replacement, with its same positive multiplier, to obtain (B).

**Mutual checks.** R18 B2 independently reproduced both parity brackets, the signed shape interval and the integer tail, and checked B1's two-sided calibration, roughness ratio and necessary pair count. R18 B1 checked B2's grouped modulus multiplicity and transitions, sliding large sieve and shrinking split layer, disjoint upper brackets and class-uniform exceptional set. Joint signoff: sun_r18_b1 and sun_r18_b2.
