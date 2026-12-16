# C348: Exact quintuple overlap and sharp marked outer estimates

**R58 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [C347](pass-347.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Collapse the overshooting quintuple boundary onto the quadruples

Use [C346](pass-346.md)'s $b_E=.52220-\log_X q-\sigma_E$ and write $L_E(v)$ for the **loss**, one minus its multiplier, or identically zero when $b_E\ge.501$. Compare [C347 (532)](pass-347.md)'s $S'$ to $-\sum_{\mathcal R_0:r>0}U_4C$ via [C345 (528)](pass-345.md). Only the last two orders need a boundary return. For each quadruple $E_4$ and fixed old monomial take $E_5=E_4\cup\{p\}$ for any additional new prime. On the divisor $d$ disjoint from $E_4$, with $v=\log_X d$, the exact combined loss multiplier on $\mu(d)W_{E_4}(v)$ before the common $-J$ and old coefficient is
\[
 -L_{E_4}(v)+\frac1r\sum_{p} L_{E_5}(v-1_{p\mid d}x_p).               \tag{534}
\]
Indeed C2's overlap observation assigns a fifth of the $5/r$ coefficient to each choice of $p$. Expand $W_{E_5}(u)=W_{E_4}(u)-W_{E_4}(u+x_p)$; in the second term put $d=pd'$ so the minus is absorbed in $\mu(d)$. Only squarefree divisors enter. The two placements never count the same $d$ twice for the same $p$.

When $v\ge b_{E_4}$ and $W_{E_4}(v)\ne0$ both losses are one since $b_{E_5}=b_{E_4}-x_p$. Thus (534) is $-4/r$, paid in absolute value by **one** quadruple loss. For $v<b_{E_4}$ keep the quadruple loss and pay the remaining terms separately. Consequently in units of $B$ the limiting absolute return is bounded above by
\[
 1.02 K_4 I_4+1.08 K_5 I_5 .
\]
Here $K_j$ is [C347](pass-347.md)'s bound. The $I_j$ integrate the old absolute monomial coefficients over their actual harmonic measures, the normalized $q$ measure and the following upper on the divisor-log integral:
\[
 \int L_E(v)\sum_{T\subseteq E} w_{1/2}(v+x_T)\,dv .
\]
Average over the new marks with their normalized measures or take the supremum in those logs for an upper. This is not the absolute value of a signed divisor sum being set equal to a continuous integral.

**Why both integer squares fit.** At order four use the upper square through $X^\alpha$ off $q,E_4,d$, radius $.0005$ in log, rounding exponent $\le.011+.008+2\beta+.501+.001<.52501$. At order five restrict **before rounding** to $v<b_{E_4}$, in each placement undoing $d=pd'$ when needed. The combined log of $q(\prod E_5)d'$ is below $.52220+.002$; $d'=d$ in the other placement. Radius $.000395$ therefore fits $.52499$. The five possible designated primes have total coefficient at most one. Only after rounding enlarge to the full displayed integral by summing the terms with and without the designated prime. Every contributing unforced log lies in $[.48,.501]$. Disjoint densities, repeated $q$ and uniform limiting integration are as in (532).

For either radius $R$, the excluded complete **dual** probability at $\alpha$ is at most
\[
 \exp\left(2\int_0^1(e^{1.5u}-1)\,du/u-1.5R/\alpha+o(1)\right).
\]
Use exponential Markov on the independent dual labels with probabilities $v_\ell$ as in [C335](pass-335.md); the prime limit near zero follows as in (522) and omitted primes do not enlarge this upper. The integral including the factor two is below $4.638$ by the same series. This gives excluded mass below $.010,.067$, respectively, so the reciprocal multipliers above suffice. Numerical boundary integration is next. No separate $.72B$ payment follows.

## C2. A true outer estimate for correlations between marked prime sets

Continue [C347 (533)](pass-347.md). In each amplitude $(U,R)$ keep also $|u-r|>Q_1=X^{.040}$ for every prime $u\mid U,r\mid R$. For $\lambda=(d,m)$ put
\[
 C_\lambda(U)=a_*(U)1_{d\mid U}
  \sum_{\substack{m\mid R\\\text{new distances hold}}}
       a_*(R)c(U-R)\mathfrak c^\circ(U-R).
\]
Use the same rule on $(W,T)$. For the empty label $0=(1,1)$, the [C343](pass-343.md) outer sum on $C_0$ differs from $D_1^*$ of [C346](pass-346.md) by $O(X^{.58493+\gamma+o(1)})$. More importantly, for **any** matrix $P$ on the nonempty labels of operator norm $\le X^{.075+o(1)}$, fixed across the outer sum,
\[
 \left|(V/X)^2\sum_{(U,W)\in\mathcal O} G(U,W)
    \sum_{\lambda,\lambda'\ne0}P_{\lambda,\lambda'}
             C_\lambda(U)\overline{C_{\lambda'}(W)}\right|
                       \ll X^{1.075+o(1)} .                            \tag{535}
\]
This fits the target because $.58493+\gamma>1.07501$. The matrix may correlate **different** prime sets, not just a common divisor.

**New distances.** For fixed $U$, after [C345](pass-345.md)'s rapid cut, a forbidden $R$ must have one of $O(Q_1)$ possible prime factors, so there are $O(Q_1 X^{1-\gamma+.00001}/N)$ such integers. A nonzero difference has $O(1)$ dyadic prime divisors, so the CRT cost is $O(S)$ there and $O(S^2)$ at equality. Each tuple occurs for boundedly many labels. Consequently for the deleted coefficient vector $J(U)$, including the empty label,
\[
 \|J(U)\|_2\le\|J(U)\|_1
  \ll X^{o(1)}(S^2+S Q_1 X^{1-\gamma+.00001}/N).
\]
The rapid tails remain arbitrary-power errors after summing all labels. By (525)'s full row bound,
\[
 (V/X)^2 M\sum_U\|J(U)\|_2^2
   \ll X^{.52501+1+.060+.080+.00002-2/3+o(1)}
   \ll X^{.999+o(1)} .
\]
For the empty label the original full row price is $.58501+\gamma$, so Cauchy with absolute row weights pays the mixed error even on $\mathcal O$.

**Sharp return.** On the other labels replace the coefficients of (533) by $C_\lambda$. The deleted terms cost $\ll X^{.999+o(1)}$ in that weighted square **after** integrating $z=t-t'$ against $d\nu(t)d\nu(t')$: at every modulation $y$, expand and use $G$ and the last row estimate. Thus the new weighted integrated square still costs $X^{1+o(1)}$.

First omit $(U,W)=1$. For the two intervals of allowed signed differences $I$ insert
\[
 1_I(U-W)=\int_{-X/2}^{X/2}e(y(U-W)/X)
      \left[X^{-1}\sum_{h\in I\cap\mathbb Z}e(-yh/X)\right]dy.
\]
The bracket is $O(1/(1+|y|))$ by the geometric sum. The matrix norm times the weighted square proves (535) here. Finally the pairs with nontrivial gcd have degree $O(1+X^{.52518}/N)$. By (523) as retained in (531), bounded multiplicity on the left, and the deletion bound,
$\sum_U\sum_{\lambda\ne0}|C_\lambda(U)|^2\ll S^2 X^{2+o(1)}/V$.
Thus their absolute outer cost after applying the matrix norm is at most exponent $.075+.52518-1/3+.060+\gamma$, smaller. This proves (535), not an unmarked estimate.

**Mutual checks.** C2 checked the designated-prime signs, high overlap, two placements, rounding and dual tails in (534). C1 checked the short distance counts, weighted sharp cut, matrix norm and coprime return in (535). No shared credit. Signed: sun_r58_c1 and sun_r58_c2.
