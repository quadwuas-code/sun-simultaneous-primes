# B281: Transform the actual two-label Gram and group the true low signs

**R52 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 280](handoff-280.md). Two distinct tests. No credit transfers between them.

## B1. Exact additive transform of the residual Gram, including the small periods

Use the [B280 (193)](pass-280.md) **union**, with $X^{.0517}<c\le X^{.0615}$ and the B274/B279 cutoffs at $.0547,.057,.0615$ respectively. This is the whole smooth cell, including the AP-bad names of the stated small-kernel or ordinary profile. Keep the B269 original modulus deletions and only the paid sparse-label restoration. In each [B276 (185)](pass-276.md) block take $q=SP$, the selected $m=dv\mid S$, $f=S/m$, $Q_1=P$, $N_d=(M/d)C_0$ and $Z_d=Z/d^2$. Write $i=(v,c)$ and $A_i=v^2c=(vs)^2w_0$. The actual $a_i$ still carries the masks, literal root choice, signed $B_g/\varphi(g)$ and the rectangular derivative or face from the unchanged taper and $-\tfrac12(-2)^{\omega(w_0)}\log(abc)$ on $c=s^2w_0$. Use the ordinary scale extractions of (185); do not replace $a_i$ by unsigned counts.

Put $K_p(t)=p^{-1/2}S(1,t;p)$ and $e_p(t)=e^{2\pi i t/p}$. For units $u,u'$ let $T_p(u,u';j)$ be the **unnormalized** complete transform of $K_p(uz)\overline{K_p(u'z)}$ against $e_p(-jz)$. Then
\[
 T_p(u,u';j)=
 \begin{cases}
 p1_{u=u'}-1,&j=0,\\
 e_p((u+u')/j)S(1,uu'/j^2;p)-1,&j\ne0 .
 \end{cases}                                                    \tag{195}
\]
In particular the subtraction is present at every frequency. Both traces are real by negating the inversion variable. Additive orthogonality leaves $\sum e_p(x+y)$ on $u/x+u'/y=j$ with $xy\ne0$. For $j=0$ use $y=-u'x/u$; otherwise $t=x-u/j$ gives $y=u'/j+uu'/(j^2t)$. Exclude $t=0,-u/j$; the latter gives the subtracted $1$. The single trace transform is $\sqrt p\,e_p(u/j)$ for $j\ne0$ and zero at $0$.

**Actual joint period.** For $A_i\ne A_{i'}$ strip the common primes in $d$: at each such prime the extended local argument in (185) is zero, so the two factors multiply to $1/p$. Period-one constants may equivalently be put in the coefficients. Put $R=fP\,{\rm lcm}(v,v')$ and $I_d=\{z\in\mathbb Z:0<|z|\le4Z_d\}$. With the $1/d$ kept outside, the required real Gram is exactly
\[
 \Re\!\sum_{A_i\ne A_{i'}}\frac{a_i\overline{a_{i'}}}{dR}
 \sum_{-R/2<h\le R/2}\!
 \left(\sum_{z\in I_d} e^{2\pi i hz/R}\right)
 \prod_{p\mid R}T_{p;i,i'}\!\left(h\overline{R/p}\right).         \tag{196}
\]
Use (195) on $p\mid fP\cdot\gcd(v,v')$, meaning the product of $fP$ and the gcd, and the single transform elsewhere. At $P$ the two slopes are $\gamma_p/A_i,\gamma_p/A_{i'}$; elsewhere use their actual CRT slopes, not necessarily equal numerators. They are units since $p\nmid d$ and the original root and unit cuts hold. This is finite Fourier inversion; in particular no factorization of the masks, or of the roots as $m$ varies, is used.

Let $D_{ii'}$ be the product of the common primes where the actual slopes coincide. The product in (196) is
$\ll X^{o(1)}\sqrt{R\cdot\gcd(h,D_{ii'})}$, where the radicand is $R$ **times** the gcd. Indeed (195) and Weil give $\ll\sqrt p$ except for $p\mid h$ with equal slopes. Since $A_i\ll X^{.09012+o(1)}$, no exceptional large prime in either shape divides $D_{ii'}$. In a single-large-prime shape keep every smaller rough divisor: its coincident part divides $(P,A_i-A_{i'})$. There is no analogous simplification assumed on the small root choices.

At frequency zero one exceptional prime $p_*>X^{.2216}$ alone gives a factor $1/p_*$ after dividing by $R$; all other normalized local factors cost at most one. Thus the zero term is $\ll X^{-.2216+o(1)}Z_d N_d^2/d$. This pays that term, **not** the remaining nonzero-frequency signed sum: its target is still $X^{-.0683+o(1)}dZ_dN_d^2$. The $A_i=A_{i'}$ diagonal was already priced separately in B277/B280. Nothing here bounds the other balanced families or the strict high-by-long upper.

## B2. Collapse each marked incidence before any sieve, including the seven-fold term

Use exactly [B280 (194)](pass-280.md)'s significant low-true $.8905$-good fixed-kernel or ordinary-profile bins, original class, genuine $\Theta(P)$, taper and $\mathcal L_I/(LV_D)$, $P=n+k$, squarefree $Q=n+k^2$ rough through $X^z$, $z=.0464$. For **each** original mark $v$ in $.504<x=\log_Xv\le.540$, put $r=Q/v$, $\beta=.889-x$, $\eta=5-1.1111/\beta$, $\kappa=.68/\eta$. Keep [B272](pass-272.md)'s exact $P^-(r)>X^{.129}$ for prime marks. Nothing here concerns B1's AP-bad family.

Write $\xi=e^{2\pi i/7}$ and $\sigma_m=\Re\sum_{j=1}^3(\xi^j-1)^m$. On the squarefree list expand $\prod_{p\mid r,\,p\le X^{.749}}(1+(\xi^j-1))$. At the final extra divisor $e$, let $m=\omega(e)$, $W_e=\sum_{p\mid e}(1-\log_Xp/\beta)_+$. The unpenalized twist contributes $\sigma_m$. A Richert prime $p$ has exponent at most $\beta<.749$; to end at $e$ it belongs to $e$ and the unpenalized expansion chose either $e$ or $e/p$. Thus the summed coefficient in units of $\log r$ on a two-prime mark is
\[
 C_0=3,\qquad C_m(e)=\sigma_m-\kappa(\sigma_m+\sigma_{m-1})W_e\quad(m\ge1).
\]
On a surviving prime mark the coefficient in units of $\log Q$ is $-\sigma_m$. Conjugate pairing gives $\sigma_m=(7/2)\sum_{7\mid i}(-1)^{m-i}\binom mi$ for $m>0$ with $0\le i\le m$, since the zeroth root has zero contribution. Up to $m=8$ the array is
\[
 (3,-7/2,7/2,-7/2,7/2,-7/2,7/2,0,-49/2).
\]

**Exact low signs.** Split only after grouping, at $ve\le X^{.889}$. Then $\log_Xe\le\beta$, so $W_e=m-\log_Xe/\beta$ exactly, $m\le8$ for two-prime marks and $m\le2$ for surviving prime marks. In the former case $C_1=-7/2+\kappa W_e/2<0$, $C_m=(-1)^m7/2$ for $2\le m\le6$, $C_7=-7\kappa W_e/2<0$, $C_8=(49/2)(\kappa W_e-1)>0$ since $\eta<2.115$ and $W_e\ge7$. Thus even the eighth-order price depends only on the product and mark exponents; the seventh is **not** zero. The prime-mark signs are $-,+,-$.

A physical saving for that last list does not require a positive sieve at order one. For a surviving prime mark form the graph of primes of $r$ up to $X^\beta$, joining two when their product is at most $X^\beta$. Its vertex/edge counts $h,E$ give the exact low coefficient $-3+(7/2)(h-E)$. Since $h\le\lfloor1.4961/.129\rfloor=11$, $E\le5h$, so the coefficient is at least $-3-(14/5)E$. This pays one fifth of the possible negative pair price with **actual** single incidences only. Isolated vertices stay favorable. No positive plain lower sieve is claimed: the best residual ratio for the single is at most $(.8905-.504-.129)/.129<2$. This is an inequality on the low part, not an alteration of the full twists. Repeated sites keep every original mark. The two signed mass estimates and the high complement remain open.

**Mutual checks.** B2 checked the local transform including the excluded point, joint period, common-prime losses and zero mode. B1 checked the grouped Richert incidence, signs through order eight, graph refund and residual ratio. Internal checks only. Signed: sun_r52_b1 and sun_r52_b2.
