# C359: Integer three-factor upper and a signed matched-cell obstruction

**R59 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [C358](pass-358.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Price the true three-factor export with a directed integer sum

Using [C357 (552)](pass-357.md) with [C358 (554)](pass-358.md) in place of $6.11$ gives
\[
 \limsup_{X\to\infty}\frac{1}{B}\sum_{\mathcal H:s>0,\ m=3} F(-C)_+
 <.000014032.                                                       \tag{556}
\]
This **replaces** $14727$ billionths in [C354 (546)](pass-354.md). No change is made to another arity or credit.

**Exact replay.** Use the same cells as in (552), splitting bin 102 into three, with the middle one $J_*$. Keep the strict lower-endpoint sum test, giving $82223$ ordered pairs. Compute in rational coordinates; multiplying the coordinates by $48\cdot10^{11}$ gives integer inputs even for the half-differences of midpoints in [C356 (550)](pass-356.md). Let $E=10^{15}$. For each log of a ratio $v/u\ge1$ use
\[
 m(v,u)=\left\lceil 2E\left(z+z^3/3+\frac{z^5}{5(1-z^2)}\right)\right\rceil,
 \qquad z=(v-u)/(v+u).
\]
Then $m/E$ is an upper by the odd series. Put $m_I=m(u_I,\ell_I)$, $b_I=270w_I$ from [C329](pass-329.md), $s_{IJ}=1+\epsilon_I+\epsilon_J$.

* Take $T_{IJ}=\lceil E A(c_I,c_J,c_{J_*})\rceil$ using the two smallest arguments. First form both alternating sums and their difference exactly; do **not** round the individual powers.
* Replace the one log in (554) by its $m/E$, then take $R_{IJ}$ to be the ceiling of $E$ times that resulting factor, including the slack. Its maximum is $6093458038282683$.
* Form the integer
\[
 Y=\sum_{I,J}\frac{6}{s_{IJ}}(270-b_I-b_J)^2m_I m_J T_{IJ} R_{IJ}.
\]
Diagonal cell pairs occur once; off-diagonal pairs have two orders. This gives $m_{J_*}=977039647827$ and
\[
 Y=12563503455067377927369889276884937608008678456905665920943599406 .
\]
All rounded factors multiply nonnegative quantities. The upper is $m_{J_*}Y/(12\cdot72900\cdot E^5)<.000014031826$ by integer comparison, proving (556). This tests the original sum after its positive majorization, not the abundance of any actual log configuration.

## C2. The signed common-prime, same-cell upper is false on the left majorant

Write $Z_0,Z_1$ for [C356 (551)](pass-356.md)'s **original** matched sum $Z$ on even and odd cells respectively. For each $i=0,1$ we have
\[
 \frac{MVS^2}{L^{21}}\ll Z_i\ll MVS^2 X^{o(1)},\qquad
 Z=Z_0+Z_1=X^{.58501+\gamma+o(1)}.                                  \tag{557}
\]
In particular the attempted one-sided price $X^{.58493+\gamma+o(1)}$ fails even after retaining the centered signs in every matched cell. It is **not** the full sum in (539).

**From two opposite biases to two positive contributions.** For fixed $p$ let $Y_j(z)=\sum_U x_{pj}(U)(U/X)^{iz}$. For $|z|\le L^{-8}$, [C357 (553)](pass-357.md) and [C358 (555)](pass-358.md) give
\[
 \left|\sum_{j\equiv i\ (2)}\phi(jp)Y_j(z)\right|\gg XD/L^6.
\]
Indeed $|\log(U/X)|=O(1)$, so the error from $z=0$ costs $O(XD/L^8)$ by the absolute cell bound in (551). Since $\sum_j\phi(jp)^2\ll D/p$, Cauchy gives $\sum_{j\equiv i\ (2)}|Y_j(z)|^2\gg X^2 Dp/L^{12}$. The tent is gone: there is no average of opposite-parity amplitudes **before** squaring.

**Use the original height mass.** On one [C317](pass-317.md) retained dyad with height $T_0\asymp X/M$, the fixed nonnegative [C267](pass-267.md) bump makes $E^0\gg M/X$ on an interval of length $\gg X/M$. Thus $|t-t'|\le L^{-8}$ has product measure $\gg (M/X)L^{-8}$, taking $t$ in its middle half. The phase $X^{-iz}$ has unit modulus. Restrict the **positive** integrals in (551) to these heights, use $\sum_{S/2<p\le S}p\gg S^2/L$ and multiply by $(V/X)^2$. This gives the lower in (557) before return since $D=X/V$. The original sharp-cut and graph error in (551) is smaller by a power up to logarithms, and that pass already gives the upper.

This is an obstruction to **isolating** these cells. The complement consists of the other cells or different CRT primes with their original signs. One must not charge (549)'s physical diagonal in addition to (557): the two partitions overlap.

**Mutual checks.** C2 checked C1's exact integer evaluation, outward rounding and original units. C1 checked C2's two-height mass, Cauchy sign argument, mask return and normalization. No shared credit. Signed: sun_r59_c1 and sun_r59_c2.
