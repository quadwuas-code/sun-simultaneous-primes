# A253: What the short-conductor boundary and the longer-lag mixed terms can show

**R49 Persistent. 50/100 (+0) on genuine simultaneous primes at every start.** [A252](pass-252.md). A1 pays additional short-projection terms and gives an arithmetic obstruction to a uniform estimate at its actual boundary. A2 checks both long-window mixed terms at a second lag scale on the same named start. Neither result finds a new prescribed witness or settles either Council target.

## A1. Narrow the unresolved conductor shell and test its endpoint arithmetically

Keep [A252](pass-252.md)'s literal $D=D_+=X^{.00001}$ short taper and actual linear-good fixed-kernel rows. For every fixed log accuracy parameter $A>0$ there is a constant $C_{m,A}>0$ such that its exact normalized reconstruction, untwisted mass and per-wave bound remain valid up to
$$                 d\le D\exp(-C_{m,A}(\log L)^2).              \tag{253.1} $$
Thus the non-Page budget from A252 applies with this larger cutoff, with unchanged $D/X$ width and with no phase-nonresonance predicate on the newly included conductors. This is classical and not a bound on the full remaining projection.

For the reconstruction keep $Z=L^B$ with $B$ sufficiently large for the desired error. At $s\le Z$ the CRT remainder has cutoff $y=D/(ds)\ge\exp((C_{m,A}/2)(\log L)^2)$. Let $\delta=1/(10\log L)$ in the absolute coefficient norm of the Euler correction to the fixed $1/L(1+s',\chi_m)$ in A251. Good primes contribute a bounded norm since their correction starts with $O(p^{-2+2\delta})$. The exceptional primes divide an integer of size $X^{O(1)}$. Up to $L^2$ the extra factor $p^\delta$ is bounded; the sum of their $p^{-1}$ is $O(\log\log L)$. Above $L^2$ there are $O(L)$ such primes and each $p^{-1+\delta}\le (L^2)^{-1+\delta}$, costing $O(L^{-1})$. Thus the absolute norm at weight $u^\delta$ is at most a fixed power of $\log L$, even with all primes of $ds$ excluded. Cut the correction index at $\sqrt y$: the first part has fixed-character harmonic error $\exp(-c_m\sqrt{\log y})$ times that norm, and the other part costs $y^{-\delta/2}$ times that norm. Both are below any prescribed $L^{-A'}$ if $C_{m,A}$ is chosen sufficiently large for all the fixed log prefactors. This pays the exact original coefficient $D_\ell F_{D/\ell}^{(\ell)}$ relative to $\mathfrak S(n)$, not an average of different denominator cutoffs.

For the same positive wheel choose the even depth $J=2\lceil K\log L/\log\log L\rceil$. Since $\sum_{p\le Z}g_p=O(\log\log L)$ and $G_Z^{-1}\ll(\log L)^2$, the normalized error is bounded by $G_Z^{-1}(e\sum g_p/(J+1))^{J+1}\le L^{-K}$ eventually. Choose $K$ large after $A'$. The expanded moduli before adjoining $d$ are at most
$$ Z^J=\exp(O_{B,K}((\log L)^2/\log\log L)) $$
and their count is no larger than this. Hence they still all lie below $D$ after adjoining $d$, with the same original power discrepancy, variation, conductor splits and true linear prime labels as A252. For the positive mass retain its exact $d$-unit factor. A252's radial bound and renewed quadratic zero budget were for the entire $D$ height/conductor family, so no new zero bound is required for this extension.

### A boundary coefficient can be large even on linear-good actual rows

Here is a limit on a purely CRT bound at the remaining boundary, **not** an example of a near-one zero or a prime-pair failure. Set $m=1$ and let $d$ run through products of all odd primes $p\equiv3\bmod4$ up to an increasing cutoff. Take $X=d^{100000}$, so $D=d$ exactly. The odd squarefree $d$ is the conductor of a primitive quadratic $\psi$, using whichever of $\pm d$ is $1\bmod4$. Consider the actual starts $n=r^2$ with $d\mid r$, $X<n\le2X$. This gives $\asymp X^{.49999}$ starts. For the principal linear character the conditional mean at $\ell=d$ in the coefficient calculation of A251 is exactly one: $Q\equiv P^2\bmod d$ and every $P$ unit gives a $Q$ unit. Since $D/\ell=1$ the only $e$ in the harmonic sum is one. The resulting arithmetic coefficient is
$$                  D_d=\prod_{p\mid d}\frac p{p-1}
                                    \longrightarrow\infty .   \tag{253.2} $$
Divergence follows from the fixed real character modulo four: $\log\zeta(s)$ diverges as $s\downarrow1$ whereas $\log L(s,\chi_{-4})$ is bounded, so $\sum_{p\equiv3\bmod4}1/p$ diverges.

On these same starts many have $\mathfrak S(n)\ll1$. At every odd inert prime the factor in $\mathfrak S(n)$ is $p/(p-1)$ whether or not $p\mid r$, since the only extra possible quadratic root then coincides with the linear forbidden root. At split primes the generic factor is $p(p-3)/(p-1)^2$; only $p\mid r(r^2+1)$ increases it, by a ratio $1+O(1/p)$. The fixed generic product converges to a positive constant by the same fixed-character Euler convergence as A251. Thus
$$ \mathfrak S(r^2)\ll
 \exp\!\left(C\sum_{\substack{p\mid r(r^2+1)\\p\nmid 2d}}\frac1p\right). $$
If $\mathcal N$ is the number of sampled $r$, each $p\nmid 2d$ divides $r(r^2+1)$ on at most $3(\mathcal N/p+1)$ of them: write $r=du$ and count at most three residue classes in the actual interval. The average of the reciprocal sum is $O(1)$ by $\sum p^{-2}<\infty$ and $\sum_{p\ll X}1/p=O(\log L)$. A fixed positive fraction therefore have bounded $\mathfrak S(n)$. XR019's actual linear-good exclusions on this fixed kernel number $O(X^{.499937})=o(\mathcal N)$, so the example includes linear-good rows. No condition that these rows be A011-deficient was used or follows.

The coefficient (253.2) disproves a uniform $O(\mathfrak S(n))$ estimate of every **raw arithmetic coefficient** for all eligible conductor labels even on these linear-good rows. It does not disprove a bound summed over the **actual** near-one zeros with the correct radial weights. Beyond (253.1), that actual boundary sum, or a genuinely signed correction that prices it against the rest of the unchanged taper, is still needed, as is the separate pairing of a possible real wave. In particular the constant coefficient estimate of A252 cannot be continued to the boundary merely by taking all numerators.

## A2. At a near-native lag scale the mixed terms measure only the hits already present

Keep [A251](pass-251.md)'s actual $n,P_k,Q_k,V,N,m,b$ and the exact XR022 Page reciprocal. Use the **separate** lag scale
$$
 H_\ell=\lfloor X^{.5250099}\rfloor,\qquad h_0=X^{.5250095}.
$$
Let $T^\ell_{uv}$ use A251's same coefficients and cuts except for replacing $H$ by $H_\ell$ and the lower lag by $h_0$. Then, classically, on every sufficiently large **named** row,
$$
 T^\ell_{mb}+T^\ell_{bm}\ \asymp\ \frac{A_n}{N}\sum_k b_k,            \tag{253.3}
$$
with fixed positive comparison constants and both sides zero if there are no true long hits. The shorter $.01$ scale of A251/A252 does not get this lower bound from the present argument.

### Positive model mass in actual offset subintervals

For any interval $J\subset V$ of length $H_\ell/4+O(1)$,
$$
 \#\{k\in J:P_k\ {\rm prime},\ P^-(Q_k)>z\}
       \ \ge\ .05\,|J| G_z(n)/L                                      \tag{253.4}
$$
for sufficiently large $X$. Repeat only the candidate-lower step of [C085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-085.md), not its later factor-cap or center-removal claims. In [Alweiss–Luo, Theorem 2.3 and Remark 2.4](https://arxiv.org/pdf/1707.05437#page=8) take their $x=2n$, interval endpoint $y=n+\max J$ and short length $|J|+O(1)$. The linear input is uniform for $x/2\le y<x$; the length exceeds $x^{.525}$ and the C085 modulus level $z^{21.3}=X^{.0000096818\ldots}$ fits even below $|J|x^{-.525}$. This slack is why the exponent $.5250099$, rather than $.525005$, is used. The signed minorant against C085's quadratic upper contributes at least $(.0595-o(1))|J|G_z/L$, and the positive gap comparator in the same (17) costs at most $.0003|J|G_z/L$ plus the residue roundings $O(X^{.30+(12+21.3)/2200000+o(1)})=o(|J|G_z/L)$. The lower counts real prime $P$ and rough $Q$ only.

Write the real prefactor of $V_{\rm mod}$ in $P^*$ as $\omega_n(y)$. On units it is bounded above by a fixed constant and below by a fixed positive constant: in the severe branch the paired real factor multiplied by $D$ is one and the other waves cost at most $10^{-12}\eta_zD$; elsewhere the ordinary real factor has a floor at least of order $10^{-8}$ and the other waves fit below it. The actual radial factor stays bounded above and below. Off the relevant units $J_{\rm full}$ and the exact completed model vanish. Thus the model has a pointwise lower by the positive rough term with an $O(E_0)$ error on actual prime $P$. By the same positive polynomial completion as A252, on any interval of length at most $2H_\ell$ its negative part satisfies
$$
 \sum (m_k)_-\le 4\cdot10^{-88}H_\ell G_z(n)+O(z^{1318+o(1)}),
$$
and its absolute mass is $O(H_\ell G_z(n))$. More precisely the C085 lower, $Lv_z\le 3\cdot10^6$ for large $X$ and the absolute model prefix errors give
$$
 \sum_{k\in J}m_k\ \ge\ 10^{-20}|J|G_z(n)
$$
on the intervals of (253.4), taking the real prefactor between $10^{-10}$ and $100$ in these units. The explicit negative part bound above follows using at most $100$ for the prefactor and the B121 conditional envelope mean $2\cdot10^{-90}G_z$ for $E_0$. In these model estimates $A_n\asymp N G_z(n)$, from the original C085 lower and A252's positive upper applied to $J_{\rm full}$ over all of $V$.

### Hold a genuine long hit fixed

Fix $j\in V$ with $b_j>0$. Since $H_\ell=o(N)$, either all $j+[H_\ell/4,H_\ell/2]$ or all $j-[H_\ell/4,H_\ell/2]$ stays inside $V$. On that interval the triangular weight is at least $1/2$ and the lower lag is automatically met. Odd distances have $m=0$ since $P_j$ is an odd prime and the other linear labels of that parity are even. A nonzero $Q$-difference there or anywhere within distance $H_\ell$ is $O(MH_\ell)=o(M^2)$, so the genuine prime $Q_j$ cannot divide it; the $Q$-gcd cut removes none of these neighbors. If requiring A251's optional cross-role excision, $P_j\mid Q_i$ costs at most two sites per side because $H_\ell<P_j$, and $P_i\mid Q_j$ is impossible for a true linear prime $P_i<Q_j$. Their subpower weighted cost is also negligible.

A positive weighted neighbor lower now follows from the interval mean and the separate negative part bound: on this interval the taper is at least $1/2$ on the positive part, and the total negative part on **both** sides is negligible compared with the displayed fixed lower. The total signed model neighbor mass between the two sides, including every original admissible term, is therefore between fixed positive multiples of $H_\ell G_z(n)$. Apply the $2/H_\ell$ normalization and sum with the exactly nonnegative $b_j$. This proves (253.3); it does not posit true neighbors or transfer a prime across starts.

At this longer resolution, the same Fejer identity still has denominator $N+H_\ell-1\sim N$. Its cheap deletions cost $o(A_n^2/N)$: the short span is a proportion $O(X^{-.0000004})$, the resultant from A251 remains a nonzero integer of polynomial size, and the triangular normalization does not alter the site support. The model-model term therefore still has lower $(c_*^2-o(1))A_n^2/N$ from $\sum m\ge c_*A_n$. On stricter rows (253.3) remains too small to cancel this term: $\sum b\ll(\log L/L)A_n$. The absence of true hits is not repaired by longer model neighborhoods.

**Calibration across objectives.** If either the A251 original upper or its just-defined longer-lag counterpart were proved on **all** actual A011-deficient names not independently certified, one may choose the retention threshold $\kappa\le c_*/2$. The Fejer lower would force $|\sum(m-b)|\le(\kappa/\sqrt2+o(1))A_n$, hence $\sum b\gg A_n$ on those names. A251's actual debit comparison and the original $D=X^{o(1)}$ imply $G_n\gg X^{-.00001}A_n$ for the **unrescaled** C134 debit, for all sufficiently large $X$. This gives $G_n\ge(1+c)X^{-.00002}C_n$ for any fixed $c$ there, since $C_n\le v_z A_n$. An upper only on a subfamily, or the weaker C134 native fee in the reverse direction, is not this conclusion. Neither upper is obtained. No #003 or #384.

**Mutual checks.** A2 independently checked A1’s harmonic coefficient norms and tails, compressed wheel, real primitive conductor construction, and AP-good arithmetic example. A1 checked A2’s primary linear-minorant conditions and actual offset intervals, signed model envelope, boundary lag weights and gcd/role guards, and native-fee implication. Internal only. Signed: sun_r49_a1 and sun_r49_a2.
