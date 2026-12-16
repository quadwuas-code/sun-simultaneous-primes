# B303: A paid shift-frequency tail and signed matching on both sides of a moving threshold

**R54 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 300](handoff-300.md). Separate classical comparisons; no cross-credit.

## B1. An exact positive return and a paid tail in the shift frequency

Use [B302](pass-302.md)'s actual $P,Q_0,L_0,g,I$ on each half, with the full $G$ before subtractions. Put
\[
 D(t)=\left|L_0^{-1}\sum_{s=1}^{L_0} e_P(ts)\right|^2,\qquad
 a_h=P^{-1}\sum_{x\in I}e_P(-hx),\qquad
 R=P/L_0,\quad T=P/Z_d .
\]
Including the diagonal shift, the exact nonnegative bracket before majorization is
\[
 \mathcal N_{ii'}=\frac1{L_0}\sum_{x\in I}|g(x)|^2+
                 \frac{\mathcal E_{ii'}}{L_0^2}
  =\sum_{r\bmod P}D(Q_0r)\left|\sum_h a_h G(r-h)\right|^2 .          \tag{232}
\]
Indeed all translated supports lie in one interval shorter than $P$. Embed that interval modulo $P$, then use Plancherel on the translated average of $1_Ig$, with no replacement of the triangular differences or hard endpoints. The added diagonal is $\ll X^{o(1)} Q_0$. Thus on this same list the one-sided aggregate of B302 is equivalent, up to subpowers, to its price on (232).

**Tail payment.** It suffices to keep just $|Q_0r|_P\le R X^{.00065}$, where $|\cdot|_P$ denotes least absolute residue. In expanding the square, one may also drop all $(h-h',P)>1$ and $|h-h'|_P\le T X^{-.00130}$. These are sequential deletions on the square, not a pointwise assertion about the two individual transforms.

Indeed $\sum|a_h|\ll\log P$ and $|a_h|\ll\min(1/T,1/|h|_P)$ with the first bound at zero. For each exceptional prime $p\mid P$ the mass in one class of $h\bmod p$ is $\ll1/T+(\log P)/p$ by spacing. Using $\sum_r D(Q_0r)=R$ and $|G|\ll1$, nonunit differences cost $\ll X^{o(1)}(Q_0+R X^{-.2216})$ since $R/T\ll Q_0$. This includes equality.

If $(h-h',P)=1$, every complete additive twist in $r$ of $G(r-h)\overline{G(r-h')}$ is $\ll X^{o(1)}\sqrt P$. Expand both transforms: orthogonality leaves a translate of $g$ against $\overline g$ with twist $h-h'$ at each prime. Even at zero translate the twist is nonzero, so [Fouvry–Kowalski–Michel, Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18) applies to the four maps, allowing repetition; the trace-at-zero convention costs $O(1)$ locally. Hence the same bound up to logs holds on **every** interval of $t=Q_0r\bmod P$ with any additive twist by completion.

On the discarded tail $D(t)=|1-e_P(L_0t)|^2/(L_0^2|1-e_P(t)|^2)$. Keep the numerator as three additive modes; the reciprocal denominator is monotone on each sign and $\ll X^{-.00130}$ there. Partial summation and the $\ell^1$ bound on $a$ pay the tail. On the central range, the same argument on $|t|\ge R$ and bounded variation on $|t|\le R$ cost $\ll X^{o(1)}\sqrt P$ per unit difference. The remaining small differences have total coefficient mass $\ll X^{-.00130+o(1)}$ by the $1/T$ bound and $T\ge X^{.086-o(1)}$. Each deletion therefore fits $\sqrt P X^{-.00130+o(1)}$. The central signed unit differences remain unpaid. This is an alternative expression for the shift test, not an extra saving on (230) or on the asymmetric period.

## B2. A signed payment even with the two lag directions priced separately

Keep [B302 (231)](pass-302.md)'s $U$, $G$, $f_e^{\,U}$ and all actual unit samples $s=(e,k,q)$ with $b_s=b_e(q)$. Define
\[
 R_s(m)=\frac e{Y_e}\,1_{m\equiv q\bmod e},\qquad
 H_s(m)=\frac e{\varphi(e)Y_e}
   \left(1+\sum_{\substack{d\mid e\\d>X^{.6030}}}K_d(m,q)\right)
       \qquad(m\in\mathcal V_e),
\]
zero elsewhere, using [B298](pass-298.md)'s exact primitive kernel. Thus $H_s$ includes **both** the principal and the remaining nonprincipal modes. For arbitrary vectors $u_s,v_m$ of norm at most one in a common finite-dimensional Hilbert space, uniformly in the dimension,
\[
 \left|\sum_{s,m} b_s\langle u_s,v_m\rangle\{R_s(m)-H_s(m)\}\right|
       \ll X^{-.0001+o(1)}.                                      \tag{233}
\]
This is an aggregate signed bound, not absolute values inside the sum. In particular one may use a separate bounded test of $m$ on **each** side of any moving threshold $m\le T_s$ and multiply by $G(m)$. Indeed split the prefix into disjoint binary blocks, one per scale. At a fixed scale use orthogonal coordinates indexed by blocks, selecting the prescribed block for $s$ and the unique containing block for $m$. Sum logarithmically many scales, absorbing $|G|\le X^{o(1)}$. This permits in particular both signs of $m-q$, and any selected sublist of physical sites with their original weights.

**Proof.** First insert the missing kernels $1<d\le X^{.6030}$ in $H_s$. Their total tested cost is bounded just as in [B296 (220)](pass-296.md) and [B297 (222)](pass-297.md). In the disjoint radial block sum use $v_m$ in place of $\Theta(m)$; expand the vector square by coordinates and sum the scalar large sieve, using $\sum_{m\asymp N}\|v_m\|^2\ll N$. The matching sample sums carry $H b_s u_s$ with $H=|I|$, of subpower norm; orthogonality and the very same residue multiplicities bound their total square by $X^{o(1)}R H$ times the B296 or B297 multiplicity on $d\asymp R$. Conjugate coordinates as needed. Vector Cauchy now has exactly the old factors $1/(HY)$ and the old exponents. No independent measure on the physical labels is used.

On $(m,e)=1$ the enlarged kernel equals $R_s$ by orthogonality. On nonunits, if a prime $p\mid(e,m)$ then $p\nmid d$ for a nonzero term. For $b\mid d$ the conditions $p\mid m$, $b\mid m-q$ give $\ll Y_e/(bp)+1$ integers. Thus after multiplying by $\varphi(b)$ and the normalization, summing over the bounded divisor lists costs $\ll X^{o(1)}(X^{-.0464}+e/Y_e)$ per sample, including $d=1$. This proves (233).

**Return to the signed expression.** The principal kernel in $M_U$ currently acts on $\Theta$, not $G$. For each $s$,
\[
 \frac e{\varphi(e)Y_e}\sum_{m\in\mathcal V_e}(\Theta-G)(m)
       = f_e^{\,U}+O(X^{-.0464+o(1)}).
\]
Indeed replace $\Theta$ by $\Lambda$ with cost $O(X^{.55475+o(1)}/Y_e)$, sum $F$ by ordinary floors, and remove $u$ sharing a prime with $e$ from its density by the harmonic bound $\ll X^{o(1)}\sum_{p\mid e}1/p$; also $e/\varphi(e)=1+O(X^{-.0464})$. This cancels exactly the displayed density in (231) up to that error. Orient $D_*(G)$ at $b_s$ and restore lags as in B302. Its negative return and the remaining positive $H_sG$ therefore cancel in aggregate by (233), **even separately above and below the physical $q$** (the equality mode fits the same test). This does not drop unpaired high terms or compare different masks.

What remains, up to $O(X^{-.0001+o(1)})$, is the signed physical $F(q)+G(q)$ against $b_s$ plus the two original $J_e$ terms of [B300 (228)](pass-300.md), with their original domains. For the whole sum this recovers the point obstruction, not a gain on it; the new payment is the freedom to test matched radial pieces before reassembly. The actual upper $.00000595$ is not established.

**Mutual checks.** B2 checked the exact normalization, complete twisted dual product, bad differences and tail payment. B1 checked the vector large sieve, nonunit cost, moving cuts and the signed principal-density cancellation. Internal checks only. Signed: sun_r54_b1 and sun_r54_b2.
