# C149: Cellwise phase control and a linear relative bound on smaller divisors

**55/100 (+0).** Near squares an extra average over offsets lets each short cell choose its own interval and aligning phase, with the logarithmic and linear frequencies common across a block. On the long window the relative bound for divisor dyads is now linear down to exponent .255, with a small additive floor. Neither remaining signed arithmetic estimate follows.

## C1. Pay independently chosen subintervals and phases on $X^{.1555}$ short cells

Use [C148 (159)](pass-148.md)'s $W,H,h,R,Y,\tau,b_\tau,d_\tau$. On each disjoint $W$-block $B_0$ there, divide the integer sites into consecutive cells $C$ of $U=\lceil X^{.585}\rceil$ sites, clipping the end. There is a new real subtraction $g$ from the **whole** signed composite input such that $Z=Y-g$ satisfies
$$
 \boxed{\begin{aligned}
   \|Rg\|^2&\ll X^{.9924+o(1)},\\
   \sum_{C\subset B_0}\ \sup_{I\subset C}
       \left|\sum_{m\in I} Z_m m^{it}e(\alpha m)\right|
       &\ll W X^{-d_\tau-.0003},\\
   \mathcal E_K(Z)\ll X^{1.5869}
       &\quad\Longrightarrow\quad \text{the original C130 (123) median}.
 \end{aligned}}                                                       \tag{161}
$$
The middle line holds on **each** block, for every common $\alpha,t$ as in C148. Each interval and the argument aligning its complex sum can be chosen separately on each cell. One cannot infer this by summing C148's bound over the cells. The last hypothesis uses one list per mask and packet, as before, and is open. There is no upper here for the original $\mathcal E_K(Y)$.

### An extra average over the offsets

Let $u(m)=A(m)m^{it}e(\alpha m)$ on $B_0$ and zero elsewhere. On each cell let $A$ be any complex constant of modulus at most one on an arbitrary subinterval and zero on its complement. We claim
$$
        \|Ru\|^2\ll WX^{-\gamma_\tau+o(1)},\qquad
        \gamma_\tau=\min(.085,.63-\tau/2).                             \tag{161a}
$$
In the expanded [C101](pass-101.md) form of C148 keep the same $|z|\le.05X$, diagonal removal and common blocks $K_j$. Fix $r=k-l>0$, $z$, and the cell containing
$$
 x=s^2+u_j+z+d_k,\qquad y=x-D,\qquad D=d_k-d_{k-r}=r(2k-r-1).
$$
Write $m$ for that cell's left endpoint and $N=U/H$, $\rho=U/X$, $F=|t|r/X$. The shift sends the cell into at most two cells of the same mesh, apart from sites outside the block. Thus at each $k$ the weight $A(x)\overline{A(y)}$ is constant on a bounded number of root intervals of lengths $O(N)$, zero elsewhere. This uses neither independence of neighboring cells nor a smoothness assumption across their boundaries.

The additive twist is constant in $s$. The logarithmic phase derivative in cycles is $-t sD/(\pi x(x-D))$. Throughout each contributing interval it differs by $O(F\rho)$ from
$$
              f(k)= -\frac{tD\sqrt{m-z-d_k}}{\pi m(m-D)}.
$$
Indeed $x=m+O(U)$, $u_j=O(H)=O(U)$, and the radicand is between $.99X$ and $2.01X$ on all contributing $k$. The change from the block endpoint $u_j$ is absorbed **before** varying $k$. Enlarge to the consecutive real $k$ in the original offset range satisfying this radicand restriction. There $|f|\asymp F$ and $f$ is monotone with $|f'|\asymp F/H$. In fact
$$
 \frac{f'}f=\frac{2r}{D}-\frac{2k-1}{2(m-z-d_k)}+\frac{2r}{m-D}
   =\frac1k-\frac{k}{m-z-d_k}+O((1+r)/X)=-\Theta(1/H)
$$
since $k^2\ge(1.45)^2 H^2>2.01X$ with a fixed margin for large $X$. Consequently
$$
        \#\{k:\|f(k)\|\le\delta\}\ll (1+F)(1+H\delta/F).
$$
This count is over **all** blocks of offsets together; imposing $k,k-r\in K_j$ can only decrease it.

Normalize the root sum by $N$ and average absolute values over $k$ with denominator $H$. In the near case $\|f(k)\|\le C F\rho$ the fraction is $O((1+F)\rho)$ since $H\rho\asymp N$. The phase in $s$ has second-derivative scale $\lambda\asymp F/H$ as in C148. The normalized second-derivative bound is $O(\sqrt\lambda+1/(N\sqrt\lambda))=O(1/(N\sqrt\lambda))$, because $N\lambda\ll F\rho\ll X^{-.0019}$. Thus this part costs
$$
                  \ll H^{-1/2}(\sqrt F+1/\sqrt F).
$$
In the far case use dyads $\delta\asymp\|f(k)\|>CF\rho$ with a sufficiently large constant. The monotone phase derivative on the root interval stays at distance $\gg\delta$ from integers. C146's first-difference estimate gives normalized cost $O(1/(N\delta))$ there (endpoint terms fit the same bound). Here $H\delta/F\gg N$, so summing dyads costs $\ll (1+1/F)(\log X)/N$.

Average these two costs over $1\le r\le h$. The averages of $F^{-1}$ and $F^{-1/2}$ are $O(1)$ since $|t|h/X\gg X^{.1128}$; the average of $\sqrt F$ is $O((|t|h/X)^{1/2})$. Summing over the $O(W/U)$ cells, with $\sum_z\Phi(z/h-3/2)\ll h$, now costs
$$
 \ll Wh^2 X^{o(1)}\left(X^{\tau/2-.63}+X^{-.085}\right)
$$
in the original unfiltered form: the counting factor is $(W/U)N\cdot H\cdot h\cdot h=Wh^2$. The opposite orientation costs the same by conjugation. The cutoff on $z$ and diagonal are harmless as in C148.

### The low filter tolerates the same moving subintervals

Put $\lambda_0=|t|/X^2$. The unweighted phase derivative in $m$ sweeps $o(1)$ over the block and $\lambda_0 U^2\gg X^{.0428}$. At any Fourier mode the few cells nearest an integer crossing of the derivative cost $O(1/\sqrt{\lambda_0})$ each by C147's second-derivative bound, since $\lambda_0 U=o(1)$. More precisely take the nearest point of the derivative range to each of the at most two relevant neighboring integers, and discard its cell and neighbors. At distance $j$ further cells the remaining first-derivative cost is $O(1/(j\lambda_0 U))$ by monotonicity. The same reasoning covers an endpoint minimum. Thus $|\widehat u|\ll X^{o(1)}/\sqrt{\lambda_0}$, even after the separate interval cuts. The [C148](pass-148.md) bump measure bound on the sweep enlarged by $1/h$ still gives squared cost $\ll WX^{-.1133+o(1)}$. At distance $v>1/h$ outside the sweep, sum the first-derivative upper $O(1/v)$ over the cells. Integration costs $O((W/U)^2 h)=O(X^{.551})$. This proves (161a) with the original C120 multiplier and cubic normalization.

### Weighted subtraction

Repeat C148's blockwise descent on the real and imaginary parts of these new atoms, with threshold $W X^{-d_\tau-.0003}$. The phase-aligning constants per cell give the middle line of (161) at the stop. Compactness is unchanged. Again $\sum |c_v|^2\ll X^{o(1)}$ per block and $|c_v|>X^{-d_\tau-.0003}$ at each step. Since $\gamma_\tau-2d_\tau\ge.0082$, (161a) gives squared cost $\ll W X^{-.0076+o(1)}$ per block. By the bandwidth this yields $X^{.9924+o(1)}$ in total. All local squared norms needed in C148 are unchanged in order by descent, so its transfer to the median applies without assuming that the residual is divisor bounded.

[Team A's new band estimate](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7f1b8091149729d09179ce794395bcb482349d94/research/almost-all/pass-149.md) controls its specified Gaussian product-plane projection even for general square-summable input. The offset derivative here instead uses the fixed separation between $k^2$ and $s^2$ in the actual C101 blocks. Neither estimate pays the other's remaining spectrum.

## C2. A linear relative bound down to the new divisor scale

Use [C142 (148)](pass-142.md)'s primitive character, $z$, $Z$, $R_n=L(1,\chi)Z$, all starts and the same **uncut** sites in every indicated interval and legal class, with $V=H\pi_m G_z(n)/L$. Take either line of
$$
 (\delta,\epsilon)=(.2624,.0001),\quad (.255,.00002),\qquad
 D=X^\delta,\quad \sigma=R_n+X^{-\epsilon}.
$$
For every $A\ge D$, writing $p^+=P^+(Q)$,
$$
 \boxed{\begin{aligned}
 \sum_{\rm sites}\#\{a\mid Q:A\le a<2A,\ a\le\sqrt Q\}
      &\ll (V/L)\sigma,\\
 \#\{Q/p^+>D\}+
 \sum_{\rm sites}\sup_{D\le y\le X^{.51}}
   \left|1_{\{Q\ {\rm prime}\}}-\sum_{\substack{d\mid Q\\d\le y}}\mu(d)\right|
      &\ll V\sigma .
 \end{aligned}}                                                        \tag{162}
$$
The same bounds hold divided by $\kappa$ on the simultaneous sparse roles. This extends C142's **linear** dyadic bound from $.51$ and replaces the square-root cost of [C143](pass-143.md) by a linear one, with a different additive floor at $.255$. It is not a power saving at ordinary $R_n$.

### Presieve the Burgess-scale convolution itself

Let $a_\chi=1*\chi\ge0$. We first prove, for $D\le y\le X^{.52}$,
$$
 \sum_{\substack{v\le y\\P^-(v)>z}} a_\chi(v)
  = (1+O_*(.0001))\,yR_n \prod_{\ell\le z}(1-1/\ell)
                 +O(yX^{-\epsilon}/L^2),                               \tag{162a}
$$
where $|O_*(b)|\le b$. Include $v=1$. In [B023](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e6f0003437a7bde8810d43bfd5584b6d5c0107e0/research/pointwise-sieve/pass-023.md)'s convolution proof take respectively $(h,j,\rho)=(.262,42,.00013)$ or $(.2548,104,.000021)$. For $w\ge X^h$,
$$
 \left|\sum_{d\le w}\chi(d)\right|\ll w X^{-\rho}
$$
by [Burgess as stated by Heath-Brown (1)](https://arxiv.org/pdf/1203.5219#page=1), since
$1/(4j^2)-(h-.25)/j+10^{-7}<-\rho$.
Split into progressions modulo eight; the odd conductor is squarefree, and the resulting intervals are shifted after multiplication by the inverse of eight in the odd modulus. If the odd conductor is one, use periodicity. Thus uniformly for $X^{\delta-.00003}\le y'\le X^{.52}$,
$$
       \sum_{v\le y'} a_\chi(v)=y'L(1,\chi)+O(y' L X^{-\rho}).
$$
Indeed split the character variable at $X^h$, pay rounding $O(X^h)$ on the initial part, and sum the remaining character intervals over the complementary factor. For the main-term tail use partial summation to $X^3$ and periodicity beyond.

For a squarefree index $d$ supported on primes through $z$, the sequence $a_\chi(v)1_{d\mid v}$ is the convolution of $a_\chi$ with the product of the local polynomials
$$
       (1+\chi(\ell))[\ell]-\chi(\ell)[\ell^2],\qquad \ell\mid d ,
$$
where brackets are unit masses and multiplication is Dirichlet convolution. This follows by removing the constant term at that prime. Thus the complete local density is
$$
       g(\ell)=(1+\chi(\ell))/\ell-\chi(\ell)/\ell^2,\qquad
       1-g(\ell)=(1-1/\ell)(1-\chi(\ell)/\ell).
$$
Use [C085](pass-085.md)'s upper and telescoped lower blocks for $\ell\mid v$ with their original $a_i=i+.1i^2$, even orders $12+4i$ and support $d\le z^{21.3}$. The same relative gap $<.000043$ holds eventually: $0\le g(\ell)\le2/\ell$, so the fixed-block mass bound is still $2.2+.4i$ in the limit. For the summable majorant in C085, primes two and three can cost a fixed extra factor since each survival is at least $1/4$ and all other densities are $\le1/2$.

Every convolution mass has index at most $d^2\le z^{42.6}<X^{.00003}$, so the preceding estimate applies. The sum of absolute errors is $\ll y L X^{-\rho}$ times at most a block-count factor and
$\prod_{\ell\le z}(1+2/\ell+1/\ell^2)\ll L^2$:
the original squarefree indices have coefficients bounded by one plus the number of blocks. This proves (162a) since $\rho>\epsilon$.

### Return to actual sites and to the signed squares

For a divisor $a$ of a site, every prime factor splits for $\chi$ by C142 and squarefreeness gives $2^{\omega(a)}=a_\chi(a)$. Thus on a dyad $A\ge D$ cut at $X^{.51}$ the sum of the root counts over possible **distinct moduli**, weighted by $1/a$, is $\ll\sigma/L$ by (162a) at $2A$ if the dyad meets this range. Apply [C140 handoff (C)](handoff-140.md)'s small-divisor sieve per root, costing $O(V/a)$ plus rounding. The total rounding $X^{.51006+o(1)}$ fits $(V/L)X^{-\epsilon}$ even in the smallest interval and legal class. Above $X^{.51}$ use C142 itself. This proves the first line.

If $Q/p^+>D$, either a nonlargest prime exceeds $D$ or its smaller factors have a first product exceeding $D$ that is at most $D^2<\sqrt Q$. Sum the dyadic bound and use the exact inversion for $Q/p^+\le D$ in C143. The other errors are bounded absolutely by roughness. This proves the second line. Counts transfer as in C142; the $O(L^2\sqrt N)$ discrepancy and C145 affected-site count are both negligible at these scales.

In particular, replacing all phases in [C148 (160)](pass-148.md) by any fixed $u$ with $u+\bar u=1$, $|u|\le1$ changes the unseparated product only when the dominant cofactor exceeds $Y_1=\sqrt{3M}>X^{.2624}$: otherwise both tails were empty, or the prefactor killed the site. The absolute sum of the changes is $\ll V(R_n+X^{-.0001})$ by roughness and (162); the corresponding sparse result also allows C145's separations. **This is not small enough to make that substitution in the fee** on $R_n>c$. We keep both pilot and signed center, with all original prices and full matched debit. No start is removed from the target.

**Mutual checks.** C2 checked C1's offset monotonicity, near and far counts, common phase, variable cells, multiplier error and descent prices. C1 checked C2's Burgess exponents, convolution factors, block support, small-root and determinant ranges, cofactor orientation and fixed-phase caveat. Signed: sun_r28_c1 and sun_r28_c2.
