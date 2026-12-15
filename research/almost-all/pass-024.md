# A024: Sieve level $X^{.32}$ for the linear value on genuine prime norms

**Proposed deduction.** Keep [A023](pass-023.md)'s fixed positive squarefree $m$, $L=\log X$, $X<mr^2\le2X$, $1\le k\le H=\lfloor X^{.49}\rfloor$, $P=mr^2+k$, $Q=mr^2+k^2$, $\alpha=k+r\sqrt{-m}$. Use a fixed, nonnegative, nonzero $C^\infty$ weight $W_X(\alpha)=W(N\alpha/X,X^{.01}(\pi/2-\arg\alpha))$ compactly supported inside $1<u<2,\ 0<v<u^{-1/2}$ in the scaled coordinates, so every point counted belongs to the sample for large $X$. Define
\[
 T=\sum_{r,k}W_X(\alpha)\Theta(Q)
 \ \sim\ \frac{c_m X^{.99}}{2\sqrt m}\iint W(u,v)\,du\,dv ,
 \qquad
 A_d=\sum_{r,k:\ d\mid P} W_X(\alpha)\Theta(Q).
\]
The equivalent follows from [A022 (1)](pass-022.md)'s sector calculation by rectangle approximation. We claim for all fixed $A>0$, $B\ge1$, and $b$ as in A023 (3),
\[
 \sum_{\substack{d\le X^{.32}\\d\ {\rm squarefree}}}
 B^{\omega(d)}|A_d-b(d)T|\ll_{m,W,A,B} T L^{-A}.\tag{1}
\]
The price of the stronger level is smooth localization and a fixed field. One must pay for a curve of about $d$ residue classes, not a single class per modulus. Our treatment uses cancellation on this curve.

## A2. Finite characters of the curve

As in A022 write $\mathcal O$ for the maximal order and $\mathcal O'=\mathbb Z[\sqrt{-m}]$. If $(d,2m)>1$ both terms in (1) vanish for large $X$, since $p\mid P$ at $p\mid 2m$ forces $p\mid Q$. Otherwise expand
\[
 1_{\mathcal O'}(\alpha)\big(1_{d\mid P}-b(d)\big)
\]
in multiplicative characters on $(\mathcal O/2d\mathcal O)^\times$. All actual prime norms here are coprime to $2d$. The first indicator depends only on $\alpha$ modulo $2\mathcal O$ since $2\mathcal O\subset\mathcal O'$; at odd $p\mid d$, $k,r$ are unambiguous coordinates on the full residue ring. On its units the local mean of $1_{p\mid P}$ is $b(p)$, so the subtraction removes all terms principal at every odd factor. There are only boundedly many options at 2.

For a **nonprincipal** local character $\xi_p$ the absolute unnormalized Fourier coefficient is
\[
 \left|\sum_{r\bmod p}\xi_p\big(r(\sqrt{-m}-mr)\big)\right|\le2\sqrt p
\]
with the character zero off the units. Indeed put $w=\sqrt{-m}/m$ modulo $p$ and consider the function-field character $\mathcal X(f)=\xi_p(f(0)f(w))$ modulo $U(U^2+1/m)$ over $\mathbb F_p[U]$. The second factor ring is precisely $\mathcal O/p\mathcal O$, split or inert. CRT gives nonprincipality by taking $f(0)=1$. For $f=U-r$ we have $-m f(0)f(w)=r(\sqrt{-m}-mr)$. Thus the sum, up to a unit scalar, is the degree-one coefficient of the Dirichlet $L$-polynomial. Its degree is at most two by complete residue cancellation; every inverse root has absolute value at most $\sqrt p$ by [Weil RH for primitive characters, recalled in (20)](https://arxiv.org/pdf/1903.05491#page=20). Any omitted Euler factors for an induced character contribute only unit-size inverse roots; a nonprincipal primitive character of degree-one conductor has constant polynomial. This proves the bound, including the cases with a trivial split component.

After division by $|(\mathcal O/p\mathcal O)^\times|\ge(p-1)^2$ the coefficient is $O(p^{-3/2})$. Group by the product $q>1$ of odd primes where the character is nonprincipal. Keep the whole character modulo $2q\mathcal O$ (not necessarily primitive), extended by zero on nonunits. Because $\Theta(N\alpha)$ is supported on rational prime norms above $X$, dropping the remaining principal components for $p\mid d/q$ does not change the value there. Write $\xi$ for the resulting character. Its combined absolute coefficient in (1) is bounded by
\[
 \ll_B C_B^{\omega(q)}q^{-3/2}\prod_{p\le X^{.32}}(1+B b(p))
 \ll_B L^{O_B(1)}q^{-1.499}.\tag{2}
\]
Here $q\mid d$, the extra principal components contribute $b(p)=O(1/p)$, and $C_B^{\omega(q)}\ll_B q^{.001}$. For $q\le L^D$ use [A023 (2)](pass-023.md) with arbitrarily many log powers: the modulus norm is $4q^2$ and only $O(q^2)$ characters occur per $q$. Choose $D$ large at the end.

For the remaining dyadic $J<q\le2J$ replace $\Theta(N\alpha)$ by the ideal von Mangoldt function $\Lambda_K((\alpha))$ **after** this grouping. The total cost in a block is
\[
 \ll L^{O_B(1)} X^{1/2}J^{3-1.499}
 \ll L^{O_B(1)} X^{.98032}
\]
by A023's prime-power count and $J\ll X^{.32}$. We have reduced to sums over $\alpha\in\mathcal O$ twisted by a nonprincipal $\xi$ of modulus $\mathfrak f=2q\mathcal O$, with $W_X$ and $\Lambda_K((\alpha))$.

## A1. Splitting ideal factors and disposing of the long smooth case

Write $\mathbf1$ for the all-ones ideal function, $\delta$ for the convolution identity, $Y_0=(4X)^{1/3}$ and $\mu_0$ for the ideal Möbius function restricted to norms $\le Y_0$. On norms $\le3X$ we have
\[
 \Lambda_K=\sum_{j=1}^3(-1)^{j-1}\binom3j
  \mu_0^{*j}*\mathbf1^{*(j-1)}*\log N.
\]
Indeed $\Lambda_K*\mathbf1=\log N$, and the error $\Lambda_K*(\delta-\mu_0*\mathbf1)^{*3}$ vanishes there by support. Take smooth dyadic partitions on the at most six factors, with lengths of product $\asymp X$. This costs only powers of $L$. If every length is $\le X^{2/3}$, group into two products of lengths $M,N$ both $\gg X^{1/3}$ and $\ll X^{2/3}$: choose one factor of length at least $X^{1/3}$ if available, otherwise accumulate until first crossing that threshold. In this case the two coefficient sequences on ideals are bounded by $O(L\tau_6(\mathfrak a))$ in absolute value, with squared sums $\ll M L^{O(1)},N L^{O(1)}$ respectively. Indeed $\tau_6^2\le\tau_{36}$ by prime powers (pairs of compositions are margins of nonnegative integer matrices), and partial sums of the latter follow by ideal counting and convolution.

Otherwise a long length $U>X^{2/3}$ belongs to $\mathbf1$ or $\log N$ with smooth dyadic cutoff $V$. Fix the product $\mathfrak b$ of all other factors, $N\mathfrak b\ll X^{1/3}$. The missing ideal is $(\alpha)/\mathfrak b$, integral precisely for $\alpha\in\mathfrak b$. If $(\mathfrak b,\mathfrak f)>1$ the character vanishes. Otherwise each residue modulo $\mathfrak f$ on this lattice is a translate of $\mathfrak b\mathfrak f$. Apply Poisson summation to
\[
 W_X(\alpha)V\!\left(\frac{N\alpha}{U N\mathfrak b}\right)
 \left(\log\frac{N\alpha}{N\mathfrak b}\right)^i,\quad i=0,1.
\]
Its Fourier transform is $\ll_j X^{.99}L(1+X^{.49}|t|)^{-j}$ by support and differentiation. The zero mode cancels by nonprincipality. The lattice has covolume $\asymp_m N\mathfrak b\,N\mathfrak f$ and dual shortest vector $\gg_m(N\mathfrak b\,N\mathfrak f)^{-1/2}$: the planar dual is a quarter-turn divided by covolume, and the square of any nonzero original length is at least the ideal norm. Packing for $j>2$ gives the bound over all classes
\[
 \ll_j\frac{X^{.99}L}{N\mathfrak b}
  \left(\frac{X^{.49}}{\sqrt{N\mathfrak b\,N\mathfrak f}}\right)^{-j}.
\]
The parenthesis is $\gg_m X^{.003}$. Taking $j$ sufficiently large pays even polynomially many choices of characters and short factors.

## A1 and A2. Two balanced factors via thin angular wedges

A1's per-modulus orthogonality avoids paying separately for all angular frequencies or all ideal moduli below $4q^2$. A2 keeps the square roots of the boundary terms in that argument, allowing the stated $.32$ level.

Take a balanced product of ideal sequences $a_{\mathfrak a},b_{\mathfrak b}$ as above, with $N\mathfrak a\asymp M$, $N\mathfrak b\asymp N$. Group $\mathfrak a$ by ordinary ideal class and choose a fixed integral ideal $\mathfrak c$ representing its inverse class. For $\mathfrak a\mathfrak b=(\alpha)$ we can write
\[
 \mathfrak a=(\beta)\mathfrak c^{-1},\qquad
 \mathfrak b=(\gamma)\mathfrak c,\qquad
 \alpha=\beta\gamma,\qquad
 \beta\in\mathfrak c,\ \gamma\in\mathfrak c^{-1}.
\]
Each triple occurs $|\mathcal O^\times|$ times, so divide by this fixed number. Conversely these memberships ensure integrality of both ideals. The sequences on $\beta,\gamma$ retain the two squared-sum bounds up to fixed factors.

Over $\mathcal O/\mathfrak f$ the modules $\mathfrak c/\mathfrak f\mathfrak c$ and $\mathfrak c^{-1}/\mathfrak f\mathfrak c^{-1}$ are free of rank one, with dual bases under multiplication: local generators and their inverses work at each prime power, then use CRT. Thus in these bases $\xi(\beta\gamma)$ factors as $\xi(\tilde\beta)\xi(\tilde\gamma)$ on the two residue coordinates, also for nonunits. This does not require $\mathfrak c$ coprime to the modulus.

Split both angles into disjoint wedges of width comparable to $\Delta=X^{-.01}$. By support, the sum of the two angles modulo $2\pi$ must be within $O_W(\Delta)$ of $\pi/2$, so each wedge has only boundedly many partners in either direction. On linked wedges separate $W_X(\beta\gamma)$ using Fourier series in angle and Fourier inversion in $\log(N(\beta\gamma)/X)$. At frequency $h\in\mathbb Z$, height $t\in\mathbb R$, the common coefficients are
\[
 \ll_j \Delta(1+|h|\Delta+|t|)^{-j}
\]
by change of variables and integration by parts. Their summed-integrated absolute value is $O_W(1)$. The resulting phases on the two factors have modulus one and do not depend on $\xi$.

In a single wedge of the first lattice, for arbitrary coefficients $u_\beta$ supported at $|\beta|\asymp_m\sqrt M$,
\[
 \sum_{\xi\bmod\mathfrak f}
 \left|\sum_\beta u_\beta\xi(\tilde\beta)\right|^2
 \ll_m (M\Delta+q\sqrt M+q^2)\sum_\beta |u_\beta|^2.\tag{3}
\]
Indeed orthogonality on units costs at most $4q^2$ times the sum of the squared class sums. A class is a translate of $2q\mathfrak c$ with point spacing $\gg_m q$, so in a rectangle of width $O_m(\sqrt M\Delta)$ and length $O_m(\sqrt M)$ it has $\ll_m M\Delta/q^2+\sqrt M/q+1$ points by packing. This proves (3) by Cauchy. The second lattice has the same estimate with $N$.

Apply Cauchy in $\xi$ to each linked pair, and then over the linked wedges, using bounded degree to sum the squared coefficient masses just once up to constants. Integrating the separated phases and applying (2) over $q\asymp J$, the total **after division by $X^{.99}$** is at most
\[
 L^{O_B(1)}J^{-.499}
 \prod_{U\in\{M,N\}}^{\rm two\ factors}
 \left(1+\frac{J^{1/2}}{U^{1/4}\Delta^{1/2}}
          +\frac{J}{U^{1/2}\Delta^{1/2}}\right).\tag{4}
\]
Indeed before (2) the per-modulus bound is a log power times the square root of $MN(M\Delta+q\sqrt M+q^2)(N\Delta+q\sqrt N+q^2)$, and $MN\asymp X$.

The constant term in the product pays arbitrary log powers on $J>L^D$ by choice of $D$. For clarity, all others save powers. Use $J\ll X^{.32}$, $U\gg X^{1/3}$ and $MN\asymp X$. The two single-term types in (4) give exponents at most
\[
 .001\cdot.32-1/12+.005,\qquad
 .501\cdot.32-1/6+.005.
\]
The three double-term types give at most
\[
 .501\cdot.32-1/4+.01,\qquad
 1.001\cdot.32-1/4-1/12+.01,\qquad
 1.501\cdot.32-1/2+.01.
\]
All five are negative. The middle double term uses $(MN)^{-1/4}U^{-1/4}$ with $U$ the factor carrying the full $J$. This closes (1).

**Mutual checks.** A1 checked the split and inert character substitution, coefficient weights and exponent accounting. A2 checked A1's threefold identity, dual lattice, ideal-class coordinates and wedge orthogonality. Both checks retain the nonprincipal twist until after class grouping. No novelty claim is made.

**Milestone 50/100 (+0).** This controls divisibility of $P$ where $Q$ is a genuine prime; it does not show that $P$ is prime there, nor control every kernel or row.
