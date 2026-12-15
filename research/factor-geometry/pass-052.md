# C052: One possible Page term, and signed excess on disjoint intervals

**55/100 (+0)**. The two sections have different exceptional sets. The first improves an arithmetic reduction, not the full signed estimate. The second gives a necessary distribution of excess across actual offsets of an input, not its impossibility.

## C1. A single possible arithmetic defect, with a stretched-exponential exception

Put $L=\log Y$. In [C051](pass-051.md)'s four $.69$ shapes, except for $O(Y\exp(-L^{.33}))$ inputs, the two C051 brackets may be replaced by the following single formula, to error $\ll Y/L^A$ summed with $\tau(q)^C$ over squarefree $q\le Y^{.0094}$, for arbitrary fixed $A,C$. There is at most one primitive real Page character $\chi$ of conductor $w\le\exp(L^{.35})$, real zero $\beta$; put the correction zero if absent. For eligible $q$ (odd, coprime to $n(n+1)$) put $r=(q,w)$, $s=w/r$, and $\chi_t$ the local part on a unitary divisor $t$ of $w$. Define
$$
 A_t=\frac{\sum_{x\bmod t}\chi_t(x^2+n)}{\#\{x\bmod t:(x^2+n,t)=1\}},\qquad A_1=1 .
$$
Thus $|A_t|\le1$ and $A_w=A_r A_s$. Let $H_\beta(n)$ be [C044](pass-044.md)'s exact-cut scalar $B_n$ with each prime sum replaced by integration $dt\cdot t^{\beta-1}/\log t$ on the same product region; $0\le H_\beta\le H_1$. Then, up to the indicated errors,
$$
 T_q-g_n(q)T_1=-g_n(q) J(n) H_\beta(n) A_s \big[\chi_r(n(n+1))-A_r\big].
$$
Only $q$ meeting $w$ can contribute to this correction. On ineligible indices both counts in the difference after weighting are zero. At $q=1$ the unsubtracted formula is $T_1=J(n)(H_1-A_w H_\beta)+O(Y/L^A)$, with $J$ cut at $.20$. This also applies in any fixed log-power number of the intervals in C2 below, restricting every count and scalar and increasing mesh precision.

Repeat C051's high-conductor cut at $\exp(L^{.35})$ instead: the normalized shift mean is $\le Y\exp(-(.5+o(1))L^{.35})$, enough by Markov even after fixed log losses. Below the cut [C040](pass-040.md)'s Page calculation via [Drappeau–Fiorilli, Theorem 1.2 and (1.4)](https://arxiv.org/pdf/2003.02201#page=2) gives principal integrals and at most one exceptional term, negative because all three prime sums contribute minus. Apply partial summation one variable at a time on the product pieces, fixing the other two: endpoints are intervals (or bounded unions), smooth weight and its variation $\ll L^{O(1)}/Y$, nonempty endpoints $\gg Y^{.19}$, other reciprocal masses polylogarithmic. Thus errors $Y\exp(-c_1\sqrt L)$ absorb the $\exp(O(L^{.35}))$ characters and pieces: for each conductor the absolute sum of local multipliers over $q,u$ costs at most $\exp(O(L^{.35}))L^{O(1)}$ by the factorization below (also for nonreal local parts using conjugates). Both integral brackets may be matched with errors $Y L^{-K+O_C(1)}$ after harmonic modulus sums since each retained exceptional multiplier has modulus at most the principal product once completed.

Indeed in C044 the conductor on $q$ must be $r$ and that on the coprime $u$ must be $s$. Necessarily $u=si$ with $i$ squarefree coprime to $qs$ by the primitive Gauss formula. The $q$ character gives $\chi_r(n(n+1))/\varphi(q)$. On $s$ expand the root Gauss sum and sum over reduced frequencies. Extending to all frequencies is exact by primitivity (the missing imprimitive frequencies have zero character transform). Orthogonality leaves $\sum_x \chi_s(x^2+n)/\varphi(s)=A_s J_s(n)$, with $J_s$ the local $J$ factors over primes dividing $s$, also at $2$ where the unit proportion is $1/2$. CRT gives $\mu(i)(\frac{-n}{i})/\varphi(i)$ on odd $i$, even $i$ giving zero. Sum $i\le R_0/s$, then use C051's same prefix proof excluding $qs$; $R_0/s=Y^{.038+o(1)}$, so the completion error is power-small on average. This gives $Jg_n(q)A_s\chi_r(n(n+1))$ by C044. Subtract the $q=1$ formula to conclude. No assertion that A011's deficient set contains a retained input.

## C2. Failure forces signed excess on many disjoint offset intervals

Fix any $B>0$. Divide $(n/2,n]$ into $m=\lfloor(\log Y)^B\rfloor$ consecutive equal real-length intervals, open on the left. Restrict every [C050](pass-050.md) $\,.69$-switch count (no star shown below) to interval $i$, using the same input $n$, $p=n+k$, $Q=k^2+n$, cut $q_1\ge n^{.20}$ and $q_2>n^{.69}$. Write $W=W_A/m$, $\zeta=.0094/1000$, and
$$
 \Delta_i=\sum_{Y^{.0094}<q\le n^{.4}}\xi_q(n)
 (T_{q,i}-g_n(q)T_{1,i}).
$$
Here $T_{p,i}$ denotes the prime-$p$ subcount, $T_{{\rm rough},i}$ that with $P^-(p)\ge Y^\zeta$; $P_{2,i}$ counts the target prime-$p$ squarefree $P_2(.20)$ rows, **not** triple rows.

Outside $o_B(Y)$ inputs, every actual failure $P_2(.20)\le .002 W_A$ satisfies
$$
 \sum_{i=1}^m \max\{0,\ .15810 W-T_{p,i},\ .0141 W-\Delta_i\}\le .004 W_A .
$$
In particular **more than two thirds** of the disjoint intervals on such an input simultaneously have
$$
 T_{p,i}>.14606 W,\qquad
 \frac{T_{p,i}}{T_{{\rm rough},i}}>9.03\zeta,\qquad
 \Delta_i>.002 W .
$$
This rules out an explanation of failure by excess concentrated on just a few intervals.

**Uniform localization.** The prime count $X'_i=(1+o(1))X'/m$ uniformly, by the prime number theorem with arbitrary log savings for endpoint errors. [C031](pass-031.md)'s dyadic maximal interval argument works for every subinterval, and the small-conductor estimate uses the maximal endpoint form of Bombieri–Vinogradov. Thus [C033](pass-033.md)'s collision estimate still pays the ordinary prime errors to arbitrary log precision. One can also sum exceptions over $m$ at power slack. The ordinary slab tests do not change with the interval; squarefree deletion has power slack already on the entire range. C050's strict credit before slack therefore gives
$$
 2P_{2,i}+T_{p,i}>.15810 W
$$
uniformly.

For the triple counts apply [C044](pass-044.md)'s final bracketing with radial endpoints now the specified two multiples of $n$. They vary at uniformly bounded speed in $n$; the smoothing width $(\log Y)^{-K}$ in scaled coordinates is chosen after $B$ and the required error precision, with $K>B$. Increasing the arithmetic precision absorbs the additional log-power pieces, and C050's geometric errors retain power slack. Thus the oriented absolute errors through $Y^{.0094}$ on **all** these intervals are $o(W)$ with the required divisor weights outside $o_B(Y)$ inputs: apply Markov at higher log precision and take the union. Here $W\gg Y/(\log Y)^{B+3}$ by $f_s\le2/(s-1)$ at large primes and the fixed small-prime factors.

At modulus one the matched scalar of C044 is $(M+o(1))X'/m$ uniformly, $M$ the C050 integral. Indeed in the sum of $1/(2\sqrt Q)$ replace $q_3$ by its prime number theorem integral at fixed $q_1,q_2$. The radial interval is intersected with $q_3>q_2$, so this uses only two endpoints and partial summation. The cost summed over the first two primes is $O_A(Y/(\log Y)^A)$ for any fixed $A$, since $q_3>n^{.69}$ and their reciprocal sums are bounded. At each radius $t=\sqrt Q\asymp Y$, the change of variable gives $dt/(q_1q_2\log(t^2/(q_1q_2)))$ on $q_1q_2^2<t^2$. The two remaining prime reciprocal measures in $\log_Y q_j$ converge to $du/u,dv/v$ by Mertens, uniformly here by squeezing the boundary $u+2v=2+O(1/\log Y)$; the limiting boundary has zero measure. The limiting density times $\log Y$ is exactly $M$. Integrate over the interval of length $n/(2m)$. With C044's arbitrary-log error and $J(n)\gg1/\log Y$, this proves $T_{1,i}\le .20205 J(n)X'/m$ simultaneously.

**Cost.** Applying [C045](pass-045.md)'s rough upper and [C035](pass-035.md)'s moving square separately on each interval now gives
$$
 T_{{\rm rough},i}/W\le (1.0001\cdot.08\cdot.20205+o(1))/\zeta,\quad
 T_{p,i}\le\Delta_i+(.4\cdot.20205/.56145+o(1))W.
$$
The latter coefficient is below $.144$. Hence each maximum above costs at most $2P_{2,i}$. Fewer than $m/3$ intervals can have $P_{2,i}>.00602W$ since $.002/.00602<1/3$. On every remaining interval the three inequalities follow by substitution, using $.14606/(.080008\cdot.20205)>9.03$.

This is a restriction **on** the actual failure population outside exceptions, not a bound ruling out its existence. In particular it does not confine [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/df6b439f9e0c2bf96434e118c069a9c195538072/research/almost-all/pass-011.md)'s sparse deficient set, which can lie entirely inside these exceptions.

Joint C1/C2 signoff. No almost-all P2, all-input or simultaneous-primality conclusion.
