# B177: Group the centered signs and transfer the bracket test

**R34 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** We use the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. The two sections have separate notation.

## B1. Group the subtracted model too, instead of discarding it

In [B176 (52)](pass-176.md) fix $0<\eta<1$ and the error power ten. Keep the sharp intervals, true prime rows, every allowed mark and the [B172 (44)](pass-172.md) kernel $G$ with the changed $z,T$, zero below one. Put
$$
 a_0=(3+\eta)/4,\quad U=L^{a_0},\quad Y=e^U,\quad
 K=\lceil C_0\log L\rceil,\qquad Z=KU+3\log T .
$$
Use the independent products $g,m$ of [B174](pass-174.md): select $p\le z$ for $g$ and $z<p\le Y$ for $m$ independently with probabilities $f_p$. With $\Phi_{m,g}(t)=\sum_{d\mid m}\mu(d)G(e^t/d,g)$, we have
$$
 \boxed{\displaystyle
 |\mathcal R(z,T)|\ll
 \frac n{LU}\mathbb E\!\left[1_{\omega(gm)\le K}
       \int_0^Z|\Phi_{m,g}(t)|\,dt\right]
 +O\!\left(\frac nL L^{-(1-\eta)/3}\right).}                    \tag{53}
$$
Here $C_0$ and then $B$ are sufficiently large fixed constants. This is not a signed independence approximation for the real rows.

### A centered physical sum, with no cost from a direct model estimate

In [B171 (43)](pass-171.md) taper the lower $h$ boundary by [B173](pass-173.md)'s $\psi$ but **keep** $1_{h\mid Q}-f_h$. The signed terminal is
$$
 \sum_{k\in I,\ P\ {\rm prime}}\!
 \sum_{(h,\mathcal W)=1}^{\rm squarefree}
 (1_{h\mid Q}-f_h)D_h(P)\psi(\log_n h)G(D_1/h,(Q,\mathcal W))
   +O(nL^{-10}).                                                \tag{54}
$$
Indeed centering still puts all the small-$h$ errors at moduli $\le D_0T^2<n^{.4995}$; summing $u,j,\ell$ in B171 costs fixed log powers, and the taper is independent of the prime coordinate. The extended $u\le n^{.033}$ cannot carry a mark. For the upper sum and the restored lower sum use B171's exact local identities and B176's completion respectively; the same bounds survive the centered expansion by B171's last paragraph. In B172, omitting primes of $h$ costs $O(L^2 2^{\omega(g)}/z)$ in $F_h$, and the log-ratio estimate comparing $U_h$ to $R_z$ still saves all log powers by the #003 dyadic estimate starting at $z$. The harmonic expansion of each sharp sum above $T$ has error $\ll w^{O(1)}C^{\omega(g)}L^{-B}$ by $T^{-1/w}=L^{-B}$. These fit after [B169](pass-169.md)'s fixed divisor moments, giving (54). We will not need (46) or its short-$r$ model debit.

For reference the sup plus total variation of $G(e^t,g)$ is
$$
            \ll 2^{\omega(g)}(1+\log T).                         \tag{55}
$$
Below $3\log T$ use B172's separation of the $g$ part, and for the other term use
$\sum_{r\le T,(r,\mathcal W)=1}\mu^2(r)/\varphi(r)
 \le\prod_{z<p\le T}(1+1/(p-1))\ll\log T/w$.
Above the cut the function is constant. Write $G_\infty(g)$ for this constant. By (44) it vanishes unless $g=1$ or $g$ is a prime, and
$$
 \mathbb E_g|G_\infty(g)|\ll V(z)
 \left(\log T+\sum_{p\le z}f_p\log p\right)\ll(\log L)^3,
 \qquad V(z)=\prod_{p\le z}(1-f_p).
$$
Here $1-f_p$ is bounded away from zero, $\sum f_p\log p\ll w$, and $V(z)\ll(\log L)^2/w$ by [B170](pass-170.md) starting at $\exp((\log L)^2)$.

### The same grouped positive upper for both terms

For the physical term of (54) take $g=(Q,\mathcal W)$ and $m=\prod_{z<p\le Y,\ p\mid Q}p$. For the **subtraction** keep this same actual $g$ but sample a new, independent $m$ as above. In both cases write $h=ad$, $P^-(a)>Y$, $d\mid m$, all variables squarefree. In the physical sum require $a\mid Q$; in the subtraction weight $a$ by $f_a$ instead. This prescription for the subtraction is exact before any truncation since $\Pr(d\mid m)=f_d$ for every eligible $d$. In each sum
$$
         D_{ad}(P)=D_a(P)\mu(d)d/\varphi(d)
$$
as all marks lie in $a$.

Retain only $\omega(gm)\le K$ and replace $d/\varphi(d)$ by one with total error $O(nL^{-10})$. For the physical term use the fixed moments of B169 as in B174, since (55) and bounded marks cost at worst $L^{O(1)}4^{\omega(Q)}$ per row. For the subtraction use $\sum_a f_a\ll L/U$ over the $Y$-rough $a\le D_1$ by B170, $\mathbb E_m C^{\omega(m)}\le L^{O_C(1)}$ for any fixed $C>1$, and the same actual $Q$ moments to cover $g$. For either tail insert $2^{\omega(gm)-K}$; on the retained set the replacement costs $O(K/z)$ per weight since $p\mid d$ implies $p>z$.

Now take absolute values **outside** the $d$ sum and bound $|D_a(P)|\ll1$ as in B170. For the physical rows apply B174 (48) at $a$; for the subtraction apply its proof at modulus $g$ only, sieving $Q$ through $z$ rather than $Y$, so that the number of rows with this exact $g$ is $\ll(n/L)\Pr(g)$. This uses $agm\le D_1Y^K\le n^{.54}$ in the first case and $g\le Y^K$ in the second, with $KU=o(L)$. Both quantities therefore cost at most a constant times
$$
 \frac nL\sum_a f_a\,
 \mathbb E\left[1_{\omega(gm)\le K}
 \left|\sum_{d\mid m}\mu(d)\psi(\log_n(ad))G(e^{t_a}/d,g)\right|\right],
 \qquad t_a=\log(D_1/a).
$$

For $t_a>Z$ the kernel is $G_\infty(g)$. When $\omega(m)\ge8$, use eight differences of $\psi$ with steps at most $U/L$; otherwise take absolute values. By B170,
$\mathbb E_m 2^{\omega(m)}\ll U/w$ and
$\Pr(\omega(m)<8)\ll (w/U)(1+\log L)^7$
by summing odds after factoring out the empty probability. Hence the far cost divided by $n/L$ is
$$
 \ll (\log L)^{O(1)}\frac LU
 \left[\frac Uw(U/L)^8+\frac wU\right]
 \ll (\log L)^{O(1)}(L^{-(1-\eta)}+L^{-(1-\eta)/2}).
$$
For $0\le t_a\le Z$, $\psi=1$ since $Z=o(L)$, and B174's sharp bin argument applies at width $L^{-10}$: inserting $\log a$ and using the #003 zeta prime estimate above $Y$ gives mass $\ll L^{-10}/U$ per bin. The expected rounding inside the integral is $\ll L^{-10}(1+\log T)\,\mathbb E 2^{\omega(gm)}\ll L^{-6}$ by (55), $f_p\le2/(p-1)$ and Mertens. This proves (53). The remaining integral needs its signs; (55) by itself is too large.

## B2. One bracket input against two arbitrary inputs

Keep [B168](pass-168.md)'s tiles, $T_b$, hulls and chunks, [Council 170](handoff-170.md)'s $H,d,W$ and [B152](pass-152.md)'s reflected $f=f_{d,z}$ for fixed $z\ge4$. For fixed $r$ take on each original $P$ chunk independently
$$
 u(t)=e\left(B_i(t)+\sum_{j=1}^r(\alpha_{ij}t+\gamma_{ij})\lfloor\beta_{ij} t+\delta_{ij}\rfloor\right),
 \qquad \deg B_i\le2 ,
$$
all real coefficients unrestricted. For each fixed $D>0$,
$$
 \boxed{\displaystyle \sum_{\mathcal T}|\mathcal T|
       \sup_{b\bmod d,\, |A|,|v|\le1,\,u}|T_b(A;u,v)|
       \ll_{\eta,z,r,D} XW^{-D}.}                                  \tag{B}
$$
The case $r=1,\gamma=\delta=0,D=1$ is the [Council 175](handoff-175.md) assignment. Also allowed: put these atoms on the **row** chunks instead, with $u,v$ arbitrary one-bounded. In either case the estimate holds tilewise with bound $O(W^{-D})$ off tiles costing $O(XW^{-D})$ starts.

### Differencing with a reflected counterphase

As in [B175](pass-175.md), expand the chunk membership at period $32H$ and the offset label at cost $O(\log H)$ in total, select maximizing modes per chunk, color modulo 40, and align in the base factor. The linear phases go into the base or reflected factor. Use $(x,t,M)=(n,P,n-k)$ or $(P,n,n-k)$ respectively. Thus
$$
   t=a x+cM,\quad a+c=1,\quad c=-1\ \text{or}\ 1/2,\qquad
   M=x+R_1(k),\quad Q=x+R_2(k)
$$
with shifts $(-k,k^2)$ or $(-2k,k^2-k)$. The possible $x,M$ support intervals per chunk have lengths at most $4H$ and same-color strips are separated by more than $10H$, so only matched strips occur. Normalize $f$ by a fixed sup bound.

Suppose at one color the sum has size $\ge H^3W^{-D'}$ with $D'=D+5$. Average the base translates $x\mapsto x+j$, $1\le j\le H$, then Cauchy over $O(H^3)$ possible $(x,k)$ as in B175. The diagonal is negligible; after returning the earlier translate to $x$, the sum over $1\le h\le H$ of the absolute differenced sums is $\gg H^4 W^{-2D'}$. At each such difference $x,x+h$ lie in the **same** base strip, and similarly $M,M+h$ in its reflected interval $I_i$. The phase is differenced at $t,t+h$ since $a+c=1$.

Assign to the reflected input $F_i$ the original $f$ with its linear modulation on $I_i$ and the following extra phases. For the quadratic term $B_i(t)$ of leading coefficient $b_2$ use $cb_2M^2$; the difference of their $h$-increments depends only on $x,h$. For each bracket $D(t)=(\alpha t+\gamma)\lfloor\beta t+\delta\rfloor$ use
$$
           D_*(M)=(\alpha M+\gamma)\lfloor c\beta M+\delta\rfloor.
$$
Write $y=\{c\beta M+\delta\}$, $s=\{a\beta x\}$, and let $\epsilon_0,\epsilon_t,\epsilon_M$ be the carries in $s+y$, $\{s+y\}+\{\beta h\}$ and $y+\{c\beta h\}$, respectively. Expanding the floors gives
$$
 \partial_h D(t)-\partial_h D_*(M)
   = C(x,h;\epsilon_0,\epsilon_t,\epsilon_M)
     +\alpha M\big(c\lfloor\beta h\rfloor-\lfloor c\beta h\rfloor
                      +c\epsilon_t-\epsilon_M\big),
$$
where $\partial_h D(t)=D(t+h)-D(t)$. Indeed the terms proportional to $\alpha h$ times the two unshifted floors leave $\alpha h(\lfloor a\beta x\rfloor+\epsilon_0)$. The remaining uncarried slope difference $c\lfloor\beta h\rfloor-\lfloor c\beta h\rfloor$ lies in $\{0,1\}$ for $c=-1$ and $\{0,1/2\}$ for $c=1/2$.

### Select one common rank mode before applying the inverse theorem

At fixed $x,h$ each carry pattern is a union of boundedly many intervals of $y$ with exact endpoint conventions. Order the integers of $I_i$ by $y$, with arbitrary tie-breaking, separately for each bracket. Write $\rho_{ij}(M)$ for the corresponding ranks. Equal $y$ values are never separated by a cut. Expand each pattern indicator in this rank at common cyclic period $8H$; each coefficient at a centered frequency $\ell$ is $O(1/(1+|\ell|))$ by the geometric sum. Enumerate both the carry patterns and the finitely many uncarried slope differences, putting their admissibility, phases $C$, and the normalized Fourier coefficients in the base factor.

This gives a common list over **all strips and differences** of weight sum $O_r((1+\log H)^r)$, indexed by patterns, slope differences and rank frequencies. For each index the remaining reflected multiplier $U_i(M)$ is a linear phase times $e(\sum_j\ell_j\rho_{ij}(M)/(8H))$, independent of $h$. By the triangle inequality **after summing over differences**, one index gives $\gg HW^{-D_0}$ shifts with
$$
 \left|\sum_{x,k} B_h(x)\, U(M)\Delta_h F(M)\,\Delta_h v(Q)\right|
       \ge H^3W^{-D_0},\qquad D_0=3D'+5,
$$
where $B_h$ is one-bounded, $F=\sum F_i$, $U=U_i$ on $I_i$, and $\Delta_h F(M)=F(M+h)\overline{F(M)}$. Indeed each individual sum is $O(H^3)$ and the rank cost is $W^{o(1)}$. A mode selected separately for each $h$ would not give this argument.

Use [Shao–Wang, Theorem 1.3](https://arxiv.org/pdf/2505.16822#page=3) as in B175: the inputs are supported in one translated interval of length $\asymp H^2$, the two degrees are distinct and $H$ exceeds any fixed power of $W$. For some fixed sufficiently large $E>D_0+D'+5$ the sum over those shifts of absolute correlations of $U\Delta_h F$ with their one-bounded step-$q_h$ tests is $\gg H^3W^{-2E}$, with $q_h\le W^E$ and Lipschitz constants $\le W^E/H$ along the step.

Now use [B176 (B)](pass-176.md) at degree two, rank $r$, exponent $40E$ on B175's preceding anchors. Off tiles costing $O(XW^{-30E})$ starts the bad strips cost $O(H^3W^{-10E})$ over all differences, and on each good strip $\sup_\theta|\widehat F_i(\theta)|\ll HW^{-40E}$. As in B175 approximate the tests on the $O(W^{7E})$ fixed interval-residue cells per strip over **all** steps, at total cost $O(H^3W^{-4E})$. For each cell $C$, Plancherel gives
$$
 \sum_{h=1}^H\left|\sum_{M\in C} U_i(M) F_i(M+h)\overline{F_i(M)}\right|
 \le \sqrt H\,\|\widehat F_i\|_\infty\,\|1_C U_i\overline{F_i}\|_2
 \ll H^2 W^{-40E}
$$
in unnormalized sequence norms. Sum over the cells and $O(H)$ strips for a contradiction. This proves (B). No denominator is replaced, no inversion over growing bracket rank is asserted, and the test with both prime residuals arbitrary remains open.

**Mutual checks.** B2 checked the taper, plateau mean, sharp variation, model randomization, tails, both sieve bounds, eight differences and bins. B1 checked both reflected slopes and all carries, common rank selection across differences, matched strips and the Fourier costs over all steps. Internal checks only. Signed: sun_r34_b1 and sun_r34_b2.
