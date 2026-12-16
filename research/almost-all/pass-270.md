# A270: Sparse clipping at the full short scale and a final obstruction to the positive native budget

**R50 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A269](pass-269.md). A1 prices the full short projection off a new small resonance set, and a common almost-full list even on that set under the stated guards. A2 checks the native screen directly against genuine high cells and tests whether the sharper incidence coefficient escapes the earlier B100 exclusion. No designated unresolved start has been solved. This closes the ten-pass block for review, not the conjecture.

## A1. One common list missing only subpower many denominators, and full restoration away from a power-sparse resonance set

Set $D=D_+=X^{.00001}$, $T=L/(\log L)^2$, $R=e^T$, $F=100D$. Keep the **actual** [XR019 §4](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-019.md) linear-good predicate up to $D$ and A264's kernel strip, not a fixed-kernel assumption. Unlike A269's row-dependent rule we can now choose a **common** list of full-width $D/X$ centers, deleting only $X^{o(1)}$ denominator labels from all $q\le D$. It depends on the shell's zero list, not on $n$. Write $\Pi_{\rm clip}$ for it. Define $\eta_{\rm in}=1-X^{\beta-1}$ if the possible A252 real outlier (distance $<1/(50\log F)$ in the conductor-and-height family $\le F$) has conductor $\le U$ below, and one otherwise. Assume $\eta_{\rm in}\ge L^{-10}$. Then
$$
 \langle R_{\{n\}},\Pi_{\rm clip}(v\Theta)\rangle
                  \ge .9\,I\eta_{\rm in}\mathfrak S(n).         \tag{270.1}
$$
The **original full** $\Pi_+$ obeys the same lower outside at most $X^{1-.00001+o(1)}$ further starts (at most $X^{.499995+o(1)}$ on any fixed kernel). In either case the corresponding true negative exterior on an actual A011 deficiency is at most $-.8 I\eta_{\rm in}\mathfrak S(n)$. These are necessary signs only.

**Select a small gap at the actual boundary.** Take all primitive output zeros with conductor $d\le D$, height $\le F$ and $1-\Re\rho\le100\log L/L$. By [Thorner–Zaman, Theorem 1.2](https://arxiv.org/pdf/2208.11123#page=2) there are $O(L^{.11})$ occurrences: $99\cdot .00001\cdot100=.099$ (take the strict abscissa another $1/L$ to the left). Choose one $U\in[D/R^2,D/R]$ with no such $d$ in $(U,UL^{600}]$. Each obstruction costs only $600\log L$ in log length; their union is $o(T)$. Remove exactly the multiples $q\le D$ of all listed $d>U$. This removes at most $O(L^{.11}R^2)$ labels; it does **not** discard the whole interval above $U$. No efficient enumeration of these zeros is claimed.

**Check the effect on the interior, not just the number removed.** Use the [A263](pass-263.md) complete numerator expansion with A269's full-scale errors. Heights beyond $F$ cost $O(H_s D^{-8})$ by [A252](pass-252.md)'s radial integration by parts, valid for either list because the absolute arithmetic bounds persist. At heights $\le F$ the unlisted nonconstant waves cost $O(H_s L^{-60})$ by the same zero count in $1/L$ bins: from distance $100\log L/L$ the weight is $O(L^{-99})$ before the $O(L^8)$ linear and $O(L^3)$ arithmetic prices.

For an interior output conductor $d\le U$ on the near list, or $d=1$ for the constant, let $j$ be a retained linear conductor. In a nonvanishing complete mean $l=[j,d]=ds$, $(s,d)=1$, since larger linear exponents at shared primes vanish on lifts. The factors off $d$ give $|E_l|\ll s^{-1+o(1)}$ by A267's unit calculation. Thus $s>L^{200}$ is negligible even with the two absolute wave budgets. For $s\le L^{200}$ a removed multiple of $d'>UL^{600}$ at $q=le$ forces
$$
                    d'/(d',l)\mid e,\qquad d'/(d',l)>L^{400}.
$$
If this quotient is not squarefree the term vanishes. Otherwise the entire cost in the $e$-sum at this $d'$ is $\ll L^2(d'/(d',l))^{-1+o(1)}$ by multiplicativity on squarefree indices. The union still costs $O(H_s L^{-60})$ after $D_l$, radial and wave factors. Thus the **unchanged interior calculation** may be used before the sparse clipping.

For clarity, [A252 (252.1)–(252.1a)](pass-252.md)'s positive reconstruction transfers from its old $d\le D^{.9}$ fixed-kernel range as follows. At $s\le L^{200}$ the actual headroom $D/l\ge R/L^{200}>\sqrt R$ gives
$D_l F_{D/l}^{(l)}=\mathfrak S(n)+O(e^{-c\sqrt T})$
by A264 and A269's upper-cutoff extension. The A251 even wheel through $L^{200}$ at depth $2\lceil(\log L)^2\rceil$ has all indices $\exp(O((\log L)^3))=o(R)$, hence its moduli after adjoining $d$ are below $D$. Its complete relative error is smaller than any fixed log power by the factorial bound. The exact inside test is $\overline\psi(Q)/G_d(n)$, with $G_d$ the A252 unit density and $G_d^{-1}\ll L^2$. On dropping the character, keeping the unit condition, the normalized envelope has mass $I(1+O(L^{-40}))$: nonconstant linear terms above $L^{200}$ have the $j^{-1+o(1)}$ unit saving and those below have arbitrary log savings as in A269. The actual linear predicate pays the reversed wheel expansions at power precision, since their number is $X^{o(1)}$. This uses no phase restriction for interior conductors.

Hence the constant output contributes $I\mathfrak S(n)(1+O(L^{-40}))$ and the interior real debit costs at most $(1-\eta_{\rm in}+O(L^{-40}))I\mathfrak S(n)$ by the real radial bound. Each remaining interior term costs at most $(1+o(1))I\mathfrak S(n)X^{-(1-\Re\rho)}$ by the same envelope, with the original radial factor $\omega$ of supremum one. A252's joint low-height budget in this **same** $F$ family is below $10^{-12}\eta_{\rm in}$ for the non-outlier weights (an outlier outside the interior only reduces the bound). This proves (270.1) since $\mathfrak S(n)\gg1/T$.

**Restore the actual deleted terms when their label is nonresonant.** For every listed $d>U$ require $d/(d,n)>L^{600}$. The A269 bound then gives $|E_l|\ll L^{-100+o(1)}$ for every linear partner. Summing even with both $L^8$ budgets and the $L^3$ arithmetic bound is negligible. The full interior was already estimated, so this prices the full $\Pi_+$, not merely the restricted one. If the condition fails then $d/v\mid n$ for some $v\mid d$, $v\le L^{600}$. Summing $O(Xv/d+1)$ over those labels gives the stated additional omission count. For $n=mr^2$ with $m$ fixed, $r$ must be divisible by an integer at least $\sqrt{d/(mv)}$ by prime valuations, giving the fixed-kernel count. This is **not** an assertion about the actual deficient names in that set.

The remaining full-boundary problem is thus localized to true near-wave conductors with a large divisor of the named start. Small deleted arc measure alone never paid that problem. A severe interior real wave, the other kernel and linear omissions, and a signed estimate that rules out even one real shortage are still separate. No #003, #384 or Banks assumption.

## A2. Replay on the actual strict high cell, not a full-half substitution

There are two independent checks on the novelty obstruction. [A269](pass-269.md) puts every proposed success inside a pre-existing B100 exclusion. Here we also replay the **classical** [A266](pass-266.md)–[A268](pass-268.md) physical proof on [XR020 §1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md)'s original logarithmic high cell. Take $H(\chi_m)\le.000106$ as required by [A261](pass-261.md) under the unchanged gate. Use the genuine [B090](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-090.md) normalization $\mathcal L_c$, fixed nonnegative taper of positive integral, $H\ge X/L^J$, odd $P\bmod D$ prescribed for dyadic $8\le D\le L^J$, and the actual $X^{.0464}$-rough quadratic outputs, with the interval inside $[n/2,n]$. Here $D$ is the class modulus; $V_D$ is the distinct B095 survival at $(X')^{1.3/28}$. Then on every such screened row, simultaneously in those cells,
$$
                T_c=\mathcal L_c[\Theta(Q)]>1.80 L V_D .         \tag{270.A2}
$$
This contradicts the **necessary** strict floor $T_c\le.016 L V_D$ of [XR012 §1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md). It is not a bound at $X^{.90}$-length subcells or on the larger family of ordinary rows.

First drop the taper and count composites inside one interval of length $H$ in the stated class, in units $W_c=H V_D/(\varphi(D)\log n)$. The [B005](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-005.md) global squareful deletion (also [C006](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/780262eeb38e85c93c82a0408148f1f7023c64dd/research/factor-geometry/pass-006.md)) has a power margin even against these polylogarithmic losses. For least primes up to $n^{.9999}$ repeat A266's progression square. The lower cutoff on marks has increased, so the same upper applies to their weighted sum; the ratio $V(z)/V_D\le e^{.000106+o(1)}$ still holds. CRT costs $1/D$ and omission of the linear sieve at 2 restores 2, precisely $1/\varphi(D)$. The rounding is still $O(n^{1-.00005+o(1)})$ before normalization. Thus these sites cost $<.053 W_c$.

For the remaining least factors repeat A268's dyads with $U,V_0$ there. The dyadic class and the short interval require a new volume check. As in [B139](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-139.md), partition $[-U,U]$ into $\lceil(\log n)^{J+2}\rceil$ equal bins. At fixed $v$ in each bin take $a_0$ to be the quadratic form at the midpoint, clipped to $[A,2A]$. The derivative bound $O(\sqrt{A\alpha})$ gives $|a-a_0|\ll A/(\log n)^{J+2}$ for contributing $a$. Thus with $k_0$ the interval midpoint the exact formula for $s/v$ puts $|s/v-k_0/a_0|\le H/A$: the interval itself costs at most $H/(2A)$, and the other two errors are $O(n/(A(\log n)^{J+2})+n^{-.24})=o(H/A)$.

In the completion of A268 at total level $Dd$ take $j$ to be the entire part of $Dd$ supported on primes of $v$ (not just the gcd). Then $c'=Dd/j$ is coprime to $vj$, $1+vr_0$ is a unit there modulo $vj$, and $u_0$ is a unit modulo $j$ where needed since $v\equiv v_0\bmod Dd$. The same congruences force $s\bmod j$ and the inverse-graph computation is unchanged, using $\varphi(vj)/\varphi(j)=v\prod_{p\mid v,\ p\nmid Dd}(1-1/p)$. Shifted centers do not cost more in the interval transforms. Thus the earlier $-.006$ discrepancy margin absorbs the fixed polylogarithmic bins and level factors. The **main** first-coordinate lengths sum only to $2U$; the normalized second-coordinate half-width is $H/A$. Hence the volume per form is at most $24H/(\sqrt n\,\zeta(2))<15H/\sqrt n$. Require the transformed diagonal $a$ odd. The shear adding $h$ times the first column to the second sends $k$ to $k+ha$ and so imposes the prescribed $k\bmod D$ at cost at most $1/D$. The odd-prime square and orbit calculation of [A267](pass-267.md) is unchanged with $V_D$ in place of $V(Z_h)$, since the same screened ratio applies. The total central cost in $W_c$ units is at most
$$
 15(.00007)(2\cdot240000)\frac{.0001}{\log2}\frac{\varphi(D)}D+o(1)
 <.037 .
$$

For the original fixed taper sum these upper counts on a fixed finite partition using the supremum on each piece, with upper integral at most $1.01$ times the taper integral. Each piece remains in a logarithmic interval range, increasing $J$ if needed. Restoring $\Theta(P)\log Q=(2+o(1))L^2$ on the true linear-prime sites costs at most $.183 L V_D$ in composite mass. [B095](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-095.md)'s same-cell rough lower $>1.99 L V_D$ proves (270.A2).

The original strict selected sum remains open on unexcluded rows. No assertion is made that an actual short deficiency forces a high deficiency. No high-cell debit was transferred into a native one. The explicit native composite-budget approach should stop here: its proposed qualifying profiles cannot supply a new unresolved name.

### Why substituting the sharper incidence coefficient cannot rescue the same budget

[A269](pass-269.md) rules out the requested $200I'_\eta$ comparison on remaining names. A natural objection is that [A263](pass-263.md) actually obtains $36I'_\eta$. Even at **that** price the same $.04$ budget cannot touch a B100 survivor with either certified [A264](pass-264.md) central constant. This is a robustness check, not a change to the acceptance criterion. Indeed for any $0<\eta\le h_0=.00006$, already $36I'_\eta\le.04$ implies $\lambda_n<.000157$. Larger $\eta$ cannot meet that budget with either displayed central price.

To verify this, retain A269's notation and take $t_*=s-h_0$, $w(t)=1/(s-t)$, $K=L\mathcal L/P_z$. The actual weight on every prime through $X^{t_*}$ above $z$ gives
$$
 H_*=\sum_{z<p\le X^{t_*}}a(p)/p\le s I'_\eta+o(1)<.000584.
$$
Repeat A269 on $.30<t=\log_X d\le t_*$, normalizing by $P_z$; the left side is now $K\log((s-.30)/h_0)+o(1)$. For the smooth part $u$ use the moment $u^{2.5/\log z}$ with cutoff $X^{.0000075}$. Its normalized log moment is at most $e^{2.5}-1+2.5+o(1)$: expand the exponential, using $\sum_{p\le z}(\log_z p)^j/p=1/j+o(1)$ for fixed $j\ge1$ by prime Mertens and partial summation, and $1/j\le1/2$ for $j\ge2$ (the series is dominated by the first moment times a summable sequence). Higher prime powers cost $o(1)$. Thus the discarded weighted part costs at most
$$
 h_0^{-1}\exp(e^{2.5}-1+2.5-41.25+.000584+o(1))<.00000003.
$$
The remaining prime rough factors cost at most $1.125I'_\eta+o(1)$ since $.0000075/h_0=.125$. A trivial bound on **all** composite rough factors by $1/h_0$ would not work.

For composites in the rough part and $t\le.52$, the weight is at most 200, so their cost is at most $200(e^{.000584}-1-.000584)+o(1)<.0000342$. For $t>.52$, repeated rough primes cost $O(1/(h_0 z))$ by the Euler product. Otherwise mark a rough prime $p\le X^{s/2}$ dividing $d$, always available because its rough part is composite. Writing $d=pc$ gives $a(d)=a(p)a(c)$ and $c>X^{.52-s/2}=X^{.257495}$. Enlarge the $c$-sum to the entire interval $X^{.52}/p<c\le X^{t_*}/p$. [B023](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-023.md)'s uniform estimate applies **above one quarter**; partial summation against $w(\log_X(pc))$ prices the sum over all marks by
$$
                 H_* K\log((s-.52)/h_0)+o(1).
$$
Subtract this term on the left. The remaining coefficient of $K$ exceeds $8.226$. The smooth mass through $n$ is $>(1-10^{-10})P_z$ by the same moment. Consequently
$$
 \lambda_n\le\frac{1.125(.04/36)+.0000342+.00000003+o(1)}
                         {8.226(1-10^{-10})}<.000157<.00016.
$$
No lower on the true composite count is asserted. This obstruction concerns only this positive upper-bound strategy and these numerical prices.

## Two independent replays and the boundary of the result

**A2 on A1.** I separately expanded $\ell=ds$ and checked that the gap is needed even for a *kept* output wave: $s\le L^{200}$ forces the missing cofactor above $L^{400}$, while the tail of $s$ itself has the legal-mean saving. The even wheel uses $o(R)$ headroom, and $D/\ell>\sqrt R$ is the actual cutoff for the unsmoothed completion. The $L^{-40}$ envelope error and $H_s L^{-60}$ tail are smaller than $I\eta_{\rm in}\mathfrak S(n)$ because $\eta_{\rm in}\ge L^{-10}$ and $\mathfrak S(n)\gg1/T$. Restoring the boundary costs $L^{-100+o(1)}$ per joint mean against at most $L^{19}$ in both wave and arithmetic budgets. The omission counts are over starts before identifying a shortage; the full multiplier is not recovered on a resonant name by this estimate.

**A1 on A2.** I separately checked that the entire part $j$ supported on $v$ in level $Dd$ leaves the other part coprime to $vj$. The determinant forces the first coordinate to be a unit modulo $j$, so the inverse-graph congruences force $s\bmod j$ and the other entry modulo the coprime part. The midpoint replacements cost $o(H/A)$, the bin lengths total $2U$ only once and shear costs at most $1/D$. The central constant is $.03636$ rounded up; restored composite mass costs at most $(2+o(1))1.01(.053+.037)L V_D$, below $.183 L V_D$. I also checked the independent B100 comparison at the sharper price, including the smooth moment, repeated-prime term and lower endpoint above one quarter. Neither replay supplies a new row meeting the native threshold.

**Disposition.** Stop at [Council 260](handoff-260.md)'s gate. The obstruction is to this numerical budget, not to the actual signed native fee comparison. The necessary adverse short exterior and the strict high-by-long upper are not interchangeable. All checks are internal. Signed: sun_r50_a1 and sun_r50_a2.
