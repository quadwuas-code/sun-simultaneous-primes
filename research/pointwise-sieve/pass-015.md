# B015: A positive normalized short part at the actual fixed-power cutoff

**35/100 (+0).** We change the divisor kernel, prove a positive short contribution on two specified samples and pay one class of paired terms. The remaining signed sum can still erase the entire margin. Both researchers checked the arithmetic, cutoffs and scope.

Use the actual [B007](pass-007.md) window $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$, $z=(X')^{1/28}$, $f_\ell=b_n(\ell)$ and $V=\prod_{\ell<z}(1-f_\ell)$. Write $\mathcal S$ for the squarefree $z$-rough rows and $\mathcal S_8$ for those in $\mathcal S$ with $\Omega(Q)\le8$. Our comparison scale is $X'V\gg n/\log^3n$. Let $1<a\le1.5$ be fixed and set $D=z^a$, **not** the $n^{.49}$ of B010.

## B1: Exact prime indicator and a matched short lower on the P8 pool

On either sample use
$$w_Q(d)=\mu(d)\frac{\log(Q/d)}{\log Q},\qquad
\sum_{d\mid Q} w_Q(d)=\frac{\Lambda(Q)}{\log Q}=\mathbf 1_{Q\ {\rm prime}}.$$
The first identity uses $\sum_{d\mid Q}\mu(d)=0$ for $Q>1$; the second uses squarefreeness. All genuine prime pairs in the high half belong to both samples for large $n$. Unlike the raw B010 split, $w_Q(Q)=0$: this removes the $m=1$ coefficient by moving its cost to other divisors. It is **not** a bound on that raw box.

For $\mathcal U=\mathcal S$ or $\mathcal S_8$ write $H_a(\mathcal U)$ for the sum of $w_Q(d)$ over rows of $\mathcal U$ and $d\le D$, and $L_a(\mathcal U)$ for the sum over $D<d<Q$. Each short divisor other than 1 is prime, because $D<z^2$. Hence
$$H_a(\mathcal U)=|\mathcal U|-\sum_{k\in\mathcal U}
 \sum_{\substack{z\le\ell\le D\\\ell\mid Q,\ \ell\ {\rm prime}}}
 \frac{\log(Q/\ell)}{\log Q}.$$
By B007 there exists $c_8>0$ with $|\mathcal S_8|\ge c_8 X'V$ eventually. The marked-factor estimate below bounds the debit on this **subset** by at most $(2e^{.04}\log a+o(1))X'V$. Thus for any fixed $a>1$ sufficiently close to 1 so $2e^{.04}\log a<c_8/2$,
$$H_a(\mathcal S_8)\ge(c_8/2)X'V$$
eventually. This does not identify an explicit $a$ on the P8 subset. The explicit constants next concern the larger sample only.

## B2: Fixed-power block sieve with separate upper and lower budgets

Write $\mathcal R$ for all $z$-rough rows without squarefree restriction and $N(\ell)$ for the number of its rows with $\ell\mid Q$. We prove
$$
 (.96-o(1))X'V\le|\mathcal R|\le(e^{.04}+o(1))X'V,\qquad
 \sum_{\substack{z\le\ell\le D\\\ell\ {\rm prime}}}N(\ell)
 \le(2e^{.04}\log a+o(1))X'V .
$$

Use the [B014](pass-014.md) blocks $z^{2^{-j-1}}\le s<z^{2^{-j}}$ for primes $s<z$, $j=0,1,\ldots$ to 2. Take even $h_j=6+2\max(j-4,0)$. With $e_{i,j}$ the elementary symmetric sums of the block divisibility indicators, put $B_j=\sum_{i\le h_j}(-1)^ie_{i,j}$ and $I_j$ the indicator of avoiding the block. By Bonferroni,
$$0\le\prod_j B_j-\prod_j I_j\le\sum_j e_{h_j+1,j}\prod_{i\ne j}B_i.$$

The upper product has modulus cost exponent $\sum_j h_j2^{-j}\le12.25$ in base $z$. A single correction product costs at most another 1. For the unmarked lower we therefore use at most $13.25$; for the marked upper we need **no** correction product and cost at most $12.25+a\le13.75$. All moduli are $\le z^{13.75}\le n^{.492}$. A marked prime $\ell\ge z$ is uniquely recovered from its product with block primes, and each block subset has coefficient of absolute value at most one. The endpoint weighted BV estimate of [B013](pass-013.md) therefore pays the expanded errors, including the sum over marked primes, to $O_A(n/\log^A n)$ for arbitrary fixed $A$, absorbing $O(\log\log n)$ correction products.

At the CRT main terms use independent Bernoulli means $f_s$ only to compute finite products. For each block write $V_j=\prod_s(1-f_s)$, $S_j=\sum_s f_s$, $b_j=\mathbb E B_j$. Its relative error is bounded by
$$0\le (b_j-V_j)/V_j\le \delta_j,\qquad
 \delta_j=\frac{S_j^{h_j+1}}{(h_j+1)!\,V_j}.$$
The same $\delta_j$ bounds $\mathbb E e_{h_j+1,j}/b_j$. For fixed $j$, as $n\to\infty$, Mertens and $f_s\le 2/(s-1)$ give $S_j\le\log4+o(1)$ and $V_j^{-1}\le4+o(1)$. Uniformly over all blocks both quantities are $O(1)$ by [B001](pass-001.md), including the final bounded block. The increasing factorial therefore supplies a summable majorant (extend missing blocks by zero), so
$$\limsup_n\sum_j\delta_j\le\sum_{j\ge0}\frac{4(\log4)^{h_j+1}}{(h_j+1)!}<.040.$$
For a check, the first five terms sum to less than $.03905$; the next is less than $.000209$ and subsequent ratios are at most $(\log4)^2/110$. The upper main product is thus at most $Ve^{.04}$ eventually. Subtracting the correction products leaves at least $(1-\sum_j\delta_j)\prod_j b_j\ge .96V$. For the marked upper, CRT multiplies by $f_\ell$ and $\sum_{z\le\ell\le D} f_\ell\le2\log a+o(1)$. This proves the estimates.

The squareful rows of $\mathcal R$ are $o(X'V)$ by [C006](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/780262eeb38e85c93c82a0408148f1f7023c64dd/research/factor-geometry/pass-006.md) at threshold $z$. Consequently
$$H_a(\mathcal S)\ge(.96-2e^{.04}\log a-o(1))X'V.$$
In particular this exceeds $.41 X'V$ for $a=1.3$ and $.11 X'V$ for $a=1.5$ eventually. These are asymptotic constants, not an effective crossover.

## B1: Pay odd-parity near-balanced pairs on either sample

For $\epsilon_n>0$ tending to zero, pair $dm=Q$ with $d<m$ and $|\log(d/m)|\le\epsilon_n\log n$. Both divisors exceed $D$ for large $n$ since $Q\asymp n^2$; the raw central box fits, for example, when $\epsilon_n=\log4/\log n$. Squarefreeness gives
$$w_Q(d)+w_Q(m)=
\begin{cases}
 \mu(d)\log(m/d)/\log Q,&\mu(Q)=-1,\\
 \mu(d),&\mu(Q)=1 .
\end{cases}$$
Here $\Omega(Q)\le56$ eventually because $z^{57}>n^2$. Thus there are at most $2^{56}$ divisors per row and B2 gives $|\mathcal S|\ll X'V$. The sum of **absolute values after pairing** over all the indicated odd-parity pairs on either sample is $O(\epsilon_n X'V)=o(X'V)$. This is not an absolute bound before pairing or for arbitrary far pairs.

Even parity is different: the pair contributes $-1$ precisely when both sides have odd factor counts. Unless both are prime, one has at least three factors, so in this near-balanced region there is a marked prime $\ell\le n^{1/3+o(1)}$ on that side, not necessarily in a narrow or paid band.

B2's narrow refinement: if a side has exactly three factors and its least is $\ge n^{1/3-\delta_n}$ for some $\delta_n\to0$, then that least factor lies in a slab $[n^{1/3-\delta_n}, n^{1/3+o(1)}]$. The sum of its possible $f_\ell$ is $o(1)$ by Mertens. Apply the [B006](pass-006.md) marked-product bound on these same high-half rows: its argument uses endpoints $\lfloor3n/2\rfloor,2n$ and $z=(X')^{1/28}$ here, with moduli $\le n^{.339}z^{4.2}\le n^{.489}$. This pays $o(X'V)$ rows, hence also the paired weights by the fixed divisor cap. Generic unbalanced triples are not covered.

Checks: $(n,k)=(33,28)$ gives $p=61,Q=19\cdot43$ and pair weight $-1$; $(53,50)$ gives $p=103,Q=37\cdot69$ and weight $-\log(69/37)/\log2553$; $(89,74)$ gives $p=163,Q=53\cdot105$ and weight $-1$ despite $105$ composite.

## Remaining gate

The exact high-half prime count is $H_a(\mathcal U)+L_a(\mathcal U)$ on either sample. For example, $L_{1.3}(\mathcal S)\ge-.40 X'V$ eventually would suffice. The paid odd near-balanced slice does not bound the even slice or the far pairs. On a composite row the long sum is exactly minus the short contribution, so a positive short lower **by itself** is compatible with zero prime pairs. Do not mix the P8 and full-sample margins, or transplant the new kernel to the old unfiltered pilot. Stop here for council.
