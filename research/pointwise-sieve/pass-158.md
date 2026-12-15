# B158: A hybrid four-factor estimate and a density-relative selector obstruction

**R30 Persistent. Team B 45/100 (+0) on the two-prime target.** The signed core estimate extends to larger denominators on every start. A bad assignment of reflected tests must now exhibit structure relative to the size of its selecting sets. The full exterior bound and the maximal reflected estimate remain open.

## B1. Split long prime factors and retain the Mellin height

Keep [B157 (18)](pass-157.md)'s original external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not #384, not a local replay. On **every** sufficiently large start the signed contribution with $F,G^\dagger$ on the following further cores is $o(W_A)$:
$$
 \boxed{\displaystyle n^{.267}<q\le n^{.292},\quad (a,q)=1,\quad
                   |v|=n^2\|\alpha-a/q\|\le n^{.002}=B.}               \tag{20}
$$
The total remains $(\kappa+o(1))W_A$, on arcs of vanishing length.

Let $q\asymp D=n^\delta$ in this range, absorbing $o(1)$ exponent changes. [B155](pass-155.md)'s continuous-singleton terms again use B153 (11) at both cutoffs, still below the half level. The marked argument of B157 still works: $x=\log_n d\ge .14$ gives exponent $\le .75+1.5(.292)-1.375(.14)+.002=.9975$. For $.08\le x<.14$ the three remaining exponents sum to at least $1.86$, so any tie costs at least $3(1.86-1.28)/8$ in savings. Otherwise the middle exponent lies in $[.29,.92]$. For nonprincipal terms the same last maximum in B157 with $.292,.29$ substituted is below $.984$; the marked or unmarked principal errors save the whole unlifted denominator exponent as before.

### Unmarked nonprincipal terms

Use [B154 (13)](pass-154.md)'s **integrated** kernel. On each height dyad $|\tau|\asymp T$ (take $T=1$ near zero), its supremum in the row coordinate is $O(BL/T)$: this follows from the two ranges in (13). The quadratic collision bound therefore permits a mean-in-height saving $n^{-h}$ on the twist norm over $(q,a)$, for pairing cost
$$
                     n^{.75+1.5\delta+.002-h+o(1)} .                  \tag{21}
$$
We can equally use a root mean square. B157's subproduct bound at scale $n^t$ improves in this mean to the saving
$$
                  \min(3t/8,\delta-t/8+\tfrac12\log_n T).
$$
Indeed, by Plancherel in the log coordinate the height mean square is at most a constant times $T$ times the integrated square of the polynomial restricted to log intervals $(u,u+1/(4T)]$: the interval transform has modulus $\gg1/T$ up to height $2T$. Apply the same primitive large sieve in B157 on each restricted interval after division by $l$, with length $O(1+n^t/(lT))$ in its Gram bound. Integrating the coefficient squares costs $1/(4T)$ per coefficient. This replaces $M+D^2$ there by $M/T+D^2$, $M=n^t$.

### A decomposition with pointwise control on the unused factors

Take a smooth dyadic partition on each singleton prime. Leave scales $\le n^{.30}$ intact. On each larger scale write its prime sum as a sum with $\Lambda(m)/\log m$ minus the contribution of proper powers. The prime-power correction and any tied block in B152 both save at least $3z/8$ relative to exponent $7z/8$ on their scale $n^z$ with multiplicity, by counting trivially. Treat these as reserved factors.

On $m\le n^{1.28}$ expand $\Lambda$ by the following finite identity, $*$ denoting Dirichlet convolution, $\mathbf1$ the constant one and $\mu_0$ the Moebius function cut at $n^{.15}$:
$$
       \Lambda=\sum_{j=1}^{10}(-1)^{j-1}{10\choose j}
                 \mu_0^{*j}*\mathbf1^{*(j-1)}*\log .
$$
Indeed convolve $1-(1-\mu_0*\mathbf1)^{*10}$ (here $1$ is the convolution identity) with $\Lambda$; the tenth power vanishes below $n^{1.5}$. The identity also covers the support of our dyads there. Split the inner variables into dyadic intervals. All the resulting individual sums at scale $M$ still cost $M^{7/8}n^{o(1)}$ at any polynomially bounded twist with nonprincipal character: use the [B152](pass-152.md) Perron argument now on $L(s,\chi)$ and $1/L(s,\chi)$, with partial summation for $\log$. Indeed both are subpower on $\Re s\ge7/8+\epsilon$ by [B151](pass-151.md)'s three-circles argument with radii chosen strictly inside the strip; there is no principal pole.

For clarity on separation, the large original prime variables have smooth dyadic weights times piecewise smooth continuous individual weights, with uniformly bounded first derivative and variation of that derivative in log coordinates. If a dyad extends above exponent $1.23$, the other three variables on $J$ are below $.64$, and $w_4=(1-(x/.64-1)_+)_+$ on that variable of exponent $x$. Otherwise B152's unclipped formula is valid. The hard floor $.08$ occurs only on the untouched small dyads. Fourier inversion in each decomposed variable's log therefore shifts its inner twists from $\tau$ to $\tau+u_i$ with density $O((1+|u_i|)^{-2})$. All heights may be truncated at $n^{60}$ with negligible error by the tails and crude bounds, retaining B154's cutoff for $\tau$. Scales below refer to inner boxes intersecting the original support, chosen before inversion.

### Choose the subproduct, or use the period directly

If the reserved exponents total at least $.51$, their saving already suffices in (21). Otherwise the other factors have total exponent at least $1.49$. Let $a$ be their largest scale exponent; $a\le1.28$. Accumulating factors just to exponent $.51$ gives a subproduct of exponent $.51\le t\le .51+a$. Products of the new bounded or log-sized coefficients cost only $n^{o(1)}$ by the fixed divisor bound.

* If $a\le .30$, the saving is at least $\min(.19125,\delta-.81/8)$. Thus (21) is at most $n^{.99925+o(1)}$.
* If $a>.30$, that largest factor is an unrestricted integer or log sum. For $T\ge n^{a-\delta}/1000$ the same hybrid bound now saves at least $\min(.19125,\delta/2+3a/8-.51/8)$, enough. If instead any auxiliary $|u_i|\ge n^{a-\delta}/1000$, use the nonhybrid bound and add the saving $a-\delta$ from that Fourier tail. This also suffices since $a>\delta$.
* In the remaining range that largest sum is $\ll n^{\delta/2+o(1)}$. Expand its nonprincipal character additively. The constant term is zero and the sum of absolute coefficients is not needed: for frequency $b/q$ the inner interval sum is $O(q/\min(b,q-b))$ by the first derivative test as the log twist changes the derivative by less than $1/(2q)$. For conductor $f\mid q$, inclusion-exclusion gives the additive coefficient bound $\le (\sqrt f/q)\sum_{l\mid(q/f,b)} l$ by complete Gauss sums. Summing the harmonic bounds, then partially summing the log if needed, proves the assertion. The saving $7a/8-\delta/2\ge .1165$ can be combined with a disjoint subproduct of exponent in $[.21,1.28]$: the remaining available length exponent is at least $1.49-1.28=.21$, so use any such factor or accumulate smaller ones. This adds at least $\min(3(.21)/8,.267-1.28/8)=.07875$ by B157.

All powers in (21) are strictly below one; summing the fixed-order dyadic decompositions and integrals proves (20). We still need the signed exterior estimate.

## B2. A density-relative inverse condition for a bad selector

Retain [B157 (B)](pass-157.md)'s exact #003 hypotheses, notation and signed witness sets. With the same $O(UR^{-1/4})$ discarded starts from the density cutoff, the remaining sets must satisfy
$$
       \boxed{\quad \|1_Y-\alpha\|_{U^7(\mathcal C)}
                       >\alpha R^{-.60}.\quad}                       \tag{B}
$$
This is an additional obstruction, not a rate for B153's sign: it uses a **higher** norm than B157 but is relative to the density of the selecting starts. In particular even for density $R^{-9/4}$ the lower threshold is now $R^{-2.85}$, compared with the former $R^{-6}$ at degree six.

Let $\rho=\|c\|_{U^7(\mathcal C)}$ for B157's centered mask. We improve B157 (B1) in a different norm to
$$
   |S|^2\ll \alpha/J+R^{38/64}(\alpha+\rho)\rho .                     \tag{B1}
$$
Since $38/64=.59375<.60$, failure of (B) at $\alpha\ge R^{-9/4}$ gives $S=o(\alpha L^{-C})$ for every fixed $C$. Apply B157's transfer to both the signed and unsigned hit counts. The new point is to keep the second copy of the sparse selector as a **weight** through the last Cauchy step.

### Adapt the shifts to the slopes

Use B157's fixed-$Q$ Cauchy step with $J=\lfloor R^{11/4}\rfloor$, keeping the same diagonal. For a positive shift difference with $t=rh$ put $K=\lfloor H/r\rfloor$ and use index coordinates $x,y$ for $n,k$ in steps of $r$. The second row has index $x-2ty+c_0$ for an integer $c_0$ including the $k$ residue and $-t^2/r$. Use the following six shifts $(a_i,b_i)u_i$ in index coordinates:
$$
 (s,-1)u_i,\ s=-1,1,1-2t,-1-2t;\qquad
 (1,0)u_5;\qquad (-2t,-1)u_6 .
$$
Take $u_5$ uniform on $[\lfloor N/100\rfloor]$ and the rest independently on $[\lfloor K/100\rfloor]$. No common multiple is needed. As in B157 one may average $x$ on the cycle of length $M=100N$, and $y$ on a padded interval of length $\asymp K$, at constant cost. Indeed $tK=o(N)$, $t^2/r=o(N)$, so with the original cutoff and $c$ extended by zero every contributing translation is included, with neither row wrapping near its support.

After five Cauchy steps eliminating the four non-row companions and the offset cutoff, use two copies $u_i^0,u_i^1$ for $i\le5$. Write $z^\omega_i=u_i^{\omega_i}$ for $\omega\in\{0,1\}^5$, and let $w=|c|$ on the cycle. The remaining second-row factors in absolute value form
$$
 G(x,y,\mathbf u)=\prod_\omega
   w\left(x-2ty+c_0+\sum_{i\le5}(a_i-2tb_i)z^\omega_i\right).
$$
They are independent of $u_6$. Set
$$
 A(x,\mathbf u)=\mathbb E_{u_6}\prod_\omega
       \mathcal C^{|\omega|}c\left(x-2tu_6+\sum_{i\le5}a_i z^\omega_i\right),
$$
where $\mathcal C$ in the exponent denotes conjugation. If $D$ is the difference correlation, its 32nd power is $\ll\mathbb E G|A|$. Weighted Cauchy and then ordinary Cauchy, using independence of $A$ from $y$, give
$$
 |D|^{64}\ll (\mathbb E G)
      \left(\mathbb E_{x,\mathbf u}|\mathbb E_y G|^2\right)^{1/2}
      \left(\mathbb E_{x,\mathbf u}|A|^4\right)^{1/2}.                \tag{B2}
$$

### Price the three factors on the cycle

Write $P=N/K\asymp R^4$. Each short increment $a_i(u_i^1-u_i^0)$ or $(a_i-2tb_i)(u_i^1-u_i^0)$ for $i\le4$ has density $O(P)$ relative to uniform on the cycle. Indeed the coefficients are nonzero and the original interval maps injectively since $(2t+1)K=o(N)$. The fifth increment has density $O(1)$. Translate the uniform $x$ to the all-zero vertex; all remaining increments are independent. Positivity now gives
$$
 \mathbb E G\ll P^4\|w\|_{U^5}^{32},\qquad
 \mathbb E_{x,\mathbf u}|\mathbb E_y G|^2\ll P^5\|w\|_{U^6}^{64}.
$$
The second bound uses one more increment $-2t(y^1-y^0)$, again of density $O(P)$. The norms here are cyclic. Since $w=(1-2\alpha)c+2\alpha(1-\alpha)1_{[N]}$ on the embedded interval and zero outside, both norms are $\ll\alpha+\rho$ by monotonicity and B157's zero extension.

For $A$, translate $x$ again and denote the five-fold multiplicative difference of $c$ by $F$, at the five increments $a_i(u_i^1-u_i^0)$. For fixed increments the remaining average is a convolution with the law $\nu$ of $2tu_6$ (density relative to uniform). With normalized transforms, Hausdorff-Young and Holder give
$$
 \mathbb E_x|F*\nu|^4
 \le\left(\sum_\xi|\widehat F(\xi)\widehat\nu(\xi)|^{4/3}\right)^3
 \le\left(\sum_\xi|\widehat F(\xi)|^4\right)
                         \left(\sum_\xi|\widehat\nu(\xi)|^2\right)^2
 \ll \|F\|_{U^2}^4 P^2 .
$$
Here $2tu_6$ is also injective on its original interval. The last norm power is nonnegative for every choice of increments, so replacing the four short increments by uniform ones costs $O(P^4)$ and the fifth costs a constant. Hence $\mathbb E|A|^4\ll P^6\rho^{128}$ by the $U^7$ cube identity. Formula (B2) now costs $P^{4+5/2+6/2}(\alpha+\rho)^{64}\rho^{64}$. Taking 64th roots and restoring the diagonal proves (B1). The growing-label alternative is still open.

**Mutual checks.** B2 checked the marked thresholds, log-interval Plancherel, finite convolution identity, bounded-variation support and conductor coefficients, and recomputed the subproduct margins. B1 checked all integer shifts and supports, weighted Cauchy, triangular increment densities, the normalized convolution estimate and its exponent. Internal checks only. Signed: sun_r30_b1 and sun_r30_b2.
