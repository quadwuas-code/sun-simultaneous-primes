# A061: A kernel-dependent target and an actual composite obstruction

Internal deductions. The two estimates concern different samples: the first uses C058's square-root offset window on square-kernel starts, the second A060's original short window only.

## A1. The proposed uniform one-percent sparse transfer can be false

Use [C058](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/77602ee9bed12c46de0f5597edc7e7ecea4c82f4/research/factor-geometry/pass-058.md)'s unconditioned ($d=1$) genuine log-weighted count $F(n)$ with $p=n+k\in I=(1.1Y,1.8Y]$, $H/2<k\le H=\lfloor\sqrt Y\rfloor$, $Q=n+k^2$ prime and $p$ prime. Put $\mathcal S=[Y,2Y)\cap\mathbb Z$, $\mathcal B_m=\{mr^2\in\mathcal S:r>0\}$ for fixed positive squarefree $m$, $R=|\mathcal B_m|$, $\lambda=R/|\mathcal S|$, $L=\log Y$. The [060 handoff](handoff-060.md)'s signed test asks for the ratio
\[
 \mathscr R_m(Y)=\frac{\sum_{n\in\mathcal B_m}F(n)}
                         {\lambda\sum_{n\in\mathcal S}F(n)}
\]
to be at least $.01$. We find
\[
 \limsup_{Y\to\infty}\mathscr R_m(Y)\le C F_m
 \quad(C\ \text{absolute}),\qquad
 \inf_{m\ {\rm squarefree}} F_m=0,
 \tag{1}
\]
where $F_m$ is [A022](pass-022.md)'s local product, not the function $F(n)$. So **for some fixed kernels even eventual one-percent transfer is impossible**. This does not falsify that threshold for a named small kernel such as $m=1$.

**Uniform constant, not uniform onset.** For $P=mr^2+k$, $Q=mr^2+k^2$, let $g(\ell)$ be the proportion of pairs $(r,k)\bmod\ell$ with $\ell\mid PQ$. Thus $0<g(\ell)<1$, $g(\ell)\le3/\ell$, $1-g(\ell)=(1-1/\ell)^2\bar f_\ell$ by A022. Extend $g$ multiplicatively to squarefree numbers. Ignore the $P\in I$ cut for an upper bound. At each squarefree $u$ the count with $u\mid PQ$ is
\[
 R|V|g(u)+O((R+H)u+u^2),\qquad V=(H/2,H]\cap\mathbb Z,
\]
by counting residue pairs. Use A022's nonnegative Selberg square with radius $D=Y^{.05}$ and sifting primes through $z=Y^{.005}$. As there $\sum_{\ell\le z}g(\ell)\log\ell\le3\log z+O(1)$ puts at least half the unrestricted mass inside $D$; $|\lambda_d|\le d$ for the sieve coefficients, since $1-g(\ell)\ge1/\ell$ by the displayed bound for $\ell\ge5$ and direct counts at 2 and 3. Thus the sifted count is at most
\[
 2R|V|\prod_{\ell\le z}(1-g(\ell))
    +O((R+H)D^6+D^8).
\]
The error allows every pair of divisors through $D$, $u$ their lcm. Each genuine pair survives and weighs at most $\log^2(3Y)$. For each fixed $m$ the error times this weight is $o_m(RH)$, since $R\asymp_m\sqrt Y$. Mertens and the convergence in A022 bound the limsup after dividing by $RH$ by an **absolute** constant times $F_m$. Meanwhile C058 gives $\sum_{\mathcal S}F(n)\gg YH$ with no $m$ dependence. This proves the first assertion.

**Forcing a small product with a fixed kernel.** Restrict to squarefree $m\equiv7\bmod8$, so $\chi_{-m}$ is primitive of conductor $m$ and $\chi_{-m}(2)=1$. The explicit factors in A022 give
\[
 F_m\ll \frac{m}{\varphi(m)L(1,\chi_{-m})}
\]
absolutely: at odd unramified primes $\bar f_\ell/(1-\chi_{-m}(\ell)/\ell)=1+O(\ell^{-2})$, and the odd ramified factors give $m/\varphi(m)$. We prove these ratios can tend to zero.

Fix a large $B$ and $W=8\prod_{2<\ell\le B}\ell$ over primes. Take $\mathcal M$ the squarefree $Z<m\le2Z$, $m\equiv-1\bmod W$, sending $Z\to\infty$ **first**. Squarefree inclusion-exclusion gives $|\mathcal M|\sim(Z/W)\prod_{\ell\nmid W}(1-\ell^{-2})$. The mean of $m/\varphi(m)$ is bounded by an absolute constant: expand it as $\sum_{d\mid m}\mu^2(d)/\varphi(d)$ and use at most $Z/(Wd)+1$ terms for $(d,W)=1$, none otherwise; $\sum1/(d\varphi(d))<\infty$ and $\sum_{d\le2Z}1/\varphi(d)\ll\log(2Z)$.

On the other hand the mean of $L(1,\chi_{-m})$ is at least $\sum_{n\le B}1/n-o_B(1)$. Indeed truncate at $T=\lfloor Z^{2/3}\rfloor$, costing $O(\sqrt Z\log Z/T)$ individually by partial summation and the primitive character bound (complete an interval modulo $m$ by Fourier expansion: Gauss sums have size at most $\sqrt m$ and the normalized interval coefficients have absolute sum $O(\log m)$). The signs at primes through $B$ are all $+1$. For any $n$ whose part $v$ coprime to $W$ is a square the character value is nonnegative; for the other $n$, $\chi_{-m}(n)=(-m/v)$ in Jacobi notation. Inserting $\mu^2(m)=\sum_{d^2\mid m}\mu(d)$, terms with $(d,Wv)>1$ vanish or are absent. For each remaining $d$ the progression in $m/d^2$ has step $W$, and its nonprincipal Jacobi symbol sums to zero on each full period $v$. The absolute error summed over $d$ is therefore
\[
 \ll\sum_{d\le\sqrt{2Z}}\min(v,Z/d^2+1)\ll\sqrt{Zv}.
\]
After division by $|\mathcal M|$ and summation with $1/n$ this costs $O_B(\sqrt{T/Z})=o_B(1)$. Comparing the two means yields some $m$ with $L(1,\chi_{-m})/(m/\varphi(m))\gg\log B$, proving (1).

**Recalibration.** A meaningful general target is a strictly positive lower bound on $\mathscr R_m(Y)/F_m$ for each fixed kernel, not an unnormalized universal share. The order of limits above first selects a fixed $m$ and only then takes $Y$ large; it does not vary $m$ with the Sun input to construct a missing pair. No positive lower bound on the actual coupled prime mass follows.

## A2: Center the exact short-window rate test, then remove all small prime tags

Keep **only** [A060](pass-060.md)'s original $.49$ window, its $A,B,G,T_J,N_J,U$. Thus $A$ consists of squarefree $.103$-rough $P$ with one or two factors and $B$ with three to nine, $G=G_{.080,.127,3}$. The following tests concern this exact $N_A$; they do not import rates from other masks. Write
\[
 a=1+\log(.897/.103),\quad b=\sum_{j=3}^9 V_{j,.103}(1),\quad
 E_J=-\sum_{d>X^{.2399}}\mu(d)\log d\,\langle1_J1_{d\mid Q}\rangle.
\]
Here $V$ is [A052](pass-052.md)'s unordered volume; $2.285786<b<2.287789$. By [A038](pass-038.md)'s derivative calculation on each of the same linear shapes used by A060,
\[
 \frac{T_A N_B-T_B N_A}{U^2}
 = b\,\frac{T_A}U-a\,\frac{T_B}U
   +\frac{T_A E_B-T_B E_A}{U^2}+o(1).
\]
In fact $N_A=aU+E_A+o(U)$ and $N_B=bU+E_B+o(U)$: no $G$ is needed in these two numerators, large prime powers are negligible and the $\log Q$ to $L$ change is $O(1/L)$ relative. Both denominators are $O(U)$ by A060's direct upper price on the respective shapes. Along any sequence with $N_A/U\to0$ one must have
\[
 \liminf\frac{T_A E_B-T_B E_A}{U^2}
 \ \ge\ 3.834(4.747194-2.287789)+4.747194a>24.45.
\]
Indeed $T_B\ge N_B$, and the two tail signs are forced separately. Neither this lower requirement nor A060's $.248$ sufficient rate test is a proved upper bound.

### A centered test paid entirely by actual composites

Let $a_X,b_X$ be [A032](pass-032.md)'s exact $M_c$ for $1_A,1_B$ divided by $I_X/(LW\varphi(W))$, tending to $a,b$. Put $Z=1_A/a_X-1_B/b_X$. Fix $D=X^{.239}$ and $z=X^{c/\log L}$ with a sufficiently small constant $c>0$. On squarefree $Q$ with $P^-(Q)\ge z$ write $\mathcal R=1$, zero otherwise. Then
\[
 \boxed{
 \frac1U\left\langle Z\mathcal R\,1_{Q\ {\rm composite}}
             \sum_{\substack{p\mid Q\\p>D}}\log p\right\rangle
       =\frac{N_B}{b_XU}-\frac{N_A}{a_XU}+o(1) .}
\]
Consequently failure as above requires a **positive** liminf $>2.075$ on the left, since $4.747194/2.287789>2.075$. An upper limsup $\le2.075$ here would suffice for positive $N_A/U$ in liminf. The sum has at most four prime tags, though $Q$ may have further small factors. The larger composite sample is auxiliary; $G$ is not inserted on that side.

Indeed A060's distribution through $X^{.2399}$, with the exact centering of the main terms, gives
\[
 \sum_{d\le D}^{\rm sf}2^{\omega(d)}
    |\langle Z\mathcal R1_{d\mid Q}\rangle|\ll U/L^3.
\]
Here are details. Omit $d$ sharing a prime with $W$ or below $z$. Before enforcing squarefreeness, use adjacent Bonferroni depths near $h=B_0\log L$ for primes below $z$ outside $W$ on each nonnegative shape. Choose $B_0$ sufficiently large, then $cB_0<.0008$. All product moduli are below $X^{.2399}$, with bounded divisor weights since the primes of $d$ and those of the sifting modulus are disjoint by size. Their common local main terms cancel. The cost of the gap between truncations is bounded, relative to the starting model, by
\[
 \prod_{p\le D,\,p\nmid W}(1+2g_*(p))\,
 \frac{(\sum_{p< z,\,p\nmid W} g_*(p))^{h'}}{h'!}
\]
for an integer $h'=B_0\log L+O(1)$. This beats the required log powers by $g_*(p)\ll_m 1/p$ and Stirling. On the rough support the sum of divisor weights per point is at most $3^{O(\log L)}$. For $z\le p\le X^{.05}$, at most $3p^2$ residue pairs modulo $p^2$ give $p^2\mid Q$ as in [A059](pass-059.md), costing $O(X^{.99}/z)$ in the full rectangle after summation. Larger squares cost $O(X^{.95+o(1)})$ by the representation bound. Thus square removal preserves the estimate.

It follows that **all** marked composite projections $1<d\le D$ in this sum cancel to this precision, even with adaptively selected signs: none can tag a prime $Q$. On $d=1$ split $\log Q=\sum_{p\mid Q}\log p$ on the squarefree support. Replacing $\log Q$ by $L$ costs $o(U)$ there since the two unsigned rough counts are $O(U/\log z)$ by the same Bonferroni argument and [A054](pass-054.md)'s local product. Delete all short prime tags using the displayed estimate, then move the prime-$Q$ term to the other side. This proves the box. No estimate for the remaining large tags follows.

**Mutual checks.** A2 checked A1's absolute sieve constant, ramified and unramified factors, character criterion, fixed-wheel averages, Jacobi remainder and order of limits. A1 checked A2's linear-shape distributions, exact normalization, signed derivative, determinant sign and numerical margins, rough square deletion and marked centering. Both approve.

**Milestone 50/100 (+0).** An absolute share can fail for purely local reasons, and the remaining long-prime-tag surplus has not been bounded. No deduction of simultaneous primes on the sparse family or resolution of every input.
