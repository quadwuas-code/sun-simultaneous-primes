# B197: Fourier cancellation across starts and the remaining quadratic prime replacement

**R38 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Fourier-expand the pulled-back discrepancy, not the absolute error

On #003, [B196 (84)](pass-196.md) holds with
$$
                   \boxed{|\mathcal E_X|\ll X^{.740}.}             \tag{85}
$$
The exceptional starts are still independent of $\epsilon$. We do **not** improve B196's sum of absolute progression errors to this exceptional-set bound.

### First remove the small primitive conductors uniformly

Use squarefree $q\le X^{.868}$ and the root sets $R_q(n)$ of B196. We will sum the prime discrepancy with weights $c_q(n,z)$ of size $X^{o(1)}$ common to all roots at $q$, allowing an integer cutoff $1\le z\le 2X$. Assume each weight is a sum of $X^{o(1)}$ separated terms $g(n)h(z)$, each factor of sup plus total variation $X^{o(1)}$. The functions may depend on $q$. All bounds are uniform given those envelopes.

The principal and induction errors and primitive conductors $f\le X^{.05}$ cost $O(X^{.96})$ uniformly as in B196. Up through $X^{.15}$ the remaining conductors cost $O(X^{.98})$. Indeed on $f\asymp F$ it suffices to bound
$$
 \frac1F\sum_{f\asymp F}\sum_{\chi\bmod f}^*
        \max_{y\le4X}\left|\sum_{m\le y}\chi(m)\Lambda(m)\right|.
$$
The omitted factors are subpowers, by counting multiples as in B196 and partial summation; proper powers cost $X^{.5+o(1)}F$. With $U=X^{.05}$ use the identity
$$
 \Lambda=\mu_{\le U}*\log-\mu_{\le U}*\Lambda_{\le U}*1+
           \Lambda_{\le U}+(\mu_{>U}*1)*\Lambda_{>U}.
$$
The first three terms cost $O(X^{o(1)}U^2 F^2)$ by the complete-period bound and partial summation. For the last, on dyadic lengths $M,N\gg U$, $MN\ll X$, Cauchy and B196's multiplicative large sieve give
$$
 X^{o(1)}\frac{\sqrt{MN(F^2+M)(F^2+N)}}F
 \ll X^{.5+o(1)}(F+\sqrt M+\sqrt N+\sqrt X/F)
 \ll X^{.975+o(1)}.
$$
To separate the product cutoff use truncated Perron at $\lfloor y\rfloor+1/2$, abscissa $1/\log X$ and height $X^4$: the half-unit gap gives $O(X^{-3+o(1)})$ error per pair and the kernel's absolute integral costs $O(\log X)$. The transformed coefficients are divisor-bounded uniformly in the integration variable. This also handles the maximum.

### Two large sieves and the repeated frequencies

For a dyadic prime interval $J$ in the binary decomposition of prefixes through $4X$, let $E_{q,J}(a)$ be the B196 prime discrepancy on that interval retaining only primitive conductors $>X^{.15}$ (after induction). Set
$$
  F_{q,J}(n)=\sum_{a\in R_q(n)}E_{q,J}(a)
           =\sum_{\alpha\in q^{-1}\mathbb Z/\mathbb Z}b_{q,J}(\alpha)e(\alpha n).
$$
Over $q\asymp D$, Parseval modulo $q$, the two root multiplicity bounds of B196, and its character square argument give
$$
 \sum_{q,J,\alpha}|b_{q,J}(\alpha)|^2
   \le\frac{X^{o(1)}}D\sum_{q,J,a}|E_{q,J}(a)|^2
   \le\frac{X^{1.868+o(1)}}D .
$$
Indeed $X^2/F\le X^{1.85}$ and $XF\le X^{1.868}$; all dyadic intervals at a given depth are disjoint. For reduced denominator $t\asymp T$ the number of pairs $(q,\alpha)$ is $O(DT)$, including zero at $t=1$. Thus $T\le X^{.130}$ costs at most $X^{.999+o(1)}$ pointwise by Cauchy, including the logarithmically many intervals in the prime prefix.

For $T>X^{.130}$ combine equal frequencies by Cauchy at cost $O(D/T)$ in squares. For fixed scalar weights $a_q$ the [dual additive large sieve](pass-096.md), spacing $\gg T^{-2}$, gives
$$
 \sum_{X<n\le2X}\left|\sum_{q,\alpha}a_q b_{q,J}(\alpha)e(\alpha n)\right|^2
 \ll (X+T^2)\frac D T\sum_{q,\alpha}|a_q b_{q,J}(\alpha)|^2.
$$
To use moving weights, decompose $g,h$ into weighted suffix indicators by successive differences, then each suffix into $O(\log X)$ binary intervals. This writes $c_q$ as a sum on common binary rectangles $I\times K$ in $(n,z)$, with coefficient absolute sum $X^{o(1)}$ per $q$. For any $n,z$ and prime prefix only polylogarithmically many triples $I,K,J$ contribute. Apply Cauchy over these, then sum over **all** triples, dropping the rectangle restrictions only after squaring. This allows arbitrary $z$ and prime prefix at each $n$. Apply the last bound with $a_q$ the rectangle coefficient, using the coefficient square sum per modulus. Since $X/T+T\ll X^{.870}$ the total square is $\le X^{2.738+o(1)}$. At threshold $X^{.9995}$ the bad count is $X^{.739+o(1)}$, even after the dyadic sums. This proves the required power saving outside (85).

### Why the actual test fits

Repeat B196 on Full and first-level Ret. For the latter use [B150](pass-150.md)'s orders $10+2\max(j-4,0)$ instead. The relative error is $\le10^{-8}$ on absolute comparison mass $\le64(.246)$; the exponent is at most $.841+21.25b=.8675625$. Full uses $.531+O(\sqrt\epsilon)$ as before. At later levels use [B185](pass-185.md)'s **integer** square with the retained list prescribed as well and no gap exclusion. Sieve $Q$ through $n^v$ off the prescribed primes. The multiplier against the reciprocal products is at most $13a/v$ in the limit since $2/(.9999-.8435-2v)<13$. Thus in B196's last series replace the initial 2 by 13 for this physical tail, costing $<3\cdot10^{-8}$. The total slack still fits $.00315$.

Here are the coefficient details. For Full take the real cutoff $z=n^\epsilon$ for the Bonferroni blocks. Its dependence may be indexed by integers: on $1\le z\le 2X$ block membership changes only at integer powers $p^{2^j}$, with consistent endpoint convention. At each $q$ the selected divisor and sifting blocks are therefore fixed on $O(1+\omega(q)\log\log X)$ intervals. The starting even order can be unioned over $O(1+\log X)$ choices since beyond the number of factors all coefficients stabilize. For first-level Ret, $z$ occurs only in the requirement that every prescribed prime of $m$ exceed $z$. All the other thresholds of the sieve blocks, marked primes, product stops and prefix sums change at most once each as $n$ varies, for each allocation. There are at most a fixed divisor power times logarithms of such allocations: the sifting block of each prime is forced, and a corrected block is distinguished by its order. On the resulting pieces the signed weights have variation $X^{o(1)}$: the finitely many marked kernels are piecewise Lipschitz, $Y$ is Lipschitz, and the retained coefficient at fixed list is a linear combination of the positive and negative parts of $Z_h$. Taking either part preserves the variation bound. Thus the separated-weight condition holds including the two signs of the sieve inequalities. The low part $L_0$ still uses [B188](pass-188.md) directly. This proves (85), not a pointwise estimate on the remaining starts.

## B2. Remove the quadratic prime after the two linear replacements

Keep [B196](pass-196.md)'s $H,L,z,P,M,Q,W_z$. On #003, let $Z=\exp(L^{.15})$. For any fixed $B>0$, uniformly for a common interval $I\subseteq[H]$ and common class $k\equiv c\bmod r$,
$$
 \boxed{\displaystyle
 \sum_{X<n\le2X}\left|\sum_{k\in I,\ k\equiv c\ (r)}
 W_z(P)W_z(M)\big(\Lambda(Q)-W_Z(Q)\big)\right|\ll_B XH L^{-B}.}       \tag{B}
$$
$Z$ is **larger** than $z$: the quadratic replacement must pay for opening the linear wheels. The modulus may vary with $X$ here; usefulness at the class's relative scale is a separate matter.

### A quadratic convolution against every linear frequency

Put $Y=H^2$, $T=\exp(L^{.13})$. On any tile of at most $Y$ consecutive starts with integer left boundary $a$, restrict $F=\Lambda-W_Z$ to $(a,a+2Y]$ and set it to zero elsewhere. On $\alpha$ with $\|q\alpha\|\le 2T/Y$ for some $1\le q\le T$,
$$
 \left|\sum_m F(m)e(-\alpha m)\right|\ll Y\exp(-L^{.18}).
$$
Indeed on each unit class modulo $q$ and each prefix of the support, the $\Lambda$ sum equals the length divided by $\varphi(q)$ up to $O(X^{.90} L^{O(1)})$ by [B150](pass-150.md)'s Perron estimate including the principal pole. On nonunits the total prime-power cost is $O(L^2)$. The wheel vanishes on nonunits. In a unit class all primes of $q$ are already avoided; use adjacent Bonferroni orders near $L^{.21}$ on the others. The same main term follows by CRT, with error $\ll Y\exp(-L^{.20})$: the reciprocal sum is $O(\log L)$, the first omitted factorial tail beats $\exp(-L^{.21})$, and the number of rounding errors is $\exp(O(L^{.36}))$. Sum classes and use partial summation at cost $O(T^2)$ in all. Localizing to $Y$ before this step avoids a loss $X/Y$ against a subpower saving.

Off those arcs, uniformly in real $\theta$,
$$
 \left|\sum_{k\in I}e(\alpha k^2+\theta k)\right|^2\ll H^2 L/T.
$$
Take a reduced approximation with $q\le Y/T$ and $|\alpha-a'/q|\le 2T/(qY)$ by Dirichlet; then $q>T$. Difference once and bound by $O(H+\sum_{1\le h\le H}\min(H,\|2h\alpha\|^{-1}))$. In each block of $\lfloor q/10\rfloor$ differences the phases are separated by $\gg1/q$ by the approximation. Thus the cost is $O((1+H/q)(H+q\log q))$, as required.

The major arcs have measure $O(T^3/Y)$. By Plancherel over integer starts, the squared $\ell^2$ norm of $\sum_{k\in I}e(\theta k)F(n+k^2)$ is the integral of the product of these two squared transforms. On the major arcs use the first bound and the trivial $H$; elsewhere use the second and $\sum |F|^2\ll YL^2$. By Cauchy on the tile its $\ell^1$ cost is $\ll YH T^{-1/3}$. The common class indicator has Fourier mass one, so it costs nothing extra.

### Expand the joint survival only once

Apart from $O(L^2)$ normalization, the two linear wheels avoid $k\equiv\pm n\bmod p$ for all $p<z$. Truncate inclusion-exclusion at $j=2\lceil L^{.01}\rceil$. The error per row, even multiplied by $|F|$, summed over $k$, is smaller than $H L^{-B}$ for every fixed $B$: before logarithmic multipliers it costs at most
$$
 H\frac{(\sum_{p<z}2/p)^{j+1}}{(j+1)!}+\exp(O(L^{.11})).
$$
Indeed each subset of $i$ primes gives at most $2^i$ residue classes modulo their product, counting coincident choices once. Expand each class in characters of $k$; for a fixed product the frequencies are independent of $n$, with coefficient at each frequency bounded by $2^i$ divided by the product even when residues depend on $n$. The summed absolute envelopes therefore cost only $\exp(O(L^{.11}))$, absorbed by $T^{-1/3}$ even after normalization. Sum over $O(X/Y)$ tiles to prove (B). This still needs a lower on the joint CRT product and removal of proper prime powers.

**Mutual checks.** B1 checked the two wheel cutoffs, Perron and Bonferroni budgets, minor-arc spacing, tile normalization and joint Fourier envelopes. B2 checked the primitive split, both large sieves, repeated denominators, uniform cutoff decomposition and physical tail. Internal checks only. Signed: sun_r38_b1 and sun_r38_b2.
