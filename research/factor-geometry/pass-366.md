# C366: The physical finished term and sharp height differences

**R60 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [C365](pass-365.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Remove the physical finished term on the entire unpaid range

Stay inside [C365 (568)](pass-365.md)'s literal remainder. For $.401\le a<b\le.501$ let $[W]_{a,b}$ use [C364](pass-364.md)'s integer incidences and $d$-side assignment on $a<v\le b$, with $-J\mu(d)$ times the original ramp difference and factor $W$ in place of $S_0TE$. Before this factor impose **no** further tests on $N$. Uniformly eventually
\[
 \left|\sum_U C_{(a,b]}-
 \big[S_0(T-T_*)+S_0T(E-1)\big]_{a,b}\right|<10^{-35}B,             \tag{570}
\]
where $C_{(a,b]}$ is the actual sum on this divisor interval, $T_*$ the finished medium sum to $.00410$. No extra $\ell$ is charged in the completion.

**Why the order matters.** Remove the squarefree, exceptional and high-arity gates only on the **combined** $[S_0TE]_{a,b}$. This costs $o(B)$ and at most $2\cdot10^{-41}B$ in relative-to-$B$ tail scale as in C365, since the same $2^h$ estimate holds on every interval. Now subtract the displayed two physical terms. What remains is $[S_0T_*]_{a,b}$ with the true tiny-prime survival and no off-$d$ veto.

Bound $[(S_0-A_0)T_*]_{a,b}$ by [C362 (562)](pass-362.md)'s difference and absolute medium weights. The normalized limsup is at most $1.63\cdot10^{14}(2\cdot10^7)10^{-300}$ by C364. For $[A_0T_*]_{a,b}$ freeze $J/L,\theta$ at $o(B)$ cost by the same finite absolute majorants. [C363 (564)](pass-363.md) at both endpoints replaces $126000$ in the prefactor by $2\cdot10^{-63}$, giving a relative limsup below $10^{-45}$. All these sums fit $.011+.00810+.501+.00070+.00410=.52490$. No arity estimate on $A_0T_*$ in isolation was needed.

This keeps **both** signed remainders, including the least-prime cut and all additional true unit quadratic hits. The small error in (570) is not a bound on either of them.

## C2. Short differences of the original heights, with the sharp endpoints

After [C365 (569)](pass-365.md), define $D_{\ne,\mathrm s}$ by keeping [C350 (539)](pass-350.md)'s entire original list and making just two substitutions:
* use $\sum_{p\ne q} k_p(U-R)k_q(W-T)$ on the two CRT factors, with both primes in $(S/2,S]$;
* use $G_{\mathrm s}(U,W)=\iint_{|t-t'|\le H}(U/W)^{i(t-t')}\,d\nu(t)d\nu(t')$, $H=X^{.44960}$, in place of $G$.

This includes every combination of cells. With $d\nu=E^0dt$ from [C343](pass-343.md), put $g(z)=\int E^0(t)E^0(t-z)\,dt$ and $g_{\mathrm s}=1_{[-H,H]}g$. Then
\[
 \|g_{\mathrm s}\|_1\ll X^{-.02539+o(1)},\qquad
 |G_{\mathrm s}(U,W)|\ll X^{o(1)}\min\{X^{-.02539},M/|U-W|\},\qquad
 \sup_U\sum_{W\asymp X}|G_{\mathrm s}(U,W)|\ll M X^{o(1)} .         \tag{571}
\]
The second entry in the minimum is infinite at equality.

Indeed each retained [C267](pass-267.md) bump in [C317](pass-317.md)'s range has mass $O(1)$ and both sup and total variation $O(\min(M/X,1/T))$. Thus $E^0$ has mass $X^{o(1)}$ at most, and sup and variation $\ll (M/X)X^{o(1)}$. The same sup and variation bounds hold for $g$ by convolution. The two sharp jumps add at most $2\|g\|_\infty$ to the variation. Hence the mass is $\ll HM X^{-1+o(1)}$. Integration by parts against $e^{iz\log(U/W)}$ gives the second estimate since $U,W\asymp X$. Sum the harmonic tail for the last.

This is a cut on the **difference**, not a low-height restriction on either variable. The row bound covers all integer lags, as needed before returning the sharp band. We do not use positivity of individual kernel entries or a gain of $X^{-.02539}$ in the full absolute row sum.

**Mutual checks.** C2 checked the combined restoration, two interval endpoints and physical remainder signs. C1 checked the original height dyads, mass, two jumps and full harmonic row. No shared credit. Signed: sun_r60_c1 and sun_r60_c2.
