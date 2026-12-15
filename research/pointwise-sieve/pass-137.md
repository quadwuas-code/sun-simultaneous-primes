# B137: A pointwise balanced upper and a full divisor box in the short trace

**R26. Team B 45/100 (+0).** The upper retains the three actual primes on every start but still needs a density comparison for the specified bill. All orders in one common divisor box are now allowed in the short trace, not their union.

## B1. A pointwise balanced bill with its own local density

Keep [B136](pass-136.md)'s notation and the exact [135 handoff](handoff-135.md) bill (H). Put $L=\log X$, $z=X^{.000001}$, $S_z(n)=\prod_{2<p\le z}(1+g_p(n))$ using [B135](pass-135.md)'s $g_p$. Then **for every** $X<n\le2X$, $0<\eta<10^{-4}$, the entire bill, even summed over all four cells, satisfies
$$
 \boxed{\displaystyle
 \sum_{\substack{n/2<k\le n,\ Q=ab\\a,b\ {\rm prime},\ b\ge a\ge X^{1-9\eta}}}
                    \Theta(P)\ \ll\ (\eta+1/L)\,X S_z(n)/L .}           \tag{A}
$$
The constant is absolute. No primality assumption has been dropped from the quantity bounded. This is not yet the test with $S_*(n)$ at $\sqrt L$.

### The three unit conditions on one orbit

Fix a primitive $F$ of determinant $n$ as in B136. For an odd prime $p$ and uniform $g\in G_p$, take $a,k,b$ from $g^t Fg$. Write $\chi_p=(\frac{-n}p)$, allowing zero. The first column is a uniform nonzero vector. There are $1+\chi_p$ isotropic lines: for nonsingular $F$ this is the binary quadratic formula in projective coordinates (if the first diagonal is zero one line is at infinity); for $p\mid n$ the form has rank exactly one. Hence
$$
        \Pr(a\ne0)=1-\frac{1+\chi_p}{p+1}=\frac{p-\chi_p}{p+1}.
$$
Given a first column with $a\ne0$, shear the other by any multiple of it: $k$ is uniform. Now $b=(n+k^2)/a$, so the additional survival is precisely $(1-1/p)(1-f_p(n))$ with B135's $f_p$. The complete survival probability is therefore
$$
 \kappa_p=\Pr(ab(n+k)\ne0)
     =(1-1/p)^3(1+g_p(n))\,\frac{1-\chi_p/p}{1-p^{-2}}.                \tag{A1}
$$
This includes collisions at $p\mid n(n+1)$ and uses the correct sign of the root. It lies strictly between zero and one: even at three at least one legal offset remains, as in B135.

### A short positive square

Sieve only the odd primes through $z$, setting $\rho(p)=1-\kappa_p\le 6/p$, $h(p)=\rho(p)/\kappa_p$ and extending both multiplicatively to squarefree products. Write $D=X^{.0004}$; use only products of those sieve primes in all sums here. Put
$$
 H=\sum_{l\le D}h(l),\qquad
 \lambda_d\rho(d)=H^{-1}\sum_{d\mid l,\ l\le D}\mu(l/d)\mu(l)h(l).
$$
Then $\lambda_1=1$, $|\lambda_d|\le1$ since $H$ contains every allowed cofactor $\le D/d$ coprime to $d$ times all divisors of $d$. Also $H\ge\frac12\prod\kappa_p^{-1}$: under the full product law the mean log of $l$ is $\sum\rho(p)\log p\le 6\log z+O(1)$ by Mertens, less than half $\log D$.

On each B136 noncusp box apply the nonnegative upper $(\sum_{d\mid ab(n+k)}\lambda_d)^2$ for the required sites; the three primes there exceed $z$. For each divisibility term of level $m=[d,e]\le D^2$, B136 (A2) and CRT give density $\rho(m)$ with error $O(m^5 X^{.451})$ by summing at most $m^3$ residues. The total error per form is $O(X^{.457})$. The main coefficient is
$$
 \sum_{d,e}\lambda_d\lambda_e\rho([d,e])
  =\sum_{r\le D}h(r)^{-1}\left(\sum_{r\mid d}\lambda_d\rho(d)\right)^2
  =1/H
$$
by inversion. Thus per form the count is
$$
      \ll \sqrt X L^{-3} S_z(n)\prod_{2<p\le z}(1-\chi_p/p)
           +O(X^{.457}) .
$$
Here and below product comparisons over primes between two fixed powers of $X$ lose an absolute constant by Mertens.

### A primitive-form bound that cancels the extra character product

For $B=2\sqrt X$ all reduced first coefficients are $\le B$. Count them with a nonnegative multiplicative function $R(l)$: at each prime power take the number of roots of $x^2=-n\bmod p^j$, **except set $R(p)=0$ if $p^2\mid n$**. This deletion is exact for an upper bound: $p\parallel\alpha$ would then force $p\mid\beta$, hence $p\mid\delta=(n+\beta^2)/\alpha$, contradicting primitivity. Each residue of $\beta$ has at most two representatives in $2|\beta|\le\alpha$.

We have $\sum_{p^j\le t} R(p^j)\log(p^j)\ll t$ uniformly in $n$. Indeed $R(p^j)\le4p^{\lfloor j/2\rfloor}$ by dividing out the common square and counting unit roots. Use Chebyshev for the first two powers and the bound $O(t^{1/2+1/3}\log^2(2t))$ for all higher powers. Hence
$$
   \sum_{l\le B} R(l)\ll \frac B{\log B}
          \prod_{p\le B}\left(1+\sum_{j\ge1}R(p^j)/p^j\right).
$$
To see it, insert $\log B=\log l+\log(B/l)$, expand $\log l$ over exact powers and sum those first; bound the second log by $B/l$.

For odd $p\nmid n$ the factor is $1+(1+\chi_p)/p+O(p^{-2})$. For $p\parallel n$ the only nonconstant contribution is $1/p$. For $p^2\mid n$ it is the **second** power that supplies $1/p$, the first being excluded and the higher ones costing $O(p^{-2})$. At two the displayed root bound gives an absolute constant. Thus the form count is
$$
                     \ll\sqrt X\prod_{2<p\le z}(1-\chi_p/p)^{-1}.
$$
In particular allowing imprimitive first-power terms could have lost a nonconstant factor on highly squareful starts.

Multiply by the per-form count and add B136's cusp allowance. The error is $O(X^{.957+o(1)})$ per dyadic range before the linear logarithm; $S_z(n)\gg L^{-1}$ by the same elementary factor lower as in the handoff. There are $O(1+\eta L)$ ranges since $a\le\sqrt Q\le3X$, and $\Theta(P)\le2L$. This proves (A), counting sites, not orderings.

## B2. A common divisor box allows unbounded active degree

Keep [B136 (B)](pass-136.md)'s exact parameters, $mT\le W$. For **every** integer $M\le R$, let $M_p=M/p^{v_p(M)}$, $e_p=\lfloor\log(R/M_p)/\log p\rfloor$. Take the exact output mask
$$
 \mathcal Q_p(M)=\{q:\ q\mid M_p p^{e_p},\ p\mid q\}.
$$
All powers are included on this box, not only squarefree orders. Denote the corresponding part of $G$ by $V_p$. Then on the full simultaneous scope of [B131](pass-131.md), including simultaneously all these $M$, we have for every fixed $C'>0$
$$
 \boxed{\displaystyle
 \sum_{p\in\mathcal S,\ p\nmid n}\left|
       \mathbb E_j (F-F_p)(z+j)V_p(x)
                    (1_{k\equiv n\bmod p}-1/p)\right|
                        \ll_{C'} L^{-C'}\mathcal B .}                   \tag{B}
$$
The same assertion holds **on the part left over by B135 and B136**, i.e. with $\omega(q)>d$ and the complementary start projection $1-P_p$ there. In particular $M=\operatorname{lcm}(1,\ldots,\lfloor\log R/4\rfloor)$ fits with $MT\le R$ by the prime number theorem and can carry $\asymp L^u/\log L$ active primes, much more than $d$. This asserts a bound for each common box, not for the union of all its frequency lists.

### Complete internal frequencies rather than inverting their exact order

For each $D_0\le R$ let $G[D_0]$ retain the frequencies of order **dividing** $D_0$. At $x_0\bmod D_0$ this inserts $D_0\,1_{l=x_0\bmod D_0}$ in [B129 (B1)](pass-129.md). Its positive bump bound on the progression costs $\ll L^{O(1)} B_c$, uniformly even if $\omega(D_0)$ is large. This uses $m D_0\le WR$ and no inversion. In particular $V_p=G[M_p p^{e_p}]-G[M_p]$ is bounded pointwise by the same scale. The $p\mid M$ terms cost $\ll L^{O(1)}\mathcal B/y$ altogether by Cauchy against $F-F_p$ (its $p$ coordinate is absent), since $\omega(M)\ll\log R$.

For $p\nmid M$ write $V_p(x_0,x_p)$ with $x_0\bmod M$ fixed and $x_p\bmod p^{e_p}$ free, zero if $e_p=0$. Uniformly in $x_0$,
$$
                   \sum_{p\nmid M,\ p\in\mathcal S}
                       \|V_p(x_0,\cdot)\|_2^2
                               \ll L^{O(1)} B_c^2 .                   \tag{B1}
$$
Indeed test the external coefficients against a unit vector in the nonzero frequencies of these prime powers. Each has all its internal translates modulo $M$ because $Mp^{e_p}\le R$ when present. Summing them inserts the **same** normalized $M$ restriction. The external frequencies are distinct on this progression; their polynomial has squared mean one there. The positive comparison of B129 on one and its square costs $\ll L^{O(1)}B_c$ each, with classes of modulus $\le mMR^2$ and $W^{O(C+A)}$ expansion costs. Cauchy and duality prove (B1). The full internal frequency list, rather than its exact-order part, removes the exponential divisor loss.

### Condition on the common coordinates

Use $A_p,B_p$ from B136 with the present $V_p$, $p\nmid M$. They depend only on $z\bmod M$ and $z_p$, since averaging unused $j$ coordinates restricts the linear orders to divisors of $M$. For each fixed $z\bmod M$,
$$
   \sup_p |A_p|\ll L^{O(1)}\mathcal B,\qquad
   \sum_{p\nmid M}(\mathbb E_{z_p}|A_p|^2+|B_p|^2)
                                 \ll L^{O(1)}\mathcal B^2 .           \tag{B2}
$$
Here $|B_p|^2$ may use **any** $z_p$. Indeed the first bound follows from the pointwise estimate. For the second apply Cauchy in the remaining $j$ against $F-F_p$, costing $\|F\|_2$ or less. For $A_p$, first average the $p$-lifts, then $z_p$: only the first power survives when $p\nmid n$, and $n+n^2$ has density at most two at this power. For $B_p$ the entire $p$-average costs at most $\sqrt{e_p+1}\|V_p(x_0,\cdot)\|_2$ by [B135](pass-135.md)'s collision bound. At each $j\bmod M$ the residue $x_0=z+2bj+mj^2\bmod M$ is **common** across $p$. Thus (B1) pays both sums; $\max e_p\ll\log R$.

The centered squares $|A_p|^2-\mathbb E_{z_p}|A_p|^2$ are now conditionally independent. By [B131](pass-131.md)'s singleton calculation their $1/p$-weighted sum has complete $2s$-norm $\ll L^{O(1)} y^{-1/2}\mathcal B^2$. Physical completion costs $X^{-\eta+o(1)}$ in normalized moments by [B133](pass-133.md); the shared period $M$ causes no issue. Markov at $y^{-1/4}\mathcal B^2$ allows the additional union over $M\le R$ and the original unions. Add the means from (B2) at cost $\ll L^{O(1)}\mathcal B^2/y$, and use Cauchy as in B135 to prove (B).

For the leftover assertion, apply the low-start-degree argument of B136 to this same box **without** the high-order filter. Its proof still works: at each frozen bad power the box mask is independent of all inverted numerators; in the summed energy over $p$, each surviving external order still has to contain $p$ and the mask only removes nonnegative squares. In the first-power argument take the average over $z_p$ before removing that mask, as there. Subtract the low-start projection. Orders $\omega(q)\le d$ cannot have more than $d$ active primes outside $p$, so this is exactly the claimed remainder. The full trace outside a common box remains open.

**Mutual checks.** B2 checked the three-unit survival including rank one, sieve radius and errors, the primitive first-power exclusion and the log-prime scale. B1 checked the full internal divisor projector, the external energy at fixed common coordinates, conditional independence, simultaneous union and low-start subtraction. Signed: sun_r26_b1 and sun_r26_b2.
