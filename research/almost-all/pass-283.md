# A283: Absolute marked tests and a true adverse native subgraph

**R52 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A282](pass-282.md), [Council 280](handoff-280.md). Classical comparisons on the two original, separate populations. No designated unresolved start is certified.

## A1. Absolute control over the family of small marked signed sums

Keep [A281](pass-281.md)'s guarded short population, real $x,a_k,\mathcal R,b,M_n$ and small-$J_n$ test. Put
$$
 D=\exp(U-\ell^{7/2}),\qquad \ell=\log L,
 \quad B_n(d)=\sum_{\substack{k\in\mathcal R,\ \Omega(x)\ge5\\d\mid x}}a_k b(x).
$$
For a prime $w<q\le D$ define the true nonnegative cost
$$
 F_n(q)=\sum_{\substack{k\in\mathcal R,\ \Omega(x)=4,\ p\le Z\\ q\mid x}}a_k
                 \#\{f\mid x/q:f\text{ prime},\ Z/q<f\le Z\};
$$
set $F_n(d)=0$ otherwise. For every fixed $C\ge0$,
$$
 \sum_{\substack{1<d\le D,\ P^-(d)>w}}^{\rm sf}
  \tau(d)^C\left|B_n(d)+F_n(d)\right|\ll_C H_s/L^{1.95}=o(M_n).        \tag{283.1}
$$
Thus for **every** set of coefficients $|\beta_d|\le\tau(d)^C$, even chosen after seeing this row, the marked part with $\Omega(d)\ge2$ cancels at the required scale. The weights act on incidences $d\mid x$, not once on their union. The range extends beyond [A282](pass-282.md)'s two-small-prime mask.

**Proof.** Before separating arities the left side with $B_n(d)+F_n(d)$ replaced by $\sum_{k\in\mathcal R,\ d\mid x} a_k A_Z(x)$ is $O_{A,C}(H_s L^{-A})$ for any fixed $A$. Omit squarefreeness of $x$ first. Use [A279](pass-279.md)'s inclusion-exclusion through $w$ with order $h=2\lceil C_{A,C}\ell\rceil$, including the first omitted term. Write $e$ for its squarefree label and $v\le Z$ for the divisor of $A_Z$. All resulting moduli $[de,v]$ are squarefree and at most $D w^{h+1} Z\le R$ since $(d,e)=1$. The sum of error coefficients at a fixed modulus $r$ is at most $\tau(r)^{C+3}$; [A280](pass-280.md)'s extension of (277.1) pays it. The complete main of each retained pair $d,e$, before the inclusion-exclusion sign and divided by $I$, is
$$
 g_{de}\sum_{f\mid de}\mu(f)
          \sum_{\substack{v'\le Z/f\\(v',de)=1}}^{\rm sf}\mu(v')g_{v'}.
$$
The last sum is $O(e^{-c\sqrt{L/\ell^2}})$ by the harmonic estimate in A279 ($de=X^{o(1)}$). Summing after absolute values costs only $L^{O_C(1)}$, by the Euler products for $g_d\tau(d)^{C+1}$ and $g_e\tau(e)$. For the first omitted label take absolute values even over $v$; its total normalized cost is
$$
 \ll L^{O_C(1)}
 \frac{(2\sum_{q\le w,\ q\ {\rm prime}}g_q)^{h+1}}{(h+1)!}.
$$
Choosing $C_{A,C}$ large gives the claim here.

For squarefree restoration the **joint** absolute site multiplier is at most $2^{(C+2)\omega(x)}$. Its weighted second moment is $\ll_C H_s L^{O_C(1)}$: the product $r$ of the smallest $\lfloor\omega(x)/3\rfloor$ distinct primes satisfies $r\le(4X)^{1/3}$, and the square of the multiplier is $\ll_C 2^{6(C+2)\omega(r)}$. Sum this over all such divisor possibilities using (277.1). Cauchy now pays [A280](pass-280.md)'s actual bad-offset cost against the unexpanded rough test.

Finally $D^2 Z^2<X$. On $p\le Z$ every marked site of at most four factors therefore has exactly four factors and only one prime at most $D$, so the A282 calculation gives precisely $F_n(q)$. On $p>Z$ there is no marked prime output, the $m\le Z$ composites have coefficient zero and all other low arities together cost $O_C(E_n)$ even with these multiplicities. This proves (283.1). The prime marks retain their literal costs; in particular (283.1) cannot be applied at $d=1$ or turned into an upper on their sum. The unmarked signed remainder and the separate high-$J_n$ branch stay open.

## A2. A true adverse self-interaction, without a progression approximation

Keep [A281](pass-281.md)'s entire actual native graph and $\mathcal P-\mathcal D$. Set $a(l)=\sum_{s\mid y,\ s\le Y}\mu(s)$, $Y=X^{.104}$. The coefficient $c(k)=C_{Z,I}(x)/2$ of [Council 280](handoff-280.md) is an integer independent of the other endpoint: every admissible $r=pd$ has $u=x/r\ll X^{.52402}<Z$. On unflagged edges the exact sum in question is therefore
$$
 4\sum_{n\in E}\sum_{k,l} w_h\log x\,c(k)(K\lambda-\log y\,a(l)),
 \qquad w_h=1-|h|/H.                                                \tag{283.A2}
$$
No substitution of the limiting constant from [A282](pass-282.md) is made.

Let $T_n$ here denote the subset of the true $\mathcal C_n$ with an admissible decomposition $x=pdu$ having $p>Y$, $\Omega(x)$ odd and **at least one** of $d,u$ prime. Write $t_n=\#T_n$. Then $a(k)=1$ and $c(k)=-1$ at every such vertex. Indeed the largest prime $q$ of $x$ is one side: $q=u$ if $u$ is prime since $d<u$; otherwise $d$ is prime and $u<pd$, so every prime factor of composite $u$ is $<d$ and $q=d$. Every divisor containing $q$ except $q$ itself is at least $pd=r$; every divisor avoiding $q$ divides $x/q$ and if proper is at most $x/(qp)\le u$, whereas $x/q\ge r$. Thus there is no divisor in $(u,r)$, in particular no possible A279 flag at this vertex. The partition is unique: in any other partition of $x/p$ the side containing $q$ must equal $q$ since a larger one would exceed $Z$. Both sides have odd arity. This includes every nonzero $c(k)$ with $p>X^{.18}$: $d\le X^{.54}/p<p^2$ forces $d$ prime and $u<p^3$ forces $u$ prime when odd.

Let $S_n$ be the **original** contribution of $T_n\times T_n$ to (283.A2). Then
$$
 S_n\ge 3 L^2\max\left(0,\frac{H t_n^2}{N+H-1}-(2\sqrt H+O(1))t_n\right).
$$
In fact each allowed term is at least $3L^2w_h$ eventually. Slide the length-$H$ counts as in [A271](pass-271.md); at most $2\sqrt H+O(1)$ close or incompatible partners per vertex are lost since primes dividing $P_k Q_k$ exceed $2H$ and the number of them is bounded. No extra edge is lost to a flag here. If $t_n\ge 5N/\sqrt H$, this yields $S_n\ge L^2 H t_n^2/N$, asymptotically larger than the entire row budget since $H\lambda^2\to0$.

This is a lower bound on a real **positive** sublist, not a claim that such occupancy holds. With $R$ the exact remaining sum, the open upper is $R\le .01K^2 H\lambda^2\sum_E C_n^2/N-\sum_E S_n$. Compensation between rows or other signs is allowed. No actual unresolved row or lower on $t_n$ is assumed.

**Mutual checks.** A2 checked A1's marked support, absolute summation, rough restoration and four-factor correction. A1 checked A2's cofactor bounds, largest-prime cases, divisor gap and retained pair floor. Internal checks only. Signed: sun_r52_a1 and sun_r52_a2.
