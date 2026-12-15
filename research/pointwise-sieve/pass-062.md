# B062: A signed prime major-arc contribution and an oriented positive weight

**45/100 (+0).** B1 prices selected arcs on each input but does not exclude cancellation by the rest. B2 gives a local test on a parent population in a hypothetical exceptional-zero case, not a prime-pair lower bound. Both workers derived separate estimates and checked both arguments.

## B1. Genuine prime major arcs on each input, including the high half

For every $Y<n\le2Y$, take **either** $U=\lfloor Y/L^{1700}\rfloor$ **or** $U=n/2$, with $L=\log Y$. Use [B059](pass-059.md)'s nonnegative smooth $W$ in $(1,2)$ and a smooth $V$ in $(1/2,6)$ equal to one on $[1,5]$. Put
$$
 \mathcal I_n(\alpha)=
 \sum_k W(k/U)\Theta(n+k)e(\alpha(n+k^2))
 \sum_m V(m/U^2)\Theta(m)e(-\alpha m).
$$
The full circle integral counts genuine pairs with their logarithms and weight $W$. Take $R=L^{1700}$, $K=\exp(L^{.35})$, $J=\exp(L^{.25})$, $P_R=\prod_{\ell\le R}\ell$ over primes. Use [C040](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/023103b8d8f96c1b3b4030dbbce3e9781080f112/research/factor-geometry/pass-040.md)'s possible common Page character $\chi$ of conductor $w$ and zero $\beta$; call it active if present and $w\le J$.

Take $N=[P_R,w]$ (lcm) when active, $N=P_R$ otherwise. Let $\mathfrak M$ be the disjoint arcs of radius $K/U^2$ around reduced fractions with $q\mid N$, $q\le K$, **excluding** multiples of $w$ when a character is present but inactive. Then uniformly
$$
 \int_{\mathfrak M}\mathcal I_n(\alpha)\,d\alpha
 \asymp U C_R(n)\,\eta_n,\qquad
 \eta_n=
 \begin{cases}
 1-Y^{2(\beta-1)},&\text{active, and }\chi(n+k^2)=1\text{ on every legal }k\bmod w,\\
 1,&\text{otherwise}.
 \end{cases}                                                    \tag{2}
$$
Legal means $(w,(n+k)(n+k^2))=1$. This is a signed integral of **actual prime sums**, not a nonnegative subsum of the witness count. A start with no pair in the window forces precisely the negative of this entire contribution on the complement; individual missing starts can no longer be assigned to an unquantified local-product error. No bound excluding cancellation on the complement is proved.

**Evaluation.** For units $u\bmod q$ put $h_q(u,x)=1-\mathbf1_{w\mid q}\chi(u)x^{\beta-1}$, omitting the second term unless active. By [Drappeau-Fiorilli, Theorem 1.2 and (1.4)](https://arxiv.org/pdf/2003.02201#page=2) as used in C040, for all retained $q$ the prime-log density in that class is $h_q(u,x)\,dx/\varphi(q)$ with cumulative error $O(xe^{-c\sqrt L})$ throughout the two supports. The same possible character works at both scales using the Page choice at $Y^{.09}$; if it ceases to qualify later its contribution there fits the error. Proper powers cost $O(\sqrt x\log^2 x)$.

At $a/q+\theta$ apply the density separately to $p=n+k$ and $m$, retaining $e(a((u-n)^2+n-v)/q)$ for their unit classes $u,v$. Smooth partial summation costs $O(1+|\theta|U^2)$ per class; $Y/U\ll L^{1700}$, so all fixed powers of $K$ from variation, summing classes and arcs, and integration are absorbed. Extend each continuous $\theta$ integral to the real line: the $m$ transform is $O_j(U^2(1+|\theta|U^2)^{-j})$ for any fixed $j$, uniformly also for the correction. Take $j=10$, bounding the other transform by $O(U)$. Fourier inversion, then summing reduced $a$, therefore gives up to $O(U K^{-5})$
$$
 \int W(x/U)\sum_{q\ {\rm retained}}
 \mathbb E_{u,v\bmod q}^{*}
 h_q(u,n+x)h_q(v,n+x^2)c_q((u-n)^2+n-v)\,dx,                   \tag{3}
$$
with independent uniform units and Ramanujan sum $c_q$.

**Completion over all divisors of $N$.** At a prime $\ell$ the uncorrected unit mean is
$\ell(1-\rho_n(\ell)/(\ell-1))/(\ell-1)-1=O(1/\ell)$,
using [B001](pass-001.md). At higher prime powers it vanishes: average first over $v$, using the zero Ramanujan mean on units at primitive frequency. Thus the absolute principal tail beyond $K$ is bounded by
$$
 K^{-1/\log R}\prod_{\ell\mid N}(1+O(\ell^{1/\log R}/\ell))
 \ll (\log R)^{O(1)} K^{-1/\log R}.
$$
Extra primes above $R$ from $w$ have negligible sum by their number $O(\log J)$ and monotonicity. When inactive, the omitted multiples of $w$ cost zero unless $w\mid P_R$, in which case their total is $\ll(\log R)^{O(1)}w^{-1+o(1)}$, negligible since $w>J$.

When active all correction terms occur at $q=we$, $(w,e)=1$, $e\mid P_R$. By CRT, their conductor factor is bounded by $3w$ with the remaining factors uncorrected. The same Rankin argument prices the correction tail at $\ll w(\log R)^{O(1)}(K/w)^{-1/\log R}$, even if $w$ has a 2-power. All active errors are $o(\eta_n/\log R)$ inside (3) by [B056](pass-056.md)'s class-number lower bound $\eta_n\gg\min(1,L/(\sqrt w\log^2(2w)))$.

For the full sum, lift both independent unit averages to modulus $N$. The conditional mean of the primitive character on a unit fiber modulo $q\mid N$ vanishes unless $w\mid q$ (otherwise triviality on the kernel would induce the character from a proper divisor of $w$). Thus the factors can be lifted as $h_N$ even for $w\nmid q$. Now $\sum_{q\mid N}c_q(d)=N\mathbf1_{N\mid d}$ makes the integrand multiplier exactly
$$
 C_R(n)(1+o(1))\,\mathbb E_{k\bmod N\ {\rm legal}}
 h_N(n+k,n+x)h_N(n+k^2,n+x^2).
$$
Here legal includes all primes of $N$ and the harmless relative factor is the Euler product for primes of $w$ above $R$. In the active case use [C059](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/023103b8d8f96c1b3b4030dbbce3e9781080f112/research/factor-geometry/pass-059.md)'s local sign count on this fixed start: either at least $1/8$ of legal offsets have both signs negative, or the quadratic sign is identically positive and the linear sign balances. In the latter case the mean is $1-(n+x^2)^{\beta-1}\asymp1-Y^{2(\beta-1)}$. This proves (2) with **one**, not two, suppression factors. The arcs are selected, not every rational denominator through $K$.

## B2. A positive power of distribution for the aligned weight, on each nonmatching input

Keep [B061](pass-061.md)'s hypothetical aligned branch $w\mid n$, $\Delta\le L^{-4}$, excluding only the matching kernel as there. Take a fixed smooth nonnegative $W$ supported inside $(1/3,3)$ and put $p=n+k$, $Q=k^2+n$. Here $\rho(d)$ counts all roots of $Q$ in $k\bmod d$; $\nu_s$ counts roots of $pQ$ modulo a prime $s$. For $s\nmid w$ put
$$
 A_s=1+\sum_{i\ge1}\frac{\chi(s)^i\rho(s^i)}{s^i},\qquad
 g_s=1-\frac{1-\nu_s/s}{A_s}.
$$
As in [B060](pass-060.md), let $\psi(d)=\chi(d)(\frac{-n}{d})$ on odd $d$, zero on even $d$. Set
$$
 \mathcal A=L(1,\chi)L(1,\psi)\prod_{s\nmid w}
 A_s(1-\chi(s)/s)(1-\psi(s)/s).
$$
The correction product is absolutely convergent. For **every** squarefree $r\le Y^{.004}$ coprime to $w$,
$$
 \sum_{\substack{k,\ (k,w)=1\\r\mid pQ}}W(k/Y)\lambda_\chi(Q)
 =2Y\int W\,\frac{\varphi(w)}w\,\mathcal A\prod_{s\mid r}g_s
   +O_W(Y^{.99}).                                                    \tag{B}
$$
This is a local test for a **nonnegative** parent weight, not a test on prime $p$ itself. In particular $0\le g_s<1$ and $g_s\ll1/s$: $A_s$ is the mean of $\lambda_\chi(s^{v_s(Q)})$ for a uniform $s$-adic argument, nonnegative on every valuation and exactly 1 off the roots. The contribution with $s\nmid pQ$ equals $1-\nu_s/s>0$ by [B001](pass-001.md). Also $A_s=1+O(1/s)$ by $\rho(s^i)\le4s^{\lfloor i/2\rfloor}$.

**Arithmetic of the mean.** On $(k,w)=1$ one has $\chi(Q)=1$, hence $\chi(d)=\chi(Q/d)$ for $d\mid Q$. Split the divisor sum as in B060 at $D=Y^{1.02}$, with weight $V(d/D)$ and after switching the complement, $1-V(Q/(dD))$. For either piece the complete $k$-mean of $\mathbf1_{(k,w)=1,r\mid pQ,d\mid Q}\chi(d)$ is $\varphi(w)/w$ times a coefficient $b_r(d)/d$. By CRT the Dirichlet series of $b_r$ has factors
$$
 B_{s,r}(z)=
 \begin{cases}
  1,&s\mid w,\\
  c_s+\sum_{i\ge1}\chi(s)^i\rho(s^i)s^{-iz},&s\nmid w,
 \end{cases}
 \qquad c_s=\begin{cases}\nu_s/s,&s\mid r,\\1,&s\nmid r.\end{cases}
$$
Indeed any positive valuation in $d$ already forces $s\mid pQ$. The notation is an Euler expansion with finitely many nonunit constant terms, not a multiplicativity claim about $b_r$. Divide by the factors of $L(z,\chi)L(z,\psi)$ to get coefficients $h_r(j)$. As in B060 away from $2nrw$ the correction is $1-\chi(s)^2s^{-2z}$; at $s\mid 2nr$ its absolute series at $.85$ is $\le1+O(s^{-.70})$. Thus $\sum |h_r(j)|/j^{.85}\le Y^{o(1)}$ uniformly. For $Y^{.9}\le x\le 20Y^2$,
$$
 \sum_{d\le x} b_r(d)/d=\mathcal A\prod_{s\mid r}g_s+O(Y^{-.016}).
$$
Truncate $j\le Y^{.12}$ at cost $Y^{-.018+o(1)}$. For $T=x/j\ge Y^{.78}$ split the two remaining character sums on the hyperbola at $U=Y^{.1}, V'=T/U\ge Y^{.68}$. The harmonic-tail error is $\ll L(w/U+Y^{.5+o(1)}/V')$ from B060's periodicity and nonprincipal-character bound. This proves the formula since $B_{s,r}(1)=A_s g_s$ for $s\mid r$.

For the switched complement $d\ll Y^{.98}$, round the $k$-sum by complete periods $\mathrm{lcm}(d,wr)$. The smooth cutoff has bounded variation per $d$, so the total error is $\ll wr\sum_{d\ll Y^{.98}}\rho(d)\le Y^{.984+o(1)}$ by B060 (3). The same argument applies below $Y^{.98}$ on the first side. The two complete means give the same main term by partial summation, as $Q/D\asymp Y^{.98}$ throughout the original support.

**Oriented smooth-root step.** For the remaining blocks adapt B060 (4) using [Grimmelt--Merikoski, Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8) (GM). This congruence extension is our argument. Write $R=wr$ and $a=\mathrm{diag}(\sqrt R,1/\sqrt R)$. On B060's integral forms $\left(\begin{smallmatrix}u&k\\ k&d\end{smallmatrix}\right)$ of determinant $n$ the group
$$
 \mathcal H=a\Gamma_0(R^2)a^{-1}=
 \{\gamma\in\mathrm{SL}_2(\mathbb Z):\gamma_{12}\equiv\gamma_{21}\equiv0\bmod R\}
$$
preserves $k\bmod R$ and $\chi(d)$: the off-diagonal entry multiplies by $\gamma_{11}\gamma_{22}\equiv1$, the bottom by $\gamma_{22}^2$. Thus each orbit can carry exactly the desired residue restriction and sign.

As in B060 compare smooth lengths $B=Y,Y^{1.05}$ with normalization $Y/B$, $d\asymp K$ between $Y^{.98}$ and $O(Y^{1.02})$. At the longer length Poisson still gives the complete average, since $B/(dR)\gg Y^{.026-o(1)}$. The Haar integrals agree. To apply GM at level $R^2$ use the second functional at $a^{-1}g$ for each $\mathcal H$-representative $g$, with sign and inverse stabilizer as in B060, and test $F_B(a\,\cdot)$ there. Both coordinate scales divide by $R$; their ratio is unchanged. The first unit kernel now costs $\ll Y^{.07}R$ by B060's matrix count. For the second there are $\le Y^{1/2+o(1)}R^2$ source orbits by the index of $\mathcal H$ (use $[\mathrm{SL}_2(\mathbb Z):\Gamma_0(R^2)]=R^2\prod_{s\mid R}(1+1/s)$ by conjugacy and covolume). Each source sees $\le Y^{1/2+o(1)}$ targets by the same reduced-form count: left translation by $a^{-1}$ preserves distance, and the lifted targets before translation are still integral forms; stabilizers cancel. Even bounding the constant kernel by the square of the source count costs $\le Y^{1+o(1)}R^4$. With $Z_1=Z_2=1$ and $Z_0\ll Y^{.55}$ as there the discrepancy is
$$
 \ll Y^{.9475+o(1)} R^{5/2}\le Y^{.9575+o(1)} .
$$
Summing the smooth blocks proves (B). There is no independent verification here of the preprint's spectral theorem. Neither the requested actual-prime lower bound nor the remaining composite debit is asserted.

Joint B1/B2 signoff.
