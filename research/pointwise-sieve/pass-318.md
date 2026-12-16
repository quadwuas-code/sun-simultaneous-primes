# B318: Completed mixed-character sums and a physical terminal parity formula

**R55 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 310](handoff-310.md). Separate classical tests; no cross-credit.

## B1. A completed mixed-character bound on arbitrary paired modes, with the phase restored

After the [B315](pass-315.md)–[B317](pass-317.md) deletions, take **any** further list of $\le P X^{-.0014}$ character pairs $(\chi,\psi)$ at each fixed $h,j,c',f$. The list may now depend on the actual $f$, but not on $t$. Its contribution to [B312 (250)](pass-312.md) is
\[
                              \ll X^{-.0014+o(1)} .               \tag{262}
\]
This is an absolute estimate **after** summing the physical phase in $t$. It applies to arbitrary scatter, not just rectangular or product constraints. No spectral coefficient is resampled.

For a retained pair first remove B315's rational-neighborhood mask, temporarily. Apart from $d_\chi d_\psi$ and factors of modulus one, the inner $t$ sum becomes
\[
 \sum_{|t|\le R X^{.00065}}D(t)\,\chi(t+Q_0j)\psi(t+Q_0(j-h))
      e_P\left(\frac{\beta}{(t+Q_0j)(t+Q_0(j-h))}\right),
\]
on units of both arguments, with $\beta\bmod p=(a+b)(P/p)^2W^2h$ a unit at every $p\mid P$. Every complete additive twist costs $O(\sqrt P)$: at each prime the two distinct linear factors have difference $Q_0h$ a unit. Use [Fu–Wan, Theorem 4.6 and Remark 4.7, arXiv version, pp. 16–17](https://arxiv.org/pdf/1303.3650#page=16) with extension degree one. Combining both characters into one power of a generator costs at most two distinct linear factors, regardless of their orders. The additive rational function, even after a linear twist and CRT scaling, has two simple poles. It therefore cannot be an Artin–Schreier difference, whose poles if any have order divisible by $p$. The other degree parameters are bounded absolutely. Multiply the local estimates; neither a split discriminant condition nor an average over $\beta$ is used.

Completion on the stated interval costs only a logarithm: $D(t)$ has a nonnegative additive expansion of total coefficient mass one, and the normalized interval transform has logarithmic $\ell^1$ norm. After division by $\sqrt P$ and multiplication by $|d_\chi d_\psi|\ll1/P$, summing the selected pairs and restoring the original weights gives (262). To reimpose B315's mask, the removed polynomial has pointwise size $O(X^{-.0014})$ by the same coefficient magnitudes. B315 bounded the absolute **envelope count** of the omitted sites, so their intersection with this polynomial is also paid. Arbitrary earlier $t$ restrictions with no such price would not be legitimate.

In particular the sum of absolute values of individual completed terms on the rest would in general be bounded by this argument only by $O(P X^{o(1)})$ after normalization. The original $X^{o(1)}$ four-map estimate is better on their aggregate but still lacks the local $X^{-s_*}$ saving. Neither estimate predicts an actual large value.

## B2. A physical parity formula for the finite terminal profiles

On the small-kernel bins of [B317 (261)](pass-317.md), retain the actual $Q$ with $P^-(Q)>X^\epsilon$ for fixed $0<\epsilon\le .0002$. In [B313 (253)](pass-313.md) take $z=\lfloor X^{.0002}\rfloor$. On a squarefree marked site put
\[
 q=Q/e=g h,\quad g=(Q,M),\qquad
 I_g=1_{\{g\ {\rm prime},\ 1<q_e/h\le z\}} .
\]
Thus $h$ is the **whole** part of this actual quotient above $z$. With $F$ from [B315 (257)](pass-315.md), define
\[
 \Phi(g,h)=\mu(h)\left\{
 I_g\log_Xg+
 \sum_{c\mid h}\mu(c)\sum_{u\mid g}\mu(u)
                F_{\log_X(gc)}(\log_X u)\right\}.                 \tag{263}
\]
The entire normalized terminal contribution is
\[
 \sum_e Lc_e\,\mathcal L_I^0
 [1_{e\mid Q}1_{P^-(Q)>X^\epsilon}1_{Q\ {\rm squarefree}}\Phi(g,h)]
                   +O(\epsilon^{.53})+o_\epsilon(1).
\]
The coefficient $c_e$ still includes all genuine mark signs and multiplicity. No profile here is a claim that a deficient start exists.

**Restoration.** On the retained list the cleanup of [XR022 §2](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md) applies with lower cutoff $X^\epsilon$: square divisors through prime $X^{2/3}$ cost $O(H X^{-\epsilon}+X^{2/3+o(1)})$ by unit Hensel lifts, and larger square divisors cost $O(X^{2/3+o(1)})$ by [B005](pass-005.md). The weights after B314–315 are subpower for fixed $\epsilon$, including the old normalization. For $b=1$ in B314 the unique possible $t$ is $h$; the genuine prime term gives exactly $I_g\log_Xg$ after extracting $L$, up to the paid log error. Keep the tag even at $g=z$. In B315 the possible $a$ are exactly $h/c$; $\mu(a)=\mu(h)\mu(c)$ and $\log_X(q_e/a)=\log_X(gc)+O(X^{-.10}/L)$. The convolution has uniformly bounded variation, so $F_A(s)$ is uniformly Lipschitz in $A$ by translation in the integral, and also in $s$ by the positive-part formula. This proves (263).

**Actual finite test.** Keep separate sorted prime lists for $g$ and $h$, rounded down in $\log_X$ bins of width $\Delta$, with the exact tag $I_g$ fixed before binning. Preserve every slot, including repeated bin values, and accumulate the **original** weighted masses $Lc_e$ in each cell with the actual linear prime and taper. As each list has at most $2.1/\epsilon$ entries, replacing only the log arguments in (263) by bin edges costs $O_\epsilon(\Delta)$ per normalized physical mass. The sum of these absolute masses is bounded in terms of $\epsilon$: use [B314](pass-314.md)'s square on $e\mid Q$ with $P$ sifted through $z$, $Q$ through $X^\epsilon$ and no extra mark. This costs $\ll (L/\log z)V(X^\epsilon)\sum_e\rho_e/e$ before $Lc_e\ll 1/V_D$, and $V(X^\epsilon)/V_D\ll_\epsilon1$. Choose $\epsilon$, then $\Delta$, then $X$; an exact tag never moves with the mesh.

Unlike a table of factor counts alone, (263) retains the complement sign $\mu(h)$ and the clipped endpoint test. It gives a bounded-list terminal comparison, not the signed estimate on that table, the other incidences of (251) or the all-start theorem.

**Mutual checks.** B2 checked Fu–Wan's original Theorem 4.6 and Remark 4.7, both poles, completion and mask restoration. B1 checked B2's squarefree return, divisor roles, moving endpoint and binned weighted support. Internal checks only. Signed: sun_r55_b1 and sun_r55_b2.
