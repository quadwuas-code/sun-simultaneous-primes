# A289: Sharper signed short removal and a physical native interval bound

**R52 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A288](pass-288.md), [Council 280](handoff-280.md). The short and native populations remain separate, with classical arguments. No designated unresolved start is certified.

## A1. Extending the signed removal by charging only divisors crossing the cutoff

Keep the actual guarded short test with small $J_n$ in [A281](pass-281.md). Write $q=P^-(x)$ and
$$
 t_c=\exp(c\ell^3\log\ell),\qquad
 F_c=\sum_{\substack{w<f\le t_c\\ f\ {\rm prime}}} F_n(f)
$$
with $\ell=\log L$ and [A283](pass-283.md)'s four-factor cost. Then
$$
 \sum_{\substack{k\in\mathcal R,\ \Omega(x)\ge5\\q\le t_c}} a_k b(x)
       =-F_c+o(M_n).                                                 \tag{289.1}
$$
Use $c=.34$ on **all** such tested rows. On those satisfying the nonexception test of [A287](pass-287.md) with $(\nu,a)=(5,2)$ one can take $c=.98$, and then $F_c=o(M_n)$. The latter profile need not follow from [A288](pass-288.md)'s different screen.

**Precision setup.** With $b_0=2$ in the first case and $b_0=1$ in the second,
$$
 \sum_{v\le4X}^{\rm sf}g_v\le G(4X)^{-1}\le L^{b_0+o(1)}.
$$
For the first use $g_p\le2/(p-1)$ and the small local factors of A277. For the second, above $y=\exp(.2U)$ use [A286](pass-286.md)'s product ratio with $e^{D_n}\ll\ell/(\log\ell)^2$ by (287.1); $G(y)^{-1}\ll(\log y)^2$ and primes above $z$ to $4X$ cost a bounded factor. Thus $M_n\gg H_s L^{-1-o(1)}$ on the second profile. Repeating A286 with $t_c$ works since $\log t_c=o(U)$, retaining $t_c Z V^2<R,\ t_c y Z^2<X$. Its price is
$$
 F_c\ll I G(z)e^{D_n}\log t_c/\log y +o(M_n)=o(M_n)
$$
on this second profile only.

**A log saved at the truncation boundary.** Re-evaluate the signed $A_Z(x)$ total with no prime through $t_c$. Truncate that indicator at even order $h=2\lceil\kappa\ell/(2\log\ell)\rceil$ with $\kappa=2.92$ or $1.01$ respectively. Its support including the next term fits $Z t_c^{h+1}\le R$ since $c\kappa<1$. The retained signed main and grouped errors follow exactly [A279](pass-279.md)–[A280](pass-280.md) with $e\le t_c^{h+1}=X^{o(1)}$ and only divisor-power multiplicities. Restore squarefreeness on the unexpanded rough indicator as there.

For the first omitted label $e\mid x$ with $h+1$ primes through $t_c$, pair divisors in $A_Z(x)$ by **one prime of $e$**. Even before squarefree restoration this gives
$$
 |A_Z(x)|\le\sum_{\substack{v\mid x,\ Z/t_c<v\le Z}}^{\rm sf}1
$$
since only squarefree divisors enter. Hence the unsigned first omitted complete main divided by $I$ costs at most
$$
 \sum_e g_e\sum_{a\mid e}
        \sum_{Z/(a t_c)<v'\le Z/a}^{\rm sf}g_{v'}
 \ \ll\ L^{b_0-1+o(1)}
       \frac{(2\sum_{p\le t_c,\ p\ {\rm prime}} g_p)^{h+1}}{(h+1)!}.
$$
Indeed strip the exact common part $a=(v,e)$ before relaxing coprimality. For the inner bound let $T=L/\ell^2$. Terms with all primes $\le\exp T$ cost less than any log power by Rankin at $1/T$: $v'>X^{.49}$ and $\prod_{p\le\exp T}(1+p^{1/T}g_p)\le L^{O(1)}$. Otherwise distinguish a prime above $\exp T$ and fix the cofactor. Its prime sum costs $O((1+\log t_c)/T)=L^{-1+o(1)}$ by Mertens on a log interval of width at most $\log t_c$. Sum the cofactor by the precision setup.

Now $\sum_{p\le t_c}g_p=O(\log\ell)$ over primes. The factorial ratio is $\le L^{-\kappa+o(1)}$, giving exponents $-1.92+o(1)$ and $-1.01+o(1)$ respectively. These beat A280's $-1.90$ and the improved $-1-o(1)$ floors. Subtract this no-small-prime total from A280's total on $\mathcal R$; in the difference the low arities are precisely $F_c$ up to $O(E_n)$ by $t_c^2Z^2<X$ and A282. This proves (289.1), **not** an absolute estimate on its individual arities. The larger least-prime remainder and any unpriced $F_c$ are still required.

## A2. A two-sided physical bound with the actual within-piece variance

For [A283 (283.A2)](pass-283.md) write $\mathcal L_n$ for the unchanged mixed sum on one $n\in E$. Use [A286](pass-286.md)'s $V_p,J_{n,h}$ and [A288](pass-288.md)'s $B,Z_p,V_h$, skipping fully obstructed lags. Divide the interval of permissible first endpoints (before the graph masks) at each $h$ into $\lceil X^{.00005}\rceil$ pieces of lengths differing by at most one. Index by $i$ each nonempty resulting piece of a $p$-root progression, including its lag and prime. Write $m_i$ for its cardinality, $t_i=\log F_1(k_i)$ at its first point and
$$
 S_i=\sum_i V_p,\quad D_i=\sum_i B^2,\quad
 \sigma_i^2=\sum_i V_p^2-S_i^2/D_i,\quad
 G_i=\mathbb E(B^2 Z_p^2).
$$
Here sums defining the first three quantities run **within** $i$, with $0/0=0$, and $G_i$ uses the actual local data of A288, not unknown prime labels. Define
$$
 P_n^*=\sum_i w_h(K\lambda/t_i-J_{n,h})S_i,\qquad
 R_n^*=\sum_i w_h\sigma_i\sqrt{m_i G_i}.
$$
Then on every selected row
$$
 \left|\mathcal L_n/4-P_n^*\right|
 \le R_n^*+O(H X^{.52494+o(1)}).                                    \tag{289.A2}
$$
The center and radius use actual cofactor and prime flags but need no mixed sum against $a(l)$ itself.

**Proof.** On support $a(l)=J_x+Z_p$ by A286. Replacing $J_x$ by $J_{n,h}$ costs $O(HM X^{-.00198+o(1)})$. Freezing $K\lambda/\log y$ at $K\lambda/t_i$ costs $O(HM X^{-.00007+o(1)})$ since the log varies by $O(X^{-.00005})$ on the piece. Each true edge contributing here has just one least prime.

For the remaining sum, put $\beta_i=S_i/D_i$ with the same zero convention. Because $B=1$ on the actual support, $|\beta_i|\ll L^2$ and
$$
 \sum_i B^2(V_p-\beta_i)^2=\sigma_i^2
$$
within each piece. The complete expectation of $B^2Z_p$ is zero by A288's legal conditioning, so the total cost of subtracting $\beta_i B^2$ from $V_p$ against $Z_p$ is $O(HX^{.42085+o(1)})$ by that rounding argument with one divisor sum: $.27+.00005+2(.0234)+.104=.42085$. Apply weighted Cauchy on each piece and use (288.A2), valid on every interval. The total absolute second-moment error is $O(HX^{.52485+o(1)})$ before taking roots. Since $\sum_i w_h\sigma_i^2\ll H M L^4$, its effect on the bound is $O(HX^{.52493+o(1)})$ by another Cauchy. This proves (289.A2).

The error is below the selected row's fee scale. The radius is **not** so bounded. In the original orientation the actual needed upper is $\sum_E\mathcal L_n/4\le .0025 K^2 H\lambda^2\sum_E C_n^2/N$. It does not follow from knowing the center or the small rounding term, and a failure of the upper envelope $P_n^*+R_n^*$ would not disprove the actual upper.

**Mutual checks.** A2 checked A1's paired truncation boundary, harmonic interval saving, two supports and surviving four-factor charge. A1 checked A2's actual variance formula, support of the square, first and second moment rounding and the row-fee exponents. Internal checks only. Signed: sun_r52_a1 and sun_r52_a2.
