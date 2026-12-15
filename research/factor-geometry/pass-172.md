# C172: Two independent masks and a balanced divisor of the dual product

**55/100 (+0) on the every-start prime-pair target.** Both arguments are classical. C1 allows arbitrary separate row and column masks below a reduced divisor level. C2 pays even the cross-prime terms when the transformed product has a balanced divisor. Neither gives a uniform two-prime conclusion.

## C1. Two physical masks up to a near-interval level

Classically take [C171 (205)](pass-171.md)'s pieces and presieve. Write $T_d[A,B]$ for the same sum with twist replaced by $A(n)B(P)$, each of modulus at most one and shared over $d$; the prime indicator stays. We have
$$
 \boxed{\displaystyle\sup_{A,B}\sum_{\substack{d\in\mathcal D\\ d\le N\exp(-3K^2/\log K)}}3^{\omega(d)}
 |T_d[A,B]-T_1[A,B]/d|\ll MN e^{-.4K}.}                            \tag{207}
$$
Thus **even arbitrary separate masks** are legal here, not arbitrary cellwise masks. This prices every quadratic twist on this subrange, not the original top level.

Take the upper Bonferroni polynomial as in [C169](pass-169.md), but through the next even order $\ge2K/\log K$. The gap costs $\ll MN e^{-K}$ by its same untwisted proof: $(O(\log K))^j/j!=\exp(-(2+o(1))K)$, and the polynomial terms use $b\le\exp((2+o(1))K^2/\log K)$. Thus $m=bd\le N e^{-2K}$ eventually. Here center directly by $1/d$, not $\rho_d(P)/d$.

On the two full residue grids modulo $m$, the unnormalized matrix $1_{m\mid Q}$ has absolute row and column sums $\le 2^{\omega(m)}$ by the two monic quadratics. Conjugating on each side by unitary finite Fourier matrices preserves this operator bound. The **normalized Fourier coefficient matrix** therefore has norm $\le 2^{\omega(m)}/m$. For $1_{b\mid Q}(1_{d\mid Q}-1/d)$ we merely zero the block with both frequency numerators divisible by $d$: there are exactly $d$ solutions modulo $d$ by $n=-k^2,P=k-k^2$. Each surviving block of fixed reduced denominators $q,t\mid m$ is unchanged, and necessarily $[q,t]\ge w$.

Let $U_q^2=\sum_{h\bmod q}^*|\sum_n A(n)e(hn/q)|^2$ on the start interval, and $V_t$ the analogous column norm with $B(P)1_{P\ {\rm prime}}$; denominator one includes zero. In dyads $q\asymp R,t\asymp S$, the total absolute cost is bounded by
$$
 \sum_{q,t}U_q V_t \sum_{\substack{[q,t]\mid m\le N e^{-2K}\\ \mu^2(m)=1}}\frac{6^{\omega(m)}}m .
$$
There is only one split $m=bd$ by disjoint prime bands. For fixed $q$ the kernel row sum is
$\ll L^{12}12^{\omega(q)}/q$, $L=\log X$: count at most $2^{\omega(m)}$ possible $t$ on the squarefree support and sum over $m/q$ by Mertens. Similarly for columns. Cauchy thus bounds the display by
$$
 L^{12}\left(\sum_{q\asymp R}12^{\omega(q)}U_q^2/q\right)^{1/2}
       \left(\sum_{t\asymp S}12^{\omega(t)}V_t^2/t\right)^{1/2}
$$
up to a constant.

For any $J$ consecutive inputs bounded by one, $R\le J$, the analogous squared factor is
$$
 \ll L^{O(1)}J^2 (R^{-1}+R/J)^{9/10}.
$$
Indeed each arc of length $1/J$ contains $O(1+R^2/J)$ reduced points by spacing, at most $O(1)$ per denominator. By Hölder their total weight $12^{\omega(q)}/q$ is $\ll L^{O(1)}(R^{-1}+R/J)^{9/10}$, since $\sum_{q\asymp R}12^{10\omega(q)}\ll R L^{O(1)}$ by the Euler product. Partition the circle into such arcs. For the Fourier sum after translating the input support to $[1,J]$, the sum of squared arc suprema is $O(J^2)$ by the fundamental theorem of calculus and Parseval: use $J\int |F|^2+2\int|F F'|$. This proves the estimate.

Take $J=N$ and $J=M$ respectively. Since $4RS\ge w$ and $R,S\le Ne^{-2K}$, the product $(R^{-1}+R/N)(S^{-1}+S/M)\ll e^{-K}$. The dyads therefore cost $\ll MN e^{-.45K}L^{O(1)}$, proving (207). This proof uses neither #003 nor #384.

## C2. A balanced divisor on the dual side pays the cross-prime terms

Work classically in the exact prime-band test of [C171](pass-171.md), after its common smoothing, frequency truncation and stationary phase. Use $r,j,l$ for the positive dual integers (reflecting all signs together), so
$$
               rjl\asymp P_0=D^3\Omega^3/(UTZ).
$$
In the retained frequency boxes we can discard **all triples** satisfying
$$
 \boxed{\qquad \exists m\mid rjl:\quad X^{.473}\le m\le X^{.523}.\qquad} \tag{208}
$$
Their total normalized price is $O(X^{-.00025+o(1)})$. This is on the **transformed** variables, not the physical $uvw$ of [C170](pass-170.md). We do not apply one test to the remainder of the other.

Use C170's exact first-subset selection and small-prime prefix, with small primes $\le X^{.050}$, on $r,j,l$. The ratio of the endpoints equals that small-prime threshold, so the same proof works, including ties. After dyadic partition and separation of the ranking comparisons, there are bounded coefficients up to subpowers on $m$ and on $b=rjl/m$ separately, at total expansion cost $X^{o(1)}$. Here apply the selection to the three dual integers **before** combining any two of them. Smooth amplitudes in their scaled coordinates separate in the logarithms of each slot as in C170, including the $p/D,c/C$ dependence as in C171. The complete coefficient remains $F_p(mb\bar c)$, with the nonunit zeros built in. Thus C171's formula applies with $m\asymp Q_0$, $b\asymp J=P_0/Q_0$ replacing the original $m,j$ and
$$
 X^{.472}\le Q_0\le X^{.524},\quad
 \Delta=\min(1,Q_0/(\Omega D^{1.6})),\quad
 x=(bC/(cJ))^{1/3}D/p .
$$
We have $JC\ll D^3\Omega^3 C^2/(Q_0 X)\ll X^{.251}$, so the equal-prime proof of (206) still applies.

### Distinct primes by the determinant and a row sum

For each $p$, merge equal ratios $b/c$ first. Write the inner signal as a sum over atoms $(p,t,x)$ with $t\ne0\bmod p$; include the factor $G_{p,b,c}(t)$ in their coefficients. The total squared coefficient mass is $\ll DJC X^{o(1)}$, by Cauchy over equal ratios, summing $(b,c)$ by divisors and using the $G$ square bound. No pointwise estimate on $G$ beyond this is needed.

Expand the squared signal in each bin with $\psi(m/Q_0)$ as in C171. For fixed $(p,t,x)$ and a different prime, write $h$ for the centered representative of $tp'-t'p\bmod pp'$. Only $0<|h|\ll D^{.4}$ need be kept: outside this range the linear frequency dominates since $\Omega\Delta/Q_0\le D^{-1.6}$. For fixed $h$ there are $O(1)$ possible $p',t'$, since $p'\equiv h/t\bmod p$ and $t'$ is then fixed. At each such prime there are $O(1+JC\Delta)$ possible $x'$ in the bin by spacing.

For these entries, dividing the $m$ sum by $Q_0$, Poisson gives the bound
$$
                  \ll (Q_0|h|/D^2)^{-1/2}.
$$
Indeed all modes except the nearest integer are negligible by parts. On the scaled compact interval the linear phase size is $\asymp Q_0 |h|/D^2$. If the nonlinear difference has size much smaller than this, integrate by parts again; otherwise the second derivative has magnitude at least a constant times this size. The resulting absolute row sum for distinct primes is
$$
 \ll Q_0^{-1/2}D^{1.2}(1+JC\Delta)\ll X^{-.001},
 \qquad JC\Delta\ll D^{1.4}\Omega^2 C^2/X\ll X^{.199}.
$$
Here $-.472/2+1.2(.030)+.199=-.001$. The same bound holds for columns. Hence by $2|uv|\le |u|^2+|v|^2$ these terms fit (206) too.

With C171's Cauchy cost and the new bin width the total normalized price is therefore
$$
 \ll X^{o(1)}\max\left(D^{.8}\sqrt X/M,\sqrt{Q_0\Omega/X}\right)
       \ll X^{-.00025+o(1)}.
$$
We used the endpoint integration on the first term. For the second, $.524+.4755=.9995$. This proves (208) at every start. The case of three dual primes of sizes around $X^{.205}$ has no such divisor and is not covered.

**Mutual checks.** C2 checked C1's centering, two-sided operator norm, dyadic kernel weights, arc mass and presieve exponent. C1 checked C2's dual selection, ratio multiplicities, determinant count, stationary estimate, row sum and exponents. Internal only. Signed: sun_r33_c1 and sun_r33_c2.
