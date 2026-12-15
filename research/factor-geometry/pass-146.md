# C146: A surviving multiplicative twist and a two-list divisor test

**55/100 (+0).** The packet test would require a uniform power saving on prime sums with a rapidly varying logarithmic phase. On the long window two small-divisor lists suffice at the exact price, but shortening both loses information on a positive proportion of ordinary rows. Neither target estimate has been proved.

## C1. A multiplicative phase that survives even adaptive trimming

Write $\mathcal E_k$ as in [C145 (153)](pass-145.md), on the **whole signed input** with a single list per mask and packet. The required $\mathcal E_K(Y)\ll X^{1.5869}$ would imply the following uniform prime-sum estimate, as would even $\mathcal E_{22K}(Y)\ll X^{1.5869}$:
$$
 \boxed{\displaystyle
 \sup_{\substack{I\subset[3X,4X]\ {\rm interval}\\
                   X^{.95}\le |t|\le X^{1.0195}}}
       \left|\sum_{m\in I}\Lambda(m)m^{it}\right|
             \ll X^{.9616+o(1)}.}                                      \tag{155}
$$
In particular (155) is **necessary for the signed variance test** by C145, not asserted necessary for [C130 (123)](pass-130.md). This is a high-frequency multiplicative obstruction, different from the fixed additive twists removed by [C137](pass-137.md). We have not proved (155) for primes.

### The packets see the phase but their chosen bands miss it

For any vector $Z$ bounded by $X^{o(1)}$ on the shell and $k=O(K)$, we claim
$$
 \left|\sum_{m\in I} Z_m m^{it}\right|
 \ll W^{1/2}(X/W)^{3/4}\mathcal E_k(Z)^{1/4}
                           + X^{.9614+o(1)}.                            \tag{155a}
$$
Use $\sum_j\omega_j^2=1$ and normalized local DFT Parseval to pair $\omega_j Z$ with $\omega_j 1_I m^{-it}$. For the test vector at mode $\beta$ the phase in cycles is $-t\log x/(2\pi)-\beta x$. Its derivative sweeps an interval of length $O(|t|W/X^2)=O(1/h)$ on this mask intersected with $I$. Keep the bounded number of packets within $1/h$ of the derivative range before subtracting $\beta$, modulo one. Outside them the unnormalized sum is $O(h)$; the normalized total squared mass there is $O(h^2)$.

On **every** mode the unnormalized test sum is $O(X/\sqrt{|t|})$. Indeed the successive phase differences are monotone, moving at rate $\asymp |t|/X^2$ and covering $o(1)$ in total. Those within $\sqrt{|t|}/X$ of an integer cost $O(1+X/\sqrt{|t|})$ by counting. On either remaining side, and also for the outside-packet estimate, distance at least $\delta$ to the integers gives $O(1/\delta)$ by telescoping consecutive exponentials against $1/(e(\Delta)-1)$: its supremum and total variation on such an interval of differences $\Delta$ are $O(1/\delta)$. The smooth mask has bounded variation, and interval endpoints cost only a constant.

Since a fine band contains $O(W/H)$ modes, **any** $k$ selected bands per retained packet contain total squared test mass
$$
             \ll \frac{KW}{H}\frac{X^2}{W|t|}
               \ll X^{.6633}=O(WX^{-.0772})
$$
per mask. The outside-packet cost $O(h^2)$ is smaller. Pair these parts with the full input by Cauchy and sum over $O(X/W)$ masks, costing $X^{.9614+o(1)}$. On the complement pair each packet at cost $\ll\sqrt W F_{ja,k}(Z)^{1/2}$, using the minimizing list for $Z$. Hölder over $O(X/W)$ terms proves (155a).

Apply the common-complement comparison of C145 to $B=Y+G+E$ with at most $22K+O(1)$ bands. Under either stated hypothesis this yields $\mathcal E_{22K+O(1)}(B)\ll X^{1.5869}$, using [C143](pass-143.md) and [C144](pass-144.md) for the last two inputs. Now $.7405/2+3(.2595)/4+1.5869/4=.9616$. Since $v=1$ on the stated interval and higher prime powers cost $X^{1/2+o(1)}$, (155) follows.

### Arbitrary separated bilinear coefficients cannot work

Use two disjoint, narrow fixed-ratio intervals about $1.65\sqrt X$ and $2.1\sqrt X$, with every product in $[3.2X,3.8X]$. Take only primes $a,b$ there, so these are actual [C144](pass-144.md) balanced semiprime sites with coefficient $-w(ab)$. Multiply this coefficient by $a^{-it}b^{-it}$ at $t=X$, using zero elsewhere. The left side of (155a) on $[3X,4X]$ is $\gg X/\log X$ by the prime number theorem and unique factorization. Even a **real** rank-one multiplier works: expand into four products of real sines and cosines with scalar coefficients of modulus one and take one with at least a quarter of that correlation. Therefore for this real vector
$$
                      \mathcal E_{22K}(Z)\gg X^{1.7405-o(1)} .
$$
This rules out a uniform bound from size, factor separation and support alone. It is not a lower bound on $Y$, whose genuine coefficients cannot be replaced this way. As in [B145's matched model](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2dcefbcad150fba4c98fa232bfc06160e7ab802f/research/pointwise-sieve/pass-145.md), a limitation on an enlarged class is not an arithmetic failure.

## C2. Replace the parity correction by two short lists, and locate their necessary range

Keep the entire assignment of [handoff 145](handoff-145.md) at the original price. On a squarefree candidate $Q$ choose $1\le U\le\sqrt Q$ and weights $A(d),D(p)\in[0,1]$ such that
$$
 A(d)=1\ (d\le U),\quad A(d)=0\ (d>\sqrt Q),\qquad
 D(p)=1\ (p\le Q/U),\quad D(Q)=0
$$
where the last two prescriptions concern **prime** arguments only; take $U>1$ if $Q$ is prime. In sums only proper divisors $>1$ occur. Require each divisor split to be separated as in [C145 (154)](pass-145.md), orienting its smaller side first. Set
$$
 J(Q)=\left(1-\sum_{\substack{p\mid Q,\ p\ {\rm prime}\\{\rm separated}}}
              D(p)\frac{\log p}{\log Q}\right)
       \left(1+\sum_{\substack{d\mid Q\\{\rm separated}}}A(d)\mu(d)\right),
 \qquad s_i^*=\frac{\log Q_i}{B}1_{\{J(Q_i)>1/2\}} .
$$
The sharp choice $U=\sqrt Q$ and $D=1_{p\le\sqrt Q}$ uses **only the smaller side** of every split, without the parity or least-prime comparison on the complement. Smooth choices are also possible: take $U=\sqrt Q/2$, taper $A$ from one to zero on $[U,2U]$ and $D$ on $[2\sqrt Q,3\sqrt Q]$. Or $U=X^{.255}$ permits the longer prime list through $Q/U$ and a Möbius cutoff at $U$.

Without the separation restriction the product is exactly the prime bit. It is one on a prime. For a composite the logarithmic factor vanishes unless some prime divisor $p>Q/U$ occurs. Then $p>\sqrt Q$, and all divisors not containing $p$ are exactly the divisors of $Q/p<U$, so the Möbius factor vanishes. Squarefreeness is used for the logarithm. There is no independence assumption between the two factors.

Use $s^*$ throughout [C139 (142)](pass-139.md) at $\gamma=.125$ to define $H^*$, retaining both the positive pilot deficit and the signed center, original absence weights, independent slots and unconditioned compatibility. On one simultaneously certified member, with $S=\{X<n\le2X:R_n>c\}$ and $T=X^{1.0001}N^2$, we obtain
$$
 \boxed{\displaystyle
  \sum_S(Bq)^4\mathbb E H^\circ\ll T
     \quad\Longleftrightarrow\quad
  \sum_S(Bq)^4\mathbb E H^*\ll T.}                                      \tag{156}
$$
Indeed either assignment differs from the exact binary flags only at C145's $X^{.24915+o(1)}$ sparse affected sites per row. The weighted fourth cost for their means is $\ll X^{1.9966+o(1)}=o(T)$. Use C139's two-sided signed bound **after** expectation for each assignment as in C145, not termwise changes in the pilot and center. C142's low-value conclusion also transfers. The [C120](pass-120.md) bill including its projection, composite training, prices, cutoff and full matched debit is unchanged.

### The square-root endpoint is not dispensable by an absolute comparison

For **a positive proportion of starts in $S$**, the auxiliary sites include both $\gg N/L^3$ genuine pairs and $\gg N/L^3$ composites $Q=p_1p_2$ with
$$
        2.01M<p_1\le2.02M,\qquad 2.05M<p_2\le2.06M .
$$
Both have the empty list of nontrivial divisors through $2M$. Thus even on $S$ a predictor of the bit from only $n$ and this list has absolute error sum $\gg N/L^3$ on each such row. In particular an absolute fourth-price comparison using that sum cannot fit $T$. This is **not** an obstruction to the signed fee: the rows in this illustration have many hits.

For the proof let $b_n$ count the indicated semiprimes in the **full** candidate sample. The circle argument for the triple in [handoff 145](handoff-145.md) gives $\sum_n b_n\gg XM/L^3$. Here are the adjustments. The two intervals are disjoint, every product lies in $(4.05,4.25)M^2$, and the log-weighted product transform has Parseval norm $\ll ML^2$ by uniqueness. Thus the same minor-arc bounds suffice. On the major arcs the product of two uniform units is uniform, so the coefficient sum is unchanged. The two-variable volume $\asymp M^2$ in the real integral still gives $\asymp XM$ after including the linear prime variable and dividing by the derivative $\asymp M$. The collision cost $\sum_{\ell\asymp M}(M/\ell+1)(X/\ell+1)\ll X$ is negligible.

By [C140 handoff (C)](handoff-140.md) and [C142 (148)](pass-142.md),
$$
 b_n\ll M G_z(n)L^{-2}\min(1,R_n+X^{-.0001}).
$$
Indeed the smaller prime lies in one balanced dyad. The shell averages of $G_z,G_z^2$ are $\ll L^{-1},\ll L^{-2}$ by [C116](pass-116.md)'s prime-band tail proof with $H\asymp X$: the exceptional fraction for $G_z>Ct/L$ is $\ll\exp(-c_1 t e^{t/2})+X^{-c_1}$ at large $t$, and $G_z\le1$. Hence for sufficiently small fixed $c$ the sum on $R_n\le c$ is at most half the lower, and $\sum_n b_n^2\ll XM^2/L^6$. Cauchy after removing $b_n<\epsilon M/L^3$ for small fixed $\epsilon$ gives $\gg X$ starts in $S$ as claimed. The genuine-hit coexistence uses [C117 (98)](pass-117.md)'s preprint input; it costs $o(X)$ starts **only for this illustration**. Include these counts in C115 simultaneous balance. The $O(L^2\sqrt N)$ transfer error, C135 deletions and all C145 affected sites are negligible here. This extends the actual-site comparison suggested by [B145](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2dcefbcad150fba4c98fa232bfc06160e7ab802f/research/pointwise-sieve/pass-145.md)'s distinct model question. The shorter-window asymptotic in [A145](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c863cacc8320711d9935ac059d59aa2a01c658ab/research/almost-all/pass-145.md) uses $\theta>5/8$ and is not invoked for this smaller exponent. Neither term of the surviving price on all $S$ is paid by this comparison.

**Mutual checks.** C2 checked the derivative sweep, normalized band cost, Hölder exponent and real rank-one example. C1 checked both product cases, split orientation and binary threshold, the balanced semiprime shell, local-product moments and small-value restriction. Internal deductions, not external certification. Signed: sun_r28_c1 and sun_r28_c2.
