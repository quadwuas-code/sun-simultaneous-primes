# A177: The middle-conductor projection and the grouped detector

## A1. Pay all the middle ordinary conductors, and more

Use [Council 175](handoff-175.md)'s exact A1 test with fixed strip parameter $A_0>0$, original sharp signed input, both norm floors, all reduced numerators and the full displacement interval. For **any subset of nonprincipal primitive characters of conductor $c\le Y^{.12}$**, keeping all its lifts within the strip, the projection $\Pi$ satisfies classically
$$
 \boxed{\displaystyle \sum_D \mathcal T_D((\Pi\widehat f)^\vee)^4
                   \ll L^{.99+o(1)}=o(L).}                           \tag{1}
$$
In particular this pays the assigned middle interval, allowing powers in both the conductor and denominator. It makes no assertion about the complementary spectrum.

### Use one height for the entire remaining product

For the smoothed [A174](pass-174.md) coefficients, we claim
$$
              \sum_{1<c\le Y^{.12}}\ \sum_{\chi\bmod c}^* A_\chi
                         \ll (\log L)^{25}.                              \tag{1a}
$$
Here the maximum over $e\le Y^{1/3}$ and $.5\le s\le3$ is **inside** each $A_\chi$. Work on one population and total prime count at a time. For $f_0(ej)$ remove the prime weights of $e$ with multiplicity. This leaves a bounded coefficient including $\chi(e)$, a prescribed prime count of $j$ between 1 and 24, and the product cutoff $\psi(j/X)$ with $X=Y/e\ge Y^{2/3}$. Indeed no count zero can reach the support. Insert an additional smooth upper cutoff in each remaining prime, equal to one through $Y^{1.01}$ and zero beyond $Y^{1.03}$, smooth on the exponent scale.

Use $j^{-1}$ on the arithmetic side and $g_s(v)=v\psi(v)K_V(s-v)$ on the analytic side, so $j^{-1}g_s(j/X)=X^{-1}\psi(j/X)K_V(s-j/X)$. Before reimposing the product cutoff, the Dirichlet polynomial is the coefficient of the prescribed power of $z$ in
$$
 \exp\left(\sum_{r=1}^{24}\frac{z^r}{r}\sum_p
          \xi(p)^r\chi(p)^r p^{-r+irt}\right),
$$
where $\xi$ includes the upper cutoff. This follows by expanding the individual geometric series, so equal primes, including primes in $e$, incur no deletion error. Insert an upper cutoff on each $p^r$ identically one through $Y^{1.01}$ and zero after $Y^{1.03}$; only products $j>2Y$ are changed, hence nothing on the original support after full Mellin inversion.

Partition each slot smoothly into a fixed finite number of intervals in $\log_Y(p^r)$ of width at most $.0005$, lower endpoints $a_i\ge .04$. These are [A176](pass-176.md)'s weights, including the prime floor transition of relative width $L^{-100}$. For every box meeting the actual product range,
$$
              b=\sum_i a_i\ge 2/3-24(.0005)>.654.
$$
Discard other boxes before truncating the Mellin integral. At the **common** height $t$, put $m_i=b/a_i$. Since $2.5(2(.12)+.0125)=.63125<b$ and $\sum_i1/m_i=1$, Holder and A176 give
$$
 \sum_\chi\int_{|t|\le Y^{.0124}}\prod_i|D_i(\chi,t)|\,dt
                         \ll L^{-1}(\log L)^{\sum_i1}.
$$
The displayed logarithmic exponent is the slot count, at most 24. After including the Mellin transform of $g_s$ this gives (1a). Indeed that transform is $\ll\log L$ uniformly in $s,t$ by A174's sinc estimate and has negligible tails beyond $Y^{.0124}$ by repeated integration by parts since $V=Y^{.012}$. All polynomials have bounded absolute coefficient sums by Mertens at the fixed prime floor. The scale $X$ introduces only a unit phase. There are boundedly many lists and boxes even after dropping the restriction that the box reach this particular $X$, retaining just $b>.654$. This proves the claimed uniformity.

### Return to the actual projection

First use the sparse reduction [A164 (1a)](pass-164.md) on the chosen subset, paying a power for omissions and for repeated or noncoprime lifts using the original rough support. On the at most $Y^{.000016}$ retained characters smooth only as in A174, at normalized squared cost $O(L^{-100})$ by orthogonality. For the remaining $q=cr$, $(c,r)=1$, $r$ squarefree, the exact A174 (1a) formula holds and
$$
        \sum_{\chi\ {\rm retained}}(A_\chi+Y^{-.005})
                                      \ll (\log L)^{25}.
$$
Apply [A175](pass-175.md) separately to each such $\chi$. Its transfer error uses only $r\le Y^{1/3}$ after removing the single factor $\overline{\chi(P)}$ in absolute value. In its least-prime pairing exclude the primes of $c$ as there: if the output shares one it vanishes, and the harmonic correction estimate only requires the excluded index to be polynomially bounded. There are still boundedly many rough marks per $r$. In the economical-edge argument all divisors in the enlarged support strip now lie between $Y^{.21}$ and $Y^{.34}$ for large $Y$, since $R_1=Y^{1/3}/c$ and $R_0=R_1/L^{A_0}$. In [A168](pass-168.md)'s Bonferroni proof the plane mesh requires only the same upper bound, and the integer dyad errors use moduli of size and number $Y^{o(1)}$, negligible also at this lower bound. The number of dyads remains $O(L^{.02})$. Nothing in the three-corner bound involves $c$.

Thus A175 costs $(A_\chi+Y^{-.005})^4L^{.99+o(1)}$ per character in fourth powers. Sum by the triangle inequality in the aggregate fourth norm, and restore the omitted arc errors by injectivity and bounded product multiplicity as in [A165](pass-165.md). This proves (1), with neither #003 nor #384.

## A2. Group the detector before differencing the dual frequencies

For [A174](pass-174.md)'s double-divisor test, with the joint coefficients of [A172](pass-172.md), we get **classically** for $0<\epsilon<.01$
$$
 \boxed{\displaystyle X^{.462}\le P=N_1N_2\le X^{.485+1.2\epsilon}:
       \qquad\text{normalized cost}\ll X^{-.056+\epsilon+o(1)}.}         \tag{2}
$$
This includes the larger shift range $0<h\le D X^{.00001}$ used in the positive square. Unlike [A176](pass-176.md), do not take absolute values before summing detector frequencies.

Keep $g=(d,d')\mid h$, $R'=P/g$, $\ell=[d,d']\asymp R'$. At $g>X^{.01}$ apply A176's proof per $g\mid h$: $X^{.40698}\le R'\le X^{.475+1.2\epsilon}$ suffices for its spacing and derivative margins. The price $X^{o(1)}(KM)^{1/4}(R'/B)^{3/4}$ per divisor of $h$ fits (2) even paying the extra $X^{.00001}$.

### Common linear twist, different detector modes

Take $g\le X^{.01}$. Group the nonconstant frequencies $j$ of the detector by sign and $|j|\asymp J'$, conjugating if necessary so $j>0$. Put
$$
 F=KJ',\quad N=FR'/B,\quad s=\ell/R',\quad a=x/X,\quad b=|j|/J',
 \quad v=k/N,\quad r=h/D,\quad u_0=\sqrt{a\cdot b\cdot s/v},
$$
and apply Poisson in $n$ as in A176. Extract the factor $F^{-1/2}/M$ besides $B/\ell$. The retained dual sum, at either carrier sign, becomes
$$
 \sum_{j,k} A_{jk}(s,r)\,
     e\left(2F\sqrt{abv/s}\ \pm\frac{\xi Dr}{2\pi B u_0}+\alpha k\right).
                                                                    \tag{2a}
$$
The twist $\alpha$ can depend on the pair and shift but is common to all $j$. The amplitudes are smooth in $s$ on a fixed compact positive range and Schwartz in $r$, with fixed derivative costs $X^{o(1)}$. Include the bounded normalized detector coefficients, the stationary factors and a smooth cutoff on $|r|\le2X^{.00001}$ equal to one on the needed interval.

Indeed $\xi |h|/B\le X^{.031}$, so replacing the logarithm in the carrier by $h/(Bu)$ costs $O(X^{-.5})$ in the phase. The shift of the critical point from $u_0$ is $O(X^{.031}/F)$ and changes the phase from the displayed evaluation by $O(X^{.062}/F)$ and the leading amplitude by $O(X^{.031+o(1)}/F)$. The stationary remainder costs $O(X^{o(1)}/F)$ per term after extraction by A176. These errors are negligible even with absolute summation over both indices: $N\le X^{.182}$, $J'\le M$ and $F\ge X^{.32}$.

### Sample in both the lcm and the shift

Write $W=J'N$. Split the sum (2a) by the dyad containing the integer $|j|k\asymp W$, with only boundedly many dyads. At fixed $g$ bound the multiplicity of $\ell$ by $X^{o(1)}$ and take the supremum over $\alpha$ in (2a). Average the absolute value over $\ell\asymp R'$ and $h\in g\mathbb Z$, dividing by $R'D/g$. To apply Holder use a smooth compact majorant for the $s$ range and weight $(1+r^2)^{-2}$ for the shifts, absorbing the reciprocal in the amplitudes. These have bounded normalized mass; the resulting fourth moment dominates the fourth power of the desired average up to constants. For each $s,r$ the fourth power of the supremum in $\alpha$ costs at most $O(N)$ times the fourth integral over $\alpha\bmod1$, by Cauchy on the Fourier coefficients of the square and Parseval.

Expand this integral; the indices obey $k_1+k_2=k_3+k_4$. In each term Poisson on the meshes $1/R'$ in $s$ and $g/D$ in $r$ leaves the continuous integral up to arbitrary power savings. Indeed $F\ll X^{-.06}R'$ and $\xi D/B\ll X^{-.01}D/g$; also $D/g\ge X^{.015+o(1)}$. In the $s$ direction phase derivatives cost $O(F+\xi |h|/B)=O(F)$ and in the $r$ direction only $O(\xi D/B)$, with mixed derivatives obeying the same bounds after differentiation in $s$. Repeated integration by parts pays all nonzero modes including their sum.

In the continuous integral put $r=r'\sqrt s$. The entire carrier phase becomes independent of $s$. Integration by parts in $s$ now costs, per term,
$$
 X^{o(1)}\left(1+F\left|\sum_{i=1}^4 \pm\sqrt{b_i v_i}\right|\right)^{-2}
$$
with signs $++--$. Only now drop the equality on the $k_i$. Each product $|j|k$ has $X^{o(1)}$ representations. [Robert and Sargos, Theorem 2](https://perso.univ-st-etienne.fr/rool6510/robert-2006-crelle.pdf#page=12), with exponent $1/2$, bounds the number of quadruples in a common product dyad with the absolute sum $\le U/F$ by $X^{o(1)}(W^2+UW^4/F)$. Sum dyadically from $U=1$ with the inverse-square weight.

Restore the Poisson prefactors, fourth root and shift normalization. At this $g$ and detector block the price is
$$
 \begin{aligned}
 &\ll \frac{X^{o(1)}}{g M\sqrt F}\left(N(W^2+W^4/F)\right)^{1/4}\\
 &\ll \frac{X^{o(1)}J'}{g M}\left(
    \frac{F^{1/4}}{\sqrt{J'}}(R'/B)^{3/4}
             + F^{1/2}(R'/B)^{5/4}\right).
 \end{aligned}
$$
Sum over $g$ and the blocks, dominated up to logarithms by $J'=M$. At the upper endpoint the first exponent is $-.080+1.15\epsilon$, the second $-.05625+\epsilon$. This proves (2).

Consequently A174's estimate on $Q_G(C_T)$ extends to $T=X^{.2425+.6\epsilon}$: for $P<X^{.462}$ apply A172 as in A174, and for the constant square $B/T^2\ge X^{.183}$ suffices. By A176's rough replacement the cutoff in the actual signed unmarked convolution can be raised to $X^{.242+.6\epsilon}$ in the assigned square up to $o(\delta e^{-9\lambda})$. This still does not pay the square.

**Mutual checks.** A2 checked the harmonic normalization, complete symmetric identity, common-height exponents, suprema and economical-edge support. A1 checked the two mesh margins, stationary phase replacement, carrier rescaling, Robert-Sargos counting and resulting prices. Signed: sun_r34_a1 and sun_r34_a2.

**Milestone 50/100 (+0).** A1 pays the requested classical projection, not all remaining frequencies. A2 pays larger complementary divisors in the actual signed test, not the remaining packet square. Neither proves an every-start pair.
