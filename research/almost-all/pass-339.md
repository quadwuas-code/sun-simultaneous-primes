# A339: Broad support forced by genuine offsetting mass and the remaining arithmetic failures

**R57 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [A338](pass-338.md). Separate classical comparisons; no new prescribed start.

## A1. What a substantial equal-mark negative payment would force on actual pairs

At each $m,f$ let $P_k,N_k$ be the positive and negative endpoint weights in [A335 (335.1)](pass-335.md), **including** the factors $b_1,b_0$, overlap of the negative intervals and the original $a_k$. Write $P=\sum_k P_k$, $N=\sum_k N_k$ locally. With $w=mf$, $G=G(z)$, $J=\log\ell$, put
$$
 C_*=\sum_{m,f}\min(P,N),\qquad
 R(\mathcal I)=\sum_{m,f}\frac{w}{H_s}
       \sum_{k'-k\in\mathcal I_{m,f}}P_k N_{k'} .
$$
These use only the genuine residual endpoints. If $C_*\gg M_n$, then **for every** choice at each mark of at most $X^{.48}$ lag intervals of total length at most $H_s/J^5$,
$$
 R(\mathcal I^c)\gg H_s G^2/J^2,\qquad
 R(\mathcal I)\ll H_s G^2/J^3 .
 \tag{339.1}
$$
This concerns the product of actual masses, not the amount assignable along a single matching: here the chosen intervals are much wider than in A338.

**Proof.** By Cauchy and A338's mark bound,
$$
 C_*^2\le\left(\sum_{m,f}1/w\right)\sum_{m,f}wPN
          \ll J^2 H_s R(\mathbb Z).
$$
To bound $R(\mathcal I)$ use [A337 (337.2)](pass-337.md) multiplied by $O(Lw/H_s)$ since $P_k N_{k'}\ll L(a_k+a_{k'})$ by the bounded multiplicities. The integer upper per shift did not need a short range, only $0<|s|\le H_s$. On a fixed ordered root pair, A338's average of $\mathfrak S(s)$ over the selected shifts costs
$$
 O(X^{.48}\ell^{42}+H_s/(wJ^5))=O(H_s/(wJ^5))
$$
since $w\le X^{.010+o(1)}$. Thus the main costs $O(G^2H_s/(wJ^5))$ per mark. Even summing over all $O(H_s/w)$ shifts in each root progression, the weighted rounding costs at most $X^{.20+o(1)}$ per mark, hence $X^{.21+o(1)}$ in all. Sum using A338 again, and subtract this bound on $R(\mathcal I)$ from the necessary lower for $R(\mathbb Z)$ to get (339.1).

On **all** lags the same upper gives only $R(\mathbb Z)\ll H_s G^2 J^2$. This allows (339.1); it does not prove that the actual negative mass is sufficient. The equal-mark test $C_*\ge\sum_{m,f}P-.0199M_n$ would suffice for (335.1), but is not necessary if surplus negatives at other marks may be used. No such lower is established.

## A2. Pay every repeated factor and internal gcd failure at the native fee

On [A338](pass-338.md)'s narrower surviving labels, remove the union where any of
$$
 P_{k'},\quad P_{l'},\quad x',\quad y'
$$
is not squarefree, two have a common factor, or either quadratic meets $n+1$. These are **genuine failures**: true candidates have both linear primes, both squarefree quadratics and [A291](pass-291.md)'s gcd tests. A prime $n+i$ cannot divide its own $n+i^2$, since it exceeds both $i$ and $i-1$. Count the union once. Its total absolute weight, even off-profile, is
$$
 \ll \#E\,HM X^{-.00010+o(1)}=o(D).                         \tag{339.A2}
$$
This concerns the second site internally, not another charge for any deletion between the two sites.

**Size of offending primes.** Except for $q',r'$, all four values have no factor through $B=X^{.0016}$: use A338, $U^{.85}\ge X^{.0041225}$ and $P^-(x')\ge\min(p',U^{1.12})$ with $p'\gg X^{.00198}$. The two exceptions occur just once in $y'$ by the fourth-cofactor cut; a positive $d_\rho$ prevents their dividing $x'$, either linear form or $n+1$. For fixed $n,h$, a common prime above $B$ between the quadratics must divide $4n+h^2$ since $0<|h|<B$. The linear pair cannot share one; a mixed pair forces a divisor of $n+(n+c)^2$ for $c=0,\pm h$. Including $n+1$ there are $O(1)$ possible primes, each costing $O(1+M/B)$ offsets.

**Squares.** Prime squares $s^2\mid P_i$ with $s>B$ cost in total $O(M/B+\sqrt X)$ offsets. For $s^2\mid n+i^2$ with $B<s\le X^{.5249}$, primes dividing $n$ force $s\mid i$ at cost $O(1+M/B)$ together. Others give at most two classes modulo $s^2$, costing $O(M/B+X^{.5249})$ together.

For larger $s$ write $n+i^2=b s^2$, $b\ll X^{.00022}$. Necessarily $s\nmid n$ since otherwise $s\mid i$ and $s^2\mid n$, whereas $s^2>n$. As in [A303](pass-303.md), $i/s\bmod n$ lies in at most $4^{\omega(n)}\sqrt b$ classes. Two solutions in one class have
$$
 n\mid i_1s_2-i_2s_1,\qquad
 |i_1s_2-i_2s_1|\le n|s_1-s_2|/(2M)<n
$$
since at fixed $b$ the function $\sqrt{(n+i^2)/b}$ is 1-Lipschitz on $V$. Thus they coincide. This tail costs $X^{.00033+o(1)}$ offsets. Sum over actual rows and lags using A335's anchor contraction and bounded label multiplicity to obtain (339.A2). The remaining squarefree composites, flags and missing marked layers are not paid.

**Mutual checks.** A2 checked A1's genuine equal-mark product, Cauchy lower, moving-window rounding and signed scope. A1 checked A2's nonzero cap exceptions, internal resultants, two square ranges, determinant and exact fee. Internal checks only. Signed: sun_r57_a1 and sun_r57_a2.
