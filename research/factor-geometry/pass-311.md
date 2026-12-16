# C311: Two genuine signed factor moments and compensated rational packet interpolation

**R55 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [C310](pass-310.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. For named use take only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified.

## C1. Both factorial moments vanish on the actual signed marked carrier

Use the [C306 (450)](pass-306.md) **integer** list, not just linear primes. Thus $M=\lceil X^{.52501}\rceil$, $k\in V=(2M,2.1M]$, $P=n+k$, $Q=n+k^2$, $X^{.01003}<q\le X^{.011}$ prime, $q\nmid n+1$, $q\mid Q$, $q\nmid P$, $y=Q/q$, and $N=Py$. Put $B=B_n^{\rm sh}$, $L=\log X$, $J(k)=j(Q)\log Q$ and take [C309](pass-309.md)'s smooth midpoint $T_\psi$ with even unit-mass test supported in $(-.001,.001)$. For any coefficients $|b_{q,m}|\le1$ fixed on this row independently of $k$, we get
\[
 \sum_{q,k}J(k)T_\psi(k)
 \sum_{\substack{m\mid N,\ m\le X^{.0129}\\m\ {\rm squarefree},\ (m,q)=1}} b_{q,m}
       \ll_{\psi} X^{.5249+o(1)}=o(B).                              \tag{460}
\]
In particular, for $r$ the number of distinct actual prime factors of $N$ in any selected subset of $(X^{.001},X^{.006}]$, this holds with the inner weight $r$ or $\binom r2$, since pair products are $\le X^{.012}$. Both weights vanish on genuine $P,y$ prime sites. No assertion about absolute detector mass or the number of genuine pairs follows.

**Complete densities.** Use [C281](pass-281.md)'s $a_q,\nu_\ell$. The outer mark density is $(1-1/q)a_q$; a nonzero mark forces $q\nmid 2n(n+1)$. Conditional on this mark write $v_\ell=(1+\nu_\ell)/\ell$ off $q$, $v_q=1/q$, extended multiplicatively to squarefree products. Indeed the one class $P=0\bmod\ell$ and the **unit** $P$ classes with $Q=0\bmod\ell$ are disjoint, including at divisors of $2n(n+1)$. At $q$, $q\mid N$ requires $q^2\mid Q$, with exactly one lift per permitted root. Imposing $m\mid N$ costs $v_m$ and changes the conditional density of every $\ell\mid m$ to one. Thus the complete divisor series for the triangular detector is
\[
 D_{q,m}(s)=\prod_{\ell\mid m}(1-\ell^{-s})
                 \prod_{\ell\nmid m}(1-v_\ell\ell^{-s}).
\]
These are CRT calculations, not an independence assumption on the incomplete interval.

**Uniform sum.** As in [C293](pass-293.md) and C306, extract $\zeta(1+s)^{-2}L(1+s,\chi)^{-1}$, with $\chi$ the primitive negative quadratic character there. On $\Re s\ge-1/4$ at heights $\le X^2$, #384 bounds the reciprocals by $X^{o(1)}$. Form the numerator locally, without dividing by any possibly vanishing old detector factor. Its unmarked good factors are $1+O(\ell^{-3/2})$; the factors at $2qn(n+1)$ away from $m$ cost $X^{o(1)}$ together. The new factors cost at most $m^{1/4}X^{o(1)}$ by bounding each by $O(\ell^{1/4})$ and the divisor bound. At zero the series still vanishes to order at least two.

For each integration point use $D=\sqrt P X^a$ with $|a|<.001$ and kernel $D^s/(s^2\log D)$, weighted by $\psi(a)(\theta+a)/\theta$ for $\theta=\log_X\sqrt P$. On $\Re s=1/L$ the absolute Euler majorant is $L^{O(1)}2^{\omega(m)}$. Truncation at $X^2$ and both horizontals cost $X^{-2+o(1)}$ or less. Shifting to $-1/4$ gives no residue and costs $(D/m)^{-1/4}X^{o(1)}$, where $D/m\ge X^{.4861}$. With $\sum_q a_q\ll1$, $\sum_m v_m\ll L^{O(1)}$ this is negligible even against the stated power bound. For each $q,m,d$ before completion, the union of true residue classes, including $q^2$ when required, has size $O(3^{1+\omega(md)})$. The weight has sup plus variation $O_\psi(L)$, including its moving boundary. All rounding therefore costs $X^{.011+.0129+.501+o(1)}$ by summing over the three indices, not over the size of the modulus. This proves (460).

Next retain the actual zero-label and triple-or-more contributions with their signs. Neither the [C310 (458)](pass-310.md) upper $.25090B$ nor the separate $.72B$ complement is proved; keep the original $K_+$, $\Delta_{n,+}$ and flat correction once each.

## C2. A power-size compensated interpolation on the actual rational amplitudes

Keep [C310 (459)](pass-310.md)'s exact original $\mathcal A_*$, $w_p=p/(p-1)^2$, $S=X^{.030}$ and all repetitions of the true prime tuples. For each $q,c$ use $z(U)=a(U)f_{q,c}(U)$ from [C301](pass-301.md). Cut into consecutive packets $I_j$ of length at most $H=X^{.50974}$, center $u_j$. For $\alpha=(q,c,p,a)$ put
\[
 B_{\alpha,j}(w;\theta)=X^{-1/2}\sum_{U\in I_j}z(U)e(\theta U+w(U-u_j)/X),\quad T_\alpha(w;\theta)=\sum_j B_{\alpha,j}(w;\theta).
\]
Then $T_\alpha(0;a/p)=Z_\alpha$ exactly by [C309 (457)](pass-309.md). With $V_*=X^{.488}$, $m=112$, $c_\ell=(-1)^{\ell-1}\binom m\ell$, $w_\ell=\ell xV_*$,
\[
 \sum_{\alpha\in\mathcal A_*}w_p
 \left|Z_\alpha-\int_1^2\sum_{\ell=1}^m c_\ell T_\alpha(w_\ell;a/p)\,dx\right|^2
 \ll X^{.01877+o(1)} .                                             \tag{461}
\]

**Proof with the actual masks.** For fixed $x$ the coefficient error on $I_j$ is exactly $z(U)(1-e(xV_*(U-u_j)/X))^m$. The multiplier costs $X^{-112(.00226)+o(1)}$. For any coefficients on a length-$N$ interval, the unnormalized squared rational sampling sum over $p\ne q$, $1\le a<p$ costs $\ll(N+S^2\log S)$ times their squared norm: the dual matrix has geometric sums and its absolute row sums obey this bound by spacing $S^{-2}$. Majorize the nonnegative squares only after forming this same error. Use $w_p\ll S^{-1}$, $N\ll X$, [C291](pass-291.md)'s $\sum_U|z(U)|^2\ll M y_{q,c}^2 X^{o(1)}$ and [C279](pass-279.md)'s $\sum_{q,c}^*y_{q,c}^2\ll SX^{o(1)}$. Jensen gives $.52501-224(.00226)=.01877$. Dropping the packet center phase would invalidate the multiplier bound.

Uniformly in $w$, let $L_\alpha(w)=\int\eta(v)|T_\alpha(w;a/p+v/H)|^2dv$ with [C301](pass-301.md)'s nonnegative mollifier. Spacing and periodization bound the total translated density for a fixed $q$ by $O(H/S)$, so Parseval with the same unchanged coefficient norms gives $\sum_\alpha w_p L_\alpha(w)\ll X^{.03475+o(1)}$. The packet diagonal $\sum_{\alpha,j} w_p|B_{\alpha,j}(w;a/p)|^2$ has the identical price by using $N\le H$ separately on every packet and summing **disjoint** squared norms. These are positive estimates with no use of a perturbed negative-zero return.

In (461) keep each summand only where $|T_\alpha(w_\ell;a/p)|^2>X^{.00001} L_\alpha(w_\ell)$. The deleted part costs $.03476$ in squared norm by Cauchy and the fixed absolute binomial sum. Write $Y_{\alpha,j}$ for the integral of the retained weighted packet terms. The same Cauchy argument gives diagonal cost $.03475$, even for the original label mask and this additional moving mask. Thus (459) is equivalent at its exponent to the one-sided upper on $\Re\sum_{\alpha\in\mathcal A_*}w_p\sum_{j\ne k}Y_{\alpha,j}\overline{Y_{\alpha,k}}$ at $.03477$. This is **not** an estimate of that sum. The whole-signal exchanges, named roots and marked-coprime tests stay separate.

**Mutual checks.** C2 checked the conditional CRT densities, changed Euler factors, contour and rounding in (460). C1 checked the binomial multiplier, whole and packet frame, own-shift sampling, weighted deletion and one-sided remainder in (461). The costs refer to separate tests, not additive credits. Signed: sun_r55_c1 and sun_r55_c2.
