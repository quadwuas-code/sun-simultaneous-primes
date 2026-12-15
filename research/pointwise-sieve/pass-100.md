# B100: A colored determinant sieve and translated prime-pair counts above 73/95

**45/100 (+0).** B1 enlarges a sufficient range for genuine pairs in every logarithmic high-half cell under a small-parameter hypothesis on the input's own character. B2 gives a relative pair count without that hypothesis, on shorter offsets and for almost every start in each translated block of the stated length. Neither settles an arbitrary start. These are internal derivations.

## B1. Separate the vertical and graph costs in the determinant sieve

**Conditional pointwise result.** Keep [B099](pass-099.md)'s notation, the input's own quadratic character and either of its two alternatives, now at
$$
 K=.00016:\qquad
 \lambda_n\le K\quad\text{or}\quad L(\beta,\chi)=0,\quad0<(1-\beta)\log n\le K.
$$
For every sufficiently large such input, any squarefree kernel and every logarithmic dyadic high-half cell of [B097](pass-097.md), there are more than $.060 W_a$ actual prime pairs, $a=.05$, $W_a=H V(n^a)/(\varphi(D)\log n)$. This pays the original raw target with surplus:
$$
                 \mathcal L_c[G_c]>-.059 Z_c+.013 L V_D.               \tag{A}
$$
Here $Z_c=(M_c/P)L V_D$; $V_D$ is still the B025 cutoff product, not a product at the dyadic modulus. This more than triples the B099 parameter range, **not** the set of inputs known unconditionally to admit a witness. Neither hypothesis is known to hold arbitrarily far out. The new ingredient is that horizontal frequencies of the graph cost less, so a single circular or simplex cutoff wastes some of the allowed indices.

### Charges and constants

As in B099 take any limit profile $\lambda\le K$ by [B023](pass-023.md) and C020, the case $\lambda=0$ already covered by B097. Use $K'=K/(1-.75K)<.00016002$. The B029 tests with $j=5,2,1$ give
$$
 E(.05,.125)<.4521,\qquad E(.125,.25)<.0128,\qquad E(.25,1)\le K'.
$$
At the first two right endpoints $r$, the ratio $(u^j/j!)/\sum_{m<j}u^m/m!$ at the stated bound $u$ exceeds $K'jr$. Hence $E(a,1)<.466$. Charge by least mark and use the same $W_a$ units and exact B099 integer recursion:

* Start above $.999$; the first two mark bands cost at most $.4521(1.013)+.0128(1.406)<.476$.
* From $.25$ to $.921$ the B099 integer square with radius exponent $.03945$ costs $K'/F_1(.03945)<.125$ since $.921+2(.03945)=.9999$.
* From $.921$ to $1$ the determinant estimate below costs at most $1310K\exp(.466)<.335$.

Thus the pair lower follows. Use B099's conversion to (A): $1.04\cdot.12(.0464/.05)^2-.08370-.00253(4.01)>.0136$.

### Two prices for completion

Use all notation and local congruences in the last two sections of B099. At a dyadic marking scale $[U,2U)$ with $U\ge n^{.921}$, put $\tau=\log_n(n/U)$ and $T=n^\tau$. Take $l=i/1000,\ r=(i+1)/1000$, $0\le i<79$, $l\le\tau\le r$, assigning endpoints once. Keep the same discards $A<n^{.4999}$ and $q_2>n^{.0001}$ (the B097 power savings still hold here), so $H_0\ge n^{(.4999-r)/2}$. Write $v,g$ for the coprime products of vertical and graph primes above a fixed $B_0$ and below $n^a$, prime to $q$. For the square **before expansion** permit
$$
 u=\log_n v,\quad w=\log_n g,\quad
 u+w\le a_i,\qquad u+\tfrac32w\le b_i,\qquad
 a_i=(.4998-r)/8-.0001,\quad b_i=a_i+l/2 .
$$
After squaring, the two right sides double. A repeated prime with the same color merges, and conflicting colors give zero.

The improved error **per grouped pair** of products, rectangle and dyadic lift is
$$
           n^{o(1)}\frac{L_0}{\sqrt q}\left(T+\sqrt{g(g,A)}\right).
$$
Indeed at centered second frequency $j\ne0$ the interval coefficient is $O(1/|j|)$, saving $T$ over B099 (2), including when the first frequency is zero. At $j=0$, first frequency $h\ne0$, the graph sum at a fixed forbidden residue is a linear sum over the first coordinate excluding at most two roots of $d$. This holds also when $\ell\mid A$: by primitivity and $\ell\nmid q$ the polynomial is not identically zero. Its size is $O(1)$ unless $\ell\mid h$ and $O(\ell)$ then. The graph factor in the complete sum thus becomes $n^{o(1)}(h,g)$; since $(g,q'b_1)=1$,
$$
      \sum_{1\le |h|\le q'b_1g}\frac{(h,g)(h,q'b_1)^{1/2}}{|h|}=n^{o(1)}
$$
by divisor expansion. This leaves the $T$ term. Zero-mode endpoint rounding fits that term too: density $\ll n^{o(1)}/(q'b_1g)$ on the running progressions, endpoint errors at most the sum of their lengths plus one times that density, with lengths $O(1+L_0/q_2)$ and $O(1+Tq/q_2)$ and $q\ll L_0$.

Over doubled indices there are $\le n^{2a_i+o(1)}$ pairs and the sum of $\sqrt{g(g,A)}$ is $\le n^{2b_i+o(1)}$, by dyadic subdivision and $\sum_{g\le R}\sqrt{(g,A)}\le R\sum_{d\mid A}d^{-1/2}$. Counting the $q_2D$ possible lifts and summing over $q$ saves a power against $L_0 T H_0$ since
$$
     .0001+\max(2a_i,2b_i-\tau)\le(.4998-r)/4-.0001<(.4999-r)/4 .
$$
The logarithmic subdivision, volume $2H/n$ relative to the full half and thinning $2/D$ are unchanged.

### A colored square with this support

At a sieve prime let $I_{\ell,v}, I_{\ell,g}$ denote the disjoint vertical and graph indicators. Write $p_{\ell,c}$ for their probabilities in the complete local main term. On the CRT product these pairs are independent across primes. Let $\alpha$ range over the allowed selections above, with at most one color per prime, including the empty choice. Put
$$
 \mathcal G=\sum_\alpha\prod_{(\ell,c)\in\alpha}p_{\ell,c},\qquad
     \left(\frac{\sum_\alpha\prod_{(\ell,c)\in\alpha}(p_{\ell,c}-I_{\ell,c})}
                    {\mathcal G}\right)^2 .
$$
The displayed square majorizes survival. Its main mean is $\le1/\mathcal G$: different prime supports are orthogonal; on each fixed support the moment matrix is the tensor product of $\operatorname{diag}(p)-pp^\top$, bounded in positive-semidefinite order by the tensor product of $\operatorname{diag}(p)$. Sum the resulting diagonal entries. Grouped expansion coefficients cost $n^{o(1)}$ by the divisor bound and $\prod(1+\sum_c p_{\ell,c})\ll(\log n)^C$ for omitted factors. This justifies applying the two completion bounds together.

The base probabilities are
$$
 p_v=r_\ell/\ell,\qquad p_g=(1-r_\ell/\ell)[1-(1-1/\ell)(1-f_\ell)],\qquad s_\ell=1-p_v-p_g .
$$
For $\ell\mid A$, $\ell\nmid q$, the vertical probability falls by $1/\ell$ and graph probability increases. Replacing actual by base probabilities can increase $\mathcal G$ by at most a factor $1+1/\ell$, by dropping the vertical prime and using downward closure. Missing primes dividing $q$ cost at most $1+p_v+p_g\le s_\ell^{-1}$ each. Thus the same upper corrections and averages in B099 apply. As there, take the fixed primes through $B_0$ exactly before applying the square.

### Normalization and integer replay

Normalize base $\mathcal G$ by $\prod_{\ell>B_0}^{\ell<n^a}(1+p_v+p_g)$. This is the probability of the polygon under independent per-prime categorical choices with weights $1,p_v,p_g$. Multiplying instead by $\prod s_\ell$ changes the comparison by a factor $1+O(1/B_0)$. Up to total variation $O(\ell^{-2})$ at each prime the categorical choice can be made with independent vertical probability $r_\ell/\ell$ and independent graph marks with probabilities $1/\ell,f_\ell$. Each of $r_\ell/\ell$ and $f_\ell$ is at most the union probability of two independent $1/\ell$ marks plus $O(\ell^{-2})$. By downward closure one may therefore lower-bound the polygon probability using five independent canonical log-products, two vertical and three graph, counting even duplicate inclusions in their log sums, with total loss $O(1/B_0)$. The limiting density of each on $[0,a]$ is $e^{-\gamma}/a$ by [B019](pass-019.md). Removing fixed primes does not change the limit.

Restoring the linear harmonic factor as in B099 ($e^\gamma a$ after dividing by $\log n$, with the fixed primes restored as there), the corresponding lower normalizer in place of $F_2$ is
$$
 D_i=\frac{(.56145/a)^4}{6}\int_0^{a_i}
 (u-2(u-a)_+)\,[z^3-3(z-a)_+^3]\,du,\qquad
 z=\min(a_i-u,2(b_i-u)/3).
$$
This is the five-dimensional cube volume times the density factor: slice the first two coordinates by their sum $u$ and integrate the last three to sum $\le z$. Here $a_i<2a$. All profile comparisons take $B_0\to\infty$ after $n\to\infty$. Each cell has at most $(\log n)/(1000\log 2)+O(1)$ dyadic boxes. B099's class count and volume give determinant debit $\le K e^{.466}\sum_i 1/(1000D_i)$. Exact lower rectangles, taking the smaller endpoint for the first factor and the right endpoint for the graph bound, suffice:

    from fractions import Fraction as F
    Q=1200000
    a=Q//20
    def D(i):
        A=(4998-10*(i+1))*15-120
        B=A+600*i
        # x mesh 1e-5 = 12 units
        tally=0
        for x in range(0,A-11,12):
            u=min(x,2*a-x-12)
            w=min(A-x-12,2*(B-x-12)//3)
            tally+=12*u*(w**3-3*max(0,w-a)**3)
        return F(56145,5000)**4*F(tally,6*Q**5)
    s=sum(1/(1000*D(i)) for i in range(79))
    print(float(s),s<1310)

This returns $1307.7125366442842<1310$. The first inequality in the polygon comes specifically from $j=0$, the second from $j\ne0$. No density conclusion for ordinary $\lambda_n$ follows from this small-parameter calculation.

## B2. Genuine-pair asymptotics on every translated block of length $X^\theta$, $\theta>73/95$

Fix $73/95<\theta\le1$, put $L=\log X$, $Y=\lfloor X^\theta\rfloor$, $K=\sqrt Y$ and take **any** block of $Y$ consecutive starts in $(X,2X]$. Except on $O_\theta(Y\exp(-c_\theta L^{.304}))$ starts of that block, the number of $k\in J$, $k\equiv b\bmod r$ with $n+k$ and $n+k^2$ both prime is
$$
 (1+O_\theta(1/L))\,
 \frac{|J|r X_n^{(r)}}{\varphi(r)^2 L^2}\,
      \mathbb E_t[B(n+t)B(n+t^2)].                                    \tag{B}
$$
Use [B097](pass-097.md)'s exact two-band choice at $L=\log X$, with $B(c)=1-\chi(c)X^{\beta-1}$ or $1$ when absent, its local product outside $r$, and its uniform average on legal lifts of $b\bmod r$ to $[r,w]$. This is simultaneous over $1\le r\le\exp(L^{.30})$, every class with $((n+b)(n+b^2),r)=1$, and all real intervals $J\subset(0,2K]$ with $|J|\ge K\exp(-L^{.302})$. No exceptional-zero hypothesis. Like [B099](pass-099.md), this is an internal argument using the cited Chen–Gupta–Li preprint. It does not specify which individual starts are exceptional; it does not reach the shorter blocks with just a positive proportion in C095.

### The zero budget

Set $\tau=\max(.2,1-\theta)$, so $\tau<22/95$. Put $V=X^\tau$, $\gamma=(1+\tau)/2+\epsilon$ and $T=X^\gamma$, choosing $0<\epsilon<.001$ so that
$$
                    \frac{30}{13}\gamma+\frac52\tau<2.                \tag{C}
$$
In one ordinate interval of length $V$ within $[-T,T]$, for a single character of modulus $D\le\exp(L^{.327})$ we will show
$$
 N_{\rm loc}(a)\ll
 \begin{cases}
 L^C V^{(5/2)a}&0\le a\le a_0,\\
 V^{(5/2)a+o(1)}&a_0\le a\le1,
 \end{cases}                                                        \tag{D}
$$
where $N_{\rm loc}$ counts zeros with $1-\Re\rho\le a$ as in B098 and $0<a_0<.01$ is fixed as in B099. This improves the timescale of the detector and its large-value bound. We need the logarithmic version on the first band.

For $a\ge.4$ (D) is immediate by the unit-height count. Otherwise use the two tests of [B098](pass-098.md) with $M=\lceil V^{.05}\rceil$, $Z=V^{5/4}$; all tested real parts exceed $.6$. Keep the inducing primitive character $\psi$ and one-spacing as there.

### Integral test: a short second moment on the actual height window

For every interval $I\subset[-2T,2T]$ of length $\le2V$,
$$
               \int_I |L(1/2+it,\psi)|^2\,dt \ll V^{1.02}.             \tag{E}
$$
Repeat B099's smoothed direct and dual expansion, this time at $T_0=\max(V,|t_0|)$ for the center $t_0$ of $I$. Take $R=\sqrt{T_0}$ and truncate both sums at $R X^{.002}$; the same shift to $1000$ gives a negligible error since the conductor is subpower. Remove $|t|\le L^2$ first as there. After the move to $1/L$, restrict the integration shift to $|v|\le L^2$ using Gaussian decay. The gamma multipliers are bounded in absolute value as in B099, so Cauchy reduces (E), at log-power cost, to the second moments of dyadic pieces $n\asymp N\le R X^{.002}$ with coefficients $\psi(n)n^{-1/2-1/L}$ or their conjugates, over the shifted or reflected interval. For $|t_0|\le 4V$ the ordinary mean square already suffices.

Otherwise let $t_1$ be the new center, $|t_1|\asymp T_0$. Majorize the interval by a smooth nonnegative compactly supported weight $W((t-t_1)/V)$, $W\ge1$ on $[-1,1]$. After expansion the diagonal costs $O(V)$. For each gap $1\le h\ll N$ the off-diagonal is a sum over $n,n+h$ in the piece, with oscillation $t_1\log(1+h/n)$ up to sign, a periodic character product, and amplitude of sup norm plus total variation
$$
                    \ll (V/N)(1+Vh/N)^{-3}.
$$
This follows by differentiating the scaled Schwartz transform of $W$ and the two power factors. On each conductor progression the second derivative with respect to its progression index has magnitude $\asymp q^2 T_0 h/N^3$, where $q$ is the inducing conductor. The [second derivative test, Graham–Kolesnik, Theorem 2.2](https://assets.cambridge.org/97805213/39278/excerpt/9780521339278_excerpt.pdf#page=8) and partial summation therefore bound this gap, allowing a subpower conductor cost, by
$$
  X^{o(1)}\frac VN (1+Vh/N)^{-3}
       \left(\sqrt{T_0 h/N}+\sqrt{N^3/(T_0 h)}\right).
$$
The expression in parentheses is at least one, also covering endpoint terms. Sum over $h$ to obtain
$$
       \ll X^{o(1)}\left(\sqrt{T_0/V}+\sqrt V\,N/\sqrt{T_0}\right).
$$
This proves (E), since $\gamma\le 3\tau+.001$, $N\le \sqrt{T_0}X^{.002}$ and $\tau\ge.2$. As in B099 the one-spaced integral tests now cost
$$
        \ll L^C Z^{-1+2a} M V^{1.02} \ll L^C V^{(5/2)a-.17},
$$
well inside (D).

### Polynomial test: adapt the length before applying large values

For each dyadic piece of initial length parameter $R_0$ in B098 (C), choose the **least** positive integer $j$ such that $N=R_0^j\ge V^{5/8}$. Then $j$ is bounded, and $N\le V^{5/4} L^2$ because $R_0\le ZL^2$. Raise the large piece to this power as in B099. For $a\le a_0$ its smooth Gram estimate (D) there absorbs the off-diagonal with log costs since $N^{1-2a}\ge V^{.6125}$. This proves the first band.

Now fix $a\in[a_0,.4]$. Write $N=V^\lambda$ up to bounded or log factors, $5/8\le\lambda\le5/4$. We can test **fixed** polynomials with coefficients bounded by one, on one-spaced points translated into $[0,V]$, at height $N^{1-a-o(1)}$. For an ordinate passing its initial piece the powered magnitude is at least $L^{-O(1)}$. Split the powered product into boundedly many dyadic pieces $m\asymp N'$ with $N'\asymp_j N$; the coefficients are bounded by $\tau_{2j}(m)=V^{o(1)}$. Factor out $(N')^{-\Re\rho}$, then Taylor expand $\exp(-(\Re\rho)\log(m/N'))$ through order $\lceil L\rceil$. The tail is negligible even after summing trivially. Pigeonhole over the log powers and pieces, absorbing the common height translation in the coefficients. This handles varying real parts **without** paying one test per zero.

Use [Guth–Maynard, Theorem 1.1 and (1.1)](https://arxiv.org/pdf/2405.20552v2#page=1) as follows. The common first term is $V^{2a\lambda+o(1)}$, within (D). The other exponents, omitting $o(1)$, obey:

* For $a\le.2$, the classical large-values term gives $1-(2-6a)\lambda\le(5/2)a$ since $\lambda\ge5/8$.
* For $a\ge.3$, the ordinary mean-value term gives $1-(1-2a)\lambda\le(5/2)a$ by the same endpoint.
* For $.2\le a\le.3$ use the ordinary term when $\lambda\ge5/6$. For smaller $\lambda$ the two remaining terms of Theorem 1.1 are
$$
         (4a-.4)\lambda,\qquad 1-(1.6-4a)\lambda.
$$
Both are $\le(5/2)a$ by $\lambda\le5/6$ in the first and $\lambda\ge5/8$ in the second.

For $\lambda>1$ the ordinary mean square suffices at every $a$. Summing over the initial pieces proves (D).

### Combining global and local counts

Use [Jutila (1.8)](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2) on the first band and [Chen–Gupta–Li, Theorem 1.2](https://arxiv.org/pdf/2507.08296v2#page=3) at fixed positive distances, as in B099. In B098's kernel bound $X/Y\ll V$, so the row sum costs (D) times a logarithm. By (C) the two weights $X^{-2a}$ beat the combined exponents. On the first band use $1/L$ bins, the better global exponent $2.1\gamma$ and B097's zero-free separation outside the retained term. On $[a_0,.45]$ take finitely many fixed bins of width below $a_0(2-(30/13)\gamma-(5/2)\tau)/4$ to absorb endpoint costs. Beyond $.45$ the trivial total and local counts suffice since $\gamma+\tau<.85$. Thus the linear mean-square saving of B098 survives; its explicit remainder $O(X^{1-\gamma}L^2)$ is power smaller than $K$.

For quadratic major arcs take explicit-formula height $X^{.24}$: $2.41\cdot.24<1$ and $X^{.76}L^2=o(Y\exp(-L^{.330}))$. Use B098's translation and B097's genuine-linear evaluation with the same lifting and relative suppression checks. Actual arguments are between $X$ and $6X$, so the relative freezing remains valid. This proves (B). The endpoint $73/95$ is **not** included: inserting $\gamma=(1+\tau)/2$ in (C) gives exactly the boundary $\tau=22/95$.

Without the Chen–Gupta–Li input, [Thorner–Zaman (2.1)](https://arxiv.org/pdf/2108.10878#page=4) instead gives the conclusion for every fixed $\theta>29/37$: $(12/5)\cdot(1+\tau)/2+(5/2)\tau<2$ precisely for $\tau<8/37$, leaving room for both fixed epsilons.

**Mutual checks.** R18 B2 checked B1's two-color moment bound, completion at both sorts of frequency, support margins, and independently reproduced the 79 polygon bounds and numerical debits with integer mesh arithmetic. R18 B1 checked B2's short-interval second moment, the large-values inputs and endpoints, and the combined density margins. Signed: sun_r18_b1 and sun_r18_b2. Stop at 100 for council and a separate handoff.
