# C113: Forced multiplicative rectangles and exact four-role balance

**55/100 (+0).** Large projected prime energy would force many signed multiplicative rectangles even after removing short additive relations. Separately, four scaling factors preserve each one-position distribution on the all-start test without using the fourth role’s prime flags for calibration. The required cancellation is still open.

## C1. What large prime energy would force on multiplicative rectangles

Keep the actual mask $\Omega$ of [C112 (87)](pass-112.md). Take either $(P,\sigma)=(P_V,.317)$ with the **original** greedy spaces, or $(P^\sharp,1/3)$ with the canonical ones. If $P f_*\ne0$ let $u=P f_*/\|P f_*\|_2$. For the original smooth cutoff $v$ define
$$
 c_m=v(m/X)\int_\Omega e(-m\xi)\overline{u(\xi)}\,d\xi,\qquad
 b_m=c_m1_{\{X^{-.504}<|c_m|<X^{-.496}\}} .
$$
These are physical-index coefficients of the masked dual vector, not prime indicators. They use the **same** $u$ in all positions. Their squared mass is $O(1)$ by Parseval.

For each box of (87), take independent positive integer ranges $r,r'\asymp R$ and $t,t'\asymp U$ containing the full two coefficient supports, with fixed implied constants from the grouping. For
$$
 (m_1,m_2,m_3,m_4)=(rt,r't,r't',rt')
$$
require both rules below, denoted by $\mathcal E$:

* Every two of $r,r',t,t'$ have gcd at most $X^{.030}$.
* For every nonzero integer vector $\max_i |a_i|\le X^{.04}$,
  $|\sum_i a_i m_i|>X^{.80}$.

The four outputs always obey $m_1m_3=m_2m_4$. **If $\|P f_*\|_2^2>X^{.995}$**, then in at least one of the boxes
$$
 \boxed{\displaystyle
 \Re\sum_{\mathcal E}
       b_{rt}\overline{b_{r't}}\,b_{r't'}\overline{b_{rt'}}
       \ \ge X^{-.010-o(1)} .}                                            \tag{89}
$$
In particular at least $X^{1.974-o(1)}$ such ordered rectangles have positive real summand. So an upper $O(X^{-.011})$ on all these signed sums would suffice for the corresponding energy test; it could also be tested uniformly over unit $u$ in the chosen spaces. No unweighted dimension heuristic on $u$ or random sign model has been used. In either case (83a) keeps its output restriction and still follows from that energy test by C110-111.

### Two Cauchy inequalities remove the divisor coefficients

By (87a) the large norm would imply, on one box,
$$
 \left|\sum_{r,t}\alpha_r\beta_t b_{rt}\right|
     \ge X^{.4975-o(1)} .
$$
Indeed take the inner product with $u$ before choosing a box. We can restore the omitted gcd pairs at cost $O(X^{.497+o(1)})$ per box by C112's square-divisor count and Cauchy against $c_m$. The terms $|c_m|\ge X^{-.496}$ cost $O(X^{.496+o(1)})$ by summing $X^{.496}|c_m|^2$ with the divisor bound. For $|c_m|\le X^{-.504}$ use the count $O(X)$ of products with multiplicity. All three errors save a power even after summing the boxes.

Put $D_{rt}=b_{rt}$. By Cauchy in the first variable and then on the resulting matrix in the second pair,
$$
 \left|\sum_{r,t}\alpha_r\beta_t D_{rt}\right|^4
 \le \|\alpha\|_2^4\|\beta\|_2^4
        \sum_{t,t'}\left|\sum_r D_{rt}\overline{D_{rt'}}\right|^2 .
$$
The norm product is $\le X^{2+o(1)}$. The last sum is the complete rectangle sum, hence at least $X^{-.010-o(1)}$.

### Eliminate the degenerate geometry absolutely

Any pair of factors of sizes $V_1,V_2$ with a common divisor above $X^{.030}$ has $\ll V_1V_2 X^{-.030}$ choices by summing $O(V_1V_2/d^2)$ over the divisors. The total removed rectangle count is $O(X^{1.970})$ for this rule.

For fixed nonzero $(a_i)$ interchange $r,r'$ if needed so $(a_1,a_4)\ne(0,0)$. For fixed $t,t'$ set $z=a_1t+a_4t'$. When $z=0$ there are $O(U)$ possible pairs. For $z\ne0$ each fixed $r'$ allows $O(1+X^{.80}/|z|)$ choices of $r$ for a failed separation. At any fixed integer $z$ there are $O(U)$ pairs and $|z|\ll X^{.04}U$. Hence the forbidden proportion relative to $R^2U^2$ is
$$
 \ll 1/U+1/R+X^{.80}L/(RU)\ll X^{-.20+o(1)} .
$$
There are $O(X^{.16})$ coefficient vectors. Each rectangle term has modulus at most $X^{-1.984}$, so the two rules together cost $O(X^{-.014+o(1)})$. This proves (89), and the same ceiling proves the asserted count. The absolute sum of **all** rectangle terms is at most $(\sum_{r,t}|b_{rt}|^2)^2\ll X^{o(1)}$ by Cauchy and divisors. That bound does not save the power in the open signed test. This is a necessary pattern for a large projected energy, not a proof of the prime-pair statement.

## C2. Four separate prices preserve every one-position marginal without using fourth-role prime flags

Use [C112 (88)](pass-112.md)'s diffuse records. We can calibrate the entire four-position array to the prescribed distribution on **each** coordinate, with a product of four one-position factors. This time the fourth factor is one at every genuine hit. The calibration uses all integer offsets of role four, **not** their actual eligibility or $y,c$ values. We still evaluate the exterior only on the true [C096](pass-096.md) candidates. As before, existence of the fixed C107 split itself used the whole array.

Work on a row with $A_1A_2A_3>0$; otherwise its summand is zero. For each training role discard from $\bar r_{jk}$ the singleton failures of C109's quadratic and linear tests and of [C111](pass-111.md) rule 1. Normalize the rest to a probability $\mu_j$. The discarded fraction is $\ll X^{.2748+o(1)} L^4/M=o(1)$ by C111–112. Let $\mu_4$ be uniform on **all integer offsets of role four**. Write $\mathbb E$ for the product of these measures and $a=(k_1,k_2,k_3)$. Use C112's full triple event $B$ and set
$$
 R_a=Q_1Q_2Q_3,\qquad
 \chi(a,k)=1_B(a)1_{(Q_k,R_a)=1}.
$$
For every fixed value in the support of any one coordinate $i$,
$$
 \mathbb E[1-\chi\mid k_i]\le\eta,\qquad
 \eta\ll X^{-1/2200000+o(1)} .
$$
Indeed in a failing test one can insert a **different** involved coordinate, since anchor singletons were removed. For a fixed fourth integer, only its prime divisors $>z$ can cause a clash with another $Q$, so the same $O(M/z)$ insertion count applies even without roughness of that integer's $Q$. In the reverse direction each fixed anchor also forbids only $O(M/z)$ fourth choices. Use (88) and $\|\mu_4\|_\infty\ll L^3/M$ from C107.

### A contraction with the forbidden mass as its small parameter

There are positive functions $t_i(k_i)=1+O(\eta)$ such that the measure
$$
 \boxed{\displaystyle \chi(a,k)\prod_{i=1}^4 t_i(k_i)\,d\mu_i(k_i)}
                                                                            \tag{90}
$$
has exactly the four marginals $\mu_i$. In this display the density is taken against the product measure. To see this, start from four functions $f_i=1$, and on the closed set $1/2\le f_i\le3/2,\ \mathbb E_i f_i=1$ iterate simultaneously
$$
 h_i(k_i)=\mathbb E\!\left[\chi\prod_{j\ne i} f_j\ \middle|\ k_i\right],
 \qquad f_i^{\rm new}=\frac{1/h_i}{\mathbb E_i(1/h_i)} .
$$
Here $\mathbb E_i$ integrates against $\mu_i$. The $h_i$ equal one minus the corresponding forbidden integrals, so $1-O(\eta)\le h_i\le1$. By telescoping those forbidden products, changing the functions by at most $u$ in maximum norm changes each $h_i$ by $O(\eta u)$; inversion and normalization preserve this bound. Thus for large $X$ the map stays in the set and contracts by $O(\eta)<1/2$. The iterates converge by the geometric series. At the limit each $f_i h_i$ is constant and by integration equals $Z=\mathbb E[\chi\prod_i f_i]$.

Write $\mathbb E_a$ for integration against the three training measures and put
$$
 p_0=\mathbb E_a[1_B f_1f_2f_3],\qquad
 (t_1,t_2,t_3,t_4)=(f_1/p_0,f_2,f_3,p_0 f_4/Z).
$$
Both $Z,p_0$ are $1+O(\eta)$. This proves (90) and normalizes a **separate** triple law
$$
 d\pi(a)=1_B\prod_{j\le3} t_j\,d\mu_j,\qquad
 t_4(k)=\frac{p_0}{h_4(k)}
       =\frac1{\Pr_\pi((Q_k,R_a)=1)}\ge1 .
$$
In particular $t_4(k)=1$ at every hit: the fourth prime $Q_k$ cannot divide any distinct training $Q_i\in(4M^2,4.5M^2]$. No triple marginal identity between $\pi$ and (90) is required.

### Keep the signed debit on precisely the training triples

Set $r'_{jk}=A_j\mu_j(k)t_j(k)$ for $j\le3$, $w'(a)=\prod_{j\le3} r'_{j k_j}$. These individual entries are still $O(L)$ by the record ceiling and the negligible fraction discarded. Let $J(a,k)$ require $\chi=1$, all four-position C109 resonances avoided, and **no integer divisor of $Q_k$** in $(n+2M,n+2.1M]$. This last condition and the training rule 1 exclude every cross collision with a linear prime on the true candidates. Take
$$
 \mathcal W_{\rm bal}=\sum_n\left(
       16\sum_{J(a,k)} w'(a)t_4(k)y_k
          - C_4\sum_{a\in B}w'(a)\right),\qquad C_4=16\sum_{k\in4}c_k .
$$
Before the last two requirements of $J$ the signed summand is exactly $A_1A_2A_3S_4$: by (90) every integer fourth column sums to $A_1A_2A_3$ in the weights, and so does the triple law in the debit. After them, for each triple only $O(X^{.2748+o(1)})$ fourth positions are newly omitted by C109 and C110. Hence [C111 (86)](pass-111.md)'s comparison yields
$$
 |\mathcal W_{\rm bal}-\mathcal W|
 \le\epsilon\mathcal H+O_\epsilon(X^{1.0497+o(1)}M^2)
$$
against the exact [C110 (84)](pass-110.md). The marginal statement concerns the calibration before those final exclusions; they are not discarded by assumed independence. Neither this balancing nor the unchanged prime coefficients establish the remaining $X^{1.0498}M^2$ upper.

**Mutual checks.** C2 checked the physical clipping and restored gcd costs, rectangle expansion and separation counts. C1 checked the singleton pruning, conditional forbidden mass, normalized contraction, separate triple law and signed cost after the final exclusions. These are internal checks, not external validation.
