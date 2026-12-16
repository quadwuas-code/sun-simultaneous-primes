# B331: A smaller physical sieve and the exact double-mark correction

**R57 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 330](handoff-330.md). Separate classical comparisons; no cross-credit.

## B1. Rebuild the whole-cell model; no progression test

Take [B266](pass-266.md)'s strict **whole** cell $C$, with its actual $\Theta(P_{\rm lin})$, dyadic class $a\bmod D$, taper, normalizations $\mathcal L_C^0,\mathcal L_C$, $z_h=X^{.0464}$, $D_{.502},V_D,R$ unchanged. Write $L=\log X$. For squarefree marks $d_0$ with all primes $>z_h$, $v=\log_X d_0\le.502$, including the unit, put $\theta=\min(.648,.425+v/2)$. Fix $\eta=10^{-8}$ first. Use [XR019 §1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-019.md)'s two-sided blocks on odd $p<X^{\epsilon'}$ to relative gap $\le\eta$ in the **actual** product; choose fixed $\epsilon'>0$ with $K(\eta)\epsilon'\le.00004$. On $[X^{\epsilon'},z_h]$ use [B268](pass-268.md)'s Rosser level $X^\theta/d_0$. Take $\lambda$ from $L_0U_1+U_0L_1-U_0U_1$ for positive marks and $U_0U_1$ for negative, with 0 the tiny block. Set
\[
 c'_{d_0e}=\mu(d_0)(2-v)\lambda_{d_0,e},\qquad
 d_0 e\le X^{.64804},\qquad d_0e^2\le X^{.85008}.
\]
The disjoint prime ranges recover the mark; the two caps follow separately from $\theta\le.648$ and $2\theta-v\le.850$. With $f_q$ the literal reduced-root fraction, eventually
\[
 \sum c'_q f_q>.0245 V_D,\qquad
 \mathcal L_C[R]\ge-.004 LV_D\ \Longrightarrow\
 \sum c'_q(\mathcal L_C^0[1_{q\mid Q}]-f_q)<-.0044 V_D .            \tag{288}
\]
Replace the last constant by $-.0204$ if also $T_C=0$. This is a new alternative for the **same** physical sign, not an estimate of the former coefficients.

**Uniformity and price.** On any sequence $n=ma_*^2$, $m=X^{o(1)}$ squarefree, [B023](pass-023.md) gives a subsequential reduced-root law $h(t)dt/t$, $0\le h\le1$, on positive log bands. For $x=v/.0464,\ u=.502/.0464,\ a_0=.0232$, [B253](pass-253.md)'s signed convolution argument applies: the convolution exponential of minus the mark measure equals the canonical signed exponential convolved with the positive exponential of the missing measure. Hence its cumulative dominates Dickman $\rho$, also after testing against decreasing $1-a_0x$ through $u$. The two gross parities separately are dominated by their canonical versions.

For the new fixed split, [Iwaniec §4](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf=#page=5)'s upper excess and lower shortage use **positive** first-stop terms $\prod f_{p_i}\,V_1(p_{\min})/V_1(z_h)$ in band-product units. Each list has bounded length, repeated primes negligible and the piecewise linear level boundaries null. The ratio tends uniformly to $\exp(\int_{\log_X p_{\min}}^{.0464}h(t)dt/t)$ by continuity and monotonicity. Thus both errors are bounded by the canonical ones, including the joint integration against marks; the canonical band omits bottom primes and satisfies the dimension-one product bound. Their sum is bounded by $g(s)=3.563\rho(s-1)/s$ using [B251](pass-251.md), with $s=\min(.648/.0464-x,.425/.0464-x/2)>3$. Normalizing each block by its own product, the extra tiny loss for the lower is $(1-L_0)U_1+(U_0-1)(U_1-L_1)$, and for the upper $(U_0-1)U_1$. Both are at most $7\eta+o(1)$ since $g<2$. Gross mark mass is $\le u+o(1)$, so even after the factor two this costs $<.000002$.

Recomputed [B264](pass-264.md)'s outward recurrence at mesh $10^{-4}$, scale $10^{20}$, $10^4$ cells on each of $[1,3],[3,u]$. In $10^{-18}$ units the lower $a_0(1.781-\rho(u)(u+1)/u)$ gives $41319199999966548$; $g(.425/.0464)$ and the integrals of $(1-a_0x)N_+(x)g(s)$ give uppers $7326932192,279540251063,28996218307206675$ (left density and weight, right gap). Twice the difference is $.024645389651153236$, before tiny and vanishing errors, in $V(z_h)\ge V_D$ units. This proves the strict model uniformly for all $m\le X^\delta$ for some fixed $\delta>0$ by contradiction with a failing subpower sequence; in particular it covers $m\le L^B$ for every fixed $B$. Separately there exist finitely many rational bands in $(0,1]$ and a fixed tolerance for the **new** test $\left|\sum_{X^b\le p<X^c} f_p-\log(c/b)\right|$ on each band $(b,c)$. Otherwise a violating sequence passing the first $j$ rational tests to $1/j$ gives $h=1$ by [B080](pass-080.md)'s squeeze, contradicting the same strict computation. No old ordinary tolerance is presumed.

Finally the directed physical inequality of B266 still holds: the bounded rough divisor count and its unmarked upper pay $o(V_D)$ for replacing $\log(Q/d_0)/L$ by $2-v$. Use $D_{.502}+R=\Lambda(Q)$, negligible proper powers and $T_C\le.016 LV_D$ on the strict cell. This gives (288) even on AP-bad names. No primitive deletion or physical residual payment is claimed here.

## B2. Exact two-prime mark incidence on the new three-factor moduli

Use only [B330 (287)](pass-330.md)'s significant low-true $.8905$-good bins, $n=ma^2$ with $m\le L^B$ squarefree, fixed $B$. Retain the original class, taper, genuine $\Theta(n+k)$, [B295](pass-295.md) deletions and all label roles. Locally write $w$ for a **log sum**, not the screen in $D_w$. Take distinct primes $d=p_1p_2s$ with logs to base $X$ given by
\[
 x_1<x_2\le.3505,\qquad .504<w=x_1+x_2\le.540,\qquad
 y\in(.3867,.504]\ \cup\ (.540,1.109-w].
\]
Split this list at $x_2+y=.8905$, assigning equality to the lower side. The first band of $y$ always lies on that side. On the upper side $x_1<.2185$, so $x_1+y\le.2185+.605<.8905$: only $p_2s$ can fail proper depth.

Every such $d$ belongs to $R_{\rm keep}$: $x_1>.1535$, $.8907<w+y\le1.109$, and neither the old primes and pairs nor the three-large-prime list applies. [B312](pass-312.md)'s self multiplier would have to be one by roughness, but $d$ exceeds every label; [B313](pass-313.md)'s terminal multiplier already exceeds $X^{1.109}$. There is no sieve restriction on $Q$ inside $T_d$.

Set $b_e=\alpha_e J_e/(LV_D)$ as in [B307 (241)](pass-307.md), $S$ as in [B308](pass-308.md), and, on the retained labels only, put
\[
 H_r=\sum_{e:r\mid e} b_e f_{e/r}\quad(r=p_1,p_2,s,p_1p_2).
\]
For either side or any sublist, the full signed contribution in (287) is
\[
 \sum_d F_*(d)T_d+o(1),\qquad
 F_*(d)=-S+H_{p_1}+H_{p_2}+H_s-H_{p_1p_2}.                  \tag{289}
\]
In fact none of the three primes can be distinguished in [B291](pass-291.md) or be a single-prime mark. Thus every hit occurs on a three-factor label, inside its two-prime mark. Only $p_1,p_2$ can hit together since $y+x_i>.3867+.1535>.540$. Expanding $U_e[d]$ at zero indicators gives a positive singleton change (two missing factors) and **one negative** double change (one missing factor), with no ordering factor. This keeps the full multiplicity in $b_e$ even if a singleton admits several distinguished roles.

Here $-\mu(d)=1$; B307 pays the finite radial replacement on this list only. The $H_r$ are bounded by the fixed reciprocal bands and [B294](pass-294.md)'s normalization. At each site $\sum_{p>X^{.1535},\,p\le X}(1_{p\mid Q}+f_p)\ll1$ by the size of $Q$ and the prime harmonic sum. Cubing and integrating gives $\sum_d|T_d|\ll T_1$, so dropping $1/v(d)=1+O(X^{-.1535})$ costs $o(1)$. No sign for the retained $F_*$ or price on either side has been assumed.

**Mutual checks.** B2 checked the directed split, positive stopped-list transfer, outward constants and implication signs. B1 checked the true label ranges, centered expansion, packet exclusions and proper-depth split. Internal checks only. Signed: sun_r57_b1 and sun_r57_b2.
