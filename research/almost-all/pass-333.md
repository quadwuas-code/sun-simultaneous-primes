# A333: Tiny first marks on the true return and a least-prime rejection

**R57 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [A332](pass-332.md). Separate classical comparisons; no new prescribed start.

## A1. A physical tiny-$a$ price with no logarithmic loss from a fourth small mark

Keep [A331](pass-331.md)'s guards and the true ten-factor terms in [A328 (328.1)](pass-328.md), all triples and all four sign intervals. Set $L=\log X$, $J=\log\ell$ and use [A286](pass-286.md)'s $D_n$. For any list $\mathcal U$ of prime pairs $t<a<b<D_0$, let $T(\mathcal U)$ total the **absolute** contributions with $(a,b)\in\mathcal U$. Then
$$
 T(\mathcal U)\ll I G(z)\frac{e^{D_n}}{U}
       \sum_{(a,b)\in\mathcal U}g_ag_b\log a+o(M_n).
 \tag{333.1}
$$
The bound applies also after excluding earlier sublists. It uses no new row exception count.

**Fit the real filter.** Mark $Epf\mid x$ and, if present, the unique prime $q\mid u$ through $Y_0=e^{.08U}$. Two such primes would give $u\le e^{.16U}E^2<e^U/E$, impossible. For given $k,E,p,f$ the actual $u$ is forced. Outside the marks all remaining primes exceed $Y_0$. Sift there with A286's upper square at radius $e^{.30U}$: the mean log divisor is $\le .16U+O(1)$, so the complete upper costs $O(G(Y_0))$ times the mark densities, as all omitted primes tend to infinity. The support including the marks is at most $Z e^{(.25+.08+.60)U}<R$. Grouped costs are divisor powers, so [A280](pass-280.md) pays the total errors. A286 above $e^{.2U}$ and Mertens below give $G(Y_0)\ll G(z)e^{D_n} L/U$.

For fixed $E,f$ the four $y$ intervals in A332 each restrict $p$ to log width $\log a$, costing $O((\log a)/L)$ by Mertens. The $f$ primes cost $O(1)$. Since $E^5>e^U$, $\log c>U/15$, so at fixed $a,b$ the $c$ mass costs $O(1)$ without $q$. With $q$ one has
$$
 q>e^U y/E^4,\qquad (U-\log q)/4<\log E<U/4 .
$$
Sum **first in $c$**, costing $O((1+\log q)/U)$, then over $q\le Y_0$ at bounded total by Mertens. This proves (333.1), not a prime replacement for the omitted factors.

**Two physical consequences.** On the tested $(5,2)$ profile $e^{D_n}\ll\ell/J^2$ by [A287](pass-287.md). Thus both of the following sublists cost $o(M_n)$ even absolutely:
* $\log a\le\log t+\ell^3J^{.9}$ with unrestricted $b$;
* $\log a\le\ell^3J^{1.5}$ with $\log b\ge U\exp(-J^{.4})$.

Indeed the $a,b$ sum in (333.1) is $O(\ell^3J^{1.9})$ in both cases by weighted Mertens in $a$ and harmonic costs $O(J)$ or $O(J^{.4})$ in $b$. These are parts of $A<.02$ eventually, not the full interval. Without a bound on $e^{D_n}$ the row-dependent factor remains. No signed lower on the actual negative lobes follows.

## A2. Charge the first false least prime on the surviving weighted labels

Take [A332](pass-332.md)'s actual $J^\circ_\pm$. For each root set $U=(X^{.2082}/p')^{1/12}$. Remove precisely the labels with $s=P^-(x')<p'$, $s\le U$; let $R^x_\pm$ be their weighted masses. This is the **entire** false-least-prime rejection if $p'\le X^{.016}$, not one thin band. Each label is counted once. On profiled cells
$$
 R^x_+\ge .38(2.9999)R^x_--o(D).                         \tag{333.A2}
$$
All off-profile terms stay signed. There is no assumption that any label exists.

**First divisor, not a union heuristic.** Fix the anchor, second root and $L^{100}<s\le U$, $s<p'$. Force $s\mid x'$ avoiding A332's two linear residues if in its band. Neither $q'$ nor $r'$ can be this $s$: a positive $d_\rho$ witnesses the original gcd on the root. For primes $v\le U$, $v\ne s$, exclude A331's tight screen violations through $L^{100}$, all $v<s$ dividing $x'$ and A332's linear violations in this range. Test the remaining linear band above $U$ separately. All these conditions are independent of the terminal in the **complete CRT sum only**, since $t'>U$ and $t'\ne p'$. They enforce the stated first failure exactly.

**Two-sided square.** Use [A307](pass-307.md)'s arithmetic square on the inner exclusions, with local forbidden fractions $g_v$, indicators $X_v$, $T$ the sum of independent complete-residue marks $\log_U v$ of means $g_v$ for their indicators, and cutoff function $(5-T)_+$. Ignore blocked or impossible labels. Its nonnegative upper $Z^2$ and lower $(1-\sum X_v)Z^2$ have complete means between $(1\pm e)V$ in the sense of lower and upper bounds, where $V=\prod(1-g_v)$ and
$$
 e=\frac{\operatorname{Var}T}{(5-\mathbb ET)^2}\le\frac{1+5/9}{(5-2-2/3)^2}+o(1)<.286.
$$
Indeed the small screen contributes $o(1)$ to both moments; the two quadratic roots of $x'$ cost at most $2,1$ by partial summation. The two linear roots restricted to the band through $U$ cost at most $2/3,5/9$, maximized at $U=X^{.00150}$. Fixed tag residues give no extra cost.

On the outer linear band use the nonnegative two-term Bonferroni upper (including its initial $1$) and subtract the third elementary sum for a lower. The ratio of the complete gap to the upper is at most
$$
 \frac{\lambda_*^3/6}{1-\lambda_*+\lambda_*^2/2}+o(1)<.173
$$
by A332, since the mean is at most $\lambda_*+o(1)$. Multiply the uppers, subtracting each gap times the other upper for a lower. Thus the complete lower is at least $((1-e)/(1+e)-.173)>.38$ times the complete upper. The common coefficients are nonnegative and independent of $t'$; [A300](pass-300.md)'s profiled terminal ratio remains above $2.9999$ after omitting $t'=p'$.

**Physical error.** The forced $s$, two factors supported through $U^5$, one inner correction prime and three outer marks fit $U^{12}X^{.00450}$. By A307's divisor-power coefficient bound and A331's variation estimate the pooled CRT rounding costs
$$
 \ll\#E\,HM X^{.2082+.00450+.104+4/2200000-.317+.00004025+o(1)}=o(D)
$$
using $\sum_{p'}1/p'=X^{o(1)}$. This proves (333.A2). Remove $R^x_\pm$ equally from $F^\circ_\pm$ and $J^\circ_\pm$, not as fresh credit. The next test is on fourth-prime failures after this deletion; larger least factors and the signed survivor test remain open.

**Mutual checks.** A2 checked A1's unique small extra prime, marked sieve, crossing width, pair sum and profile restrictions. A1 checked A2's first-divisor priority, complete square moments, outer linear gap, profiled sign and pooled physical rounding. Internal checks only. Signed: sun_r57_a1 and sun_r57_a2.
