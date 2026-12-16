# A272: Regrouping primitive conductors and centering both true first-band marks

**R51 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A271](pass-271.md). The two classical comparisons are separate. A1 extends the paid range on a strictly stronger linear test. A2 identifies the exact compensation and first unpaid correlation on the original long candidates, not a saving on that correlation.

## A1. Conductor regrouping through a fixed power and an actual marked dyad

Use [A271](pass-271.md)'s exact signed exterior, $Y=X^{.000039}$, $D=X^{.00001}$, and put $Z=X^{.164}$. Keep the A271 test and **add** the following predicate:
$$
 \frac1{|V_s|}\int_{V_s}\sum_{Y<j\le Z}\sum_{\xi\bmod j}^{*}
 \left|\sum_{\substack{|\gamma_\rho|\le X^{.501}\\
  a_\rho=1-\Re\rho\ge(\log j)/(2L)}}(n+t)^{\rho-1}\right|^2\,dt
 \le X^{-.000010}.                                                   \tag{272.1}
$$
Zeros are of the indicated primitive character. This is not inferred from the smaller test. Repeat A271's [C074 (25)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dd89cc8bf7b8612700f947d6acf83aa5b07a52fe/research/factor-geometry/pass-074.md) calculation on a dyadic conductor block $j\asymp X^u$, taking $u$ in $[.000039,.164]$. The [joint density (1.2)](https://arxiv.org/pdf/1405.6592#page=2) prices each distance bin up to $1/2$ by $X^{c(u)a+o(1)}$, $c(u)=2.401(.501+2u)\le1.990429$. The mean-square saving $(2-c(u))u/2$ exceeds $.0000155$ at both ends, hence throughout by concavity. Beyond $1/2$ the trivial zero count costs $X^{.501+2u-1+o(1)}$. At most $O(X^{1-.000005+o(1)})$ starts fail the added predicate.

**Transfer.** For squarefree $h\le Z$ and coefficients $b_h(x)$ bounded, together with each fixed derivative in $x/X$ on the output support, by $O_i(L^B\tau(h)^B)$ for fixed $B$, one has on these tested rows
$$
 {\cal E}_n\!\left(\sum_{h\mid x} b_h(x)\right)
 =\int_{V_s} W(t)\sum_{h\le Z} b_h(n+t^2)\,
           \mathbb E_{P\bmod h}^{\times} F_h(P)\,dt+O_A(H_s L^{-A}),        \tag{272.2}
$$
setting all excluded coefficients to zero. Here $F_h$ is A271's true Ramanujan residual. Full-width separation persists since $D^2 Z\ll X^{.165}$. Difference the [explicit formula just above (4.2)](https://arxiv.org/pdf/2108.10878#page=9) as in C067 at height $X^{.75}$. By CRT, $\sum_{P\bmod h}^{\times}|F_h(P)|\ll C^{\omega(h)}$; endpoints including proper powers thus cost $X^{.25+.164+o(1)}$. Waves above the stated cut heights ($X^{.51}$ for $j\le Y$, $X^{.501}$ otherwise) are negligible after integration: in $t/H_s$ the phase derivative has size $\asymp |\gamma|H_s/X\gg X^{.001}$, all higher derivatives are bounded by a constant times this, and [C065](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dd89cc8bf7b8612700f947d6acf83aa5b07a52fe/research/factor-geometry/pass-065.md)'s $W$ is smooth and zero near both endpoints. Repeated parts beat the polynomial zero count.

For each primitive $\xi$ of conductor $j$, **group all lifts before taking the discarded norm**. Its coefficient at each $t$ is bounded by
$$
 L^{O(1)}\sum_{h\le Z,\ j\mid h} C_B^{\omega(h)}/h
 \ll L^{O_B(1)} C_B^{\omega(j)}/j ,
$$
by A271's absolute unit means. The sum of squared bounds over all primitive characters is polylogarithmic, by $\varphi(j)\le j$ and the Euler product. Thus the two predicates with Cauchy pay the discarded waves. The retained $j\le Y$ argument of A271 is unchanged, including zeta. For larger $j$, in each conductor and distance bin the summed coefficient times wave amplitude costs $X^{(c(u)-1)a-u+o(1)}\ll X^{-u/2+o(1)}$ since $a\le u/2+O(1/L)$. This proves (272.2). For the unmarked $\mu_{\le Z}*\log$, the [A264](pass-264.md) kernel strip and A271's identical principal-tail argument through $Z$ now give arbitrary log saving. In particular the actual $Y<d\le Z$ slice is paid **on the stronger test**.

**Vaughan check, not a surrogate.** On the support $x>Y$,
$\mu_{>Y}*\log=-\mu_{\le Y}*\mathbf1*\Lambda_{\le Y}+\mu_{>Y}*\mathbf1*\Lambda_{>Y}$
by $\mathbf1*\Lambda=\log$. Take the second term's genuine sector
$$
 \sum_{\substack{Y<d,\ell\le2Y,\ \ell\ {\rm prime}\\(d,\ell)=1,\ d\ell\mid x}}
           \mu(d)\log\ell.
$$
Its exterior is $O_A(H_s L^{-A})$ with the same strip. Indeed (272.2) applies at $h=d\ell$. Write $e_r=\mathbb E^\times c_r(Q)$ and $\rho_d=\prod_{p\mid d}(1+e_p)$. The numerator of the principal residual at this $h$ is
$\sum_{r\mid d,r>D} e_r+e_\ell\rho_d$ since $\ell>D$. For each fixed $\ell$ the first part summed with $\mu(d)/d$ has A271's saving by subtracting two prefixes and inserting $\ell$ among the excluded primes. For the second,
$$
 \sum_{d\le y,\ (d,\ell)=1}\mu(d)\rho_d/d=O(e^{-c\sqrt T})
 \qquad(Y\le y\le2Y,\ T=L/(\log L)^2).
$$
Indeed $\rho_p=p\nu_p/(p-1)=1+\chi_m(p)+O(1/p)$ off $2n(n+1)$, so the series is $1/(\zeta(1+s)L(1+s,\chi_m))$ times a correction of [A262](pass-262.md)'s same weighted absolute norm, allowing also the omitted prime. Split the correction at $\sqrt y$ as there. For the bare product at cutoff $z\ge\sqrt y$, hyperbola at $\sqrt z$ uses A264's harmonic reciprocal estimate and the classical $\sum_{a\le v}\mu(a)/a\ll e^{-c\sqrt{\log v}}$ from the zeta zero-free region. The constant $1/L(1,\chi_m)$ multiplies an exponentially small Möbius sum, and all finite absolute harmonic losses are polynomial in $L$. The large correction tail uses the trivial $O(L^2)$ bound. Finally $|e_\ell|\le C$ and $\sum_{\ell\le2Y}\log\ell/\ell\ll L$ suffice. This pays a real marked sector, not the full signed convolution. In the unmarked decomposition the first unpaid range is $d>Z$; its lower bound and membership of any particular deficient row remain open.

## A2. Exact legal local means for both marks at a sub-rough shift

Use [A271](pass-271.md) without enlarging its selected rows or editing the candidates. For $\sqrt H<|h|<H$, let $F_i(t)=n+(t+ih)^2$ and $P_i(t)=n+t+ih$ for $i=0,1$. The ordered genuine summation is over integers $t,t+h\in V$, weighted by $1-|h|/H$ times
$$
 A_h(t)=\frac{\Theta(P_0)\Theta(P_1)}{\log P_0\log P_1}
 \prod_{i=0}^1 1_{\{F_i\ {\rm squarefree},\ P^-(F_i)>z,\ (F_i,n+1)=1\}}
 \ 1_{\{(P_0F_0,P_1F_1)=1\}} .
$$
In particular odd $h$ contribute zero. At each marked prime $z<p\le2z$, $p>2H$ eventually, let $U=\mathbb F_p\setminus\{-n,-n-h\}$, $R_i=\{t\in U:F_i(t)=0\bmod p\}$, $e_i=1_{p\nmid n+1}\#(R_i\setminus R_{1-i})$. On $t\bmod p^2$ impose $U$, both squarefree tests at $p$, both no-collision tests with $n+1$, and exclusion of $p\mid(F_0,F_1)$. This gives exactly
$$
 D_p=p(p-2-\#(R_0\cup R_1))+(p-1)(e_0+e_1),\qquad
 \pi_{ip}=(p-1)e_i/D_p                                      \tag{272.A2}
$$
legal lifts and respective conditional divisibility probabilities. Indeed all legal roots are simple: for $p\mid n$ the double root forces $P_i=0\bmod p$. Each isolated admissible root loses exactly one lift. The common root, if any, is $-h/2$ and requires $p\mid4n+h^2$. No prime label or coprimality relation has been made independent here.

Except at primes dividing
$$
 2n(n+1)(4n+h^2)\big(n+(n+h)^2\big)\big(n+(n-h)^2\big)
$$
one has $e_0=e_1=r_p=1+(\frac{-n}p)$, and $D_p=p(p-2)-2r_p$. The product is nonzero of polynomial size, hence has $O(1)$ prime divisors above $z$. The exact joint means differ from $r_p/p$ by $O(p^{-2})$ generically and $O(p^{-1})$ on those exceptions. The resulting $O(1/z)$ summed allowance is **larger** than the $\lambda^2$ scale; we keep the unapproximated means.

**The first actual two-prime band.** On this support $g_i=\Lambda(F_i)$ exactly. Expand each $\Lambda(F_i)=\sum_{d\mid F_i}\mu(d)\log(F_i/d)$ before averaging. Two single-prime marks in $(z,2z]$ give a **positive** sign in the product $(K\lambda-g_0)(K\lambda-g_1)$. Put $Z_{ip}=1_{p\mid F_i}-\pi_{ip}$ and $b_{ip}=\log(F_i/p)$. The exact double-mark summand multiplying the displayed physical weight is
$$
 \sum_{p\ne q} b_{0p} b_{1q}
  (Z_{0p} Z_{1q}+\pi_{0p} Z_{1q}+\pi_{1q} Z_{0p}+\pi_{0p}\pi_{1q}).
$$
Here the sum uses ordered primes in that band. If one instead includes $p=q$, its four pieces add to zero **pointwise**: the diagonal product of the uncentered marks is forbidden. On the product of the two legal lift sets for distinct primes all three nonconstant pieces have mean zero by CRT *before* applying the actual prime labels, other candidate filters and varying logarithms. On a single legal lift set the diagonal centered product has mean $-\pi_{0p}\pi_{1p}$ instead.

The complete means alone do not bound the true sum of the three centered terms with $A_h(t)$ and both $b$ factors at $O(H\lambda^2 M/L^7)$ over the selected shell. The constant piece also remains in the exact expansion. No signed comparison or all-start bound is claimed.

**Mutual checks.** A2 checked the endpoint density margins, lift coefficient square sum, primitive cut, marked dyad decomposition and harmonic hyperbola. A1 checked the two excluded units, double and common roots, legal lift count, exact diagonal compensation and actual Möbius signs. Internal checks only. Signed: sun_r51_a1 and sun_r51_a2.
