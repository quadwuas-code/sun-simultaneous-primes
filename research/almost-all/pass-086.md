# A086: Stress-test the two signed cutoffs against their own shape volumes

## A1. The old overlap test charges even successful pairs

In [A085](pass-085.md) notation put $Z=X_2-E_{12}$, $T$ the [A084](pass-084.md) mass on $i=2,j\le2$ whose smaller linear exponent $a\le t/2$ ($t=.16666$). Exact bookkeeping restores the enlargement dropped in A085 (1):
$$
 R-E_{12}=1-r_P-r_Q-\langle S\rangle/J_P+r_QJ_G/J_P
            +Z-\langle1_{i,j\le2}G^2\rangle/J_P+o(1).
$$
Indeed $H=1-r_P-r_Q+X_2+o(1)$ by both marginal evaluations. For equality at the tiny linear semiprime slot, repeat A085's tiny norm slot upper on $P$: for $w<p\le Y^\epsilon$, $\epsilon<.02$, the affine response of either root is $O(a+\delta_L)$; insert the $.08$ linear root omitting $p$ squared times that tag and $C(a+\delta_L)^2$. Its mixed levels $\epsilon+.16<1/3$, $.24998<1/4$ fit [A067](pass-067.md) and the coupled [A069](pass-069.md) estimate gives $O(\epsilon^2)+o(1)$. Other slots are A084's two-sided fixed bins.

For $a$ away from zero, A084 gives $G/F=.415(2-u)/(1+.185(1-u))+o(1)$, $u=\min(a/t,1)$, and $.415+o(1)$ on primes. Its square is $\ge.172225$ in the limit and $>.32466$ when $u\le1/2$. Send $\epsilon\downarrow0$. Hence
$$
 R-E_{12}\le.01658634+Z-.172225 X_2-.15243 T+o(1).
$$
Replay by rational arithmetic: $.0254252-(.660049524135-.606409192168)/6.068693<.01658634$ and $(.415\cdot1.5/1.0925)^2>.32466$. The handoff test forces $\liminf(Z-.172225 X_2-.15243 T)\ge.00000366$. It therefore requires **over 17.22%** genuine pairs among cap-two, even before the extra small-slot bill; the product-of-margins benchmark $1/(J_P J_Q r_P r_Q)<.08679$ is under half that. Thus this sufficient test would fail even under factorization with many prime pairs. This is a diagnostic, not an arithmetic independence claim or a disproof of the test.

## A2. Test the original debit, then pay for clipping on the same offsets

Keep [handoff 085](handoff-085.md)'s distinct $.499$ legal cell, ordinary means with $J_r$ **inside** the average, genuine prime $Q$, and $D=D_{23}+D_{46}$ unchanged. Write $x$ for the corresponding genuine prime-pair mean. On squarefree composite $P$ with least prime $\ge X^{.103}$ let $A$ count the **complementary** weight $1-W_P$ against the same prime $Q$: zero with no factor through $X^{.1635}$, one half with one, one with two or more. The latter were absent from $D$, not from the cell. There is no extra prime term in $A$.

For every $0\le\lambda\le1$,
$$
 \liminf(x+D+\lambda A)\ \ge\ (1-\lambda)M+\lambda B,\qquad
 M=2.494819696238,\quad B=4.812011956131.                     \tag{1}
$$
Indeed use [A084 A2](pass-084.md)'s first lower before deleting factors $4$ through $6$ for $M$. Without the marker the same first sieve gives $B$, the downward-rounded $2l(.3319/.103)/.3319$. For this second lower, $x+D+A$ is precisely the squarefree rough population; the single $.103$ term in A084's two-label cap bounds it by $36.732+o(1)$ per row. Thus [A082](pass-082.md)'s fixed-lift tail comparison applies to both. Take a convex combination. In particular (1) uses no restriction or assumption on failed rows.

Let $d_{23},d_{46},a$ be the corresponding **linear shape volume benchmarks**: $d=d_{23}+d_{46}$ integrates the actual marker, $a$ integrates its complement. These are values **before** prime conditioning on the norm, not assertions about $D,A$. For example, put $z=.103$, $y=.1635$; with [A084](pass-084.md)'s unordered volumes,
$$
 d_{23}=\sum_{j=2,3}\left(V_{j,y}(1)+\tfrac12\int_z^y V_{j-1,y}(1-v)\frac{dv}{v}\right),
 \qquad d+a=\sum_{j=2}^9V_{j,z}(1).
$$
Use $j=4,5,6$ for $d_{46}$. These volumes come from the actual unconditioned linear counts by taking modulus one in [A065](pass-065.md)'s direct switch (as in [A053](pass-053.md)): for $j\ge3$ take the smallest factor, exponent between $.103$ and $1/3+o(1)$, against the rest. Semiprimes use the A065 split. A finite partition of exponent boxes handles the marker, then refine. There are no ten-factor terms since $10z>1$. The normalization here is the linear one, i.e. integral divided by $LW\varphi(W)$ per fixed cell before imposing prime $Q$. Replacing a conditional mixed coefficient by this volume is **not** justified.

The outward intervals are
$$
 \begin{aligned}
 3.002778633&<d_{23}<3.003024461,\\
 3.227249640&<d<3.227559914,\\
 4.450808343&<d+a<4.451327573.
 \end{aligned}
$$
So even $D_{23}=d_{23}+o(1)$ would exceed $.69059$ by a factor of four, and $D=d+o(1)$ would exceed $2.494819$. The old sufficient conditions demand **depletion** relative to the product benchmark. This does not demonstrate either is false. At $\lambda=2/3$ even the interpolated lower in (1) is below the corresponding composite benchmark. But at $\lambda=3/4$ the genuine-pair implication survives some excess:
$$
 \boxed{\quad \limsup\big[(D-d)+.75(A-a)\big]\le.0873
                \quad\Longrightarrow\quad \liminf x>.000028 .\quad}
$$
At $\lambda=1$ the tolerated excess is $.3606$, giving $\liminf x>.000084$. In either case the individual upper cap gives positive ordinary row density with many genuine pairs, **not every row**. Neither signed estimate has been proved. The point is to keep the exact old debit visible and specify how much extra information on the clipping loss would make the new tests compatible with the benchmark.

### Outward replay

Use [A053](pass-053.md)'s code through the definition of volumes with the first line below and the order loop extended to range(2,10). Upper and lower bounds use the same sign on $d$ and $d+a$ in the convex combination.

~~~python
N,S,t,z,y=100000,10**12,33190,10300,16350
# A053
B=2*N*l[t*N//z]//t
assert (M,B)==(2494819696238,4812011956131)
p,q=volumes(False),volumes(True)
assert (sum(p[:2]),sum(q[:2]))==(3002778633156,3003024460366)
assert (sum(p),sum(q))==(3227249640346,3227559913310)
y=z
u,v=volumes(False),volumes(True)
assert (sum(u),sum(v))==(4450808343141,4451327572667)
assert M+2*B < sum(p)+2*sum(u)
assert M+3*B-sum(q)-3*sum(v)>4*87328*10**6
assert B-sum(v)>360684*10**6
~~~

**Mutual checks.** A2 checked A1's restored term, two-sided tiny-slot passage and ratio bounds. A1 checked A2's clipping partition, sieve and lift, volume intervals and signed tolerances. Both approve.

**Milestone 50/100 (+0).** Both original sufficient tests require more than the product benchmarks would give. The revised composite discrepancy is an open target, not a genuine-pair estimate.
