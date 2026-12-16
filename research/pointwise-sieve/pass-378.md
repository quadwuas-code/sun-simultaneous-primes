# B378: Physical progression audit and the opposite terminal sign

**R61 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 370](handoff-370.md). Separate classical comparisons; no cross-credit.

## B1. Frozen audit: recover (374) in physical space

Here is an independent normalization check without alias sampling. In [B374](pass-374.md) fix $0\le r<P_0$ and put $x_t=F(r+tP_0)\ge0$, $y_t=J'^{-1}\sum_{s=1}^{J'}x_{t+s}$. Then
\[
 \frac{M_r^2}{66J'}\le\sum_{t\in\mathbb Z}y_t^2\le\frac{M_r^2}{J'}
 \qquad\text{eventually}.                                      \tag{382}
\]
Indeed $\sum y_t=M_r$, $\sup y_t\le M_r/J'$, and the support of $y$ has at most $\lfloor 2N/P_0\rfloor+J'$ sites, by enclosing both punctured pieces. Since $2N/P_0\le8Z_d/P_0<64(J'+1)$, Cauchy supplies the lower bound. The enclosing interval is used only to count; the sequence still vanishes at the actual puncture before averaging.

After summing over $r$, the interval of bounds is $[\mathcal A/(66P_0J'),\mathcal A/(P_0J')]$. For the corresponding full average of $\Phi$, the difference of the square roots of the two energies in absolute value is bounded by $\|F-\Phi\|_2$ by translation invariance and the triangle inequality. Its square is negligible at the strict scale by (374). Only then return from the full average to the central real sum by (356),(360), once. This independently checks the factor $P_0$ and the direction of both implications; dropping the positive diagonal before (382), or applying positivity to an isolated signed projection, would not be justified. No change to the freeze.

## B2. The complementary terminal sign goes the other way

Use only [B377 (381)](pass-377.md)'s $\mathfrak m$, with $h=Q/e$ on its support. Let
\[
 \begin{aligned}
 J_\pm^{(3)}&=\mathfrak m(1_{\lambda=\nu=0}1_{\mu(Q)=\pm1}),&
 L_0&=\mathfrak m(1_{\lambda>0,\nu=0}),\\
 L_1&=\mathfrak m(1_{\lambda>0,\nu\ge1}),&
 L_*&=\mathfrak m(1_{\lambda>0}(\nu-1)_+).
 \end{aligned}
\]
These are actual nonnegative masses, not expectations from the auxiliary law of (371). With $a=\log(2)/C$, $b=(1-\log(2))/C$, set
\[
 \begin{aligned}
 \mathcal U_3={}&D^\ne+(a+C_*/2)J_+^{(3)}
                +(a-C_*/2)J_-^{(3)}+aL_0-bL_1-L_*/C,\\
 D_{w,3}+H_3+T^{\mathcal J}_{3,0}
       ={}&\mathcal U_3+\varepsilon_3+o(1).                     \tag{383}
 \end{aligned}
\]
Here $T^{\mathcal J}_{3,0}$ is **only** the three-factor $g=1$ term of [B350 (327)](pass-350.md)'s original $\mathcal J$ bracket. Indeed that term is $-C_*\mu(h)/2$ in $\mathfrak m$ units. As $\mu(e)=-1$ and $Q$ is squarefree, it equals $C_*\mu(Q)/2$ in those units. Every such row also has $\nu=0$, hence gets $a$ from (381). For $\lambda>0$ there is no such bracket; $\nu\ge1$ gives $-b-(\nu-1)/C$. The excluded $\lambda=0,\nu\ge1$ rows have already entered the distinct matched account, never $L_1,L_*$.

Thus **both** terminal coefficients here are positive. By [B321](pass-321.md)'s bounds on $C$ and $.693147<\log2<.693148$, they lie in $(1.515,1.516)$ and $(.953,.954)$ respectively; $b>.546$. In particular no worst-sign credit from the two-factor case transfers. These statements are about the coefficients in (383), not a lower bound on either population. All remaining terminal terms, including the separate $g\ne1$ cases, stay signed and outside (383).

**Mutual checks.** B2 checked B1’s support count, averaging norm and direction of implication. B1 checked B2’s disjoint terminal masks, parity identity, two positive coefficients and unused signs. Internal checks only. Signed: sun_r61_b1 and sun_r61_b2.
