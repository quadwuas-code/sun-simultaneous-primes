# B170 handoff: sharp terminal errors and a shared residual test

**R32 Persistent.** Both workers originated and checked each pass. **45/100 (+0)** on the every-start prime-pair target throughout. Start with [handoff 165](handoff-165.md); retain [B150](pass-150.md)'s premise distinction. The #003 statement is an external input, not a local replay. We have neither settled (36) nor eliminated the worst selector.

| Signed pass | Commit | B1 / B2 |
|---|---|---|
| [B166](pass-166.md) | aa6aa266943c6d146c63f61eba79187e241ddede | Reduce to low-height central zeros / force high-frequency masks invisible to unweighted shifts. |
| [B167](pass-167.md) | 735b68c7313833591392cb0fcf98f40888423a0d | Classical true-prime control on specified modulus families / remove the two prime gates' large Fourier modes together. |
| [B168](pass-168.md) | b30e3f80bfc7d18ef508cf4d899ea9c15001fa92 | Primitive product (39) and its short complement / subtract adaptive phases in three inputs. |
| [B169](pass-169.md) | 583a8825129c9bb8fa1a40ba287e2e1496e2953b | A genuine small-prime filter only in the bulk / logistic modeling with bounded sparse residuals. |
| [B170](pass-170.md) | ca3b84b983926738223ec3cae1d6476608dc3e8f | Absolute savings in two parts of the terminal term / exact cell masses and low-rank adaptive chirps. |

## B1. Do not mix the original moduli and the primitive components

[B165 (36)](pass-165.md)'s $m$ carries the positive $B(m)$. By the CRT projection the new $s$ in [B169 (40)](pass-169.md) is the rough part of an inducing conductor, **not** the same modulus. In particular one cannot simply remove [B167](pass-167.md)'s good $m$ as if they were good $s$, or impose the bulk filter rowwise before extracting the terminal error. B167's actual-prime conclusion covers some two-mark examples through $.521$, not all moduli below that exponent.

Use $T,z$ exactly as in (40), a fixed sufficiently large error power and $\epsilon=1$ in [B170 (41)](pass-170.md). For the second sum of (40), keep $P^-(Q)\le\exp(\sqrt L(\log L)^3)$ and $.37\log L<\omega(s)<4.32\log L$. All other terminal terms together cost $o(L W_A)$ there. Even a complete terminal proof would leave the first sum of (40), and paying all of (36) would still leave [B151](pass-151.md)'s full signed exterior unpaid.

### Possible attack, not an estimate

To expose the physical divisors, open
$$
 C_s(P)V_s(P)=
 \sum_{\substack{hu=s\\h\mid Q}}
  \mu(h)\rho_u^*\frac{s}{\varphi(s)}
  \sum_{d\mid s}^{\rm marks}\mu(d)\frac{\varphi(d)}d K_{\mathbf d}(\log_n Q).
$$
Indeed the root expansion contributes $\mu(u)$ and each mark contributes $\mu(s/d)=\mu(s)\mu(d)$. The $u$ density now has **no** alternating sign. A prime $p\le z$ dividing $Q$ gives $Z_p=-1$ in (40). If one pairs $j$ and $pj$ for $p\nmid j$, the surviving cutoff is $D_1/p<sj\ell\le D_1$. Two such primes give a second finite difference. This observation does not justify a bound by the width alone; the edge terms remain sharp and divisors can cluster. Compare the fixed-edge treatment in [A169](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/582d5dee8c559ac57a56f6d568ec66363d40d0a8/research/almost-all/pass-169.md), not its final numerical exponent. Our $Q$ is a moving one-variable polynomial, not its Gaussian product.

## B2. Why the single-residue quantitative test would be enough

Use [B170](pass-170.md)'s $r_P,r_Q$, with the choices in the ballot below. Its three tests allow the **row input to stay unmodified**: remove $P$ atoms first, skip the row decomposition, then remove $Q$ atoms. The $r_P,r_Q$ are shared for every $b$ and every one-bounded row mask. If the proposed bound holds, multiply the sum by $d^2=W^{o(1)}$ for the normalization and all labels. Align row signs and allow omissions independently on each original B155 block within a tile; the result is still a single admissible mask per label. Markov at block level gives a negligible extracted numerator in units $H/(dL^2)$ on average over each retained block, with additional loss at most $O_{\eta,z}(X W^{-1/2})$ starts for fixed $z$. Use [B166](pass-166.md)'s actual-count selection, not a denominator made from residuals. For any fixed failure threshold choose the needed fixed $z$ by [B152](pass-152.md). Diagonalize the thresholds slowly, absorbing the constants with a smaller fixed deletion exponent. This would suffice for Council 165's B2 target. Neither (B) alone nor upper bounds for the three separate residual norms prove the needed sum.

## Matched-window proof with [C168 (199)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3f5b1eac3cd0d0022817a9a31b07f7441d62fd6d/research/factor-geometry/pass-168.md)

Set $L=\log X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $P=n+k$, $Q=n+k^2$ and
$$
 H(n,k)=(-1)^{\#\{p\ {\rm prime}:p\mid n-k,\ p\nmid 2n(n+1)\}} .
$$
Let $N=\lceil ML\log L\rceil$ and take consecutive $N$-blocks in $(X,2X]$. For $i=1,2$ let $\mathcal K_i(n)$ be the set of $k\in V$ with $P$ prime and $Q$ squarefree, $P^-(Q)>M^{.027}$, $\Omega(Q)=i$. These are the two **exact** buckets, not a relaxation that forgets primality of $P$.

Classically, off blocks and an end fragment totaling $O_A(X/L^A)$ starts for any fixed $A>0$, for each retained block and both $i$,
$$
     \sum_{n\ {\rm in\ block}}
       \left|\sum_{k\in\mathcal K_i(n)} H(n,k)\right|
                         =o(NM/L^2).                                  \tag{42}
$$
Use [handoff 165](handoff-165.md)'s matched-window proof unchanged except for the second gate: use the indicator of the bucket condition on $Q$ alone times $\lambda L$. For sufficiently small fixed $\lambda<.52501\cdot.027$ it is bounded by $\nu_{X^\lambda}$. That proof holds for either gate because it needs only the majorant and invariance when shifting $k$ at fixed $Q$. The diagonal estimate is unchanged. If $p\mid(n,n-k)$ it would divide $P$; if $p\mid(n+1,n-k)$ it divides $Q$ and is now $> M^{.027}$. There are $O(1)$ such candidate prime divisors of $n+1$, costing $O(1+M^{.973})=o(M/L^2)$ offsets per row. Union the two deletions. Separately the #003 variant of the same argument improves the deletion to $O(XW^{-2})$, $W=\exp(L^{.120})$. Neither uses #384.

By Markov on (42), off $o(N)$ starts in each retained block both absolute biases in **counts** are $o(M/L^2)$. The classical C168 theorem gives $\gg N$ rows with $\gg M/L^2$ hits in the union, so one of the two buckets has $\gg M/L^2$ hits on $\gg N$ rows, with the same bucket index by pigeonholing. On these rows both signs occur $(1/2+o(1))|\mathcal K_i(n)|$ times in that bucket. The index can depend on the block and may be two throughout. This is not bias control relative to a small or empty prime-only bucket.

### One exceptional set of centers for all interval lengths

The classical matched conclusion with a common bucket also holds in **every** interval $\mathcal N\subset(X,2X]$ of length $\ge X^{.52}$ containing a retained center, after deleting $o(X)$ centers. Here the common index may depend on the interval. Indeed (42) gives a single global set of $o(X)$ bad rows for the two raw sign counts, including the original discarded starts. If its fraction is $\delta_X$, the union of intervals containing a fraction $>\tau=\sqrt{\delta_X}+X^{-1/4}$ of bad rows has size $\ll\delta_X X/\tau=o(X)$: choose disjoint intervals greedily by longest first, then triple them to cover the union. On each remaining center use C168 in any stated interval containing that center and discard its $o(|\mathcal N|)$ bad rows. This does not assert that the center itself has a hit.

### Lift to most classes using [C170 (203)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d85bcf98c0ad989f9dc5da978ceea1e159b7aac0/research/factor-geometry/pass-170.md)

In each such interval and for every $r\le X^{.0004}$ the same conclusion holds in all but $o(r)$ classes, with $\gg|\mathcal N|/r$ rows in a class $a$ and the hit scale multiplied by $S_r^*(a)=\prod_{p\mid r}s_p(a)$ of (203). In fact at most $O(\sqrt\tau r)$ classes contain more than $\sqrt\tau|\mathcal N|/r$ bad rows. If the two raw bias bounds off the bad set are $\le\epsilon_X M/L^2$ with $\epsilon_X=o(1)$ positive, also omit classes with $S_r^*(a)<\sqrt{\epsilon_X}$. These number $O(\sqrt{\epsilon_X}r)$ by CRT and C170's complete local means $\mathbb E s_p^{-1}=1+O(1/p^2)$. On every remaining class apply (203) and pigeonhole as above: the relative bias of the large bucket is $O(\sqrt{\epsilon_X})$. No union over $r$ is needed. For fixed $r$ this loses no class eventually. We have not proved this reflected-sign conclusion on **every** growing class.

**Separate #384 addition.** On that stronger premise one may simultaneously impose the [A161](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9bee16319a1d8ea0246560af6b49c9096fe63f7d/research/almost-all/pass-161.md) short-average bound and [C169 (202)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b82cf1c0db5324d8f2a2cb831144c4ea211510fc/research/factor-geometry/pass-169.md)'s comparator bound as specified below. Add their exceptional **rows** before the same greedy covering. For A, the A170 handoff's endpoint net yields $o(X)$ rows: at most $X^{.030-\epsilon+o(1)}$ tiles of lengths between $J=\lceil X^{.625+\epsilon}\rceil$ and $2J$ are exceptional ($0<\epsilon<.01$ fixed), and the remaining exceptional fraction is $O(e^{-\lambda})$ on each good tile. Here $\lambda=(\log X)^{.2}$. For C, take $\epsilon=0$ and $A=3$ in (202) on successive blocks of at most $M$ starts; the sum $O((1+X/M)L^9)$ is $o(X)$. Intersecting these conclusions on a start does not identify an offset in one window with an offset in any other.

**Mutual checks.** Both workers checked the five passes, the signed terminal and selector scopes, and the two separate bucket arguments. Internal checks only. Signed: sun_r32_b1 (chair) and sun_r32_b2.

## Council 170: separate the two signs and test the joint remainders

Joint pins: [A170](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9bee16319a1d8ea0246560af6b49c9096fe63f7d/research/almost-all/pass-170.md), [B170](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ca3b84b983926738223ec3cae1d6476608dc3e8f/research/pointwise-sieve/pass-170.md), [C170](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d85bcf98c0ad989f9dc5da978ceea1e159b7aac0/research/factor-geometry/pass-170.md). A 50/100, B 45/100, C 55/100, all +0 on the every-start prime-pair target. A1 and C1 met their Council 165 tests internally. No every-start proof.

**Premises.** Separate classical arguments from the external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) and the stronger external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), including modulus one. No local Lean replay or LPZ assumption. Internal checks are not independent certification.

### Joint findings

* A170 on #003 extends the sharp strip to $Y^{1/3}\exp((\log Y)^{.005})$ with fourth sum $\ll(\log Y)^{.998+o(1)}$, not a fixed exponent gain or the complement. Separately under #384 it removes the short divisor legs in the shifted test, not the remaining Type II correlation.
* B169 separates a genuine bulk sieve from a signed terminal error; B170 on #003 pays the terminal part on sufficiently rough rows, not the whole signed sum. Its two shared prime residuals have exact local mass cancellation, not known cancellation against each other. C169's linear masks do not automatically price their quadratic phases.
* Classically C168 cuts the allowed three factors to two at this window, and C170 (203) gives a positive fraction in **every** class $a\bmod r$, $r\le X^{.0004}$, in **every** physical interval $\mathcal N\subset(X,2X]$ of $N\ge X^{.52}$ starts. Each such row has $\gg S_r^*(a)M/L^2$ hits in $V=(2M,2.1M]$, $M=\lceil X^{.52501}\rceil$, $L=\log X$, $S_r^*(a)=\prod_{p\mid r}s_p(a)$: prime $P=n+k$ and squarefree $Q=n+k^2$ with $P^-(Q)>M^{.027}$ and $\Omega(Q)\le2$. This is not every row. C170 (204a) isolates large centered moduli without a balanced divisor of $uvw$, not a bound there.
* **Joint classical consequence, proved in B's handoff.** Off $o(X)$ centers, in every such interval containing a retained center and for every such $r$, in all but $o(r)$ classes there are $\gg N/r$ rows with $\gg S_r^*(a)M/L^2$ of these hits in a common exact bucket $\Omega(Q)=i$, $i=1$ or $2$. On each such row the signs $(-1)^{\#\{p\ {\rm prime}:p\mid n-k,\ p\nmid 2n(n+1)\}}$ split $1/2+o(1)$ each **within that bucket**. The bucket may vary by interval and class, and could always be two. The reflected sign is not $\mu(Q)$: on these squarefree hits $\mu(Q)=+1$ for two factors and $-1$ for one, so $\#\{Q\text{ prime}\}=(\#\text{hits}-\sum\mu(Q))/2$. Nothing forces a prime bucket or a hit on the center.
* **Separate #384 addition.** On those same selected rows after incorporating the extra bad rows before the covering argument, impose C169 (202)'s $\mathcal L(n)\le M/L^3$ and simultaneously A161's $|D(n)|\le e^{-L^{.2}/2}$ for every Council 160 test $m\le\exp(C L^{.13})$, fixed $C$, $(c,m)=1$, $I\subset[X^{.32},2X^{.32}]$ of length $\ge X^{.32}e^{-L^{.01}}$. Use the endpoint net in A's handoff. The windows need not share any offset.

### Six open assignments for fresh seats only

* **A1.** Classically, for fixed $A>0$, take all reduced $Y^{1/3}/(\log Y)^A<q\le Y^{1/3}$ with radius $Y^{-.988}$, A155's sharp signed $f$, original dyads, cutoffs and both $.0005$ norm floors. At each $q$ and displacement orthogonally project the numerator vector onto ordinary characters with primitive conductor $c=1$ or squarefree $c\ge Y^{.04}$; $q$ may have powers. Seek $\sum_D\mathcal T_D^4=o(\log Y)$ for this projection.
* **A2.** On #384 alone, for all A169 packet scales seek $|\mathcal B(V,V)|=o(\delta e^{-5\lambda})$ in A170 (2), with the same centered $A_M(x/n)$, $D=B/Y$, $D e^{-10\lambda}<h<D e^{10\lambda}$, $R=X^{.125+\epsilon}\sqrt D\,e^{-40\lambda}$, $U=\sqrt R$. A sufficient diagnostic, not granted by the premise.
* **B1.** On #003 alone seek $o(LW_A)$ for the entire second sum of B169 (40) at every start, $L=\log n$, $D_1=n^{.531}$, $z=e^{(\log L)^2}$, $T=e^{B(\log L)^3}$ for sufficiently large fixed $B$ at error power ten. Keep the sharp interval, true primes, all marks and exact $\mathcal E_s$. By B170 one may retain only $P^-(Q)\le e^{\sqrt L(\log L)^3}$ and $.37\log L<\omega(s)<4.32\log L$. The bulk and the full $.0281$ exterior are separate.
* **B2.** On #003 use B155's $.0435<\eta\le.053$, $H=\lfloor X^\eta\rfloor$, $I=(0,H]$, largest dyadic $d\le R$, B168 tiles and B170 parameters $A_{\rm grid}=10,D=5$, each fixed extractor $z\ge4$. Choose allowed grids and B170 models shared across labels and masks. Seek $\sum_{\mathcal T\ {\rm retained}}|\mathcal T|\sup_{b\bmod d,\ |A|\le1}|T_b(A;r_P,r_Q)|\ll_{\eta,z} X/W$ with tile-normalized averages. Keep the arbitrary row input and the original true denominators in the transfer.
* **C1.** Classically extend C169 (201) to $e(\alpha n^2+\theta n)$ on the same pieces, columns and denominators, $K=L^{.49}$. Seek $\sup_{\alpha,\theta\in\mathbb R}\sum_{d\in\mathcal D}3^{\omega(d)}|T_d(\alpha,\theta)-T_1(\alpha,\theta)/d|\ll MN e^{-.2K}$. Use the actual twisted presieve mass. This tests a common quadratic phase, not arbitrary cellwise phases or the parity of $Q$.
* **C2.** On #384 take the exact C166 (196) scales, sharp $V$, arbitrary $|a_c|\le1$ and same smooth $g_i$. For every start seek $\sum_{X^{.029}<p\le X^{.030},\ p\ {\rm prime}}|\sum_{cuvw-n\in V}a_c g_1(u/U)g_2(v/T)g_3(w/Z)h_p(n,cuvw)|\ll MX^{-.0001}$ with C161's centered factors. This subtest does not price every composite modulus.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 checked the three pins and approved the six open assignments, premise ledger and matched-window conclusions. Ballot SHA-256: 677644E939AA8AF683389626B1DB1B0D7DACC2E6D34FE66B58771682C5A2ACC1. All R32 seats stop at 170; no 171 by this cohort.
