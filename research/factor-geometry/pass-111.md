# C111: Large prime amplitudes and a sequential coprime test

**55/100 (+0).** In the square-neighborhood problem the actual upper prime tails have small response even on the full smooth operator. On the unrelated all-start test we can restore the uncolored fourth sample and certify runs of 56 composite candidates by conditioning the earlier choices in order. Neither upper has been proved for the surviving terms.

## C1. Remove the upper prime cutoffs before testing the geometry

Keep [C110 (83)](pass-110.md)'s smooth $T_0$, its original greedy $P_V$, packets $J$, and the output mask $1_{\mathfrak M_*}$. Put $\mathfrak M=(\mathfrak D\cup\mathfrak W)^c$, independently of all prime data. With $f,E_J,f_*$ exactly as in the [C110 handoff](handoff-110.md), put
$$
 a=B1_{\mathfrak M}1_{\{|B|>X^{.498},\ |B|>X^{.118}\sqrt{E_J}\}}
 \qquad(\xi\in J).
$$
In particular $E_J$ is **not** recomputed. Both upper cutoffs have disappeared, including the original $X^{.802}$. We get
$$
 \boxed{\displaystyle
 \|T_0(a-f_*)\|_2^2\ll X^{1.948+o(1)},\qquad
 \|1_{\mathfrak M_*}T_0P_Va\|_2^2\ll X^{1.956}
 \ \Longleftrightarrow\ \text{(83a)}.}                                    \tag{85}
$$
This is a full-smooth-kernel estimate on the actual discarded prime spectrum, not a claim that small unweighted projections follow from small output for an arbitrary greedy list.

### Smooth response to locally sparse data

If $b$ is supported in $\mathfrak M$ on sets of measure $\le X^{-.540+o(1)}$ in each packet, then
$$
 0\le\langle T_0b,b\rangle\ll X^{.468+o(1)}\|b\|_2^2,\qquad
 \|T_0 b\|_2^2\ll X^{.948+o(1)}\|b\|_2^2.                               \tag{85a}
$$
For the first inequality use the integer sum of squares with nonnegative $\Phi$ from [C101](pass-101.md). To prove its upper, bound the absolute kernel on the support in both variables. Re-run (65) with $|\delta|\le X^{-.392}$ and $Z=X^{.364}$. The small-difference row costs at most $X^{.860-.392+o(1)}$ by the separated frequencies there; the rational-difference row costs
$X^{o(1)}(Z+hZ^2/H)\ll X^{.468+o(1)}$. For the latter step the zero center is already removed, $q\gg h$ on the kernel support at every other center, and in (65a) $q_0t\gg X^{.317}h/H\gg1$. Off these two regions, $|S(\delta)|\ll X^{.318+o(1)}$ by the length-$H$ approximant.

Apply [C107 (77)](pass-107.md) through $P=X^{.101}$ on this complement. To check the changed hypotheses: that determinant argument uses only $\mathfrak D,\mathfrak W$ for the individual frequencies, not the prime amplitudes. The $B=0$ **matrix entry** case in [C104 (71a)](pass-104.md) forces $A=D=q,\ C=0$ and $|\delta|\ll PX^{o(1)}/(qH^2)$, still in the new small-difference region. The other matrix and collinear counts need no difference exclusion. Thus each dyadic group $|Q|\asymp H/\sqrt P$ through this range costs in the row
$$
 \ll X^{1.058+o(1)}(X^{-.748}P^{3/2}+X^{-.845}P^{5/2})
 \ll X^{.4655+o(1)}
$$
including $|Q|>H$ by (53b). Below this range use the small support in the same and neighboring packets. The cost is $\ll X^{.240+.318+.4495-.540+o(1)}=X^{.4675+o(1)}$. The same bounds hold on columns, proving the first upper of (85a). Positivity gives $\|T_0 b\|_2^2\le\|T_0\|\langle T_0 b,b\rangle$, so [C110 (83c)](pass-110.md) proves the second.

The difference $d=a-f_*$ has squared norm $\ll XL^2$ and the required local support: the $X^{.802}$ tail has global measure $\ll X^{-.604}L^2$, the local upper tail has measure $\le X^{-.540}$ per packet by its own $E_J$ (empty if $E_J=0$). Apply (85a). By the greedy complementary estimate of C110, $\|T_0(1-P_V)d\|_2^2\ll X^{1.955+o(1)}$, so (85) follows by the norm triangle inequality. In particular we do **not** insert an input mask after projection.

### A canonical version where the energy test itself survives the change

For each $J$ let $R_J$ be the restriction of $T_0$ to inputs on $J$ with full-circle output. Let $P_J^\sharp$ project onto the spectral subspace of $R_J^*R_J$ above $X^{.955}$. These are finite-dimensional prime-independent spaces: the squared kernel integrals of (83c) bound their dimensions by $X^{.285+o(1)}$ per packet. Write $P^\sharp=\bigoplus P_J^\sharp$. C110's complementary norm argument applies unchanged, hence (83a) is also equivalent to $\|1_{\mathfrak M_*}T_0P^\sharp a\|_2^2\ll X^{1.956}$. Moreover by (85a) on each packet separately,
$$
 \|P^\sharp d\|_2^2
 \le X^{-.955}\sum_J\|R_J(d1_J)\|_2^2
 \ll X^{.993+o(1)}.
$$
Thus $\|P^\sharp a\|_2^2\ll X^{.995}$ is **equivalent** to the same bound for $P^\sharp f_*$ and sufficient for (83a). We do not identify this canonical energy with the original greedy energy (83b). Neither energy upper has been proved. Even the low part $B1_{\mathfrak M}-a$ only has the direct squared-norm estimate $O(X^{.996}L^2)$, not $O(X^{.995})$. These tests concern the first $X^{.24}$ neighborhoods of most squares, not the squares themselves.

## C2. Return the uncolored exterior and restore the 56-position runs

Start with the **exact** [C110 (84)](pass-110.md) test. Keep its [C107](pass-107.md) four-role split, [C096](pass-096.md) uncut candidates, actual $x,y,c$, all starts and possible suppression. There is a second test with **no prime labels, no list prices and no thinning of the exterior except by the specific triple**. The price is that the second and third record circles depend on preceding anchors. The change is through a complete signed identity, not a termwise deletion of the old prices.

### Construct the three training slots in order

Fix a prefix of already selected anchors, initially empty. For the next role $j\le3$ take **all** its candidates in the original increasing circular order. Zero a **composite** entry ($Q$ composite) if any of the following holds:

1. $Q$ has an integer divisor in $(n+2M,n+2.1M]$.
2. $PQ$ shares a prime with a preceding anchor product.
3. Adjoining the position fails a [C109 (82)](pass-109.md) thick quadratic or pure linear test on this prefix, with zero coefficients allowed.

Never zero a hit. In particular, a hit at a resonant offset still supplies its negative entry on this circle. Let $U_j$ be the original sum of $x$ over composites of the role and $U'_j$ the surviving such sum. If at least half the candidates are composite multiply all surviving composite entries by $U_j/U'_j$; otherwise use one. Take [C106](pass-106.md)'s cyclic records after scaling the whole circle by 16. Branch only on positive records.

Uniformly at every reached prefix the number zeroed is
$$
 \ll X^{.10004}+1+M/z+X^{.2748+o(1)}\ll M/z .
$$
The first bound is [C110](pass-110.md)'s divisor count. Each preceding product has boundedly many primes, all $>z$, each imposing at most three residue classes. For the last term the new slot must occur with nonzero coefficient in a failing test, since the prefix already passed. [C109](pass-109.md)'s three counts have exponents at most $.2745,.27452,.2748$. A positive record is necessarily a surviving composite, so these prefix properties propagate.

With at least half composite, $U_j\gg M\log L/L^3$ by [C093 (50)](pass-093.md) and C107, whereas the loss is $O(ML/z)$. The ratio is therefore defined and
$$
 1\le U_j/U'_j\le1+O(L^4/z).
$$
The signed sum is exactly $S_j=16\sum_{k\in j}x_k$ after scaling. In the other case the sum starts negative by C106 and only decreases. Thus **each** circle has total record mass $A_j=(S_j)_+$ independent of the prefix. The next 56 candidate positions starting at every positive record must all be composites, counting zeroed entries as positions: a hit costs $>.99\log Y$ before scaling while the 55 possible gains are at most $55(.0179)(1+o(1))\log Y<.99\log Y$. Here $Y=4.5M^2$. This is not a run of consecutive integers.

### Price only the actual conflicts at the fourth slot

For a reached triple $a$ let $w(a)$ be the product of the three successive records and $D(a)$ the fourth-role candidates sharing a prime with any of its products. Every member of $D(a)$ is composite: the linear primes are distinct and rule 1 prevents any from dividing an anchor $Q$; a fourth prime $Q$ exceeds every linear prime and cannot divide any other $Q$ in $(4M^2,4.5M^2]$. Put
$$
 C_4(a)=16\sum_{k\in4}c_k-16\sum_{k\in D(a)} y_k .
$$
This is a **signed adjustment to the debit**, not a free omission. Since $\#D(a)\ll M/z$ and $|y_k|\ll L$, [C103 (70)](pass-103.md) gives $C_4(a)\ge(.799-o(1))16\sum_{k\in4}(\Pi_Tg)(Q_k)$, summing over candidates. Most importantly,
$$
 16\sum_{k\in4\setminus D(a)}y_k-C_4(a)=S_4 .
$$
Now impose all C109 quadratic and linear tests on the four positions, written $\mathcal J(a,k)$. With no start filter define
$$
 \boxed{\displaystyle
 \mathcal W_{\rm seq}=\sum_n\sum_a w(a)
    \left(16\!\sum_{\substack{k\in4\setminus D(a)\\\mathcal J(a,k)}}y_k-C_4(a)\right),
 \qquad
 |\mathcal W_{\rm seq}-\mathcal W|
 \le\epsilon\mathcal H+O_\epsilon(X^{1.0497+o(1)}M^2).}                    \tag{86}
$$

Indeed before imposing the final resonance tests the sum on each start is exactly $A_1A_2A_3 S_4$ by backward summation. This is also C110's **complete** sum with its original prices and both overrides, by its small-denominator argument. Restoring its exclusions costs at most $\epsilon\mathcal H$ plus the displayed power error after subdividing $\epsilon$, by C109–110: in particular restore the triple debit and exterior together. The new fourth-slot exclusions cost $\ll X^{.2748+o(1)}A_1A_2A_3$ per row by the insertion counts above. Apply Young with $A_j\le(S_n)_++E$, $E=L^2\sqrt{MB}$ from C107: $4(.2748)=1.0992<1.09972$ and $XE^4=X^{1.0497+o(1)}M^2$. This proves (86). By (84) the desired one-sided $X^{1.0498}M^2$ upper is equivalent for these two tests. It remains open. Coprimality is guaranteed within each evaluated tuple, not across all branches and not as statistical independence.

**Mutual checks.** C2 checked the retuned difference and determinant costs, full positive operator bound, and distinction between canonical and greedy projections. C1 checked the composite-only deletions, cyclic record scaling and run length, signed fourth-role debit, and cumulative power error. These are internal checks, not external validation.
