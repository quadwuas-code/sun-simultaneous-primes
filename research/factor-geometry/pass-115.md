# C115: Separated prime-composite correlations and sparse four-role samples

**55/100 (+0).** Near squares, the original projected energy is controlled exactly at its target scale by a lower bound on a mixed prime-composite sum. On the separate all-start test, one sparse four-role sample suffices at the rescaled threshold. Neither required bound is established.

## C1. A one-sided test between actual primes and presieved composites

Keep the original $f_*=1_\Omega B$ and $\Omega$ of [C112](pass-112.md). Use either the **original** $(P,D)=(P_V,X^{.305})$ or $(P^\sharp,(5X)^{1/3})$. The first sieve level has been reduced to allow a further presieve. With [C114](pass-114.md)'s positive stopping rule at this $D$, put
$$
 w(m)=w_+(m)1_{P^-(m)>L^2},\qquad
 u_j(\xi)=1_\Omega(\xi)e(-j\xi),\qquad
 C_{pm}=\langle P u_p,P u_m\rangle
$$
using the inner product linear in the first variable. The **same actual clipping** occurs on both exponentials, without recomputing the mask on composite data. $C_{pm}$ need not be real or nonnegative.

Take primes $p$ and composites $m$ in $(X,5X)$ with $(p,m)=1$ satisfying, for every nonzero integer pair $(a,b)$ with $|a|,|b|\le X^{.09}$,
$$
                          |ap+bm|> X^{.37}.
$$
On these pairs define
$$
 \mathcal L_P=\Re\sum_{p,m}
   v(p/X)\overline{v(m/X)}(\log p)(\log m)\,w(m)\,C_{pm}.
$$
We obtain
$$
 \boxed{\displaystyle
 \big|\mathcal L_P+\|P f_*\|_2^2\big|
   \le\epsilon\|P f_*\|_2^2+O_\epsilon(X^{.99412+o(1)}) .}                 \tag{93}
$$
Consequently the **lower** $\mathcal L_P\ge -O(X^{.995})$ is equivalent to the corresponding energy upper. No prime-prime pair or shared prime divisor needs to be estimated in that lower. This is not a new independence relation: the mask is still determined by the genuine prime spectrum.

### Spend a small part of the level on removing all small factors

Write $E=X^{.012}$ and
$$
 \lambda(m)=\sum_{\substack{e\mid m,\ e\le E\\q\mid e\ \Rightarrow\ q\le L^2\ \text{for primes }q}}\mu(e).
$$
This equals $1_{P^-(m)>L^2}$ unless the product of the distinct prime divisors through $L^2$ exceeds $E$. The number of exceptional $m\le5X$ is
$$
 \ll X E^{-.49}\prod_{q\le L^2,\ q\ {\rm prime}}(1+q^{-.51})
 \le X^{.99412+o(1)} .
$$
Indeed sum $X/e$ over larger squarefree products, insert $(e/E)^{.49}$, and use $\sum_{j\le L^2}j^{-.51}=O(L^{.98})=o(L)$.

Multiply C114's expanded side by $\lambda(m)$. On replacing it by the exact presieve, primes on our support are unaffected and the composite multiplicities become precisely $w(m)$. Errors have size $X^{o(1)}$ per exceptional integer by divisors even with the log weight. Thus their transform has squared norm $\ll X^{.99412+o(1)}$ by Parseval, also after masking and projection.

Before this replacement the expanded side uses smooth multiples of $[e,d]\le ED$, where $[e,d]$ denotes lcm. The coefficient per modulus is $X^{o(1)}$ by divisors. For the first choice $ED=X^{.317}$, so C114's off-$\mathfrak D$ argument saves arbitrarily many powers. For the second choice $ED=5^{1/3}X^{.345333\ldots}$, take arcs through $ED$ of radius $C X^{-.996}$. Outside them summation by parts still saves arbitrarily many powers, since $(X/[e,d])\|[e,d]\xi\|\gg X^{.004}$. Their per-packet measure is
$$
 \ll X^{-.996}(ED+(ED)^2/h)\ll X^{-.545}.
$$
The expanded transform has squared norm $\ll X^{1+o(1)}$ by divisors. Thus [C111 (85a)](pass-111.md) and its projection consequence give canonical energy $\ll X^{.993+o(1)}$ from these arcs. We have proved in both cases, for $G=\sum_m v(m/X)(\log m)w(m)u_m$,
$$
                     \|P(f_*+G)\|_2^2\ll X^{.99412+o(1)} .
$$
In the first case C114's rough branch has at most six factors since $7(.305/2)>1$. In the second it has at most five. The separate stop branch is **not** covered by those caps.

### Delete close rational ratios by the trace, not by prime density

By Parseval on each orthonormal basis vector and [C110 (83)](pass-110.md), [C111](pass-111.md),
$$
 \sum_{j\in\mathbb Z} C_{jj}
     =\sum_{b\ {\rm basis\ of\ range}(P)}\|1_\Omega b\|_2^2
     \le\operatorname{rank}P\ll X^{.525+o(1)},\qquad
 2|C_{pm}|\le C_{pp}+C_{mm}.
$$
A failed linear test needs both coefficients nonzero. For fixed $p$ sum $O(1+X^{.37}/|b|)$ over the coefficient pairs to get $\ll X^{.46+o(1)}$ bad $m$. The same bound holds at fixed $m$. Any gcd failure already has $m=jp$ with $j\le5$, covered by the test. Thus these pairs cost at most $X^{.985+o(1)}$ absolutely. Before deletion the sum is $\Re\langle P f_*,P G\rangle$. Apply Cauchy against $P(f_*+G)$ and Young's inequality to prove (93).

The open lower would suffice by [C110 (83a)](pass-110.md), retaining the output restriction $1_{\mathfrak M_*}$ and no post-projection input mask. Neither the trace nor the multiplicities prove the needed sign. This concerns the first $X^{.24}$ neighborhoods of most squares and does not certify the square itself.

## C2. A separated sparse test with the natural fourth-moment error

Put $b=\lceil X^{.02485}\rceil$ (C107's block length), $N=M/b\asymp X^{.50016}$ and $\kappa=64b$. Each [C107](pass-107.md) split admits a family of $4b$ fixed subcollections, each with four roles. Every original role offset occurs in exactly one member of this family. **Within a member**, even within any one role, distinct offsets have distance $>b$. There are $O(N)$ integer offsets in total per member, scattered over the **original** window $2M<k\le2.1M$. This does not shorten the witness range.

Recompute the [C112](pass-112.md) averaged records, [C113](pass-113.md) prices and [C114](pass-114.md) divisor coefficients on a member alone. Use the same raw candidates, $x,y,c$ and suppression, but **replace 16 by one throughout** this sparse test. Thus $S_j^\circ=\sum_{k\in j}x_k$, $A_j^\circ=(S_j^\circ)_+$ and $C_4^\circ=\sum_{k\in4}c_k$. Use $A_j^\circ$ in the definition of $r'$ in C113; denote the product of the three resulting entries by $w^\circ(a)$. Write $B,J$ for C113's admissible triples and quadruples, and $t_{4,0}^\circ$ for (92) recomputed with these sparse measures at the **same** $D_0=X^{.2502}$. Define
$$
 \mathcal W_{\rm s}=\sum_n\left(
     \sum_{J(a,k)}w^\circ(a)t_{4,0}^\circ(k)y_k
         - C_4^\circ\sum_{a\in B}w^\circ(a)\right)
$$
over **all** starts, evaluating the displayed tuples only on actual candidates, with zero contribution when a training total $A_j^\circ$ vanishes. For every fixed $\epsilon>0$, each member of a single certified family satisfies
$$
 \boxed{\displaystyle
 \left|\mathcal W_{\rm s}-\frac{\mathcal H}{\kappa^4}\right|
 \le\epsilon\frac{\mathcal H}{\kappa^4}
          +O_\epsilon(XN^2 L^8),\qquad
 \mathcal H=\sum_n(S_n)_+^4 .}                                               \tag{94}
$$
In particular the incoming [C110 (84)](pass-110.md) one-sided upper is equivalent to
$$
                  \mathcal W_{\rm s}\ll X^{1.0001}N^2                       \tag{94a}
$$
for even **one** certified member per shell, since $X^{1.0498} M^2/\kappa^4\asymp X^{1.0001}N^2$. Unlike [C097](pass-097.md)'s polylogarithmic lists, this preserves the full signed fourth-moment budget. On a missing row C096 gives $S_n/\kappa\gg N\log L/L^3$, and $N^2/X^{1.0001}\asymp X^{.00022}$. The strict margin survives. No bound (94a) is proved.

### One family for the arithmetic data and all insertion counts

Use independent uniform bits $u_i$ at the original consecutive blocks, including an extra bit at the end. For each $s,t\bmod2$ retain a previously assigned block $i$ only when
$$
   (u_i+si+t,\ u_{i+1}+s(i+1)+t)=(0,1)\pmod2 .
$$
This selects each assigned block for exactly one pair and never selects neighbors together. In each block independently permute its $b$ positions, padding the last block with dummy zeros. The member indexed by $(s,t,r)$ uses position of rank $1\le r\le b$ in each selected block, dropping dummies. This gives the partition and separation above.

For each member the assigned positions of an original role have inclusion probability $1/(4b)$, with independent block contributions within either parity of block index. As in C107, with probability tending to one, simultaneously for every start, role and member,
$$
      |S_j^\circ-S_n/\kappa|\ll L^2\sqrt N,\qquad
      \#\{\text{candidates in the sparse role}\}\gg N/L^3 .                 \tag{94b}
$$
Indeed the fluctuations for signed sums and counts about their conditional means given the C107 split exceed $L^2\sqrt N$ with probability $\ll e^{-cL^2}$ by the two parity groups, $O(N)$ blocks and $O(L)$ ranges. C107 already bounds the differences of the means from the full totals divided by $\kappa$ by $O(L^2\sqrt{Mb}/b)$.

Simultaneously require the following for each original role. A specified set of $F$ of its integer offsets contributes $O(L+F/b)$ positions to any member. Require this only for the polynomially many sets below, on all starts:

* $d\mid Q_k$ for squarefree $d\le Y=4.5M^2$, or $p\mid P_k$ for a prime $p\le Y$;
* the integer-divisor exclusion of C111 rule 1;
* the forbidden insertions for each C109 quadratic or linear test **with the inserted coefficient nonzero**, at each fixed choice of zero to three other offsets. Here the set includes all allowed coefficient witnesses of that test.

The claim follows even conditioning on the bits: independent choices across selected blocks have total mean $\le F/b$, so the exponential moment at one is $\le\exp((e-1)F/b)$. Take a sufficiently large constant in the count and sum the tail bounds over all tests. These requirements and (94b) certify the family. No independence of prime outcomes was used.

### Check every price after sampling

On the sparse population (88) now has normalized ceiling $\ll L^4/N$, by its same block-swap argument with $\gg N/L^3$ candidates and raw scaling one. The training singleton exclusions and the final fourth-position exclusions each cost at most $X^{.24995+o(1)}$ positions at fixed other offsets by the certified sets, since $.2748-.02485=.24995$. The sparse role has $\ll X^{o(1)}(1+N/d)$ solutions to $d\mid Q_k$ for squarefree $d\le Y$ by the quadratic root count and the same certificate. Thus the one-coordinate forbidden probabilities of (90) are still $\ll X^{-1/2200000+o(1)}$: each shared prime is $>z$ and the candidate products have boundedly many factors. C113's contraction applies with the fourth measure uniform on all sparse integer offsets in that role. Its complete signed identity is now $A_1^\circ A_2^\circ A_3^\circ S_4^\circ$. C114's (92a) applies with $1/N$ instead of $1/M$ by the sparse divisor count and the same bounded induction. Thus truncation costs $X^{o(1)}N/D_0=X^{.24996+o(1)}$ per triple before its weight. All evaluated quadruples still have pairwise coprime products.

Put $V=(S_n)_+/\kappa+L^2\sqrt N$. The two last costs on a start together are $\ll X^{.24996+o(1)} V^3$ because the triple mass is exactly the product of the three positive totals. By (94b) the complete signed identity differs from $(S_n)_+^4/\kappa^4$ by $O(L^2\sqrt N\,V^3)$: if an anchor product is nonzero then $S_n/\kappa\ge-O(L^2\sqrt N)$, and otherwise the positive part is itself $O(L^2\sqrt N)$. Since $.24996<.25008$, Young's inequality pays both errors by $\epsilon(S_n)_+^4/\kappa^4+O_\epsilon(N^2L^8)$. This proves (94). The construction is existential, the support and masks are real, and the arithmetic obstacle in the signed test remains.

**Mutual checks.** C2 checked the smooth-divisor exceptional count, common modulus and arc budgets, trace and lower sign. C1 checked partition probabilities, sparse insertion sets, recomputed divisor prices and the fourth-moment normalization. Council and handoff follow separately. These are internal checks, not external validation.
