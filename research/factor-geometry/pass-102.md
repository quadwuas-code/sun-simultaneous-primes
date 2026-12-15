# C102: Local spectral cutoffs and a factored coprime test

**55/100 (+0).** In the square-neighborhood variance we remove both tails relative to the energy in each short frequency interval. On the longer window we separate small shared prime factors by one coloring valid across all starts, preserving the exact loss in each slot. Neither remaining signed bound is established.

## C1. Localize the remaining variance to a two-sided band relative to each packet

Use [C101 (65)](pass-101.md). Partition the circle into $h$ half-open intervals $I$ of length $1/h$. Write
$$
 f=B1_{\mathfrak M_*},\qquad E_I=\int_I |f|^2,\qquad
 f_0(\xi)=f(\xi)\,1_{X^{.118}\sqrt{E_I}<|f(\xi)|\le X^{.290}\sqrt{E_I}}
 \quad (\xi\in I).
$$
This uses the **actual energy of each interval**, not a uniform bound on the prime transform. For a general $a$ write
$$
 U(a)=\sum_j\sum_{p\in\mathbb Z}W_j(p)
       \left|\int a(\xi)K_j(\xi)e(p\xi)\,d\xi\right|^2.
$$
Then
$$
 \boxed{\displaystyle
 U(f-f_0)\ll X^{1.476+o(1)},\qquad
 U(f)\ll X^{1.478}\ \Longleftrightarrow\ U(f_0)\ll X^{1.478}.}            \tag{67}
$$
Thus in C101's remaining one-sided integral it suffices to use $f_0$ on both sides. This equivalence concerns the positive integer-input test $U$, **not** the original prime contrast or the integral after majorization. In particular the upper-tail cutoff in $f_0$ implies $|f_0|\le X^{.790+o(1)}$ everywhere, down from $X^{.802}$, and on packets with $E_I\le X^{.760}$ it implies $|f_0|\le X^{.670}$. No assertion that all packets have energy at most $X^{.760}$ is needed.

### An upper-tail bound allowing different exceptional sets in every packet

For $a$ supported on $\mathfrak M_*$, C101's positive majorant gives
$$
 U(a)\ll X^{.476+o(1)}\|a\|_2^2+
             X^{1.056+o(1)}\sum_I\left(\int_I |a|\right)^2.
$$
Indeed the first term is precisely the absolute row and column bound on (65), independent of the amplitude. Elsewhere $|S(\delta)|\ll X^{.316}L$: choose a Dirichlet approximant at length $H$; $q\max(1,H^2|\delta-a'/q|)>X^{.368}$ by the deletion, so [C096](pass-096.md)'s quadratic estimate applies. By (53b) at both original middle frequencies, $|Q(\xi,\eta)|\ll HL^2$ by Cauchy. Hence $|P_h S Q|\ll X^{.24+.316+.50}L^3$, and only the same or adjacent intervals interact, cyclically. Apply twice-the-product bounded by the sum of squares to adjacent integrals.

In particular **any** subset with measure at most $X^{-.580}$ in each $I$ costs at most $X^{.476+o(1)}\|a\|_2^2$ for $a$ supported there. This permits a union of total measure up to $h X^{-.580}\asymp X^{-.340}$, with no requirement of spacing inside each interval. The upper tail removed in (67) meets the local criterion by Chebyshev. Since $\sum E_I\ll XL^2$, this gives the required bound for that tail.

### The lower tail uses the unsmoothed tiles

For all $a$, the preimage argument of [C098 (59)](pass-098.md) yields
$$
 U(a)\ll h^2 X^{o(1)}\|a\|_2^2.
$$
Indeed apply Cauchy over the $h$ offsets before summing in $p,j$. Each output index $m=p+k(k-1)=s^2+k^2+w$ with $1\le w\le2h$ has at most $hX^{o(1)}$ preimages; use Parseval on the Fourier coefficients of $a$. For the removed lower tail the squared norm is at most $X^{.236}\sum E_I/h\ll X^{.996+o(1)}$, as needed. The triangle inequality for $\sqrt{U}$ proves (67), so no uncontrolled cross terms have been discarded. In particular this is not a claim that the lower tail is small against the **smoothed** majorant separately.

These tests still allow a broad middle spectrum throughout the shell. No original neighborhood lower bound at zero translation or hit on a square is deduced.

## C2. Factor the coprime test into four separate sums, with the original loss on every row

Use [C101 (66)](pass-101.md)'s exact $x=a-u$, $\mathcal C_z^*$ and $A_0$. We can dispense with **all completion ratios** depending on the other three slots. The new coefficients factor by slot before enforcing [C096 (56)](pass-096.md)'s original constraints. This costs a comparison, not a termwise identity with (66).

Let $E_k=\{p\mid Q:\ z<p\le X^{.502},\ p\ \text{prime}\}$. For a coloring $c$ of those primes by $\{1,2,3,4\}$ put, with the empty condition true,
$$
 v_{ik}=4^{|E_k|}1_{c(p)=i\ \forall p\in E_k},\qquad
 R_i=A_0^{-1}\sum_k v_{ik}a_k,\qquad
 y_{ik}=v_{ik}a_k/R_i-u_k .
$$
All quantities except the prime coloring may depend on $n$. There is a family of $O(\log X)$ such colorings, each satisfying **simultaneously on every start**
$$
 R_i=1+O(z^{-1/2} L^6),\qquad \sum_k y_{ik}=S_n,\qquad |y_{ik}|\ll L
$$
for all four slots. Moreover **every ordered tuple in $\mathcal G_n^*$ on every start** has some coloring in this family with all $v_{i k_i}>0$. Constants here can be enormous; no computational onset is intended. A hit always has $E_k=\varnothing$, so its exact negative $-u_k$ is present in all slots. There is no extra cutoff on the number of factors.

For each of these colorings define
$$
 \mathcal B_c=\sum_n 1_{S_n>0}
       \sum_{\mathcal G_n^*} y_{1 k_1}y_{2 k_2}y_{3 k_3}y_{4 k_4}.
$$
Then, for $\mathcal H=\sum_n(S_n)_+^4$,
$$
 \boxed{|\mathcal H-\mathcal B_c|\le\tfrac12\mathcal H+
                            O(X^{1.0495+o(1)}M^2).}                        \tag{68}
$$
In particular $\mathcal A\ll X^{1.0498}M^2$ is equivalent to the same **one-sided** bound for $\mathcal B_c$ for even one such balanced coloring per $X$, or for their average. No cancellation in this remaining sum has been assumed or proved.

### One family works throughout the shell

Choose independent uniform labels for the primes. Uniformly $|E_k|\le K=2400000$ eventually by $Q\le4.5M^2$ and $z=X^{1/2200000}$. Thus $\mathbb E v_{ik}=1$ and $0\le v_{ik}\le4^K$. Changing one label at $p$ changes $\sum v_{ik}a_k$ by at most $C L(1+M/p)$, since $k^2+n$ has at most two roots. The sum of these squared bounds is
$$
 \ll L^2(X^{.502}+M^2/z)\ll L^2 M^2/z .
$$
Expose the labels successively and use the conditional expectations of the sum. Each increment has conditional mean zero and range of length at most the corresponding bound, by coupling all future labels identically. Its conditional exponential moment at $t$ is at most $\exp(t^2\,\text{bound}^2/2)$, by integrating twice the log-moment's tilted variance. Iteration and optimization give probability $\ll e^{-c_0 L^2}$ for absolute deviation above $M L^2/\sqrt z$. Divide by $A_0\gg M\log L/L^3$. This pays the stated simultaneous error, even after a union over $O(XL)$ choices. The row identity is exact by normalization.

For any particular coprime tuple the four sets of prime labels are disjoint, so a single coloring covers it with probability $4^{-\sum_i |E_{k_i}|}\ge4^{-4K}$. With $\lceil 10\cdot4^{4K} L\rceil$ independent colorings the probability of missing it is $\le X^{-10}$. Sum over $O(XM^4)$ tuples and combine with the balance event. These are random labels on **fixed** arithmetic values, not random primality assumptions.

### Where the singleton saving is kept

Expand the product of the four exact slot sums at each start selected by $S_n>0$. Two distinct slots sharing a prime $\le X^{.502}$ give zero product automatically: that prime is in both $E$ sets, neither value is a hit, and it cannot have both labels. Thus after enforcing $\mathcal G_n$ the sum is exactly the one on $\mathcal G_n^*$. For the six original pair rules, every isolated vertex in C096's inclusion-exclusion still gives **exactly $S_n$**. A graph with $r$ nonisolated vertices and $b$ nontrivial components costs
$$
 \ll |S_n|^{4-r} L^r M^b X^{.024(r-b)} .
$$
As in (56) all nonempty graphs together cost at most $\tfrac12 S_n^4+O(L^4M^2X^{.048})$. The remaining four-slot resonance deletions cost $O(X^{.0495+o(1)} M^2)$ per start by C096's energy bound, since the coefficients are $O(L)$. This proves (68); apply (56) and (68) in both directions. Setting the nearly unit $R_i$ equal to one would invalidate the isolated-vertex step. The balance is for the **actual** $.80$ shift and suppressed projections, not a replacement of an exceptional row by another start.

**Mutual checks.** C2 checked the near and far kernel estimates, adjacent intervals, both packet thresholds and the preimage exponent in (67). C1 checked the bounded-difference and coverage probabilities, hit support, normalized sums and two-way comparison in (68). Both distinguish these restrictions from cancellation on the remaining terms.
