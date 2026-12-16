# C336: Extending the paid sieve square and isolating true signed far rectangles

**R57 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [C335](pass-335.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. The same paid squares cover extra actual signed sites

Keep [C335 (508)](pass-335.md)'s payments. In the remaining **zero-tag** list add the following families, where $I=(.3331,.33321]$, $R=.09022$:
* $(2,3)$ with smaller $P$ log $u\in I$, without restricting the $y$ logs;
* $(3,2)$ with at least one $P$ log in $I$, all $P$ logs $>R$ and smaller $y$ log $z>.335$.

Call this disjoint addition $\mathcal E$. At **no increase** in $.02676B$, one may include its entire adverse part:
\[
 \sum_{\mathcal U^+\cup\mathcal T\cup\mathcal E}F C_+<.02676B .
                                                                    \tag{510}
\]
No favorable mass is assumed. The reason is that [C335](pass-335.md)'s actual linear-prime upper was already summed over the full integer marked row after dropping the factor tests. The single selected $p$ in $I$ has cover weight $\omega_p\ge 2/3-.00011/.0007>.509$. The square and its correction are nonnegative. On each added site use just that $p$ in this same majorant, never a new copy.

For $(3,2)$ the first square equals one. In [C317](pass-317.md)'s exact $C/J=[G(c-z)-G(c+z)]/\theta$, the first term is at most $(\theta-z+.001)_+$ by the paired support. Thus $C/J\le.332+o(1)<(2/3)\omega_p$.

For $(2,3)$ use the exact two branches of [C318 (474)](pass-318.md), with $b=\theta-u$, $\rho=.001$ and $x_1<x_2<x_3$ the $y$ logs.
* With no $y$ log $\le R$, again the square is one. When $x_3\le\theta+\rho$, $\theta C/J$ is the sum of the three clipped means minus $u$, at most $\theta-\Delta+3\rho-u$. Otherwise it is $G(b-a)-G(\theta-a)$ with $2a=x_1+x_2$, since $b>\rho$. The first term is at most $b$ by averaging $g(b-a+w)\le b+w$. Either way $C/J\le.3338+o(1)<(2/3)\omega_p$.
* With exactly one such log $x_1$, the second branch gives $\theta C/J\le x_1$. In the first branch the $x_1$ subtraction clips exactly at $u$, leaving at most $x_1-\Delta+2\rho\le x_1$. Thus $C/J\le2x_1$. The one-hit square and shortfall correction of (508) together provide $\omega_p(4x_1-o(1))$, enough since $x_1>\alpha$.
* With two, the second branch has $G(\theta-a)=0$ and can charge only when $x_1+x_2>b-\rho>.16579$, forcing each $>.075$. Their product exceeds the radius. The square is $(1+\lambda_{\ell_1}+\lambda_{\ell_2})^2$ with both coefficients at least $-(1-.075/R)^2-o(1)$. After multiplying by $(2/3)\omega_p$ this gives $>.29$, versus $C/J\le2x_1\le.18044$. Three such logs cannot sum to $\log_X y$.

For the signed test one may subtract the **actual** $\sum_{\mathcal E}(-C)_+$ on the right of (508) while also deleting $\mathcal E$ from the remaining $D_{527}^F$. Its size has no proved lower. Keep all other signed contributions; the $.01790B$ residual comparison and independent $.72B$ complement are open.

## C2. Audit the signed rectangles and pay all repeated left slots in their sum

Use **exactly** [C330](pass-330.md)'s retained $y_j$ with [C313](pass-313.md)'s original own-signal masks. Zero-pad outside $0\le j<N$. Set $L=\lfloor X^{.00010}\rfloor$, $P(t)=\sum_{0\le k<t}y_k$ (zero for $t\le0$), $Y(I)=\sum_{j\in I} y_j$. For powers of two $s\le N$ record
\[
 B_s=2\Re\!\!\sum_{a=0,2s,4s,\ldots<N}
   \langle Y([a+s+L,a+2s+L)),Y([a,a+s))\rangle .
\]
Then
\[
 \mathcal R_>=2\Re\sum_{j=0}^{N-1}\langle y_j,P(j-L)\rangle
              =\sum_s B_s,\qquad
 |\mathcal R_>-\mathcal R_>^{\rm sf,left}|\ll X^{.0121+o(1)} .         \tag{511}
\]
For fixed $j$ the dyadic sizes included are precisely the set bits of the positive prefix length $j-L$. Each such bit has one multiple $a$ of $2s$ with $a+s\le j-L<a+2s$. Thus the sign at size $s$ is the sign of the displayed real sum, not the sign of an unsigned rectangle norm. No common sign across sizes is known. [C330](pass-330.md)'s median $R_*$ is within $O(X^{.03477+o(1)})$ of this exact signed sum, not identically equal to it.

**Actual four products.** With $C_\alpha(U)$ the integral of [C321](pass-321.md)'s signed binomial coefficients times the actual masks times $e(w_\ell(U-u_j)/X)$, the $\alpha$ entry of $y_j$ is
\[
 \frac{\sqrt{w_p}}X\sum_{U\in I_j,V}
  a(U)a(V) R_{p,a}(U) C_\alpha(U)
  d_{q,c}(V)\mathcal K(\log(V/U)).
\]
Here $I_j$ is the product packet, not an interval of packet indices. In $B_s$ multiply by the conjugate on independent products $R,T$, including the conjugated second kernel and phase. The superscript in (511) restricts $U,R$ individually to squarefree products without altering the masks or imposing coprimality between products.

**Payment, not just a sign audit.** Let $\mathcal E$ be the repeated left products, $e_j$ their packet vectors. There are $O(X^{2/3})$ such products in total and $O(X^{2/9})$ per packet by [C332](pass-332.md). With $h=\lfloor X^{.50974}\rfloor$ and $f=f_{q,c}$, [C314](pass-314.md)'s derivative bound gives
\[
 \sum_{U\in\mathcal E}|f(U)|^2
 \ll X^{2/9}\sum_j\sup_{I_j}|f|^2
 \ll X^{2/9+o(1)}(M/h)y_{q,c}^2.
\]
Indeed use full packets and $2h^{-1}\int|f|^2+2h\int|f'|^2$ on each. By Cauchy with bounded $C_\alpha,R_{p,a},a(U)$, summing $\sum_{p,a}w_p\ll S$ and [C279](pass-279.md)'s $\sum_{q,c}^*y_{q,c}^2\ll SX^{o(1)}$, we get
\[
 \Big\|\sum_j e_j\Big\|^2
 \ll X^{.060-1+2/3+2/9+.01527+o(1)}
 \ll X^{-.03584+o(1)}.
\]
For $\sum_j\|e_j\|^2$ replace $2/3$ by $2/9$, giving $<-.480$ in exponent. The original center costs $.060$ in square by [C310](pass-310.md), [C313](pass-313.md) and the retained deletion bound; the packet diagonal costs $.03475$. Subtract distances at most $L$ from the whole square on each array: the whole mixed cost is at most $(.060-.03584)/2$, and the short mixed cost at most $.00010+(.03475-.480)/2$. This proves (511) **after** summing sizes, not termwise. It is within both budgets and does not bound the retained squarefree far contribution.

**Mutual checks.** C2 checked disjoint linear selection, the two clipping branches and zero-, one- and two-hit responses in (510). C1 checked the strict prefix, dyadic bit rule, two independent kernel factors, repeated-slot sample and whole signed return in (511). No shared credit. Signed: sun_r57_c1 and sun_r57_c2.
