# C099: Abundance in thinner translated windows and a lower universal factor cap

**55/100 (+0).** C1 gives true pairs in much thinner neighborhoods of translated squares, with a power bound on exceptional translations on a spaced grid. C2 lowers the longer-window factor cap on every sufficiently large start from 45 to 44. Neither singles out a prime pair at an arbitrarily prescribed start.

## C1. Genuine pairs in much thinner translated square neighborhoods

Let $H=\lfloor\sqrt X\rfloor$, $L=\log X$, fix $0<w<1/2$, $W=\lfloor X^w\rfloor$, $h=\lfloor W/4\rfloor$. Take **any** set $\mathcal D$ of integers $0\le d\le H/5$ separated by at least $h$. Given fixed $A>0$, with at most
$$
 O_{w,A}\big((H/h^2)L^{C_A}\big)
$$
exceptions among the translations $d$, each remaining translation satisfies the following outside $O_{w,A}(HL^{-A})$ positive roots $X<s^2\le2X$:
$$
 \boxed{\displaystyle
 \gg_w W\text{ distinct }s^2+d<n\le s^2+d+W
 \text{ each have }\gg_w H/L^2\text{ simultaneous prime pairs }
 \text{ at }1.45H<k\le1.52H .}                                           \tag{61}
$$
The root exceptions can depend on $d$. For $w=.24$, the translated **signed** $X^{1.239}$ test itself holds outside $O_J(X^{.022} L^{O_J(1)})$ translations. The actual abundance conclusion needs only $O_A(X^{.02} L^{C_A})$ exceptions on a grid of order $X^{.26}$ translations. For example it also applies to a grid of disjoint windows whose translations stop at $X^{.27}$, then numbering $\asymp X^{.03}$. This does **not** single out $d=0$ or the square.

### Pay for the omitted integral in square mean over translated tiles

Use [C095](pass-095.md)'s blocks $K_j$, output $B$, and its [signed handoff](handoff-095.md) bracket $E_j$, with the present $h$ and one common assignment. For translation $d$ shift the prime input interval to
$$
 I_{s,j,d}=(s^2+d+u_j+h,s^2+d+u_j+2h].
$$
Let $A_{j,d}$ use arbitrary unit-bounded coefficients on its primes. Write $\mathcal E_d$ for the supremum of $|\int B\sum_j A_{j,d} E_j|$ over these coefficients. Then
$$
 \sum_{d\in\mathcal D}\mathcal E_d^2\ll X^2 H R L^4,\qquad R=L^{10J+100}.    \tag{61a}
$$
Indeed for fixed $j$ the supports are disjoint over **both** $s,d$: the translates for each root are separated and distinct roots give spacing $\ge 2\sqrt X$ before translation. Consequently for $\sum |c_d|^2=1$,
$$
 \sum_j\left\|\sum_d c_d A_{j,d}\right\|_2^2\ll X.
$$
The same bracket bound $\sum_j|E_j|^2\ll H R L^2$ as in [C096](pass-096.md) works for any fixed $w$ here, as (53b) uses $h=o(H)$ and the on-center completion uses $q\le100h$. Apply Cauchy in $j$ and frequency with $\|B\|_2\ll HL$, then choose maximizing coefficients and dualize in $d$. This proves (61a). The supremum is inside the sum: the signs can vary separately on each translation, root and block.

At $w=.24$ use the threshold $X^{1.239}$ in (61a) to obtain the claimed signed estimate off the indicated set. In general use $XhL^{-J}$ with $J>A+4$. This excludes $O((H/h^2)R L^{2J+4})$ translations. No absolute values over frequencies have been inserted in the definition of $\mathcal E_d$.

### The retained terms and the actual primes

For each unexcluded translation the rest of [C095 (53a)](pass-095.md) holds unchanged. To check the scales: (53c) still uses intervals of length $H$ meeting $O(1)$ tiles for that $d,j$. It pays $q<h/R$ outside the retained arcs by the same dyadic $D^{-1/2}+\sqrt{D/h}$ bound or the $1/R$ tail at $q\le R$. The retained widths $R/(Hh)$ still lie inside the centered assignment. The output moving-interval length $Hh/(10R)=X^{1/2+w+o(1)}$ and the later input length $\asymp H$ satisfy [Koukoulopoulos Theorem 1.2](https://arxiv.org/pdf/1405.6592#page=3) for every fixed polylogarithmic modulus cutoff. The freezing cost is negligible since $w<1/2$. For each fixed $d$ the tiled prime inputs remain disjoint across $s,j$, the output cutoff remains one and the product replacement and reciprocal sieve of [C094](pass-094.md) apply on the same scales. Discard the boundedly many roots crossing the shell endpoint. Exactly as in C095, apart from $O_{w,A}(H L^{-A})$ roots this gives $\gg HW/L^2$ actual pairs: the tiled prime interval has length $\sim .07H$ and each $p-k$ lies in $(s^2+d,s^2+d+2h]$.

Finally [C059](pass-059.md)'s four-shift second moment on each length-$W$ interval still gives $O_w(W H^2/L^4)$, since $\log W\asymp_w L$, the shift products are $W^{O_w(1)}$ and $W^{.1}=o(H)$. This yields (61). For $w<1/4$ the gain is the number of distinct thin windows covered, not a shorter guaranteed distance from the untranslated square.

## C2. A stricter all-start factor cap by separating the mark tangent from the sieve level

On exactly [C085](pass-085.md)'s longer window $M=\lceil X^{.52501}\rceil$, $h=M/10$, $2M<k\le2.1M$, $\delta=1/2200000$, $z=X^\delta$, $U=hG_z(n)/L$, let $\mathcal C_z^*$ be the original actual prime-$P$, squarefree $z$-rough $Q$, $(Q,n+1)=1$ population. On **every sufficiently large start** $X<n\le 2X$ we obtain
$$
 \boxed{\quad
 \#\{k\in\mathcal C_z^*:\Omega(Q)\ge45\}<.0582\,U,\qquad
 \#\{k\in\mathcal C_z^*:\Omega(Q)\le44\}>.0008\,U .
 \quad}                                                               \tag{62}
$$
On [C087](pass-087.md)'s additional coverage, refined by finitely many bands, the corresponding conclusions are $<.0558\,U$ at $\Omega\ge28$ and $>.0032\,U$ at $\Omega\le27$. These lower bounds improve the **factor caps** of [C088](pass-088.md) by one, not its retained counts. They concern the shorter offsets than Team B's pointwise high half, and **do not** prove any prime-$Q$ lower. The low caps include every genuine pair. We do not replace the uncut signed moment by a moment on a cut population.

### Price a different tangent at each divisor size

Fix $t=.52499$, $v=1.05003$, $s<t$. For $x_d=\log_X d$ use
$$
 S_j(s)=\sum_{k\in\mathcal C_z^*}
     \sum_{\substack{d\mid Q\\\omega(d)=j}}(s-x_d)_+ .
$$
At $\Omega(Q)\ge r$ the inner sum is at least $\binom rj(s-vj/r)$ if the last factor is positive, by the exact subset average of [C084 (28)-(29)](pass-084.md). But do **not** pay a constant for each contributing divisor: keep the quotient $(s-x_d)/(t-x_d)$ inside the upper.

For $d$ squarefree, $z$-rough, $x_d<s$, impose $d\mid Q,(d,P)=1$. Apply [C087](pass-087.md)'s joint integer square with marker $d$, quadratic ceiling exponent $b=\delta$ and radius $X^D$, $D=(.525-x_d)/2$. Here $D>\delta$ for both choices below. Since the mark is above $z$ none of its primes enters the quadratic filter. In C087's denominator the omission product $\prod_{p\mid d}(1-f_p)$ is thus unnecessary (and in any case $1+o(1)$ uniformly); the factor $\varphi(d)/d$ cancels the marked linear unit factor. By $f_p\le 2/(p-1)$ and Mertens,
$$
 \mathbb E[(D-S_\delta)_+]\ge D-2\delta-o(1)
 \ge (t-x_d)/2
$$
eventually, with a fixed positive margin in the last comparison. Thus the upper per mark is at most $(2+o(1))U f(d)/(t-x_d)$ before rounding. As in C087, the summed rounding is $O(X^{o(1)}\sum_{d\le X^s}X^{.525}/d)=o(U)$ by divisor-bounded coefficients and residue multiplicities, since $M\ge X^{.52501}$. This argument uses neither a prime distribution theorem at the moving radius nor neutrality of the possible suppressed sign.

### A finite upper certificate for the remaining price

Use $m=500$ cells $[it/m,(i+1)t/m)$, intersected with $(\delta,t)$, and $s=ut/m$. The limiting upper masses of $f_p$ are bounded by $c b_i$ where
$$
 b_0=\log(t/(m\delta)),\qquad b_i=\log(1+1/i)\ (i>0).
$$
Use $c=2$ on every start and $c=1$ on C087's sequences (A), by its finite-band transfer. Endpoints have vanishing reciprocal weight. Since $(s-x)_+/(t-x)$ for $0\le x<t$ decreases, take **lower** cell endpoints for the marked log sum. Allowing repeated prime indices in the resulting nonnegative upper, and dividing by $\binom rj(s-vj/r)$, bounds the rejected count in units $U$ by
$$
 \frac{2}{(r)_j(s-vj/r)}
 \sum_{i=0}^{u-1}\frac{u-i}{m-i}
    [w^i]\left(c\sum_{\nu=0}^{m-1} b_\nu w^\nu\right)^j+o(1).
$$
Here $(r)_j$ is the falling factorial. At $(r,j,u,c)=(45,15,461,2)$ and $(28,11,497,1)$ the constants are respectively below $.05813$ and $.05578$. The following integer calculation reproduces strict upper bounds. For $b_0$ the exponential series at $7.7451$ through degree 20 already exceeds $2309.956=t/(m\delta)$. For $i>0$ bound $\log(1+1/i)$ by the first three terms of twice the odd series at $1/(2i+1)$ and the geometric tail starting with its seventh power divided by seven.

~~~python
m, H = 500, 10**8
B = [774510000]
for i in range(1, m):
    a = 2*i+1
    A = 2*((105*a**4 + 35*a**2 + 21)*(a*a-1) + 15)
    D = 105*a**5*(a*a-1)
    B.append((H*A + D-1)//D)
for r, j, u, c, cap in [(45,15,461,2,5813), (28,11,497,1,5578)]:
    f, den = [1]+[0]*(u-1), 1
    for l in range(j):
        f = [sum(f[i-v]*c*B[v] for v in range(i+1)) for i in range(u)]
        den *= (r-l)*H
    S = sum((f[i]*(u-i)+m-i-1)//(m-i) for i in range(u))
    assert 2*S*100000*m*r*100000 < cap*den*(52499*u*r-105003*m*j)
~~~

Subtract the resulting eventual upper bounds from C085's $.059\,U$ supply. The extra coverage is off boundedly many squarefree kernels per shell, eventually on each fixed kernel and separately on the stipulated hypothetical nonmatching branch, as in C087. The first line (62) needs none of those exclusions. On a hypothetical failed row the guaranteed candidates there are all actual composites of orders 2 through 44; the size of the uncut signed loss on such a row is not ruled out.

**Mutual checks.** C2 checked simultaneous support disjointness, dualization with individually chosen signs, both threshold exponents, the two short prime inputs and the untranslated exception. C1 checked the joint denominator, radius and rounding margins, and independently recomputed the tangent upper prices below .058126 and .055776. These are internal deductions.
