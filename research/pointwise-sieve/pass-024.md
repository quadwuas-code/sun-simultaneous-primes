# B024: Six factors to kernel exponent .85, and a bounded-parameter two-factor test

**35/100 (+0).** B1 couples the two-copy probability bound to the split mass already used below the roughness floor. B2 uses a small-profile sieve and identifies the bounded real-zero scale. Both checked the calculations. The first result is unconditional in a specified range; the second requires extra hypotheses.

Use [B023](pass-023.md)'s high half $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $n=m r_0^2$ with $m$ squarefree, $X'=\#\{p\}$ before sieving $Q$, $z=(X')^{1/28}$, $D=z^{1.3}$, $A=n^{.08}$. Write $V(C)=\prod_{\ell<C}(1-f_\ell)$, $V_A=V(A)$, $W_A=X'V_A$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$ with $\ell$ prime and [B001](pass-001.md)'s reduced-root fractions. The squarefree $Q$ samples with $\Omega(Q)\le j$ and $P^-(Q)>D$ or $\ge A$ are $\mathcal U_j,\mathcal T_j$, respectively.

## B1: More of the uniform six-factor range

**Claim.** For every sufficiently large $n$ with $m\le n^{.85}$, $|\mathcal U_6|>.006 W_D$.

Work along a putative sequence of failures. Use the subsequential profile of B023 with $B=.85/4=.2125$, $0\le h\le2$. The case $\lambda=0$ is impossible by [C020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-020.md). Write $a=1.3/28$, $H=\int_0^a h(t)\,dt$. Select a cell
$$
 L_j=j/400,\quad U_j=\min(L_j+.0025,2a),\qquad L_j\le H\le U_j,\quad 0\le j\le37.
$$
By B023's weak convergence, $\sum_{\ell\le D} f_\ell\log_n\ell\to H$.

### A conditional tail recursion

Use the auxiliary Bernoulli product $X=\log_D d$ through $D$ from [B020](pass-020.md), and refine its $F_2$ lower grid by replacing 20 with $N=120$ and 70 with $3.5N=420$ throughout (same rounding down and running maximum). Denote this lower bound by $F_{2,N}$. This change is valid since the shifted coupling proof applies to any fixed finite mesh. Set $P_i=1$ for $i\le0$ and for $1\le i\le6N$ compute
$$
 w_k=\min\left(\frac2N,\left(\frac{U_j}a-\frac{2(N-k)}N\right)_+\right),\qquad
 P_i=\min\left(P_{i-1},\,1-F_{2,N}(i/N),\,\frac N i\sum_{k=1}^N w_k P_{i-k}\right).
$$
Then $\limsup\Pr(X>i/N)\le P_i$. For the last bound use
$$
 (i/N)\Pr(X>i/N)\le\mathbb E[X\mathbf1_{X>i/N}].
$$
Expand by included prime $\ell$. In cell $(k-1)/N<\log_D\ell\le k/N$, after fixing that inclusion, the other independent terms must sum to more than $(i-k)/N$. Their tail is bounded by that of the full product since the deleted term is nonnegative. By induction the limsup of this tail is at most $P_{i-k}$. The limiting cell masses $\sum f_\ell\log_D\ell$ are at most $2/N$ each by log-Mertens, in total at most $U_j/a$. Since the coefficients $P_{i-k}$ are nondecreasing in $k$, fill the highest cells first, giving precisely $w_k$. The other two bounds are monotonicity and the grid estimate.

### Charging the markers

Use B023's weight $7-\log_n Q/b-\sum_{\ell\mid Q}(1-(\log_n\ell)/b)_+$ on the entire squarefree $D$-unmarked pool, for which [B021](pass-021.md) gives size at least $.9687W_D$. Choose
$$
 (b,c,T,J)=
 \begin{cases}
 (.59,.39,.66,4.5),&0\le j\le17,\\
 (.56,.38,.63,5.5),&18\le j\le37.
 \end{cases}
$$
Set
$$
 v(t)=\frac{1-t/b}{t}
 \begin{cases}
 1/(1-P_{\lfloor N(.499-t)/(2a)\rfloor}),&a\le t\le c,\\
 2/(.999-t-2U_j),& c<t\le b.
 \end{cases}
$$
The normalized debit has limsup at most $\int_a^b v(t)h(t)\,dt$. Indeed the first multiplier is the [B020](pass-020.md) actual-prime square using the conditional tail bound, since $\log_n D\le a$. The second follows from its integer square using the first moment limit $H\le U_j$; throughout $c<t\le b$ we have $D<R<\ell$. The same modulus budgets hold and the sliver from $D$ to $n^a$ is negligible. The denominators are bounded away from zero.

By B023's triangular inequality, subtracting at least $L_j(1-a/T)$ from its budget for the mass below $a$, we get
$$
 \int_a^b v h\le J\left((T+B)/2-L_j(1-a/T)\right)
 +2\int_a^b(v(t)-J(1-t/T))_+\,dt.
$$
On 10,000 equal cells $[l,r]$ of $[a,b]$, use the prefactor at $l$, multiplier at $r$ (larger of the two on a straddling cell) and triangle at $r$. Subtract $.9687(7-2/b)$ from this bound. The largest results for the two groups are $-.07136386$ at $j=17$ and $-.02481353$ at $j=21$ respectively, within $.00001$. Use [B019](pass-019.md)'s rational log brackets for the refined grid. Thus the normalized weight sum has liminf at least $.024$ and positive weights are below $3.62$ and supported on $\mathcal U_6$. Since $.024/3.62>.006$, the claim follows.

## B2: Isolating the two-factor case under a bounded splitting parameter

Here is a conditional range sharper than the four-factor conclusion of [B023](pass-023.md). It is **not** the general regime. Keep the notation $\chi,L,M$ from B023 and write $\lambda_n=L\log n/M(n)$. For a constant $K>0$ let $\mathcal H_K$ mean either
$$
 \lambda_n\le K/(1+K)
 \quad\text{or}\quad
 L(\beta_\chi,\chi)=0\ \text{for some real }\beta_\chi<1,\quad
 (1-\beta_\chi)\log n\le K.
$$

There is an absolute $\delta>0$ such that for all sufficiently large $n=m r_0^2$ with squarefree $m\le n^\delta$:

* Under $\mathcal H_1$, more than $.12W_A$ rows in $\mathcal T_2$ satisfy $P^-(Q)>n^{.199}$, and more than $.026W_A$ satisfy $P^-(Q)>n^{.399}$. These counts are nested, not additive.
* Under $\mathcal H_4$, more than $.05W_A$ rows in $\mathcal T_3$ avoid $E_{.45}$, the existence of two distinct prime factors with product $\le n^{.45}$.

### A bounded real-zero scale

As in B023, otherwise extract failures with $m=n^{o(1)}$, $\lambda_n\to\lambda\in[0,1]$. The limiting split profile in B023 is $h(t)=1-e^{-\kappa t}$, $\kappa=\lambda/(1-\lambda)$, interpreted as $h=1$ for $\lambda=1$. For every fixed $x>0$, with $\sigma=1-x/\log n$, one has
$$
 \frac{\zeta(\sigma)L(\sigma,\chi)}{M(n)}
 \longrightarrow (1-\lambda)+\lambda\int_0^1 e^{xt}\,dt-\lambda e^x/x
 =1-\lambda-\lambda/x.
$$
Indeed [C019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-019.md)'s continuation at cutoff $n$ gives the initial sum and pole term, with power-saving error uniform for $x$ in any fixed compact subinterval of $(0,\infty)$. For the initial sum apply B023's measure limit; $1$ is not an atom. The limit is uniform on those compact intervals by equicontinuity of the initial integrals.

Consequently a sequence of real zeros with $(1-\beta_\chi)\log n\to x>0$ forces $\lambda=x/(1+x)$; convergence to zero forces $\lambda=0$ by [C020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-020.md). Conversely $0<\lambda<1$ gives real zeros with this scaled distance tending to $\kappa$, by bracketing $\kappa$ between two positive test points and using opposite signs (the real zeta function does not vanish there). The case $\lambda=0$ again uses C020. In particular under $\mathcal H_K$, after extraction one always has
$$
 h(u)\le 1-e^{-Ku}\le Ku .
$$
This limit relation does not equate the two alternatives as exact finite inequalities.

### Using the profile in the marker cost

On the entire squarefree $A$-rough sample use
$$
 w_{j,b}=j+1-\frac{\log_n Q}{b}
 -\sum_{\ell\mid Q}(1-(\log_n\ell)/b)_+ .
$$
Its unmarked baseline divided by $W_A$ has liminf at least $.9885(j+1-2/b)$ by B023. A positive row belongs to $\mathcal T_j$ and contributes at most $j+1-2/b+o(1)$. The point is to bound the normalized marker debit using a **smaller sifting range** while the profile is small.

Let $a=.08$, $c=.0005$, $u=\log_n\ell$. On $a\le u\le .498$, use [B019](pass-019.md)'s actual-prime marked square with both sifting cutoff and radius $n^c$. Grouped moduli are $\le n^{.499}$; the prime marker is unique. Since $V(n^c)/V_A\le\exp(K(a-c))+o(1)$ and the mean $\log_n d$ of the auxiliary product is at most $Kc^2/2+o(1)$ by the profile, the normalizer probability is at least $1-Kc/2-o(1)$ by Markov. The main multiplier against $f_\ell$ is at most
$$
 M_1=\frac{\exp(K(a-c))}{1-Kc/2}
$$
up to $o(1)$ after normalization.

For $.498<u\le b$ use B019's integer square with radius $n^x$, $x=(.999-u)/2$, sieving $p$ through that radius but $Q$ only below $n^e$, $e=\min(a,x)$. The marker exceeds the radius. The lcm lower bound with normalization $V(n^e)$ gives at least $(x-Ke^2/2-o(1))\log n$, and the product ratio to $V_A$ is at most $\exp(K(a-e))+o(1)$. Thus the corresponding upper multiplier is
$$
 M_2(u)=\frac{\exp(K(a-e))}{x-Ke^2/2}.
$$
All means and ratios hold uniformly by compactness of these positive exponent ranges and B023's profile, truncating near zero with the dimension-two bound for first moments. The aggregate errors remain $o(W_A)$ by the same BV and integer CRT arguments as B019.

### Numerical bounds

The marker limsup in units of $W_A$ is bounded by
$$
 \int_a^b (1-u/b)\frac{1-e^{-Ku}}{u}\,M_*(u)\,du ,
$$
using $M_1,M_2$ on the respective ranges. On 10,000 equal cells $[l,r]$ evaluate the two decreasing prefactors at $l$ and the multiplier at $r$, taking the larger multiplier on a straddling cell. Indeed $M_2$ increases since $Ke<1$. The sums are as follows (within $.000002$):

| $K$ | $j$ | $b$ | Upper sum | Strict debit bound |
|---:|---:|---:|---:|---:|
| 1 | 2 | .90 | .6719824 | .672 |
| 1 | 2 | .80 | .4803014 | .481 |
| 4 | 3 | .77 | 1.3125881 | 1.313 |

One rational check uses the degree-30 Taylor series for each exponential with absolute remainder at most $81\cdot 4^{31}/31!$ since the arguments have absolute value below 4. Subtract each strict debit bound from $.9885(j+1-2/b)$ and divide by $j+1-2/b$ to obtain the claimed count bounds. For $j=2$, a single marker with $u\le2-2b-.001$ already forces negative weight for large $n$. For $j=3$ and $b=.77$, two markers with exponent sum $\le .45<2-2b$ do likewise.

**Limit.** No occurrence of $\mathcal H_1$ or $\mathcal H_4$ for arbitrarily large inputs is claimed. In the two-factor population every row could still be semiprime. Equivalently on either stated $\mathcal T_2$ restriction $\mathcal B$, the prime count is exactly $(|\mathcal B|-\sum_{\mathcal B}\mu(Q))/2$, but a strict saving on this Möbius sum is missing.
