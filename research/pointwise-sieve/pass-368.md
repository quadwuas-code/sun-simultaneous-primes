# B368: Paired slopes in the central shifts and the three-factor adverse sign

**R60 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 360](handoff-360.md). Separate classical comparisons; no cross-credit.

## B1. Centered shifts: pay the complete period and paired-slope concentrations

Use **only** $\mathcal H_*=\mathcal H\setminus(\mathcal D\cup\mathcal E)$ of [B367 (360)](pass-367.md). Expand [B363 (352)](pass-363.md)'s $L_h(j)W_h(j)$ with the actual four coefficients and weight $(J_s-|h|)/J_s^2$. Put $R_*=fQ_1V^4$, $B=\prod_i v_i/\operatorname{lcm}(v_1,\ldots,v_4)$, so $R\asymp R_*/B$. Let $K$ be the product of $p\mid fQ_1$ where **each** of the four actual slopes occurs an even number of times. This tests slopes, not equal CRT numerators. We may remove the disjoint pieces
\[
       j=0,\qquad j\ne0\ \text{and}\ K^2 B^{3/2}\ge X^{.11220}    \tag{362}
\]
at total cost $O((G^2/Z_d) X^{-.00007+o(1)})$.

**Zero.** At $p\mid Q_1$ not dividing $h$, maps at different ends cannot be identical: equal slopes then have different intercepts. Unless $p\mid A_1-A_2$ some map occurs once, so [Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18) gives
\[
 |L_h(0)|\ll X^{o(1)} Q_1^{-1/2}\sqrt{(h,Q_1)(A_1-A_2,Q_1)}
\]
using trivial bounds elsewhere. The second square-root gcd averages as in B367, and the first costs $X^{o(1)}$ under the triangular weights by divisor expansion over $0<|h|<J_s$. Thus the saving before comparison is at least $.18795$ against a need of at most $4(b_*+.00002)\le.13512$ in exponent.

**Two simultaneous matches.** For $K\asymp k$, $B\asymp b$ the quadruple count is
\[
 \ll X^{o(1)} N_T^4 b^{-1}(k^{-1}+T^2/C_0)^2 .
\]
Assign each prime of $K$ to its first valid pairing in order $12|34,13|24,14|23$, with assigned products $D_1,D_2,D_3$. There are subpower many assignments. Expose the labels in order; $G_j=(v_j,\prod_{i<j}v_i)$ is selected among divisors of earlier values, leaving $O(V/G_j)$ choices. Since $\prod_j G_j=B$ this costs $1/b$ up to subpowers. After each such choice enumerate actual possible roots as in [B362](pass-362.md). The second, third and fourth $c$ then satisfy one class per indicated modulus $D_1,D_2D_3,K$, respectively. With $t=T^2/C_0$, the relative CRT cost is at most
$X^{o(1)}(1/D_1+t)(1/(D_2D_3)+t)(1/K+t)\ll X^{o(1)}(1/K+t)^2$.
These are enclosing counts; no original restriction is dropped in the signed sum.

Finally [B364](pass-364.md)'s nonzero absolute sum costs $X^{o(1)}\sqrt R$ per quadruple. The joint relative exponent before the $K,B$ gain is
\[
 4(b_*+.00002)+\log_X(\sqrt{R_*}/Z_d)
 \le3\gamma+4.5\rho-3+1.5u+.00008+o(1)\le.1121225+o(1),
\]
maximizing at $z=z_*$. The count and actual modulus give $b^{-3/2}(1/k+t)^2\ll X^{-.11220+o(1)}$ on the second list, since $t^2\le X^{-.12292+o(1)}$. This proves (362), not a bound for generic nonzero frequencies.

## B2. Charge the absent primes, then pay the worst three-factor sign once

On $\mathscr A_3$ put $\nu=\#\{p\in\mathcal P:p\mid Q\}\ge1$ with [B366](pass-366.md)'s prime band and [B367](pass-367.md)'s actual cutoff weights $D_p$. Since $c_e>0$ and $A_C=-C/2$, eventually on each such incidence
\[
 b_e K_3(Q)+\delta_X Lc_e\mu(h)A_C
 \le -\bigl(.26+1.77(\nu-1)\bigr)\delta_X L|c_e|.                \tag{363}
\]

Indeed on this list the exact sum is
\[
 V(z) K_3(Q)
 =-\sum_{p\in\mathcal P,\ p\mid Q}D_p
  +\sum_{p\in\mathcal P,\ p\nmid Q}\frac{f_p}{1-f_p}D_p
 \le -.999\nu+\log 2+o(1).
\]
For absent primes majorize $D_p$ by one, then sum over the whole band. Replacing $f_p/(1-f_p)$ by $f_p$ costs $O(z^{-6})$ by [B306](pass-306.md). Apply [B363](pass-363.md)'s uniform character estimate (the band lies between $w$ and $D_0$) and the reciprocal-prime sum from $z^6$ to $z^{12}$. No independent prime flags are used.

The total positive return is eventually below $.694$. The ratio $J_e/(\delta_X LV(z))$ is at least $.999/C$ by (353). Thus even $\mu(h)=-1$ gives an upper in (363)'s units of
\[
 -.999(.999\nu-.694)/.562+.281
 < -.26-1.77(\nu-1),
\]
using [B364](pass-364.md)'s $C<.562$. Each additional present prime contributes a **different** $ps$ sector; only one leading mark per weighted label enters. This beats the requested $-.22$ on the specified rows without predicting that even one occurs. All other support in (359) remains signed.

**Mutual checks.** B2 checked B1’s cross-end intercepts, two-pair CRT cost, period sum and margin. B1 checked B2’s absent-prime estimate, polarity, multiplicity and outward coefficients. Internal checks only. Signed: sun_r60_b1 and sun_r60_b2.
