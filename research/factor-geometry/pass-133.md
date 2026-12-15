# C133: A linear kernel budget and a positive all-composite test

**55/100 (+0).** Near squares the total absolute cost is now at most linear up to subpower losses. The unchanged signed test can ignore short endpoint differences. For the long window, a positive test on short lists of composites would suffice without using unknown prime mass in its denominator. Neither target is met.

## C1. A linear absolute budget and the removal of short endpoint differences

Keep [C132](pass-132.md)'s $T=T_0$, $G=X^{-1.44}T^3$ and the **original** $C$ of [C120](pass-120.md). We sharpen the unrestricted shell bounds to
$$
 \boxed{\displaystyle
 \|C-G\|_{\rm HS}^2\ll X^{.260+o(1)},\qquad
 \sum_{X<i<5X}\Big(\sum_{X<j<5X}|C_{ij}|\Big)^2\ll X^{1+o(1)} .}            \tag{129}
$$
In particular the absolute entry sum is $\ll X^{1+o(1)}$, down from $X^{1.03525+o(1)}$. The **signed** target is $X^{.9935}$; this is not that estimate. We also pay a new part of the actual median below.

### Recover a full denominator factor by averaging complete numerators

For [C132 (127a)](pass-132.md)'s dyadic bump operator $P_U$ we prove
$$
                   \|T P_U\|_{\rm HS}^2\ll H h^3 X^{o(1)} .               \tag{129a}
$$
Sum the nonnegative weights there first over roots: $W_l(x)=\sum_s w_{s,l}(x)$. Thus $\sup_x\sum_l W_l(x)\ll h X^{o(1)}$, $\sum_{x,l} W_l(x)\ll H^2h$ and $\sup_{l,x}W_l(x)\ll1$ by spacing of the squares and the summable tail of $\Phi$. If $j(l)$ is the block containing $l$, the row transform, up to a common phase and choice of conjugation, is
$$
      F_x(\xi)=\sum_l W_l(x)e(-d_l\xi) K_{j(l)}(\xi).
$$
The omitted common phase has modulus one. At $\xi=a/q+\beta$ with $(a,q)=1$ and $|\beta|\le1/(Hq)$ write
$$
 K_j(\xi)=\sum_{-q/2<r\le q/2} g_{a,q}(r) H_{j,r}(\beta),\qquad
 H_{j,r}(\beta)=\sum_{k\in K_j} e(\beta d_k+rk/q),\qquad
 |g_{a,q}(r)|\le\sqrt{2/q}.
$$
This is the complete rational expansion of [C095](pass-095.md). The point is that $g_{a,q}(r)$ is common to **every block**. Apply Cauchy in $r$ with reciprocal weights $(1+|r|)^{-1}$, then bound $|g_{a,q}(r)|^2$ and only now extend the numerator sum to all $a\bmod q$. Orthogonality gives
$$
 \sum_a^* |F_x(a/q+\beta)|^2
 \ll L\sum_r(1+|r|)
    \sum_{\substack{l,l'\\d_l\equiv d_{l'}\ (q)}}
      W_l(x) W_{l'}(x)
      |H_{j(l),r}(\beta)H_{j(l'),r}(\beta)|.
$$
Here the factor $q$ from orthogonality canceled $1/q$; no independence of the rational phases was used.

For every $j$,
$$
 \sum_r(1+|r|)\int_{|\beta|\le1/(Hq)} |H_{j,r}(\beta)|^2 d\beta
                 \ll hL/H .
$$
For bounded $|r|$ use the spacing integral in C132. Outside a sufficiently large fixed range the phase differences stay $\gg |r|/q$ from integers, giving $O(q/|r|)$ pointwise by first differences. Their combined cost is $\ll qL/H$ and $q\ll h$. By Cauchy this also controls the mixed products above.

Sum over $q$ in the group. For $l\ne l'$ there are only $X^{o(1)}$ divisors of $d_l-d_{l'}\ne0$, while $l=l'$ costs $O(U)$ choices of $q$. Thus (129a) follows by bounding the left side by
$$
 \ll X^{o(1)}\frac hH
    \sum_x\left[\Big(\sum_l W_l(x)\Big)^2+U\sum_l W_l(x)^2\right]
 \ll X^{o(1)} Hh^3 ,
$$
using $U\ll h$. As in C132, the norm of $T$ and the normalization of $G$ now give the first estimate of (129), since $1.22-.96=.26$.

For the second, we can use bandwidth $X^{.74+\epsilon}$ for **each** fixed $0<\epsilon<.00025$ up to negligible error. Indeed truncate the same multiplier at $\lfloor X^{.74+\epsilon/2}\rfloor$; [C120](pass-120.md)'s Fourier tail bound still saves arbitrarily many powers, so even the sum of all shell-entry errors is negligible. For the resulting difference from $G$, Cauchy on each row and (129)'s first estimate now cost $X^{.74+\epsilon+.26+o(1)}$ in squared row sums. The nonnegative $G$ has row sums $\ll X^{o(1)}$ by [C110](pass-110.md). Since $\epsilon$ was arbitrary, this proves (129).

### Consequence on the canonical draw

Run [C130 (123)](pass-130.md) **unchanged**, including $r_m$, $\mu(a)$, both filters, the nonzero slope and the original count. Let $Y_{\rm far}$ retain the scores only on rows with
$$
       r_m=1,\qquad X^{.7268}<|m-ab|\le X^{.74+\epsilon}
$$
for any fixed $0<\epsilon<.00025$. Then
$$
                  \mathbb E\, d^2|Y_{\rm par}-Y_{\rm far}|
                          \ll_\epsilon X^{.9934+o(1)}.
$$
Indeed the upper tail was paid by the shorter truncation. Multiple-choice rows cost $\ll X^{.9471+o(1)}$ by (129) and C132's last argument using the **original** bandwidth for the collision probability. For the lower tail, the shell entries of $C-G$ have absolute sum on these short differences $\ll X^{(1+.7268+.26)/2+o(1)}$ by Cauchy. For $G$ itself use the final offset in the last of the three positive edges, as in [C128](pass-128.md). With all earlier labels, the last root and the first offset of the last edge fixed, only $O(1+X^{.7268}/H)$ final offsets can end within $X^{.7268}$ of the start by spacing. This replaces $h$ choices in the absolute row estimate, costing $\ll X^{.9868+o(1)}$ on the shell after normalization. Divisor multiplicities, the two uniform residues and the final choice with its exact multiplier now give the claim.

By Markov and C130 concentration, (123) is equivalent with $Y_{\rm far}$ at the same median scale, for some fixed constant on all large shells. The omissions are made **after** drawing and all original records count. Equivalently one is still seeking cancellation between the two signs of the remaining weighted entries. Even the improved absolute budget only gives $\mathbb E\,d^2|Y_{\rm par}|\ll X^{1+o(1)}$. It does not give the signed lower or a result at the square itself.

## C2. A positive short-list test with no rowwise prime denominator

Return to the **base** [C120](pass-120.md) bill, unchanged at every start. Use one [C115](pass-115.md) member certified also for $x'$, keeping $v_2\Theta$ under the projection, the uniform composite training, [C113](pass-113.md)'s prices, [C114](pass-114.md)'s truncation and the full matched debit. Here is a **sufficient** positive test, not asserted equivalent at the boundary of the price. It examines ordered lists of $X^{.00002+o(1)}$ quadratic composites, not products of any unknown signs.

On each start take all $q_n$ candidates of role four. Use $L=\log X$, $\lambda=X^{-.00002}$ and write
$$
       T_n=\sum_{k}\log Q_k,\qquad
       h_n=T_n^{-1}\sum_k g(Q_k),\qquad
       \tau_n=\frac{\lambda q_n}{T_n},\qquad
       m_n=\lceil L^3/\tau_n\rceil .
$$
All sums in this section use that role. In particular $T_n\asymp L q_n$. The test uses $T_n$ and $q_n$ but **not** $h_n$ in its weights or choice of starts.

Let $\mathcal D_n$ consist of the ordered $m_n$-tuples of these candidates on which all the following hold:

1. Each $Q_k$ is composite and has no integer divisor in $(n+2M,n+2.1M]$.
2. Any two offsets have distance $>M X^{-.00005}$, and no two products $P_kQ_k$ share a prime $>X^{.00005}$.
3. Every sublist of size at most four passes the two thick quadratic tests and pure linear test of [C109 (82)](pass-109.md), allowing zero coefficients but excluding the all-zero vector of the relevant type.

Define
$$
 \boxed{\displaystyle
  \mathcal D=\sum_{X<n\le 2X}
       \frac{\displaystyle\sum_{\mathcal D_n}\prod_{i=1}^{m_n}\log Q_{k_i}}
            {(T_n-\lambda q_n)^{m_n}} .
 \quad
 [\,h_n\ge(1+2/L^2)\tau_n\ \forall n\,]\ \Longrightarrow\
 \mathcal D=o(1)\ \Longrightarrow\ \mathcal W'_{\rm s}\ll X^{1.0001}N^2 .}    \tag{130}
$$
The first hypothesis is a stronger benchmark, **not** a change of fee. The positive sum remains open. No common-prime restriction inside the actual C120 bill is relaxed; the tuple conditions apply only to this auxiliary test.

### Charge the geometric losses conditional on every draw being composite

Sample independently with replacement, each draw having law $(\log Q_k)/T_n$. The probability of no hit in the $m_n$ draws is exactly $(1-h_n)^{m_n}$. The contribution to $\mathcal D$ is at most $((1-h_n)/(1-\tau_n))^{m_n}$. Under the first hypothesis this is $\le e^{-2L}$, proving the first implication.

Conversely, on **any** start with $h_n\le\tau_n$, condition on no hit. The draws remain independent with each atom $\ll1/q_n\ll L^3/N$ because $1-h_n\ge1-\tau_n$. We show the remaining conditions then hold with probability $1-o(1)$ uniformly.

* The integer-divisor rule and any C109 test at fixed other offsets with the inserted coefficient nonzero exclude $\ll X^{.24995+o(1)}$ positions by C115. The estimate is just an integer count in this role; it does not require the other fixed offsets to belong to different roles. For a failed test choose a participating coordinate and condition on the others. The union bound is $\ll m_n^4 X^{.24995-.50016+o(1)}=o(1)$.
* By the spacing $>b$ of this member and $M/b=N$, a fixed offset excludes $O(1+N X^{-.00005})$ nearby positions. For shared prime factors the divisor rule already prevents a linear prime dividing any selected quadratic output; distinct offsets have distinct linear primes. Each fixed $Q$ has boundedly many primes $p>X^{.00005}$. For each, C115's sparse divisor count gives at most $X^{o(1)}(1+N/p)$ positions with $p\mid Q_k$. Thus the two pair exclusions cost in all $\ll m_n^2 X^{-.00005+o(1)}=o(1)$.

The row therefore contributes at least $(1-o(1))((1-h_n)/(1-\tau_n))^{m_n}\ge1-o(1)$ to $\mathcal D$. This **relative** comparison is needed: an unconditional $o(1)$ probability error would not be affordable after multiplication by $(1-\tau_n)^{-m_n}$. Consequently $\mathcal D=o(1)$ would force every role total $T_n(\tau_n-h_n)$ negative, sufficient by [C131](pass-131.md) for the desired upper. Even one missed start violates the new test. No estimate on most starts can replace it. The tiny relative gap in (130) matters: this does not contradict [C132](pass-132.md)'s degree obstruction for two-sided comparisons.

**Mutual checks.** C2 checked numerator orthogonality, dyadic collision and diagonal costs, truncation, and both endpoint tails. C1 checked the certified insertion counts within a role, both union bounds, the conditional no-hit comparison, and the strict margin. These are internal deductions.
