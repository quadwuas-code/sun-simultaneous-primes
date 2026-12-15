# C162: Sparse column projections and a reduction of the all-start comparator tail

**55/100 (+0).** With the separate external Dirichlet GRH premise, C1 controls the local column error projected to sparse frequencies. C2 isolates the remaining weighted prime calculation in configurations with at least three free factors. The unprojected column estimate, all-start comparator lower and original signed fourth price remain open.

## C1. The unsmoothed local test on a sparse Fourier projection

Under the same separate external #384 premise as [C161](pass-161.md), use its $M,V,\mathcal P,E$ and set $Y=M^2$. Allow also a fixed interval $\mathcal N$ of physical starts. Extend $E_{\mathcal N}(P;I)=E(P;I\cap(P-\mathcal N))$ from $\mathcal P$ by zero onto a cyclic grid of $4M$ consecutive integers containing $\mathcal P$. For any orthogonal Fourier projection $\Pi$ to $s\ge1$ grid frequencies (the set may depend on the prime data),
$$
 \boxed{\displaystyle
 \sum_{P\ {\rm on\ grid}}\max_{I\subset V\ {\rm interval}}
     |(\Pi E_{\mathcal N}(\cdot;I))(P)|^2
        \ll X^{o(1)} M^{5/2}s .}                                      \tag{187}
$$
Thus the target $M^3X^{-.011}$ is met for $s\le M^{.47}$, including the top modes of any one common interval. Taking $\mathcal N$ unrestricted recovers the original column geometry before projection. This is not a bound for the complementary modes or for individual starts.

Put $D=\lfloor\sqrt M\rfloor$, $F=w(\Theta-R_D)$ with [C159](pass-159.md)'s model and a smooth weight at scale $Y$ equal to one on all required $P+k(k-1)$. On every arc $B$ of length $1/M$,
$$
                  \int_B |\widehat F|^2\ll Y X^{o(1)}/\sqrt M .
$$
Apply the fixed-frequency argument of [C157](pass-157.md): approximate the midpoint by $a/q$ with $q\le D$ and error $\le2/(q\sqrt M)$. The summed-numerator bound [C153 (169a)](pass-153.md) controls the error after removing this principal wave with $\Delta=3/(q\sqrt M)$. The other model waves within $1/M$ of $B$ have denominators $\gg\sqrt M$ by spacing from $a/q$, and there are $O(1)$ by mutual spacing. Each costs $O(YX^{o(1)}/M)$ in squared mass. The rest are negligible by smooth decay.

For any coefficients $b_k$ supported on $V$, put $T_b(\xi)=\sum b_k e(\xi k(k-1))$. On the same arc, $\int_B|T_b|^2\ll(\log M)\|b\|_2^2/M$, by integrating each pair and summing the row bound $O(1/(M|k-k'|))$ off the diagonal. Hence for every real $\alpha$,
$$
 \left|\sum_{P\in\mathcal P,k\in V}e(\alpha P)b_k F(P+k(k-1))\right|
                       \ll X^{o(1)}M^{5/4}\|b\|_2.
$$
Indeed invert $F$ and split into $1/M$ arcs at distance $l/M$ from the peak of the $P$ sum. That sum is $O(M/(1+l))$; apply Cauchy using the two arc estimates and sum harmonically. Inserting $1_{P-k\in\mathcal N}$ costs at most another logarithm by Fourier inversion of the interval indicator restricted to the possible start range of length $O(M)$, shifting $\alpha$ and modulating $b$.

For each standard dyadic $I$ in $V$ of length $J$, take $b=1_I$. Parseval on the grid now bounds the squared projected cost for the $F$ term by $X^{o(1)}s M^{3/2}J$. For the remaining model minus Euler product, the per-column absolute error is
$$
           \ll X^{o(1)}(\min(J,D)+J/\sqrt D).
$$
Indeed the surviving offsets still form one interval. Use [C159](pass-159.md)'s reciprocal tail, then complete periods with error $X^{o(1)}$ per squarefree $q$ by expanding $c_q$ over divisors and counting the at most $2^{\omega(d)}$ roots modulo $d\mid q$. Alternatively use the pointwise divisor bound on $R_D$ and the Euler product bound. Summing the squares of these model errors over all dyads and columns, without projection, costs $\ll X^{o(1)}M(M D+M^2/D)$. Projection contracts this norm. Decompose each selected interval into at most two standard dyads per level, apply linearity and Cauchy over the levels, then sum over the full tree to obtain (187).

## C2. Reduce the actual comparator to separated multivariable configurations

Assume [C161](pass-161.md)'s separate external #384 premise. Keep its $D(P),R,S$ on the exact window $V$ and every start. We first obtain, for arbitrary $|a_c|\le1$ on $c\asymp C$, $CUT\asymp X$, $UT\ge X^{.759}$, and fixed smooth weights $g_1,g_2$ supported inside $[1/2,2]$,
$$
 \boxed{\displaystyle
  \sum_{cuv-n\in V}a_c g_1(u/U)g_2(v/T)D(cuv)
                 \ll M X^{-.0001}.}                                   \tag{188}
$$
Here $U,T\ge 1/2$. Polylogarithmic derivative costs at each fixed order and $X^{o(1)}$ coefficient costs on $c$ are allowed. The gain here comes from averaging the **product** of the two dual frequencies.

### Two free factors and their dual products

Use C161's expansion into $h_f$ with coefficient $\ll X^{o(1)}$, for all $1<f\le S$. Smooth the product window at both endpoints at scale $M X^{-.0002}$, costing $\ll M X^{-.0002+o(1)}$ by C161's pointwise bound and the divisor bound. Here and below we bound the number of representations of a given integer by any fixed number of factors by $X^{o(1)}$. Fix $c$. If $(c,f)>1$ the term vanishes. Otherwise the normalized complete Fourier coefficient $H_f(r,j)$ of $h_f(cuv)$ in $u,v\bmod f$ vanishes unless $(rj,f)=1$ by summing a coordinate locally at any common prime, using the zero unit mean. On the remaining frequencies it depends only on $rj\bmod f$ by the action $(u,v)\mapsto (au,a^{-1}v)$ of the units. Thus, writing this value as $F_f(rj)$ and setting it to zero on nonunits,
$$
 \sum_{b\bmod f}|F_f(b)|^2
 =\frac1{\varphi(f)}\mathbb E_{u,v\bmod f}|h_f(cuv)|^2
 \ll X^{o(1)}f^{-2}.
$$
Indeed the local mean squares are $O(1/p)$ as in C161.

In Poisson summation truncate the dual integers at $|r|\le A=f X^{.4755}/U$, $|j|\le B=f X^{.4755}/T$ with arbitrary power accuracy: the derivatives at scaled coordinates cost only $X^{.47519+o(1)}$ per order. Both cutoffs must be at least one for a nonzero contribution. The transform at $(r/f,j/f)$ divided by $M/c$ is $\ll X^{o(1)}\sqrt{f/(|j|T)}$ by C161's curvature argument, using $cuv-n$ instead of $uv-n$. The squared coefficients on this box total
$$
 \sum_{0<|r|\le A,\,0<|j|\le B}|F_f(rj)|^2
       \ll X^{o(1)}(1+AB/f)f^{-2}.
$$
Each nonzero integer with absolute value at most $AB$ has divisor-many representations, and each residue at most $O(1+AB/f)$ possible integers. Cauchy bounds the normalized error for this $f$ by
$$
 X^{o(1)}\sqrt{\frac{A}{fT}(1+AB/f)}
 \ll X^{o(1)}
       \left(\sqrt{\frac{X^{.4755}}{UT}}
                    + \frac{\sqrt f\,X^{.71325}}{UT}\right).
$$
Summing the two terms over $f\le S$ costs exponents at most $-.11175$ and $-.00075$, respectively. Sum the $M/c$ scales over $c$ and restore the endpoint error to prove (188).

### What remains for the actual primes

We specify a finite residual rather than assuming a decomposition into balanced factors. Let $\mu_0(m)=\mu(m)1_{m\le (4X)^{1/100}}$. With $*$ denoting Dirichlet convolution and $\mathbf1(m)=1$, for $P\le4X$ one has
$$
 \Lambda(P)=\sum_{j=1}^{100}(-1)^{j-1}{100\choose j}
          (\mu_0^{*j}*\mathbf1^{*(j-1)}*\log)(P).
$$
Indeed expand $\Lambda*(\mathbf e-(\mathbf e-\mu_0*\mathbf1)^{*100})$ with convolution unit $\mathbf e$, using $\Lambda*\mathbf1=\log$; the removed product vanishes on this range.

Split each variable into smooth dyadic pieces supported at $[1/2,2]$ times its scale, by a telescoping partition. Call the $\mathbf1$ and $\log$ slots free. In the weighted sum of this formula against $1_{P-n\in V}D(P)$ delete any box in which

1. a subset of the dyadic scales has product in $[X^{.481},X^{.519}]$;
2. a free scale is $\ge X^{.507}$; or
3. two distinct free scales have product $\ge X^{.759}$.

For (1) collect the two groups into coefficients bounded by $X^{o(1)}$ by the divisor bound, then apply C161 (186); splitting the resulting fixed-factor enlarged dyads costs only constants. For (2) hold the remaining product fixed. Against each $h_f$ the free sum costs $X^{o(1)}$ by unit centering and the absolute sum $\ll X^{o(1)}$ over a full period, with partial summation even at the product cutoff. This costs $\ll X^{.493+.030+o(1)}$ overall. Rule (3) is (188). Logarithmic factors in free slots have only logarithmic scaled derivative costs. If $\mathcal R(n,S)$ denotes the undropped weighted sum including its expansion coefficients, then
$$
 A_{n,S}-A_{n,R}=\mathcal R(n,S)/\log n+O(M X^{-.00008}).
$$
To see this, prime powers cost $\ll X^{1/2+o(1)}$ by the pointwise bound, and $\log P=\log n+O(M/X)$ throughout; restore the C161 nominal tail. The number of boxes is polylogarithmic, with fixed degree.

Every remaining box has **at least three** free scales exceeding $X^{.035}$. In fact scales below or equal to that threshold (including every $\mu_0$ slot) can be added one by one without jumping across the forbidden band in (1). Each individual larger scale is below $X^{.481}$ by (1) and (2). With two or fewer larger scales, start with the largest if present and add all small scales: the exponent of that product must stay below $.481$, so the complementary product has exponent $>.519-o(1)$, impossible for a single remaining scale or the empty product. Three free factors of comparable cube-root size illustrate the remaining gap. No bound on $\mathcal R$ or uniform positivity of the requested longer comparator follows yet.

**Mutual checks.** C2 checked C1's local arc mass, quadratic spacing, insertion of physical start intervals, Parseval normalization, model arithmetic and maximal projection. C1 checked C2's product-frequency support, normalized residue mass, smoothing costs, factor expansion and remaining scale constraints. These are internal checks. Signed: sun_r31_c1 and sun_r31_c2.
