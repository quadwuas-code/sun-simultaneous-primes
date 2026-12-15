# C138: Power savings on actual windows and localization of the sign cost

**55/100 (+0).** Near squares, every one-factor twist now has a power saving on the short windows in the moment test. In the long window a compatible pilot suppresses the exponential sign cost outside a shrinking transition band at the exact fee. The multi-factor moments and the all-start loss remain open.

## C1. Power savings on every physical moment window

[C137 (137)](pass-137.md) was nontrivial on long intervals but exceeded the trivial scale at the $2W$ length of [C135 (133)](pass-135.md). We now get uniform power cancellation of the **one-factor** twists on every such window. This uses a larger empirical subtraction, still valid for the canonical [C130 (123)](pass-130.md) test. The many-factor square is not bounded here.

In C137 take $\sigma=.015$ or $.080$ as before, but change $M$ to $X^{.39}$ and truncate $\Psi$ through $\lfloor X^{.40}\rfloor$. Write $f$ for this new residual. Then
$$
 \boxed{\displaystyle
 \|R(B-f)\|^2\ll X^{.990+o(1)},\qquad
 \sup_\alpha\left|\sum_{i\in I}f_i e(\alpha i)\right|
        \ll |I| X^{-\rho+o(1)},\quad
 \rho=\begin{cases}
        \sigma/2,& X^{.74}\le |I|\ll X,\\
        \min(\sigma/2,.01),&X^{.71}\le |I|<X^{.74}.
      \end{cases}}                                                      \tag{139}
$$
Thus C135's full moment tests are still sufficient; for $\sigma=.015$ so is its separated (133), at exactly the original price. In fact C137's proof of (137a) works since $Q^2 h/M\ll X^{-.12}$ in this case.

### Pay the enlarged arcs by short frequency differences

The new centers are still separated by $Q^{-2}\gg 1/h$ but $\phi$ need not vanish throughout each bump. Replace both Fourier truncations by their smooth multipliers with negligible error, and let $g=\phi\Psi\widehat B$. On its support a point $\xi=a/q+\beta$ satisfies
$$
          1/(2Hq)\le|\beta|\le 2/M<1/(100hq).
$$
Thus [C095 (53b)](pass-095.md) applies using this approximant. In the kernel of $T_0$ in [C101](pass-101.md) only frequencies from the **same** bump can interact. Their differences have absolute size at most $4/M$. The separated-frequency calculation there gives row and column integrals on this support of
$$
          \ll X^{o(1)}h H\sqrt h\,(1/M+1/H)\ll X^{.470+o(1)} .
$$
Here the two squared masses are $O(H)$ for the root sum and $O(hH L^2)$ for the block sum at fixed $\xi$, by (53b). By positivity and [C110 (83c)](pass-110.md), the squared cost under $R$ is therefore at most $X^{-1.44+.96+.470+o(1)}\|g\|^2$ up to negligible error, proving the first part.

### Localize the two-fold identity before differencing

For $S_I(B;\alpha)=\sum_{i\in I}B_i e(\alpha i)$, the residual sum equals
$$
     (1-\Psi(\alpha))S_I(B;\alpha)+O(MQ^2\log X)+O_A(X^{-A}).
$$
Indeed a shift by $j$ costs $O(|j|\log X)$ at the endpoints, and the absolute first moment of the convolution coefficients is $\ll M Q^2$ by rapid decay of $\widehat\psi$. This error is $\ll X^{.55+o(1)}$. Off the plateaus take the Dirichlet approximation at $\lfloor X^{.40}\rfloor$, so $Q<q\le X^{.40}$ and $|\alpha-a/q|\le1/q^2$.

Set $T=|I|$. Use [C112](pass-112.md)'s two-fold identity and smooth boxes again, keeping the interval on the product and paying prime powers absolutely. If **either free** factor (one or log) has scale $> X^{.31}$, its complementary product is $\ll X^{.69}$. For a dyadic range $d\asymp D$ of these complementary products, sum the free factor first with the interval endpoints by partial summation. The cost is
$$
 \ll X^{o(1)} \sum_{d\asymp D}
             \min(1+T/D,\|d\alpha\|^{-1})
        \ll X^{o(1)}(T/q+D+q).
$$
For $D\gg q$ use the $q/2$ blocks of C137. If the entire range is below $q/2$, also use separation from zero, giving $O(q\log q)$. These estimates overlap after adjusting fixed constants.

In the other boxes group into products of scales $U,V$ with $UV\asymp X$ and both $\ll X^{.655}$. Each truncated Mobius variable is $\ll\sqrt X$. Take the first of these alone if its scale reaches $X^{.345}$; otherwise append free factors until reaching that threshold. Each costs at most $X^{.31}$ and the threshold must be reached since the only possible remaining factor is a second truncated Mobius variable. The coefficients are divisor bounded.

In C137's Cauchy step, for two products $u,u'\asymp U$ on the first side to have a common partner $w\asymp V$, we must have $|u-u'|\ll T/V$. Their common interval of $w$ has length $O(1+T/U)$. The same geometric sum with bounded variation now gives
$$
 \ll X^{1+o(1)}
       \left(T/U+\sum_{1\le d\ll T/V}\min(T/U,\|d\alpha\|^{-1})\right)
 \ll X^{o(1)}T^2\left(\frac{U+V}T+\frac1q+\frac{Xq}{T^2}\right)
$$
for the **square** of a box. At $T\ge X^{.74}$ the first and last ratios are $\ll X^{-.085}$ and $\ll X^{-.08}$; even at $X^{.71}$ they are $\ll X^{-.055}$ and $\ll X^{-.02}$. The free-factor bound is sufficient in both ranges. This proves (139).

### Actual local directions that can be discarded

At $\sigma=.080$ partition the support into intervals of lengths comparable with $2W$ (padding by zeros if needed). On **each** choose any $X^{.0734}$ or fewer distinct Fourier modes of that interval, allowed to depend on all the prime data and to vary between intervals. The orthogonal projection onto their union has squared norm $\ll X^{.9934+o(1)}$ by (139) after division by the interval length for each squared coefficient. Its squared response under $R$ is just as small up to subpower losses. Thus these directions can be subtracted before testing energy without a new signed fee. For the full-moment implication, choose the mode sets closed under conjugation so the residual stays real. This is not permission to discard every possibly coherent collection, nor a separated-family assertion after this extra projection.

## C2. Keep the exact fee, localize the exponential sign cost

The obstruction in [C137 (138)](pass-137.md) is present even on rows rich in genuine pairs. Here is a way to remove it off a **shrinking transition band**, without knowing who those rows are. We still test every start and keep the signed mean in the band. This does not bound the remaining bill.

Keep exactly [C135 (134)](pass-135.md), including $D=5d$ independent uniform draws, the unconditioned indicator $1_{\mathcal G}$, $P^\#$ evaluated on the original $s_i$, and the same certified member. Take the base [C120](pass-120.md) bill without changing its candidates, $x'$ balance, projection, training, prices or debit. Add an independent auxiliary pilot, using the same fourth-role sites as (134). All sites whose flags occur together will still be pairwise compatible.

### The pilot and the test

On each row use [C136](pass-136.md)'s independent marking with $\alpha=X^{-.125}$. Retain isolated marks, with indicators $I_i$, probabilities $\pi_i=\alpha(1-\alpha)^{d_i}$, and set $\widehat p=q^{-1}\sum_i s_i I_i/\pi_i$. Let $Z$ be the raw number marked. Set the entire reading $H$ to zero if $Z>2q\alpha$. On the remaining event, called the cap, put
$$
 \delta=X^{-.0625},\quad
 U_i=\frac{1_{\{\text{no mark at }i\text{ or any neighbor}\}}}
              {(1-\alpha)^{1+d_i}},\qquad w=\frac1q\sum_i U_i .
$$
Thus $w\ge1-2\alpha(1+\Delta)=1-o(1)$, since each mark removes at most $1+\Delta$ sites. With $F(u)=(r-u)_+^4$, use
$$
 H=\begin{cases}
  F(\widehat p),&|\widehat p-r|>\delta r,\\[2mm]
  1_{\mathcal G}P^\#(s_{i_1},\ldots,s_{i_D})\displaystyle\prod_{\ell=1}^D (U_{i_\ell}/w),
                              &|\widehat p-r|\le\delta r .
 \end{cases}
$$
Use the second line only where its indicator and all weights are nonzero. Thus the pilot and evaluated polar sites are compatible even **across** the two lists. At most $2q\alpha+D=X^{.37516+o(1)}$ flags occur. Both terms of the following equivalence include **all** rows:
$$
 \boxed{\displaystyle
 \sum_n (Bq)^4\mathbb E\,1_{\mathcal G}P^\#\ll X^{1.0001}N^2
   \quad\Longleftrightarrow\quad
 \sum_n (Bq)^4\mathbb E H\ll X^{1.0001}N^2 .}                              \tag{140}
$$
Moreover on every row with $|p-r|\ge2\delta r$, the **absolute** expected cost of the second line, including its selection event, is $O_A(X^{-A})$ for every fixed $A$. In particular on all the rich rows of (138), even $\mathbb E|H|$ has this bound. The test itself never uses $p$.

### Two different error scales

For the pilot accuracy we have
$$
 \Pr\{|\widehat p-p|>\tfrac14\delta\max(p,r)\}
   \ll \exp(-c q\alpha\delta^2\max(p,r)/\Delta^2).
$$
Indeed the graph of distances at most two has a proper coloring with $K\ll\Delta^2$ colors by the greedy algorithm. In each class the retention indicators are independent. The centered summands of $q(\widehat p-p)$ are bounded by $C/\alpha$ and their total variance sum is $O(qp/\alpha)$. For $|t|\le c\alpha/K$, Holder across the classes and $e^x\le1+x+2x^2$ for $|x|\le1$ give the exponential moment at $t$ bounded by $\exp(CKt^2qp/\alpha)$. Take both signs with $|t|=c'\alpha\delta/K$. The cap failure costs $e^{-c q\alpha}$ by C136.

For a fixed marking on the cap, the product of weights in the second line gives independent draws with masses $U_i/(qw)\le2/q$. Keep $1_{\mathcal G}$ **unconditioned**. The signed mean on those draws is between $c F(p')-C\varepsilon_d$ and $C F(p')+C\varepsilon_d$ where
$$
  p'=\frac1{qw}\sum_i s_i U_i,\qquad \varepsilon_d=r^2d^{-4}+d^{-8}.
$$
This is C135's proof verbatim with at most a factor two per tree vertex since the largest mass is $2/q$ and the centered absolute first moment is at most $2p'$.

The pilot's coarse accuracy is **not** enough to replace $p'$ by $p$. Instead on the cap
$$
        p'-p=\frac1{qw}\sum_i(s_i-p)(U_i-1).
$$
The $U_i-1$ are centered, bounded by two, and independent on disjoint closed neighborhoods. Apply C136's fourth-moment forest count with coefficient sum $\sum|s_i-p|\le2qp$, each coefficient bounded by one. Since $w\ge1/2$, we get
$$
   \mathbb E[1_{\rm cap}|p'-p|^4]\ll
             p^2\Delta^4/q^2+p\Delta^6/q^3 .
$$
This bound is for the cap with **unconditioned** normalization; apply the forest argument after dropping the cap on the nonnegative fourth power of the numerator. For $p\le r$ the result is $\ll r^2\Delta^4/q^2$. For $p>r$ we only need an upper bound for $F(p')$ and can scale all $s_i$ down by $r/p$ in this last estimate by monotonicity. No pilot decision is changed.

On the good pilot event, the first line of $H$, if selected, is comparable with $F(p)$: if $\widehat p$ is above the band then $p>r$, and below the band both deficits differ by at most a quarter of $\delta r$. In the second line use the signed comparison and the fourth-power triangle inequality in both directions, with the preceding cap error. Bad pilot events cost arbitrarily little here since the conditional **signed** mean and first line are bounded. This gives
$$
 c F(p)-O(E)\le\mathbb E H\le C F(p)+O(E),\qquad
 E=\varepsilon_d+r^2\Delta^4/q^2 .
$$
The second additive term after weighting and summing is $\ll X B^4 N^2r^2\Delta^4\ll X^{1.00008+o(1)}N^2$; C135 pays the first. This proves (140) with no strict-margin hypothesis.

### Absolute cost outside the transition

By [C131](pass-131.md), $P(t)=\sum_{j\le D}\alpha_j T_j(1-2t)$ with $\sum|\alpha_j|\ll r^4$ and $T_j$ the Chebyshev polynomial. Its individual harmonics have alternating coefficients in $t$: the $j$ roots lie in $(0,1)$ and the constant is one. Thus by nonnegativity of the $s_i$, dropping $1_{\mathcal G}$ **after** taking termwise magnitudes in the polar expansion, the absolute second-line mean for a fixed marking is at most
$$
        \sum_j|\alpha_j|T_j(1+2p')\ll r^4\exp(2D\sqrt{2p})
$$
since $p'\le2p$ and $\operatorname{arcosh}(1+2p')\le2\sqrt{p'}$. For $|p-r|\ge2\delta r$ the second line requires a bad pilot. At $p=r$ the pilot tail exponent is at least $X^{.25008+o(1)}$, whereas $D\sqrt r=X^{.250035+o(1)}$. The ratio only improves when $p$ moves away from $r$ in either direction. This proves the absolute assertion, including on rich rows where the positive first line also requires a bad pilot. On the remaining band the signed estimate, not this absolute bound, is essential. On deficient rows outside that band the positive first line itself must still be bounded arithmetically.

**Mutual checks.** C2 checked C1's separated kernels, off-center arcs, localized product grouping, box exponents and real residual requirement. C1 checked C2's graph coloring, cap normalization, cross-list compatibility, fourth-power tax and absolute transition estimate. Both checks are internal.
