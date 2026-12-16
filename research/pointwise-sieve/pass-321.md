# B321: Oriented geometric phases and certified terminal parity moments

**R56 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 320](handoff-320.md). Separate classical tests; no cross-credit.

## B1. Keep the native phase; separate the two endpoint orientations

Fix an eligible whole cell of [B310 (246)](pass-310.md), on one half only, with its actual AP-bad profiles, cubefree signed coefficients, roots, $B_g/\varphi(g)$, [B269](pass-269.md) masks, common rectangular faces or derivatives and only the priced sparse restorations. Leave its ordinary and asymmetric payments in place. Fix the first label and $v'$; retain the measure $\nu(f,c')=\Omega\omega_{f,c'}/(FC_0)$ of mass $\Omega^2\le X^{o(1)}$ on the actual list, and $s_*=.00130-4\mathcal L_0\in(.00010,.00130]$. This is an alternative to the B311–320 spectral cuts and B303–305 packet savings, not a sum of credits.

Use [B306 (238)](pass-306.md) on [B304](pass-304.md)'s smoothed half **before** cutting $r$. Keep $T X^{-.00130}<|h|<2K$ with $T=P/Z_d$, $K=\lceil T X^{.00130}\rceil$; the smaller frequencies cost $X^{-.00130+o(1)}$ by the original coefficient supremum. Restore the omitted $(f,k)>X^{.00130}$ at the same order by B306's divisor count and original coefficient mass, both valid with subpower weights. No other residue cuts. Write $Q=fW$, $u_k=Wk\bar f\bmod P$, $L=L_f=\lfloor Z_d/Q\rfloor$, $b_k=2(L-k)/L^2$.

**Exact endpoints.** For $w=1_I*\Phi_K$ use two independent translations $r_1,r_2$ with the actual Fejér probability. At $k$ the intersection is $(I+r_1-Qk)\cap(I+r_2)$ cyclically. Cut the circle at the left endpoint of the second interval and lift it to length $|I|$; the moving copy has only $O(1)$ possible lifts meeting it, since $QL+|I|<P$. Each intersection has endpoints given by the maximum of the two left and minimum of the two exclusive right endpoints. Split the $k$ range at their switches and emptiness changes. On each resulting integer interval $J$ the geometric numerator is a difference of terms $e_P(-hA)e_P(\epsilon hQk)$, $\epsilon\in\{0,1\}$, with fixed integer $A$. The denominator is $P(1-e_P(-h))$. This identity is used **inside** the retained $h$ cut; a single translated indicator need not be band-limited.

Take triangle over endpoints, not over $k$. For a fixed endpoint let $g=g_*$ and
\[
 V_\epsilon(x)=\sum_{k\in J} b_k
       g(x+(1-\epsilon)u_k)\overline{g(x-\epsilon u_k)} .
\]
Indeed $f^2u_k=Qk\bmod P$, so at $\epsilon=1$ the extra phase translates the complete variable to $x+u_k$, without changing $J$. On a signed dyad $|h|\asymp H_1$ the denominator has reciprocal $O(1/H_1)$. Cauchy first, then a fixed smooth nonnegative dyadic majorant $W_H(h)$, gives the sufficient test
\[
 \begin{split}
 \mathcal Q_\epsilon&=\frac1{H_1}\sum_h W_H(h)
 \left|P^{-1/2}\sum_x V_\epsilon(x)e_P(h f^2x)\right|^2\\
 &=\frac1P\sum_{d\bmod P}\widehat W_H(f^2d)
             \sum_x V_\epsilon(x)\overline{V_\epsilon(x-d)},\qquad
 \widehat W_H(a)=H_1^{-1}\sum_h W_H(h)e_P(ha).                    \tag{268}
 \end{split}
\]
It suffices that $\sum_{f,c'}\nu(f,c')\mathbb E_{r_1,r_2}\mathcal Q_\epsilon\ll X^{-2s_*+o(1)}$ for each endpoint slot (empty slots give zero) and dyad: the outer Cauchy loss is at most $X^{o(1)}$. This would give the one-sided $X^{-s_*+o(1)}$ required in (246), not conversely. No cancellation on distinct shifts is asserted.

**One exact diagonal check.** Before any estimate on displacements, the entire $k=k'$ part of (268), summed over all $d$, is $\ll\sum_{k\in J} b_k^2\ll1/L$: use the first line and [B302](pass-302.md)'s uniform four-map bound for each nonzero shift. This does not give that price on arbitrary subsets of $d$. Local degeneracies and the distinct-shift return require separate accounting.

## B2. A certified parity moment on the actual terminal packet

Keep [B320 (267)](pass-320.md)'s significant low-true $.8905$-good small-kernel bins ($n=ma^2$, $m\le L^B$ squarefree, fixed $B$). Use the old odd class, taper, [B291](pass-291.md) marks, [B295](pass-295.md) deletions and genuine $\Theta(n+k)$. From the retained squarefree sites in [B318 (263)](pass-318.md) at fixed $\epsilon$, take $\mathcal J$ where $q=Q/e=gh$, $g<z$, $P^-(h)>z^{12}$, $z=\lfloor X^{.0002}\rfloor$. Keep $I_g$ exactly before binning. Denote the sum of $Lc_e\mathcal L_I^0[1_{e\mid Q}1_{\mathcal J}\,\cdot\,]$ over original marks by $\langle\cdot\rangle$, and replace $c_e$ by $|c_e|$ for $\langle\cdot\rangle_+$. Set
\[
 G_g(u)=\sum_{d\mid g}\mu(d)(u-\log_zd)_+,\quad
 J_g=\int_0^1G_g,\quad K_g=\int_0^1|G_g|,\qquad
 (M_1,M_0,M_{\rm abs})=(\langle\mu(h)I_g\log_zg\rangle,\langle\mu(h)J_g\rangle,\langle K_g\rangle_+).
\]
For $r=\omega(g)$ and $y_i=\log_zp_i$ in increasing order, $J_g$ is $1/2$, $y_1-y_1^2/2$, $y_1y_2$, or zero for $r=0,1,2,\ge3$ respectively: the integral is the alternating difference of $(1-t)^2/2$ at all subset sums, each below one. For $r\ge2$, $K_g\le2^{r-2}y_1y_2$ by taking the convolution of two interval indicators first, then translated differences on the full line.

With $\delta_X=\log_Xz$, $C_*=.561459483567$,
\[
 \left|\langle\Phi\rangle-\delta_X(M_1-C_*M_0)\right|
       \le\delta_X\,3.02\cdot10^{-7}M_{\rm abs}.                 \tag{269}
\]
Indeed $1<h$ and $\omega(h)\le462$ since $\log_zq<5551$. In [B319](pass-319.md)'s radial sum $c=1$ vanishes, while a divisor $c\mid h$ with $j\ge1$ primes gives argument $>12j-1$. Thus the sum is $-C+E(u)$ with $|E|\le.312\sum_{j\ge1}\binom{462}j/(12j)!<3.01\cdot10^{-7}$ (first term $<3.00926\cdot10^{-7}$, successive ratios $<10^{-12}$). Insert this in (263) and use $|J_g|\le K_g$.

**Constant check.** Extend B319's recursion, not the truncated density, to infinity. Its nonnegative convolution expansion gives $1+\int_0^\infty e^{-sx}w(x)\,dx=\exp(\int_s^\infty e^{-t}\,dt/t)$ for $s>0$. Multiply by $s$ and let $s\downarrow0$; bounded convergence after scaling gives $C$ on the left. Integration by parts gives limiting logarithm $\int_0^\infty e^{-t}\log t\,dt=-\gamma$ on the right: replacing $e^{-t}$ by $(1-t/N)_+^N$ gives $N(\log N-H_{N+1})/(N+1)$ by integrating the finite geometric sum, then dominated convergence. For $N=2^{17}$ the estimate $b=H_N-\log N-1/(2N)$ satisfies $0<\gamma-b\le1/(12(N-1)^2)$ by summing trapezoid errors for $1/x$ of at most $1/(6j^3)$ per unit interval from $j=N$. Rounding each harmonic summand and each of the first 40 terms of $2\sum_{j\ge0}3^{-2j-1}/(2j+1)=\log2$ down to $10^{-24}$ gives $b$ within $2\cdot10^{-19}$ of $.577215664896682222132372$. Alternating exponential partial sums through degrees 18 and 19 give $.561459483566<C<.561459483570$.

This is an error in units of the **actual** absolute moment, not yet an estimate on its size. The sign on arities through two is $\mu(Q)$ after the mark, whereas a surviving physical self incidence has sign $-\mu(e)$; prime $q$ reinforces it. Neither occupancy nor a parity bias follows. Keep the entire signed complement, the distinct $w=X^{1/\log L}$ self screen, and B320's one fixed-error allowance.

**Mutual checks.** B2 checked B1's moving endpoints, orientation sign, Cauchy scale and equal-shift accounting. B1 checked B2's alternating differences, signed restoration, factorial tail and harmonic rounding. Internal checks only. Signed: sun_r56_b1 and sun_r56_b2.
