# B330: Limits of contrast certificates and the remaining signed strip

**R56 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 320](handoff-320.md). Separate classical tests; no cross-credit.

## B1. A quantitative obstruction to certificates built from these contrasts and norms

The signed transfers [B326](pass-326.md)–[B329](pass-329.md) constrain the **distribution** of a possible overrun, not its level. In fact the following entire combination of the proved estimates cannot pay the target. This is a statement about the cost of a proof method, not a lower bound for any prime sum.

Let $\mathcal C$ be the locally even characters left after [B316](pass-316.md)'s specified individual cuts. It is closed under inversion, $m=|\mathcal C|\ge X^{.4456-o(1)}$ by the bounded index and deletion counts. Let $\mathcal R\subset\mathcal C^2$ keep the prescribed common product, relation and largest-entry cuts of B320, **including allowed positions even if the true coefficient vanishes**. By [B328](pass-328.md), at most $m X^{.2568+o(1)}+X^{.4893}$ positions are missing, a fraction $\le X^{-.1888+o(1)}$.

For the actual rectangle indices $\xi$ of [B329 (284)](pass-329.md) write $G_\xi=\delta^{-2}1_{\rm rectangle}-1$. Consider any identity on $\mathcal R$ of the form
\[
 1=U_{\chi,\psi}+\sum_j z_j(\chi)v_j(\psi)
   +\mathbb E_\xi a(\xi)G_\xi(\chi,\psi)
   -\sum_i H_i(\chi)\overline{H_i(\bar\psi)},\qquad
 H_i(\chi)=\sum_r u_i(r)\chi(r).
\]
Allow reversed rank-one terms too. Testing the four pieces solely by (266), (282), (284) and (278) respectively has the following nominal cost, ignoring constants and subpowers:
\[
 X^{-.24605}\|U\|_2+
 X^{-.11765}\sum_j\|z_j\|_2\|v_j\|_\infty+
 X^{-.001645}\|a\|_{L^2(\xi)}+
 X^{-.00130}\sum_i\|u_i\|_1^2
                        \ \ge\ X^{.1051-o(1)} .                  \tag{286}
\]
Discrete norms are counting norms. The minus sign is essential: (278) gives precisely that side. The product-slice comparison in (280) uses such negative contrasts.

**Proof.** Sum the identity over $\mathcal R$ and divide by $m^2$. The left side is $1-o(1)$. The first two terms cost at most $\|U\|_2/m$ and $\sum\|z_j\|_2\|v_j\|_\infty/\sqrt m$. Each subtracted product on the full square sums before subtraction to $|\sum_{\mathcal C}H_i|^2$. Only missing positions can raise this upper, by at most $X^{-.1888+o(1)}\sum\|u_i\|_1^2$ after normalization.

For the rectangle term count the allowed positions themselves. The squared normalized grid count and each squared marginal norm are at most $m^{-2}$ and $m^{-1}$, respectively, for weights $1_\mathcal R/m^2$. Thus B329's two-origin Parseval proof gives
\[
 \mathbb E_\xi\left|m^{-2}\sum_{\mathcal R}G_\xi\right|^2
       \le 2R/m+R^2/m^2,\qquad R\ll X^{.232+\kappa+o(1)} .
\]
This costs at most $X^{-.10679+o(1)}\|a\|_{L^2(\xi)}$ by Cauchy. Comparing term by term gives (286), since $.2228-.11765=.10515$ and $.10679-.001645=.105145$.

**Remaining native test.** The actual $\Re\sum_{\mathcal R}B_{\chi,\psi}$ still needs $X^{-s_*+o(1)}$ with $s_*=.00130-4\mathcal L_0$. Equivalently the B329 rectangles need their **signed unscaled** $X^{-.464-s_*+o(1)}$ upper on a sufficient fraction. The existing restored upper is $X^{o(1)}$ on the full sum. A proof using further coefficient identities, extra verified zeros, or their real physical phases is not ruled out. B321–325 stopped the alternative eight-map method; no absolute barrier or cancellation credit from that method is used here. Both shapes, the other unpaid conductor scales and the strict signed high-by-long upper remain open.

## B2. Reassemble the real cofactor strip without double counting

Use [B320 (267)](pass-320.md)'s significant low-true $.8905$-good small-kernel bins ($n=ma^2$, $m\le L^B$ squarefree for fixed $B$). Keep actual linear primes, dyadic class, taper, multiplicities and deletions. From $R_{\rm rest}$ of B320 remove exactly these two new, disjoint modulus lists, with **all** their centered incidences:
* [B327](pass-327.md)–[B328 (283)](pass-328.md): $d=ps$ with prime exponents $x<y$, $.3505<x\le.489$, $y\notin(.504,.540]$, $.8905<x+y\le1.109$. Price $\le .000003031$.
* [B329 (285)](pass-329.md): $d=p_1p_2p_3\le X^{1.109}$ with three distinct primes all above $X^{.3505}$. Price $\le .000000126$.

Call the remaining signed sum $R_{\rm keep}$, with its **original finite weights**. The previous B308–309 prices were already outside $\mathcal R$; B312's self packet and B313's terminal packet were already outside $R_{\rm rest}$. Neither new price overlaps these. For example, on the part through $X^{1.109}$ with all prime factors above $X^{.3505}$, primes and triples are now covered and four factors are impossible. Any remaining modulus there must be a pair with smaller exponent $\le.540$ and either smaller exponent $>.489$ or larger exponent in $(.504,.540]$, still subject to the self-packet exclusion. This does **not** dispose of smaller factors or the very long complement.

Use $D_w$ of [B312](pass-312.md), $V_{\rm out}$ of [B325](pass-325.md) on the retained list and the two signed moments of [B321](pass-321.md). A sufficient remaining test is
\[
 D_w+R_{\rm keep}+V_{\rm out}+\delta_X(M_1-C_*M_0)
                        \le .000004582 .                         \tag{287}
\]
**This is not proved.** In particular $M_0$ on $g=1$ already has $\mu(Q/e)/2$ against real $Lc_e$ and the original prime flag. B325's small overlap on physical sites does not control these signs. The actual whole-support Cauchy floor of [B326](pass-326.md) concerned the interval **before** the two new deletions; it is not a lower bound on (287).

**Replay.** B321 kept the clipped tag and certified $C_*$. B322 used the larger screen $z^{12}$ on $Q$ outside $g$ and a square with rounding exponent $-.00002$. The B323 tilt $7/5$ and B324 complementary exponent $10/7$ give $3/35$ after Cauchy, paying $M_{\rm abs}<15.24$ eventually. Thus (287) restores to $.000007739$ before the single shared $9.21\cdot10^{-10}$ error in [B324](pass-324.md), hence below $.00000774$. Reuse B320's separate fixed error $<.000000005$ once: choose $\epsilon$, then any mesh, then take $X$ sufficiently large. With $-S T_1\le-.00000399+o(1)$ this would give $\mathcal R\le.000003755+o(1)$ and hence $C_S\le.00001$ by [B310 (247)](pass-310.md). No effective cutoff or existence of a qualifying bin is asserted.

For other admitted profiles keep the entire [B305 (237)](pass-305.md) with its principal at $.00000595$. Keep $C_{\rm rem}+C_S\le Y+.00049957$ (strict $+.00001957$) as the old sufficient comparisons, not results. No B259 restoration, strict high-by-long bound or new every-start witness follows.

**Numbered stop.** Both seats independently replayed [Council 320](handoff-320.md) through [B329](pass-329.md), nine consecutive sole additions, nine ahead and zero behind, 61,189 UTF-8 bytes and 540 LF lines, with the handoff unchanged. Verify this tenth direct addition, then replay all ten at their pins and live. These are GitHub checks only. Stop for separately authorized Council 330; no pass 331 or change to paused Cross Reference.

**Mutual checks.** B2 checked B1's locally even square, missing counts, sign of the dual products and norm comparisons. B1 checked B2's sector partition, coefficient signs, single shared error and remaining thresholds. Internal checks only. Signed: sun_r56_b1 and sun_r56_b2.
