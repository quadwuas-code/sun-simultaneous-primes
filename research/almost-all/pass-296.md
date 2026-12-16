# A296: A middle short divisor range and exact marked native spatial means

**R53 Persistent. A 50/100 (+0) on genuine same-offset primes for every start.** [A295](pass-295.md), [Council 290](handoff-290.md). Classical. Each part keeps its own actual rows. No simultaneous pair at a prescribed unresolved start is certified.

## A1. Only a middle divisor arity remains in the joint small-third-prime return

On the same [A291](pass-291.md) guarded short rows use
$$
 (\delta,b_0,\gamma,\kappa,\sigma,\tau)=
 (.49,1.5,.60,1.66,.60,2.70)
 \quad\text{or}\quad
 (.98,1,1.20,.83,.46,1.70)
$$
respectively, the latter only with A290's tested $(5,2)$ profile. Set $D=\exp(\gamma\ell^3\log\ell)$. In the actual $D_n^*$ sum on $k\in\mathcal I_n$ with first primes $t<a<b<c\le D$ write $E=abc$. Then
$$
 \sum_k a_k A_Z(x)=
 \sum_k a_k\!\!\sum_{\substack{d\mid x/E,\ Z/E<d\le Z\\
                        \sigma\ell<\omega(d)<\tau\ell}}
    \mu(d) A_{Z/d}(E)+o(M_n).                                         \tag{296.1}
$$
The outer sums here have exactly this third-prime cut. Every surviving term needs $\Omega(x)>\sigma\ell+4$ since $x/(Ed)>1$. The genuine five-factor charge disappears **jointly** with specified higher terms, not by itself.

**Divisor prices.** Expand as in [A293](pass-293.md). For $j=\omega(d)$ use squarefree marks with $P^-(d)>c$ and write $\theta(d)=-A_{Z/d}(E)$, the very same four bands. The $j=1$ result is A293 with the smaller third-prime cut (its proof is uniform on restrictions of $E$). For $j\ge10\ell$ even the unrestricted marked upper with absolute coefficients costs $o(M_n)$ by (277.1) through $R$: $|\theta|\le2$, and
$\sum_{\omega(d)=j}g_d\le S^j/j!$ on squarefree $d\le4X$ with $S=\sum_{q\le4X,\ q\ {\rm prime}}g_q\le (b_0+o(1))\ell$ by [A290](pass-290.md). This geometric tail is $\le L^{-8+o(1)}$ by Stirling.

For $2\le j<10\ell$ outside the middle interval, distinguish a prime $q\mid d$ with smooth share
$$
 \frac{\psi(j\log q/L)}{\sum_{p\mid d}\psi(j\log p/L)},
$$
where $0\le\psi\le1$ is smooth, zero through $1/4$ and one from $1/3$. The shares sum to one; the denominator is at least one since $d>X^{.49}$. For fixed $d'=d/q$, the weighted $q$ law of [A278](pass-278.md) applies since a nonzero share needs $q>\exp(L/(4j))$. Removing primes dividing $d'$ costs $O(j\exp(-L/(4j)))$. In $u=\log(Ed/Z)$ the continuous density is the share divided by $\log q$, with second derivative $O((j/L)^3)$ by the smooth cut and denominator bound. Partial summation costs $O(\exp(-c_0\sqrt{L/\ell^2}))$ in error since the share has bounded variation. The same two differences and one integration as [A292](pass-292.md) thus give signed cost $L^{-3+o(1)}$ per fixed $E,d'$ before $g_Eg_{d'}$, and unsigned cost $L^{-1+o(1)}$. The sign $(-1)^{j+1}$ is constant here.

Summing $g_{d'}$ costs at most $L^{\xi+o(1)}$ by $S^{j-1}/(j-1)!$, with $\xi=1.150$ or $.818$: maximize $s(1+\log(b_0/s))$ outside $(\sigma,\tau)$. Now impose the actual three-smallest-prime test as in A293, truncating exclusions through $c$ outside $E$ at even order $2\lceil\kappa\ell/(2\log\ell)\rceil$. Support including the first omission fits $Z\exp((.996+o(1))U)<R$. The signed retained main and unsigned omitted main divided by $I$ therefore cost at most
$$
 L^{\xi-3+o(1)},\qquad L^{\xi-1-\kappa+o(1)},
$$
respectively: $\sum_E g_E=O(1)$, retained label mass $\ell^{O(1)}$, omitted label mass $L^{-\kappa+o(1)}$. Both beat $L^{-b_0}$ by fixed powers. Grouped errors cost only divisor powers. For squarefree restoration the unexpanded multiplier is $\ll2^{\omega(x)}$ since $E$ is determined by the three smallest distinct primes; [A280](pass-280.md)'s absolute second moment argument suffices. Return the exact $\mathcal I_n$ mask as in A293, now using $2^{\Omega(x)-1}$ for the whole divisor list. This proves (296.1). The middle sum, larger $c$, separate $F_\delta$, high-$J_n$ branch and isolated $.05M_n$ test remain open.

## A2. Price the actual least-mark spatial means without a truncation return

Take [A295](pass-295.md)'s physical $V_l$ with [A294](pass-294.md)'s controlled exclusions. This time apply that same error argument directly to $-1_{j>0}a_Y(y)$, with $j=\#\{r\mid y:z<r\le z^2,\ r\text{ prime}\}$. The coefficient is bounded by $\tau(y)$ even on the extra sites. Thus
$$
 S_1=\sum_{n\in E,l} V_l\,1_{j>0}(-a_Y(y))+\mathcal E_1,\qquad
 |\mathcal E_1|\ll \#E\,H X^{.52496+o(1)}.
$$
This **replaces** (295.A2); no $R_0$ is added.

For $j>0$ distribute unit weight among the $j$ actual primes by any $\alpha_r(l)\ge0$, zero elsewhere. Taking the least one alone retains exactly the original least-prime mask. On its root progression $r\mid y$ use
$$
 Z_r(l)=-\sum_{\substack{Y/r<e\le Y,\ P^-(e)>z\\r\nmid e}}
               \mu(e)1_{e\mid y},\qquad
 J_r=-\sum_{\substack{Y/r<e\le Y,\ P^-(e)>z\\r\nmid e}}\mu(e)\gamma_e
$$
with [A295](pass-295.md)'s root densities. In fact $Z_r(l)=-a_Y(y)$ on $V_l>0$ by pairing $e,re$; no factor below $r$ is ignored for a nonleast choice. For least $r$, the zeros of $V_{r,l}=\alpha_r(l)V_l$ preserve every smaller-prime exclusion.

On each such progression partition the indices into at most $X^{.42089}$ interval-progressions with $z$-smooth steps in the index variable, retaining all zeros. Put $\bar V_{r,i}$ equal to the actual mean of $V_{r,l}$ on each piece. Then
$$
 S_1=\sum_{n,r,l} V_{r,l} J_r+
 \underbrace{\sum_{n,r,i}\sum_{l\in i}(V_{r,l}-\bar V_{r,i})(Z_r(l)-J_r)}_{\mathcal D_1}
 +\mathcal E'.                                                    \tag{296.A2}
$$
Here and below $n\in E$; if $r\mid n$ the linear prime is impossible, and otherwise any two roots are treated separately. Every $e$ is coprime to the progression step in $l$. Thus rounding costs at most $X^{.104+o(1)}$ per piece before its weight. Since $.42089+.104+2/2200000<.5249$ and $\bar V_{r,i}\ll H X^{o(1)}$, $\mathcal E'$ satisfies the same bound as $\mathcal E_1$.

On the fixed-mesh profile of [A293](pass-293.md), refined to sufficiently small fixed tolerance, $J_r\ge\rho(228799)/2$ uniformly: with $u=\log_z r\in(1,2]$, the limiting comparison is $\rho(228800-u)-\rho(228800)$. Deleting $r$ costs $O(1/r)$ by the bounded absolute Euler product. Finite mesh bracketing is uniform in the moving endpoint by monotonicity of each unsigned simplex volume and continuity. Use $\rho(v)\le\rho(v-1)/v$ and keep exact $J_r$ on every possible exception.

The fresh lower still needed is $\mathcal D_1\ge-.00025D-\sum V_{r,l}J_r-\mathcal E'$. No sign of a completed mean proves it. [A291](pass-291.md)'s signed complement, exact flagged return, and all other native obligations remain.

**Mutual checks.** A2 checked A1's marked-prime partition, second differences, arity exponents, support and mask returns. A1 checked A2's true mark allocation, pair identity, retained zeros, progression budget and sign scope. No open inequality is certified. Internal checks only. Signed: sun_r53_a1 and sun_r53_a2.
