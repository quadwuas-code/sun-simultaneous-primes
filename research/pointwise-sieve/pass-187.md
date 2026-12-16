# B187: Count-marked renewal and a spread frequency graph

**R36 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Price every six-mark term and the entire small-divisor sector

Write $h_{\rm sel}$ for the **full selected squarefree divisor**, before grouping tiny primes, in the non-gap test of [Council 185](handoff-185.md). Call a prime eligible at $p\ge n^{.08}$. On #003 the terms with either $P^+(h_{\rm sel})\le n^{.086}$ or six eligible primes cost
$$
 \boxed{\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}
       \mathfrak A_\epsilon[Y;\ {\rm not\ gap},\ {\rm either}]<.00077.} \tag{74}
$$
This **includes** [B186 (73)](pass-186.md). Thus $.00033$ suffices on the remaining signed terms with a prime above $n^{.086}$ and one to five eligible primes. It is a partition of terms, not of starts or of offsets, and this sufficient bound is unproved.

Use B186's same $v_0=.0025$, $\delta=.07$ and all its sieve and tilt parameters. At the first level let $h$ be the part above $n^{v_0}$, $r=\log_n h$ and $j$ its number of eligible primes. Use $d=.086$ for $0\le j\le5$ and $d=.531$ for $j=6$, imposing $P^+(h)\le n^d$. Neither the number nor the filter changes with the subset of tiny primes. More than six are impossible. At $j=0$ the absolute coefficient is $k_0<.547$. For $1\le j\le6$ the absolute coefficient $|D|$ of [B180 (61)](pass-180.md) is bounded in order by
$$
             (.192,.169,.436,.651,.827,.955).
$$
Indeed for one eligible variable $x\le.086$ use $0<k_0-k_1(x)<.192$. For the rest [B183 (69)](pass-183.md)'s inner coefficient is negative and its magnitude is at most
$$
 .368j-.534-.048\binom j2+(1.84-.65(j-1))(u-.08j)
$$
with $u$ their sum: all eligible variables are below $.371$ here. These bounds also handle $j>0$ in the sense of the **stop index** in B186: no count-density computation there is needed, only $|D|\le1$, so the entire later-level debit is $<10^{-9}$.

### Insert the logarithm on either side of the mark threshold

Let $F_{j,d}(r)$ be the density from B186 restricted to the indicated $j,d$, with no coefficient attached. Thus the powers of $1_{(.0025,.08)}(r)/r$ occur at all orders, while $1_{[.08,d]}(r)/r$ occurs at order exactly $j$, with the respective factorials. Set these nonempty densities to zero at negative indices and on negative arguments. At $j=0$ use B186. Otherwise,
$$
 r F_{j,d}(r)=1_{j=1}1_{[.08,d]}(r)
    +\int_{r-.08}^{r-.0025} F_{j,d}(x)\,dx
    +\int_{r-d}^{r-.08} F_{j-1,d}(x)\,dx .
$$
This follows by distinguishing one variable, including its multiplicity. In particular the terms left at that stage still have their correct factorials.

### Keep both signs in that recurrence

A detail needed also in B186's half-integral argument: the sign includes **all** primes of $h$, not merely the eligible ones. For $p\in\{0,1\}$ let $F_{j,d,p}$ impose $\omega(h)\equiv p\bmod2$. In the recurrence the input densities both use $1-p$ and the source requires $p=1$; the same rule applies to B186 at $j=0$. On $[.41,.531]$ put
$$
 J_j=\sum_p\sup_r F_{j,d,p}(r)e^{-40(.48-r)_+},\qquad
 I_j=\int_{.48}^{.531}\frac{2 F_{j,d,p_j}(r)Y(r)}{.9999-.005-r}\,dr
$$
where $p_0=p_1=0$ and all other $p_j=1$, precisely the parities giving positive coefficients with no tiny factor. The following are upper bounds:
$$
\begin{array}{c|rrrrrrr}
 j&0&1&2&3&4&5&6\\\hline
 10^6 J_j&4046&5930&3270&831&96.2&3.8&22.8\\
 10^9 I_j&2865&4460&2650&744&100&5.4&2.2
\end{array}
$$
To reproduce, repeat B186 at $N=40000$ including its exponential check. At each fixed $d$ compute all needed orders starting at zero, even for $d=.531$. The cell upper divided by $N$ is
$$
 U_{j,p,i}=\left(B_{j,p,i}+
     \sum_{l=i-3200}^{i-100}U_{j,1-p,l}
    +\sum_{l=i-Nd}^{i-3200}U_{j-1,1-p,l}\right)/i
$$
rounded up to $10^{-18}$ at every positive index, zero at nonpositive indices or negative orders. Here $B_{j,p,i}=1_{p=1}(1_{j=0,\ 100\le i<3200}+1_{j=1,\ 3200\le i<Nd})$. The extra cell at the common boundary is allowed in this upper. Use $NU_{j,p,i}$ for each parity separately. For instance the two suprema for $j=0$ are below $.00202217,.00202277$, justifying B186's $.00407$ after **summing the separate suprema**, not merely bounding the total density at a common point.

For $m>1$ apply the half-integral bound to each parity separately: its coefficient has fixed sign throughout this class before multiplying by the difference, whose two signs have equal unweighted integrals. For $m=1$ retain only $p_j$. Writing $C_j$ for the seven absolute bounds above, B186 now gives
$$
 10^{-9}+32\sum_{j=0}^6C_j\left(I_j+
 \frac{J_j}{.9999-.531-.07-.005}
    (1.106v_0\cdot.0625+52v_0^2\cdot5.17)\right)<.000761.
$$
This proves (74). The remaining one-to-five range can still contain large contributions of both signs.

## B2. A spread frequency graph with large additive energy

Use [B186](pass-186.md)'s failure sequence, $G,t,D$, large and negligible conventions. Under the same #003 input, failure forces **one** large set $S\subseteq G$ and a graph $\alpha:S\to\widehat G$ with the following properties.

* Every fiber of $\alpha$ has negligible normalized size, uniformly. Yet the graph has at least a large fraction of $|G|^3$ additive quadruples.
* There are one-bounded functions $B,D_*$, with $\|\widehat B\|_\infty$ negligible, such that for **every** $h\in S$,
$$
 \left|\mathbb E_x B(x)D_*(x+h)e(\alpha(h)x)\right|\text{ is large}.       \tag{B}
$$
Here $D_*$ is the same $k$ average as $D$, with $A,u,f$ replaced by common $(t-1)$-fold multiplicative differences, and $B$ is the conjugated corresponding difference of $D$. Overall conjugation is immaterial. No derivative is needed when $t=1$.

Indeed use the transfer in B186 but stop after the first $t-1$ Cauchy steps, leaving the last shift $h$ unsquared. Besides the opened corner, exactly the vertex using all the first $t-1$ shifts but not the last survives. For the duplicated parameters $p=(h_i^0,h_i^1)_{i<t}$ these two factors are $D_{*,p}(x+h)$ and $B_p(x)$ as just described (after averaging in $k$). The aligned weight has modulus at most one and the frequency is the corresponding alternating sum of $\xi(\cdot,h)$, up to sign. Moreover
$$
        \mathbb E_p\|B_p\|_{U^2}^4=\|D\|_{U^{t+1}}^{2^{t+1}}
$$
by the cube identity. Thus one can fix $p$ retaining a large mean absolute correlation and with negligible Fourier supremum of $B_p$: discard the set above the eighth root of the displayed mean in $U^2$ norm. Select $S$ by a further threshold.

At any fixed frequency $a$, the mean square over all $h$ of (B)'s correlation with $a$ in place of $\alpha(h)$ is at most $\|\widehat B\|_\infty^2$ by Plancherel. This proves the fiber bound. To show energy, align (B) with weights on $S$ of modulus one, zero elsewhere; let the aligned mean be $\rho$. Cauchy in $x$ removes $B$. Write $\Delta_j D_*(x)=D_*(x+j)\overline{D_*(x)}$ and
$$
 p_j(a)=|G|^{-1}\#\{h:h,h+j\in S,\ \alpha(h+j)-\alpha(h)=a\} .
$$
Changing $x+h$ to $x$ after expanding and taking absolute values gives
$$
 \rho^2\le\mathbb E_j\sum_a p_j(a)|\widehat{\Delta_j D_*}(-a)|
      \le\big(\mathbb E_j\sum_a p_j(a)^2\big)^{1/2},
$$
using normalized Fourier transforms and Parseval. The final squared quantity is the normalized additive energy claimed. The same proof can use $\Delta_j B$ by removing $D_*$ instead. A high-energy graph can have tiny fibers (for example a group isomorphism); these constraints do not yet contradict each other or price the full maximum.

**Mutual checks.** B2 reproduced the parity recurrence with integer rounding and the Taylor bound, and checked the ranges and signs. B1 checked the surviving derivative after partial transfer, the parity of conjugation, averaging over duplicated shifts, uniform fibers and the energy lower. Internal checks only. Signed: sun_r36_b1 and sun_r36_b2.
