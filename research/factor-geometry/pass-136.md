# C136: A hidden zero-free strip and the cost of positivity

**55/100 (+0).** Near squares, the Ramanujan moment test would force a fixed zero-free strip for Dirichlet L-functions. A modified model removes the fixed rational twists. In the long window an exact-price nonnegative test exists, but needs nearly the square of the signed list size for universal comparisons. Neither arithmetic target is settled.

## C1. A zero-free strip hidden in the moment test, and an empirical replacement

Even the separated [C135 (133)](pass-135.md) test asks for a strong **additional** theorem if we use the displayed [C134](pass-134.md) Ramanujan model. This is a limitation of that sufficient test, **not** a necessary condition for the canonical [C130 (123)](pass-130.md) median. We give an alternative test keeping the median, the moment prices and the separated family, without imposing this particular low-frequency estimate on primes.

### A necessary twisted-interval estimate

Use C135's $W,h,\mathcal T_m,A_{ij},w_{ij}$ and any real $f$ of size $X^{o(1)}$ supported on an interval of length $O(X)$. For every interval $I$ of length $O(X)$ and real $\alpha$, put $S_I(\alpha)=\sum_{i\in I} f_i e(\alpha i)$. Then
$$
 \boxed{\displaystyle |S_I(\alpha)|\ll
          X\left(\frac{\mathcal T_m}{XW}\right)^{1/(2m)}
          + hX^{o(1)} .}                                                  \tag{135}
$$
Indeed $\sum_{i,j\in I}w_{ij} e(\alpha(i-j)) A_{ij}$ equals
$$
 \frac1{2Wh}\sum_{t<h}\sum_x
       \left|\sum_{\substack{i\in I\\x<i\le x+2W}} e(\alpha i)f_{i+t}\right|^2
$$
where shifts start at zero. At each $t$ the inner sums over $O(X)$ possible $x$ add to $2W$ times $e(-\alpha t)S_I(\alpha)$ up to $O(Wh X^{o(1)})$ by moving the endpoints. Thus the expression is $\gg (W/X)(|S_I(\alpha)|-O(h X^{o(1)}))_+^2$ by Cauchy. By weighted Hölder it is at most $O((XW)^{1-1/m}\mathcal T_m^{1/m})$, proving (135).

For the Ramanujan model $V_i=v(i/X)\sum_{d\le X^{.23}}\mu(d)c_d(i)/\varphi(d)$ and $f_i=v(i/X)\Theta(i)-V_i$, either of the following bounds would imply that **every fixed Dirichlet $L$-function** is zero-free in $\Re s>1-\delta$:
$$
\begin{array}{ll}
 \mathcal T_m\ll X^{1.600-.0065m},\quad 2\le m\le92\ \text{even}:
               &\delta=.00325+.07025/m;\\
 \mathcal T_{92}(\mathcal A_*)\ll X^{1.001}:
               &\delta=.7395/184>.004019.
\end{array}
$$
The second uses C135's half-loss estimate before (135). For fixed modulus $q$ take $I\subset[3X,4X]$, where $v=1$, and use additive orthogonality modulo $q$. In any given class the mean of $c_d$ over the progression vanishes unless $d\mid q$, by summing the primitive additive characters. Incomplete periods in the whole model cost $O_q(\sum_{d\le X^{.23}}d)=O_q(X^{.46})$ since $|c_d|\le\varphi(d)$. The remaining mean is
$$
 \sum_{d\mid q}\frac{\mu(d)c_d(i)}{\varphi(d)}
       =\frac q{\varphi(q)}1_{(i,q)=1}
$$
by multiplication over primes. Consequently (135) gives the prime number theorem on $I$ in each reduced class with error $O_q(X^{1-\delta})$. Cover $(1,x]$ by geometrically decreasing intervals $(3z/4,z]$ using $X=z/4$ until bounded, and add prime powers at cost $O(x^{1/2}\log^2 x)$. For every character modulo $q$, $\sum_{n\le x}\chi(n)\Lambda(n)=1_{\chi\ {\rm principal}}x+O_q(x^{1-\delta})$. Partial summation in the Euler product logarithmic derivative continues $-L'/L$ minus its possible pole at one holomorphically to the stated half-plane, proving the implication. No such strip is asserted here.

### Remove the fixed rational modes without estimating their prime counts

Take $U=\operatorname{lcm}(1,\ldots,\lfloor\sqrt{\log X}\rfloor)=X^{o(1)}$, $M=\lceil X^{.51}\rceil$, and nonnegative smooth $\eta$ compactly supported in $(-1,1)$ with positive integral. With the original physical $B_i=v(i/X)\Theta(i)$, first subtract the displayed Ramanujan model $V$ to form $F=B-V$. Define
$$
  V'_i=\frac{\sum_{s\in\mathbb Z}\eta(s/M)F_{i+sU}}{\sum_s \eta(s/M)},
       \qquad f'_i=F_i-V'_i.
$$
This empirical model need not have [C123 (109a)](pass-123.md)'s divisor representation. Instead $\|RV'\|\ll_A X^{-A}$ for every fixed $A$: its multiplier is $O_j((1+M\|U\xi\|)^{-j})$ for each $j$ by summation by parts. Where [C120](pass-120.md)'s $\phi\ne0$, $\|U\xi\|\ge1/(2H)$, since the nearest fraction of denominator $U$ reduces to one of the omitted centers. Use $\|\phi_0-\phi\|_\infty\ll_A X^{-A}$ and [C110 (83c)](pass-110.md). The support still has length $O(X)$ and $\|f'\|_\infty\le X^{o(1)}$. Keep $\|RV\|^2\ll X^{.988+o(1)}$ as in C134. Thus **all** C135 sufficient estimates at their original strict prices, including (133) with the unchanged $\mathcal A_*$, suffice with $f'$ by the same proof.

Now (135)'s required twisted sums on every $|\alpha-a/q|\le X^{-.55}$ with $q\mid U$ already cost at most
$$
            O((MU+X\cdot MU X^{-.55})X^{o(1)})=X^{.96+o(1)}
$$
by shifting endpoints and comparing phases, even with arbitrary $X^{o(1)}$-sized data in place of $F$. This beats $X^{1-\delta}$ even at $m=2$ above. It neither estimates the other frequencies nor pays the products of shifts in the moment. In particular the signed median remains open.

The preliminary subtraction matters. If we instead used $F=B$, take a prime $\sqrt{\log X}<q\le2\sqrt{\log X}$ and $I=[3X,4X]$. Summing $\sum_{i\in I}B_i e(ai/q)$ over $1\le a<q$ gives $-\sum_{i\in I}B_i$ since no prime there is divisible by $q$. So one twist has size $\gg X/q$ by the prime number theorem. The smoothing multiplier there is negligible since $q\nmid U$; moving endpoints costs only $O(MU\log X)$. Thus the empirical subtraction **alone** would violate (135) at the proposed prices. For $F=B-V$ the same sum over nonzero twists is $q\sum_{i\in I,\ q\mid i}F_i-\sum_{i\in I}F_i=o(X)$ by the ordinary prime number theorem and the progression calculation above (the per-class period error $O(\sum_{d\le X^{.23}}d)$ is uniform here). This removes the forced main term, **not** a proof of power cancellation on the omitted twists.

## C2. A sharp nonnegative comparison for the exact signed polar price

Use [C135 (134)](pass-135.md) as stated, including the **unconditioned** expectation of its signed polar form on $D=5\lceil X^{.250045}L\rceil$ independent draws. There is a nonnegative comparison on compatible tuples at the **same price**, but at a larger tuple size. We give a matching lower bound for positive tests of this kind. Neither the comparison nor its lower bound estimates the actual prime sum.

The base [C120](pass-120.md) bill is unchanged: $\lambda=X^{-.00002}$, $g=v_2\Theta$ also under the projection at $T=X^{2.5\cdot10^{-12}}$, one [C115](pass-115.md) member certified also for $x'$, the original uniform composite training, [C113](pass-113.md)'s prices, [C114](pass-114.md)'s $D_0=X^{.2502}$ and the full matched debit. Only in the auxiliary fourth role make exactly C135's one-position deletions. Use its $q,B,r,s_i,p$ on each start and its conflict graph **without** the self loops. Write $d_i$ for the degrees and $\Delta=\max(1,\max_i d_i)\le X^{.00003+o(1)}$.

### Thin before testing and retain only isolated vertices

Mark vertices independently with probability $\alpha=X^{-.00007}L^2$. Write $Z$ for the number marked. Retain a vertex if marked with no marked neighbor. For its retention indicator $I_i$ put
$$
 \pi_i=\alpha(1-\alpha)^{d_i},\qquad
 \widehat p=\frac1q\sum_i s_i I_i/\pi_i,\qquad F(u)=(r-u)_+^4.
$$
Take the reading to be zero without inspecting any flags if $Z>2q\alpha$. Otherwise at most $2q\alpha=X^{.50009+o(1)}$ flags are used, all compatible. The marking probabilities and retention rules use no prime flags once the graph and candidate positions are fixed. With no conditioning in either expectation,
$$
 \boxed{\displaystyle
 \sum_n(Bq)^4\mathbb E[1_{\mathcal G}P^\#]\ll X^{1.0001}N^2
 \quad\Longleftrightarrow\quad
 \sum_n(Bq)^4\mathbb E[1_{\{Z\le2q\alpha\}} F(\widehat p)]\ll X^{1.0001}N^2 .}       \tag{136}
$$
In particular the right side uses neither the row's total number of hits nor any strict relative margin.

To prove this first allow arbitrary $0\le s_i\le1$ with $p\le r$. Write $Y_i=I_i/\pi_i-1$. For $u$ distinct indices with multiplicities summing to four,
$$
 \mathbb E\prod_i |Y_i|^{m_i}\ll \alpha^{u-4}.
$$
Indeed $\pi_i\asymp\alpha$ and each joint retention probability is at most the corresponding joint marking probability. Moreover the signed expectation vanishes if a vertex of multiplicity one is at distance greater than two from all the others, since the determining marks are then disjoint.

In the graph joining distinct labels at distance at most two, each connected component of a surviving term thus uses at least two slots including repeats. There are $a=1$ or $2$ components. Root each, then expose a spanning forest; the number of patterns is absolutely bounded. In the weighted sum, a root costs at most $qp$ since $s_i^{m_i}\le s_i$; each further label costs at most $2\Delta^2$. Hence
$$
 q^4\mathbb E|\widehat p-p|^4
 \ll\sum_{a=1}^2\sum_{u=a}^4(qp)^a(2\Delta^2)^{u-a}\alpha^{u-4}
 \ll qp\,\alpha^{-3}+(qp)^2\alpha^{-2}
$$
since $\alpha\Delta^2=o(1)$. Convexity gives $\mathbb E F(\widehat p)\ge F(p)$ on all rows. For $p>r$ decrease all weights by the factor $r/p$ **only for the upper estimate**: the reading increases and the reduced mean is $r$. Thus by the fourth-power triangle bound, for all $p$,
$$
 F(p)-r^4 e^{-c q\alpha}
 \le\mathbb E[1_{\{Z\le2q\alpha\}}F(\widehat p)]
 \ll F(p)+r^2/(q\alpha)^2.
$$
Here $qr\alpha\to\infty$ uniformly and the exponential tail follows by the moment of $2^Z$. The upper additive cost after summing is $\ll X B^4 N^2r^2\alpha^{-2}\ll X^{1.0001}N^2/L^2$. The lower tail is negligible. This proves (136) by C135's signed comparison, not by taking absolute values in its polar form.

### The price of nonnegativity is necessary on binary assignments

Freeze the graph, positions and $a_i=(\log Q_i)/B\in[1/2,1]$. Set $s_i=a_i x_i$ on binary flags and $\epsilon=X^{.0001}N^2/(Bq)^4$. Suppose a sum $H$ of **nonnegative** functions, each depending on at most $m$ flags, satisfies
$$
 c F(p)-C\epsilon\le H(x)\le C F(p)+C\epsilon
$$
for all assignments, with fixed $0<c<C$. We allow arbitrary overlaps and compatibility rules. Then
$$
                  m\gg_{c,C} r\,\epsilon^{-1/2}=X^{.50009+o(1)} .
$$
This includes nonnegative randomized readings of bounded query depth, by decomposing them into leaf events. It concerns universal comparisons, **not** the running time of testing actual primality or the possibility of an arithmetic estimate.

Take independent Bernoulli flags of parameter $z$, and $\mu=q^{-1}\sum a_i$. As in [C132](pass-132.md), $A(z)=\mathbb E H$ is bounded on both sides in the same form with $F(\mu z)$ in place of $F(p)$: use Jensen and the centered fourth bound $O(r^2/q^2+r/q^3)=o(\epsilon)$ for $z\le r/\mu$, then monotonicity of $F$ for larger $z$. Pad smaller supports to size $m$ (or take $m=q$ if larger). For $z(t)=e^t/(1+e^t)$ we have
$$
     A(z(t))(1+e^t)^m=\sum_{j=0}^m b_j e^{jt},\qquad b_j\ge0.
$$
Put $z(t_0)=r/\mu$ and $h=K\epsilon^{1/4}/r=o(1)$ for a large fixed $K$. Writing $A_j=A(z(t_0-jh))$, Cauchy at the midpoint gives
$$
                A_1^2\le A_0 A_2 \exp(O(mrh^2))
$$
since the second derivative of $\log(1+e^t)$ on this interval is $O(r)$. But $A_0\ll\epsilon$, $A_2\ll K^4\epsilon$ and $A_1\gg K^4\epsilon$ for $K$ sufficiently large, by $z'(t)\asymp r$ there. Thus $mrh^2\gg1$, as claimed. Consequently a positive reading with C135's original number of flags cannot give such a two-sided universal comparison.

**Mutual checks.** C2 checked the Fejer weights, interval twists, progression means, continuation, empirical multiplier and omitted-prime obstruction. C1 checked the retention forest, sparse fourth price, tail, monotonicity and log-convexity obstruction. Both checks are internal.
