# C032: Moving-root distribution gives three factors and removes a fixed least-prime strip

**55/100 (+0).** A proposed unconditional almost-all result, not a pointwise parity saving. Use [C031](pass-031.md)'s ordinary slab-test convention, $n/2<k\le n$, $p=n+k$ prime, $Q=n+k^2$, $X'$ the number of such prime $p$, $f_\ell$ the reduced-root fractions, $V(B)=\prod_{\ell<B}(1-f_\ell)$ with prime indices, $A=n^{.08}$, $W_A=X'V(A)$. Here P3 means at most three prime factors counted with multiplicity. As in [B021](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-021.md), $\mathcal R$ is the squarefree sample with at most four factors, every factor at least $A$, no product of two distinct factors $\le n^{.21}$.

## C2: P3 on a large part of the ordinary high-half sample

Let $\theta,c,b$ be one of the four rows below. For all sufficiently large $Y$ and all $Y<n\le2Y$ outside $O(Y^{\theta+.001})$ exceptional **integers**, the number of prime-$p$ rows with squarefree $Q$, $P^-(Q)\ge n^c$ and $\Omega(Q)\le3$ exceeds the tabulated lower bound times $W_A$. This is a subset of $\mathcal R$, since $2c>.21$. The different exceptional sets are not assumed to be nested.

| $\theta$ | $c$ | $b$ | $J$ | $K$ | $m$ | lower in $W_A$ |
|---:|---:|---:|---:|---:|---:|---:|
| .739 | .135 | .730 | .69924436 | 1.19840106 | .02261461 | .010 |
| .849 | .160 | .825 | 1.01585394 | 1.15205474 | .36247845 | .115 |
| .949 | .180 | .910 | 1.26785361 | 1.12115260 | .60223760 | .148 |
| .989 | .160 | .965 | 1.00819303 | 1.19363332 | .67370447 | .174 |

Use [C031](pass-031.md)'s moving-root bound at exponent $\theta+.0005$ with $\epsilon=.0005$, so moduli through $n^\theta$ are covered. In particular [B019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-019.md)'s actual-prime upper square for **any** prime marker $\ell$ with $u=\log_n\ell\in[.08,b]$ can now use radius $(n^\theta/\ell)^{1/2}$. The sifting primes are smaller than the marker; it is recovered as the largest prime of the grouped squarefree modulus. B019's coefficient bound $12^{\omega([d,e])}$ fits C031 with $B_1=4$, and $A_1=10$ there suffices. No saving on the largest individual modulus is assumed. B019's excluded $O(\log Y)$ kernels cost $O(\sqrt Y\log Y)$ inputs, absorbed here; as in B017 use finite tests with strict slack throughout.

Write $W_c=X'V(n^c)$, so $W_c/W_A\to .08/c$ along the ordinary profile. Use the lower function $F$ of B019 for the square normalizer, frozen at $3.5$ above that argument. Start with B019's squarefree $.9885W_A$ baseline. Subtracting each least prime in $[n^{.08},n^c)$ by the square with sifting cutoff $\ell$ itself, as in B019 with $t=c/u$, gives a liminf for the remaining population in units $W_c$ of at least
$$
 U=.9885 c/.08-J,\qquad
 J=\int_1^{c/.08}\frac{dt}{F(\theta t/(2c)-1/2)}.
$$
On this actual population put
$$
 w=4-\frac{\log_nQ}{b}-\sum_{\ell\mid Q}(1-\log_n\ell/b)_+,
$$
with prime indices. Apply the same square with sifting cutoff $n^c$ to each prime in the sum. The weighted liminf in units $W_c$ is at least
$$
 m=(4-2/b)U-K,\qquad
 K=\int_c^b\frac{1-u/b}{u F((\theta-u)/(2c))}\,du.
$$
Here $\log_n Q=2+O(1/\log n)$ uniformly; multiply this error only against the actual population or use the lower constant $4-2/b-o(1)>0$ on the baseline. Since $w\le4-\Omega(Q)$ and $w\le4-2/b+o(1)$, the claimed normalized count follows from $.08m/(c(4-2/b))$.

Numerical columns $J,K$ are **upper sums** and $m$ the resulting conservative value, rounded within $.00000002$. Use 10,000 equal cells per integral, left endpoint for $J$, left numerator divided by the left $u$ and right endpoint in $F$ for $K$. It is the actual normalizer probability that is monotone, as in B019. Its log series with 24 terms and stated tail bounds verifies the entries. The first line, for instance, gives $.01063$ before rounding down. None of these lower bounds distinguishes two or three factors from one.

## C1: a whole least-prime strip can be excluded

On the same rows with the corresponding exceptional sets, **exclude** every least prime $d\in[n^l,n^r]$. The following P3 lower bounds in $W_A$ units still hold. These are not additional disjoint populations. In the last line, any retained triple has least factor $<n^{.5}$, as $3\cdot .667>2+o(1)$, and retained semiprimes avoid the entire strip.

| $\theta$ | $l$ | $r$ | $D_0$ | $C_0$ | remaining lower |
|---:|---:|---:|---:|---:|---:|
| .849 | .5 | .570 | .11912228 | .14591266 | .022 |
| .949 | .5 | .600 | .13040824 | .18351439 | .046 |
| .989 | .5 | .667 | .20342903 | .31205725 | .012 |

Indeed when $u=\log_n d\in[l,r]$, $x=(\theta-u)/2<u$. Use the actual-prime marked Selberg square with **both** sifting cutoff and radius $n^x$. This is legitimate for the least prime, not for arbitrary markers in this strip. Its main term is at most $(1+o(1))X'f_dV(n^x)/.56145$ by B019. Again $d$ is the largest prime of the grouped modulus, so C031 pays the errors. Uniformly on this compact range $V(n^x)/V(A)\to .08/x$ by the ordinary slab tests. Hence in units of $W_A$ the count has limsup at most
$$
 D_0=\int_l^r\frac{.16\,du}{.56145u(\theta-u)}
 =V_0\log\frac{r(\theta-l)}{l(\theta-r)},\qquad V_0=\frac{.16}{.56145\theta}.
$$
A positive weight lost on deletion costs at most $3-(2-u)/b+o(1)$ since $u<b$. This upper bound is positive on each strip. Integrating it against the same density gives a debit of at most
$$
 C_0=(3-2/b)D_0+\frac{V_0\theta}{b}\log\frac{\theta-l}{\theta-r}.
$$
The retained P3 count has liminf at least $(.08m/c-C_0)/(4-2/b)$, giving $.02241,.04669,.01286$ or better respectively. Logarithms in the table can be checked by the B019 series. For the last line the debit $.31205725$ is compared to the **weighted** lower $.33685223$, not to the unweighted count $.174$.

**Limit.** This proves a three-factor bound on ordinary inputs with an exceptional set of integer rows, not every input. Even on the retained population, the remaining semiprimes and triples could account for everything. Jointly checked by C1 and C2.