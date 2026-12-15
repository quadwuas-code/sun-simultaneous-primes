# C110: A small prime-independent subspace and genuinely coprime samples

**55/100 (+0).** For neighborhoods of squares, the outstanding Gram bound reduces to selected directions that can be constructed without prime data. On the separate all-start test, prime coloring and local composite corrections separate the samples arithmetically without changing any genuine hit. Neither estimate has been closed.

## C1. A small, prime-independent family of modes contains every possible Gram obstruction

Keep the exact [C105 handoff](handoff-105.md) $f_*,K,G,\mathcal R$. In particular the two kernels of $G$ share the same intermediate variable. Write $K_0=P_h S Q$ for [C101](pass-101.md)'s **unmasked** smooth kernel on the full circle, and
$$
 (T_0 a)(\eta)=\int a(\xi)K_0(\xi,\eta)\,d\xi .
$$
There are subspaces $V_J\subset L^2(J)$ on the original packets $J$ of length $1/h$, constructible from $K_0$ **without any prime data**, with
$$
 \boxed{\displaystyle \dim V_J\ll X^{.285+o(1)},\qquad
           \sum_J\dim V_J\ll X^{.525+o(1)} .}                            \tag{83}
$$
Write $P_V$ for orthogonal projection onto their direct sum. Then the incoming one-sided $X^{1.956}$ Gram upper is **equivalent** to
$$
 \|1_{\mathfrak M_*}T_0 P_V f_*\|_2^2\ll X^{1.956}.                        \tag{83a}
$$
The output restriction is important. A simpler **sufficient** test is
$$
 \sum_J\sum_{v\in\mathcal B_J}
     \left|\int_J f_*(\xi)\overline{v(\xi)}\,d\xi\right|^2\ll X^{.995},    \tag{83b}
$$
where $\mathcal B_J$ is any orthonormal basis of $V_J$. This asks for a power saving on actual prime-spectrum energy along a small, prescribed collection of directions. A dimension bound alone does not give it.

### A local square-integral bound for the smooth kernel

We prove
$$
 \int_J\int |K_0(\xi,\eta)|^2\,d\eta\,d\xi\ll X^{1.240+o(1)},\qquad
 \|T_0\|_{2\to2}\ll h^2X^{o(1)}.                                        \tag{83c}
$$
Use C101's sum over all integers $p$ with weights $\Phi((p-s^2-u_j)/h-3/2)$. With $k,l$ in the **same** block put $d_k=k(k-1)$, $n=p+d_l$, $\alpha=d_k-d_l$. The Fourier term is $e((n+\alpha)\xi-n\eta)$ with nonnegative weight
$$
 c_{s,k,l}(n)\ll(1+|n-s^2-l^2|/h)^{-2},
$$
since $1\le l-u_j\le h$. At any $n$ the sum of this majorant over $s,l$ is $\ll h X^{o(1)}$ by the sum-of-two-squares divisor bound in [C098](pass-098.md) and the summable tails. Summing $k$ costs $h$. The same bound holds on the other index $n+\alpha$ by interchanging $k,l$. Thus the coefficient matrix has row and column sums $\ll h^2X^{o(1)}$, giving the norm bound by Cauchy and Parseval.

Separate $k=l$ first. The corresponding diagonal coefficients have maximum $\ll hX^{o(1)}$ and total $\ll H^2h$. By Parseval in $\eta$ and the length $1/h$ of $J$ they cost $\ll H^2h X^{o(1)}$ in the first estimate. For $k\ne l$ expand the squared norm and apply Parseval in $\eta$. Integrating in $\xi$ costs $\ll h^{-1}(1+|\alpha-\alpha'|/h)^{-1}$. Summing the product of the two weights over the common $n$ costs
$$
 \ll h\left(1+|s^2+l^2-s'^2-l'^2|/h\right)^{-2}
$$
by using the larger of the two distances in one factor and summing the other. Thus for each fixed $k,l$ we have two cases.

* For $s\ne s'$ the sum of the last decay factor over $s,s'$ is $\ll hX^{o(1)}$ for each $l'$ by the divisor bound on the nonzero difference of squares. The first decay factor summed over all ordered pairs $(k',l')$ with $k'\ne l'$ is also $\ll hX^{o(1)}$: every nonzero $\alpha'=(k'-l')(k'+l'-1)$ has $X^{o(1)}$ representations, and the harmonic loss is harmless. With $O(Hh)$ original offset pairs the cost is $\ll Hh^3X^{o(1)}$.
* For $s=s'$ there are $O(H)$ choices. The second decay factor sums to $O(1)$ over $l'$ by spacing $\gg H$ of $l'^2$. For each $l'$ the first sums to $O(1)$ over $k'$ by the same spacing for $d_{k'}$ and $hL/H=o(1)$. This costs $\ll H^2h$.

Since $Hh^3\ll X^{1.220}$ and $H^2h\ll X^{1.240}$, adding the two pieces by the norm triangle inequality proves (83c).

### Construct the modes and restore the original problem

On each packet choose orthonormal unit vectors greedily while some vector orthogonal to the earlier ones has output norm $>X^{.4775}$ under $T_0$. Choices can be fixed using the normalized orthogonal residuals of a predetermined countable dense list. Bessel's inequality applied to the kernel and (83c) show that the count is at most $X^{1.240-.955+o(1)}$, proving (83) for their span. The complementary operator norm on that packet is at most $X^{.4775}$. Since $K_0$ vanishes for $\|\xi-\eta\|>1/(4h)$, at any output only boundedly many packet images overlap. Therefore
$$
 \|T_0(1-P_V) f_*\|_2^2\ll X^{.955}\|f_*\|_2^2\ll X^{1.955+o(1)} .
$$

Restore the C105 **outer** omissions at their stated cost before taking the full Gram norm. On that norm it costs $O(X^{.476+o(1)}\|f_*\|_2)$ in output norm to restore the **inner** exclusions (65), (69), (73a) and $|Q|\ge X^{.460}$ inside $\mathfrak M_*^2$, by [C101](pass-101.md), [C103](pass-103.md) and [C105](pass-105.md)'s absolute row and column bounds. Since $f_*$ vanishes outside $\mathfrak M_*$, this leaves precisely $1_{\mathfrak M_*}T_0 f_*$. Only now project the input, without inserting a second input cutoff into $T_0 P_V f_*$. The preceding complementary bound and the norm triangle inequality prove (83a) in both directions. Finally (83b) would give $X^{.960+.995+o(1)}$ in (83a) by (83c). Neither projected estimate has been proved. This is about the first untranslated $X^{.24}$ neighborhoods of most squares, not a witness at the square.

## C2. Simultaneously coprime samples with local calibration, leaving every hit unchanged

Fix a [C107 (78)](pass-107.md) split. Keep [C109 (82)](pass-109.md)'s quadratic and linear exclusions, with the same restrictions on the triples in the debit. We can now omit **all gcd tests** from that expression. Instead:

* Even **before tuple selection**, every retained $P_iQ_i$ in one sample is coprime to every retained $P_jQ_j$ in any other sample of that start.
* Each sample is partitioned into lists of $m=\lceil L^{20}\rceil$ to $2m$ integer offsets, fixed for the entire shell. The retained products within a single list are also pairwise coprime. No assertion is made between different lists in the same sample.
* Every genuine hit retains its **original** $x_k,y_k,c_k$, before the common factor 16. All changes are on certified composites. On any start contributing a nonzero training product, each list in **every** sample preserves its original signed sum exactly. No suppressed start is removed.

This strengthens [C102](pass-102.md)'s prime coloring to all shared primes and a local correction that does not even change the projected charge at a hit. The uniform construction is existential and can use the whole arithmetic array; it does not predict primes from an independent sample.

### Coefficients and exact test

On C096 candidates define $E_k=\{p\mid Q_k:p\le 5M,\ p\text{ prime}\}$. This is empty exactly at a hit, since $\sqrt{Q_k}<5M<Q_k$. Put $a_k=x_k1_{E_k\ne\varnothing}$, a nonnegative composite mass by [C093 (50)](pass-093.md). A common coloring of primes $z<p\le5M$ by four roles gives the following weight for $k$ in role $j$:
$$
 v_k=4^{|E_k|}1_{\text{every }p\in E_k\text{ has color }j}.
$$
Override $v_k$ to zero if (i) $Q_k$ has **any integer divisor** in $(n+2M,n+2.1M]$, or (ii) $Q_k$ shares a prime with another candidate $Q$ in its list. Both rules preserve hits: distinct $Q$'s lie in $(4M^2,4.5M^2]$. Every shared prime of two $Q$'s divides their offset difference or sum, so is $\le4.2M$. Rule (i) prevents every cross collision with a linear prime. This proves the coprimality assertions.

In each list put $A=\sum a_k$, $A'=\sum v_k a_k$. Use $\lambda=A/A'$ if $A'>0$ and $|A/A'-1|\le L^{-2}$; otherwise use one. Put
$$
 y_k^*=v_k y_k,\qquad c_k^*=v_k(c_k-(\lambda-1)a_k),\qquad
 x_k^*=y_k^*-c_k^*=v_k(x_k+(\lambda-1)a_k).
$$
All are zero off candidates. They are $O(L)$ since $|E_k|\le 2400000$ eventually. By [C103 (70)](pass-103.md), $c_k^*\ge(.799-o(1))v_k(\Pi_Tg)(Q_k)$, as $|\lambda-1|a_k=O(1/L)$. No favorable sign is presumed.

Take cyclic records of $16x_k^*$ on the retained candidates in each training sample, in increasing offset order, and let $w^*$ be their product on a triple. Put $C_4^*=16\sum_{k\in4}c_k^*$. Write $\mathcal J,\mathcal B$ for the four-slot and three-slot tests of C109, **without** gcd conditions. Then for every fixed $\epsilon>0$,
$$
 \boxed{\displaystyle
 \mathcal W=\sum_n\left(\sum_{\mathcal J}w^*\,16y_{k_4}^*
                      -C_4^*\sum_{\mathcal B}w^*\right),\qquad
 |\mathcal W-\mathcal H|\le\epsilon\mathcal H+
              O_\epsilon(X^{1.0497+o(1)}M^2).}                              \tag{84}
$$
Records are recomputed, not asserted to have the old 56-position run length under altered composite weights. The lists are for pricing, not the order of the records.

### Simultaneous construction on the real candidates

Rule (i) affects $O(X^{.10004})$ offsets on each start. Indeed if $Q_k=d(n+t)$ for $2M<t\le2.1M$, then $d\ll M^2/X$ and $k^2=(d-1)n+dt$ lies in an interval of length $O(dM)$. There are $O(1+d)$ choices of $k$ per $d$ by spacing. Sum over $d$.

First color independently and apply (i) only. The expectation of the sample sum $\sum v_k a_k$ is its uncolored sum outside (i). Changing one prime label changes it by $O(L(1+M/p))$ by the two-root bound, with squared bounds summing to $O(L^2(M+M^2/z))$. Thus [C102](pass-102.md)'s bounded-difference proof gives, simultaneously on all starts and roles, with probability tending to one,
$$
 \left|\sum (v_k-1)a_k\right|\ll ML^2/\sqrt z .
$$
The deterministic cost of (i) fits. The sample size $N$ in integer offsets is at least its candidate count $N_0\gg M/L^3$ by C107. Hence its two population means differ by $O(L^5/\sqrt z)$.

Now take independent uniform permutations within each role and partition into the lists above, merging the last short remainder. Before (ii) each list mean of $a_k$ and $v_k a_k$ is simultaneously within $L^{-6}$ of its population mean with probability tending to one. Indeed independent draws have tail $\ll\exp(-c m L^{-14})$ by the tilted-variance argument of C107. Conditioning on distinct draws costs a factor at most two since $m^2/N=o(1)$. Sum over $O(XM)$ tests.

For (ii), mark an exposed candidate whose $Q$ shares a prime with an earlier candidate in its list. Conditional on earlier entries this costs $\ll m(1+M/z)/(N-2m)\le X^{-1/2200000+o(1)}$ by the root count. As in [C097](pass-097.md), the union bound over $4{,}000{,}000$ specified marks, positions and all start-list choices tends to zero. The unmarked candidate $Q$'s are pairwise coprime; each marked one has at most $2400000$ unmarked neighbors. Thus (ii) removes only $O(1)$ entries per list, perturbing its mean by $O(L/m)$. This gives a single arrangement with
$$
 |A-A'|\ll |{\rm list}|L^{-6}
$$
simultaneously.

### Why no small denominator is needed

If at least half the candidates of a sample are composite, its uncolored mean of $a_k$ is $\gg L^{-3}$ by C093 and $N_0\gg M/L^3$. Every list then has $A\gg |{\rm list}|L^{-3}$, and $A/A'=1+O(L^{-3})$. The exact adjustment applies; summing $x_k^*$ over each list gives precisely its former sum.

Otherwise $S_j=16\sum x_k\le-cN_0 L$ for a fixed $c>0$, by the hit and composite amplitudes in [C106](pass-106.md). The changed sum remains negative: the total discrepancy is $O(NL^{-6}+L^{-2}\sum a_k)=o(N_0 L)$ by the list bounds and the cap on $|\lambda-1|$. Moreover $N_0L\gg M/L^2\gg E$ for C107's balancing error $E$, so **all** original sample sums on that start are negative. Each changed training sum therefore has precisely the old positive part on every start. Whenever their product is nonzero, the fourth sample retains its exact signed sum too.

It follows that before exclusions the summand is exactly C107's $A_1A_2A_3S_4$, with $A_j=(S_j)_+$ in that notation. C109's insertion costs for the remaining exclusions use only $O(L)$ point weights, these positive masses and the signed free fourth sum on contributing starts. They carry over unchanged, proving (84). The test still requires the **open** upper $\mathcal W\ll X^{1.0498}M^2$. It does not remove the exterior, replace the calibration by one or provide independent arithmetic samples.

**Mutual checks.** C2 checked the two-square matrix bounds, diagonal and off-diagonal costs, Bessel count, and output-only mask after projection. C1 checked the shared-prime range, linear-divisor removal, per-list concentration, sparse-composite case and signed free-slot comparison. These are internal checks, not external validation. Council and handoff follow separately.
