# B171: Expose the physical edge and allow independent local phases

**R33 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** Both lanes use the [external #003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) as in [B150](pass-150.md), not #384 or a local replay. The two tests of [Council 170](handoff-170.md) remain open. Notation is separate.

## B1. Collapse the auxiliary density at the upper edge, not at the lower one

Write $\mathcal R$ for the **entire second sum** of [B169 (40)](pass-169.md), before division by $L=\log n$. Keep its $D_0=n^{.499},D_1=n^{.531},z,\mathcal W,T$ at error power ten, with $B$ sufficiently large. Retain every start, the sharp $I$, actual $P=n+k$ prime, $Q=n+k^2$ and every allowed mark. Use $f_a=\rho_a^*=\prod_{p\mid a}f_p$ on squarefree $a$ and put
$$
 g=(Q,\mathcal W),\quad x_h=D_1/h,\qquad
 D_h(P)=\mu(h)\frac h{\varphi(h)}
 \sum_{d\mid h}^{\rm marks}\mu(d)\frac{\varphi(d)}d K_{\mathbf d}(\log_n Q).
$$
For $h$ squarefree, $(h,\mathcal W)=1$, set
$$
 \begin{aligned}
 F_h(x,g)&=\sum_{\substack{r\le x\\(r,h)=1}}
   \frac{\mu^2(r)}{\varphi(r)}
      \prod_{p\mid(r,g)}(1-p),\\
 U_h(y)&=\sum_{\substack{u\le y\\ (u,h\mathcal W)=1}}^{\rm squarefree}
       \frac{u f_u}{\varphi(u)},\\
 G_h(x,g)&=F_h(x,g)-
    1_{g=1}\frac{\mathcal W}{\varphi(\mathcal W)}U_h(x/T^2).
 \end{aligned}
$$
Then
$$
 \boxed{\displaystyle
 \mathcal R=\sum_{k\in I,\ P\ {\rm prime}}
   \sum_{D_0<h\le D_1}^{\rm squarefree,\ (h,\mathcal W)=1}
       (1_{h\mid Q}-f_h)D_h(P)G_h(x_h,g)+O(nL^{-10}).}                \tag{43}
$$
The first coefficient has **no** $\lambda$ or root densities left. The subtractive term is supported only on genuine wheel survivors. The signed density subtraction $-f_h$ in (43) is retained even on the other rows. Neither $h$ nor $g$ may inherit a deletion on the original $s$ without a new proof.

### Center before imposing the divisor cutoff

Expand $C_s=\sum_{hu=s}\mu(u)f_u(1_{h\mid Q}-f_h)$ since $s>1$. In the terms with $h\le D_0$ use $\mathcal E_s$ exactly as defined: $j\le T^2$, $(h,j)=1$. Expand
$$
 Z_j=\frac1{\varphi(j)}\sum_{b\mid j}\mu(b)b\,1_{b\mid Q}.
$$
At common prime endpoints the reduced mean of $(1_{h\mid Q}-f_h)1_{b\mid Q}$ is zero and the two discrepancies use only moduli $hb,b\le D_0T^2<n^{.4995}$. The weights $V_s$ have uniformly bounded sup and variation in $P/n$ by [B153](pass-153.md) and [B170](pass-170.md); dropping restrictions after taking absolute values costs fixed log powers for $\sum f_u$ and $\sum|\lambda_\ell|$. At fixed $b$, $\sum_{b\mid j,\ j\le T^2} b/\varphi(j)$ costs fixed log powers by the harmonic bound and $b/\varphi(b)\ll L$. Group the first errors by $hb$, costing only divisor powers including the root choices; for the second sum $f_h$ first, at log cost. Thus weighted Bombieri-Vinogradov and partial summation as in [B168](pass-168.md) pay these terms with arbitrary log savings.

### A sharp difference of two sums

At $h>D_0$, $u\le x_h\le n^{.032}$ cannot carry any mark. Directly
$$
 \mu(u) f_u V_{hu}(P)=D_h(P)\,u f_u/\varphi(u).
$$
Extend $u$ down to one, then subtract $u\le x_h/T^2$. In the full sum the three factors of $r=uj\ell$ are squarefree and pairwise coprime, $(r,h)=1$. Each $p>z$ can enter through $u$ or $\ell$, contributing in total $p f_p/(p-1)+\lambda_p=1/(p-1)$. Each $p\le z$ enters through $j$ with coefficient $(1-p1_{p\mid Q})/(p-1)$. The product cutoff is exactly $r\le x_h$. This gives $F_h$.

In the subtraction $s=hu\le D_1/T^2$. Apply the wheel completion of B169 **only there**. Its proof survives the expanded absolute costs: $\sum_{hu=s}(1_{h\mid Q}+f_h) f_u\le 2\prod_{p\mid s}(1_{p\mid Q}+f_p)$ and $|D_h|u/\varphi(u)\ll1$. B169's divisor-count moment therefore pays the $j>T$ tail for sufficiently large fixed $B$ and the same Perron argument pays the other errors. This gives exactly the second term of $G_h$, proving (43). In particular one cannot replace $F_h$ by its unmodified harmonic sum on all rows.

## B2. Any two piecewise polynomial inputs now suffice

Use [B168](pass-168.md)'s tiles and hulls, with $T_b(A;u,v)$ normalized by $|\mathcal T|H$ as there and [B152](pass-152.md)'s $f=f_{d,z}$ at each fixed $z\ge4$. Let $s\ge1$ be a fixed integer and $C,D>0$ fixed. On $J_n,J_P$ partition each of the original chunks of length $H$ to $2H$ into at most $W^C$ intervals; on $J_Q$ use at most $W^C$ intervals on the **whole** hull. In each interval choose its own $q\le W^C$ and split by residues modulo $q$. An atom is $c e(B(x))$ on each cell, with $|c|\le1$ and $B$ any real polynomial of degree at most $s$, chosen independently on every cell.

Off tiles totaling $O_{s,C,D,z}(XW^{-D})$ starts, uniformly in $b$, we have
$$
 |T_b(A;u,v)|\ll_{s,C,D,z} W^{-D}                                      \tag{B}
$$
if **any two** inputs are combinations of their atoms of coefficient absolute sum at most $W^C$ each and the third is arbitrary one-bounded. Unlike B168, the higher phases on these two inputs need not agree across chunks. This is not a bound for two arbitrary residuals.

### Charge bad anchors once

By linearity pay $W^{2C}$ outside the atom estimates. Take $J=\lfloor W^{4D+12C+8}\rfloor$ and apply [B152 (B3)](pass-152.md) with length $20H$, degree $2s$ and fixed exponent $E=100(1+s+C+D+\log_W(J+1))$ rounded up to a fixed upper integer. Mark $M=n-k$ dirty if all anchors in $[M-3H,M-2H]$ are bad. By counting anchor pairs there are $O(XW^{-E})$ dirty integers in the relevant hulls. Discard tiles having more than $|\mathcal T|W^{-E/2}$ dirty integers in $J_M$, using bounded overlap. In the normalized original coordinates $(n,k)$ all dirty pairs cost $O_z(W^{-E/2})$ there, since a fixed $M$ has at most $H$ representations. On an arithmetic progression of $M$ of span at most $2H$ containing one clean point, a good anchor for that point covers the **whole** progression. Thus a sum of $f(M)$ times an allowed polynomial phase costs $O(HW^{-E})$ there. Only entirely dirty pieces need the previous charge.

If $A$ or $u$ is arbitrary, fix $n$ or $P$ respectively. Then $M=n-k$ or $P-2k$. The remaining arguments are polynomials of degree at most two, monotone on $[H]$, traversing only $O(1)$ chunks for $n,P$. The two partitions with congruences and $k\equiv b\bmod d$ split $k$ into $O(W^{4C+1})$ progressions by taking common refinements and residue classes ($d\le R=W^{o(1)}$). Use the clean-point estimate on each, since $k$ is affine in $M$, then sum over $O(|\mathcal T|)$ fixed coordinates.

### Eliminate an arbitrary quadratic-output input first

For $v$ arbitrary, fix $Q$ and average the translates of $k$ over $[J]$ with the original cutoffs inserted and zero extension as in [B151](pass-151.md). Cauchy over $O(|\mathcal T|H)$ pairs removes $v$. The diagonal costs $O_z(J^{-1})$ in the squared estimate. For each positive shift difference $t<J$ (negative differences are conjugate), return to $n=Q-k^2$, with $n'=n-2tk-t^2$, $k'=k+t$. Fix
$$
 M'=n' -k'=n-(2t+1)k-t^2-t,\qquad M=M'+2tk+t^2+t .
$$
Here $f(M')$ is fixed, and $n,n',P,P'$ are affine in $k$, each traversing $O(J)$ chunks. Refine all interval constraints and split by the four congruences and the offset label, costing $O(JW^{5C+1})$ progressions. Subdivide also into $O(J)$ intervals of length at most $\lfloor H/(4J)\rfloor$, so $M$ moves by at most $H$ there. The phase is a polynomial of degree at most $s$ in $M$. The dirty charge applies unchanged for each fixed $t$ because $(M',k)$ parametrizes $(n,k)$ injectively. There are $O(|\mathcal T|)$ choices for $M'$. Thus the off-diagonal normalized cost is
$$
 \ll_z W^{-E/2}+J^2 W^{5C+1-E}.
$$
Taking the square root with the diagonal and paying the two coefficient budgets proves (B). The original true denominators are not changed. Expanding three inputs into such models plus bounded residuals leaves terms with at least two residuals, not the desired estimate on those terms.

**Mutual checks.** B1 checked the three choices of free input, shifted signs, subdivision, shared anchor deletion and diagonal budget. B2 checked centering before the small cutoff, mark signs, edge product and expanded wheel error. Internal checks only. Signed: sun_r33_b1 and sun_r33_b2.
