# A034: Long progressions in a successful row, and a simultaneous nested-sieve test

**Joint proposed results.** Keep [A033](pass-033.md)'s squarefree fixed $m>0$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$ and rectangular intervals of lengths $R\ge\sqrt X/L^A$, $H\ge X^{.49}/L^A$. An offset is **successful** if $Q$ is prime, $P$ is squarefree with $\Omega(P)\le3$, $P^-(P)\ge X^{.0808}$, at most one factor at most $X^{.210}$, and $X^{.347}<P^+(P)<X^{.700}$ if there are three. The first result uses the actual successful offsets; the second is a limitation of a specified set of weighted-sieve inequalities, not an assertion about the distribution of these offsets.

## A1: Arbitrarily long fixed progressions inside the prescribed class

Let $W\le L^A$ be squarefree and include every prime through $w=w(X)\to\infty$, and prescribe any $(r,k)\equiv(a,b)\bmod W$ with $((ma^2+b)(ma^2+b^2),W)=1$. Such classes exist, for instance $(0,1)$ on a sufficiently slowly growing primorial. For each fixed integer $t\ge3$, at least $\gg_{m,A,t}R/W$ of these rows each contain
\[
 \gg_{m,A,t} (H/W)^2\big(C(W)/L^2\big)^t,
 \qquad C(W)=W^2/N_{PQ}(W),
\]
distinct length-$t$ arithmetic progressions of **successful offsets** with positive step, in this class and window. Here $N_{PQ}(W)$ counts the joint unit pairs modulo $W$. It is the offsets $k$ in progression, not the values $Q$.

Take any row from A033 (1), so $B_{r,W}\ll1$. Parametrize its allowed $k=b_0+Wx$, $0\le x<M$ with $M=H/W+O(1)$. Choose a prime $N\in[4M,8M]$ and identify $\mathbb Z/N$ with representatives $0,\ldots,N-1$. Set $s_0=t2^{t-1}$, choose $0<\eta<.01/s_0$, and let $D=X^\eta$. Only primes $p\le D^{.05}$ not dividing $W$ are used. For these put
\[
 g_p=\Pr_{x\bmod p}(p\mid P Q),\quad
 h_p=\frac{g_p}{1-g_p},\quad
 \pi_p(x)=\frac{g_p-1_{p\mid PQ}}{1-g_p}.
\]
Use $k=b_0+Wx$ in both forms on the full representatives, even outside the interval. Write $h(d),\pi_d(x)$ for products over squarefree $d$ supported on these primes, including value one at $d=1$. Define
\[
 G=\sum_{d\le D} h(d),\qquad
 \nu(x)=G^{-1}\left(\sum_{d\le D}\pi_d(x)\right)^2 .
\]
By the Markov estimate in [A022 (2)](pass-022.md), the truncation keeps at least half the unrestricted product: $\sum g_p\log p\le .15\log D+O(1)$. The product comparison of A033, now with the prime bound $D^{.05}$, gives $G\gg L^2/(C(W)B_{r,W})$. Also $G\ll L^2/C(W)$: for $p\nmid 2m$, $p\ge5$, the forbidden root count is at most $2+(-m/p)$ even on exceptional rows. The generic survival differs from the two-variable mean by $O(p^{-2})$ in A033; comparing inverse products therefore costs only a bounded factor. The finitely many other primes are eventually all in $W$. All successful $k$ have $\pi_p=h_p$ for every prime used, so $\nu=G$ there. Consequently $f=G\,1_{\{0\le x<M,\ k\ {\rm successful}\}}$ satisfies $0\le f\le\nu$ and $\mathbb E f\gg1$ by A033.

### Checking the linear forms condition

We apply [Conlon–Fox–Zhao, Definition 2.2 and Theorem 2.4](https://arxiv.org/pdf/1305.5440#page=3). The forms $\sum_{i\ne j}(i-j)x_i^{(\omega_i)}$, where $j\in[1,t]$ and $\omega_i\in\{0,1\}$, are nonzero and pairwise independent over every sufficiently large prime: two distinct choices differ in their supports. We must control products on every subfamily of $s\le s_0$ forms.

Since $\pi_p$ takes the values $h_p,-1$,
\[
 \pi_p^2=h_p+(h_p-1)\pi_p,\qquad
 \nu(x)=1+\sum_{1<d\le D^2} \beta_d\pi_d(x),\quad
 |\beta_d|\le 3^{\omega(d)} .
\]
Indeed the constant term in the square is $G$. For prescribed nonconstant support $d$, each of its primes can occur on the left, the right, or on both with coefficient $h_p-1$ of modulus at most one for $p>w$ large enough. Remaining shared primes give a product $h(j)$ summing to at most $G$ for each assignment, even if one drops all restrictions except $j\le D$.

Lift the inputs to $[0,N)^{2t}$ and split into boundedly many polytopes where each canonical output form has a fixed multiple of $N$ subtracted. For each term of the expansion its period in all variables divides $q=\operatorname{lcm}(d_1,\ldots,d_s)\le D^{2s}$. On each polytope the complete average modulo $q$ times its volume proportion suffices up to $O_t(q/N)$ normalized error before coefficients: tile by $q$-cubes and bound the boundary layer at its finitely many faces, using $|\pi_d|\le1$. At most $D^{2s}$ terms and coefficient sizes $D^{o(1)}$ make the total boundary error $O_t(D^{4s+o(1)}/N)=o(1)$.

In each complete average CRT separates primes. At $p\mid q$ a single active form gives mean zero. Two or more active forms give $O_t(p^{-2})$: expand the centered indicators, noting $g_p\le3/p$ and that any pair of forbidden events has probability $g_p^2$ by independence, even for translated forms. The finitely many support patterns per prime and factors of three from the coefficients cost only a constant depending on $t$. Thus all nonconstant contributions in absolute value total at most
\[
 \prod_{p>w}(1+O_t(p^{-2}))-1=o(1)
\]
using positive error bounds. This proves every required linear forms estimate.

The relative theorem gives weighted progression sum $\gg N^2$; zero step costs at most $NG^t=o(N^2)$. All offsets in a counted progression have parameters in $[0,M)$, so their integer second differences have absolute value below $2M<N$ and vanish. Thus the progression lifts without wrap. Reversing if needed loses at most a factor of two. Dividing by $G^t$ proves the bound.

## A2: A single no-two-factor model simultaneously respects nested roughness cuts

The preceding progressions do not settle primality of $P$. On the separate question of how much a different weight can extract, extend [A033](pass-033.md)'s obstruction. Put $\theta=.3232$, $z=.0808$ and use units $.08e^\gamma T_cV_c(X^{.08})$ of [A031](pass-031.md). Retain exactly A033's nonnegative **fictitious** triple measure
\[
 t+u+v=1,\qquad t,u,v\ge z,\qquad d\lambda=c\,dt\,du/(6tuv),\qquad 3<c<3.1
\]
with $c$ as specified there. It continues to meet the following enlarged input system **simultaneously**, without readjustment for different roughness cuts.

Tag ordered distinct factors with exponents $t_i\ge z$, sum $s<\theta$, and now impose any lower cutoff $\rho\ge z$ on the **remaining** factors, which may be larger than some tags. Per $\prod dt_i/t_i$ the linear-sieve lower and upper prices are
\[
 \frac{f((\theta-s)/\rho)}{\rho e^\gamma},\qquad
 \frac{F((\theta-s)/\rho)}{\rho e^\gamma}
\]
by [Matomäki–Zuniga-Alterman, (2.4)–(2.5) and Lemma 2.5](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/weighted-sieves-with-switching/986429394BA969687D48224E177E2F1C). These are the sieve costs on the cofactor after tagging. They include $s=0$ for the unmarked total. As in A033, thresholds may first be fixed on exponent bins bounded away from $\theta$ in total tag size and then refined. This allows least-factor or ordered-factor cuts expressed by such tests; it does not postulate additional joint distribution.

* One tagged exponent $s$ has model intensity $m(s,\rho)=c\log((1-s-\rho)/\rho)/(1-s)$ when $1-s\ge2\rho$, zero otherwise. It satisfies the upper bound because the upper price $2/(\theta-s)$ is unchanged and the intensity only decreases. The lower price is positive only for $\rho<(\theta-s)/2$. There the ratio
\[
 \frac{\log((\theta-s-\rho)/\rho)}{\log((1-s-\rho)/\rho)}
\]
decreases with $\rho$: the positive numerator is smaller and has derivative more negative than the denominator. The lower bound at $\rho=z$ from A033 therefore suffices.
* For two or more tags the upper is unchanged, the intensity cannot increase and the lower remains zero. With two tags, the third exponent is forced by the sum, so the cutoff simply retains or deletes the whole intensity.
* For no tags put $H_0(\rho)=\lambda\{t,u,v\ge\rho\}$. Then $-H_0'(\rho)=m(\rho,\rho)/\rho$ by the three faces of the simplex. Write $L_0,U_0$ for the unmarked lower and upper prices. For $z<\rho<\theta/2$ the linear-sieve delay equations give
\[
 -L_0'(\rho)=\frac{F((\theta-\rho)/\rho)}{\rho^2 e^\gamma},
 \qquad
 -U_0'(\rho)=\frac{f((\theta-\rho)/\rho)}{\rho^2 e^\gamma}.
\]
Thus the one-tag inequalities give $L_0'\le H_0'\le U_0'$. At $\rho=z$ we already have $L_0=H_0\le U_0$, so integration proves both desired bounds. Above $\theta/2$, the lower is zero, upper constant $2/\theta$, and $H_0$ nonincreasing.

This **one** measure therefore respects the signed-test inputs and switched upper prices of A033 even when multiple nested cuts are used together. A proof using only those inequalities cannot force $\Omega(P)\le2$. It need not describe actual prime data and does not address a sharper switched price, marker information beyond level $\theta$, or constraints below $z$.

**Mutual checks.** A2 checked the row-class normalization, Selberg expansion, cyclic lifts and linear forms error budget. A1 checked the simultaneous marker and derivative inequalities, including the range where the lower price vanishes. Both sign the proposed deductions.

**Milestone 50/100 (+0).** This finds structured collections of actual successful offsets, but still allows three-factor partners throughout.
