# B373: Signed physical Fourier localization and a uniformly integrable tilted energy

**R61 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 370](handoff-370.md). Separate classical comparisons; no cross-credit.

## B1. Keep the two-end phases together through physical Fourier inversion

Write $J'=J_s$, $H=X^{.00036}$, $B=G^2/Z_d$ and let $S$ be [B371 (368)](pass-371.md)'s full weighted nonzero sum **off** [B372 (370)](pass-372.md)'s two axes for $D=Q_1$. Define $\widehat\Phi(\xi)=\sum_w\Phi(w)e(-w\xi)$ with the actual zero extension of [B361](pass-361.md), $K_l(\theta)=l^{-1}\sum_{s=1}^l e(s\theta)$. Then
\[
 S=\int_{1/(HJ')<\|P_0\xi\|<H/J'}
       |\widehat\Phi(\xi)|^2|K_{J'}(P_0\xi)|^2\,d\xi
      +O(BX^{-.00007+o(1)}) .                                  \tag{372}
\]
Integrate on the unit circle. This is an aggregate identity, **not** a termwise replacement of $\kappa/U$ by $P_0\xi$. Restore the axes and the original zero once, then the short differences and far triangle of [B365](pass-365.md) and [B367](pass-367.md) once. This gives the full shift norm up to the stated error. Plancherel gives exactly the unrestricted integral with both punctures, signs and actual label cross terms. No modulus-dependent cut is carried across this step.

Let $N_l$ be this unrestricted integral with $K_l$. For $X^{.018}\le l\le J'$ the proof of B367, now on a full interval of $l$ shifts, gives
\[
 N_l\ll B X^{.00028+o(1)} J'/l .
\]
Indeed every residue class length is large since $M^2\le X^{.01435+o(1)}$; only the equal-translate price grows by $J'/l$ in [B370](pass-370.md)'s bound. For $l=mJ'$ we have $N_l\ll N_{J'}/m$: partition into $m$ consecutive equal blocks. Each is a translate of the same average and only $O(1)$ overlap at any integer, as $|w|\le4Z_d$ and $J'P_0\asymp Z_d$. On $\|P_0\xi\|\le1/(HJ')$ use $m=\lfloor H/8\rfloor$, so $|K_{mJ'}|\gg1$. This costs $O(BX^{-.00008+o(1)})$.

On a dyad $t\le\|P_0\xi\|\le2t$, $t\ge H/J'$, take $l=\lfloor1/(8t)\rfloor$. If $l\ge X^{.018}$ then $|K_l|\gg1$ and $|K_{J'}|\ll l/J'$, so this dyad costs $\ll B X^{.00028+o(1)}l/J'$. Otherwise $|K_{J'}|\ll X^{.018}/J'$; use $N_1\ll Z_d N_T^4 X^{o(1)}$ and $J'>X^{.092}$ to obtain relative exponent $\le.13512+2(.018-.092)<-.0128$. This pays both exterior bands. The remaining integral retains the genuine interference; its size on the natural scale $\|P_0\xi\|\asymp1/J'$ is open.

## B2. A uniformly integrable energy, without a fixed small-prime cutoff

For [B372 (371)](pass-372.md)'s **auxiliary** law, let $L^{.1}\le R=\log Y\le L$, $y_t=\log_Y t$, $F(x)=e^x E_Y(x)$ with $S_Y(x)=0$ for $x<0$. On **every** interval $I$ of length one, eventually
\[
                   \mathbf E_Y\int_I |F(x)|\,dx <10^{11}.          \tag{373}
\]
This is an integrated estimate; transfer to a sharp point is still needed. All constants here are uniform in the original small kernels.

With positive angular Fourier sign,
$\widehat F(\tau)=(1+i\tau)^{-1}\prod_{2<p\le Y}(1+\eta_p e^{(1+i\tau)y_p})$
by integrating through each actual step. Use the base $|\tau|<1$ and dyadic bands $N\le|\tau|<2N$; take $N=1$ also for the base. For each band independently let $W=\prod_p w_p^{I_p}$ with $I_p$ the auxiliary presence bit. Cauchy in the law and on $I$, then Plancherel on the line, bound the squared expected local $L^1$ of its inverse transform by
\[
 \frac{1}{2\pi}\int_{\rm band}\prod_p B_p\,\frac{d\tau}{1+\tau^2},
 \quad B_p=(1-f+fw)\left[(1-f)|1+f q/(1-f)|^2+f|1-q|^2/w\right],
\]
where $y=y_p$, $f=f_p$, $w=w_p$, $q=e^{(1+i\tau)y}$. For $N\le R^2$ use $w=Ny$ if $N\le R^{.99}$ and $Ny\le1$, and $w=7/5$ otherwise. Then
\[
 \log B_p\le f(w-2+2\Re q+|1-q|^2/w)+f^2 e^{2y}/(1-f).
\]
The last terms sum to $<4$ eventually by [B306](pass-306.md)'s $f\le1/2,\ f\le 2/(p-1)$ and dominated convergence over odd integers. The bracket for $w=Ny$ is $\le19Ny$ since $|1-q|^2\le((e-1)^2+4e)N^2y^2$. Its weighted sum is $\le19+o(1)$: $\sum_{p\le U}f_p\log p\sim\log U$ uniformly for $\log U\ge R^{.01}$ by B306 (below $\exp(R^{.005})$ use the elementary majorant).

At $w=7/5$ the bracket is at most $29/35+(4/7)\cos(\tau y)+6y$. Above $y_0=\max(1/N,R^{-.99})$ the $f$-weighted sum is $\le(29/35)\log N+8+o(1)$. Indeed [B306](pass-306.md)'s character estimate and the prime number theorem with arbitrary log savings replace the harmonic measure there by $dy/y$ even against variation $O(R^2)$; the cosine integral costs $\le2$ by parts since $|\tau|y_0\ge1$ on a nonempty such range. When $N>R^{.99}$ also pay $y\le R^{-.99}$ at $(1.4+o(1))(.02\log R+O(1))$ by the crude prime bound. Hence $\prod B_p\le e^{40}N^{.86}$ eventually. For $N>R^2$ use $w=1$: then $B_p=1+fe^{2y}/(1-f)$, with product $\le R^{1.02}$ by the same harmonic split. Summing square roots gives at most $e^{20}(1+\sum_{j\ge0}2^{-.07j})+o(1)<10^{11}$. The dyadic inversions converge in $L^2$ for each finite law, proving (373).

**Mutual checks.** B2 checked B1’s aggregate restoration, sharp support, translated norm and two exterior estimates. B1 checked B2’s weighted Plancherel, local factors, high bands and numerical margins. Internal checks only. Signed: sun_r61_b1 and sun_r61_b2.
