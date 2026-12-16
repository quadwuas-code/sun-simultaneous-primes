# C233: Cover visible products and steer a second rectangle

**R45 Persistent. 55/100 (+0) on every-start prime pairs.** C1 limits the covering test to a fixed list of phase products while allowing hidden data to choose the proof observations. C2 uses radial separation to reduce the price of the bad directions. Both are classical; neither gives pairs at every start.

## C1. Only the conductors of short phase products need covering

In [C232 (327)](pass-232.md) one can replace the full combined moduli by a part visible to a **fixed finite list of characters and products**. One may also let hidden data choose the auxiliary tree. More precisely, fix the auxiliary depth and a sufficiently large $r$. There are a fixed $K$ and a sufficiently small fixed mark threshold for the following classical version, with the same conclusion, sector, terminal ceiling, earlier budgets and actual charges.

In C231's reference lcm choose any divisor $W$ containing the first $K$ primitive conductors of the dyad, in the sense of divisibility. Write
$$
 \mathcal P_K=\{z_1^{a_1}\cdots z_K^{a_K}:a_i\in\mathbb Z,\ |a_i|\le K\},
 \qquad U_K(m)=[\,c(P): P\in\mathcal P_K,\ c(P)\mid m\,]
$$
using [C226](pass-226.md)'s bare phases and lcm notation. On each row-band and cell fix [C224](pass-224.md)'s reference tape: the entire legal offset and all larger-factor digits outside $W$. **For each tape** choose a separate fixed-depth nested auxiliary tree observing the unit modulo divisors of $W$ at most $D$. After its final answer at $e$, split compatible marked leaves into at most $c_0r^2$ groups. In each group require
$$
 \boxed{\qquad [U_K([e,d_1]),\ldots,U_K([e,d_t])]\le D^{10}
                         \quad(t\le2r).\qquad} \tag{329}
$$
One may leave uncovered marks of total reference probability at most $r^{-2}$ per row-band and cell, averaging the tape **and** visible digits. The condition is automatic from (327) for $W$ the entire reference modulus and the old choices, since the offset on the tape permits every joint query via the forced first factor. But a divisor of $W$ does not automatically occur in (329).

### Why the order of choices works

If the uniform marked-debit bound of C232 (plus $O(r^{-2})$ for exceptions) fails with fixed positive slack for every finite cutoff and sufficiently small threshold, take a violating sequence with $K\to\infty$, $\kappa\downarrow0$, $X\to\infty$. Thus every **fixed** phase polynomial required in the limit proof is eventually on the visible unit; no conductor or cardinality estimate involving the entire growing list will enter the signed comparison.

Given a tape, a tested leaf at $d$ is empty or fixes one visible cylinder at $u=(d,W)$. On a compatible mark $F_u\le\kappa+o(1)$ uniformly by C208's summable rank bound: the first $K$ membership bits coincide for $u,d$. Splitting by the auxiliary answer now gives classes at $[e,u]$ with uniformly vanishing density by C231's lift. Given the auxiliary path use C232's profiles for the grouped visible indicator, extending by ignoring all invisible digits. Every active monomial of a fixed C226 kernel has conductor dividing some $[e,u]$ and hence dividing $U_K([e,d])$ eventually. Therefore the stabilized product bounds, conditional prime costs and transfer in C232 remain valid. Prefix laws are taken over the reference tape as well, independently of the visible unit before questioning. For every fixed phase test the finite conditional laws agree with the full class laws once its coordinates are visible; this gives the same limiting identities.

### No extra digit at a hit

At an actual marked hit sample the tape by its **reference distribution conditional on the tested terminal answer**, then evaluate its auxiliary choices on the actual visible unit. The tape weights are constants on this answer. With the reference in place of the hit the same sampling recovers exactly the joint law needed on the tape and visible unit: conditional on that leaf these coordinates are independent by CRT and the digit splitting. Thus the reference main term in C232 is unchanged, and the exceptional contribution is $O(r^{-2})$ by (325). For the hit marginal and the comparison, average the tested weights over these conditional tapes at fixed $d,e$. They remain bounded functions of the pair modulo $[d,e]$; on each pair the sum of tape probabilities is at most one. The comparator uses only its own policy as before. This retains the $D^{13}$ product bound with no factor for tape count. On the common prime side the augmented hit mass still projects to at most the original hit mass for each group. Now C232's limiting argument contradicts the fixed slack. Choose the slack of order $r^{-2}$ in the total, then finish with the same charges. This is not a claim of uniformity in growing auxiliary depth or removal of (329).

## C2. A second thin rectangle and a smaller planar price

Use [C232](pass-232.md)'s long radial first differences on $D_2>0$, but instead of its second disk take all lattice points of a **second** rectangle, along the box-center radius, with dimensions $X^{2\delta+\rho}/L$ and $X^{2\delta-\rho}/L$. Here $\rho=3j+\eta$, $\eta>0$ is a new exponent unrelated to the strip parameter, and $2\delta>\rho$ with slack. This choice is fixed **before** second Cauchy. Its count is $\gg X^{4\delta}$ by the same cell comparison as [C226](pass-226.md). Its diagonal and inverse first moment relative to the longer side are paid there as for the first rectangle. Write
$$
 t'=t+\rho,\quad u'=u-\rho/2,\quad v'=v-\rho/2,\quad P'=P+\rho,\qquad
 p=P-3\eta>0,\quad A'=\max(2p+3j,D_2+3\rho).
$$
Assume the three-grid and perturbation conditions in [C225](pass-225.md) with these primed exponents and $\lambda=X^{-A'}$, except for the complementary angular costs, and assume $2\delta+2\eta\ge P$, $2\delta\ge D_2+2\rho$. Then on the complement of [C224 (313)](pass-224.md)'s region the two area costs after averaging over second differences are
$$
 \boxed{\begin{aligned}
 &\ll X^{-2u'}(X^{2\rho-A'}+X^{-2\delta+\rho}),\\
 &\ll X^{-u'-v'}X^{-2\rho+3j}
             (X^{-2\rho+6j-p}+X^{-2\delta-\rho+3j}),
 \end{aligned}\qquad\text{both }\ll X^{-4\delta}.} \tag{330}
$$

Indeed, on the part with planar determinant bounded below by a small constant, the limiting linear factor is $O(X^{-A'})$ by C225. Count its arcs in the longer-side disk using [C207](pass-207.md), normalizing by the **rectangle** count. This gives the first line. On the rest the limiting planar determinant is $O(X^{-A'}m^{-3})=O(X^{-2p})$ by the mixed fallback, so the angular length is $O(X^{-p})$. Crucially all these directions are separated from the box-center radius modulo sign by $\gg m^3$: at the current radius the planar block is uniformly invertible by [C219](pass-219.md)'s radial test, and its norm variation per unit angle is $O(m^{-3})$ by [C222](pass-222.md). Choose $c_*$ sufficiently small. Thus the second difference has length $\ll X^{2\delta-\rho+3j}/L$. Apply C207 on **this shorter disk** and retain also the relative length factor $O(X^{-2\rho+3j})$ in $\theta\theta_d$ from $Z^2=TM_*$. This gives the second line. As in C225 the angular bounds are at each point in a common enlarged box with slack for polynomial approximation; they are not credited against inverse terms. The new displacement and simultaneous margins still require a check.

**Mutual checks.** C2 checked visible projection, conditional tape laws, lcm bounds and limiting choices. C1 checked the rectangle counts, radial separation, angular and relative-length savings and all four area exponents. Internal only. Signed: sun_r45_c1 and sun_r45_c2.
