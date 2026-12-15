# A139: Gaussian four corners and simultaneous exponent shapes on original starts

## A1. Failure forces a four-corner correlation without any norm-order labels

Work on the **square** side only. Put $\sigma=.042$, $L=\log Y$, $A=\sum_{i=2}^5 w_i$, $V_\sigma=\sum_{j\ge1}v_j(\sigma)$ in [A137](pass-137.md) notation. Define a centered linear test
$$
 h(P)=1_E(P)-\frac A{V_\sigma}1_{\{P^-(P)\ge Y^\sigma\}}.
$$
For a Gaussian integer $z=k+ir$, $N(z)=k^2+r^2$, put $P(z)=k+r^2$. For each dyadic $D$ with $\frac12Y^\sigma\le D\le3Y^{1-\sigma}$, take
$$
 \mathcal A_D=\{a:D\le N(a)<2D\},\qquad
 \mathcal B_D=\{b:Y/(2D)\le N(b)\le3Y/D\}
$$
in $\mathbb Z[i]$, **both** restricted to norms with least prime at least $Y^\sigma$. Let
$$
 M_D(a,b)=1_{\{ab\ \text{in A125's box}\}}h(P(ab)),\qquad
 B_D=\frac{L^8}{Y^2}
       \sum_{a,a'\in\mathcal A_D;\ b,b'\in\mathcal B_D}
          M_D(a,b)M_D(a',b)M_D(a,b')M_D(a',b').
$$
The kernel is zero off the box. There are **no** primality or factor-count requirements on the norms in this box sum. We obtain
$$
 \boxed{\quad 0\le B_D\ll1,\qquad
 \liminf(.94R+.06W)<-.2757\Longrightarrow
       \limsup\frac1L\sum_D B_D>0 .\quad}                            \tag{1}
$$
Thus along a failure sequence $\gg L$ scales must each carry a positive constant in this normalization. One can discard all pairs with $a,a'$ or $b,b'$ parallel as real vectors, at $o(1)$ cost per scale. It would suffice to prove $\sum_D B_D=o(L)$, not yet done. This uses two independent Gaussian factors in a product, not the same additive-shift lattice as A136.

### A deficit with an exact single-coordinate centering

By [A136](pass-136.md) failure forces $R<-.1637$ on a subsequence and hence $C_{.042,8}<70.52271+o(1)$ by A137. On $Q$ orders two through eight with floor $\sigma$, the gross $P$-rough mass at floor $\sigma$ is at least
$$
              (V_\sigma-.00008)\sum_{j=2}^8 v_j(\sigma)-o(1)
$$
by [A076](pass-076.md) at level $.333$ and [A138](pass-138.md)'s one-coordinate sandwich. Indeed in the A137 delay code replacing both `6*N` by `8*N` and taking `t,z=66600,8400` gives $13.36804<D_P\le V_\sigma\le U_P<13.36813$ with $U_P-D_P<.000075$. Since $A<V_\sigma$ and the A137 benchmark exceeds $70.6533$, with $F$ as in A138 this implies
$$
    \frac{L^2}{\mathcal N}\sum_{z\ \text{in box}}
             h(P(z))\, F(.042,8;N(z))\le-.129+o(1).
$$
Here the summation variable $z$ is Gaussian. No $P$-prime count on these $Q$ shapes was inserted. Repeats and log replacement are as in A137.

### Remove both norm slots

For squarefree norms in this last sum, each prime factor splits and gives precisely four Gaussian divisors $a$ of prime norm (one up to units), with $b=z/a$. Thus, writing $M=M_D$, the unnormalized sum equals
$$
 \sum_D\sum_{j=2}^8\frac1{4j}
      \sum_{a,b} 1_{\{N(a)\ {\rm prime}\}}M(a,b)
                              1_{\{\Omega(N(b))=j-1\}}+o(Y/L^2).
$$
All factor pairs fit the indicated annuli since $Y<N(z)\le3Y$. Repeats above $Y^\sigma$ on the right have total cost $Y^{1-\sigma+o(1)}$ by the divisor and two-square representation bounds. For each inner sum the operator norm bound, or Cauchy twice, gives the upper in absolute value
$$
      (|\mathcal A_D||\mathcal B_D|)^{1/2}
       \operatorname{tr}((MM^t)^2)^{1/4}
        \ll (Y/L^3) B_D^{1/4}.
$$
The size bounds $|\mathcal A_D|\ll D/L$, $|\mathcal B_D|\ll Y/(DL)$ are justified below. Since $\mathcal N\asymp Y$, the deficit forces $\sum_D B_D^{1/4}\gg L$. The number of scales is $O(L)$, so the power mean proves (1) given the uniform bound.

### Four true corners, including shared variables

The trace is nonnegative. For its absolute upper use the four norm exclusions and the four tests $P(ab),P(a'b),P(ab'),P(a'b')$ free of primes below $Y^\sigma$, since $|h|$ is at most this indicator. Enlarge each factor region to a coordinate box of sides comparable to its outer radius. With $m$ Gaussian variables and $t$ distinct indicated edges, the union of the forbidden residues at a sufficiently large prime $\ell$ has density
$$
             \frac{m(1+\chi_4(\ell))+t}\ell+O(\ell^{-2}),
$$
for $(m,t)=(4,4)$ or $(1,0)$. Indeed each norm zero is the origin or two lines. At a unit $a$, $ab$ is uniform and $P(ab)=0$ has probability $1/\ell$. At a nonzero nonunit $a$ the image is an isotropic line, on which the polynomial is nonzero as a polynomial and has at most two roots. The input zero costs $1/\ell^2$. These facts also bound pair intersections by $O(1/\ell^2)$, conditioning on the shared variable for two edges or a norm and its edge.

Use [A128](pass-128.md)'s upper square through $Y^{.000001}$ with radius $Y^{.0004}$, omitting a fixed initial prime segment. Its mean log index argument works with $20/\ell$ in place of $5/\ell$. The avoidance product is $\ll L^{-m-t}$ by fixed-class Mertens. For an lcm $e\le Y^{.0008}$, the count in each residue box has relative error $O(eY^{-.021})$ against volume divided by $e^{2m}$, since every side is $\gg Y^{.021}$. Sum first over allowed residues for the divisibility term and then over at most $Y^{.0008}$ pairs of square indices. This gives a power saving relative to volume. It proves both size bounds and $B_D\ll1$.

Finally among a disk of squared radius $O(D)$ there are $O(D\log(2D))$ ordered nonzero parallel pairs by summing the squared number of multiples along primitive directions. Even dropping all sieving, these pairs cost $O(L^9/D)$ in $B_D$, and similarly $O(L^9D/Y)$ on the other side. No power-saving estimate is claimed for the remaining, separated corners.

## A2. Joint prime-factor shapes, not only their orders

Take the same original rows, intervals $J$, classes $c$ and local product $S_*$ as in [A138](pass-138.md). Write $p_1\le\cdots\le p_j$ for the prime factors of $Q$, with multiplicity, and $t_i=\log p_i/\log Q$. Fix any $\tau>0$. For $j\ge2$ and any product of intervals $B\subset[\tau,1]^j$ put
$$
 {\cal H}_j(B)=
 \int_{\substack{u_1<\cdots<u_j,\ (u_i)\in B\\ u_j=1-u_1-\cdots-u_{j-1}}}
          \frac{du_1\cdots du_{j-1}}{u_1\cdots u_j}.
$$
There is no $1/j!$ on the ordered region. Outside $O_{C,\delta,\tau}(X/L^C)$ starts,
$$
 \boxed{\displaystyle
 \#\{k\in J:P\ {\rm prime},\ P\equiv c\bmod8,\
            \Omega(Q)=j,\ (t_i)\in B\}
      =\frac{|J|S_*(n)}{4L^2}\big({\cal H}_j(B)+o(1)\big)}           \tag{2}
$$
simultaneously for all such $B,j,J,c$. This is an **absolute** error inside the parentheses, not relative precision on shrinking shapes. For $j=1$ use A138's prime count with the point mass at $1$, reading the box on that point exactly. This remains an internal deduction with the preprint inputs of A136-A138.

### Which extra tests transfer?

As in A138, all auxiliary tests are zero on even $s$. It suffices to prove the comparison for each fixed box and fixed $j\ge2$. Only $j\le1/\tau$ are needed. Use A138's cells and normalizations, $\log_Y s=1+O(1/L)$ on both supports. First read each prime exponent relative to $Y$, allowing the fixed box boundaries to be enlarged or shrunk by an arbitrarily small fixed amount, retaining a floor $\tau/2$. The final justification for doing this is given below. Choose $\eta$ sufficiently small in terms of $\tau$.

* For $p_1<Z$, use the least-prime test of A138 with the first slot in its own interval and the remaining ordered slots restricted in the cofactor. This also works for $j=2$. The short prime is at least $Y^{\tau/2}$, so these dyadic pieces are in the common Type II range for the linear removal and the twisted square comparison. The only coupled condition is $p_1\le P^-(s/p_1)$, separated as before. Siegel-Walfisz in the final prime is still available.
* For $j=3$ and $p_1\ge Z_+$ use both [A136](pass-136.md) brackets with the restrictions on $p,q$, and for the third exponent use $1-\log_Y(pq)$, accurate to $O(1/L)$. The last restriction is just a pair of product thresholds: for each fixed $q$ compare $p$ to an integer endpoint depending on $q$. Cyclic Fourier separation costs only fixed powers of $L$ and keeps [A137](pass-137.md)'s two factors $q,pd$ or $q,2pd$ on the small-prefix terms. On the large-prefix terms the restrictions are inside the cofactor coefficient. The residual prime is still free for unit averaging. The bracket error is bounded by the unrestricted model gap $O(1/L)$ after transfer, since restricting both brackets the same way preserves pointwise ordering. Thus the hard-triple comparison holds on every fixed box, with boundary shifts as above.
* All remaining cases at orders $\ge3$ are paid by $E$ of A138. In particular at order four, $p_1\ge Z$ implies $p_1<Z_+$; orders above four require $p_1<Z$. Thus for **any** restrictions on the slots at these orders the unpaid normalized price on either support is $O(\eta)+o_\eta(1)$.

### Recover the unbalanced semiprime with the correct smaller prime

It is not enough to subtract all higher orders from the unlabelled rough count. For $j=2$, the permitted first exponent must lie in the intersection of the first interval and the reflection about $1/2$ of the second, since $t_2=1-t_1$ exactly. Use its frozen inner and outer approximations $I$ as above. Above $Z$ transfer
$$
 B_I(s)=1_{P^-(s)\ge Z}
     \sum_{\substack{p\mid s,\ p\ {\rm prime}\\ Z\le p<Y^{.5-4\eta}\\
                   \log_Y p\in I}}1 .
$$
This is A138's single mark restricted to an interval, with the same proofs. There is no term from a prime. On a semiprime off repetitions there is exactly the desired smaller-prime reading except when both primes exceed or equal the upper threshold: the larger prime cannot be below it since $s>Y/2$. On orders three and four subtract the contribution of **each marked slot**, by the preceding restricted tests and the $E$ upper. In particular the third slot of a hard triple is not omitted when it is marked. Each of those conditions is an exponent box with possible endpoints at $.25-4\eta$, $.25+10\eta$ or $.5-4\eta$; the last-slot approximation is treated by inner and outer boxes. Repeats have a power cost since all factors considered are above a fixed power. Use [B137](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3be70c5ebd663943dd19465b7bd3f59d6cc0c71b/research/pointwise-sieve/pass-137.md)'s actual balanced upper once for the whole high half as in A138; no subtraction of an unknown signed estimate is made.

### Endpoints and simultaneous scope

On the scalar side integrate the largest prime last as in A138. The other ordered primes have reciprocal measures $du_i/u_i$; the last contributes $1/u_j$ in the normalization of $M$. Every coordinate boundary, including the reflected semiprime endpoint, has measure zero for $j\ge2$. More quantitatively a strip of thickness $h$ in any one exponent has mass $O_{j,\tau}(h)$ on the simplex restricted to $u_i\ge\tau/3$, by integrating in that coordinate and eliminating another one. The same holds for a tie of two slots up to thickness $h$. Thus the frozen inner and outer versions have the same limit as the boundary widths go to zero. This uses positivity separately for each subcount, *before* signed subtraction. For the single mark and the subtractions the term $O(\eta)$ is uniform in the box, since all near-quarter errors are dominated by a fixed multiple of the unrestricted $E$.

Sum the cells, remove the actual logarithm and use the spare powers in the exceptional count as in A138. First work on a finite exponent grid, send $X$ to infinity with fixed grid and $\eta$, then let $\eta$ and the grid spacing tend to zero. Any interval box is bracketed by grid boxes with arbitrarily small scalar gap by the strip estimate, including endpoint conventions. A slow diagonal gives (2) on one good set. In particular fixed continuous functions on the truncated ordered simplex can be integrated by step approximation; no law is asserted here at a floor tending to zero with $X$.

**Mutual checks.** A2 checked the centered price, Gaussian factor multiplicity, operator trace, local nonunit intersections, sieve and parallel costs. A1 checked the ordered shape law, common Type II range, reflected semiprime endpoint, per-slot triple marks, residual prime and boundary strips. Signed: sun_r26_a1 and sun_r26_a2.

**Milestone 50/100 (+0).** The square-grid corner cancellation is open. The high-half shape law uses preprint inputs and permits sparse exceptional starts.
