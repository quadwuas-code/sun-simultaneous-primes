# A309: A nine-factor short return and a genuine four-way matching obstruction

**R54 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A308](pass-308.md), [Council 300](handoff-300.md). Separate classical tests; no newly certified start.

## A1. Move the entire inner five-prime range into an explicit nine-or-more-factor comparison

Keep [A301](pass-301.md)'s actual guards and $t=t_\delta$, and put $J=\log\ell$ (not $J_n$), $\epsilon=J^{-3}$,
$$
 D_0=e^{(.25-\epsilon)U},\qquad B=e^{(1-3\epsilon)U},\qquad w=e^{\ell^2}.
$$
Take all $t<a<b<c$, $E=abc\le D_0$, **including** [A300](pass-300.md)'s tiny $E$ range. Use $u=\prod_{p\mid x/E,\ p<E}p$ over primes, and $V_E(x)$ from [A308](pass-308.md). Define
$$
 D^+=\sum_{\substack{k\in\mathcal I_n,\ E\mid x\\u=1}}a_k A_Z(x),\qquad
 \mathcal O^+=\sum_{\substack{k\in\mathcal R,\ E\mid x\\u>B/E}}
         a_k A_{B/E}(u)V_E(x).
$$
Both sums run over the displayed triples and keep all occurrences. Recall $\mathcal R$ is the true squarefree $P^-(x)>w$ list; the second sum keeps the shelf below or at $t$. Then
$$
 D^+=-\mathcal O^++o(M_n),\qquad
 \text{every nonzero summand of }\mathcal O^+\text{ has }\Omega(x)\ge9 .
 \tag{309.1}
$$
**This does not say that the five-factor part alone is small.** It includes the exact higher-arity $u=1$ terms in $D^+$ and returns a different signed list.

**Support and signs.** Repeat the full harmonic calculation in (308.1) with $t_*=w$ and even exclusion order $2\lceil\ell\rceil$. Its full support is $BZ w^{2\lceil\ell\rceil+1}<R$ since $\ell^3=o(\epsilon U)$. The factorial beats all fixed powers of $L$ since $\sum_{p\le w}g_p=O(\log\ell)$ over primes; $E,v'$ cost $\ell^{O(1)}$ and even the crude absolute $d$ mass is $L^{O(1)}$. The same Euler convolution, grouped errors, squarefree restoration and $u=1$ tail apply without a lower bound $E>t^{3.01}$: $E>t^3$ suffices. This proves the identity using the actual prime and composite divisor terms.

Here $E^4\le B e^{-\epsilon U}$ forces at least four primes in $u$. A nonzero $V_E$ needs a divisor $d$ of $x/E$ with $P^-(d)>E$ and $Z/E<d\le Z$. If $\omega(u)\le5$, $Eu\le E^6=X^{o(1)}$ so $x/(Eud)>1$; if $\omega(u)\ge6$ the required arity follows directly. Thus at arity nine there are **exactly four** primes in $u$, $d=f$ is prime and $p=x/(Euf)$ is also prime, with $p>Z$ since $E u Z^2\le E^5 Z^2<X$. Each prime of $u$ exceeds $B/E^4\ge e^{\epsilon U}>t$. All proper divisors of $u$ are below $E^3<B/E$, hence $A_{B/E}(u)=-1$. The sole eligible divisor is $f$ and $V_E=\theta(f)$ with all four exact bands. So the leading $-\mathcal O^+$ term is $+a_k\theta(f)$ per such mark, entirely on the original $\mathcal I_n$; the extra $w<P^-(x)\le t$ shelf can contribute only at arity ten or higher.

**Pay the thin boundary, not a second tiny-mark estimate.** Let $T_0$ be exactly $T=T_{5,e}$ on $E\le D_0$, the five-factor part of $D^+$ as in A307. The remaining band $D_0<E\le e^{U/4}$ costs $o(M_n)$ even absolutely. Use [A294](pass-294.md)'s survivor upper on those marks, since all relevant $f>Z/E>X^{.49}$ and $p>f$. Its cost is $\ll I G(z)\sum_E g_E+o(M_n)$. For fixed $a,b$, $\log c\gg U$ and $\log c$ lies in an interval of length at most $\epsilon U$. By Mertens with $g_c\le2/(c-1)$ this costs $O(\epsilon+1/U)$; each earlier slot costs $O(J)$. Thus the mark mass is $O(1/J)$. The tiny part is already in $T_0$.

One sufficient alternative now reads
$$
 -\mathcal O^+\le .0208M_n,\qquad
 T_{\rm out}\le .02916M_n,\qquad
 D_n^*-(T-T_0)-D^+\le .8848M_n .
$$
Add only [A295](pass-295.md)'s boundary upper and the vanishing errors: $.0208+.02916+.8848=.93476<.9348$. None of the three estimates is established. The last term retains $F_\delta$ on its required profile. There is no isolated (300.1), high-$J_n$ or prescribed prime-pair conclusion.

## A2. The four-way assignment can consist entirely of genuine composites

On each [A308](pass-308.md) profiled root, box and layer, one can choose the four distinct replacements per actual adverse site **so that every one fails**. The obstruction is physical: a prime $U^5<s\le U^{25}$ divides at least one of the two linear labels at each replacement. This does not assert an adverse site exists, that a fixed assignment fails or that no good alternative exists. It proves the multiplicity and location criteria alone cannot certify any successful match, without editing a single arithmetic flag.

**A sharper lower on the actual list.** Keep [A307](pass-307.md)'s square, its level and all physical lists unchanged. In its complete calculation only, let
$\Delta_s=f(T_s+u_s)-f(T_s)$, with $T_s$ omitting prime $s$. The nonconstant centered single Bernoulli variables for different primes are orthogonal. The projection of $f(T)$ onto a centered variable has coefficient $\mathbb E\Delta_s$, by conditioning. Therefore
$$
 \operatorname{Var}f(T)\ge\sum_s g_s(1-g_s)(\mathbb E\Delta_s)^2.
$$
Subtract the complete sum of the $X_s Z^2$ terms from the complete square **before** estimating. In units $V_0$ this lower is at least
$$
 1-\frac{\sum_s g_s(1-g_s)\operatorname{Var}(\Delta_s)}{m^2}
 \ \ge\ 1-\frac{27}{4(8.5)^2}-o(1)
$$
since $-u_s\le\Delta_s\le0$ gives variance at most $u_s^2/4$. This is an evaluation of a finite sieve polynomial, not a model of the genuine prime flags. With A308's local rounding and A305's upper on $R_+$, this gives at least $.03625R_+$ favorable $J$ entries because $(1-27/289)/(25(1+10^{-6}))>.03626$.

**Force failures on the original positions.** [A306](pass-306.md)'s same upper square actually bounds *all* sites passing just its exclusions through $U^{25}$, not only prime pairs, by $.01526R_+$ in the box. Subtract this whole list from $J_+$, then delete the possible $.00013R_+$ repeated terminal entries from A308. There remain at least $.02086R_+$ distinct positions with an actual intermediate linear factor. For $R_->0$,
$$
 .02086R_+\ \ge\ .02086(2.99996)R_->4(.01526)R_- .
$$
The right side covers four per true adverse unit in the layer. Assign from the remaining positions without reuse. All such assigned positions fail $a_\rho(l')\ge i$ regardless of the fourth factor. In [A308](pass-308.md)'s accounting this choice makes $\mathcal E_{\rm mov}=0$, $U_4$ all the profiled adverse mass and $F_*$ all the profiled favorable mass.

**Different choice, no contradictory inference.** One can instead require the extra linear exclusions through $U^{5.99}$ for the four rough alternatives. Use the same polynomial with $f(u)=(22.005-u)_+$ so $2(22.005)+5.99=50$. Now $m\ge22.005-(4+2\cdot5.99)-o(1)=6.025-o(1)$, the variance bound is $2+5.99^2+o(1)$, and the prime product ratio is $(5.99)^{-2}+o(1)$. The sharper lower gives relative count $>.02059$ before duplicate deletion, still enough as $(.02059-.00013)2.99996>4(.01526)$. These choices need not be disjoint and neither promises even one true hit. The original two-prime and cofactor comparison with all exceptions and [A302](pass-302.md)'s signs and fee remains open.

**Mutual checks.** A2 checked A1's moving cutoff, first possible arity, leading sign and boundary price. A1 checked A2's variance projection, local sieve counts, all-fail assignment and deeper-cut constants. Internal checks only. Signed: sun_r54_a1 and sun_r54_a2.
