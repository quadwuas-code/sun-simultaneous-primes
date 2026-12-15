# A148: Single-plane nonunit errors and local progression estimates

## A1. Pay the sharp box and nonunits on the product plane

Use the actual square box of [A066](pass-066.md) retained in [A125](pass-125.md), $z=k+ir=ab$, $P(z)=k+r^2$, and both actual vertex sets of [A140](pass-140.md), with norm floors $Y^\tau$, $\tau=.0005$. Take **any subset** $\mathcal Q$ of $1\le q\le Y^{.24}$, with the [A143](pass-143.md) input $f$ supported in $I$, $\sum|f|^2\le Y$ and arc radius $Y^{-.988}$. Define
$$
 F(z)=\sum_{q\in\mathcal Q}g_{q,T}(P(z)),\qquad
 F^\times(z)=\sum_{q\in\mathcal Q}1_{(q,N(z))=1}g_{q,T}(P(z)),
 \qquad T=P(z)/Y .
$$
Thus $F$ is the actual projection evaluated at $P(z)$, with no congruence restriction on $z$. Write $\|G\|_*^2=Y^{-1}\sum_{a,b:\ ab\ \text{in box}}|G(ab)|^2$. Let $\partial_\delta$ denote the part within $O(\delta)$ of the box boundary **in scaled product coordinates**, with $\delta=Y^{-.0125}$. We get
$$
 \boxed{\displaystyle
  \|F\|_*^2\ll_\epsilon Y^\epsilon,\quad
  \|F-F^\times\|_*^2+\|1_{\partial_\delta}F\|_*^2
       \ll_\epsilon Y^{-.0005+\epsilon}.}                              \tag{1}
$$
This handles the added dyads and more. A complete **fourth** moment is not being asserted at these moduli.

### One plane, two periods

Any nonzero $z$ in this region has $Y^{o(1)}$ Gaussian factorizations $ab$ by unique factorization and the divisor bound applied to $N(z)\ll Y$. In a positive square mean we may thus pass to the single $z$ plane for this cost. For squarefree $d$ write
$$
 F_d(z)=\sum_{q\in\mathcal Q:\ d\mid q}g_{q,T}(P(z)),\qquad
 A_d(t)^2=\sum_{q\in\mathcal Q:\ d\mid q}\|g_{q,t}\|_2^2
$$
with normalized residue norms. Use coordinates $z/\sqrt Y=x+iy$, $T=y^2+x/\sqrt Y$. For a nonnegative smooth bounded cutoff $W(x,y)$ on a fixed compact rectangle with $y$ bounded away from zero, derivatives of order $j$ costing $O_j(\delta^{-j})$, we have
$$
 \frac1Y\sum_z W(x,y)1_{d\mid N(z)}|F_d(z)|^2
 \le\frac{4^{\omega(d)}}d\int W(x,y)A_d(T)^2\,dx\,dy+O(Y^{-10}).        \tag{1a}
$$
For each pair $q,q'$ in the expansion, partition the **single plane** by residues modulo $[q,q']$. The scaled mesh is at most $Y^{.48-.5}=Y^{-.02}$. The frozen-residue amplitude has derivatives of order $j$ bounded by $O_j(Y^{O(1)}\delta^{-j})$ with power prefactor independent of $j$ since the $t$ frequencies are bounded by $Y^{.012}$. Poisson on each residue lattice therefore gives arbitrary power accuracy in the normalized mean, by integrating in the larger dual coordinate to order $j>2$, with ratio $Y^{-.02}/\delta=Y^{-.0075}$. All pair and residue counts are polynomial. This does **not** presume that these periods fit either individual vertex.

Recombine the complete averages at fixed $T$ on any common period of the moduli in $F_d$. Conditional on $P(z)=u$ the imaginary coordinate is uniform; for $p\mid d$ its norm condition is $(u-r^2)^2+r^2=0\bmod p$, a monic quartic. Thus the extra restriction costs at most $4^{\omega(d)}/d$ by CRT. Without it $P$ is uniform and all primitive additive frequencies are disjoint across moduli, proving (1a).

### Keep the true floors before expanding the nonunit error

We have $\int_\mathbb R A_1(t)^2\,dt\le1$ and $\sup_t A_1(t)^2\ll Y^{.012}$ by A143 and disjoint arcs. For $d=1$ in (1a) a full upper cutoff costs $O(1)$ in the integral since $\partial_y T=2y$ is bounded below in magnitude. For the boundary use smooth uppers on enlarged strips of total area $O(\delta)$: the edges are lines or $T=\mathrm{const}$ with the same derivative bound. This costs $O(\delta Y^{.012})$.

Finally on the true vertices,
$$
 F^\times-F=\sum_{\substack{1<d\mid N(z)\\P^-(d)\ge Y^\tau}}\mu(d)F_d .
$$
Only boundedly many terms occur per site, since $N(z)\ll Y$ and $\tau$ is fixed. Apply Cauchy here **before** enlarging to the product plane. Use (1a) on each square and interchange $q,d$ on the main terms. At each $q$ the sum of $4^{\omega(d)}/d$ over its nontrivial squarefree divisors with that floor is $O_\tau(Y^{-\tau})$. There are at most $Y^{.24}$ errors to sum. This proves (1), retaining overlap of the nonunit events. The remaining task is to recombine [A147 (1b)](pass-147.md) for the varying real $T$ over the interior.

## A2. A localized linear-prime estimate beyond the old square-length constraint

**Cross-reference to A147.** The two long differences, stationary slot, eight-index concatenation and reversed gcd conditioning already occur in [C122 (108)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c9aacee47a4424f7d1157f97e130568bf595f405/research/factor-geometry/pass-122.md) at the fixed $.52501$ window. [A147](pass-147.md) generalizes that argument to independent $H,K,N$, including $K^2<N$, and a stretched error retaining the exceptional model. It is not a claim that the differencing order is new.

Write $L=\log X$, $\mathcal N\subset(X,2X]$ an interval of $N$ integers, $h\le X$ a positive integer, $b\in[0,2X]$ integral. We establish the two inputs below under either condition:
$$
 \begin{array}{lll}
 \text{global:}&N\ge X/2,&h\ge X^{5/16};\\
 \text{local:}&N\ge X^{73/113+\epsilon},&
 h\ge X^{292/565-\epsilon/10},\qquad 0<\epsilon<.01\ \text{fixed}.
 \end{array}                                                        \tag{2}
$$
In particular the local range includes $N\ge X^{.65627}$ and $h=X^{.52501-o(1)}$. The two local baseline exponents satisfy
$$
 \frac54\frac{292}{565}=\frac{73}{113},\qquad
 \frac{30}{13}\left(1-\frac{292}{565}\right)
    +\frac52\left(1-\frac{73}{113}\right)=2 .
$$
The positive margin is essential. These are **linear** and **start-only** estimates, not yet the genuine pair count on these intervals.

### All short linear progressions of the needed level

At $D=\exp(L^{.2})$ keep [A016 (A)](pass-016.md)'s possible primitive Page character $\chi$ of conductor $q\le D$, zero $\beta$, omitting its term when absent. Write
$$
 E_d(y)=\max_{(a,d)=1}
 \left|\sum_{\substack{y<p\le y+h\\p\equiv a\bmod d}}\log p
      -\frac{h-1_{q\mid d}\chi(a)\int_y^{y+h}t^{\beta-1}dt}{\varphi(d)}\right|.
$$
Then uniformly in these choices,
$$
 \boxed{\displaystyle
 \frac1{Nh}\sum_{n\in\mathcal N}\sum_{d\le D}2^{\omega(d)}E_d(n+b)
     \ll_\epsilon \exp(-c_\epsilon L^{1/4}).}                         \tag{3}
$$

Use the localized square [A017 (4)](pass-017.md), **without imposing** $N=h^2$, as in [A019](pass-019.md). Here are the parameter and endpoint checks for this new region. Let $t$ be one minus the lower exponent for $h$ in (2), $T=X^{t+\kappa}$ with small fixed $\kappa>0$. Difference the von Mangoldt formulas [before Thorner–Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) at $y,y+h$ with this common height. This costs $O(X^{-\kappa}L^2)$ after normalization, using $y\asymp X$ and $h\ge X^{1-t}$. The constant terms cancel and zeros are read as integrals, including any near-zero reflection. Here $h$ can **exceed** $\sqrt X$, so proper powers cost $O((1+h/\sqrt X)L^2/h)$ after normalization by spacing at each exponent. Real unit cells give the same integer interval, and the Page integral moves by at most one. These costs beat every fixed stretched logarithmic saving of exponent below one.

For each primitive character, including zeta, the near-one strip $1-\Re\rho<.00004$ after the Page removal is covered pointwise by A016's detector and zero-free estimate: height $\le X$, pointwise normalized weights $\ll X^{\Re\rho-1}$, count $\ll L^{O(1)}X^{.94a}$ up to distance $a$, and remaining distances $\gg L^{-3/4}$. Thus this part already costs $O(\exp(-cL^{1/4}))$ per character. For the rest take real-part bins $a\le1-\Re\rho\le a+\Delta$ up to $.49$. By A017's integration kernel the normalized local mean square per bin is
$$
                \ll L X^{-2a} N_g R,
$$
where $N_g$ counts those zeros to height $T$ and $R$ is the largest count in a window of ordinate length $X/N$. Indeed after Cauchy in the shift from $0$ to $h$, integration over the interval of length $N$ costs $\ll\min(1,X/(N|\gamma-\gamma'|))$ per pair apart from the powers of $X$, uniformly for all left endpoint shifts here.

By [Chen–Gupta–Li v2, Theorem 1.2](https://arxiv.org/pdf/2507.08296v2#page=3), since each modulus is $<T$ and hence $T$-smooth,
$$
 N_g\le X^{(30/13)t(a+\Delta)+O(\kappa)+o(1)} .
$$
Only fixed bin edges are needed. Globally $R\ll L$ by the unit-height count and $(30/13)(11/16)<2$. Locally pad the ordinate window to $U=X^\lambda$, $\lambda=1-73/113-\epsilon$. The proof of [A018 (I)](pass-018.md) gives
$$
                   R\le X^{(5/2)\lambda(a+\Delta)+O(\kappa)+o(1)} .
$$
Specifically, use the detector length $Z=U$, mollifier $X^\kappa$. Since $\lambda>t/2$, the ordinary critical-line mean value in A017 **before** using its $\lambda<t/2$ gives $O((U+T^{1/2}X^\kappa)L^{O(1)})$ on the padded window. This covers the shifted-integral alternative at cost $X^{2\lambda(a+\Delta)+O(\kappa)+o(1)}$. The original dyadic tails have lengths $\le UL^2$; A018's Fourier perturbation, translation to ordinate length $O(U)$, and raising to a power with length exponent in $[5/8,5/4]$ in units of $U$ are unchanged. [Guth–Maynard v2, Theorem 1.1 and (1.1)](https://arxiv.org/pdf/2405.20552v2#page=1) apply to those common bounded coefficients after divisor normalization. This argument depends on $\kappa<\lambda/2$ and the padded window, **not** a relation $\lambda=2t-1$.

Thus the local exponent multiplier is $2-(5/2-3/13)\epsilon<2$. Choose $\kappa,\Delta$ sufficiently small after $\epsilon$ to absorb all losses since $a\ge .00004$. From distance $.49$ on, trivial counts have multiplier in the unweighted product $t+\lambda<.98$ locally and $t<.98$ globally. Hence all these other bins have power-saving mean square. Character expansion and the modulus and divisor costs total at most $\exp(O(L^{.2}))$ against per-character absolute means, proving (3).

### The infinite singular series on the same localized starts

Put $z=\exp(L^{.08})$. Under either size condition on $N$, off $O(N\exp(-L^{.08}/3))$ rows,
$$
       \mathfrak S(n)=\mathfrak S_z(n)(1+O(\exp(-L^{.08}/8))).         \tag{4}
$$
Repeat [A140 (3)](pass-140.md)'s character-series tail with truncation $M=X^{.57}$ rather than $X^{.75}$. The complete series tail costs $O(\sqrt X L/M)$ and the $z$-smooth tail costs $\ll(\log z)^{O(1)}M^{-1/\log z}$. Over the translated interval of $N$ starts the nonsmooth polynomial has second moment $\ll N/z+ML$: the square-product pairs cost $N/z$, and Pólya–Vinogradov for each nonsquare product uses a translated interval with the same cost. Since $.57<73/113$, Markov at $\exp(-L^{.08}/5)$ suffices. Divide by the short Euler product $\gg1/\log z$ and include the $O(L/z)$ remaining local corrections as in [A146](pass-146.md). This proves (4) independently of $h,b$. It does not remove the possible two correlated real signs on the actual prime inputs.

**Mutual checks.** A2 checked the divisor lift, conditional quartic CRT, single-plane lcm mesh and taper exponents, boundary strip and true-floor Cauchy. A1 checked the C122 prior, A016 near-one range, smooth-modulus global count, local ordinate padding, critical-line and strict exponent margins, prime powers and localized Euler tail. Signed: sun_r28_a1 and sun_r28_a2.

**Milestone 50/100 (+0).** A1 pays the sharp boundary and unit discrepancy in square mean, not the full varying-input trace. A2 has localized linear-prime and product inputs, not yet the simultaneous count with its possible joint sign. Neither is pointwise.
