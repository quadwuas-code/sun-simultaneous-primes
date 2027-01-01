# Prime patterns with polynomial shifts of several variables

**Research deduction for review.** The idea is to allow the shift to be a polynomial evaluated on a whole system of prime constraints. The crucial condition measures how often different inputs give the same shift. This proof uses the monic [sparse-shift result](weights.md), hence [GMPP Propositions 2.2–2.4](https://arxiv.org/pdf/2610.41356v1#page=5) as stated, and the [finite-complexity linear forms theorem](https://arxiv.org/pdf/2107.02158#page=5). It does not rely on the proposed general nonmonic transfer. No fixed-shift theorem or priority is asserted.

## 1. Statement

Let $\mathcal B\subset\mathbb R^r$ be a fixed bounded box with nonempty interior. On $\mathbf v\in T\mathcal B\cap\mathbb Z^r$ impose the primality of $m$ fixed integral affine linear forms $L_j(\mathbf v)$ with nonzero, pairwise nonproportional linear parts, each of size $\asymp T$ and positive. The empty list is allowed.

Choose a fixed finite list of integer polynomials $H_i$ of positive degrees $d_i$, with $H_i(\mathbf v)\asymp T^{d_i}$ positive on this box. Write $X_i=T^{d_i}$. Suppose the following bound holds for some fixed $C_i$:
$$
 \sum_t r_i(t)^2\ll T^{2r-d_i}(\log T)^{C_i},\qquad
 r_i(t)=\#\{\mathbf v\in T\mathcal B\cap\mathbb Z^r:H_i(\mathbf v)=t\}.      \tag{1}
$$
This count is before the primality conditions. Necessarily $d_i\le r$ by the diagonal contribution. We do not require the different $H_i$ to be independent or distinct.

For $b_i=0$ or $1$, let $k_i$ run over a fixed interval $[\lambda_i X_i,\mu_i X_i]$ with $0<\lambda_i<\mu_i$. Impose also the primality of
$$
 Q_i=k_i^2+b_i k_i+H_i(\mathbf v).
$$

Let $s$ be the number of $Q_i$. At a prime $\ell$ let $\beta_\ell$ be the fraction of vectors $(\mathbf v,k_1,\ldots,k_s)$ modulo $\ell$ for which no required polynomial vanishes, divided by $(1-1/\ell)^{m+s}$. If a factor vanishes there are no solutions for large $T$. Otherwise the predicted count, as a consequence of the inputs above, is
$$
 (1+o(1))\operatorname{vol}(\mathcal B)
 \frac{T^r}{(\log T)^m}
 \prod_{i=1}^{s}\frac{(\mu_i-\lambda_i)X_i}{2\log X_i}
 \ \prod_\ell\beta_\ell .                                           \tag{2}
$$
The product converges absolutely and is positive. Each $k_i$ is separately summed. That distinction allows us to share all the variables $\mathbf v$ across the polynomials. It does not impose $k_1=\cdots=k_s$.

### An example with six prime values

Take $u,v,w\in[T,2T]$, $k\in[T^3,2T^3]$ and $l\in[T^2,2T^2]$. Require all six numbers
$$
 \boxed{u,\quad v,\quad w,\quad u+v+w,\quad k^2+uvw,\quad l^2+l+u^2+v^2+1}
$$
to be prime. Then (2) gives $\mathfrak S T^8/(24\log^6 T)$ as the main term, $\mathfrak S=\prod_\ell\beta_\ell>0$. Indeed the four linear forms are admissible at each prime by $u=v=1,w=-1$. For $\ell>2$ there are at most two forbidden choices per quadratic. At 2 choose $k$ even and any $l$. For $uvw$ use the ternary divisor bound below. For $u^2+v^2+1$ the two-square representation count is at most $4\tau(t-1)$ by unique factorization in the Gaussian integers, with $O(T)$ choices for $w$. This verifies (1).

### Examples of every total degree

For any $d\ge2$ one may take $r=d$, all $v_j$ prime between $T$ and $2T$, and ask that $k^2+v_1\cdots v_d$ be prime with $T^d\le k\le2T^d$. The order in (2) is $T^{2d}/\log^{d+1}T$ and the local product is **exactly 1**. Conditioned on nonzero inputs, their product is uniform on the unit group. For each nonzero $k$ there is one forbidden product, so the success probability of the last value is $(\ell-1)/\ell$ after conditioning on the inputs at every prime, including 2. Thus the main term is $T^{2d}/(2d\log^{d+1}T)$. The analogous product with $k^2+k$ in place of $k^2$ is $2\prod_{\ell>2}(1+(\ell-1)^{-2})$. The degree of the polynomial in the base variables can be arbitrarily high, while the new variable $k$ is still quadratic.

More generally the product of $d$ integral affine linear forms with linearly independent linear parts has $r_i(t)\ll T^{r-d}\tau_d(|t|)$ for nonzero values on the box, where $\tau_d$ counts ordered factorizations into positive integers. Prescribing the $d$ values fixes $d$ coordinates after the others are chosen. A fixed nonzero scalar multiplier and constant translation are harmless. The estimate $\sum_{a\le Y}\tau_d(a)^2\ll Y(1+\log Y)^{d^2-1}$ follows from $\tau_d^2\le\tau_{d^2}$ by encoding a pair of weak compositions as the margins of a nonnegative integer matrix, choosing one matrix per pair at each prime power. This proves (1).

## 2. From shift exceptions to input tuples

Put $L=\log T$, $z_i=X_i^{1/8}$ and
$$
 S_i(\mathbf v)=\prod_{\ell\le z_i} s_{i,\ell}(\mathbf v),\qquad
 s_{i,\ell}=\frac{1-\nu_{i,\ell}(\mathbf v)/\ell}{1-1/\ell},
$$
where $\nu$ counts the forbidden $k_i$ residues. The factor at 2 is 1 for $b_i=0$ and $2\mathbf1_{H_i\ {\rm odd}}$ for $b_i=1$. At other primes
$$
 s_{i,\ell}=1-\frac{((b_i^2-4H_i(\mathbf v))/\ell)}{\ell-1}
$$
with a Legendre symbol in the numerator. Each product is $\ll L$ by Mertens.

The [sparse shift estimate, assertion A](weights.md) gives the count of successful $k_i$ as
$$
 (1+o(1))\,\frac{(\mu_i-\lambda_i)X_i}{2\log X_i} S_i(\mathbf v)
$$
outside $O_A(X_i L^{-A})$ values of $H_i$. A zero local factor is interpreted as a zero count. By (1) and Cauchy–Schwarz, all exceptional shifts pull back to at most $O_A(T^r L^{(C_i-A)/2})$ original inputs.
Take $A$ sufficiently large to absorb all fixed log powers from the prime densities, products and trivial bounds. The union over the fixed list is still negligible. The individual count formulas multiply pointwise on the remaining tuples. It remains to evaluate
$$
 \frac{L^m}{T^r\operatorname{vol}(\mathcal B)}
 \sum_{\mathbf v\in T\mathcal B\cap\mathbb Z^r}
 \prod_{j=1}^m\mathbf1_{L_j(\mathbf v)\ {\rm prime}}
 \prod_{i=1}^s S_i(\mathbf v).                                    \tag{3}
$$

## 3. Reducing the local products to a small primorial

Put $w=\sqrt L$. For any fixed $N$, except for $O_N(T^r L^{-N})$ inputs, the product over primes above $w$ in each $S_i$ is $1+O(L^{-1/10})$. We prove the statement first in each integer shift $t$ and then use (1).

Write $D(t)=b_i^2-4t$. The log of the tail differs from $-\sum_{w<\ell\le z_i}(D(t)/\ell)/(\ell-1)$ by $O(1/w)$. For primes above $L^K$ its mean square as a character sum over $t\asymp X_i$ is $O(L^{-K}+z_i^2/X_i)$ by averaging each pair on full periods, with error $O(1/X_i)$ per incomplete pair after the weights. For primes in $(w,L^K]$ take the $2h$-th moment with fixed integer $h$. Full periods require every prime to occur at least twice. Pairing equal occurrences bounds their contribution by $O_h((\sum_{\ell>w}(\ell-1)^{-2})^h)=O_h(w^{-h})$, since every nonzero term has even multiplicities. Total incomplete-period cost is $O_h(L^{2hK+O_h(1)}/X_i)$.
Markov at threshold $L^{-1/10}$ gives arbitrary log savings by increasing $h$ and $K$. The preceding Cauchy–Schwarz transfer proves the claim. Discarding these exceptions costs $o(1)$ in (3) by choosing $N>m+s+2$. The cutoff can now be reduced to $w$ with relative error $o(1)$ plus that discarded mass, since the products are nonnegative.

## 4. Local bounds and passage to the limit

The polynomial $D_i=b_i^2-4H_i$ cannot be a constant times a square over $\overline{\mathbb Q}$. Otherwise normalizing its square root by its leading coefficient gives a polynomial over $\mathbb Q$ by Galois invariance. Clearing its fixed denominators, the number of values of $H_i$ on the box is $O(T^{d_i/2})$. This contradicts the image size $\gg T^{d_i}/L^{C_i}$ from (1).

It follows that
$$
 \ell^{-r}\sum_{\mathbf v\bmod\ell}(D_i(\mathbf v)/\ell)
 = O(\ell^{-1/2}).
$$
Indeed strip off the even powers in the rational polynomial factorization and write $D_i=c\,U^2 V$, with $V$ nonconstant squarefree. Removing $U=0$ costs $O(\ell^{r-1})$ points. Choose an integral direction in which the highest homogeneous part of each distinct factor of $V$ does not vanish, and complete it to a nonsingular rational coordinate system. Then $V$ is generically a squarefree polynomial in that direction, by Gauss's lemma and characteristic zero. Its discriminant is a nonzero polynomial in the other coordinates. Away from finitely many primes the leading coefficient and discriminant polynomial stay nonzero after reduction. The discriminant vanishes on $O(\ell^{r-2})$ fibers for $r\ge2$, and none for $r=1$ at large primes. On other fibers apply the [one-variable Weil bound](https://www.math.toronto.edu/swastik/courses/rutgers/finitefields-F13/weil.pdf#page=2) to the quadratic character. This proves the estimate.

At each prime condition the uniform base residue distribution on all $L_j$ being nonzero. Write $\mathbb E_\ell^*$ for this expectation, and $R_\ell=\prod_i s_{i,\ell}$. For large $\ell$ the conditioning removes $O(1/\ell)$ of the mass. Thus for either $j=1,2$,
$$
 \mathbb E_\ell^* R_\ell^j=1+O(\ell^{-3/2}).
$$
All cross terms cost $O(\ell^{-2})$ regardless of repeated or dependent shifts. The density of base success is
$\sigma_\ell=1-m/\ell+O(\ell^{-2})$ by pairwise independence of the linear parts at large primes. This proves absolute convergence for
$\beta_\ell=(1-1/\ell)^{-m}\sigma_\ell\mathbb E_\ell^* R_\ell$.

For any fixed cutoff $v_0$, impose base residue classes at all primes through $v_0$. The [linear equations in primes theorem, Tao–Teräväinen, Theorem 1.6](https://arxiv.org/pdf/2107.02158#page=5) applies to the transformed fixed forms $L_j(\mathbf a+Q\mathbf t)$ on the rescaled box with $Q$ that fixed primorial. Divisibility probabilities beyond $Q$ are unchanged at primes not dividing $Q$, and the others are either zero or obstructed. Higher prime powers among the values of one nonconstant linear form cost $O(T^{r-1/2}\log T)$ points by fixing all but one variable. On primes the log weights are $(1+o(1))L$. Thus (3) with this fixed truncation tends to
$$
 \left(\prod_\ell(1-1/\ell)^{-m}\sigma_\ell\right)
 \prod_{\ell\le v_0}\mathbb E_\ell^*R_\ell .
$$
If $m=0$, use just the Chinese remainder theorem and elementary box counts.

To pass to $w=\sqrt L$, the primorial $Q$ through $w$ is $T^{o(1)}$. On each admissible base class modulo $Q$, the weighted measure on the left of (3) before inserting the $S_i$ is bounded by a fixed multiple of the independent conditioned uniform law of these residues. Indeed sieve the box in the $\mathbf t$ variables by primes $w<\ell\le T^\xi$ for $\xi=1/(1000(m+1))$. The CRT failure density is $1-\sigma_\ell\le m/\ell$. The elementary Selberg upper bound with divisor cutoff $T^{1/40}$ costs at most twice the product density. In the probability interpretation of the Selberg denominator the expected log divisor is at most $m\xi L+O(1)$ against threshold $L/40$. Counting classes for a modulus $d\le T^{1/20}$ costs $O(d^r(T/(Qd))^{r-1})$ in rounding. The sum with $3^{\omega(d)}$ weights is $\ll (T/Q)^{r-1}T^{1/10+o(1)}$, negligible. The density product is $\ll(\log w/L)^m$. This gives the asserted domination since the number of admissible classes is $Q^r\prod_{\ell\le w}\sigma_\ell\asymp Q^r/(\log w)^m$.

Under that independent conditioned law the products $\prod_{\ell\le v}R_\ell$ are Cauchy in mean square, uniformly for $v_0\le v\le w$ as $v_0\to\infty$. This follows by expanding the square of the difference and using the two absolutely convergent moment products. By the domination and Cauchy–Schwarz the same replacement costs $o_{v_0\to\infty}(1)$ in (3). Taking $T\to\infty$ first and then $v_0\to\infty$ proves (2).

The argument exploits the number of input tuples per output and the freedom to choose each $k_i$ separately. No conclusion for a prescribed tuple $\mathbf v$ or a common $k$ follows by this multiplication.
