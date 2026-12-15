# B060: Near-linear genuine pairs on almost all inputs, and a pointwise suppression bound

**45/100 (+0).** Both workers cross-checked both parts. These are proposed internal deductions, not an independent verification of the underlying preprints. B1 is unconditional with an ineffective threshold. B2 tests a possible Page zero and makes no claim that it occurs. Neither supplies a witness for all inputs or a lower bound on the actual pair-free exceptional set.

## B1. Move the near-linear estimate back to the actual input

This is an unconditional, ineffective proposed deduction. Use $L=\log Y$, $D=L^{800}$, $R=L^{1700}$, $H=\lfloor Y/R\rfloor$, and [B059](pass-059.md)'s smooth $W,W_0$ with this new $H$. Define
$$
 M_A(x)=\sum_{d\le A}\frac{\mu(d)c_d(x)}{\varphi(d)},\qquad
 C_R(n)=\prod_{s\le R}\frac{1-\nu_n(s)/s}{(1-1/s)^2},
$$
where $c_d$ is Ramanujan's sum and $\nu_n(s)$ counts roots of $(n+k)(n+k^2)$ modulo prime $s$. We get
$$
 \sum_{Y<n\le2Y}\left|\sum_k W(k/H)\Theta(n+k)\Theta(n+k^2)-W_0 C_R(n)\right|
 \ll_W YH L^{-10}.                                             \tag{1}
$$
Since [B001](pass-001.md) and Mertens give $C_R(n)\gg1/\log R$, all but $O(Y/L^9)$ inputs have $\gg H/(L^2\log L)$ **genuine pairs at that input**. This differs from [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0711b780bc336a5429640c0dade4f4ef55e5aed2/research/almost-all/pass-011.md)'s stronger exceptional count at short offsets. It does not guarantee any success within A011's exceptional set or at high-half offsets. The large exponents are for proof slack, not a practical crossover.

### Linear replacement with an arbitrary input sign

For any $|b_n|\le1$ supported on this shell and $f=\Theta-M_D$ we claim
$$
 \left|\sum_{n,k} b_n W(k/H) f(n+k)\Theta(n+k^2)\right|\ll_W YH L^{-11}.     \tag{2}
$$
Split $f$ into $\Theta-\Psi$ and $\Psi-M_D$ at [A001](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0711b780bc336a5429640c0dade4f4ef55e5aed2/research/almost-all/pass-001.md)'s Cramér product $\Psi(x)=\prod_{s<z}(1-c_s(x)/(s-1))$, $z=\exp((\log(4Y))^{.1})$. Here and below round $4Y$ to an integer if needed. Write $g$ for either difference.

Cauchy in $m=n+k^2$ costs $O(H\sqrt L)$ times the square root of
$$
 \sum_m\left|\sum_k W(k/H)b_{m-k^2}g(m-k^2+k)\right|^2.
$$
The diagonal is $O_W(YH L^2)$: on intervals of length $Y$ at positive arguments of size $O(Y)$, $\Psi\ll L^{.11}$ and $\mathbb E|M_D|^{16}\ll(\log D)^{O(1)}$. Indeed expand the sixteenth power of the absolute-term majorant. For each prime in the lcm, its local expectation for any nonempty choice of slots is at most $2/s$ since $|c_s|/(s-1)\le1$ with mean $2/s$. The total incomplete-period cost is $O(D^{32}/Y)$.

Off diagonal take $k'=k-r$, $1\le r\ll R$ by the shell. With $n'=n+2rk-r^2$, $p=n+k$, $p'=n'+k-r$, the summands up to conjugation are
$$
 W(k/H)W((k-r)/H)b_n\overline{b_{n'}}g(p)g(p').
$$
We bound their sum by $O_W(YH L^{-26})$ **for each** $r$. The resulting $O_W(Y^2 L^{-26})$ square-sum bound proves (2).

* For $g=\Theta-\Psi$ use the arbitrary log saving in $U^3[4Y]$ from [Kravitz–Woo–Xu, proof of Theorem 3.1](https://arxiv.org/pdf/2512.03292#page=11) as in A001; removing proper powers costs a power saving by trivial cube counting. Work in a prime cyclic group of order between $100Y$ and $200Y$. Use zero extensions and expand the smooth $k$ weight in Fourier series at $\ell^1$ cost $O_W(L)$ by bounded variation. There is no wrap in the supported expressions since $rH\ll Y$ (indeed $2Hr\le Y$ when contributing). The four forms have pairwise independent linear parts. Three Cauchy steps along the kernels of $n,n',p'$ bound the normalized correlation by $\|g\|_{U^3}$ times the other suprema; a linear Fourier phase can be absorbed into the first two factors. The cube sum on zero extension agrees before normalization. Arbitrary log savings cover the full group area $O(Y^2)$ instead of $YH$ and the remaining factors.
* For $g=\Psi-M_D$ we need a **local** calculation to avoid paying the ratio $Y/H$. Clip the second $g(p')$ at height $L^{10}$; the discarded part costs $O(YH L^{-60})$ by Cauchy, the sixteenth moment above and variation of $n$ at fixed $k$ (extend $g$ by the same formula on all positive arguments). Normalize the clipped factor by $L^{10}$. In the $n,k$ rectangle of side lengths $Y,H$, apply three Cauchy steps averaging translations by $j(0,1),j(-2r,1),j(-2r-1,1)$ respectively, each $1\le j\le J=\lfloor\sqrt Y\rfloor$. The eighth power of the normalized average is bounded up to a $W$ constant by
$$
 \left|\mathbb E_{n,k,j_i,j'_i}
 \prod_{\omega\in\{0,1\}^3} g\!\left(n+k+\sum_i\omega_i a_i(j_i-j'_i)\right)\right|+Y^{-1/2+o(1)},
 \qquad a=(1,1-2r,-2r).
$$
Indeed at each step translate the whole average, leave out the factor invariant in that direction by Cauchy, and expand the square with two independent translations. Shift one back before the next step. The rectangle changes by relative $O(RJ/Y+J/H)$ and smooth weights change by $O_W(J/H)$; retain the smooth weight through the first Cauchy step as a bounded outside factor after freezing it. All pointwise costs here are fixed log powers. The shell masks are translated exactly, never assumed smooth.

This cube average equals its independent complete-residue model at $s<z$ up to any inverse log power. To verify, truncate each $\Psi$ by inclusion-exclusion at even depth near $L^{.12}$, with the next elementary symmetric sum bounding the pointwise error after the usual Mertens normalization. Products including errors are controlled by telescoping or sandwiching using the nonnegative upper polynomials. In the complete model an error slot costs $\ll L^{O(1)}(O(\log L))^{h+1}/(h+1)!$ at depth $h$: bound the other exact $\Psi$ and $M_D$ slots trivially, and for multiple errors use Hölder with fixed moments. Explicitly for a single vertex the number $N$ of dividing primes below $z$ has $\mathbb E A^N\le L^{O_A(1)}$ for each fixed $A$ by independence. Thus $\binom N{h+1}^8\le 2^{8N}\mathbf1_{N>h}$ has expectation $\le2^{-h}L^{O(1)}$, enough in place of a factorial bound. Each expanded product has $Y^{o(1)}$ terms of modulus $Y^{o(1)}$ since $z^{O(h)}=Y^{o(1)}$; completing the independent variables costs $Y^{-1/2+o(1)}$.

In that model each $g$ expands exactly over squarefree divisors $d>D$ of the primorial, with local terms $-c_s/(s-1)$. A prime assigned to one vertex only has mean zero. At $s\nmid 2r(2r-1)$ any two vertices are independent uniform residues, so a nonempty local expectation is bounded by $4/s^2$ in absolute value using two factors; at bad primes use $2/s$. Insert Rankin's factor $(d_{\boldsymbol0}/D)^{1/2}$ at one vertex. Summing absolute local expectations over all assignments therefore costs
$$
 \ll D^{-1/2}\prod_{s\mid 2r(2r-1)}(1+O(1/\sqrt s))
 \le D^{-1/2} L^{o(1)},
$$
since the sum of reciprocal square roots over these primes is $O(\sqrt{\log(2R)})$. Taking eighth roots and restoring $L^{10}$ proves the needed bound. This use of local cubes is what permits $R$ much larger than $D$.

### Quadratic replacement and the local product

Expand $M_D(n+k)$ into additive characters, at total coefficient cost $\le D$. For each frequency apply [B059](pass-059.md)'s arc argument with $B$ now the sum on the **inputs** $n$ weighted by $b_n$ and that linear twist, and $T$ the quadratic sum on $k^2$ with the same linear twist in $k$. Its bound is uniform in the twist: in Poisson shift the dual index by the twist times $q$ and keep the bounded number nearest it. With $R=L^{1700}$ and $H=\lfloor Y/R\rfloor$, the large-denominator and far-arc cost per frequency is $O_W(YHL/\sqrt R)$ as there; the small-denominator expenditure can be made $O_W(YHL^{-1000})$ by the same short AP theorem. The extended main integrals now give $M_R(n+k^2)$ by orthogonality. All errors summed are $O_W(YHL^{-11})$.

In the product $M_D(n+k)M_R(n+k^2)$ take complete $k$ means termwise as in B059, with log-power total cost per input. At each prime a linear-only slot has zero mean, so only $d\mid e$ survive for the linear and quadratic moduli $d,e$. Allowing all squarefree $d\mid e$ on primes $\le R$ gives exactly $C_R(n)$. Each local term with $s\mid e$ is $O(1/s)$ uniformly (use the at most two quadratic roots). Its mean over $n\bmod s$ is zero for the quadratic-only term and $O(1/s^2)$ for the joint term: the two forbidden classes coincide only at $k^2\equiv k\bmod s$. Missing terms require $e>D$. Above $e>Y^{.1}$ their absolute sum is negligible by B059's Rankin bound. Up to that cutoff their mean square over the shell is
$$
 \ll D^{-1/2}+Y^{-.8+o(1)}:
$$
expand in two copies, insert $(e/D)^{1/2}$ in the absolute complete-mean bound for the first copy, and use $O(1/s^2)$ at every prime of the union before the Rankin factor, by averaging a singleton copy or trivially bounding both. Incomplete periods cost $O(ee')$ before multiplying by the two $e^{-1+o(1)},(e')^{-1+o(1)}$ bounds. Thus the tail is negligible in mean absolute deviation. Taking the signs $b_n$ of the actual errors proves (1).

## B2. An upper on the suppressed scale at individual inputs; simultaneous membership in both low-count sets

Use [B056](pass-056.md)'s hypothetical Page character $\chi$ of conductor $w\le\exp(L^{.30})$, $L=\log Y$, $t=Y^{\beta-1}$, $\Delta=1-t^2$. For some absolute $C$ and **every** $Y<n\le2Y$ except at most one squarefree kernel,
$$
 \#\{n/2<k\le n: Q=k^2+n\ \mathrm{prime},\ \chi(Q)=+1\}
 \ll \Delta Y L^C.                                                   \tag{B}
$$
In particular if $w\mid n$ this bounds **all** high-half prime $Q$, without any restriction on $p$. This is a one-sided upper. The character and closeness are not asserted.

**Consequence.** In [B059](pass-059.md) B2's smaller, closer zero regime, the number of distinct shared inputs there improves to $\gg|\mathcal N|/L^{C'}$ for some fixed $C'$, **all also in $E_B$**. Indeed on multiples, (B) implies $S_n\ll Y\Delta L^{C+1}$ and $C_n\ll Y\Delta L^C=o(H_n/L)$ as $\Delta\le2\exp(-5L^{3b})$. The exceptional kernel costs $O(\sqrt Y)$ inputs, negligible even after trivial weighting by $O(YL)$ against B059's retained $.026\Delta Z_*$ mass since $\Delta\ge Y^{-o(1)}$ by B056. Divide that remaining mass by the new cap and use $Z_*\gg|\mathcal N|Y/L$. Thus we have $E_A\cap E_B$, **positive** short pairs, separate forward P2 offsets and $S_n^+>.025\Delta H_n$ on the very same starts. This need not give a common high-half prime pair and these starts are not in $F_H$.

### Why (B) holds: count a nonnegative divisor sum

Write $\rho(d)=\#\{u\bmod d:u^2+n\equiv0\bmod d\}$. We use
$$
 \sum_{d\le 20Y^2}\rho(d)/d\ll L^{O(1)},\qquad
 \sum_{d\le x}\chi(d)\rho(d)/d\ll \Delta L^{O(1)}+Y^{-.009}
 \quad(Y^{.9}\le x\le 20Y^2).                                    \tag{3}
$$
The first follows from $\rho(s^j)\le4s^{\lfloor j/2\rfloor}$ at prime powers by valuation and unit root counts. For the second let $\psi(d)=\chi(d)(\frac{-n}{d})$ on odd $d$, zero on even $d$, a character modulo $4nw$. Omit the kernel for which this is principal, if any: the primitive quadratic character of $\mathbb Q(\sqrt{-n})$ determines the squarefree kernel uniquely. Factor the coefficients $\chi\rho=\chi*\psi*h$ by Dirichlet convolution. Away from $2n$ the local series of $h$ is $1-\chi(s)^2s^{-2z}$ at argument $z$ by the two possible unit root counts. At $s\mid 2n$ the absolute series at $\sigma=.9$ is $1+O(s^{-.8})$ by the same prime-power bound. Hence $\sum|h(j)|/j^{.9}\le Y^{o(1)}$ (sum $s^{-.8}$ over $O(L)$ primes), and at $1$ the absolute sum is $\ll L^{O(1)}$.

Truncate $j\le Y^{.1}$ at cost $Y^{-.01+o(1)}$, including the two harmonic sums. For $T=x/j\ge Y^{.8}$,
$$
 \sum_{uv\le T}\frac{\chi(u)\psi(v)}{uv}=L(1,\chi)L(1,\psi)+O(Y^{-.09}).
$$
Indeed split the hyperbola at $U=Y^{.1},V=T/U$, summing the long variable first in each piece and subtracting the rectangle. Character partial sums are bounded by $w$ and $Y^{1/2+o(1)}$ respectively by periodicity and Pólya–Vinogradov (or complete the primitive character by its Gauss sum and use inclusion-exclusion at omitted primes). Thus the tails cost $O((w/U+Y^{1/2+o(1)}/V)L)$. Also $L(1,\psi)\ll L$, and $L(1,\chi)\ll\Delta L^{O(1)}$: when $1-\beta\le1/L$ use $L(\beta,\chi)=0$ and the derivative bound $O(\log^2(2w))$ from partial summation at $w$ and periodicity, otherwise $\Delta\gg1$. This proves (3).

For every positive integer $m$, $\lambda_\chi(m)=\sum_{d\mid m}\chi(d)\ge0$ by prime powers, and it equals two at the primes in (B). Majorize by its sum over $k$ with a fixed nonnegative smooth weight $W(k/Y)$ supported in $(1/3,3)$, at least one on $[1/2,2]$. Take a smooth nonincreasing $V$ equal to one up to 1 and zero past 2, and $D=Y^{1.02}$. The part weighted by $V(d/D)$ equals
$$
 Y\int W\,\sum_d \frac{\chi(d)\rho(d)}d V(d/D)+O(Y^{.99})               \tag{4}
$$
by the smooth-root argument below. Its main term is acceptable by (3) and partial summation.

For the complement write $a=Q/d\le10Y^{.98}$, $a=ej$ where $e$ is supported on primes of $w$ and $(j,w)=1$. At $a\mid Q$ one has $\chi(Q/a)=\chi(j)\chi(Q/e)$. Let $\theta_e$ be the mean of $\mathbf1_{e\mid Q}\chi(Q/e)$ over $k\bmod ew$, of modulus at most $\rho(e)/e$. CRT with the roots modulo $j$ gives the complementary sum as
$$
 Y\int W(u)\sum_e\theta_e\sum_j\frac{\chi(j)\rho(j)}j
  \left(1-V\!\left(\frac{Y^2u^2+n}{ejD}\right)\right)du
 +O(Y^{.98+o(1)}).
$$
The integrand has bounded variation in $u$ per term, and rounding costs $O(w\rho(a))$ per $a$. For $e\le Y^{.04}$ the $j$ cutoff is $\gg Y^{.94}$, so (3) applies by partial summation, and $\sum_e|\theta_e|\ll L^{O(1)}$ over these terms. The larger $e$ cost $O(Y^{1-.004+o(1)})$ by $\sum_{e\mid w^\infty}\rho(e)/e^{.9}\le Y^{o(1)}$ and (3)'s absolute bound. This completes (B) given (4), since $\Delta\ge Y^{-o(1)}$.

### Smooth roots with the character on the modulus

We give the adaptation because an untwisted discrepancy theorem alone would not suffice. We use [Grimmelt–Merikoski, Theorem 2.1 and Sections 3 and 5](https://arxiv.org/pdf/2505.00493#page=8) (GM), with ordinary Hecke index one and Selberg's $\theta\le1/4$. The following is our deduction, not their stated Type I theorem.

For $d\le Y^{.98}$ ordinary residue rounding summed by (3) suffices. Use a smooth dyadic partition so the remaining blocks have $d\asymp K$, $Y^{.98}\ll K\ll Y^{1.02}$, smooth weights $G(d/K)$ with bounded derivatives. Compare the two sums
$$
 \sum_d \chi(d)G(d/K)\sum_{k^2+n\equiv0\bmod d}
 \frac YB W(k/B),\qquad B=Y,\ Y^{1.05}.
$$
At the longer length smooth Poisson gives the main term of (4) on the block with negligible error, since $B/d\gg Y^{.03}$. For the difference follow GM Section 5 with matrices $M=\left(\begin{smallmatrix}a&k\\k&d\end{smallmatrix}\right)$ positive definite integral, $\det M=n$. The key fact is **$\chi(d)$ is constant on each $\Gamma_0(w)$ orbit**: the bottom-right entry after conjugation $M\mapsto\gamma M\gamma^t$ is $d\gamma_{22}^2\bmod w$, with $\gamma_{22}$ a unit. No coprimality of $n,w$ is needed.

Choose one representative $g$ per orbit, $gg^t=M/\sqrt n$. Use the sum of evaluations at these $g$ weighted by $\chi(d)$ divided by the orbit stabilizer order as the second functional $\alpha$, and evaluation at the identity as the first. This parametrizes all matrices exactly by orbit-stabilizer, as the test is right rotation invariant. In upper half-plane coordinates $x=k/d,\ y=\sqrt n/d$, the test function is
$$
 F_B=G(\sqrt n/(Ky))\,(Y/B)W(x\sqrt n/(By)).
$$
Its Haar integral is independent of $B$ by rescaling $x$. Thus the difference uses only the two discrepancies $\Delta_w F_B$ of GM. Up to a bounded smooth partition use their scales $\mathcal X\asymp B/K,\ \mathcal Y\asymp\sqrt n/K$; all rescaled derivatives are bounded. Take $Z_1=Z_2=1$, $Z_0=1+\mathcal X/\mathcal Y\ll Y^{.55}$.

For clarity, both kernel bounds can be checked directly. The identity kernel costs $O(1+\mathcal X+\mathcal X^{-1})\ll Y^{.07}$ by counting integral matrices in $u_{\mathcal X}\le1$ (diagonals bounded and off-diagonals $O(\mathcal X),O(1/\mathcal X)$). For the second, discard signs in the nonnegative unit-radius kernel. Its lifted points are integral forms of determinant $n$; stabilizers cancel in the target sum. Each fixed source sees $O(\sqrt n L^{O(1)})$ such forms: move the source by a unimodular transformation to the standard reduced region, where $y\gg1, |x|\le1/2$. Targets in bounded hyperbolic distance have $d'\asymp d$, $|k'|\ll\sqrt n$. Their count is $\ll\sum_{d'\asymp d}\rho(d')(1+\sqrt n/d')$ as required by (3). Likewise there are $\ll\sqrt n L^{O(1)}$ reduced forms and hence $Y^{1/2+o(1)}$ source orbits even after multiplying by $[\mathrm{SL}_2(\mathbb Z):\Gamma_0(w)]\le w^{O(1)}$. Thus the second kernel costs $Y^{1+o(1)}$. The subtracted constant kernels also fit by bounded volume of the unit-radius supports (conjugation preserves Haar measure), and the same orbit count.

GM Theorem 2.1 now bounds each discrepancy by
$$
 Y^{o(1)}(Y^{.55})^{1/2+1/4}(Y^{.07}Y)^{1/2}
 =Y^{.9475+o(1)}.
$$
This proves (4) after summing the blocks. No uniform estimate on a sparse pair-free subset has been inferred from a total mass.

Joint B1/B2 signoff. Stop at 060 for council and handoff.
