# C375: Two unmet gates and an equivalent local energy test

**R61 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [C374](pass-374.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation. This is the fixed checkpoint, not a council.

## C1. 375 gate NOT MET: the actual quadratic portion of the upper shoulder

Keep [C371 (580)](pass-371.md)'s ordered $L_1$ and [C374 (586)](pass-374.md)'s actual assignment $d=ac$. Put $R=L_{\rm sh}(a<X^{.450})$. By [C372 (582)](pass-372.md) and (586), uniformly eventually
\[
 |L_1-R|<5.36\cdot10^{-10}B,\qquad
 |R|\ \stackrel{?}{\le}\ .000001999464 B .                           \tag{588}
\]
The latter is sufficient, **not** necessary. Neither $|L_1|\le.000002B$ nor the native $\sum_U C_{J_*}\le.000007B$ is established. No change to the $j=0,j\ge2$ complement is authorized by these partial prices.

**A concrete unpaid positive term.** Inside $R$ take $a=1$, $c$ a genuine prime, $.49890<x_c\le.49900$. Keep the original $q,k,P,Q,y,J,\theta$, true $\ell,f\mid y$ and every guard in (580), so $c\mid y$, $c\nmid P$, $c\notin\{q,\ell,f\}$. This sublist has not been priced at (588)'s scale. The fixed support and $\theta\ge1/2$ give $w_\theta(x_c)=1-x_c/\theta\ge.002$, while adding either mark kills the ramp. Thus $-\mu(c)$ gives a **positive** $J(1-x_c/\theta)$ for each ordered incidence. Let $Z_*$ count these incidences with the two distinct marks **unordered**, and let $R_{\rm other}$ retain every other term of $R$ with its sign. Both orders have the same shoulder and $J\ge L=\log X$ eventually. Thus the proposed $|L_1|$ gate would require
\[
        .004 L Z_* + R_{\rm other}\le .000002000536 B .
\]
This is only a necessary one-sided audit, not a cap on $Z_*$ alone; cancellation could occur. This identifies a genuine filtered sum, not evidence of any occupied site or lower bound on a named row.

Already $\log_X(q\ell f c)>.01003+2(.00805)+.49890=.52503$ before any low return. Direct summation of unit rounding errors by product size therefore misses $.52501$. In (584) the averaging length $A$ would be one: the Cauchy step cannot turn genuine roots of $Q$ at $c$ into a long sum of linear reciprocal phases. Neither a completed convolution nor the vanishing Lebesgue integral from C371 addresses these endpoint discrepancies. This is a failure to prove a bound, not a disproof of it.

**Freeze.** Audit only through 380. Do not apply (582) or (586) to the native slice by themselves or reprice the already paid $v\le.457$. Keep $-\sum_{U\cap\mathcal S} C_+$ once, the original $.000541B$ comparison (the $.000521B$ complement only if the slice is paid), nonadditive $.000108757B$, single $.00000024B$ return and independent $.72B$ true-prime test in [C370](pass-370.md).

## C2. Gate not met: an equivalent positive second moment on the whole band

Return to [C372](pass-372.md)'s full $R(E_*)$; neither (585) nor (587) is subtracted. Use [C374](pass-374.md)'s $D,f,f_p,b_p,B$ and take $\phi\ge0$. For $0<a<p$ let $T_{pa}$ be the additive Fourier multiplier
$\sqrt{(p-1)/p}\sqrt{\rho(D(\theta-a/p))}$ periodized on the circle; $\rho$ is even and nonnegative by [Council 330](handoff-330.md). Set
\[
 m_p(U)=\phi(U/X)\sum_{0<a<p}|T_{pa}f(U)|^2,\quad
 m=\sum_p m_p,\qquad m_B=\sum_{U\in B}m(U).
\]
With $L_* = X^{.58493+\gamma}$ we obtain
\[
 R(E_*)\ll_{\rm upper} L_* X^{o(1)}
 \quad\Longleftrightarrow\quad
                  \sum_B m_B^2\ll L_* X^{o(1)}.                   \tag{589}
\]
This does not posit a sign for the original individual terms.

**Commute the actual weights.** Write $T_p=\sum_a T_{pa}$. Disjointness gives $T_p^2 f_p=b_p$ and $T_p f_p=T_p f$. For $W(U)=\phi(U/X)U^{iz}e(yU/X)$, extended by zero off the cutoff, the commutator of multiplication by $W$ with $T_p$ has norm $\ll X^{.47521-\gamma}$. Indeed $\sqrt\rho$ is Lipschitz by $(\rho')^2\le2\|\rho''\|_\infty\rho$ (Taylor's inequality), so the multiplier has Lipschitz constant $O(D)$. Cut the Fourier transform of $W$ to distance $\Delta=X^{.47521}/X$ of zero with arbitrary-power error in $L^1$ by C374's differences. Partition frequency into equal arcs of length between $\Delta$ and $2\Delta$. This operator of bounded norm couples only adjacent arcs and the same arc. Replacing the multiplier by a constant per arc costs $O(D\Delta)$, as do neighboring constant differences by bounded overlap.

Thus commuting one factor in $\langle f_p,W T_p^2 f_p\rangle$ (first slot conjugated) costs $O(X^{.47521-\gamma}\|f_p\|_2^2)$. In $\langle T_p f,W T_p f\rangle$ distinct $a$ cannot couple except by the negligible tail. Consequently $H_p$ may be replaced by $\sum_U m_p(U)U^{iz}e(yU/X)$ with errors summing absolutely over $p$ to $\ll X^{.53521+o(1)}$ by C374. Their square costs exponent $1.07042$ against $g_l|\widehat I|$. Mixed terms fit $L_*$ by Cauchy with C372's $.58501+\gamma$ square. For these new masses the indexed subtraction costs $\ll\sum_p(pV)^2 X^{o(1)}$ by their global squares, also below target.

**Pointwise normalization and new returns.** In addition to $\sum_U m(U)\ll S^2V X^{o(1)}$ we have $\sup_U m(U)\ll X^{o(1)}$. Indeed the convolution kernel per arc is the corresponding modulation times $\sqrt{(p-1)/p}\,D^{-1}\widehat{\sqrt\rho}(d/D)$, of size $\ll1/(D+|d|)$ by Lipschitz continuity. On $|d|\le D$ and doubling shells up to $O(X)$ of scale $J\ge D$, the common coefficient square is $\ll1/J$ since $f$ is bounded. Sampling at all $a/p$ costs $\ll J+S^2\log X$ in square: the dual Gram rows obey this bound by geometric summation and spacing $S^{-2}$. Add shells in norm.

Now restore all $y$ and all $z$ on the **new** total mass square. The low $y$ piece costs exponent $.09468+2\gamma$ by total mass and the actual lag coefficient as in (583); high $y$ costs $.58492+\gamma$ by $X^{-.47508} X\sum_U m(U)^2$. The short $z$ part costs $.09461+2\gamma$ by mass squared and [C366](pass-366.md)'s $g_s$ mass. These are new errors, not reuse of old CRT payments. Fourier inversion gives the exact lag band on $m(U)m(W)G(U,W)$. Extend to all lags: below the lower edge use the pointwise bound times $O(X^{.52493})$ per row and total mass, above the upper edge use [C343](pass-343.md)'s rapid decay. Thus up to $O(L_* X^{o(1)})$ the return equals
\[
 \int g(z)\left|\sum_U m(U)U^{iz}\right|^2 dz .
\]
The upper by $X^{o(1)}\sum_B m_B^2$ follows from the harmonic block row. For the lower, one retained [C267](pass-267.md), [C317](pass-317.md) bump with $T\asymp X/M$ gives $g(z)\gg M/X$ for $|z|\le cX/M$ by positive overlap. Minorize by a triangle there. Its transform is nonnegative everywhere and bounded below by a positive constant for $|\log(U/W)|\ll M/X$ within one block, taking $c$ small. Since $m\ge0$ this proves (589).

**Freeze.** The pointwise and total bounds still give only $X^{.58501+\gamma+o(1)}$. The missing $.00008$ is a bound on simultaneous concentration of these genuine arc masses, not an inference from small $|y|$ or the fixed-$\ell$ estimate. The exterior prices hold, but the signed middle gate remains open. No right or far transfer.

**Mutual checks.** C2 checked the true ordered positive term, arithmetic price and failed return. C1 checked the multiplier commutator, individual arc squares, restored cuts and positive block comparison. Both gates freeze for audit only. No shared credit. Signed: sun_r61_c1 and sun_r61_c2.
