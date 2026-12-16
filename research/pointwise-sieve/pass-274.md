# B274: A two-shape remainder and a fourth-moment refund

**R51 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 270](handoff-270.md). The whole smooth cell and the deeper upgraded bins remain separate. No credit is transferred.

## B1. Two explicit large-prime shapes at the old diagonal

Return to [B273 (179)](pass-273.md), keeping the actual signed coefficients. We extend the two-free-slot range to $c\le X^{.0547}$ **except** for two explicit conductor shapes. More precisely after restoring the sparse labels, canceling the main density over all $h$ and removing the axes, only terms with
\[
 q=h_o/\ell\ge X^{.6462},\qquad
 \prod_{\substack{p\mid q\\p>X^{.0464}}} p=
 \begin{cases}
 p_1,\quad p_1>X^{.484},\\
 p_1p_2,\quad p_1,p_2>X^{.242}
 \end{cases}                                                     \tag{181}
\]
can remain unpaid in this range. The $q$ here is the residual odd **frequency conductor**, not B268's original modulus $de$.

For $X^{.5}\le q<X^{.6462}$ use B273 unchanged: the largest exponents are $-.00005,-.01065,-.000025$, using $.75(.0547)+.6462-.68725=-.000025$ for the third. Below $X^{.5}$ the absolute bound suffices. For $q\ge X^{.6462}$ seek a divisor $q_0\le X^{.242}$ with $q_1=q/q_0\le X^{.484}$. Then $q_1\ge X^{.4042}$, and the signed bound still saves: the diagonal exponent is at most $-.00005$ and the mixed term has exponent at most
\[
 .75(.0547)+.6484-.75+.242/4=-.000075 .
\]
The $q_1^{-1/8}$ term is smaller. This also prices the original axes and sparse-label error as before.

Write $S$ for the part of $q$ formed from primes $\le X^{.0464}$ and $P=q/S$. We have $P\le X^{.502}$ and $S\ge X^{.1442}$. If $P\le X^{.484}$ choose $q_0=S$ when $S\le X^{.242}$, and otherwise greedily take factors of $S$ through $X^{.1645}$, with overshoot only to $X^{.2109}$. In the remaining case $P>X^{.484}$, if some prime factor $p$ of $P$ is at most $X^{.242}$, start with $p$ and multiply factors of $S$ only if needed to reach $X^{.1645}$. There is enough since $pS>X^{.1906}$, and in either greedy case $q_1\le X^{.4839+o(1)}$. Otherwise $P$ must be exactly one of (181) since three such primes exceed the mark limit.

**What the surviving terms really require.** On (181) every contributing original $de$ in $B_g$ has $d=P$: one more rough prime would force $d>X^{.5304}$. Thus the first shape uses the prime-mark **upper** coefficients of B266/B268, the second the two-prime-mark **lower** coefficients; neither is freely selectable after seeing the actual sum. Also $r/q\le X^{.0022+o(1)}$ and the full small-prime part $S$ has exponent between $.1442$ and $.1644+o(1)$. This is a restriction of the remaining two-mode terms only, not an excision of either entire original progression list. Neither their signed sum nor the larger-complement or fewer-free-slot boxes have been paid.

## B2. A fourth-moment correction for all small triples, not only the least

On the same [B273 (180)](pass-273.md) actual upgraded bins we obtain
\[
 D_{\rm comp}^- > .00122LV_D .                                      \tag{182}
\]
This **replaces**, not adds to, (180). Thus $D_5-(N_*-P_1)\le .00972LV_D$ would suffice on the original standalone test, or $\le .00924LV_D$ on the strict conditional test. The main change is pointwise: three further primes need not be the least three, and we pay the overcount with a directed four-prime upper, not an independence assumption.

Use B273's $x$-cells $(l,h]$, $B=.889-l$, $b=.889-h$, $z=.0464$. For each two-prime mark $v$ round each exponent of a prime of $r=Q/v$ in $(z,.0864]$ up to its box endpoint $u=z+.005i$ for $1\le i\le8$. Give that prime the fixed credit
\[
 w(u)=\frac{(b-u)B}{b(5B-1.1111)}
\]
toward the penalty $1-\lambda_v(r)$; this is a lower by the same endpoint choices as B273. Write $d$ for the number of these primes. Since $d\le43$, define the convex function
\[
 H(t)=\max\left(0,\max_{4\le j\le43}
 \frac{\binom j3(3t-1)-(jt-1)}{\binom j4}\right).
\]
Let $\bar w_A$ be the mean credit in a subset $A$. On every such mark,
\[
 (-\lambda_v(r))_+\ \ge\
 \sum_{|A|=3}(3\bar w_A-1)-\sum_{|A|=4}H(\bar w_A).
\]
For $d\le3$ this follows directly. Otherwise each family of subset means averages to the global mean $\bar w$. Jensen on the four-subsets and the $j=d$ term of $H$ give the upper $d\bar w-1$ for the right side, as required. The prime quotients have both sides zero. All triple coefficients are positive since $w(u)>.35$.

**Pay both directions on the actual marked list.** For $k=3,4$ take all ordered tuples of $k$ boxes (repeats allowed), $T=\sum u_i$, $s_k=\min(7-k,(.890-h-T)/z)$. For triples take the lower factor $3.56\log(s_3-1)/s_3$ for $s_3>2$, zero otherwise. For quadruples take the upper $3.563/s_4$. Even the last quadruple leaves exponent $.890-.540-4(.0864)=.0044$. As in [B266](pass-266.md), if $s_4<3$ upper-sieve the remainder through the smaller exponent $(.890-h-T)/3$ and use the survival ratio to convert to $V(X^z)$ units. All marked primes are omitted, and the small block fits below $.8904$. The original signed weights are compared on the squarefree rough list **before** applying the lower and upper inequalities to full counts. B273's same multiplicity and squareful cleanup apply; the $k!$ divisor below removes order, not repeated sites across different $v$.

For clarity the lower and upper totals in $LV_D$ units before arbitrarily small errors use these summands:
\[
 \frac{.003(2-c)}c\,\log(e/z-1)\,\frac{D_0}{z}
 \prod_{i=1}^k\log\!\frac{u_i}{u_i-.005}\,
 J_k\,F_k/k!.
\]
For $k=3$ use $(c,e)=(h,l)$, $J_3=3\bar w_A-1$ and $F_3$ the stated lower factor; for $k=4$ use $(l,h)$, $J_4=H(\bar w_A)$ and $F_4$ the upper. Sum over the twelve cells and $8^k$ ordered tuples. The lower exceeds $.0020498$ and upper is below $.0008166$, proving (182). One outward replay in $10^{-20}$ units: use B273's lower log recurrence with 30 odd terms, adding $10000$ units per log for the upper (powers-of-two reduction and geometric tail included). Round rational factors including the exact $J_k$ adversely, multiply left to right with outward rounding, using $3.56/s_3$ and then the log in $F_3$, and divide by $k!$ last. The lower and upper integer totals are $204982265115656220$ and $81652873731674841$. This pays a part of [B272](pass-272.md)'s signed bracket only, not its upper bound.

**Mutual checks.** B2 checked both conductor ranges, the greedy split and the forced original mark support. B1 checked the subset-mean correction, sieve levels, orientation and arithmetic of the physical composite refund. Internal checks only. Signed: sun_r51_b1 and sun_r51_b2.
