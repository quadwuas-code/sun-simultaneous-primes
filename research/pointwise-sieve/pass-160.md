# B160: Longer rational cores and a sieve-weighted test for bad selectors

**R30 Persistent. Team B 45/100 (+0) on the two-prime target.** On the #003 line the full core range now reaches denominator $n^{.425}$. In the reflected problem a violating selector would require more local structure than B159 gave. The signed exterior estimate and the unrestricted simultaneous maximum remain open.

## B1. Collapse the quadratic multiplicities before the second large sieve

Use [B159 (22)](pass-159.md)'s original external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not #384, not a local replay, on **every** sufficiently large start. The actual signed integral on the added cores
$$
 \boxed{\displaystyle n^{.292}<q\le n^{.425},\quad (a,q)=1,\quad
            |v|=n^2\|\alpha-a/q\|\le n^{.002}=B}                       \tag{24}
$$
is $o(W_A)$. Thus the [B155 (14)](pass-155.md) scalar $\kappa+o(1)$ in units of $W_A$ holds with the #003 holes filled through $q=n^{.425}$, keeping the earlier wider radii. Only the coherent term is priced from there to $n^{.499}$. The remaining signed exterior bound is open.

On $q\asymp D=n^\delta$ in (24), let $\|\cdot\|$ denote the Euclidean norm over $q,a$ with $a$ reduced, combined with $L^2$ on $|v|\le B$ in measure $dv$. The proof of (22) is unchanged with upper cutoff $.425$ instead of $.499$. We show
$$
 \|E\|\ll n^{1.91+o(1)}\sqrt B,\qquad
 \|G^\dagger-g_q(a)\mathcal G^\dagger(v)\|
       \ll n^{.875+o(1)}\sqrt{D B}.                                   \tag{25}
$$
Together these cost $n^{1.91+.875-2+.425/2+.002+o(1)}=n^{.9995+o(1)}$ by Cauchy and the measure $dv/n^2$.

### The first norm: regroup the unmarked and marked products

It suffices to save $\delta-.16\le .265$ over the exponent $1.75+\delta$ in [B155 (15)](pass-155.md) before its displacement argument, since Plancherel applies to the joint vector. Write $x=\log_n d$ for the mark as in B157. Without projecting the lifts, the mark saves $7x/8$, so $x\ge .31$ suffices. The principal errors get an additional $\delta-x$ by the squared principal coefficient at modulus $s=q/d$. For the nonprincipal terms, on fixing $d$, [B157](pass-157.md)'s group of singleton product exponent $t$ saves a further $\min(3t/8,\delta-x-t/8)$ at modulus $s$. Indeed the squared norm lift costs $O(d)$, and the $O(n^x)$ possible $d$ on a scale compensate the denominator shortening in the squared baseline $s^2$; on each $q$ there are only divisor-many terms.

* With $d=1$ and no ties choose $.72\le t\le1.28$. Use the largest scale exponent if at least $.72$; otherwise the second and third largest together give this range. Indeed their sum is at least $2(2-.72)/3$ and at most $2(2-.08)/3$, up to $o(1)$. For a tie of total scale exponent $z$ counted with multiplicity, the trivial saving $3z/8$ suffices if $z\ge.72$. Otherwise there is just one doubled block; the larger of the two singletons has exponent $t\ge(2-z)/2$, $t\le1.28$, which suffices together with the tie saving.
* For $.08\le x<.31$ there are two or three free variables. If tied, their tied exponent is at least $.72-x$ because there is at most one singleton; $7x/8+3(.72-x)/8\ge.31$ suffices. Otherwise choose the shorter of the largest free factor and its complementary group. Then $.72-x\le t\le1-x/2$, since each exponent is $\le1.28$ and the largest is at least $(2-x)/3$. The total saving is at least $\min(.27+x/2,\delta-(1+x/2)/8)$.

These estimates prove the first norm.

### A primitive prime-polynomial mean square at each height scale

For primitive nonprincipal $\psi$ with conductors $f\asymp Z=n^b\le 2D$, consider
$$
           S_\psi(\tau)=\sum_{n<P\le4n,\ P\ {\rm prime}}\psi(P)P^{i\tau}.
$$
For every $1\le T\le n^{50}$ we claim
$$
       \sum_{f\asymp Z}\sum_\psi^*\frac1T\int_{-2T}^{2T}|S_\psi|^2
                   \ll n^{1.75+o(1)} Z .                             \tag{26}
$$
It suffices to prove this for $b\ge\epsilon$ with any fixed small $\epsilon>0$: below that use [B152 (9)](pass-152.md)'s individual prime bound, losing $n^\epsilon$. Write the prime sum with $\Lambda/\log$ minus proper powers; the latter cost $n^{.5+o(1)}$ individually. Apply [B158](pass-158.md)'s convolution identity, with Moebius cutoff $n^\epsilon$ and fixed order $>2/\epsilon$. Remove the global cutoff and log denominator by Mellin inversion as in B152, using an adjusted interval exact on integers; the transform costs $O(\log n)$ in absolute integral and may be truncated at height $n^{60}$. We prove the estimate before convolution on centered height scales and then average the common shifts.

Split the factors dyadically. At height scale $T'$ all factors have B158's individual nonprincipal bounds; the baseline norm exponent is $.875+b$. To save $b/2$:

* If every inner exponent is $\le2b$, accumulate to a product with exponent $4b/3\le t\le10b/3$ (the full exponent is $1+o(1)$). The B157 primitive bound gives $\min(3t/8,b-t/8)\ge b/2$.
* Otherwise a factor of exponent $t>2b$ is an integer or log sum. For $T'\ge n^{t-b}/1000$ use B158's hybrid bound on that factor alone, saving at least $\min(3t/8,b/2+3t/8)$. Below that use B158's first derivative estimate, saving $7t/8-b/2$.

This works for centered intervals up to $n^{61}$, by summing dyads as needed. The common Mellin shifts $u$ with $|u|\le T$ only enlarge the centered interval by a constant. For $|u|\asymp U>T$ the transform is $O(1/U)$ by bounded variation. Cauchy in the normalized $u$ average, then integration in $\tau$, costs the same squared bound at centered scale $O(U)$ by Fubini. This proves (26).

### Return to the actual offset discrepancies

Let $A_\psi(v)$ be the linear prime sum twisted by $\psi(P)$ with weight $w((P-n)/n)e(v(n+(P-n)^2)/n^2)$, subtracting $\mathcal G^\dagger(v)$ for the principal character. The second Plancherel argument in B155, with (26) on the joint height vector instead of the individual bound, gives
$$
  \sum_{f\asymp Z}\sum_\psi^*\int_{|v|\le B}|A_\psi(v)|^2dv\ll n^{1.75+o(1)} Z B.
$$
Indeed up to height $100B$ use Plancherel in $v$ then in the log coordinate; beyond use the nonstationary kernel $O(1/T)$ per dyad with Cauchy and (26). Include conductor one by B155's individual principal-difference estimate. For imprimitive characters use the inducing sum exactly: all primes are larger than the moduli.

For each $k$ put $l=(k,\prod_{p^j\Vert q} p^{\lfloor j/2\rfloor})$, $u=q/l$. This $l$ is determined by $k^2\bmod q$ and its stratum is detected on $k\bmod u$. On its stratum $k^2\bmod q$ depends only on $k\bmod u$ with $n^{o(1)}$ preimages: after dividing the square by $l^2$ one needs roots modulo $q/l^2$, unit roots on prime powers of exponent at least two and arbitrary roots modulo the remaining primes. The projection of units $P\bmod q$ to units modulo $u$ is uniform. Thus the squared numerator norm of the offset error at $q$ is at most
$$
 n^{o(1)}\sum_{l^2\mid q} l\sum_{\psi\bmod q/l}|A_\psi(v)|^2
$$
by additive Parseval (cost $q$) and character Parseval on unit classes (factor $1/\varphi(u)$). For a fixed inducing conductor $f$ the total weight is $\ll n^{o(1)}D/f$: sum over its multiples $u\le2D$ with $l\mid u$ and $l\le2D/u$, giving at most $\sum_{f\mid u,\ u\le2D}\tau(u)2D/u$. Summing the preceding integral bound over dyadic $Z$ now proves the second half of (25) without a largest-root multiplicity loss. Neither the small remaining margin nor the new denominator exponent measures progress in percent.

## B2. Sieve the two prime gates inside the selector inverse

Use exactly [B159 (B)](pass-159.md)'s $Y,\alpha,c,\rho_*$ and retained blocks, with [B155](pass-155.md)'s external #003 assumptions, not #384. For each fixed threshold $\delta>0$ and large enough $X$, we strengthen the necessary condition to
$$
 \boxed{\displaystyle
       \rho_*\gg\delta^2\alpha
                  \left(\frac r{\varphi(r)}\right)^4 L^{-.44}.}        \tag{B}
$$
The reflected sign is untruncated, and the witness still uses the true two-prime denominator. The gain over $L^{-4}$ is from removing the large-prime costs with a bipartite estimate **before** the progression tiling. We have not excluded such structured selectors.

### Positive majorants with exact centering

Take $b=R^{10000}$, $\lambda=10^{-12}$, $Z=X^\lambda$ and
$$
 C_0=\prod_{b<p\le Z}(1-1/p)^{-1}\asymp L/\log b .
$$
Here $b<Z$ eventually. Use prime blocks $(Z^{2^{-i-1}},Z^{2^{-i}}]$ truncated below at $b$, $i\ge0$. In each block let $U_i(m)$ be the even Bonferroni upper through order $40+2i$ for survival of $m$ at its primes: the sum of $\mu(d)1_{d\mid m}$ over squarefree block products through that order. Thus
$$
       \pi(m)=C_0 1_{m\ {\rm prime}}\ \le\
       \nu(m):= C_0\prod_i U_i(m)\quad(m>Z),
             \qquad \nu(m)\ge0\ \text{for every integer }m.
$$
Write $\gamma$ for the **exact** expectation of $\nu$ in the model of one independent uniform residue per prime. Then $1\le\gamma\ll1$: each block has bounded reciprocal sum and survival bounded below by Mertens, and the relative upper errors are summable by the factorial tail as in [B154](pass-154.md). We never replace $\gamma$ by one up to a fixed error.

Here is the moment calculation we will use. Consider at most 512 forms on a fixed number of independent integer intervals of lengths $\ge X^{.04}$. For each $b<p\le Z$ suppose every form has zero density $1/p$ on the complete box modulo $p$, and distinct pairs have simultaneous zero density $O(1/p^2)$. For $m$ such forms,
$$
    \mathbb E\prod_{\Phi}\nu(\Phi)=
               \gamma^m+O(L^{O(1)}/b+X^{-.01}).                     \tag{B1}
$$
Each form's expanded modulus is at most $X^{84\lambda}$ since $\sum_{i\ge0}(40+2i)2^{-i}=84$. The number of divisor tuples and their common period are each $\le X^{512\cdot84\lambda}$. Thus replacing boxes by complete periods costs $O(X^{-.01})$ in total even with $C_0^{512}$ normalization. Compare the resulting CRT expectations with a model independent also **between forms**. For a chosen subset of forms vanishing at $p$, the two local probabilities agree on the empty set and singletons and differ by $O(1/p^2)$ otherwise. Telescope their products before summing the divisor tuples in absolute value. Dropping block-order restrictions in the error costs at most $\prod_{b<p\le Z}(1+O(1/p))\ll L^{O(1)}$, and the sum of local discrepancies is $O(1/b)$. The independent model with the original restrictions gives exactly $\gamma^m$. This proves (B1) without a fixed sieve remainder.

### Weighted differencing

In B159's centered test replace the two prime indicators by $\pi$ and keep $g=h_r$ or $g=1$ for the reflected factor, writing $S_\pi$ for this average. We show
$$
        |S_\pi|^2\ll L^{O(1)}\alpha/J+(\alpha+\rho_*)\rho_*+R^{-20}.    \tag{B2}
$$
Use the same fixed-$Q$ shift as in B157, with weight $\nu(Q)$ in Cauchy as in B155. Its outer mean is bounded by (B1). The diagonal and shift differences one cost $O(L^{O(1)}\alpha/J)$: at every fixed $n$ the mean of $\nu(n+k^2)$ over the offset progression is $\ll L^{O(1)}$ by the same divisor expansion in absolute value with at most two roots per prime. Use $|c(n')|\le1$ for the second row and $\mathbb E|c(n)|\le2\alpha$ for the first. The enlarged domains and translations of B157 cost only constants.

For differences $h\ge2$ put $t=rh$. Use the indices and six shifts $(a_i,b_i)u_i$ of [B158](pass-158.md), all on $[V]$ as in B159. At the two steps eliminating the linear primes use weighted Cauchy with $\nu$ on each copy of the corresponding form. All prefactor means are bounded by (B1). At the sixth step keep the second selector weight $G$ of B158. For the difference correlation $D$ the resulting estimate is
$$
 |D|^{64}\ll(\mathbb E G)
       \left|\mathbb E_{x,y,\mathbf u}
          F(x,\mathbf u)G(x',\mathbf u)\,\mathcal V(x,y,\mathbf u)\right| ,
 \qquad x'=x-2ty+c_0 .
$$
Here $F$ is the full 64-vertex product of the **real** $c$ in B158's first row, $G$ its second-row 32-vertex product of $|c|$, and $\mathcal V$ the product of 128 copies of $\nu$. As in B155, keep all 64 copies of $Q=n+k^2$ and 32 each of $P=n+k$ and $P'=n+(1-2t)k+t-t^2$, identifying twins at their respective missing bit. In each form use $n,k$ obtained by the vertex translations in the original progression coordinates $x,y$. Prefactors use subfamilies of these forms.

### A bipartite error bound uniform over the two selector cubes

In the last average we can replace $\mathcal V$ by $\gamma^{128}$ with additive error $O(R^{-2000})$, **regardless of the two one-bounded functions** of $(x,\mathbf u)$ and $(x',\mathbf u)$. To see this, use the centered representatives for $x$ in an interval of length $100N$ as in B159, and the padded interval for $y$ of length $\asymp K$. Extend $x'$ to an independent interval of length $O(N)$ containing its range and of length at least $N$, substituting $y=(x-x'+c_0)/(2t)$ in the forms. Define the sieve kernel on this box by clearing denominators: only primes $>b$ occur, all coprime to $2t$. The change in normalization costs $O(N/K)=O(R^4)$. Restrict $x-x'$ to the required progression $2t\,\mathrm{range}(y)-c_0$ by additive Fourier expansion on a cycle longer than twice all the occurring absolute differences and the endpoints of this progression. Its coefficient absolute sum is $O(\log N)$ by geometric summation (the progression fits without repetition). Each frequency separates between $x$ and $x'$.

For the resulting kernel $D_0=\mathcal V-\gamma^{128}$ use Cauchy twice on the independent pair and Jensen in $\mathbf u$. The fourth power of the average against any such two bounded factors is at most
$$
     \mathbb E_{\mathbf u,x_0,x_1,x'_0,x'_1}
         \prod_{i,j=0}^1 D_0(x_i,x'_j,\mathbf u).
$$
Expand. Every term uses at most 512 distinct forms with all cube variables shared. To verify (B1), within one pair return modulo $p>b$ to $x,y$, an invertible change. All forms are affine with the same unit coefficient in $x$. Two distinct forms have a nonzero difference of degree at most two in the other variables: the linear slopes are distinct, every relevant bit changes its linear form, and for two quadratics a non-star bit changes the coefficient of $y$ while a star-only change alters the constant. The choice $h\ge2$ prevents a coincident elimination direction. All relevant small coefficients are units because $r,t\ll R^4$. Thus elimination and the polynomial zero bound give the two-form estimate. Across different pairs, condition on shared variables: every form is nonconstant in either private base variable, with unit leading coefficient. Indeed the linear slope in the original $k$ is $1$ or $1-2t$, giving both nonzero coefficients after substitution, and the quadratic has a unit quadratic coefficient in each. These checks also apply to the earlier prefactors before substitution. The main terms of (B1) therefore cancel by exact centering. Taking fourth roots and paying the normalization and Fourier costs proves the replacement.

Now the second expectation in the difference bound, with its sieve factors removed, is exactly $\mathbb E G|A|^2$ in B158 notation: average the two last bits first. The same B158 Cauchy and B159 tile argument applies, with bounded $\gamma^{128}$. The error after 64th roots is $O(R^{-20})$. This proves (B2).

Finally B159's comparison with the actual signed and unsigned counts forces $|S_\pi|\gg\delta\alpha(r C_0/(\varphi(r)L))^2$ for at least one choice of $g$. The error terms in (B2) are negligible at this scale after squaring because $\alpha\ge R^{-9/4}$ and $\alpha J\gg R^{1/2}$. Since $\log b=10000 L^{.110}$, this proves (B). A uniform exclusion of the resulting local selector structure is still missing.

**Mutual checks.** B2 checked the unmarked and marked product choices, the hybrid saving, centered Mellin shifts, root strata and conductor multiplicity. B1 checked the positive majorants, exact moment comparison, distinctness under the two-base substitution, Fourier interval and weighted Cauchy costs. Internal checks only. Signed: sun_r30_b1 and sun_r30_b2.
