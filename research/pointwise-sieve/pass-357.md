# B357: A signed mode projection and the integrated low-arity error

**R59 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 350](handoff-350.md). Separate classical comparisons; no cross-credit.

## B1. Remove high modes with a large missing factor by signed projection

Keep the exact complementary signed comparison in [B356 (338)](pass-356.md). On each block retain $|j|>X^{.00005}$ and $|j|_{e_0}>X^{.000009}$. The portion here with
\[
                         (j,e_0)\ge X^{.000141}                  \tag{340}
\]
obeys the same upper in absolute value as (338), with the extra $.000001$ saving. This is not an absolute sum over the modes.

**Project first.** Put $Y=X^{.000141}$. On the complete mode list use
\[
 1_{(j,e_0)\ge Y}=\sum_{g\mid(j,e_0)}c(g),\qquad
 c(g)=\sum_{h\mid g,\ h\ge Y}\mu(g/h).
\]
There are divisor-bounded choices and weights, all supported on $g\ge Y$. For fixed $g\mid e_0$, summing $g\mid j$ in the [B355](pass-355.md) Fourier inversion simply averages the local pair at $g$, leaving the other factors and $1_{b\nmid w}$ intact since $(g,b)=1$. The mean is exactly
\[
 \prod_{p\mid g}\left(1_{\text{equal slopes at }p}-\frac1p\right).
\]
Write $D_g$ for the product of the matches. The mean is bounded by $D_g/g$. As in B356, even including the translated quarter-power gcd from the remaining completion modulus, the sum of $D_g$ over the second $c'$ is at most subpowers times
$C_0/T+gT(V^2 C_0)^{1/4}\ll C_0/T$. This uses the old square-part partition, not randomness of the actual slope classes.

Apply the same translated estimate with $g$ removed from $f,Q_1$, subtracting $b\mid w$ inside this projection exactly as in (338). The exponent on the mixed Gram gains $\log_X g\ge.000141$ over the original estimate. The whole-period return can lose at most $E^{1/4}$ against its own margin. This proves the upper on full modes. Intersecting (340) with the two excluded low ranges removes **exactly** the $j\bmod e_0=0$ lifts, since $g$ exceeds both cutoffs. Their summed cost is already bounded by the complete-lift argument of B356. This is a disjoint restriction of the omitted high modes, not a second payment of the original low pieces.

The still-required one-sided sum has $|j|>X^{.00005}$, $|j|_{e_0}>X^{.000009}$ and $(j,e_0)<Y$. It keeps every original off-diagonal pair and both faces and derivative weights; its signed upper is not inferred from these projections.

## B2. The actual low-arity error: integrate the factorial jump before charging the primes

On the list in [B356 (339)](pass-356.md) write $\langle\cdot\rangle_{6,+}$ with $|c_e|$. The **separate** forced-prime error obeys
\[
 \limsup \delta_X\langle |R_{g,h}|\rangle_{6,+}<.00000003334 .      \tag{341}
\]
This uses no parity cancellation. The mark sign and $\mu(h)$ remain on the leading term.

**Jump inside one prime bin.** Here $G_g\ge0$, $K_g=J_g$. Put $Y_g=\log_zg$. For an actual singleton $p\mid h$ with $t=\log_zp=j+\theta$, $6\le j\le11$, $0<\theta\le1$, the argument $t+Y_g-u$ is at least $j$ when $u\le\theta+Y_g$, and above $j-1$ otherwise. Thus [B319](pass-319.md) bounds its integrated absolute contribution by
\[
 \frac{.312}{j!}\left[
 \frac{J_g}{j+1}+\frac{j}{j+1}
                   \int_{\theta+Y_g}^1 G_g(u)\,du\right]
\]
with zero for an empty interval. In the [B353 (333)](pass-353.md) positive upper integral, the three arities of $J_g$ cost $1/2,3/4,1/4$. The three corresponding **last integrals** cost $(1-\theta^2)/2,(1-\theta)^2/2,0$. Indeed for $g$ prime, log $y$, the tail is $y(1-y-\theta)_+$ before integrating against $dy/y$; for two primes the triangle ends at $Y_g$. The total last-integral cost is therefore $1-\theta$. This joint weight is allowed in (333): at fixed $\epsilon$ take finite upper rectangular sums in the prime-log variables on each arity, use (331) on their nonnegative products, then refine. The simplex and bin boundaries have zero limiting measure. Only then extend down to zero for this positive upper.

**Outward price.** Integrating against $d\theta/(j+\theta)$ gives the singleton price before the $3.321$ factor:
\[
 \sum_{j=6}^{11}\frac{.312}{j!}
 \left[\left(j+\frac{1.5}{j+1}\right)\log\frac{j+1}{j}-\frac{j}{j+1}\right]
 <.000049550 .
\]
Using [B354](pass-354.md)'s upper logarithms, each entire term rounded up at $10^{24}$, gives numerator $49549340247258054223$. Leave all other terms of (329) at their original bounds. Thus the limsup is at most
\[
 .0002\left[3.321(.000049550+1.5(6.097\cdot10^{-7})(.693148))
 +6.949(1.5)\frac{.312}{2(12!)}(.693148)^2\right]<.00000003334 .
\]
This is not the old shared $\mathcal J$ error and does not bound the signed leading term.

**Mutual checks.** B2 checked B1’s signed divisor projection, equal-slope mean and exact overlap of excluded lifts. B1 checked B2’s singleton jump, three log integrals, rectangular extension and outward integer replay. Internal checks only. Signed: sun_r59_b1 and sun_r59_b2.
