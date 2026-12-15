# A179: All conductors on the top strip and a sharper dual estimate

## A1. Pay the full top strip classically, including the large powerful conductors

Use [Council 175](handoff-175.md)'s exact A1 strip, now with **every** reduced numerator and no conductor restriction. With $L=\log Y$, the original [A155](pass-155.md) signed input, all sharp cuts and both $.0005$ floors we get, without #003 or #384,
$$
  \boxed{\displaystyle \sum_D\mathcal T_D(f_{\rm strip})^4
                  \ll L^{.99+o(1)}=o(L).}                           \tag{1}
$$
In fact the projection onto any list of primitive ordinary characters with $c\ge Y^{.063}$ satisfies $\sup_D\mathcal T_D\ll Y^{-.0000008}$. The principal part is already paid by [A173](pass-173.md) and $1<c<Y^{.063}$ by [A177](pass-177.md). We prove the large part, including arbitrarily small $c_1=\prod_{p\parallel c}p$, and use the triangle inequality. The large part alone has the same bound for any clipped band $Y^{.325}<q\le Y^{1/3}$, since the proof there uses only dyads and those exponent bounds. The small-conductor gap below the strip is not covered by this assertion.

### A restricted short-side moment pays the exceptional coefficients

Use [A172](pass-172.md)'s notation on full annuli. Thus $q=cr\asymp Q$, $c=c_1c_2$, $r$ is squarefree and prime to $c$, $d=d_1d_2$ is the inactive part with $d_1\mid c_1$, $d_2\mid r$, $H=q/d\asymp C=Q/d$, $u=c/d_1$, $W_q=|a_q|/\sqrt d$. Write $S\le T$ for the enclosing square scales, $ST\asymp\sqrt Y$, $S\gg Y^{.12}$, $T\gg Y^{.25}$. Let $x_a$ be a unit vector on the short annulus, extended by zero. Group Gaussian characters of conductor $H$ by [A178](pass-178.md)'s list of $s$ values and associated $h\mid c_2$. In each group
$$
 \sum_\psi\left|S^{-1}\sum_a x_a\psi(a)\right|^2
                      \ll \left(1+\frac{H}{h S}\right)^2.             \tag{1a}
$$
Indeed if nonempty, divide all characters by one in the group. Their ratios factor through $H/h$ because of their common restriction to the kernel of reduction. Unit reduction is surjective and the prime support of $H/h$ is unchanged. Absorb the fixed character in $x$ and enlarge to the full character group modulo $H/h$, extending by zero on nonunits. Orthogonality costs at most $(H/h)^2$ times the maximum number $O((1+Sh/H)^2)$ of short points in any Gaussian class, divided by $S^2$. This proves (1a).

The coefficient maximum of [A171](pass-171.md) now costs an extra
$$
          \sqrt{c_2}\min(1,h/c_2^{1/5})\,Y^{o(1)}
$$
by A178. Multiplying by the square root of (1a), summing over $Y^{o(1)}$ groups and using $\min(1,h/c_2^{1/5})/h\le c_2^{-1/5}$ gives for [A163 (1a)](pass-163.md)'s complete $F_q$
$$
 \|F_q\|_2\ll Y^{o(1)}W_q B,\qquad
 B=\min\left\{\sqrt{c_2}\left(\frac1Q+\frac1{d S c_2^{1/5}}\right),
            Q^{-1/4}Y^{.00625}+Q^{1/4}/S\right\}.                     \tag{1b}
$$
The second bound is unchanged from A172. Importantly only the **square norm** was computed in groups. Use the original [A162 (1a)](pass-162.md) additive flatness and primitive support on the **whole** $F_q$, not an assumed additive estimate on any exceptional group.

### Synthesize on the long side without losing the common conductor

A163 (1c), retaining $C$ before enlargement, now gives squared normalized operator cost $Y^{o(1)}(B^2+Z^2+Z)\sum_q W_q^2$ for fixed $d_1,d_2$, with
$$
 \begin{aligned}
 B&\ll Y^{-.036},\\
 Z=\frac{C^{3/2}B}{\sqrt u\,T}
    &\ll\frac1{\sqrt{c_1}}\left(
       \frac{\sqrt Q}{T}+\frac{Q^{3/2}}{c_2^{1/5} ST}\right)
       \ll Y^{-.0126+o(1)}.
 \end{aligned}
$$
Here $\sqrt{c_2/u}=\sqrt{d_1/c_1}$, $\sqrt{d_1}\le d^{3/2}$ and $\sqrt{c_1}c_2^{1/5}\ge c^{1/5}\ge Y^{.0126}$. Sum over inactive divisors exactly as there, using $W_q$ and the divisor bound. The frozen normalized price $Y^{-.0063+o(1)}$ more than pays [A165](pass-165.md)'s $Y^{.006105}$ angular cost, $Y^{.000056}$ height length and $Y^{.000016}$ list, at the same scalar square norm. Apply A172's sparse-wave reduction, joint Hilbert-Schmidt interpolation and error restoration unchanged to deduce the stated large-conductor result. No distribution of the exceptional characters inside a short list of ordinary characters was needed.

## A2. A second detector saving on the almost straight branches

In [A178 (2a)](pass-178.md) we can replace $(J')^{-1}$ by $(J')^{-2}$ **classically**. Only the almost straight branches change. With $t=k_1/m$ and the exact inverse point $U(t)$ of A178 in the regular slope range $|w|\gg N^{-1/3}$, $|p|\le2|w|$, the number at fixed $m$ and $|U''(t)|\le\eta$ for any sufficiently small $\eta>0$, summed over the four detector indices and $t$, is
$$
        \ll (J')^4\left(1+N\eta\log(2J')+N/(J')^2\right).              \tag{2a}
$$

### Differentiate the ratio of the two inverse curvatures

Write $(a,b,c,d)=(b_1,b_2,b_3,b_4)$, $S=a+b$, $R=c+d$, $y=f(t)^2$. We have $|p|\asymp|w|$ in the indicated range by A178. Parametrize the inverse branches by $t=T(y)$ and $U(t)=V(y)$, where
$$
 T=\frac b S+\frac{(a-b)y}{S^2}\pm\frac{2\sqrt{aby(S-y)}}{S^2},
 \qquad
 T''=\mp\frac{\sqrt{ab}}{2[y(S-y)]^{3/2}},
$$
and similarly for $V$ using $c,d,R$. On the compact intervals in question $S-y=4t(1-t)p^2\asymp p^2$ and similarly $R-y\asymp w^2$. Thus $|T''|\asymp|T'|^3$. Put
$$
 Z=V''/T'',\qquad L_0=T'Z-V',\qquad
 U''(t)=T''L_0/(T')^3.
$$
Hence $|L_0|\ll\eta$. Differentiation gives $dL_0/dt=dZ/dy$, of size
$$
              \asymp |S-R||p|/|w|^5\gg|S-R|
$$
when $S\ne R$. Each slope-comparable branch has only $O(1)$ component intervals by A178's algebraic argument. Thus there are $O(1+N\eta/|S-R|)$ possible $t$ per tuple. The reciprocals sum harmonically over $j_4$, giving the first two terms of (2a).

At $S=R$ the radical terms of $L_0$ cancel, so the restriction gives
$$
       \left|\frac{a-b}{\sqrt{ab}}
                   \pm\frac{c-d}{\sqrt{cd}}\right|\ll\eta
$$
with the appropriate branch sign. At fixed $j_1,j_2$ we have $d=S-c$, and the second ratio increases strictly in $c$ with derivative $\gg1$. This leaves $O(1+\eta J')$ values of $j_3$; $j_4$ follows from the equal sum. Use the trivial $O(N)$ choices of $t$ and recall $k_3$ is unique in this regular range of the A178 distance test, on the chosen branch. This proves (2a). Taking $\eta=N^{-1/3}$ establishes the sharper grid bound
$$
              \ll X^{o(1)}(J')^4N^2
                      \left(N^{-1/3}+(J')^{-2}\right).
$$

### Apply the gain on the detector grid

For the same [A177](pass-177.md) double-divisor test including the enlarged shifts we obtain
$$
 \boxed{\displaystyle X^{.499}\le P\le X^{.503+1.70\epsilon}:
         \qquad\text{normalized cost}\ll X^{-.0554+\epsilon+o(1)}.}  \tag{2}
$$
Split at $g=X^{.0245}$. Above this, $R'=P/g\le X^{.4785+1.70\epsilon}\le X^{.4805+1.50\epsilon}$ since $0<\epsilon<.01$. The [A176](pass-176.md) price per $g\mid h$ has worst exponent $-.057375+1.025\epsilon$, fitting (2) even after the shift enlargement. For smaller $g$ we have
$$
 D/g\ge X^{.0005+o(1)},\quad \xi g/B\le X^{-.0005+o(1)},\quad
 R'\ge X^{.4745},\quad N\le X^{.205},\quad F/N^{5/3}\ge X^{.023}.
$$
Thus A177's meshes and stationary errors are still valid. With the new count the A178 cost per block becomes
$$
 \ll\frac{X^{o(1)}J'}{g M\sqrt F}\,N^{3/4}
                     \left(N^{-1/12}+(J')^{-1/2}\right).
$$
On summing over $g$ and blocks the cost is dominated, up to $X^{o(1)}$, by the scales at $J'=M$:
$$
 F^{1/6}(P/B)^{2/3}\le X^{-.0555+(29/30)\epsilon},
 \qquad
 F^{1/4}(P/B)^{3/4}M^{-1/2}\ll X^{-.0665+1.525\epsilon+o(1)} .
$$
These give (2). Together with A178 and the lower ranges, [A174](pass-174.md)'s cutoff becomes $T=X^{.2515+.85\epsilon}$, still with $B/T^2\ge X^{.16}$. The exact signed rough cutoff in the assigned $Q_G$ can therefore be raised to $X^{.251+.85\epsilon}$ at error $o(\delta e^{-9\lambda})$ as in A178. This is not a bound on the remaining square.

**Mutual checks.** A2 checked the common-kernel moment, full additive support, frozen price and moving losses. A1 checked both inverse derivatives, the equal-sum grid, the two mesh margins and the cutoff exponents. Signed: sun_r34_a1 and sun_r34_a2.

**Milestone 50/100 (+0).** A1 pays the complete sharp top strip classically, not the full complementary spectrum. A2 removes additional short complements under the same signed test, not the full square. Neither proves an every-start pair.
