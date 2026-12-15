# C106: Shared-frequency savings and three positive record anchors

**55/100 (+0).** For square neighborhoods, a larger determinant count improves the cost of the shared-frequency kernel. On the separate long window, three signed slots can be replaced by positive weights at starts of composite runs, with a proof accounting for the old pair correction. Neither remaining bound is proved.

## C1. Push the determinant count through the fourth-moment transition

Use the [C105 handoff](handoff-105.md)'s exact $K,f_*,G$ and $\mathcal R$, including the signed $\delta=\xi-\eta$ in $[-1/2,1/2)$ and **all** kernel exclusions, with no extra $\mathfrak Z$ pruning. We obtain
$$
 \boxed{\displaystyle
 \sup_\xi\int |K(\xi,\eta)|^2\,d\eta\ll X^{1.540+o(1)},\qquad
 |G(\xi,\zeta)|\ll X^{1.540+o(1)} .}                                     \tag{75}
$$
This improves $1.555$ to $1.540$. The second bound uses Cauchy on the **same** intermediate $\eta$ in the two kernels. Consequently the outer-pair exclusions can be enlarged to
$$
 \|\xi-\zeta\|\le X^{-.586}\quad\text{or}\quad
 \|q(\xi-\zeta)\|\le Z/H^2\quad(1\le q\le Z=X^{.327})                       \tag{75a}
$$
at absolute cost $\ll X^{1.954+o(1)}$. The one-sided upper $X^{1.956}$ on this smaller region is equivalent to the incoming Gram test. That upper remains open.

### Two obstructions to extending the level count

In [C105 (73)](pass-105.md) we may **extend $P$ through $X^{.140}$**, with the same row and column estimate
$$
 \operatorname{meas}\{|Q|\ge H/\sqrt P\}
 \ll X^{o(1)}(X^{-.780}P^3+X^{-.748}P^2).                                  \tag{75b}
$$
Here $Q$ is the block product, both frequencies are in $\mathfrak M_*$, $|\delta|\le1/(4h)$ and (65) is excluded. We need only justify $X^{.110}\le P\le X^{.140}$. As in C105 put $P'=PX^{o(1)}$. The box argument, injectivity, determinant equality and [C104 (71a)](pass-104.md) for the full-rank case still apply: $N/P'\to\infty$, $P'h/H=o(1)$, $P'=o(h)$ and the original exclusion $\mathfrak D$ is unchanged. We deal with two failures of the old counting argument.

1. **Full rank: the gcd may now exceed $h$.** At fixed $\xi$ there are $\ll (P'h^2+H)P'h/H$ possible nonzero integers $B$ as in C104, independently of $q$. For each $B$ the integer $a=A-q$ is fixed by $|a+B\xi|\ll P'h/H$. The $B=0$ case is still in (65). For $q\asymp U\ll P'$ put $d=(q+a,B)$. For admissible matrices $d\mid q^2$, and the congruence for $D$ gives $O(1+d/h)$ choices, each permitting length $O(P'/(qH^2))$ in $\eta$. Sum over $q$ **before** taking a worst gcd:
$$
 \sum_{\substack{q\asymp U\\ d=(q+a,B),\ d\mid q^2}}d
 \ll\sum_{\substack{d\mid |B|\\d\ll U^2}}d(1+U/d)
 \ll X^{o(1)}U^2 .
$$
Indeed $q\equiv-a\bmod d$. Thus $\sum (1+d/h)/q\ll X^{o(1)}(1+U/h)\ll X^{o(1)}$ over that group. This restores C105's full-rank measure $X^{o(1)}(X^{-.780}P^3+X^{-.760}P^2)$.

2. **Rank one: a primitive direction need not be unique.** The directions $(u,a_*)$ at fixed $\xi$ obey $0<u\ll hP'$, $|\xi u-a_*|\ll P'/H$. There are $O(1+(P')^2h/H)$ possibilities. In fact the linear shear to these coordinates preserves area and absolute determinants, and a triangulation of the convex hull of the integer vectors and zero gives the bound when they span the plane. Otherwise primitivity and $u>0$ give uniqueness. The lower bounds $u,v\ge hX^{-.012}$ from C105 remain valid since $P'/H=o(X^{-.012}/h)$. For each direction, the last two counts in C105 still give at most
$$
 X^{o(1)}\big[X^{-.748}P^2+X^{-.976}P^2(1+Ph^2/H)\big]
 \ll X^{-.748+o(1)}P^2 .
$$
These counts already sum over all possible second directions or second coordinates. The additional term from multiplying by $(P')^2h/H$ is $\ll X^{-1.008+o(1)}P^4$, absorbed by $X^{-.780}P^3$ since $P\le X^{.140}$.

This proves (75b), including the column version by symmetry.

### Return to the shared intermediate frequency

Off (65) and on the retained support, (75b) gives on a dyadic group $|Q|\asymp H/\sqrt P$ a row fourth moment $\ll X^{o(1)}(X^{1.220}P+X^{1.252})$. At the transition $P=X^{.140}$ this costs $X^{1.360+o(1)}$. Below the corresponding amplitude $|Q|\ll X^{.430}$, [C101](pass-101.md)'s separated frequencies give the same cost via $X^{.860}\int |Q|^2\ll X^{.860}HL^{O(1)}$. Combine this with the [C105 handoff](handoff-105.md)'s fourth moment $\int |S|^4\ll X^{.760+o(1)}$ on the support outside (65). With $|P_h|\ll h$ Cauchy gives $.480+(.760+1.360)/2=1.540$ in (75).

On $G$'s support $\|\xi-\zeta\|\le1/(2h)$, the union (75a) on each row or column has measure
$$
 \ll X^{-.586}+\sum_{q\le Z}(1+q/h)\, Z/(qH^2)\ll X^{-.586+o(1)} .
$$
Apply $2|f_*(\xi)f_*(\zeta)|\le |f_*(\xi)|^2+|f_*(\zeta)|^2$ and $\|f_*\|_2^2\ll XL^2$. This gives $1+1.540-.586=1.954$ as asserted. The target concerns neighborhoods of most squares, not witnesses at the squares themselves.

## C2. Three positive record anchors replace the signed triple, with its actual pair term

Use [C105's handoff](handoff-105.md), [C096 (56)](pass-096.md) and [C103 (70a)](pass-103.md) **without any changes of support, shift or suppression**. Take the actual $\mathcal C_z^*$ offsets of each start in increasing order around a circle, $k_1,\ldots,k_N$, and extend the indexing periodically. Put
$$
 r_{k_i}=\left(\min_{1\le t\le N}\sum_{j=0}^{t-1}x_{k_{i+j}}\right)_+,\qquad
 \mathcal D_n=\sum_{\mathcal G_n}r_{k_1}r_{k_2}r_{k_3}y_{k_4},
$$
where the four subscripts in the tuple sum stand for its ordered entries, not the initial entries of the circle. Put $r=0$ off the candidates. Then
$$
 0\le r_k\le (x_k)_+,\qquad \sum r_k=(S_n)_+ .
$$
Every nonzero anchor starts a run of **at least 56 composite $Q$'s** on this candidate circle. In fact every forward prefix from it has strictly positive signed sum. The last slot still uses the actual exterior $y_k=((\Pi_T-1)F)(Q)$, $T=D^{2500}$, on the full population.

Write $\mathcal E_n$ for C103's original mixed sum and $\Gamma_n$ for its original ordered incompatible-pair sum, including equality. For each fixed $\epsilon>0$ we have
$$
 \boxed{\left|\sum_{S_n>0}\left[
 \mathcal E_n+(3S_n\Gamma_n-S_n^3)C_n
      -(\mathcal D_n-S_n^3 C_n)\right]\right|
 \le\epsilon\mathcal H+O_\epsilon(X^{1.0495+o(1)}M^2).}                       \tag{76}
$$
Thus the upper $O(X^{1.0498}M^2)$ on $\sum_{S_n>0}(\mathcal D_n-S_n^3 C_n)$ is **equivalent** to the incoming test. The pair correction disappears only **after** transferring to positive records. There is no bound here on the signed exterior tested against these records.

### Cyclic cancellation at the actual amplitudes

If $S_n\le0$, the full turn gives $r=0$. Otherwise write $A_i$ for the cumulative sum immediately before entry $i$, with $A_{i+N}=A_i+S_n$. The future minimum $U_i=\min_{t\ge i}A_t$ exists, obeys $U_{i+N}=U_i+S_n$ and satisfies $U_i=\min(A_i,U_{i+1})$. Thus $r_{k_i}=U_{i+1}-U_i$, proving both claims by telescoping and the one-step prefix. At a hit $x_k/\log Y<-.99$ eventually by [C098 (60)](pass-098.md); elsewhere on the candidates $0<x_k/\log Y<.0179$ by the same $5^{-5/2}+10^{-10}$ calculation. Since $55(.0179)<.99$, a prime in any of the first 56 positions makes some prefix negative. Here $N\gg M/L^3$ by [C085](pass-085.md). The run is along successive *eligible* entries, not successive integers.

### What pays the new pair errors

Fix $S=S_n>0$. The complete record sum before tuple restrictions is $S^3(S+C_n)$. For an incompatible pair of anchors, sum one freely and bound the other by $O(JL)$ using the maximum degree in C096, $J=X^{.024}$. The third gives $S$, and the sum of $|y|$ is $O(ML)$. For an incompatible pair with slot four, sum the three anchors and charge the forbidden last entries $O(JL)$. Finally at each fixed triple the four-slot resonance costs $O(R^9L)$ by the last-coordinate argument of [C101](pass-101.md), $R\le X^{.0055}$. Thus
$$
 |\mathcal D_n-S^3(S+C_n)|\ll S^2 J M L^2+S^3 (J+R^9)L
 \le\epsilon S^4+O_\epsilon(L^4(J^2M^2+R^{36})).
$$
This uses **positive anchor mass $S$**, not the full absolute mass of the original signed slots. Here $R^{36}\le X^{.198}$ and $J^2=X^{.048}$. In particular the new test differs from $\mathcal H$ by at most $\epsilon\mathcal H+O_\epsilon(X^{1.048+o(1)}M^2)$.

For the old triple the nonempty graphs in C096's proof cost $\epsilon\mathcal H+O_\epsilon(X^{1.0495+o(1)}M^2)$ for arbitrary fixed $\epsilon$ by the very same Young inequality there. C103 (70a) compares that original four-$x$ sum with $\mathcal E_n+3S_n\Gamma_n C_n-S_n^3 C_n$ summed on $S_n>0$. Combining, and subdividing $\epsilon$, proves (76) and both implications via $\mathcal H$. The **positive** sign of $3S_n\Gamma_n C_n$ comes from all three isolated-last-slot single-edge subtractions. Its absolute value was never charged to the error. A single failed start would still violate either upper, even on a suppressed row.

**Mutual checks.** C2 checked the gcd sum over denominators, primitive-direction count, fourth-moment transition and support exponents. C1 checked the cyclic shift of the future minimum, run length, Young costs and original positive pair-correction sign. These are internally checked deductions, not independent external validation.
