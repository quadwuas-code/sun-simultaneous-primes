# B019: A four-factor bound on the unmarked sample outside few kernels

**35/100 (+0).** B1 transfers a stronger normalizer and proves a least-factor lower bound. B2 combines actual-prime and integer sieves on complementary marker ranges. Both checked the numerical inequalities and proof. This improves [B018](pass-018.md) on the same class of inputs, not [B007](pass-007.md)'s all-input theorem.

Use [B015](pass-015.md)'s high half $n/2<k\le n$, $p=n+k$ prime, $X'=\#\{p\}$, $Q=k^2+n$, $z=(X')^{1/28}$, $D=z^{1.3}$, $f_s=b_n(s)$, $V(C)=\prod_{s<C}(1-f_s)$, $V=V(z)$; $s,q,\ell$ denote primes. Put $A=n^{.08}$ and $V_A=V(A)$. For sufficiently large $Y$, except for $O(\log Y)$ squarefree kernels $m$, every $n=mt^2\in[Y,2Y]$ has
$$
 \#\{k:\ p\ {\rm prime},\ Q\ {\rm squarefree},\ P^-(Q)\ge A,\ \Omega(Q)\le4\}
 >.009 X'V_A >.004 X'V .
$$
The same holds for all sufficiently large perfect squares. These are genuine [B016](pass-016.md) **unmarked** rows since $A>D$. Work along the convergent power-interval tests of [B017](pass-017.md); its finite-test argument transfers strict conclusions with slack. In particular $V/V_A\to2.24$.

## B1: Transfer beyond the two-factor normalizer

Let $G_C(R)$ be [B018](pass-018.md)'s Selberg sum over squarefree products of primes **below** $C$, with $x=\log_C R$. On fixed compact positive exponent ranges for $\log_n C$ within $(0,1)$ and $x$, we use $G_C(R)V(C)=\Pr(W\le x)$ for the auxiliary weighted log product. Up to $x=2$, lower bounds in the limit are $e^{-\gamma}x$ for $x\le1$, then $e^{-\gamma}(2x-1-x\log x)$. For $2\le x\le3.5$ a lower bound is
$$
 B(x)=.56145\left[2x-1-x\log x
 +2\big((x+2)\log(x/2)-2(x-2)\big)
 -\frac{(x-3)_+^4}{144}\right].
$$

Indeed in the B017 comparison with inclusion probabilities $1/s$, use inclusion-exclusion through triples of prime factors $q\ge C$ in $d\le C^x$ under the weights $\mu^2(d)/\varphi(d)$. After fixing $i$ distinct such primes the inner cofactor sum is $\log(C^x/\prod q)+o(\log C)$ when the product is in range, by B018: the additional coprimality exclusions cost $O_i((\log C)/C)$ by removing any one repeated prime. The repeated-prime diagonals in the outer sums are negligible by $\sum_{q\ge C}(q-1)^{-2}=o(1)$. Thus after multiplication by the comparison product, Mertens gives the terms
$$
 e^{-\gamma}\frac{(-1)^i}{i!}\int_{u_j\ge1}
 \left(x-\sum_{j=1}^i u_j\right)_+\prod_{j=1}^i\frac{du_j}{u_j}
$$
with $i=0$ giving $e^{-\gamma}x$. Terms $0,1$ give the same expression as for $1<x\le2$. For $i=2$, $u_1u_2\le(u_1+u_2)^2/4$ gives at least
$2\int_2^x(x-s)(s-2)\,ds/s^2=2((x+2)\log(x/2)-2(x-2))$
before the common factor. The triple debit is at most $(x-3)_+^4/144$ by replacing each denominator by 1. Use $e^{-\gamma}>.56145$. Transfer by the continuous minorants of B017. These bounds hold up to uniform $o(1)$: any contrary sequence has a subsequence with both exponents convergent, and the same comparison, by squeezing, holds there. Omitting a prime equal to the cutoff does not affect this argument. Monotonicity in $x$ extends any bound to larger $x$.

## B1: Raise roughness by subtracting least factors only once

Let $S(C)$ count the high-half rows with $P^-(Q)\ge C$, before squarefree deletion. Then $S(A)=S(z)-\sum_{z\le q<A}\#\{P^-(Q)=q\}$. Majorize each incidence by [B004](pass-004.md)'s square at $R=(n^{.499}/q)^{1/2}$ with sifting primes $<q$. The main term is $X'f_q/G_q(R)$. The errors sum to $o(X'V_A)$ by [B013](pass-013.md): the largest prime of each grouped modulus recovers $q$, the coefficient bound $12^{\omega([d,e])}$ is harmless, and that weighted BV proof applies at any fixed exponent below $1/2$.

Put $t=.08/\log_n q$, $K=.499/.16$. Then $x=Kt-.5$, $V(q)/V_A=t+o(1)$ uniformly by the slab tests, and the limiting measure for $f_q$ is $|dt|/t$. Use a step lower $F_*$ for the normalizer probability: at $2.5,2.75,3,3.25,3.5$ respectively take $.964,.978,.987,.992,.994$ by $B(x)$, carrying the last available value forward. Since $K-.5>2.5$, these cover the range. Starting with [B017](pass-017.md)'s rough-count lower on $S(z)$, we obtain
$$
 \liminf\frac{S(A)}{X'V_A}
 \ge 1-.00027\cdot2.24-\int_1^{2.24}
 \left(\frac1{F_*(Kt-.5)}-1\right)dt >.9885 .
$$
The right side before rounding is $.9885388\ldots$, by splitting at $t=(x+.5)/K$ for the four internal jumps. Deleting nonsquarefree rows costs $o(X'V_A)$ by B007 at $z$. Denote the resulting set by $\mathcal U_A$.

## B2: A hybrid incidence bound

Take $y=n^{.64}$ and on $\mathcal U_A$ use
$$
 w(Q)=5-\frac{\log Q}{\log y}
 -\sum_{\substack{A\le\ell\le y\\ \ell\mid Q}}
 \left(1-\frac{\log\ell}{\log y}\right).
$$
By squarefreeness $w\le5-\Omega(Q)$; also $w\le1.875+o(1)<1.88$. Write $u=\log_n\ell$. For $.08\le u\le.44$ use B018's actual-prime marked Selberg square with sifting primes $<A$, $R=(n^{.499}/\ell)^{1/2}$. Again the marker is recovered from the grouped modulus and weighted BV applies. For the interval in question $x=(.499-u)/.16\in[.36875,2.61875]$. Use the lower function $F(x)$ equal to $.56145x$ up to 1, $.56145(2x-1-x\log x)$ from 1 to 2 and $B(x)$ thereafter.

For $.44<u\le.64$ start instead with **integer** offsets. For each reduced root $p\bmod\ell$ of $Q$ count $k\equiv p-n\bmod\ell$ in the high half. There are $\rho_n(\ell)$ such roots; all admissible primes $p$ are units here. Sieve $p$ against primes $s\le R=(n^{.999}/\ell)^{1/2}$ and $Q$ against $s<A$. We have $A<R<\ell$. The combined forbidden density is
$$
 g_s=1/s+(1-1/s)f_s\quad (s<A),\qquad g_s=1/s\quad (A\le s\le R).
$$
The zero class for $p$ and reduced roots for $Q$ are disjoint. Since $g_s\le2/3$, the B004 square with this density gives coefficients $|\lambda_d|\le3^{\omega(d)}$. Write $G$ for its normalizer. Per root the main term is $n/(2\ell G)$; the total rounding error per root is
$\ll\sum_{r\le R^2}81^{\omega(r)}\ll R^2\log^{81} n$:
at each prime of $r=[d,e]$ there are at most three allocations, coefficient product at most nine, and at most three bad classes, each combination giving a count by CRT with error $O(1)$. Summing over $\ell$ and roots costs $O(n^{.999}\log^{82}n)=o(X'V_A)$.

For $h_p(s)=1/(s-1)$ and $h_Q(s)=f_s/(1-f_s)$ below $A$ and zero above for $h_Q$, we have $g_s/(1-g_s)=h_p(s)+h_Q(s)+h_p(s)h_Q(s)$. Expand multiplicatively on squarefree products. Grouping by lcm, then restricting to $de\le R$ (common primes allowed), gives
$$
 G\ge\sum_{d\le R}\mu^2(d)h_Q(d)
 \sum_{e\le R/d}\frac{\mu^2(e)}{\varphi(e)}.
$$
Use B018's uniform harmonic estimate. For a random $d$ formed with independent probabilities $f_s$ below $A$,
$$
 V_A G\ge\mathbb E[(\log R-\log d)_+]-o(\log n)
 \ge \log R-(.08+o(1))\log n
$$
by B018's first-moment argument. Since $\rho_n(\ell)/\ell\le f_\ell$ and $X'\sim n/(2\log n)$, the summed main term at this marker is at most
$X'V_A f_\ell(2/(.839-u)+o(1))$ uniformly.

## Numerical certificate and scope

Thus by the slab tests the limsup of the weighted marker debit divided by $X'V_A$ is at most
$$
 \int_{.08}^{.44}\frac{1-u/.64}{uF((.499-u)/.16)}\,du
 +\int_{.44}^{.64}\frac{2(1-u/.64)}{u(.839-u)}\,du
 <1.457+.378=1.835.
$$
Reproduction: use 10,000 equal cells on each interval. On a cell $[l,r]$ use $(1-l/.64)/l$ times the cell width and multiply by $1/F((.499-r)/.16)$ or $2/(.839-r)$ respectively. Monotonicity of the underlying probability permits the right-end lower for the first denominator. These upper sums are $1.45664154\ldots$ and $.37762220\ldots$ to rounding. For rational interval checks use $\log v=2\sum_{j=0}^{23} h^{2j+1}/(2j+1)+E$ with $h=(v-1)/(v+1)$ and $0\le E\le 2h^{49}/(49(1-h^2))$ at $v=x,x/2\ge1$ (meaning each argument used is at least one). Use the upper for negative log terms, lower for positive. The same series verifies the table above.

The weight sum divided by $X'V_A$ therefore has liminf at least $.9885\cdot1.875-1.835=.0184375$. Only rows with $\Omega(Q)\le4$ can contribute positively; division by $1.88$ proves the claim. Each composite row still costs exactly $-1$ in the full B016 unmarked long sum. Neither an all-input four-factor theorem, prime-pair lower bound, nor effective cutoff follows.
