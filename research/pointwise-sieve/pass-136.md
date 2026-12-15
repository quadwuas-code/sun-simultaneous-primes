# B136: An oriented determinant box and low start degree on the high-order tail

**R26. Team B 45/100 (+0).** The high-half comparison has a new counting level, not yet a sieve bound. The short comparison pays one further projection, not the whole trace.

## B1. Replace the oriented divisor test by one level on the whole determinant

For the [135 handoff](handoff-135.md)'s (H), use $X<n\le2X$, $P=n+k$, $Q=n+k^2=ab$, $n/2<k\le n$ and $a\le b$. We change the **upper** sieve, not the bill. Put $X^{.999}\le A\le3X$, $A\le a<2A$. Following the determinant viewpoint of [Grimmelt and Merikoski, Sec. 1.2](https://arxiv.org/pdf/2505.00493#page=4), write
$$
 \begin{pmatrix}a&k\\ k&b\end{pmatrix}
       =g^t Fg,\quad g=\begin{pmatrix}u&r\\v&s\end{pmatrix}\in{\rm SL}_2(\mathbb Z),
 \qquad F=\begin{pmatrix}\alpha&\beta\\\beta&\delta\end{pmatrix},
 \quad 2|\beta|\le\alpha\le\delta,\quad\det F=n .
$$
Indeed choose a shortest primitive first vector in the positive form, complete to determinant one and shear the second vector. For prime $a,b$ the matrix is primitive (if equal, $0<k<a$); thus keep only $F$ with $\gcd(\alpha,\beta,\delta)=1$. No uniqueness is required for an upper bound.

Set $U=5\sqrt{A/\alpha}$, $V=5\sqrt{A\alpha/n}$, $T=20X/A$. We count in the enlargement
$$
                |u|\le U,\qquad 1\le v\le V,\qquad |s|\le Tv.          \tag{A1}
$$
Indeed $a=\alpha(u+\beta v/\alpha)^2+nv^2/\alpha$, $\alpha\le2\sqrt{n/3}$. The case $v=0$ would give $a=\alpha$, impossible; negate $g$ for $v>0$. Finally $s/v=k/a+(\alpha u+\beta v)/(av)$, with $|\alpha u+\beta v|\le\sqrt{\alpha a}$. This proves coverage.

For $V\ge X^{.1}$, every squarefree $d\le X^{.001}$ and **each** $g_0\in G_d={\rm SL}_2(\mathbb Z/d)$, the number in (A1) congruent to $g_0$ is
$$
 \boxed{\displaystyle \frac{4UTV}{\zeta(2)|G_d|}+O(d^2 X^{.451}).}      \tag{A2}
$$
In particular the orientation of $k$ in $P$, as well as both factors, is visible. The enlargement is independent of $d$. This is an elementary discrepancy estimate for these boxes, not a twisted version of the general Type I$_2$ theorem.

### Incomplete inverse graph including the ramified part of the level

Write the four prescribed residues with subscripts zero. For each $v\equiv v_0\bmod d$ let $j=(v,d)$, $c=d/j$, $M=vj$, so $(c,M)=1$. Require $u,s$ in their respective classes modulo $c$, and
$$
       us\equiv1+vr_0\pmod M,\qquad u\equiv u_0\pmod j .
$$
These conditions are equivalent to all the remaining restrictions: $u$ is a unit at $j$ so $s$ there is forced, and $r=(us-1)/v$ is forced at $c$ since $(v,c)=1$. The right side of the product congruence is a unit modulo $M$.

In each of the two classes modulo $c$ take the corresponding interval of progression indices and Fourier complete modulo $M$. The constant term has $\varphi(M)/\varphi(j)$ points on the complete inverse graph. Thus the main term, replacing interval lengths by $2U/c,2Tv/c$, is
$$
 \frac{4UT}{d^2}\prod_{p\mid v,\ p\nmid d}(1-1/p),
$$
with rounding error $O(1+U/v+T)$ by $\varphi(M)\le M$. The nonconstant terms cost
$$
              \ll d^2 X^{o(1)} v^{1/2}(1+U/v+T).
$$
In detail, expand the last restriction modulo $j$ in additive characters. At Fourier indices $h,l$ for the two intervals one has Kloosterman sums modulo $M$ with linear coefficient $h\bar c$ shifted by a multiple of $v$, inverse coefficient $l\bar c(1+vr_0)$, up to signs and scalar phases. The [classical Weil bound](https://arxiv.org/pdf/1609.06097#page=6) gives $\ll X^{o(1)}j\sqrt{v}\,(h,l,v)^{1/2}$, also when one coefficient vanishes by the Ramanujan sum formula (and trivially if both do). A nonzero centered index costs $O(1/|h|)$ or $O(1/|l|)$ in the normalized interval transform. For at least one such index the gcd factor is summable at $X^{o(1)}$ cost by $\sum_{e\mid v}e^{1/2}/e\le\tau(v)$. A zero index costs $O(1+U/v)$ or $O(1+T)$, never both.

Sum errors over $v\le V$, using $U\gg V$, $T\gg1$, $UTV\asymp X^{1/2}$, to get $\ll d^2 X^{o(1)}UTV/\sqrt V$. The main term sums the product over the prescribed progression to
$$
   \frac Vd\prod_{p\nmid d}(1-p^{-2})+O(\log(2V))
$$
by expanding $\sum_{e\mid v,(e,d)=1}\mu(e)/e$. Since $|G_d|=d^3\prod_{p\mid d}(1-p^{-2})$, this proves (A2).

### Cusp cost and remaining prices

The number of reduced matrices with $\alpha\le B$ is $\ll B X^{o(1)}$: count roots of $\beta^2\equiv-n\bmod\alpha$ by $\ll\tau(\alpha)^{O(1)}(\alpha,n)^{1/2}$ via prime powers, then sum by divisors of $n$. If $V<X^{.1}$, then $\alpha\ll X^{.201}$. Each such form costs $O(UTV)$ in (A1) simply by fixing $u,v$ and counting $s$ in a single class modulo $v$ when $(u,v)=1$. Thus the entire cusp costs $\ll X^{.701+o(1)}$ per dyadic range, before log weights. The remaining tasks are the three-prime local factors on (A2) and **the number of forms relative to the start density** $S_*(n)$; the crude $X^{1/2+o(1)}$ count of forms is not enough for (H).

## B2. Pay low **start** degree even when the input order has many primes

Use [B135 (B)](pass-135.md), now with precisely the complementary $V_p=G_p^{>d}$: the quadratic input order $q$ has $p\mid q$, $\omega(q)>d$. Keep $F-F_p$, $d=\lfloor\exp(\sqrt{\log L})\rfloor$, $y=\exp(\exp(2\sqrt{\log L}))$, $\mathcal S$, $s$, $\mathcal B=B_tB_c$, $x$ and all other parameters unchanged. Put
$$
 A_p=1_{p\nmid n}\mathbb E_{j:\,k=n\bmod p}(F-F_p)(z+j)V_p(x),\qquad
 B_p=\mathbb E_j(F-F_p)(z+j)V_p(x).
$$
Define $P_p$ on functions of the **start** $z$ by retaining frequencies with at most $d$ distinct denominator primes **other than $p$**. This is a complete-CRT projection applied before evaluation at physical starts. We obtain, for every fixed $C'>0$,
$$
 \boxed{\displaystyle
 \sum_{p\in\mathcal S,\ p\nmid n}
      \frac{|P_p A_p|+|P_p B_p|}{p}
                 \ll_{C'} L^{-C'}\mathcal B .}                       \tag{B}
$$
This uses [B131](pass-131.md)'s full simultaneous scope and exception rate. There is **no** restriction on the number of primes lost from the input order when passing to the start frequency. This is an extra part of the high-order problem, not a bound on its full mass. A sharp projection in $z$ does not preserve physical positivity.

### Average all silent coordinates, including those over $2m$

For $B_p$, take $U=F-F_p$, $V=V_p$. For $A_p$, freeze $z_p$, and first remove the $p$-coordinate by [B132 (B)](pass-132.md): when $p\nmid n$ only the exact first power survives in $V_p$, evaluated at $c+mx=n+n^2\bmod p$. Call this restricted output $V$; $U$ already ignores that coordinate. When $p\mid n$ set this response to zero. Below, work on the remaining coordinates in the latter case. Use $D,R$ as in [B129](pass-129.md), $D\le R$.

Decompose the pairing $\mathbb E_j U(z+j)V(x)$ into components centered in the active start coordinates $A$ and averaged in all others, with $|A|\le d+1$ and the indicated mask for $P_p$. For each output order $q'$ on these coordinates only linear orders dividing $q'$ can occur, by completing $j$ on the kernel of reduction. Hence $A$ is contained in the support of $q'$. Denote by $a_*$ the full part of $q'$ on the **active primes dividing $2m$**, by $r$ the part on the other active primes. There is no cutoff except $q'\le R$ on the residual order $h=q'/(a_*r)$, which may include arbitrarily many further primes of $2m$.

Freeze $z,j$ on the primes of $a_*$ modulo $a_*$. Average the higher linear digits there. At such a fixed output residue $x_*$ denote the output with exact internal order $a_*$ evaluated there by $V^{[a_*]}$. In particular, all **external** frequencies remain grouped, even over other primes of $2m$. By [B135, Sec. 2](pass-135.md),
$$
                \|V^{[a_*]}\|_2\ll L^{O(d)} B_c .                    \tag{B1}
$$
Explicitly, invert the exact internal order over divisors of $a_*$, or $a_*p$ in the restricted case. The external frequency list is independent of the numerators being inverted. Each divisor inserts a normalized progression restriction in B129 (B1); the dual positive comparison costs $L^{O(1)}B_c$ there and the divisor count is $L^{O(d)}$. No inversion on the silent primes is used. The same bound holds on including **all** original external orders with the high-degree condition and no $p$ filter.

Average all silent $z$ coordinates before estimating. For each external frequency with silent part $\beta$ of exact order $h$, the matching linear part there is $-\beta$; the silent $j$ average supplies a scalar of modulus at most one. This remains true at primes of $2m$. At each fixed active linear residue modulo $a_*r$ the squared sum of these matching linear coefficients over all distinct $\beta$ is $\ll L^{O(d)}B_t^2$ by Parseval and [B135, Sec. 1](pass-135.md)'s preimage bound: the restriction modulus has at most $d+1$ primes. Deleting the $p$-coordinate in $U$ just averages that coordinate before restriction.

Write $V^{[a_*]}_{r,\beta}$ for the remaining exact-order-$r$ polynomial at that silent frequency. Cauchy over $\beta$ at each regular active residue of $j$, then Cauchy against the quadratic pushforward density of squared mean $\le\tau(r)$, bound the component before active centering by
$$
                L^{O(d)} B_t
                \left(\sum_\beta\|V^{[a_*]}_{r,\beta}\|_2^2\right)^{1/2}.
$$
The collision argument of B135 applies since $(r,2m)=1$. The bound is uniform in the active regular residues of $z$.

### Sum the squares before maximizing the frozen residues

Fix the active bad support and powers $a_*$ and its frozen $z,j$ first. For a given regular active set the power choices cost $\le(1+\log_2 R)^{d+1}$ by Cauchy. In summing the resulting squares over regular active sets each external order is charged at most
$$
               \sum_{i=0}^{d+1}\binom{\lfloor\log_2 R\rfloor}{i}
                             \le L^{O(d)}
$$
times, independently of how many primes are silent. Thus the sum of squared regular-component suprema costs at most $L^{O(d)} B_t^2\|V^{[a_*]}\|_2^2$, including regular centering at cost $\le 2^{d+1}$ per component. For each fixed bad support use [B134](pass-134.md)'s centered ordered-list moment in the regular coordinates, costing $L^{O(d)}$ at order $4s$. Now integrate in the frozen $j,z$ and apply the remaining active bad centering (operator norm $\le2^{d+1}$). There are only $L^{O(d)}$ possible $a_*$ since $\omega(2m)=O(\log W)$ and the exponents are $O(\log R)$. Sum these norms, not a supremum over the silent moduli. This proves $\sup_p\|P_p A_p\|_{4s}\ll L^{O(d)}\mathcal B$.

For the square sums, perform the same argument summing the squared output energies over $p$ **at each fixed** $a_*,z,j$ on those bad primes. In $B_p$ the $p$ filter charges each external order at most $\log_2 R$ times. In $A_p$ take the $z_p$ average of the square first by Minkowski; its induced output law has density $\le2$, so the energy costs at most twice that of the external exact-first-power piece by Parseval. Again the multiplicity is at most $\log_2 R$. The mask on active sets can depend on $p$: only dropping nonnegative squares is involved. Jensen and Minkowski in the frozen data therefore give
$$
 \sum_p\|P_p B_p\|_{4s}^2+
 \sum_p\|\mathbb E_{z_p}|P_p A_p|^2\|_{2s}
                    \ll L^{O(d)}\mathcal B^2.
$$
This is [B135 (B2)](pass-135.md) for the projected responses. Its last step applies unchanged: center the square of $P_p A_p$ in $z_p$, decouple by [B133](pass-133.md), and use $L^{O(d)}=y^{o(1)}$. The new mask only deletes start frequencies in the pair expansion, so individual period and expansion costs for physical completion are unchanged. Markov and the same two Cauchy bounds prove (B).

The exact complementary bill now has both $\omega(q)>d$ **and more than $d$ active start primes outside $p$**. We have not estimated that bill by denominator counts, nor changed the [B130](pass-130.md) telescope, offset tests or actual-hit denominator.

**Mutual checks.** B2 checked the determinant enlargement, ramified CRT, complete and incomplete inverse sums, discrepancy exponent and cusp. B1 checked silent matching over all primes, inversion at fixed bad powers, first-power restriction, energy multiplicity and physical completion. Signed: sun_r26_b1 and sun_r26_b2.
