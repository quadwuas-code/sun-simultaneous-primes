# C035: Two priced P2 tests, an absolute-error obstruction and a genuine triple mean

**55/100 (+0), jointly checked.** Neither signed estimate below is proved. The obstruction and the mean calculation are unconditional within their stated scopes. No special zero assumption. No all-input or simultaneous-primality claim.

Use [C034](pass-034.md)'s $n/2<k\le n$, $p=n+k$, $Q=k^2+n$, $X'$ the count of prime $p$, $A=n^{.08}$, $V(C)=\prod_{\ell<C}(1-f_\ell)$ for the reduced-root fractions, $W_A=X'V(A)$, $W_c=X'V(n^c)$. Write $P_2(c)$ for the number of **prime** $p$ with squarefree $Q$, $P^-(Q)\ge n^c$, $\Omega(Q)\le2$. In the two tests use ordinary inputs $Y<n\le2Y$ outside $O(Y^{.9975})$ integers, as in C034's second part. This exception allowance only pays for the unconditional parts of the tests. The mean at the end is over **all** inputs in this interval.

## Shared sieve calibration

Use [B032](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/55a10b70402918d4b416b9a26a4698de85a4de30/research/pointwise-sieve/pass-032.md)'s B2 two-sided recursion ($N=1000,S=22$, 32 simultaneous rounds). Its level $.4999$ can be replaced by $\theta=.998$ here: [C033](pass-033.md) with exponent $.9985$ and $\epsilon=.0005$ supplies moving-root distribution for the actual reduced classes. The recursion depth, numbers of assigned markers and powers of divisor weights are fixed; choose the two parameters of C031's error estimate sufficiently large. All grouped moduli for this calibration are squarefree and at most $n^\theta$. Use B032's squarefree deletion on the parent and the ordinary slab tests with strict slack. In particular the number of prime-$p$ rows with squarefree $Q$ rough at $n^c$ has liminf in $W_c$ units at least $1-H_{\lfloor 1000\theta/c\rfloor}$, and $W_c/W_A\to.08/c$ along the test sequences.

## C1: one signed tail beyond the input size

Take $c=.24$. On the preceding parent use
$$
 w=3-\log_n Q-\sum_{\ell\mid Q}(1-\log_n\ell)_+
$$
with prime indices. Then $w\le3-\Omega(Q)$ and $w\le1+O(1/\log n)$. The constant term $3-\log_n Q$ is at least $1-o(1)$, and $1-H_{4158}=.98515892616\ldots$.

For each prime $n^c\le\ell\le n$ put $u=\log_n\ell$, $R_\ell=n^{(T-u)/2}$, where $T=1.11$ or $1.12$. Use [B004](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-004.md)'s Selberg square with sifting primes $s<n^c$ of positive $f_s$, radius $R_\ell$, coefficients $\lambda_d^{(\ell)}$ and normalizer $G_\ell$. Define a **signed** coefficient at $r=\ell b$ by
$$
 \gamma_T(r)=(1-u)\sum_{[d,e]=b}\lambda_d^{(\ell)}\lambda_e^{(\ell)},
$$
and zero if there is no such assignment. The largest prime recovers $\ell$; $r$ is squarefree, $r\le n^T$, and $|\gamma_T(r)|\le12^{\omega(r)}$. Every prime factor of $r$ is below $p$ even if $r>n$.

Use $E_n(r,a)$ from [C031](pass-031.md), the actual count of primes in $(3n/2,2n]$ in the unit class $a$ minus $X'/\varphi(r)$. The missing term is precisely
$$
 \Delta_T=\sum_{n^{.998}<r\le n^T}\gamma_T(r)
 \sum_{\substack{a\bmod r,\ (a,r)=1\\(a-n)^2+n\equiv0\bmod r}} E_n(r,a).
$$
The square upper on the total marker debit has main term $\sum_\ell (1-u)X'f_\ell/G_\ell$, error $\Delta_T+o(W_A)$ by C033 on the shorter moduli. Nothing about longer moduli is used in this identity. For $F$ of [B019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-019.md), the main term in units $W_c$ has limsup at most
$$
 K_T=\int_c^1\frac{1-u}{u F((T-u)/(2c))}\,du .
$$
This normalizer is a calculation in the main-term model, not a distribution estimate beyond exponent one. C032's 10,000-cell upper sums give:

| $T$ | upper sum for $K_T$ | $(.08/c)(1-H_{4158}-\text{upper sum})$ |
|---:|---:|---:|
| 1.11 | .98041092 | .00158267 |
| 1.12 | .96601308 | .00638195 |

Values within $.00000002$. Thus for sufficiently large inputs in this scope
$$
 (1+O(1/\log n))P_2(.24)\ \ge\
 \begin{cases}
 .00158W_A-\Delta_{1.11},\\
 .00638W_A-\Delta_{1.12},
 \end{cases}
$$
with both bounds valid individually. **Either** $\Delta_{1.11}\le .0005W_A$ **or** $\Delta_{1.12}\le .005W_A$ would give $P_2(.24)>.001W_A$.

### Why taking absolute errors is invalid here

For either $T$, take primes of positive $f$ with $\log_n\ell\in[.94,.95]$, $\log_n s\in[.061,.069]$. Then $r=\ell s\ge n^{1.001}$, $R_\ell/s\ge n^{.011}$. By B004,
$$
 \lambda_s^{(\ell)}
 =-\frac{G_{\ell,s\nmid}(R_\ell/s)}{(1-f_s)G_\ell},
$$
where the numerator is the same normalizer excluding multiples of $s$ at the smaller radius. The denominator normalizer is at most $1/V(n^c)$; the numerator times $V(n^c)$ is at least $.56145\cdot.011/.24-o(1)$ by B019, since omitting $s$ changes the auxiliary probability by $o(1)$. Thus $.025<|\lambda_s^{(\ell)}|\le1+o(1)$ and
$$|\gamma_T(\ell s)|=(1-u)|2\lambda_s^{(\ell)}+(\lambda_s^{(\ell)})^2|>.0012.$$
In each unit class $X'/\varphi(r)=o(1)$, so the integer observation gives $|E_n(r,a)|\ge X'/\varphi(r)$. The absolute version with both sums absolute therefore costs at least
$$
 (.0012\log(.95/.94)\log(.069/.061)-o(1))X'>10^{-6}X'
$$
on this subfamily alone, by the ordinary slab tests. This comparison is on **nonzero coefficient support**. In particular it is not $o(W_A)$; along convergent ordinary tests $V(A)\to0$ by taking arbitrarily small fixed lower slab endpoints. No analogous lower on the signed tail follows.

## C2: a different test via the integer triple population

Now $c=.20$, $y=.667$. On the squarefree prime-$p$ parent let $N$ count prime factors of $Q$ up through $n^y$. The positive part $(1-N/2)_+$ is at least $1-N/2$. Any row with at least four factors has $N\ge2$ since $3y>2$; a positive triple has exactly one such factor. Write $\mathcal T(n)$ for the **integer-offset** high-half triples
$$
 Q=q_1q_2q_3,\quad n^{.20}\le q_1<q_2<q_3,\quad q_2>n^{.667}
$$
with distinct primes, not requiring $p$ prime. Put $T_{\rm int}=|\mathcal T(n)|$ and $T_p$ for the count with $p$ prime. For sufficiently large inputs $q_1<n^{.667}$ automatically. Therefore
$$
 P_2(.20)+\tfrac12 T_p>.0932W_A.
$$
Indeed $1-H_{4990}=.99818150185\ldots$. The upper debit in units $W_c$ from B032's recursion, on 10,000 equal cells $[l,r]$ of $[.20,.667]$, is
$$
 \sum\frac{r-l}{2l}(1+U_{\lfloor1000(.998-r)/.20\rfloor})=.76512889378\ldots .
$$
The difference times $.4$ exceeds $.09322$.

**Switch test.** Write $R=n^{.20}$, $r_\ell$ for the number of $Q$-roots modulo $\ell$ in $k$, and
$$
 J=\prod_{\ell<R}\frac{1-r_\ell/\ell}{1-1/\ell},\qquad
 g_\ell=1-\frac{(1-1/\ell)(1-f_\ell)}{1-r_\ell/\ell},
 \qquad T_0=.2449X'J.
$$
Here $g_\ell$ is the local fraction with $\ell\mid p$ conditional on $\ell\nmid Q$, not a claim of empirical independence. It is zero at $2$ or $\ell\mid n(n+1)$, otherwise $1/(\ell-r_\ell)$. Use the B004 square for $p$ with these positive local probabilities, radius and cutoff $R$, normalizer $G$ and grouped coefficients $\xi_d=\sum_{[a,b]=d}\lambda_a\lambda_b$. Put $g(d)=\prod_{\ell\mid d}g_\ell$. The test is
$$
 \sum_{d\le n^{.4}}\xi_d
 \big(\#\{k\in\mathcal T(n):d\mid p\}-T_0g(d)\big)
 \le .010 W_A ,
$$
**including $d=1$**. A stronger sufficient pair of conditions is: $T_{\rm int}\le T_0$ and the same signed bound with $T_{\rm int}$ in place of $T_0$. No such pointwise bounds are asserted.

Indeed $\prod_{\ell<R}(1-g_\ell)=V(R)/J$ and $G V(R)/J\ge.56145-o(1)$ by the canonical comparison of C031. The changes from $1/\ell$ are $O(1/\ell^2)$ apart from the anomalous primes, whose expected scaled-log cost is negligible by splitting at $n^\epsilon$. Thus the test yields
$$
 \tfrac12 T_p\le\left(\frac{.2449\cdot.4}{2\cdot.56145}+.005+o(1)\right)W_A
 <.09225W_A,
$$
and hence $P_2(.20)>.0009W_A$. This test needs signed distribution for genuine integer triples, not a marginal of divisibility in the original prime-$p$ sample.

### A genuine mean calculation for the switch at $d=1$

For the integer triples alone we prove
$$
 \sum_{Y<n\le2Y} T_{\rm int}(n)\sim \frac34 M\,\frac{Y^2}{\log Y},\qquad
 M=\int_{.20}^{.666}
 \frac{\log((2-u-.667)/.667)}{u(2-u)}\,du<.24489.
$$
Using 10,000 equal cells, the left endpoint for the logarithm and $1/u$ and the right endpoint for $1/(2-u)$ gives $.24488873$ to rounding (B019's rational log brackets suffice). The number $.666$ is the limiting endpoint, not a hard cutoff in the definition of $\mathcal T$.

For an admissible triple product $Q$ the offset is uniquely $k=\lfloor\sqrt Q\rfloor$ since $k\le n<2k$. Put $v=\sqrt Q/Y$, $t=\{\sqrt Q\}$, so $n=2vYt-t^2$. Up to boundary displacements $O(1/Y)$ the region is
$$
 .5\le v\le2,\qquad
 \max(.5,1/(2v))\le t\le\min(1,1/v).
$$
Replacing the prime thresholds $n^{.20},n^{.667}$ by the corresponding powers of $Y$ costs $O(Y^2/\log^2Y)$ products: one of the first two primes lies in a fixed-ratio band, costing $O(1/\log Y)$ in reciprocal mass, and given the first two the third has prime-count upper $O(Y^2/(q_1q_2\log Y))$. The first two primes range over fixed powers, and $q_1\ll Y^{.666}<q_2$ eventually.

On any fixed $v$-interval, first count without the $t$ cut. For $u=\log_Y q_1$, $w=\log_Y q_2$, the limiting region is $.20\le u\le.666,\ .667\le w\le(2-u)/2$. By the prime number theorem on $q_3$ in the prescribed $v$-interval and reciprocal-prime summation over $q_1,q_2$, the density in units of $Y^2/\log Y$ is
$$
 2v\,dv\,\frac{du\,dw}{u w(2-u-w)} .
$$
To justify the boundary, discard a fixed thin strip around $u+2w=2$ using the preceding upper and Mertens, then shrink it; away from the strip the ordering of $q_2,q_3$ is automatic or impossible. Integrating in $w,u$ gives $M$.

The fractional part $t$ is also uniform in this measure. For fixed nonzero integer $h$, on dyadic boxes write $m=q_1\asymp B$, $l=q_2q_3\asymp L$, $BL\asymp Y^2$, $Y^{.20}\ll B\ll Y^{.666}$. The coefficient at $l$ is at most one by unique factorization. Apply Cauchy in $l$ to the sum of $\exp(2\pi i h\sqrt{ml})$, removing this coefficient. The squared sum is
$$
 \ll_h L^2 B + L B Y\log Y.
$$
Indeed the diagonal costs $L^2 B$ and for $m\ne m'$ the remaining sum over integers $l$ in the common interval is $O_h(Y/|m-m'|)$. Its phase in turns has monotone derivative of absolute size $\asymp_h |m-m'|/Y<1/2$ eventually. The bound follows by telescoping exponentials against the inverse of the consecutive phase multiplier minus one (its supremum and total variation are of this order). Summing over $m,m'$ proves the estimate. Both terms save a fixed power against $(BL)^2$, even after dyadic summation. Trigonometric approximation on fixed intervals now gives uniform $dt$; rectangular approximation and the zero-area boundary justify the moving cuts. Finally
$$
 \int_{.5}^2 2v\big(\min(1,1/v)-\max(.5,1/(2v))\big)\,dv=3/4.
$$

For comparison,
$$
 \sum_{Y<n\le2Y}T_0(n)\sim \tfrac34(.2449)Y^2/\log Y.
$$
Indeed the factor at 2 of $J$ is one, the others $1-(\frac{-n}{\ell})/(\ell-1)$ using the Legendre symbol. Replacing $n^{.20}$ by $Y^{.20}$ costs a uniform relative $1+o(1)$ by Mertens. Through $L_0=.1\log Y$ the product has period at most $Y^{.2}$ by the prime number theorem, exact period mean 1 by CRT, supremum $O(\log Y)$ by Mertens. On any fixed proportional subinterval of $(Y,2Y]$, the log of the remaining product is
$$
 -\sum_{L_0<\ell<Y^{.20}}\frac{(\frac{-n}{\ell})}{\ell-1}+O(1/L_0).
$$
The sum's fourth moment averaged over that interval is $O(L_0^{-2}+Y^{-.2}(\log\log Y)^4)$: in the expansion only paired indices survive complete periods, each period is $\le Y^{.8}$, and incomplete periods are bounded trivially. The exceptional proportion for absolute sum $>L_0^{-.1}$ is therefore $O(L_0^{-1.6})$; the omitted contribution to the mean is negligible since both products under comparison are $O(\log Y)$. Thus $J$ has mean tending to 1 on each such interval. Partitioning and using $X'\sim n/(2\log n)$ proves the comparison.

**Limit.** The strict mean slack for $T_{\rm int}-T_0$ does not imply any pointwise upper or a bound for the terms $d>1$ with $n$-dependent coefficients. The two signed tests use different floors and different populations; they are not additive. Stop at C035 for council.
