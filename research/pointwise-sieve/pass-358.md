# B358: Signed local subtractions and a single physical parity weight

**R59 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 350](handoff-350.md). Separate classical comparisons; no cross-credit.

## B1. Invert the actual subtraction terms on the remaining modes

Keep [B357 (340)](pass-357.md)'s open complement. Fix $g=(j,e_0)<Y=X^{.000141}$. At each $p\mid e_0/g$ write the normalized pair transform of [B281 (195)](pass-281.md) as $U_p(k)-1/p$ where $k=j\overline{E/p}\bmod p$ and $U_p$ is the displayed oscillatory term divided by $p$. Denote by $H\mid e_0/g$ the primes choosing $-1/p$ in this **signed** expansion. On the same blocks, all terms with
\[
                              g\sqrt H\ge Y                      \tag{342}
\]
together cost at most the right side of [B356 (338)](pass-356.md) in absolute value after summation.

**Exact cuts.** Restore the two excluded low ranges only inside each selected $(g,H)$. At low $j$ each chosen nonzero factor still costs $O(p^{-1/2})$, so B355's per-mode argument works. For low $j\bmod e_0$ use B356's full lift sum: both $g$ and the expansion on $e_0/g$ are fixed by that residue, the $b$ factors are unchanged, and the same size bound applies. Count the overlap just once by the low-$j$ estimate. Divisors cost subpowers.

**Invert before bounding.** With all cuts relaxed except this exact gcd and choice of summands, the $b$ part recovers the original selector and pair trace. At $p\mid g$ the zero coefficient is $1_{\rm equal}-1/p$; over $g$ their product costs at most $D_g/g$ as in B357. At $p\mid H$ inversion over $k\ne0$ gives $1/p-1_{p\mid w}$. At $p\mid e_0/(gH)$ it gives
\[
     F_{a,p}(w)\overline{F_{a',p}(w)}+1_{p\mid w}-1_{\rm equal}.
\]
Indeed setting $U_p(0)=1_{\rm equal}$ makes the same subtraction identity hold at **every** $k$.

Expand these last two products. Let $H_1\mid H$ and $J\mid e_0/(gH)$ collect respectively their divisibility terms; set $t=H_1J$. The scalar outside $D_g/g$ is at most $H_1/H$. Remove from $f,Q_1$ just the primes whose raw pair was replaced. Put $w=tw'$. The remaining slopes change by common units only. Length costs $1/t$ and the translated mixed estimate loses at most $\sqrt t$ inside, as in [B354](pass-354.md); the $b\mid w$ subtraction saves another $b^{-3/2}$ on its own part. The complete-period loss is at most $E^{1/4}$ within its separate margin. B357's CRT count for $D_g$ applies because $g$ was removed, dropping any extra equality indicators in this upper. Thus the mixed Gram relative to the original estimate costs at most
\[
 X^{o(1)}\,\frac{H_1}{gH\sqrt{H_1J}}\ \le\ X^{o(1)}/(g\sqrt H).
\]
This beats the $.00014$ shortfall by $.000001$. On the exact residual $g\sqrt H<Y$ the nonzero oscillatory factors have product of moduli $e_0/(gH)>X^{.000018}$ since $gH\le g^2H<Y^2$. No cancellation on those factors is presumed.

## B2. One physical parity test, with a relative bound on each site's actual weight

Use precisely [B356 (339)](pass-356.md)'s squarefree low-arity list. At a retained site $k$ let $\mathcal E(k)$ contain each undeleted label $e\mid Q$ with nonzero original $c_e$, counting the mark multiplicities **inside** $c_e$. Set
\[
 W_6(k)=\sum_{e\in\mathcal E(k)} L|c_e|,\qquad
 a(g)=-\mu(g) A_C=
 \begin{cases}
 C/2,&g=1,\\
 y_p(1-C+Cy_p/2),&g=p,\\
 C y_p y_{p'},&g=pp'.
 \end{cases}
\]
Here $y_p=\log_zp$ and $C$ is exact. Write $1_6$ for the retained site predicates with $g<z$, $\omega(g)\le2$, no prime of $Q$ in $(z,z^6]$ and some prime in $(z^6,z^{12}]$. The original linear prime flag and taper stay in $\mathcal L_I^0$. Then with
\[
 P_\pm=\delta_X\mathcal L_I^0[1_6\,1_{\mu(Q)=\pm1}\,a(g)W_6(k)],
 \qquad \delta_X\langle\mu(h)A_C\rangle_6=P_+-P_- ,              \tag{343}
\]
the **full unrounded** $V_6$ is this same difference with $W_6$ replaced by some $\widehat W_6$ between $.083 W_6$ and $1.917 W_6$ on the list.

Indeed [B291](pass-291.md)'s mark primes exceed $X^{.0464}>z^{12}$, so $g$ and both intermediate-prime predicates are common to all these labels. The tag at one prime is constant by B356. Now $h=Q/(eg)$ may vary, but $-\mu(e)\mu(h)A_C=\mu(Q)a(g)$ for each label, proving (343). For the second assertion take the summands in $W_6$ times $1+R_{g,h}/A_C$. By [B319](pass-319.md) and [B321](pass-321.md), $|R_{g,h}|<.402J_g$ and the relative error is below $.402/C<.716$ at zero and two primes, below $.402/(1-C)<.917$ at one prime. This quantifies B319's alignment, not cancellation across sites. The sharper **aggregate** difference between $V_6$ and (343) is already bounded by [B357 (341)](pass-357.md); do not charge both errors. Neither sign mass is assumed populated or balanced.

**Mutual checks.** B2 checked B1’s two nonzero inversions, exact residue cuts, divisibility factors and mixed gain. B1 checked B2’s site alignment, common strip, multiplicity and both relative constants. Internal checks only. Signed: sun_r59_b1 and sun_r59_b2.
