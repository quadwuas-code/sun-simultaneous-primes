# B191: Actual lower credit and a denominator for rough reflected hits

**R37 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Enclose the actual signed credit from both sides

In [B188 (75)](pass-188.md) keep the true prime rows, $P^-(Q)>n^\epsilon$, and take $n\to\infty$ first. With $\beta=.5-\epsilon^{1/3}$ the lower part $r\le\beta$ satisfies on #003
$$
 \boxed{- .00222<\liminf_{\epsilon\downarrow0}\liminf_n\mathrm{lower}
       \ \le\ \limsup_{\epsilon\downarrow0}\limsup_n\mathrm{lower}<-.00213.} \tag{80}
$$
Consequently **even** $.00250$ on the exact $H_{.420}$ of [B190 (79)](pass-190.md) would suffice for Council 185's $.00110$ upper: $-.00213+.00250+.00072<.00110$. This does not establish that upper or change Council 190's specific $.00231$ test.

### Propagate the moving endpoints, not independent cell errors

Use [B188 (77)](pass-188.md), $a=.08$, $b=.00125$, $\mathcal F=\delta_0+F(t)dt$, $Y$ the [B185](pass-185.md) triangle, and $N$ the density of [B182](pass-182.md). Write $N'$ for the ordinary piecewise derivative, zero below $a$. The renewal and derivative formulas needed for $.48<x<.531$ are
$$
 \begin{aligned}
 xF(x)&=1_{[b,a)}(x)+\int_{x-a}^{x-b}F(u)\,du \qquad (x>0),\\
 xF'(x)&=F(x-b)-F(x-a)-F(x),\\
 V'(x)&=k_0F'(x)+N'(x)+(F*N')(x)+N(a+)F(x-a).
 \end{aligned}
$$
Take $F=0$ on negative inputs. The first identity follows by distinguishing one factor after multiplying by the sum of exponents in the additive exponential. The last term in the third identity is compulsory: $N$ jumps at $a$, whereas the two-mark density is continuous at $2a$. Endpoint choices affect no integrals. Thus this procedure evaluates the same main term as B188, where the two-sided comparison errors tend to zero in the required order, not a new independence assumption on the rows.

With $E=a e^\gamma$, the following are outward bounds:
$$
\begin{array}{c|cc}
 & E\int Y N' & E\int Y V'\,\omega\\\hline
 [.48,.50],\quad\omega=\rho((.5-x)/b)&(.000224,.000227)&(.00236,.00244)\\
 [.48,.531],\quad\omega=1&(.000581,.000585)&(.02924,.02974)
\end{array}
$$
Subtract the first row to get (80). The second row records density integrals only, not prices for the physical high moduli.

**Reproduction.** Use cells $[i/J,(i+1)/J)$, $J=32000$, $A=aJ$, $B=bJ$. Use [handoff 180](handoff-180.md)'s rational interval rules for $N,N'$ with this mesh in both variables, continued down to $a$ as in B188. Use the two possible cells of $2-x-u$ for the hull of $I_2$ over a pair of cells, a single cell at fixed endpoint $u$, the two branches of $h$ separately and the interior limits at jumps. Omit the second mark below $2a$; above use monotonic endpoints for $k_2,k_2'$ in the $x$ variable. Include the whole first cell of $N$ for $N(a+)$. For the logarithm series use 160 terms with $10^{-10}$ added on each side ($|v|\le.883$). Take $.534\le k_0\le.547$ and $1.78107\le e^\gamma\le1.78108$.

Start $F_i^\pm=0$ below $B$. For $i\ge B$ use the minimum for the lower and maximum for the upper, over $j=i,i+1$, of
$$
 \frac{J1_{i<A}+\sum_{h=j-A}^{j-B-1} F_h^\pm}{j}.
$$
Indeed the integrated step bound on the cell is affine, so after division by $x$ it takes extrema at endpoints. For $F*N'$ likewise bound the product by step intervals first; at endpoint $j/J$ sum the products $F_hN'_{j-1-h}/J$ using interval multiplication, then take the hull of the two endpoint results. The integrated lower and upper products interpolate affinely. Insert these into the displayed derivative formulas. For Dickman use B190's lower and B188's upper recursions on mesh $1/1000$ through argument $16$ (replace $100$ by $1000$); take the left grid point for the upper and right for the lower over each argument range. Use endpoint extrema for $Y$. Exact interval operations suffice; one may round each completed density, derivative and renewal step outwards to $10^{-10}$.

## B2. A two-sided denominator on the reflected rough survivors

Use [B190](pass-190.md)'s $H,L,R,W,\eta$ and #003, so [B125](pass-125.md)'s real band is inactive. On its simultaneous legal classes $k\equiv j\pmod r$, $r\le R$, and intervals $I$ of length at least $H/R$, put $M=n-k$ and take **any** set $\mathcal A$ of primes $p\le T=\exp(L^{.119})$ coprime to $2rn(n+1)$. Let $N_0$ count the actual hits with both prime gates and $p\nmid M$ for all $p\in\mathcal A$. Off $O_\eta(XW^{-c_\eta})$ starts, simultaneously even for row-dependent choices,
$$
 \boxed{.09 U_* V_{\mathcal A}\le N_0\le7 U_* V_{\mathcal A},\qquad
 V_{\mathcal A}=\prod_{p\in\mathcal A}(1-\theta_p),\quad
 \theta_p=1/(p-\nu_p(n)).}                                      \tag{B}
$$
Here $U_*$ is B125's original scale, not its hit count. The product is $\gg1/\log T$ by Mertens: at 3 the only free case is $n\equiv1$ and $\nu_3=1$; at $p\ge5$ use $\nu_p\le3$. On hits $M$ is odd and coprime to $n(n+1)$, since any offending odd prime divides $P=n+k$ or $Q=n+k^2$, both larger than $M$. Thus with $r=1$ this includes the **entire** Council 190 roughness requirement, and gives $\gg H/L^{O(1)}$ survivors before requiring a sign.

Write $S=\sum_{p\in\mathcal A}1_{p\mid M}$, $J$ even nearest $(\log L)^2$. Use the two nonnegative polynomials
$$
 F=\sum_{i=0}^J(-1)^i\binom Si,\qquad E=\binom SJ,
 \qquad F-E\le1_{S=0}\le F.
$$
Repeat B125's common-coefficient comparison for each of $F,E$, using their multilinear indicator expansions, **not** a degree-uniform assertion about B125's fixed moments. Here are the costs. The number and absolute coefficient mass of terms are at most $(1+T)^{J+1}=W^{o(1)}$, each term a single progression of modulus $rd\le RT^J\le\exp(L^{.1195})$ eventually. On actual inputs $S\ll L$ so both polynomials are $\exp(O((\log L)^3))$. These costs fit B125's enlarged maximal transfer and its stretched-exponential mesh and edge margins. Recombine before using positivity against the actual linear primes in the first comparison, then retain the common linear long coefficient before summing signs in the second. Each extra lift has relative CRT factor $\prod_{p\mid d}\theta_p$ as there. Even summed absolutely **with** those factors, the coefficient cost is $\le\prod_{p\in\mathcal A}(1+\theta_p)\le L^{O(1)}$, so B125's last-order wheel error remains smaller than every inverse log power. No union over subsets is needed. This gives for each polynomial the B125 bracket with multiplier its independent Bernoulli mean, up to $o(U_* V_{\mathcal A})$ since all additive errors above are negligible on that scale. Under this model $\mathbb E E\le (O(\log L))^J/J!$ is smaller than every inverse log power, and $\mathbb E F=V_{\mathcal A}+O(\mathbb E E)$. Use the lower on $F$ minus the upper on $E$, and the upper on $F$, to get (B). No independence of the actual hits is assumed. The signed extractor debit still has to be paid relative to $N_0$.

**Mutual checks.** B2 independently reproduced the endpoint bounds by floating convolution as a cross-check of the interval recipe, and checked the derivative jump, Dickman orientation and numerical trade. B1 checked the growing Bonferroni degree, CRT factors, small-prime cases, expansion cost and common-coefficient transfer. Internal only. Signed: sun_r37_b1 and sun_r37_b2.
