# A021: Sparse square-kernel rows, a linear asymptotic and a quadratic obstruction

**Sample.** Take a positive squarefree kernel $m$, $X< n=mr^2\le2X$ with positive integral $r$, $R_m=\#\{r\}\asymp\sqrt{X/m}$, $H=\lfloor X^{.49}\rfloor$, $L=\log X$. Use [A016](pass-016.md)'s $\Theta,\Psi,C_w$ with inclusive $w=\exp(L^{.1})$, $D=\exp(L^{.2})$. We treat the **same** samples for every fixed kernel; explicit uniform ranges differ below. These are proposed deductions, not claims of novelty.

## A1. Corrected prime progression control on the sparse sample

Uniformly for each $m\le X^{.12}$ one has
\[
 \frac1{R_m H}\sum_{r}\sum_{d\le D} 2^{\omega(d)} E_d(mr^2)
 \ll \exp(-c L^{1/4}), \tag{1}
\]
where $E_d(x)$ is [A016 (A)](pass-016.md)'s maximum absolute progression error for the linear prime in $(x,x+H]$, **retaining** [A012 (1)](pass-012.md)'s integral correction for the possible Page zero with conductor $q\mid d$. In particular, for some $b>0$ outside $O(R_m\exp(-L^b))$ rows,
\[
 M_n:=\sum_{k\le H,\ k\ge1}\Theta(n+k)\Psi(n+k^2)
       =(1+o(1))H C_w(n).\tag{2}
\]
This is genuine primality on the linear side and a **plain model** on the quadratic side. The $o(1)$ includes the possible average linear sign, not a claim of a stretched rate to the unsigned product.

**Proof.** Take common height $T=X^{.511}$ in [A017](pass-017.md)'s explicit formula. Its truncation costs $O(X^{-.001} L^2)$ after normalization; proper powers in such windows cost $O(L^2/H)$ by spacing. Work per primitive character, the relevant multiplicities, discretizations and weights costing at most $\exp(O(L^{.2}))$. With $a=1-\Re\rho$ the unremoved zeros with $a\le.00004$ cost $O(\exp(-c L^{1/4}))$ pointwise by A016. For $.00004\le a\le.12$ the count exponent from [Chen, Gupta and Li (1.5)](https://arxiv.org/pdf/2507.08296v2#page=2) is at most
\[
 (.511)\frac{3a}{2-3a}+o(1)\le .935a+o(1).
\]
Against $X^{-a}$ this still saves a power pointwise. As in A017 take fixed sufficiently narrow bins, counting at the larger $a$ endpoint and weighting at the smaller.

For the **remaining** zeros use [A017 (4)](pass-017.md) on the full shell enlarged to $(X,3X]$, where unit-height clustering costs only logarithms. The normalized mean square of this part is $\ll X^{-.097}$: the same source's Theorem 1.2 for $T$-smooth moduli gives exponent
\[
 (-2+.511\cdot30/13)a\le-.09849
\]
through $.12\le a\le.49$, prior to bin and subpower costs. For $a\ge.49$ use $.511-.98$ by trivial counts. The upper bound $-.09849$ rounds toward zero. The estimate is applied to the integrated explicit-formula contributions before taking absolute values, as in A017.

For each $mr^2$ average over real shifts in $[0,X^{.48}]$. Prime sums and corrected main terms change by at most $O(X^{.48}L)$ per class, hence save a power after normalization, and the shift intervals are disjoint because the gaps exceed $\sqrt X$. Thus passing the *bulk square only* to the shifted sample costs
\[
 O(X/(R_m X^{.48}))=O(X^{.08}).
\]
Cauchy gives a power saving there. The pointwise terms pay no spacing loss. This proves (1). Applying [A012](pass-012.md)'s adjacent Bonferroni orders with no prescribed progression now proves (2) by Markov and $C_w(n)\gg L^{-.1}$. Indeed the error sum is covered by (1) even after multiplying by $w\,W/\varphi(W)$, and the deterministic tail saves $\exp(-c L^{.05}\log L)$ before polylog factors. When $q>w$ the omitted linear correction costs $L^{O(1)}/\sqrt q$ after division by $H$. When $q\le w$ the legal average of the linear character is at most $2/(p-3)$ in magnitude for $p$ the largest prime of $q$, as in A012. This $p$ tends to infinity if such a conductor occurs, by primitive real conductor structure and the shrinking Page strip.

## A2. One artificial label deletes this entire offset range, even for moving kernels

Put
\[
 F=\{u=ms^2:\ m\text{ squarefree},\ m\le u^{.005},\ s\ge1\},\qquad
 E=\{u+j^2:u\in F,\ 1\le j\le u^{.49}\}.
\]
Use [A013](pass-013.md)'s $\Theta^\dagger,\Lambda^\dagger$ on **both** forms at all scales (erase primes in $E$, retaining proper powers). Then every sample above with $m\le X^{.005}$ loses every labeled pair up to $H$, including eventually every fixed $m$. This does not assert loss through $k=n$.

For $I=(y,y+h]$, $y\asymp Y$, $Y^{.49}\ll h\le Y$, any contributing $u$ is comparable with $Y$. For each kernel the contributing $|u-y|\le h$ cost
$O((1+h/\sqrt Y)\min(\sqrt h,Y^{.49}))$.
For $y-u\asymp d$ with $h\le d\ll Y^{.98}$ the cost is
$O((1+d/\sqrt Y)(1+h/\sqrt d))$ by spacing and square differences. Dyadic summation gives $\ll \sqrt h+Y^{.48}+hY^{-.01}\ll hY^{-.01}$ per kernel. Thus
\[
 |E\cap I|\ll hY^{-.005}
\]
after the kernel sum. The full mass below $Y$ is $O(Y^{.995})$ by summing shells.

Consequently even pointwise linear windows of the length used here lose only $O(HX^{-.005})$ labels before subpower weights, preserving (1) and (2). A013's additive large sieve (2), cube estimate and translation arguments preserve the corresponding aggregate progression, Gowers and averaged pair controls, including [A019](pass-019.md) blocks: each fixed offset translates such a block within a comparable shell. Even a single $n\asymp X$ outside $F$ loses $O(X^{.485+o(1)})$ quadratic hits through $H$: $|u-n|\ll X^{.98}$ permits $O((1+X^{.48})X^{.005})$ marked starts and each gives $(k-j)(k+j)=u-n\ne0$ with $X^{o(1)}$ choices.

For $Q=k^2+mr^2$ coprime to the field discriminant, the corresponding imaginary quadratic character is $+1$ on $Q$ by even inert valuations. Deleting labels preserves that support condition, **not** marginal mass on the norm family or the true von Mangoldt divisor identity. The construction does not cover $H=\sqrt X$. It is no evidence of a genuine bad row.

**Mutual checks.** A2 checked the density exponents, disjointness and shift cost in (1), and the Page average. A1 checked the interval and unmarked overlap estimates, including the moving-kernel loss.

**Milestone 50/100 (+0).** Sparse linear information is nonvacuous; no sparse coupled-prime transfer or pointwise success follows.
