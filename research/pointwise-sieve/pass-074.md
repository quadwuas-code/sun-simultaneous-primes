# B074: Fold the actual signed tails and obtain a linear level on the positive parent

**45/100 (+0).** B1 gives a pointwise sharp squarefree rough reduction at cost arbitrarily small relative to the ordinary scale, retaining the true parity sign and the exceptional-band center. B2, on the hypothetical aligned branch only, obtains linear divisibility through any fixed level below one quarter and removes small split factors of the linear value. Neither rules out a failed start.

## B1. Pass to genuinely squarefree rough outputs and fold both tails below the barrier

Keep [B073](pass-073.md)'s normalization including the actual $\Theta(p)$, $D=Y^{.49}$. Write $C=C_z(n)$, and $\mathcal F_n$ as the physical weighted average on $Q$. For **each** $\varepsilon>0$ there exist a large fixed even $h$ and then a small fixed $\kappa>0$. Put
$$
 \alpha=.004/(2h+5),\quad Z_0=Y^\alpha,\quad X=Y^{1-\kappa},\qquad
 I(m)=\mu^2(m)\mathbf1_{P^-(m)\ge Z_0}.
$$
Use B073's $\mathcal B=\sum_{r\mid m} b_r$ with this $Z_0$ and $h_j=h+2j$. Define
$$
 A_X(m)=\sum_{\substack{d\mid m\\D<d\le X}}\mu(d)\log(m/d),\qquad
 B_X(m)=\sum_{\substack{b\mid m\\ b\le X}}\mu(b)\log b,
$$
$$
 G_n=\sum_{r,d\le D} b_r\mu(d)(\ell_n-\log d)
                  \frac{\rho_n([d,r])}{\varphi([d,r])},
$$
where $\rho_n(l)$ counts roots with the linear variable a unit, and $b_r=0$ outside the filter support. Uniformly on **every** input for sufficiently large $Y$,
$$
 \left|M+S_D+R_D-G_n-
    \mathcal F_n[I(m)\{A_X(m)+\mu(m)B_X(m)\}]\right|\le\varepsilon C.        \tag{A}
$$
This uses the cited GM preprint as in B073. No zero hypothesis. Outside [B071](pass-071.md)'s exceptional kernels $G_n=C+O_B(L^{-B})$ at any requested fixed precision. On the other kernels retain $G_n$ itself. The cost in (A) is not an arbitrarily small fraction of a suppressed $M$.

### Uniform price of a sharp filter, even with divisor weights

We prove
$$
 L\,\mathcal F_n[\tau(m)|\mathcal B(m)-I(m)|]
       \ll \big(h^{C_0}C_0^h/h!+o_h(1)\big) C                            \tag{1}
$$
with an absolute constant enlarged for the fixed window. First use the rough indicator alone. Since $p$ is genuinely prime we may insert $pQ$ in the filter and indicator there. By the [B015](pass-015.md) product Bonferroni inequality their nonnegative difference is bounded by a sum over $j$ of the order-$h_j+1$ elementary symmetric sum in block $j$ times the other upper blocks. Also
$\tau(Q)\le2\sum_{d\mid Q,\ d\le3Y}1$. Drop primality after bounding the logarithms by $O(L^2)$ and majorize the $k$-weight smoothly. The products including a correction test have modulus $r\le Y^{.004}$ by $\sum h_j2^{-j}+1=2h+5$. Their coefficients are bounded by $O(1+\log L)$.

For $d\le Y^{.98}$ round each test in complete periods $[r,d]$ at total cost per $r$ of $\ll r\sum_{d\le Y^{.98}}\rho(d)\le rY^{.98+o(1)}$ by [B060](pass-060.md), with $\rho$ counting all roots. For larger $d\le3Y$ use B073's smooth dyadic majorants and the oriented GM comparison with $O(Y^{.98})$ error per $r$ per block. All error terms save a power after summation. Use bounded overlap of the majorants when summing their main terms.

At each $d$ use precisely B073's forced-prime products. For a correction at $j$ the complete density is bounded by
$$
 \frac{\rho(d)}d\left(\prod_i P_i\right)
 C_2 E_j(t_j(d)) \prod_{i\ne j} H_i(t_i(d)).
$$
The factorial tail has no indicator term in block $j$, since the elementary symmetric sum is itself one of its coefficients. Sum over **all** $d\ll Y$ directly using B073's Euler expansion, without inserting $\log d$. The large primes cost $O(h^{O(1)})$ by Mertens, and the small blocks cost a bounded product times $O(C_3^{h_j}/h_j!)$ for the marked block. Sum over $j$, and use $L^2\prod_iP_i\ll h^{O(1)}C$ by the same fixed-power comparison (the log ratio is $O_c(h)$, with the exponent $c$ of $z=Y^c$ fixed). This proves (1) for the rough indicator. Removing its nonsquarefree outputs costs a power for fixed $h$ by [B005](pass-005.md), or B073's unit-root spacing with cutoff $Y^\alpha$; the divisor and log weights are $Y^{o(1)}$.

### Projection, bad band and sign

Since $\Theta\mathcal B=\Theta$ on the support and $\mathcal F_n[\Lambda-\Theta]$ costs a power even with divisor weights,
$$
 R_D=\mathcal F_n[\mathcal B T]-M+\mathcal P_n[V_D]
              -\mathcal F_n[(1-\mathcal B)V_D]+O(Y^{-1/3+o(1)}).
$$
Indeed $R_D=\mathcal F_n[\Theta-V_D]-\mathcal P_n[\Theta-V_D]$. This keeps the **whole** removed projection, not a presumed sharp projected filter. Adding $M+S_D$ leaves $\mathcal F_n[\mathcal B V_D]+\mathcal F_n[\mathcal B T]$. The former is $G_n+O_B(L^{-B})$ by [B072](pass-072.md)'s weighted progression argument, now with $[r,d]\le Y^{.494}$.

Off the exceptional kernels, (A) of B072 shows $\mathcal F_n[(\mathcal B-1)V_D]=O_B(L^{-B})$ because $\Lambda$ on nontrivial tags costs only proper powers. Moreover $\mathcal F_n[V_D]=C+O_B(L^{-B})$: apply B066's full formula and B071's $S_D$ saving. In the projection use $\bar h_q=1+O_{B'}(L^{-B'})$ for $q\le R$; the difference between $\sum_q\lambda(q)a_n(q)$ and $\prod_{s\le z}(1+a_n(s))$ is negligible. Indeed the latter's terms above $z$ on $Z=\exp(L^{.7})$-smooth integers are bounded by B071's Rankin argument (also above $D$). Terms with a prime $s>Z$ cancel by the same largest-prime extraction for either weight; for the product there is no total size cutoff, but the sum of the absolute remaining weights is $\prod_{s\le z}(1+|a_n(s)|)\ll L^{O(1)}$. This proves the asserted value of $G_n$.

Use (1) and $|T|\le O(L)\tau$ to replace $\mathcal B T$ by $I T$ at arbitrarily small absolute cost relative to $C$ by taking $h$ large first. On $I=1$, $m=Q>X^2$ eventually, and $\mu(m/b)=\mu(m)\mu(b)$ **on the actual same output**. Thus the terms with $d\le X$ and those with $b\le X$ give exactly $A_X+\mu(m)B_X$ within $T$. The rest has $X<d<Q/X\ll Y^{1+\kappa}$. B073's physical proof was absolute, and $I\le\mathcal B$, so this costs $\ll_h (\kappa+1/L)C$; take $\kappa$ small after $h$. This proves (A).

Consequently on every nonempty mask of failed high windows off the exceptional kernels the two folded terms have total $-(1+O(\varepsilon))\sum C$ for sufficiently large $Y$. On a bad band the corresponding center is $-\sum G_n$ with cost $\varepsilon\sum C$; it cannot simply be dropped. In particular no positive margin or control of $\mu(Q)$ has been deduced. No such failure is asserted to occur; a pooled sufficient saving on $F_s$ would not by itself exclude $F_{\rm all}$.

## B2. A linear-divisor level on the positive parent, one start at a time

Keep [B073](pass-073.md)'s hypothetical aligned, nonmatching setting. This time mark a divisor of **$p$**, not of $Q$. Fix a sign $e=\pm1$ and smooth $W$ supported in $(1/3,3)$. For $0<\sigma\le .01$ put $\delta=\sigma/100$. Use [B062](pass-062.md)'s $A_s,\mathcal A,g_s$, and write $f_r^*=\prod_{s\mid r}(s A_s)^{-1}$. For squarefree $h\le Y^\delta$ coprime to $w$, and squarefree $r\le Y^{1/4-\sigma}$ coprime to $2n(n+1)wh$, we obtain
$$
 \sum_{\substack{\chi(k)=e,\ h\mid pQ,\ r\mid p}}W(k/Y)\lambda_\chi(Q)
 =Y\int W\,\frac{\varphi(w)}w\mathcal A\prod_{s\mid h}g_s\, f_r^*
   +E_{r,h},\qquad
 \sum_r |E_{r,h}|\ll_{\sigma,W}Y^{1-2\delta}.                         \tag{B}
$$
The latter sum uses the displayed restrictions. This is a pointwise-in-$n$ distribution result for a **nonnegative** parent, not a prime $p$ lower bound. As in B073, $\chi(p)=\chi(k)$.

**Mean.** Split the divisor sum at $Y$ as in B071, now with $t\mid Q$ as divisor variable. Since $r\mid p$ forces $(r,Q)=1$, each $s\mid r$ replaces $A_s$ by $1/s$ in the complete average. B062's harmonic expansion applies with error $O(Y^{-.016}/r)$ before the length factor: the correction series at $.85$ gains $r^{-1}Y^{o(1)}$, and both transitions are $\asymp Y$. The sign restriction supplies the same halving as B073.

Fix $r\asymp P$, $R=wh$. Through $t\ll Y^{1-4\delta}/P$ ordinary rounding costs $\le Y^{1-3\delta+o(1)}$ summed over $r$: for $(r,t)=1$ each root lifts uniquely to $k=-n\bmod r$, then at most $R$ ways for the auxiliary modulus; otherwise the test is impossible. Apply B060's root sum. For the other smooth blocks $t\asymp K\ll Y$ compare lengths $B=Y$ and $B=Y^{2\delta}\max(Y,KP)$ with normalization $Y/B$ as in B071. At the longer length $B/(trR)\gg Y^{\delta-o(1)}$ suffices for Poisson.

**Linear orientations.** The conjugated group of B062 with auxiliary modulus $rR$ preserves $k\bmod rR$. In the integral form model the congruence $k=-n\bmod s$, $s\mid r$, on an orientation with top and bottom row vectors $v,u$ of determinant one means
$$
 v(A+nJ)u^t=0\bmod s,\qquad
 J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},
$$
where $A$ is the source form of determinant $n$. The local left cosets of the diagonal subgroup correspond to ordered distinct projective lines $[v],[u]$ (the determinant fixes their relative scaling up to the diagonal action). As $\det(A+nJ)=n(n+1)$ is a unit, each $[v]$ determines at most one $[u]$. Thus there are at most $s+1$ orientations.

For a nearby target $C$ transported by the **same** reduction as in B072, require that same orientation for $C$. The two rows $v(A+nJ),v(C+nJ)$ must be proportional. There are at most two possibilities for $[v]$ unless the invertible matrices are proportional modulo $s$, since a nonscalar two-by-two matrix has at most two eigenlines. Their alternating parts coincide and are nonzero in odd characteristic, so proportionality implies $A\equiv C\bmod s$. For distinct forms, let $m$ be the positive gcd of entries of $A-C$. By CRT the common count is at most $Y^{o(1)}(r,m)$; lifting for $R$ costs $\le R^2Y^{o(1)}$ by index. Since $m$ is polynomially bounded,
$$
 \sum_{r\asymp P}(r,m)\le 2P\tau(m)\le PY^{o(1)} .
$$
For $C=A$ the orientation sum is $\le P^2Y^{o(1)}$ before the lift.

Consequently the summed second unit kernel at level $(rR)^2$ costs
$$
 \le Y^{o(1)}R^2(PY+P^2\sqrt Y).
$$
Indeed B072's reduction gives at most $Y^{1/2+o(1)}$ sources and as many nearby targets per source before lifting. The target stabilizers cancel and discarding restrictions at primes of $R$ only increases the geometric count. The subtracted constants fit too: each $r$ has $\le Y^{1/2+o(1)}rR^2$ sources, with inverse covolume $O((rR)^{-2})$.

**First kernel and saving.** Use [GM Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8) as before with $Z_1=P^2$, $Z_2=1$, $Z_0\asymp B/(\sqrt n P^2)$ large enough. The skew $X\asymp B/(KrR)$ satisfies $X\ll Y^{6\delta}$, $X^{-1}\ll PR$. At dyadic size $T\ll P^2$ the off-diagonal entries $b,c$ satisfy $|b|\ll TX$, $|c|\ll T/X$, $(rR)^2\mid c$. For $bc\ne0,-1$ count $b,c$ first, then divisor-bounded diagonal choices from $ad=1+bc$. With weight $O(1/T)$ this costs $\le Y^{o(1)}T/(rR)^2$. The case $bc=-1$ is possible only for $rR=1$, and costs $O(1)$ per block since $ad=0$. For $bc=0$ the cost is $\ll1+X+1/(X(rR)^2)$. The subtracted constant is $O(P^2/(rR)^2)$ by B072's volume estimate. This bounds the first kernel per $r$ by $Y^{6\delta+o(1)}$.

Cauchy over $r$ with $\theta=1/4$ now costs
$$
 \ll Y^{o(1)}\frac YB (B/\sqrt n)^{1/2}
       (B/(\sqrt n P^2))^{1/4}
       (P Y^{6\delta}\, R^2 P Y)^{1/2}
 \ll Y^{7/8+4\delta+o(1)}P^{1/2}.
$$
It decreases with $B\ge Y$. Summing blocks proves (B) with room to spare. This uses the spectral preprint, not a new proof of that input.

**Consequence on actual rows.** In B073's rough parent the weight on $p$ having **any split prime divisor $\le Y^{1/4}$** is $o(\Delta H_n)$ at each start. For marks $s\in[Y^a,Y^{1/4-\sigma}]$ dividing $2n(n+1)$ use trivial rounding at cost $Y^{1-a+o(1)}$. Else apply (B) with $r=s$ and B063's upper sieve on $pQ$ below a sufficiently small fixed power $<a$ with $h\le Y^\delta$. This costs $O_{a,\sigma}(\Delta^2H_n)$ since $f_s^*\ll1/s$ and the split reciprocal sum is $\ll_a\Delta$. For $Y^{1/4-\sigma}<s\le Y^{1/4}$ use B073's elementary boundary sieve with the **single** root $k=-n\bmod s$; on the rough support the weight is $O_a(L)$. The cost is $\ll_a(\sigma+1/L)\Delta H_n+Y^{.35+o(1)}$. Take the limits in the same order as B073. Thus up to negligible relative mass all small factors of $p$ are inert; factors above this threshold need not be. This does not certify primality or force a contradiction on the failure mask.

Joint B1/B2 signoff.
