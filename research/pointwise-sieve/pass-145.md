# B145: A matched six-factor countermodel and a local Gaussian on actual short hits

**R27. Team B 45/100 (+0).** The model obstructs specified universal proof methods, not the conjecture. The short result is an internal deduction with preprint input: total variation for the truncated high vector against the true low list, not every start or full reflected parity.

## B1. Match the full low-list law and every unrestricted marked cap in one model

[B144](pass-144.md)'s uniform hidden simplex was not designed to pass any high-prime test. In fact as its available excess tends to zero it can create a log spike at $.5$. Here is a bounded replacement combining two kinds of information.

Use B144's exact normalized harmonic parent and its complete visible list (all exponents $\le .5$). There is a second parent with that **same joint visible law** whose six-factor slice obeys **all** [B143](pass-143.md) marked upper constraints with residual cutoff $v=a=.06$, including mixed low and high marks. Yet the new weighted far limit is $>.0724$, against the baseline $<.052$. Thus even these two inputs together cannot decide the $.072$ test. This is a model theorem, not an estimate or prediction for an actual integer. We do **not** assert B143's larger residual cutoffs on this same construction.

### Choice of hidden law

We will use $.105<C<.11$ for B144's normalization: for $3\le s\le4$ its $W(s)\ge(1+\log 2+(s-3)/2)/s\ge .5475$, and this lower propagates to all $s>4$. Write $F_i(u)=F_i^{.5}(.06,u)$. The [B143](pass-143.md) integer upper recurrence with $d=60$ and final inner index 499 gives
$$
 \sup_{0\le u\le2}F_i(u)\le M_i,\qquad
 (M_1,\ldots,M_6)=(1/.06,4.72,2.94,1.38,.53,.17).
$$
For example the integer maxima for $i=2,\ldots,6$ are $4719152676,2930740647,1374454482,520544901,169369610$.

Keep the visible list, of size $j$, unchanged. If there are invisible entries let $U$ be their sum. Usually replace them by a single entry; for $j=5$ and $U>1$ split into two uniformly on the allowed segment instead. For $j=3,4$ apply the following exception with probability $.87$ when all these conditions hold:

* every visible entry is below $.499$, and at most one is below $.075$;
* $m=6-j$, $S=U-m/2>0$ and $7-j-U/.499>0$.

In this exception take $m$ hidden entries of the form $.5+S Z_i$ with $\sum Z_i=1$. For $m=2$ take one $Z_i$ uniform on $[.4,.6]$ and the other its complement. For $m=3$ use a random permutation of $(r,r+.5,1-2r)$ with $r$ uniform on $[0,.5]$, mapping each coordinate by $z\mapsto 1/6+z/3$. Their sum remains 1 and the individual marginals are uniform on $[1/6,1/2]$. No two hidden entries can sum to 1, and each of these single marginals is continuous. A central equality involving all hidden entries is also a visible subset equality. In the singleton case use the absolutely continuous visible data. Thus the limiting far test retains the weight.

The unchanged five-visible contribution in B144 and the two modified contributions give the lower
$$
                  .87(.04062+.03154)+.00966=.0724392 .
$$
Indeed on the counted five-visible region $U<.998$ so only a single hidden entry was possible. No contribution from any other list is needed.

### All marks below or at the half level

Density bounds below are relative to the product of $dx/x$ on marked coordinates, with the usual unordered factorial as in B143. For $r$ visible marks of sum $t<1$, the unrestricted baseline projection has density $C T(2-t)\le .11(.57/.06)=1.045$ by B144. This already suffices if $t>.5$. The baseline six-slice by itself also satisfies the lower-range cap 1: at $u=2-t>1$ its cofactor density with $m'=6-r\ge1$ entries is at most $C\log^{m'-1}(2/.06)/(u(m'-1)!)<1$, by canceling one denominator as in B144.

For the new six-slice at $t\le .5$, the $.87$ exceptional decision contributes at most $.87$ times the full baseline upper, allowing all visible lists there. On the other $.13$ only five visible entries with one hidden $\le1$, or six visible entries, can produce six factors. For $r\le3$ their combined projection costs at most
$$
 C\left(\int_{.5}^1 F_{5-r}(2-t-x)\,\frac{dx}x+F_{6-r}(2-t)\right)
 \le .11(.694\cdot4.72+2.94).
$$
For $r\ge4$ these cases cannot occur except on null boundaries: the remaining sum is $\ge1.5$ with at most one hidden entry and at most two remaining entries. Consequently the upper is $\le .87(1.045)+.13(.11)(.694\cdot4.72+2.94)<.999$.

### One mark above the half level, with arbitrary other marks

There cannot be two such marks below the total budget 1. Write the hidden mark as $x=.5+p$ and the visible marked sum as $t$ over $r$ entries. Put $d=.5-t$, so $0<p<d$. The remaining desired cap is $2/(d-p)$. The five-visible stratum contributes at most $.11 F_{5-r}(2-x-t)$, since at $x<1$ the hidden singleton is forced. This vanishes when $r\ge3$ since $2-x-t>1$ and at most two visible factors remain.

For $j=3,4$ the baseline hidden density at $U=m/2+S\ge1$ is at most $1.14$ by B144's $W$ bound scaled to floor $.5$. Thus $.87 C$ times that density is $<.11$. Use $[A,B]$ for the applicable marginal interval of $Z_i$. The contribution with $j>r$ is at most
$$
 \frac{.11mx}{B-A}\int_{p/B}^{p/A}
        F_{j-r}\left((j-2)/2-t-S\right)\,\frac{dS}{S} ,
$$
with zero outside the visible support. This follows by integrating the remaining visible sum, the $m$ choices of the hidden mark and its conditional density $1/((B-A)S)$. For $j=r$ read the $F_0$ factor as unit mass at zero. If $j<r$ the contribution is zero. The integral upper using just $M_{j-r}$ therefore costs $\le1.09xM_{3-r}$ when $j=3>r$, and $\le.45xM_{4-r}$ when $j=4>r$.

Here are the checks, multiplying each total by $(d-p)/2$. Use $x(d-p)\le d/2$.

* For $r=0,1$ the bounds are $\le d(1.09M_{3-r}+.45M_{4-r})/4+.11d M_{5-r}/2$. With $d\le.5,.44$ respectively they are below $.493,.745$.
* For $r=2$ we have $d\le .38$ since each marked factor is at least $.06$ in exponent. In the three-visible integral use $F_1(d-S)\le 1_{S\le d-.06}/(d-S)$. For $d>.06$ the integral is at most $d^{-1}\log(1+2d/.06)$: by direct integration it is maximal when $p/A=d-.06$; if $d\le.06$ the integral is zero. Therefore the total is below
$$
       .99\log(1+2(.38)/.06)/4+.38(.45 M_2/4+.11 M_3/2)<.912 .
$$
* For $r=3$ the three-visible atom has $S=d$, hence the total is $\le .99/4+.32(.45 M_1)/4<.848$. For $r\ge4$ no contribution is possible, since the exceptional four-visible decision needs $t>.503$ when all four are marked.

These are density bounds, hence simultaneous for all nonnegative marked tests in the stated class. The result pinpoints a missing distinction: knowing the visible list even exactly, together with unrestricted upper prices for complementary divisors, need not control how the remaining mass splits **conditional on the same low list**. A variable cutoff on unmarked entries is a separate test, not obtained by multiplying independent probabilities.

## B2. Total-variation factorization and a local Gaussian law on the actual hits

This is an internal deduction, in particular using the multiplier preprint in [B127](pass-127.md). Keep [B125 (B)](pass-125.md)'s **full** scope: each fixed $.0435<\eta\le .053$, $H=\lfloor X^\eta\rfloor$, $L=\log X$, all intervals $I\subset(0,H]$ of length at least $H\exp(-L^{.110})$ and all legal $j\bmod r$ with $r\le\exp(L^{.110})$, simultaneously outside $O_\eta(X\exp(-c_\eta L^u))$ starts in the shell. Keep both bands, their real factors and $w=1$ when inactive. Use the uniform probability $\mathbb P_N$ on the **actual** $N=N_{I,r,j}(n)$ offsets making $n+k,n+k^2$ prime. Let
$$
 T=\exp(L^{.119}),\quad y=\exp(\exp(2\sqrt{\log L})),\quad
 \mathcal P=\{p\le T:\ p\ {\rm prime},\ p\nmid 2rwn(n+1)\},
 \quad \theta_p=\frac1{p-\nu_p(n)} .
$$
Write $I_p=1_{p\mid n-k}$, $I_d=\prod_{p\mid d}I_p$ for squarefree products from $\mathcal P$, $S=\sum I_p$ and $\mu=\sum\theta_p$. Subscripts $-,+$ split these objects at $p\le y,\ p>y$, respectively. Let $\mathbb Q$ use the **actual joint law of the entire low vector**, independently of a product of Bernoulli variables with parameters $\theta_p$ on the high vector. For every fixed $A_*>0$,
$$
 \boxed{\displaystyle
 d_{\rm TV}\big(\mathcal L_N((I_p)_{p\in\mathcal P}),\mathbb Q\big)
                   \ll_{A_*} L^{-A_*}.}                               \tag{B}
$$
In particular with $\phi(x)=e^{-x^2/2}/\sqrt{2\pi}$,
$$
 \boxed{\displaystyle
 \sup_{s\in\mathbb Z}\left|
 \sqrt\mu\,\frac{\#\{\text{actual hits with } S=s\}}{N}
     -\phi((s-\mu)/\sqrt\mu)\right|=o(1),\qquad
 |\mathbb E_N(-1)^S|\le L^{-.238+o(1)} .}                              \tag{B1}
$$
Thus the original B125 statistic has the standard Gaussian limit without the two bracket constants or the scope reductions in [B130](pass-130.md). This does **not** assert independence within the low vector, or a parity statement about the complete factorization of $n-k$.

### 1. Pin growing products, retaining the suppression factors

Fix a sufficiently large constant $C_*$ and $J=\lceil C_*\log L\rceil$. Uniformly for $\omega(d)\le J$, we claim that for some fixed $C_0$ independent of $C_*$ and for every fixed $B_*>0$,
$$
 \begin{aligned}
 \mathbb E_N I_d &\ll L^{C_0}/d+W^{-1},\\
 \sum_{\substack{p\in\mathcal P_+\\p\nmid d}}
    |\mathbb E_N I_d(I_p-\theta_p)|
                  &\ll_{B_*} L^{-B_*}/d+W^{-1},\qquad W=\exp(L^u).
 \end{aligned}                                                        \tag{B2}
$$
The growth of the order is harmless **before** the proof, not by treating fixed-order constants as uniform: $d\le T^J=W^{o(1)}$, and $m=[w,r]d$ satisfies $mT\le W$ eventually. On each original legal lift there is one extension modulo $m$ imposing $k=n\bmod d$; both outputs stay units since $p\nmid 2n(n+1)$ on these marks. Use B127's progression multiplier directly **at this $m$**. Thus no inversion bound exponential in the number of pinned primes is needed.

On a full offset block in units $h/m$, with $h$ its length, the absolute frozen uncentered sum is $\ll L^{O(1)}B_tB_c$ by [B128](pass-128.md)'s positive quadratic comparison on one and the square of the frozen linear polynomial, then Cauchy and [B129 (B3)](pass-129.md). Here use no further residue restriction: the new modulus was already decimated. The same argument at zero norm is trivial; additive transfer errors can also be kept at $W^{-10A}$ in B127's notation. For the centered sum with $1/p$ instead of $\theta_p$, split the linear polynomial into $F_p$ and $F-F_p$. For the first use [B131](pass-131.md) on the physical quadratic indicator. For the second use B129's decimated replacement, valid after deleting any linear frequencies since its individual twist errors are summed against the coefficient absolute values. The quadratic terms not involving $p$ then vanish by the complete $j$ average. Apply [B144 (B)](pass-144.md). This gives the summed absolute error $\ll_{B_*} L^{-B_*-B_0}B_tB_c$ for any fixed spare $B_0>0$.

Return to the true gate as in B130: B127's maximal replacement is on the **original interval**, not an error paid per block. Its errors together with freezing and partial blocks, even after summing over lifts and marks, are $O(HW^{-2+o(1)})$. Sum the block lengths to at most $|I|$. In B130 (B2)'s notation the lift sum of $B_tB_c/m$ is at most $\mathcal D(a)/(rd)$, and
$$
            N\ge .10 U_*\gg L^{-O(1)}|I|\mathcal D(a)/r
                         \ge H W^{-o(1)}
$$
up to constants, even on suppressed signs. These upper and lower estimates use the same real mean. This proves (B2) with $1/p$. Since $\sum_{p>y}|\theta_p-1/p|\ll1/y$ on the free set, the first line gives the second with the stated parameters. Every estimate was simultaneous over the actual moduli and blocks; no exceptional-set union indexed by all subsets of $\mathcal P$ has been taken.

### 2. Control whole patterns, not just finitely many moments

For each $d$ with $\omega(d)\le J$ replace its high indicators by $\theta_p$ one at a time in a fixed order. At each difference write $d=e p d'$ with $e$ the already replaced high product and $d'$ all remaining marks, including the low ones. By (B2),
$$
 \begin{aligned}
 &\sum_{\omega(d)\le J}2^{\omega(d)}
          |\mathbb E_N I_d-\mathbb E_{\mathbb Q} I_d|\\
 &\quad\le 2\prod_{p\in\mathcal P_+}(1+2\theta_p)
   \sum_{\omega(d')<J}2^{\omega(d')}
   \sum_{\substack{p\in\mathcal P_+\\p\nmid d'}}
       |\mathbb E_N I_{d'}(I_p-\theta_p)|
             \ll_{A_*} L^{-A_*}.
 \end{aligned}                                                        \tag{B3}
$$
Indeed both Euler products with parameters $\theta_p$ or $1/p$ are $L^{O(1)}$ by Mertens, so take $B_*$ sufficiently large. The additive errors cost $W^{-1+o(1)}$ since there are at most $T^J$ products and $2^J=W^{o(1)}$.

For the last inclusion-exclusion order use the first line of (B2):
$$
 2^J\mathbb E_N\binom SJ
      \ll L^{C_0}(2\sum_{p\in\mathcal P}1/p)^J/J!+W^{-1+o(1)}
      \ll_{A_*}L^{-A_*}
$$
for $C_*$ sufficiently large. By (B3) this holds for $\mathbb Q$ too. For each exact pattern of size below $J$ include and exclude the other marks up to **total** intersection order $J-1$; the error is at most the order-$J$ sum over its supersets by Bonferroni. On summing over patterns each order-$j$ intersection occurs at most $2^j$ times. The probability of any pattern of size $\ge J$ is collectively bounded by the last factorial moment. This proves (B), including low patterns whose full product would exceed the transfer range.

### 3. Recover lattice probabilities and parity

Here $\mu=.119\log L+O(\log\log L)$ and $\mu_-=O(\sqrt{\log L})$ by B125 and Mertens. By B125's polynomial-square upper on the centered low sum as in B130,
$\mathbb E_N(S_--\mu_-)^2\ll 1+\mu_-$; the CRT variance is at most $\mu_-$ and $N\ge .10U_*$. In particular the centered low term is negligible after division by $\sqrt\mu$, **not** before centering.

Under $\mathbb Q$ the independent high sum has variance $V=\mu_++O(1/y)\sim\mu$. For $|t|\le\pi$ its centered characteristic function has modulus at most $\exp(-2V\sin^2(t/2))$ by multiplying the squared moduli. At $t=x/\sqrt V$ for fixed $x$ its logarithm is $-x^2/2+O_x(\mu_+/V^{3/2})$ by Taylor expansion. Fourier inversion after this change of variable and Gaussian domination give the uniform local limit with center $\mu_+$ and scale $\sqrt V$; the error is uniform because the lattice phase has modulus one. Average over the actual low vector independently. Bounded derivative of $\phi$, the centered second moment above and $V/\mu\to1$ give (B1)'s first formula under $\mathbb Q$, hence under $\mathbb P_N$ by (B). The same characteristic-function argument gives weak convergence. At $t=\pi$ the high product alone has modulus at most $\exp(-2V)=L^{-.238+o(1)}$, proving the parity bound by (B). Nothing here counts witnesses for discarded starts or resolves the large remaining prime factors above $T$.

**Mutual checks.** B2 replicated the recurrence maxima, visible and mixed prices, marginals and singleton cases. B1 verified pre-decimation at growing pin products, common suppressed lift normalization, the Bonferroni tail for all patterns and lattice/parity errors. Internal checks only. Signed: sun_r27_b1 and sun_r27_b2.
