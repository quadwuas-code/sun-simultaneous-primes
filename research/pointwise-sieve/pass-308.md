# B308: A small shift-operator energy and a numerical price on a signed high sector

**R54 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 300](handoff-300.md). Separate classical tests; no cross-credit.

## B1. A small operator energy, and why typical slopes do not pay the true slope

Keep [B307 (240)](pass-307.md)'s list and define on $\mathbb Z/P$
\[
  (D V)(x)=\sum_\ell\lambda_\ell K_b(x+u)K_b(x)e_P(yx)V(x+u).
\]
This operator is local to this test. The **actual** sufficient price is $\|D K_a\|_2^2\ll X^{-.00260+o(1)}$ with counting measure. We obtain
\[
       \|D\|_{\rm HS}^2\ll X^{o(1)}W/C_0\ll X^{-.0465+o(1)}.        \tag{242}
\]
This is stronger than simply using the budget for B307's partial coincidences.

Expand the squared matrix entries. The shifts must agree modulo $P$, so $k/f=k'/f'$ by B306. For a fixed first record, at most $X^{.00130+o(1)}$ pairs $(f',k')$ occur: reduce the rational ratio, then use B306's gcd cut on the second record. The complete sum in $x$ now has **four** maps, with local exception only at equal $b,b'$ and $y,y'$ modulo that prime. Full coincidence costs $X^{o(1)}W/C_0$ as in B307. At a partial coincidence the second $c'$ is fixed and $h'$ is unique for each $(f',k')$ since $4K<p$. This costs at most $X^{.00130+o(1)}\sqrt{Pp}\,W/(C_0P)$, smaller. For no coincidence, sum the coefficients over all second $h'$ and second labels at each of these pairs, costing in total
\[
       \ll X^{.00130+o(1)}\sqrt P/(F L_f)
       \ll X^{-.118+o(1)}.
\]
Here the local bounds are [FKM Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18); $.223+.00130-.1948-.1475=-.118$. Since $W/C_0\gg X^{-.0615-o(1)}$, this proves (242).

**Slope test.** Freeze this very operator, including the actual masks, and form $K_\xi(x)$ using all CRT slope vectors $\xi$ only as test vectors. Then
$\sum_{\xi\bmod P}\|D K_\xi\|_2^2\le P\|D\|_{\rm HS}^2$.
At a prime, the Gram in nonzero column indices $x,x'$ of the matrix $K_p(\xi x)$, summing over all $\xi$, is $p1_{x=x'}-1$ by [B281 (195)](pass-281.md). The zero column has squared norm one and is orthogonal to the others since $\sum_zK_p(z)=0$. Tensor the norm bound. Thus at most $P X^{-.04390+o(1)}$ slopes can violate the numerical threshold $X^{-.00260}$. This **does not** certify $a$: its common root is fixed and even all actual first marks at a fixed $v$ could fit inside that exception count.

Concretely, for orthonormal right singular vectors $w_j$ and singular values $\sigma_j$ of $D$, (240) is equivalent up to subpowers to
$\sum_{\sigma_j>P^{-1/2}X^{-.00130}}\sigma_j^2|\langle K_a,w_j\rangle|^2\ll X^{-.00260+o(1)}$, since $\|K_a\|^2\ll P$. At most $P X^{-.04390+o(1)}$ directions survive. This concerns the new squared test only, not the necessity of that test for B301's one-sided projection.

## B2. A one-sided numerical price on a genuine part of the signed high sum

Take [B307 (241)](pass-307.md) on the same [B306](pass-306.md) small-kernel predicates. Use the **entire** following sector, before any optional Cauchy deletions:
\[
 \mathcal D_+=\{X^{.8905}<d\le X^{1.109}: d\text{ squarefree},\ P^-(d)>X^{.540}\}.
\]
Its normalized contribution to $E_S^\circ$ is eventually **at most $.000001063$**. This is a signed sector price, not an absolute bound or a measurement of the whole strip.

Indeed all its primes miss every $e$ by the exact [B291](pass-291.md) mark ranges. Consequently $F_*(d)=-S$ throughout, where
\[
 S=\frac1{LV_D}\sum_e \frac{A_e(q_e)}{\log q_e}J_e f_e,\qquad
 .00000399+o(1)\le S T_1\le .00000404+o(1).
\]
The inequalities are [B294 (217)](pass-294.md)'s proper-projection calculation with [B295](pass-295.md)'s deleted labels and B305's smooth log freeze. Also $T_1=1+o(1)$ by the same prefix test at modulus one. Hence the sign is known. Put $I_a=\mathcal L_I^0[1_{a\mid Q}]$ on the actual unsifted linear primes. The requested sector consists only of primes $p$ and unordered pairs $p<p'$ and equals
\[
 S\left\{\sum_{p\in\mathcal D_+}(f_pT_1-I_p)
       +\sum_{pp'\in\mathcal D_+,\ p<p'}(I_{pp'}-f_pf_{p'}T_1)\right\}
       +o(1).                                                     \tag{243}
\]
Here the indices in the second sum are primes. Removing $1/v(d)=1+O(X^{-.540})$ costs $o(1)$ by B306's summability. To obtain the pair expression, expand both centered factors. Each cross term uses one prime $\le X^{.569}$ and the coefficient obtained by summing the other $f_{p'}$ is bounded, so [B261 (159)](pass-261.md) at the original stipulated depth replaces that single incidence by $f_p T_1$ in aggregate. No such replacement is made for $I_{pp'}$ or the prime-only band.

Let $b_0=\log(.5545/.540)$, $b_1=\log(.569/.5545)$ and $a=\log(1.109/.8905)$. These are the limiting sums of $f_p$ in the three respective exponent bands by B306's prime estimate, Mertens and the negligible exceptional divisors of $2n(n+1)$. At each actual site let $j_0,j_1$ count the distinct prime divisors in the first two bands. Then $j_0+j_1\le3$ since $Q\ll X^2$, and no eligible pair has both primes above $X^{.5545}$. Thus there are at most
\[
 \binom{j_0}{2}+j_0j_1\le (4j_0+j_1)/3
\]
eligible pairs, checking $j_0=0,1,2,3$. Apply (159) only to these single incidences. All pairs within the lower band are eligible, giving $\sum f_pf_{p'}\ge b_0^2/2+o(1)$ since prime diagonals cost $o(1)$. Drop the nonpositive $-I_p$ terms only for this upper. Hence the upper in millionths is at most
\[
 4.04\{a+(4b_0+b_1)/3-b_0^2/2\}+o(1)<1.063.
\]
For reproducibility $a<.219431$, $.026497<b_0<.026498$, $b_1<.025814$ by B294's log rule; the outward expression is $<1.062582$ before the vanishing error.

On this same predicate, $.000004887$ on the **entire complementary signed sum** in (241) would now suffice for the joint $.00000595$ test with asymptotic slack. This is an alternative to keeping the exact value in (243); do not count it twice. The complement includes intersecting marks and the finite terminal weights. Other profiles, $C_S$ itself, and every B259 return remain unproved.

**Mutual checks.** B2 checked the shift equality, four-map exceptions, slope Gram and singular threshold. B1 checked the common sign, actual pair expansion, singleton AP uses, numerical enclosure and complement. Internal checks only. Signed: sun_r54_b1 and sun_r54_b2.
