# B283: Expose the actual quadratic amplitudes and cancel the low interior

**R52 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 280](handoff-280.md). Whole-cell and upgraded-bin tests remain distinct.

## B1. Retain only broad nondegenerate dual bands and expose the quadratic amplitudes

Retain the residual **signed** sum in [B282 (197)](pass-282.md) with all [B281 (196)](pass-281.md) weights. Let $P_*$ be the exceptional prime in the single shape or the product of the two exceptional primes in the pair shape. Write $R=P_*T$, retaining all smaller rough factors in $T$. The following additional deletions have total absolute cost $O(X^{-.0684+o(1)})$ in the **original** $dZ_dN_d^2$ Gram units:
\[
 |h|\le (R/Z_d)X^{-.0386}\ (h\ne0),\qquad
 (h,R)\ge X^{.0772},\qquad\text{or a subtraction at }p\mid P_* .
                                                                    \tag{199}
\]
These concern only the complete transform, not the original interval endpoints. The zero mode is already paid.

Indeed $\sum_{1\le h\le H}(h,D_{ii'})^{1/2}\ll X^{o(1)}H$ by divisor expansion. Use $O(Z_d)$ for the interval transform in the first test instead of $O(R/|h|)$; the resulting bound gains $X^{-.0386}$ over B282's $X^{-.0298}/d$. For the second, group by $b=(h,R)$, retaining the full $b^{1/2}$ loss, and use $\sum_{0<|h|\le R,\ b\mid h}1/|h|\ll(\log R)/b$. This gives the same gain. It removes every $p\mid P_*$ dividing $h$. For the remaining $h$ expand each (195) at $p\mid P_*$ as the displayed Kloosterman term minus one. Each term with at least one subtraction gains $\ge X^{.1108}$ as a factor over the Weil envelope since $p>X^{.2216}$. Use the same complete gcd estimate elsewhere. These are absolute error estimates on the indicated pieces only.

**Exact remaining coefficients at $P_*$.** With $p\mid P_*$, $\chi_p$ the quadratic character, $j=h\overline{R/p}$ and $u=\gamma_p/A_i$, $u'=\gamma_p/A_{i'}$, the retained local expression is
\[
 \sum_{x\bmod p}\chi_p((x-u-u')^2-4uu')\,e_p(x/j).                 \tag{200}
\]
Indeed the change of variable in the Kloosterman sum gives phase $(u+u'+y+uu'/y)/j$ for $y\ne0$; the number of preimages of $x$ equals one plus that character. The constant sums to zero since $j\ne0$. Distinct unordered integer label pairs give distinct monic quadratics: equality forces the same sum and product modulo $p$, then equality of the unordered pair since both positive labels are below $p$. This does not imply disjoint roots. In particular $uu'$ is a square precisely when $\chi_p(w_0w'_0)=1$, not when the integer kernels agree.

For clarity, write $W_R(h)=\sum_{z\in I_d}e^{2\pi ihz/R}$, $L_{ii'}(h)=\prod_{p\mid T}T_{p;i,i'}(h\overline{R/p})/\sqrt T$ (the division is once for the product), and $J_{ii'}(h)$ for the product of (200) divided by $\sqrt{P_*}$. The still-unpaid one-sided gate in these bands is
\[
 \Re\sum_{i,i'}^{\rm rem} a_i\overline{a_{i'}}
    \frac{1}{d\sqrt R}\sum_{h}^{\rm rem} W_R(h)L_{ii'}(h)J_{ii'}(h)
 \ \le X^{-.0683+o(1)}dZ_dN_d^2 .                                \tag{201}
\]
Both remainders mean exactly the preceding cuts (with $-R/2<h\le R/2$). In particular $R$ can vary inside the pair sum. Neither (200) nor its nonsquare case licenses unrestricted orthogonality on this weighted interval. The noncritical bands remain separate.

## B2. Cancel the entire interior of the low Möbius part before pricing it

Keep the true two-prime marks on exactly [B281](pass-281.md)'s bins and let $L_2$ be their low contribution in the same units as [B282 (198)](pass-282.md). The following regrouping avoids summing two large opposing sieve bills. For one mark let $\mathcal S_m$ be all $m$-subsets of the distinct prime factors of $r=Q/v$ with exponent sum $s=\log_Xe\le\beta=.889-x$; write $d=\beta-s$. All such primes are inside the $.749$ cutoff. Write $J=\sum_{m=0}^8(-1)^m|\mathcal S_m|$. The exact low coefficient before $\log r$ is
\[
 -\tfrac12+\tfrac\kappa2\sum_{\mathcal S_1}W_e+\tfrac72 J
 -\tfrac72\sum_{\mathcal S_7}(\kappa W_e-1)
 +\tfrac72\sum_{\mathcal S_8}(7\kappa W_e-8).
\]
Both correction sums have positive summands; the first is subtracted. No higher-order alias is hidden in $J$.

If $\mathcal S_1$ is empty, $J=1$. Otherwise toggle its least prime of exponent $t$ in every subset. The only unmatched sets omit that prime and have $d<t$. Hence every member exponent in such a set exceeds $d$, and every unmarked prime of $r/e$ also has exponent $>d$. In particular $s>md$ or $s>m\beta/(m+1)$. For $m=1,3,5$ define $\mathcal U_m$ by the **actual** unmatched condition: $e\in\mathcal S_m$, $P^-(r)\nmid e$, $\log_XP^-(r)>d$. The cost still to pay is the true $\mathcal L_I[\log r\cdot(\ldots)]/(LV_D)$ summed over marks, with
\[
 (\ldots)=\sum_{\mathcal U_1}(7/2-\kappa W_e/2)
  +\tfrac72(|\mathcal U_3|+|\mathcal U_5|)
  +\tfrac72\sum_{\mathcal S_7}\kappa W_e .
\]
Call this nonnegative sum $D$. The last term covers every order-seven loss even when not matched. We have
\[
                         L_2>-.0841-D .
\]

**Payment of the constant.** Drop unmatched positive terms and the eighth correction. Charge $-M_2/2$ in [B277](pass-277.md)'s notation, with $M_2/(LV_D)<.238$. Indeed the upper version of its 72 cells of width $\Delta=.0005$ uses $(D_0/z)\sum\Delta(1.001)(2-l)\log(h/z-1)/l<.23786$, $h=l+\Delta$, $z=.0464$, $D_0=1.3/28$. Using (198)'s upper arithmetic in order $\Delta,D_0/z,1.001,(2-l)/l,\log(h/z-1)$ gives $23785615945832893765$ units.

In addition to the singleton credit inside $D$, keep the disjoint part of $\kappa W_e/2$ on $z<u=\log_Xp\le .1745\le\beta/2$. None belongs to $\mathcal U_1$. Its residual ratio through $z$ exceeds $3.75$, giving $f>.96$ by $3.562\log(2.75)/3.75$. The **unmultiplied** marked harmonic density integrated over $x$ exceeds $.2369$ by B277's lower cells. Thus before arbitrarily small errors the additional credit exceeds
\[
 .2369(.96)\frac{.34}{2.115}
 \left(\log\frac{.1745}{.0464}-\frac{.1281}{.349}\right)>.035 .
\]
Use the same lower log series, actual marked-prime exclusions and sifted-list squareful cleanup as in B277. This is a lower on an extra incidence of a **two-prime** mark, not on B282's surviving prime mark. No positive lower is used for any residual ratio at most two. Combining with (198), the low sum exceeds $-.6691-D$. This is still a diagnostic lower: $D$ and the signed high complement are unpaid.

**Mutual checks.** B2 replayed the nonzero-frequency cuts, the quadratic-character identity and the remaining weighted gate. B1 replayed the least-prime toggle, correction signs, outward 72-cell price and singleton lower. Internal checks only. Signed: sun_r52_b1 and sun_r52_b2.
