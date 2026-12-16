# C357: A one-coordinate concavity gain and odd-cell coherence

**R59 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [C356](pass-356.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. A separate-concavity gain without ordering the other two factors

Extend [C356 (550)](pass-356.md)'s $\mathcal T$ symmetrically to the positive quadrant. Set
\[
 A(x,y,z)=\min\{\mathcal T(x,y),\mathcal T(y,z),\mathcal T(z,x)\}.
\]
This equals $\mathcal T$ on the two smallest inputs and is separately concave in **each unsorted log**. Indeed, if $f$ is the even unimodal density of C356's $Z$, differentiation off the diagonal gives
\[
 \partial_x^2\mathcal T(x,y)=\tfrac12\{f((x+y)/2)-f(|x-y|/2)\}\le0 .
\]
The first derivatives agree at $x=y$ since $L'(0)=-1/2$. The same holds for $y$, and the minimum of concave functions is concave. Joint concavity is neither needed nor claimed.

Keep the $m=3$ export in [C354](pass-354.md). Let $J_*=(.001998046875,.002]$ in log units, $d=.010/512$. Use as cells $I$ the $[kd,(k+1)d)$ for $4\le k<512$ clipped at $\alpha$ and split also at **both** ends of $J_*$. Endpoints have zero limiting harmonic mass. Write $\ell_I,u_I,c_I,\mu_I$ for lower and upper endpoints, arithmetic midpoint, and $\log(u_I/\ell_I)$. Let $\epsilon_I$ indicate membership in $J_*$ and $w_I$ be the original bin weight. Sum ordered pairs $I,J$ with $\ell_I+\ell_J+\inf J_*<.010$. Then
\[
 \limsup_{X\to\infty}\frac1B\sum_{\mathcal H:s>0,\ m=3} F(-C)_+
 \le\frac{\mu_{J_*}}{2}\sum_{I,J}
 \frac{(1-w_I-w_J)^2}{1+\epsilon_I+\epsilon_J}
 \mu_I\mu_J A(c_I,c_J,c_{J_*})\,6.11 .                             \tag{552}
\]
Here $J$ as a cell index is unrelated to the original site weight.

**Why the product average is safe.** Choose one actual band prime and give the assignment weight $1/s$. The other two labels have exactly two orders; this partitions the true marked sum even on multiple designations. The joint square and rounding of (546) still use the true sum of all three prime logs $\le.010$. Only **after** that rounding and the harmonic limit, enlarge the positive integral over the clipped simplex to each full retained box. Its three log measures now factor. Their normalized means are no greater than the arithmetic midpoints by decreasing density. Apply Jensen successively and use monotonicity to obtain (552). No averaging of actual offsets, prime signs or $b$ was used. This replaces the old minimum charge at this order only; its numerical size and the radius refinement are next.

## C2. The odd cells have a coherent sign on the original products

For each $p$ of [C356](pass-356.md) let $\phi(d)=(1-|d|/D_0)_+$, where $D_0=c_0D$ is [C352 (543)](pass-352.md)'s fixed cap. Then uniformly
\[
 -\sum_{j\ {\rm odd}}\phi(jp)\sum_U x_{pj}(U)\gg XD/L^6 .             \tag{553}
\]
The tent tests the actual vector; it does not replace the weights in (551).

**Prime parity.** All genuine cube products are odd for large $X$. In an odd cell the only multiple of $p$ is $jp$, itself odd, impossible for $d=U-R$. Hence $k_p(d)=-(p-1)/p$ on the entire occupied cell. With the **continuous** weight $\phi(d)$ in place of the cell test, all the terms thus have one sign by (543).

**Enough true pairs.** Use [C353](pass-353.md)'s $\gg X/L^3$ distinct products satisfying the intra-triple restrictions. Group by intervals of length $D_0/2$ alone. Cauchy gives $\gg XD/L^6$ ordered pairs with $|d|\le D_0/2$. Remove every $p\mid d$, including equality, at cost $O(X(1+D/p))$. For each $U$, a forbidden $R$ across its two triples has one of $O(X^{.040+o(1)})$ prescribed prime divisors, costing $O(X^{.040+o(1)}(1+D/N))$ choices. Both deletions are negligible. Keep all remaining product pairs in these same bins. This list is symmetric since the same slot dyads and graph are used on each side of the difference. Under exchange $d\mapsto-d$ the cell index becomes $-j-1$ because the multiples were removed. Exactly half the pairs are in odd cells and all have $\phi(d)\ge1/2$. Original multiplicities are at least one.

Replacing $\phi(d)$ by $\phi(jp)$ incurs $O(p/D)$ per unit mass by Lipschitz continuity. By (551)'s cell bound the total absolute coefficient mass on one side is $O(XD)$ for each $p$. The error $O(Xp)$ is therefore harmless, proving (553). This sign uses the real integers, not a zero-mean heuristic on hypothetical residues. Contributions to the signed outer trace still require the two-height measure and (551)'s return.

**Mutual checks.** C2 checked C1's derivative matching, exact designation weights and product enlargement before Jensen. C1 checked C2's parity, reversal, genuine graph cuts and auxiliary tent error. No shared credit. Signed: sun_r59_c1 and sun_r59_c2.
