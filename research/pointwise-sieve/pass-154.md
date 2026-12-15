# B154: Integrated major-arc kernel and relative sieve weights for reflected cubes

**R29. Team B 45/100 (+0) on the two-prime target.** Integrating first enlarges the calibrated arc region on every start, separately identifying the stronger external assumption. For the short reflected sign, the sieve weights admit an averaged replacement on the translated box. Neither result is a pointwise two-prime proof.

## B1. Integrate the frequency error before estimating prime twists

Use [B151 (7)](pass-151.md)'s $F,G,W_A,\kappa$ on the original high half of **every** input. Write
$$
 \mathfrak N(\theta,\sigma)=
 \bigcup_{q\le n^\theta}\ \bigcup_{a\bmod q}^*
 \{\|\alpha-a/q\|\le B_q/n^2\},\qquad B_q=n^\sigma q^{-3/2}.
$$
We obtain
$$
 \boxed{\displaystyle
 W_A^{-1}\int_{\mathfrak N(\theta,\sigma)}F\overline G
     =\kappa+o(1)\quad\text{for}\quad
 \begin{cases}
  (\theta,\sigma)=(.165,.249)&\text{using the original external \#003},\\
  (\theta,\sigma)=(.499,.999)&\text{conditional on the stronger \#384 GRH}.
 \end{cases}}                                                        \tag{12}
$$
The first contains [B153 (10)](pass-153.md). In the second the radius at $q=1$ approaches the inverse length $1/n$ of the offset interval, but the union still has measure $O(n^{-.7515})$. Neither case establishes the signed estimate on the complement.

**Input separation.** The original [#003 statement](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) gives the strip to the right of $\nu=7/8$. Separately, the stronger line uses the [#384 primitive Dirichlet statement](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211) including modulus one, giving $\nu=1/2$. Imprimitive Euler factors have no zeros in $\Re s>0$. [Sutherland's check report](https://math.mit.edu/~drew/erh/index.html) describes the formal checks at **another pin**, 0a7d702ba75d. We inspected the cited statements, not a local kernel replay or independent proof. Nothing here is a claim of either external formalization.

### A kernel bound retaining the rational numerator norm

In B153 the costly step was to integrate $B^{1/2}$ over a frequency interval of length $O(B)$ after taking absolute values. Instead set $B=B_q$, $z=Q/n^2$ and choose B152's smoothed interval cutoff $w(y/n^2)$ with exact integer values. For a row with scaled output $z$ take the Fourier transform in $u=\log(y/n^2)$ of the **integrated** kernel:
$$
 \Psi_B(t,z)=\int_\mathbb R w(e^u)e^{-itu}
                       \int_{-B}^{B}e(v(e^u-z))\,dv\,du.
$$
Then
$$
       \int_\mathbb R\sup_z|\Psi_B(t,z)|\,dt\ll B L,
                 \qquad L=\log n.                                    \tag{13}
$$
For $|t|\le100B$ bound the inner kernel by $\min(2B,1/|e^u-z|)$ and integrate in $u$ on the fixed compact support, giving $O(L)$ uniformly. For $100B<|t|\le n^{50}$ interchange the integrals and use B152's nonstationary-phase estimate to get $O(B/|t|)$. The tail beyond $n^{50}$ is $O(n^{-20})$ by derivatives of the smooth cutoff and $B\le n$.

For a marked gcd $d=(y,q)$ as in B153, use the same unit-character transform at each $t$ on the remaining product. No three marked factors can occur on the weighted support even in the second line: $d\le n^{.499}$ would leave a fourth exponent $>1.49$, impossible; marking all four is excluded by size. The prime-polynomial norm per nonprincipal twist is now $(n^2/d)^\nu n^{o(1)}$ before the kernel, by B152's shifted Perron at $\nu+\epsilon$ for arbitrarily small fixed $\epsilon$. Even repeated blocks fit because $h\nu\ge1$ for $h\ge2$. The power notation allows choosing $\epsilon$ inside the fixed slack.

The $G$ sum in the rational numerator norm at that same $t$ now has row weight $\Psi_B(t,Q/n^2)$; its norm is $\ll n^{1+o(1)}\sup_z|\Psi_B(t,z)|$ by the very same quadratic collision bound. This is why the supremum in (13) is **inside** the integral. Including the $n^{-2}$ from $d\beta$, the nonprincipal aggregate costs
$$
 n^{2\nu-1+o(1)}\sum_{q\le n^\theta}q^{1/2} B_q\sum_{d\mid q}d^{-\nu}
     \ll n^{2\nu-1+\sigma+o(1)}=n^{.999+o(1)}
$$
in both cases. The arcs are disjoint by the spacing $1/(qq')$ and $\sigma+\theta<2$.

### Keep the principal contribution unchanged

The terms of B153's principal inversion with no continuous singleton now cost per row, before the principal coefficient,
$$
            n^{2\nu-2+o(1)}d^{-\nu} B_q
                  \le n^{-.001+o(1)}/d
$$
by (13) and $d\le q$. In mixed terms the previous bounded-variation proof works for these $B_q$ as the integrated sinc kernel still costs only $O(L)$ in absolute integral. The smoothed cutoff versus sharp integer interval in any term with a continuous singleton costs $O(n^{o(1)}/d)$ **before** multiplying by $B_q/n^2$, by the same reciprocal-length estimate. In the purely continuous inversion $B_q\ge n^{.001}$, enough for the same endpoint strips and uniform errors as B153.

We thus reach exactly B153 (11). The weighted progression bound there still applies for any fixed $\theta<1/2$, by [B013](pass-013.md)'s argument with the classical level $\sqrt n/\log^C n$ for every required fixed saving. Alternatively on the GRH line alone, its individual class bound $O_\epsilon(n^{1/2+\epsilon})$ gives total error $n^{.999+o(1)}$ by the divisor estimate in B153. The signed sum on the last marked prime still uses only the original $.90$ estimate. This proves (12).

## B2. Keep the prime-density weights on the six-direction box

The $o(1)$ in [B153](pass-153.md) cannot simply be multiplied by $\log^2 X$. Here is a relative estimate for the exact family of weights generated by the two prime gates. This part is elementary; its use with the sign will still require B153's external inputs.

Put $J=\lfloor L^8\rfloor$, $L=\log X$, $1\le r\le R=\exp(L^{.110})$ and, for $2\le h<J$,
$$
 t=rh,\quad S=\{0,1,-2t,1-2t,-1-2t\},\quad
 D=\operatorname{lcm}(2,2t-1,2t-2,2t),\quad
 B(t)=2t(t^2-1)(4t^2-1).
$$
We use the uniform mean over these $h$. Let $m,k$ run independently on any two progressions of step $r$, each of length at least $X^{.04}$, and $u_i^0,u_i^1$ independently on $[T]$, $T\ge X^{.04}$, for $i\in S\cup\{*\}$. The boxes may depend on $h$. Given a vertex $\omega\in\{0,1\}^6$, abbreviate $u_i=u_i^{\omega_i}$ and define
$$
 m^\omega=m+rD\sum_i u_i,\qquad
 k^\omega=k-r\sum_{s\in S}\frac{D}{s+1}u_s.
$$
The family of forms is
$$
 \begin{aligned}
 Q^\omega&=m^\omega+k^\omega+(k^\omega)^2,\\
 P^\omega&=m^\omega+2k^\omega,\\
 \widetilde P^\omega&=m^\omega+(2-2t)k^\omega+t-t^2.
 \end{aligned}
$$
Retain all 64 quadratic copies. Retain only 32 copies of each linear form, identifying the twins obtained by switching the irrelevant bit $1$ for $P$ and $1-2t$ for $\widetilde P$. This identification is mandatory; an additional copy of the identical form could cost a log.

For fixed sufficiently small $\lambda>0$ let $Z=X^\lambda$, and for $v\ge2$ put
$$
  \nu_v(y)=\prod_{p\le v,\ p\nmid r}\frac{1-1_{p\mid y}}{1-1/p}.
$$
A prime larger than $Z$ has $\nu_Z\sim e^\gamma\lambda L\varphi(r)/r$ uniformly, since $r<Z$ eventually. Take any subfamily $\mathcal F$ of these **distinct** forms and put $V_v=\prod_{\Phi\in\mathcal F}\nu_v(\Phi)$. For each fixed $b\ge2$ we get
$$
 \boxed{\displaystyle
 \mathbb E_h\mathbb E_{m,\mathbf u}
       |\mathbb E_k(V_Z-V_b)|^2
     \ll b^{-1}+\exp(-c/\sqrt\lambda)+o_{\lambda,b}(1) .}              \tag{B}
$$
All constants before the vanishing term are absolute. Also for every fixed $a>0$,
$$
                 \mathbb E_h(\mathbb E_{m,k,\mathbf u} V_Z)^a
                              \ll_a 1.                                \tag{B1}
$$
The conditional averaging in $k$ is important: neither an absolute difference before averaging nor a bounded second moment of a single normalized prime weight is asserted.

### Local factors, including collisions depending on the shift

On expanding (B) there are two independent $k$ variables with the **same** $m,\mathbf u$. Use the same forms for each copy. At each $p\nmid r$ use the local mean $\beta_p$ of the product of the normalized survival indicators requested at that prime (all variables uniform modulo $p$). The number of forms is at most 256. Each is affine with coefficient $r$ in the progression index of $m$, so its root density is $1/p$. At $p\nmid B(t)$ all differences of two distinct forms are nonzero polynomials in the other indices over $\mathbb F_p$:

* Within one $k$ copy, distinct linear slopes differ, and switching a relevant bit changes its linear form with nonzero coefficient. Indeed a translation indexed by $s$ changes the form $n+s'k$ by $rD(s-s')/(s+1)$, and the star has coefficient $rD$. All slope differences and denominators have prime divisors among those of $B(t)$.
* A quadratic differs from a linear form in degree. Two quadratics with a non-star bit switched have a nonzero difference in the coefficient of the $k$ index; for only the star bit the constant-in-$k$ difference is nonzero. Across independent $k$ copies all forms depend nontrivially on their own $k$.

Since the difference has degree at most two, the pair intersection density is $O(1/p^2)$ by first eliminating $m$, then the elementary polynomial zero bound. Thus $\beta_p=1+O(1/p^2)$ at good primes and $0\le\beta_p\le1+C/p$ at the others, with absolute constants, also for mixed cutoff choices.

For $A_h(C)=\prod_{p\mid B(rh),\,p\nmid r}(1+C/p)$ all fixed moments are bounded in the mean over $h$. Indeed absorb the moment into $C$, and for $p>J$ use $\log |B(rh)|=O(L^{.110}+\log J)$, so their product is $1+o(1)$ uniformly. Expand below $J$: a squarefree $d$ with $(d,r)=1$ has at most $5^{\omega(d)}$ roots of $B(rh)=0\bmod d$ (at 2 the trivial bound suffices). The average is bounded by a constant times
$$
 \sum_{d\mid\prod_{p\le J}p}(5C)^{\omega(d)}
                    \left(\frac1{d^2}+\frac1{dJ}\right)\ll_C1 .
$$
The second part is $O_C((\log J)^{5C}/J)$; restricting the first to $d$ with some prime $>b$ gives $O_C(1/b)$. In particular any of the Euler products of the local means changes by $O(1/b)+o(1)$ **in mean absolute value** on dropping its primes $>b$: for good primes use the square-summable errors; for bad primes use $|\beta_p-1|\ll 1/p$ by the union bound and expand the product majorant just used, retaining a large prime.

### Real boxes versus the local model

We justify replacing each relevant box average by its Euler product up to relative error $O(\exp(-c/\sqrt\lambda))$ and additive $O(X^{-.01})$. This works also before averaging in $h$. At each requested prime let $E_p$ be the event that some required form vanishes, of local probability $\alpha_p\le256/p$. Keep all primes through $L^{1/2}$ exactly. Above this split the primes into blocks $(Z^{2^{-j-1}},Z^{2^{-j}}]$ truncated at $L^{1/2}$, $j\ge0$. Each block has $\sum\alpha_p=O(1)$ and local survival bounded below by an absolute positive constant for large $X$, by Mertens. In each use the nonnegative even Bonferroni upper $U_j$ through order $K_j=2\lceil\lambda^{-1/2}\rceil+2j$; write $C_j$ for the unsigned next-order correction. The product is between $\prod U_j-\sum_j C_j\prod_{i\ne j}U_i$ and $\prod U_j$, by telescoping the nonnegative uppers. In the independent model the relative difference costs at most a constant times
$$
             \sum_j C_0^{K_j+1}/(K_j+1)!\ll \exp(-c/\sqrt\lambda)
$$
for a fixed absolute $C_0$ and sufficiently small $\lambda$. This also follows by multiplying the relative upper errors and bounding the resulting product by their exponential. An impossible small-prime event of survival makes both sides zero.

For the genuine boxes every expanded term has period dividing the small primorial times a squarefree product, in total at most
$$
 X^{o(1)+\lambda\sum_j(K_j+1)2^{-j}}=X^{O(\sqrt\lambda)+o(1)}.
$$
There are at most this many products up to a factor $O(1+\log L)$, retaining the small-prime survival as a single periodic function. After parameterizing the progressions by indices, a bounded indicator of period $d$ in each variable differs from its complete mean by $O(d X^{-.04})$ by tiling the independent boxes. Thus all rounding errors together, even after the $O(L^{256})$ normalization, are $O(X^{-.01})$ on taking $\lambda$ sufficiently small. CRT gives precisely the independent-model averages. This proves the replacement.

Now (B1) follows from the $A_h$ moments. For (B) each of the full-full, full-short and short-short terms has the same product through $b$, because both $k$ copies request exactly the same tests there. These terms cancel with coefficients $1,-2,1$; the tail and replacement bounds give (B). The surviving $\mathbb E_k V_b$ is a bounded function periodic in $m,\mathbf u$ modulo the primorial through $b$, regardless of the finite $k$ interval. In particular it admits the fixed-residue restrictions in B153. This is an estimate on the **weights**, not yet a conclusion about the hit denominator or its signed count.

**Mutual checks.** B2 checked both source scopes, the distinct verification pin, the integrated-kernel supremum, the marked product and the two exponent budgets in B1. B1 checked the slopes, identified twins, independent offset copies, shift moments, CRT truncation and small-prime cancellation in B2. Internal review only. Signed: sun_r29_b1 and sun_r29_b2.
