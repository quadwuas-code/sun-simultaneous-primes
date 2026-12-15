# B179: Pair on the wheel and descend a resonant quadratic-output bracket

**R34 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** We use the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. The two sections have separate notation.

## B1. Pair on the wheel itself, then expose a single harmonic kernel

For every fixed $0<\eta<1$ in [B176 (52)](pass-176.md), with $\sigma=(3-2\sqrt2)/2$, we obtain
$$
 |\mathcal R(z,T)|\ll \frac nL L^{-(1-\eta)/16}=o(LW_A).             \tag{58}
$$
Thus the signed bulk transfers to **every fixed** such stretch, not only $\eta=.03$. This does not extend to a fixed power of $n$. Write
$$
 F(t)=\sum_{r\le e^t}\frac{\mu^2(r)}{\varphi(r)},\quad
 \Delta_a F(t)=\sum_{d\mid a}\mu(d)F(t-\log d),\quad
 \tau_s F(t)=F(t-s).
$$
The sharp scalar also has the representation
$$
 \boxed{\displaystyle
 LS=\sum_{\substack{k\in I,\ P\ {\rm prime}\\(Q,\mathcal W)=1}}
 \sum_{(h,\mathcal W)=1}^{\rm squarefree}
    (1_{h\mid Q}-f_h)D_h(P)\psi(\log_n h) F(\log(D_1/h))
   +O\!\left(\frac nL L^{-(1-\eta)/16}\right).}                      \tag{59}
$$
Here $D_h(P)$ is [B171](pass-171.md)'s full marked weight. In particular the multiplier on the actual wheel survivors is now the ordinary **growing** harmonic kernel, not a bounded plateau. The two summands of the centering are both retained.

### The exact correction on the selected wheel primes

Keep [B177 (53)](pass-177.md)'s notation. For $g=1$, (55) and [B178 (57)](pass-178.md) at $v=w$ bound the integral expectation divided by $U$, including its probability, by
$$
 \ll V(z)(1+\log T)(\log L)(w/U)^\sigma
 \ll (\log L)^{O(1)}(w/U)^\sigma .
$$
For $g>1$ first replace $G(e^t,g)$ by $F_1(e^t,g)$ of [B171](pass-171.md) everywhere. Below $3\log T$ they agree; above it the pointwise error is $\ll w^{O(1)} C^{\omega(g)} L^{-3B}$ by [B172](pass-172.md). This fits even after summing $2^{\omega(m)}$ shifts on $\omega(gm)\le K$ for $B$ sufficiently large.

As $f_2=0$, all selected wheel primes are odd. We have the exact operator identity
$$
 F_1(e^t,g)=\mathcal C_g\Delta_g F(t),\qquad
 \mathcal C_g=\prod_{p\mid g}\left(1+\frac{\tau_{\log p}}{p-1}\right)^{-1}.
$$
Indeed remove the ordinary local factor by its geometric inverse and insert $1-\tau_{\log p}$ at every selected prime. The correction is a sum of translations with total absolute mass at most
$\prod_{p\mid g}(1-1/(p-1))^{-1}\le 1+\omega(g)$:
the $i$th smallest odd prime is at least $i+2$. The convergent series also acts pointwise on $F$ since only nonnegative delays occur.

By the ordinary harmonic expansion in B172, with fixed Rankin exponent $1/4$, $F(t)=t+c+O(e^{-t/4})$ for $t\ge0$ and an absolute $c$. Replace $F$ by $\widetilde F$ equal to this affine part for $t\ge400\log L$ and to $F$ elsewhere. The sup error $O(L^{-100})$ is negligible after the correction, all differences and integration: $(Z/U)(1+K)\mathbb E 2^{\omega(gm)}\ll L^4$. For the least $p\mid g$ write $s=\log p$. Then $\Delta_p\widetilde F$ vanishes on the left, is constant $s$ beyond $400\log L+s$, and has sup plus total variation $\ll s+\log L$ by monotonicity of the sharp part and the affine formula.

### Combine the unpaired primes with the outside pattern

Condition only on the least wheel prime $p$. Apart from the restriction on $\omega(gm)$, the remaining selections through $Y$ are independent with their original probabilities. On the restricted set bound the correction by $1+K$ times the **supremum over translated intervals** in (57); only then drop the restriction in this nonnegative bound. Thus no independence between the correction and the differences is needed. Apply (57) with
$v=\max(s,(\log L)^2)$ and input $\Delta_p\widetilde F$. Any extra selected primes between $p$ and $e^v$ can first be expanded into translations; the expected absolute cost is at most $\prod_{\ell\le\exp((\log L)^2)}(1+f_\ell)\ll(\log L)^4$. The conditional upper after division by $U$ is therefore
$$
          \ll(\log L)^{O(1)} (s+\log L)(w/U)^\sigma .
$$
The unconditional integral of $s$ over $g>1$ is $\ll(\log L)^3$ since $\Pr(g>1,s>t)\le V(e^t)\ll(\log L)^2/t$ for $(\log L)^2\le t\le w$, using B170. Combining the cases in (53) gives (58), since $3\sigma/4>1/16$. The same upper applies to the **physical formula (54)** restricted to $g=1$ after centering, not necessarily to a restriction of the initial $s$-sum before that step.

### Recover the bulk without identifying a primitive component with a divisor

In the first sum of (52) open $C_s$ with the same centering as B171, $s=hu$. Replace the lower condition $s>D_0$ by $\psi(\log_n h)$. The difference is supported on $h\le D_0$. Indeed, truncate
$1_{(Q,\mathcal W)=1}=\sum_{j\mid(Q,\mathcal W)}\mu(j)$ at $j\le T$; the tail after absolute expansion costs $O(nL^{-10})$ by B169's moment and $T^{-1/w}=L^{-B}$, just as in B176. For the remaining small-$h$ change use the centered discrepancy at moduli $hj,j\le D_0T$ with $(h,j)=1$; as in B171, grouping $hj$ costs only divisor powers, and the $u$ sum, model densities and $\mathcal W/\varphi(\mathcal W)$ cost fixed log powers. Weighted Bombieri-Vinogradov pays it. This includes adding terms with $s\le D_0$ under the taper; $h=1$ contributes zero.

Now $u\le n^{.033}$ carries no mark. B171's positive $u$ identity and B172's Perron comparison give the double sum in (59) with $F(\log(D_1/h))$ replaced by $(\mathcal W/\varphi(\mathcal W)) R_z(D_1/(hT^2))$, with negligible error. Add the already paid $g=1$ part of (54); formula (44), with its harmonic error for $D_1/h\ge T^3$, changes the kernel back to $F$. This proves (59) by (52) and (58). No estimate of the signed bulk follows just from the surviving row count.

## B2. Eliminate the resonant output by integer rotations

Return to the #003 extractor of [B177](pass-177.md). Its tilewise and aggregate (B) hold also with **one structured $v(Q)$**, specifically [B178](pass-178.md)'s atom at any fixed bracket rank $r$ and ordinary degree $s$, with $A,u$ arbitrary one-bounded. The same extension to [B172](pass-172.md)'s $W^C$ pieces, moduli and coefficient budget follows by its interval and residue expansions. The other two inputs need not be modeled.

### Price exact fractional parts on an integer interval

On $0\le t\le N=|J_Q|$, call a multiplier cheap if expressible by linear phases in $t$ of total coefficient mass $W^{O(1)}$, allowing absolutely convergent sums. For any affine $D(t)$ and any real $\xi$, the function $e(\xi\{D(t)\})$ costs $O(\log(2N))$ uniformly. Write $D(t)=at/q+\rho t+\delta$ with $(a,q)=1$, $q\le N$, $|\rho|\le1/(qN)$ by Dirichlet. The periodic $e(\xi\{at/q+\delta\})$ costs $O(\log(2q))$: in the permuted coordinate $at\bmod q$ there are at most two geometric pieces, with normalized Fourier coefficients $O(1/(1+\operatorname{dist}(\ell-\xi,q\mathbb Z)))$. Multiply by $e(\xi\rho t)$. Only $O(1)$ residue classes within $1/q$ of the seam can require correction. In each the number of wraps is constant on boundedly many intervals, each priced by cyclic Fourier expansion at cost $O(\log(2N))$ with the class condition costing one.

Thus $e(\xi\lfloor D\rfloor)$ is cheap too. Indicators of prescribed values of integer combinations of boundedly many such floors and $t$, **when the combination itself is bounded by $W^{O(1)}$**, are cheap by Fourier inversion modulo a larger integer exceeding twice this bound. Also $e(c\{D\}\{E\})$ is cheap for affine $D,E$ and $|c|\le W^{O(1)}$: smoothly cut off $e(cxy)$ outside $[-1,2]^2$ retaining $[0,1]^2$, periodize at four and expand. Up to two derivatives per coordinate cost $W^{O(1)}$, so integration by parts gives absolutely summable coefficients of that total order.

### Make the relation involve only floor slopes

Induct on $r$, keeping ordinary degree $\le\max(s,2)$. Rank zero is B172. For a putative large test apply B178 (B), normalizing $f$ by its fixed bound. In each pair $A=\alpha t+\gamma$, $D=\beta t+\delta$ first reduce coefficients modulo one, affecting only an ordinary quadratic phase. For each nonzero relation pair $(a_j,b_j)=g_j(c,d)$ with $g_j>0$ and $(c,d)$ primitive choose integers $x,y$ of size $W^{O(1)}$ with $xd-yc=1$. Replace $(A,D)$ by
$$
                   U=xA+yD,\qquad V=cA+dD .
$$
Zero pairs are unchanged with $g_j=0$. Modulo an ordinary quadratic phase and cheap multipliers, $e(U\lfloor V\rfloor)$ equals $e(A\lfloor D\rfloor)$. Indeed split by $\lfloor V\rfloor-c\lfloor A\rfloor-d\lfloor D\rfloor$, a bounded integer of size $W^{O(1)}$ whose contribution is then linear. Expand the rest and use
$$
 A\lfloor D\rfloor+D\lfloor A\rfloor=AD+\lfloor A\rfloor\lfloor D\rfloor-\{A\}\{D\} .
$$
The coefficient of $A\lfloor D\rfloor$ becomes $xd-yc=1$; for the two diagonal products use the same identity with equal arguments, noting $\lfloor A\rfloor^2\equiv\lfloor A\rfloor\pmod2$. All cheap multipliers are also cheap upon conjugation.

By B178, $\sum g_j V_j$ has slope $m+O(W^{O(1)}/H^2)$ for an integer $m$. Its constant is $W^{O(1)}$ by the preliminary reductions. Thus $l=\sum g_j\lfloor V_j\rfloor-mt$ is an integer of size $W^{O(1)}$ on the **entire** hull. Split by $l$ and relabel so $g_1>0$. On each piece,
$$
 \sum_j U_j\lfloor V_j\rfloor=
 \frac{U_1(mt+l)}{g_1}+\sum_{j>1}(U_j-g_j U_1/g_1)\lfloor V_j\rfloor .
$$
The rank has fallen by one, with new ordinary degree still within the bound. The total mass across the splits and linear modulations is $W^{O(1)}$; use the induction hypothesis with a sufficiently large fixed saving for a contradiction. This proves the assertion. It does not give uniformity in growing rank or control two unstructured prime residuals.

**Mutual checks.** B2 checked the odd-prime correction, affine tail, conditioning on the least prime, translated intervals, exponent margin and centered bulk restoration. B1 checked the displaced rational grid, fractional-part Fourier costs, determinant-one rotation, half-integral diagonal phases and whole-hull rank induction. Internal checks only. Signed: sun_r34_b1 and sun_r34_b2.
