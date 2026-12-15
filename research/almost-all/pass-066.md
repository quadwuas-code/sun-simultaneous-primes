# A066: Genuine Vaughan terms and the centered two-shape test

## A1. The two short Vaughan terms, including their shared primes

Use [A065](pass-065.md)'s **square-root** box with $m=1$, $H=\lfloor\sqrt Y\rfloor$, $R=\#\{r>0:Y\le r^2<2Y\}$, $L=\log Y$, $H/2<k\le H$, $P=r^2+k\in I=(1.1Y,1.8Y]$, $Q=r^2+k^2$. Write $\langle f\rangle=\sum_{\rm box}\Theta(Q) f(P)$, $M=\langle1\rangle$, $\mathcal N=c_* F_1 RH$. Here $c_*=(\sqrt{1.8}-\sqrt{1.1})/(2(\sqrt2-1))$ and $F_1$ is [A022](pass-022.md)'s local product. We obtain for **any fixed** $s,t>0$ with $s+t<1/3$, $S=Y^s,T=Y^t$,
\[
 \langle\Theta\rangle=\mathcal N+
 \left\langle\sum_{\substack{ab=P\\a>S,\ b>T}}
       \left(\sum_{\substack{d\mid a\\d>S}}\mu(d)\right)\Lambda(b)\right\rangle+o(Y). \tag{1}
\]
The outer brackets include the genuine norm prime. In particular the council's $.03,.03$ and the larger $.166,.166$ both work. No signed estimate on this remaining term is presumed.

### A sharp box, an all-modulus level

Extend [A023](pass-023.md)'s $b$ multiplicatively by $b(\ell^j)=b(\ell)/\ell^{j-1}$. This is the exact probability of $\ell^j\mid P$ given $\ell\nmid Q$: above a legal solution at $\ell$ one can lift $r$ arbitrarily but $k$ is determined. For odd $\ell$, putting $\chi=(-1/\ell)$ gives $b(\ell)=(\ell-2-\chi)/((\ell-1)(\ell-\chi))\le1/\ell$, and $b(2)=0$. For $f=1$ or $f(P)=\log(P/Y)$, fixed $C,N>0$, $\theta<1/3$,
\[
 \sum_{e\le Y^\theta}\tau(e)^C
 \left|\langle1_{e\mid P}f\rangle-b(e)\langle f\rangle\right|\ll Y L^{-N}. \tag{2}
\]
Here are details extending [A031 (1)](pass-031.md) beyond the squarefree, smooth thin strip. $P$ is injective on the box and its small edge neighborhoods since adjacent squares are separated by more than the width in $k$. Write $e=hd$ with $h$ its full powerful part (all prime powers of exponent at least two), $(h,d)=1$, $d$ squarefree. The contribution of $h>L^B$ is bounded by
\[
 \ll Y L^{O_C(1)}\sum_{h>L^B}^{\rm powerful}\tau(h)^C/h\ll Y L^{O_C(1)-B/4}.
\]
Indeed there are $O(Y/e)$ possible $P$, and the weighted series with denominator $h^{3/4}$ converges by Euler product. Take $B$ large. Smooth the box in $r/\sqrt Y,k/\sqrt Y$ at distance $L^{-B'}$ with fixed-order derivatives costing $L^{O_j(B')}$, including $f$. The transition costs $O(YL^{-N})$ after the divisor sum by Cauchy: the boundary contains $O(YL^{-B'}+\sqrt Y)$ points, and $\sum_{e\mid P}\tau(e)^C\le\tau(P)^{C+1}$ has log-power mean square by injectivity. Take $B'$ sufficiently large. By [A022](pass-022.md)'s fixed-field sector argument on this fixed-scale box, $M\sim(4/\pi)c_*RH$; replacing the $P$ endpoints by the corresponding $r^2$ endpoints costs $O(\sqrt Y L)$.

Discard even $e$, with both terms zero. At each $h\le L^B$ expand $1_{h\mid P}$ on the Gaussian units modulo $h$, using at most $h^2$ characters with coefficients bounded by 1. On $d$ group characters by their nonprincipal prime support $q\mid d$. The principal-principal term was subtracted. The remaining principal components at $d/q$ are removable on prime norms before any convolution. The [A024](pass-024.md) finite-curve estimate yields a combined absolute coefficient $\ll L^{O_{B,C}(1)}q^{-3/2+\epsilon}$ per character, including the sum over $d/q$ with weights. For $q\le L^D$ use [Coleman–Swallow Theorem 1](https://eprints.maths.manchester.ac.uk/298/1/BomVin.pdf#page=2) as in A023: a fixed bounding region, mesh $L^{-E}$ in argument and relative norm, and moduli of norm at most $L^{2(B+D)}$. There are $O(L^{2E})$ cells at error scale $YL^{-2E}$ times arbitrary log savings. Take $E$ sufficiently large to absorb the smooth variation. This covers nonprincipal $h$ components even at $q=1$.

For $q\asymp J>L^D$ repeat the A024 ideal convolution at full angular width. Prime powers cost $O(Y^{1/2}J^{3/2+\epsilon}L^{O(1)})$. A free slot above $Y^{2/3}$ gives arbitrary powers by Poisson since the spacing ratio is $\gg Y^{1/3}/(hJ)$. Otherwise use the two grouped lengths $M_1,M_2\gg Y^{1/3}$, $M_1M_2\asymp Y$. On each log-norm/angular Fourier phase, unit character orthogonality on a Gaussian lattice box of side $O(\sqrt{M_i})$ costs $\ll (M_i+(hJ)^2)$ times the squared mass. Indeed, multiply the maximum occupancy of one class by the unit count. Cauchy over characters then summation over $q$ bounds the total divided by $Y$, up to a fixed log power, by
\[
 J^{-1/2+\epsilon}(1+J/\sqrt{M_1})(1+J/\sqrt{M_2}).
\]
All nonconstant terms save powers since $\theta<1/3$ and $\epsilon$ can be arbitrarily small. The zero-$J$-degree term inside the product is paid by choosing $D$ large after $B,B'$: the log losses in these large blocks are independent of $D$. This proves (2).

### Cancellation of the second convolution

Put $G(u)=\prod_\ell(1-b(\ell)\ell^{-u})$. By [A040](pass-040.md)'s ordinary cutoff argument, uniformly for $Z\ge\sqrt S$,
\[
 \sum_{d\le Z}\mu(d)b(d)=O_N(L^{-N}),\qquad
 -\sum_{d\le Z}\mu(d)b(d)\log d=G'(0)+O_N(L^{-N}),
 \qquad G'(0)=F_1/(4/\pi).
\]
The first bound remains uniform on removing any single prime $\ell$: the extra reciprocal Euler factor has uniformly bounded absolute coefficient norm weighted by $n^{.1}$, since $b(\ell)\le1/\ell$. The same holds for the untwisted correction $G(u)\zeta(1+u)$ by $b(\ell)=1/\ell+O(\ell^{-2})$.

Apply (2) in Vaughan's identity from [A040](pass-040.md), now with $\mu$ cut at $S$ and $\Lambda$ at $T$. The $\mu_{\le S}*\log$ term gives $M G'(0)+o(Y)=\mathcal N+o(Y)$, since $\log P=L+\log(P/Y)$. The $ \mu_{\le S}*1*\Lambda_{\le T}$ term gives
\[
 M\sum_{\ell^j\le T}(\log\ell)b(\ell^j)
 \left(\sum_{\substack{d\le S\\\ell\nmid d}}\mu(d)b(d)
 -\frac1\ell\sum_{\substack{d\le S/\ell\\\ell\nmid d}}\mu(d)b(d)\right)+o(Y).
\]
The factor $1/\ell$ is from the **shared** prime in the two slots. The first inner sum is log-small; so is the second for $\ell\le\sqrt S$. For larger $\ell$ the second part costs $O(L^{O(1)}/\sqrt S)$ inside the $M$ factor by the two reciprocal factors. Finally replacing $\Lambda(P)$ by $\Theta(P)$ costs $O(Y^{1/2}L^3)$ by injectivity. This proves (1). Only a non-strict normalized lower limit of $-1$ for its residual follows from nonnegativity, not the desired $-.99$.

## A2. An exact two-sided residual on the matched composite population

Keep **exactly** [A065](pass-065.md)'s wider $.499$ mask and legal cell, not A1's box. Write $I_i(P)$ and $J_j(Q)$ for its two factors in $X_{ij}$, so $I_i$ includes the $.103$ floor and squarefree test and $J_j$ includes the $.050,.110$ half-marker $g$. For $i,j=2,3$ put
\[
 Z_P=-L^{-1}\sum_{e\mid P,\ e\le X^{.0489}}\mu(e)\log e,\qquad
 Z_Q=-L^{-1}\sum_{d\mid Q,\ d\le X^{.2489}}\mu(d)\log d,\qquad
 E_{ij}=\frac L{U_\eta}\langle (I_i-p_iZ_P)(J_j-q_j Z_Q)\rangle_\eta .
\]
Here $L=\log X$, $p_i,q_j$ are A065's actual shape volumes. Then
\[
                   X_{ij}=p_iq_j+E_{ij}+o(1).                     \tag{2}
\]
In particular with $E_\pm=E_{22}+E_{33}-E_{23}-E_{32}$, either of the *one-sided* bounds
\[
         \liminf E_{33}\ge-2.05 \quad\text{or}\quad
         \liminf E_\pm\ge-10.29
\]
would suffice for $\liminf x>0$, where $x$ counts the matched at-most-two-by-at-most-two event. In the first case $\liminf x>.0077$, in the second $\liminf x>.0021$. This tests the remaining correlation after both short divisor projections, not independence or cancellation tested on separate populations. Neither bound is proved.

### Check all three projections

In units $L/U_\eta$, the means of $I_i Z_Q,Z_P J_j,Z_P Z_Q$ are respectively $p_i+o(1),q_j+o(1),1+o(1)$.

* For the first use [A065](pass-065.md)'s wider direct distribution of exact semiprime shapes, and for triples take the least slot alone, exponent from $.103$ to $1/3+o(1)$ as in [A052](pass-052.md). This is inside [A057](pass-057.md)'s permitted bilinear interval. The zero mode has mass $(p_i+o(1))I_\eta/(LW\varphi(W))$, before multiplication by $g_*(d)$. Apply [A038](pass-038.md)'s ordinary derivative to that local factor: the multiplier before division by $L$ is $F_m W\varphi(W)/N_{PQ}(W)$.
* For the second we need the signed result on the **exact** marker, not a signed squeeze between the inner and outer weights in [A060](pass-060.md). At the smaller level $.0489$ this follows without opening any giant slot. Write the squarefree norm as ordered prime-ideal slots of rational prime norm, with $\ell=0,1$ slots in $[X^{.050},X^{.110}]$ first, and $j-\ell$ bigger slots. Multiply by $(1-\ell/2)/(j-\ell)!$. Repeated rational factors cost $O(X^{.95+o(1)})$ by the norm representation bound even with all divisor weights. The mass is $(q_j+o(1))c_m I_\eta/(L N_Q(W))$ by A060's fixed-ray calculation: the inner and outer cuts may be used for this **unsigned** mass. For the small nonprincipal twists the same last-prime sector theorem gives arbitrary log savings directly on the actual slot. In detail, condition on the first $j-1$ slots with product of norms $A\le 3X^{.89}$. The last prime has scale $X/A\gg X^{.110}$, with the additional radial cut $>X^{.110}$; use partial summation to remove its logarithm and split the boundary cells at this cut (or bound them by full cells with the mesh refined by any required log power). The sector mesh of [A057](pass-057.md) is admissible, and summing the error with $1/A$ costs only log powers. Nonprincipal unit characters have zero ray average, including after multiplying by the fixed first slots, with nonunits contributing zero to that twist.
* For larger nonprincipal supports in this last argument the completion of [A056](pass-056.md) is harmless; in fact $e\le X^{.0489}$ is below every norm slot. Group one slot versus the others on dyadic norm boxes. Both groups are $\gg X^{.050}$, their product $\asymp X$, with sharp cuts **on individual slots** allowed inside the coefficients. The [A031](pass-031.md) character bound with sector width $X^{-.001}$, $q\asymp J$, has the two factors
\[
  J^{-1/2+\epsilon}\prod_{i=1,2}
   (1+J^{1/2}M_i^{-1/4}X^{.0005}+JM_i^{-1/2}X^{.0005}).
\]
The worst single full-$J$ exponent before arbitrarily small losses is $.0489/2-.050/2+.0005=-.00005$; the half-$J$ term and mixed terms save larger powers, and the constant term is small above the log cutoff. This yields the needed absolute distribution with model factor $b_c(e)$. [A040](pass-040.md)'s ordinary derivative on this factor gives multiplier $(F_m/c_m)N_Q(W)/N_{PQ}(W)$ before division by $L$.
* For the third apply A040's bivariate complete-density calculation directly at these cutoffs. The combined modulus outside $W$ is $\le X^{.2978}$, so the two-variable smooth Poisson tails are negligible even without a Gauss sum. The ordinary mixed derivative gives $F_m W^2/N_{PQ}(W)$ before division by $L^2$. In particular primes shared by $e,d$ have their joint, not independent, local density.

This gives (2) by expansion. The cutoffs alter only the displayed centering functions, never the population defining $X_{ij}$.

### Quantitative obstruction

[A053](pass-053.md)'s outward volume arrays at A065's settings give lower $p_2,p_3,q_2,q_3$ and upper $p_3,q_3$, at scale $10^{12}$, respectively
$2164003845248,1637471253004,2517127797570,2343904869058$ and $1638544576073,2345699780233$.
Thus $p_3 q_3>3.83807$ and $(p_2-p_3)(q_2-q_3)>.09007$. A065 gives
\[
 X_{33}\le1.7803+x+o(1),\qquad
 X_{22}+X_{33}-X_{23}-X_{32}\le-10.2087+4x+o(1).
\]
Consequently $E_{33}\le-2.05777+x+o(1)$ and $E_\pm\le-10.29877+4x+o(1)$, proving the tests. Along any sequence with $x\to0$ the centered triple deficiency must exceed $53.6\%$ of $p_3 q_3$. None of this bounds $E_{ij}$ from below, and even a positive $x$ need not supply either prime.

**Mutual checks.** A2 checked A1's power lifts, smooth cutoff, character savings, shared-prime term and derivative. A1 checked A2's exact slot distribution, local derivatives and numerical gate. Both approve.

**Milestone 50/100 (+0).** Neither residual is controlled in the needed direction, and two factors are not primes.
