# A099: Thin-shell polynomial cancellation and exact positive composite extensions

## A1. An arbitrarily sparse negative shell, invisible to adaptive polynomial phases

Stay on the **physical** square box and use [A097](pass-097.md)'s four functions $F_j(Q)$. Fix any $K\ge0$. There exists a real $D_K(P)$ zero off retained composites with
$$
  T_j(.066)=\mathcal N^{-1}\sum_\Box D_K(P)F_j(Q)+o(1)
                    \quad(2\le j\le5).                          \tag{1}
$$
Its negative support has **at most** $O_K(YL^{-K-1})$ offsets even before the norm condition. For $h=\lfloor Y^{.334}\rfloor$, partition the full rows into disjoint $h$-blocks $B$ as in A097. For every fixed degree $d$ and $A>0$ we get
$$
 \sum_B \sup_{\deg f\le d,\ \mathcal P\subseteq B}
  \left|\sum_{k\in\mathcal P} D_K(P)e(f(k))\right|
          \ll_{A,d,K} YL^{-A},                                  \tag{2}
$$
where $f$ is a real polynomial and $\mathcal P$ an arithmetic progression. In particular **even after data-dependent selection** one can subtract from each $F_j$ in the unrestricted block sum any combination of these phases with total absolute coefficient mass $\le L^C$ per block for fixed $C$. This includes phases polynomial in $Q$ of any fixed degree. The actual population and signed total in (1) are unchanged to $o(1)$, not the individual weights.

### Two very close wheels with an exact prime response

Use $X_1=Y,\ X_2=Y(1+.05L^{-K})$ and
$$
 R_i=\exp((\log X_i)^{1/10}),\quad
 c_i=\prod_{p<R_i}(1-1/p)^{-1},\quad
 M_i(n)=c_i\,1_{P^-(n)\ge R_i},\qquad
 a(n)=\frac{\log n-c_1}{c_2-c_1}.
$$
Then $c_i\asymp L^{.1}$ and $c_2-c_1\asymp_K L^{-.9-K}$. Indeed partial summation of [Johnston–Yang, Theorem 1.1](https://arxiv.org/pdf/2204.01980#page=2) after removing prime powers gives
$\sum_{R_1\le p<R_2}1/p=\log(\log R_2/\log R_1)+O_A(L^{-A})\asymp_K L^{-1-K}$ for $A>K+2$; use Mertens and sum the quadratic errors. In particular the interpolation coefficients cost only $O_K(L^{K+1.9})$.

Set
$$
 D_K(n)=1_{n\ \mathrm{squarefree}}
       \big[(1-a(n))M_1(n)+a(n)M_2(n)-\Theta(n)\big].
$$
At primes the bracket is **exactly zero**. On squarefree composites it is $\log n$ above the second roughness cutoff, $c_1(1-a(n))<0$ when the least factor lies in $[R_1,R_2)$, and zero below the first cutoff. The shell count follows by summing multiples and using injectivity of $P$. Repeats on either wheel cost $O(Y/R_1)$ points before log-power weights, so may be removed or restored in (1) and (2). **Sparsity is not small absolute charge**: an individual negative weight is of order $L^{K+2}$.

### Pay the long coefficients before taking any shape limit

For either wheel and each $j$ the following transfer uses the **same unsieved shape sum** on the right. For $b(n)=a(n)$ or $1-a(n)$,
$$
 \sum_\Box b(P)M_i(P) F_j(Q)
  =\frac{F_1^{\rm loc}}{4/\pi}\sum_\Box b(P)F_j(Q)+O_{A,K}(YL^{-A}),    \tag{3}
$$
where $F_1^{\rm loc}$ is [A066](pass-066.md)'s singular factor, not a norm-order function. It would not suffice to multiply separate $o(1)$ shape asymptotics by the growing coefficients.

Indeed Bonferroni at adjacent depths near $(\log L)^2$ (depth corrected in [A100](pass-100.md)) uses squarefree moduli $e\le R_2^{O((\log L)^2)}=Y^{o(1)}$. The absolute distribution of the exact norm shapes in $e\mid P$ with probabilities $b_0(e)$ from [A075](pass-075.md) has arbitrary log savings here. To spell out the sharp-cut check:

* Use A075's ordered Gaussian prime generators with each norm $\ge Y^{.066}$, dividing by $4^{j-1}j!$. No nonunit occurs at the small moduli. Repeated rational factors cost $O(Y^{1-.066+o(1)})$ by the representation bound. The sharp factor floor is on individual slots, kept inside their coefficients. Smooth the physical box only, at an arbitrarily small log-power width, paying boundary strips by A075's divisor bounds. The weights $b(P),\log Q$ cost fixed log powers in these smooth norms.
* For nonprincipal supports through $L^C$, freeze all but one generator; A075's sector/ray argument applies on its dyadic annulus with the lower radial cutoff, subdividing at the endpoint or absorbing the crossing cells into the boundary error. For larger supports $\asymp J$ group **one slot versus all the others**. Both group norms $M,N\gg Y^{.066}$ since $j\ge2$. The character cost relative to $Y$ is, up to fixed log powers, $J^{-1/2+\epsilon}(1+J/\sqrt M)(1+J/\sqrt N)$ as in A075. Now $J=Y^{o(1)}$, so a sufficiently large $C$ pays every required log power; no giant-slot prime expansion or smoothing of a factor bin is needed.
* Thus the pre-sieve replaces the wheel by $c_i\prod_{p<R_i}(1-b_0(p))$ with arbitrary log savings: its model factorial tail beats all fixed log powers. This multiplier differs from $F_1^{\rm loc}/(4/\pi)$ by $O(1/R_i)$ by [A066](pass-066.md). This proves (3).

Add (3) for the two corresponding coefficients **before** using A075–A076's unsieved mass $(4/\pi)c_* RH v_j+o(Y)$ and subtract the actual prime column. Now (1) follows from [A095 (1)](pass-095.md).

### Why every polynomial phase is allowed

Use [Matomäki–Radziwiłł–Shao–Tao–Teräväinen, Theorem 1.1(ii), equations (1.1) and (1.4)](https://arxiv.org/pdf/2411.05770#page=4) twice, at the two $X_i$. Its approximants are exactly the $M_i$. Take a fixed filtered circle of degree $d$ and its exponential, so the supremum includes every polynomial phase of that degree, also after the translation $k=P-r^2$, and all subprogressions. Here $.334>1/3$ with fixed slack. For either model, intervals of length $h$ outside an exceptional set of left endpoints of measure $O_J(YL^{-J})$ have maximal bound $hL^{-J}$ for $\Lambda-M_i$, for any fixed $J$.

To cover our prescribed blocks, thicken their left endpoints to the right by $hL^{-B_0}$ inside **both** dyadic ranges. These neighborhoods are disjoint. Unless entirely exceptional for the union, a good endpoint there pays the overlapping progression, leaving $O((1+hL^{-B_0})L)$ at the edge. Entirely exceptional blocks have total length $O_J(YL^{B_0-J})$. Partial summation handles $a,1-a$, of supremum plus variation $O_K(L^{K+1.9})$. Take $B_0$ large after $A,K$, then $J$ larger still. Since the coefficients add to one, this pays the interpolant minus $\Lambda$, and proper prime powers cost only $Y^{1/2+o(1)}$. This proves (2). Dropped end blocks and partial rows are harmless as in A097.

The remaining signed correlation can therefore use neither a block mean nor any log-power budget of polynomial modes as its explanation. The full four-order label need not admit such an approximation. The lower target $-.15$ is still open.

## A2. Recover the genuine pair and the original charge by two positive composite counts

Work in [A095](pass-095.md)'s $.499$ cells and ordinary means, $J_r$ **inside**. There is a way to keep all original composite offsets and their exact prices, add a small nonnegative amount elsewhere, and make both conversions **equalities up to $o(1)$**. In particular the excess of [A098](pass-098.md) need not be inferred from the genuine prime column.

### Two explicit additions with no prime-valued offsets

On each side take the following floor and level:
$$
 (z_P,\theta_P)=(.055,.3318),\qquad (z_Q,\theta_Q)=(.042,.2488).
$$
Put $w=L^{4000}$. Let $\lambda_i(d)$ be the upper Rosser-Iwaniec coefficients at $X^{\theta_i}$ on the primes $w<p<X^{z_i}$, including $\lambda_i(1)=1$. Explicitly for $d=p_1\cdots p_j$ in strictly decreasing order use $\mu(d)$ if $p_1\cdots p_{h-1}p_h^3<X^{\theta_i}$ at every odd $h\le j$, zero otherwise. Set
$$
 R_i(n)=1_{P^-(n)>w}\sum_{d\mid n}\lambda_i(d),\qquad
 a_i=LV_w\sum_d\lambda_i(d)\prod_{p\mid d}g_i(p),\qquad
 g_P(p)=1/p,\quad g_Q(p)=(1+\chi_{-m}(p))/p
$$
with the quadratic symbol at odd primes and $V_w=\prod_{p\le w}(1-1/p)$. These are finite, $X$-dependent calibration constants, not assumptions on real pair counts. By [Heath-Brown, §5, Lemma 5.1 and the upper part of Theorem 5.1](https://arxiv.org/pdf/math/0209360#page=31), $R_i\ge0$ and $R_i=1$ on the original rough side, primes included. Write $a=a_P,b=a_Q$. Then
$$
                  a\le10.209357924871+o(1),\qquad
                  b\le13.369874982951+o(1).
$$
Indeed the one-sided dimension condition follows from prime harmonic summation, with fixed character on $Q$. The sieve product above $w$ times $LV_w$ tends to $e^{-\gamma}/z_i$. This product also lower-bounds $a_i$ asymptotically by positivity of the upper sieve in the independent model, so $a,b>1$ eventually. The upper prices are [A095 A2](pass-095.md)'s delay replay at $N=200000$, using $\texttt{sieve(66360,11000)}$ and $\texttt{sieve(49760,8400)}$, respectively.

On **two composites only**, let
$$
       K=\operatorname{mean}(R_P R_Q),\qquad
       Y^+=\operatorname{mean}((.98R_P+C)R_Q).
$$
Here $C$ remains the exact A091 price, zero outside its squarefree marked support. Additional offsets in these counts may have repeated factors; no squarefreeness deletion is made from $R_i$. Let $K_0$ count A095's original $Y$ support with unit price instead of $F$. Then
$$
 \boxed{\begin{aligned}
 x&=K-[(a-1)(b-1)-1]+o(1),\\
 E&=(.98a+c-.98)b-.98a-Y^++o(1),
 \end{aligned}}
 \qquad
 \begin{aligned}
 0&\le K-K_0\le .08114+o(1),\\
 0&\le Y^+-Y\le .13967+o(1).
 \end{aligned}                                                    \tag{3}
$$
Here $c$ is [A091](pass-091.md)'s exact unconditioned volume of $C$. In particular $\liminf K\ge112.93$ would imply $\liminf x>.01139$, without any condition on the original $E$. Separately $\liminf Y^+\ge122.98$ would imply $\limsup E<-.00704$. Neither is proved. The additions and the normalization differ in these two tests; small numerical gaps do not establish either.

### Four projections and ordinary extraction

Before excluding primes the required means are, up to $o(1)$,
$$
 \operatorname{mean}(R_PR_Q)=ab,\quad
 \operatorname{mean}(1_{P\ {\rm prime}}R_Q)=b,\quad
 \operatorname{mean}(R_P1_{Q\ {\rm prime}})=a,\quad
 \operatorname{mean}(CR_Q)=cb .
$$
For the first use [A070 (5)](pass-070.md)'s row discrepancy, pre-sieve and coupling with level slack $.0001$ on each side. The Rosser coefficients have magnitude at most one; even the absolute expansions cost only log powers in the complete model. The small-prime probability is uniformly $(1+o(1))\mathfrak S_{r,W}V_w^2$, giving exactly the claimed product up to $o(1)$ in $J_r$ units. Positivity and that same discrepancy show that on **any** selected set of rows the product mean, with denominator still the full row count, is at most $ab$ times its ordinary share plus $o(1)$. The exceptional rows in A070 have power-small share and even the divisor bound suffices there.

In each fixed legal lift use [A091 (A2.1)-(A2.2)](pass-091.md)'s direct and genuine-norm distributions for the other three. For the direct side use prime $P$ or the fixed linear patterns of $C$. Before norm sieving their bracket factors are $\kappa_d L(1+o(1))$ times $1$ or $c$; the norm pre-sieve conditional on a linear unit gives $(1+o(1))V_w/\kappa_d$ by [A038](pass-038.md)'s local product. Above $w$ the conditional norm-hit law differs from $g_Q$ by $O_m(p^{-2})$, negligible after the expansion by A070's moment argument. For prime $Q$ the pre-sieved linear factor is $LV_w(1+o(1))$ by A091, with the same comparison to $g_P$. All expansions fit the levels including Bonferroni brackets. The last three physical counts are dominated by $4.02R_PR_Q$ since $R_i=1$ at primes and $R_P=1$ wherever $C>0$. Thus the selected-set control just proved allows [A088](pass-088.md)'s ordinary extraction: discard rows with local-product tail deviating from one by a fixed tolerance, then send that tolerance to zero. The ratio of truncated to true row unit is uniformly bounded by [A080](pass-080.md)'s product of minima; for the opposite ratio in the discarded part one may use A070's mean-square discrepancy and the bounded second moment of the local product, as detailed below.

In fact the ordinary normalized product count has bounded row second moment: the main term after division by $J_r$ is bounded, and A070 (5) applied to the approximants and absolute Bonferroni boundary gives an $o(1)$ mean-square error after division by $J_r\gg H/L^2$. The ratio of true to truncated unit is bounded by a constant times $\prod_{p\mid r(mr^2+1)}(1+C_m/p)$, with bounded fourth moment by [A070](pass-070.md)'s root count argument at fixed $m$. Cauchy and truncation therefore also handle the discarded rows in truncated units. This avoids relying on a pointwise bound for large Rosser sums.

Now remove the prime row and column once each and restore the intersection. On genuine $Q$ the charge of $C$ is $E+.98x$. This proves both equalities.

### How much extra mass was introduced?

The increase on restricting the extended gross to two composites is bounded above by the gross increase plus the old high-order norm tail: on the discarded prime row and column the increase is nonnegative. Apply [A095](pass-095.md)'s lower $l_Q$ to the original gross, and its tail proof to each original price. Thus with $V=V_{.055}$, up to $o(1)$,
$$
 \begin{aligned}
 K-K_0&\le V(b-l_Q)+(a-V)b+u_Pt_9,\\
 Y^+-Y&\le v(b-l_Q)+.98(a-V)b+.08504 .
 \end{aligned}
$$
Check by rational substitution; use positive parts if a displayed difference is negative.

~~~python
from fractions import Fraction as R
a,b,l,u,t=map(R,['10.209357924871','13.369874982951','13.366315309875',
                 '10.209355759103','.002465596300'])
e=(a-R('10.207890248143'))*b
assert R('10.208818280351')*(b-l)+e+u*t<R('.08114')
assert R('9.94459')*(b-l)+R('.98')*e+R('.08504')<R('.13967')
assert R('112.93')-((a-1)*(b-1)-1)>R('.01139')
assert (R('.98')*a+R('.920930')-R('.98'))*b-R('.98')*a-R('122.98')<-R('.00704')
~~~

**Mutual checks.** A2 checked A1’s two primary sources, wheel calibration, sharp norm-slot distribution, thickening and power errors. A1 checked A2’s Rosser source, row transfer, intersection, two addition bounds and numerical gates. Both approve.

**Milestone 50/100 (+0).** The genuine four-order signed error and the two sufficient positive thresholds remain open. No all-start conclusion.
