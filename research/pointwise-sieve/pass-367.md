# B367: A sharp triangular edge and the surviving present-prime mass

**R60 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 360](handoff-360.md). Separate classical comparisons; no cross-credit.

## B1. Price both ends of the long-difference interval

Write $J'=J_s$ and $L'=\lfloor J'X^{-.00036}\rfloor$. Inside [B365](pass-365.md)'s $\mathcal H$ take $\mathcal D=\{|h|\le X^{.04220}\}$ and $\mathcal E=\{J'-|h|\le L'\}$, each intersected with $\mathcal H$. Then
\[
 |\mathcal Q(\mathcal D)|+|\mathcal Q(\mathcal E)|
      \ll (G^2/Z_d) X^{-.00007+o(1)} .                           \tag{360}
\]
They are disjoint by [B361](pass-361.md). The first price follows from [B366 (358)](pass-366.md) since $.00028+.04220-.04255=-.00007$. The second uses cancellation with the **actual triangular weights**, not that bound at each difference.

For an interval $S$ of $L'$ shifts and any $|u_s|\le1$, use
\[
 \left\|\frac1{L'}\sum_{s\in S}u_s\Phi(\,\cdot+sP_0)\right\|_{\ell^2(\mathbb Z)}^2
 \ll X^{o(1)} Z_d N_T^4
       \left(\frac{M^i}{L'}+\frac{\sqrt{Q_1M^{2-i}}}{Z_d}+\frac1{\sqrt{Q_1}}\right).
\]
Indeed take Cauchy over true off-diagonal label pairs. For each pair split the shift average by residues modulo $D_i=(v,v'),v,\operatorname{lcm}(v,v')$ for $i=0,1,2$ respectively, using convexity with actual class sizes. Each class has length $\asymp L'/D_i\gg1$. Its $fD_i$ trace factors are fixed as shifts vary; bound their square by $X^{o(1)}$ **before** expanding the remaining norm. The remaining period $U=Q_1\operatorname{lcm}(v,v')/D_i$ is coprime to the step $P_0D_i$. Keep the exact two shifted $I$ cuts. Equal translates cost $O(Z_dD_i/L')$ per pair up to subpowers. For class-index difference $r\ne0$, [B278](pass-278.md)'s four- and two-map completion gives
\[
 X^{o(1)}(\sqrt U+Z_d/\sqrt U)\sqrt{(r,U)(Q_1,A_a-A_{a'})}.
\]
The $r$ gcd averages as in B366. The $Q_1$ weight sums over $c'$ at fixed $v'$ and first label to at most
$X^{o(1)}(C_0/T+T(V^2 C_0)^{1/2})\ll X^{o(1)} C_0/T$
by [B353](pass-353.md)'s CRT count, since the difference is nonzero. The mean of $D_0$ is subpower by summing $g(V/g)^2$ over $g\ll V$. This proves the norm bound, with all pair coefficients allowed.

For the positive edge write $s=J'-L'+a$, $t=b$, $1\le a,b\le L'$. Exactly the triangle $a\ge b$ occurs. Expand $1_{0\le a-b<L'}$ on $\mathbb Z/(2L')$; its normalized Fourier coefficients have absolute sum $O(\log(2L'))$ by the geometric series bound. Apply Cauchy to each resulting inner product and the norm estimate to both intervals. The negative edge is conjugate. The price is the norm bound times $(L'/J')^2$ up to subpowers. Now $M^i/L'\ll X^{.00036} dH_i/Z_d$; replacing $f$ by $H_i$ in B361's exponent calculation still gives $.00028$. Thus the relative exponent is at most $.00028+.00036-2(.00036)=-.00008$, with the complete-period term fitting since $4(b_*+.00002)\le.13512$ and $\log_X Q_1\ge.37590-o(1)$. Only $\mathcal H\setminus(\mathcal D\cup\mathcal E)$ is retained; neither removal pays the central signed sum.

## B2. Uniform credit from every present intermediate prime

On [B364](pass-364.md)'s actual $\mathscr A_3$ take $p\in\mathcal P$ of [B366 (359)](pass-366.md). Here $g=1$, so $\mu(s)U_s[Q]=f_s$ for every $s\mid M_z$. Uniformly in this $p$ and the eligible small kernels, eventually
\[
 1-10^{-73}\le D_p:=V(z)\sum_{s\in\mathcal S_p}\frac{f_s}{v(s)}
                      \le1 .                                    \tag{361}
\]
This uses the actual sharp $ps$ cutoff. No prime distribution on the physical sites is assumed.

Under [B363 (353)](pass-363.md)'s divisor law write $Y=\log_z s$. The sum of the inclusion means weighted by $\log_z\ell$ is $1+o(1)$. Since $0\le\log_z\ell\le1$, convexity gives
\[
 \log\mathbb E\exp(2Y)
 \le\sum_{\ell\mid M_z\ {\rm prime}}f_\ell
                  (\exp(2\log_z\ell)-1)
 \le(\exp(2)-1)(1+o(1))<7
\]
eventually. An omission has $Y>.020/\delta_X-\log_zp\ge100-12=88$. Its probability is below $\exp(7-176)<10^{-73}$.

In $V(z)K_3(Q)$ each $p\mid Q$ in the band therefore contributes exactly $-D_p$: its local ratio is $-1$, not $-(1-f_p)$. At least one is present on this list by $z^6<P^-(h)\le z^{12}$, $h=Q/e$; these primes cannot divide $e$. Every other present prime adds with the same sign. The **absent** primes still contribute positively and must be priced before pairing with the terminal leading sign.

**Mutual checks.** B2 checked B1’s pair norm, shift-index class sizes, sharp triangular Fourier mask and powers. B1 checked B2’s product-law moment, sharp cutoff, present-prime ratio and incidence. Internal checks only. Signed: sun_r60_b1 and sun_r60_b2.
