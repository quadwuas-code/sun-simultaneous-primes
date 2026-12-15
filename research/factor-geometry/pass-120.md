# C120: Short factored shifts, actual pairs in power-modulus classes and a revised sparse test

**55/100 (+0).** Near squares a sufficient upper now involves only composite pairs, an explicit signed kernel and short shifts with prescribed factors. Separately, every start progression in a fixed power range contains a positive fraction of genuine long-window successes, even under possible real-zero suppression. The older sufficient test can flag actual successes in that hypothetical case. A lower charge retains a singleton-sensitive test, still open. These are internal deductions, not individual-start guarantees.

## C1. A prime-independent kernel with a short physical shift

This is a **new sufficient version**, not an equivalence with [C115 (93)](pass-115.md). It removes the entire prime-dependent clipping from the kernel and bounds the length of the surviving shifts. Keep [C095–096](pass-096.md)'s $X<s^2\le2X$, $H=\lfloor\sqrt X\rfloor$, $W=\lfloor X^{.24}\rfloor$, $h=\lfloor W/4\rfloor$, offsets $1.45H<k\le1.52H$, smooth $v$, log-prime transform $B$, and [C110](pass-110.md)'s full $T_0$.

Let $D=X^{.220}$ and take $w(m)=w_+(m)1_{P^-(m)>L^2}$ on composites in $(X,5X)$, using the **whole** positive stopping rule of [C114](pass-114.md) at this reduced $D$. Put $a_j=v(j/X)\log j$ and $b_m=a_m w(m)$. The kernel $C_{ij}$ below is real, symmetric and independent of every prime flag and weight. In the two sums use ordered indices $X<i,j<5X$ with
$$
           j=i+d t,\qquad X^{.522}<d\le X^{.523}\ \text{prime},
       \qquad 0<|t|<X^{.219},\quad t\in 2\mathbb Z .
$$
Define
$$
 \mathcal L=\sum_{p\ {\rm prime},\,m\ {\rm composite}} a_p b_m C_{pm},
 \qquad
 \mathcal U=\sum_{m,m'\ {\rm composite}} b_m b_{m'} C_{mm'} .
$$
Then
$$
 \boxed{\displaystyle
 \mathcal L\ge-O(X^{.9935})\quad\Longleftrightarrow\quad
 \mathcal U\le O(X^{.9935})\quad\Longrightarrow\quad
 \text{C095 (53) at }W=\lfloor X^{.24}\rfloor .}                         \tag{103}
$$
In particular either estimate suffices to get $\gg W$ starts each with $\gg H/L^2$ genuine pairs within the first $W$ integers to the right of most squares, with $O_A(H L^{-A})$ exceptional roots for every fixed $A>0$. The second test has no prime input slots, although it retains the large prime $d$, composite tests and the sieve. It does **not** restrict to coprime composites. Neither signed estimate is proved, nor would the conclusion give a hit at the square itself.

### Freeze a smooth geometric cutoff, then take a cubic moment

Fix a smooth real even $\psi$ supported in $[-1,1]$, between zero and one, equal to one on $[-1/2,1/2]$. Set
$$
 \phi(\xi)=1-\sum_{q\le X^{.24}}\sum_{r\bmod q}^{*}
                   \psi\big(Hq(\xi-r/q)\big)
$$
with periodized bumps. The supports are disjoint by rational spacing. Let $\phi_0$ be its Fourier truncation through $\lfloor X^{.74025}\rfloor$. For every $A>0$, $\|\phi-\phi_0\|_\infty\ll_A X^{-A}$ by repeated integration by parts: every scale $Hq$ is at most $X^{.74}$ and there are polynomially many centers. With $e_j(\xi)=e(-j\xi)$ and $M_{\phi_0}$ denoting multiplication define
$$
 R=X^{-.72} T_0^{3/2} M_{\phi_0},\qquad
 C_{ij}=\langle R e_i,R e_j\rangle .
$$
By [C118 (99)](pass-118.md) and (83c),
$$
 \sum_j C_{jj}\ll X^{.470+o(1)},\qquad \|R\|\ll X^{o(1)}.
$$
In physical coordinates $R^*R=X^{-1.44}M_{\phi_0}T_0^3 M_{\phi_0}$ is real symmetric. Each edge of $T_0$ has displacement $d_k-d_l=O(Hh)$ since the two offsets share a block. Thus **exactly**
$$
             C_{ij}=0\quad\text{if }|i-j|>X^{.7405}
$$
for large $X$, even though the original spatial bump has tails. This uses the integer power in the Gram matrix, not a locality assertion for $T_0^{3/2}$.

Write $A_0=RB$ and $B_0=R\sum_m b_m e_m$ over composites. Then
$$
                  \|A_0+B_0\|^2\ll X^{.9902+o(1)} .                      \tag{103a}
$$
Indeed apply C115's presieve proof with $E=X^{.020}$: the exceptional count is $\ll X E^{-.49+o(1)}$. The expanded lcm is at most $DE=X^{.24}$; wherever $\phi\ne0$ we have $\|j\xi\|\ge1/(2H)$ for every such modulus $j$ by reducing the nearest fraction. Smooth multiples are negligible there by [C112](pass-112.md), and the uniform Fourier approximation costs less than any fixed power. Parseval on the exceptional coefficients and the norm of $R$ prove (103a).

### Restrict the differences before testing the sign

Apply [C119 (101a)](pass-119.md)'s centered matching with the identity permutation to these vectors, and also with the composite vector in both coordinates. For all primes $d$ in the new range the total error is
$$
 \ll (X^{1-.522}+X^{.523})X^{.470+o(1)}\ll X^{.993+o(1)}.
$$
The composite diagonal, even repeated once per modulus, costs at most $X^{.523+.470+o(1)}$ by the trace and divisor bounds. A nonzero difference has at most one such prime divisor. The bandwidth forces $|t|\le X^{.7405-.522}<X^{.219}$, and both supported indices are odd. In the mixed sum the pairs are automatically coprime since $p>X$ and $|p-m|<X$, and satisfy C115's small-form exclusions by this bandwidth and the minimum gap $d$.

Writing $V=\sum_{X^{.522}<d\le X^{.523},\,d\ {\rm prime}}1/d\sim\log(.523/.522)$ we get
$$
 |\mathcal L-V\Re\langle A_0,B_0\rangle|+
 |\mathcal U-V\|B_0\|^2|\ll X^{.993+o(1)} .
$$
By (103a) and Young, either test is equivalent to $\|A_0\|^2\ll X^{.9935}$. This step requires the signed sums as written, not a bound from the sparsity of eligible pairs.

### Return directly to the original tiled problem

The difference between C096's signed bracket integral $\int B\sum_j A_j E_j$ and $\int\phi_0 B\sum_j A_j K_j$ is $O_J(X^{1.238})$. Indeed on the support of $\phi$ every $E_j=K_j$ because all its subtracted centered arcs are in the zero plateau. The part with $1-\phi$ lies inside $\mathfrak D$ and is paid by (55); replacing $\phi$ by $\phi_0$ costs arbitrarily little. This does not estimate the centered main terms individually.

With $f=\phi_0B$, Cauchy on the tiled linear inputs and [C101](pass-101.md)'s positive majorant bound the square of the latter integral by $O(X)\langle T_0 f,f\rangle$. If $\|A_0\|^2\ll X^{.9935}$, spectral Hölder gives
$$
 \langle T_0 f,f\rangle
 \le \|f\|^{4/3}\langle T_0^3 f,f\rangle^{1/3}
 \ll X^{(2+1.44+.9935)/3+o(1)}
 = X^{1.477833\ldots+o(1)} .
$$
Thus the prescribed bracket error is $\ll X^{1.239}$, sufficient by the [C095 handoff](handoff-095.md) for (53) at the smaller width. This argument does not assert a bound for the original greedy projection after reinstating its prime-dependent mask.

### Optional bilinear version: cancel every internal short denominator

There is also an equivalent signed version of the $\mathcal U$ upper using **only factored differences**. Let $x_{2j}=.50-.04j$ for $0\le j\le6$, $x_{2j+1}=.02+.04j$ for $0\le j\le5$, and $x_{25-i}=x_i$ for $0\le i\le12$. Thus successive sums alternate $.52,.48,\ldots,.52$. Take primes $\mathcal P_i$ in $(X^{x_i},2X^{x_i}]$, except at $i=13$ take $(2X^{x_i},4X^{x_i}]$, so adjacent sets are disjoint. Put $V_i=\sum_{q\in\mathcal P_i}1/q\asymp1/L$ and
$$
 U_i=\frac1{V_iV_{i+1}}
  \sum_{q\in\mathcal P_i,\ r\in\mathcal P_{i+1}}
     \sum_{\substack{m\ne m'\ {\rm composite}\\qr\mid m-m'}}
                  b_m b_{m'} C_{mm'} \qquad(0\le i<25).
$$
Each shift is now $qr t$ for even $0<|t|<X^{.261}$ by bandwidth. Preserve all multiplicities. Then
$$
             \sum_{i=0}^{24}(-1)^i U_i
                     =\|B_0\|^2+O(X^{.990+o(1)}).                     \tag{103b}
$$

Indeed write $F(\alpha)=\sum_m b_m e(m\alpha) R e_m$. With the diagonal included, the matching sum at $qr$ is $(qr)^{-1}\sum_{a\bmod qr}\|F(a/(qr))\|^2$. Reduced denominators are $1,q,r,qr$. Denominator one gives $\|B_0\|^2$ on every edge. The $q$ term after averaging depends **only on node $i$**, with value $V_i^{-1}\sum_{q\in\mathcal P_i}q^{-1}\sum_{a=1}^{q-1}\|F(a/q)\|^2$, and similarly the $r$ term on node $i+1$. Thus every internal node cancels exactly. The two endpoints cost $\ll X^{.970+o(1)}$ by the vector large sieve. The primitive $qr$ term per edge costs $\ll X^{.470+o(1)}(X/T+T)$ by the same sieve at $T=X^{x_i+x_{i+1}}$, since each such modulus has a unique factorization in that edge. Both choices give $.990$ in the exponent. Removing the diagonal costs $\ll T X^{.470+o(1)}$ on each edge. This proves (103b); estimating its alternating sum is open. Bounding only one uncentered edge at the same scale would be sufficient by positivity of the frequency squares, but we do not assert equivalence for one edge.

## C2. Real hits in every power-modulus start class and a lower-priced sparse test

Let $X<n\le2X$, $L=\log X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, and count genuine pairs in this long window. For every
$$
 1\le r\le X^{10^{-8}}/24,\quad a\bmod r,\qquad
 \mathcal B_r(a)=\{b\bmod r:((a+b)(a+b^2),r)=1\},\quad
 C_r(a)=r|\mathcal B_r(a)|/\varphi(r)^2
$$
we obtain
$$
 \boxed{\displaystyle
 \gg X/r\ \text{starts }n\equiv a\bmod r
 \text{ each have }\gg \eta C_r(a)M/L^2\ \text{genuine pairs}.}             \tag{104}
$$
Take $\eta=1$ unless there is a real exceptional sign **fully suppressed** at the legal lifts specified below. In that case $\eta=1-X^{\beta-1}\gg r^{-1/2}/L$. The fraction of starts does **not** lose a factor of $\eta$. This extends the mechanism in [C058](pass-058.md) through [C060](pass-060.md) to a power modulus and a larger offset scale. The argument here does not need C117's Gowers preprint. It neither controls a prescribed start nor gives this fraction for every offset class separately.

In particular, under [C119 (102)](pass-119.md)'s hypothetical sequence with $q=D$ and $r=q$, a positive fraction of the starts divisible by $q$ simultaneously have **actual hits and large old loss** $S_n\gg M(q/\varphi(q))/L$. Indeed $C_q(0)=q/\varphi(q)$; in C119's mean-square estimate for $G_z$ the good fraction can be taken $1-\epsilon$ for any fixed $\epsilon>0$, by decreasing the lower constant. Its hit upper and Markov still give large loss except on at most an $\epsilon+o(1)$ fraction. Take $\epsilon$ smaller than half the uniform fraction in (104). Such a sequence is not asserted to exist.

### Two estimates on unequal lengths

Put $I=(1.1X,1.8X]$, $J=(3M^2,5M^2]$, and $R=X^{10^{-6}}$. Allow $m\le X^{10^{-8}}=R^{.01}$, with legal residues $A=a'+b,\ B=a'+b^2\bmod m$. Let
$$
 P_A(\xi)=\sum_{p\in I,\ p\equiv A\ (m)}\Theta(p)e(\xi p),\qquad
 T_B(\xi)=\sum_{y\in J,\ y\equiv B\ (m)}\Theta(y)e(\xi y),
$$
where $\Theta$ is log prime, zero otherwise. For any $\lambda$ write
$$
 G_b(\xi,\lambda)=\sum_{k\in V,\ k\equiv b\ (m)}
                           e(\xi k^2+\lambda k).
$$
Use reduced arcs $\xi=h/d+t$ with $d\le R,\ |t|\le R/M^2$ as majors, including zero. For a polynomial $A_0(\xi)=\sum_{X<n\le2X}a_ne(n\xi)$ and any shift $\nu$, the complement satisfies
$$
 \int_{\rm minor}|A_0(\xi+\nu)T_B(-\xi)G_b(\xi,\lambda)|\,d\xi
       \ll \sqrt X M\|a\|_2 R^{-.45}.                                     \tag{104a}
$$
Use here **only** $\lambda=-\xi$ or $\lambda=j/c$, $c\le R^{.02}$. To verify it, take Dirichlet approximants $h/d$ with $d\le100M,\ |t|\le1/(100Md)$ and put $U=1+M^2|t|$. The quadratic bound is
$$
             |G_b|\ll M/\sqrt{dU}+\sqrt d\,L .
$$
Insert the congruence by additive characters at total coefficient mass one. Complete $e(hk^2/d)$ with coefficients $\le\sqrt{2/d}$ as in [C094](pass-094.md). The linear frequencies are shifted arbitrarily. All but the nearest to zero cost $O(dL)$ before the coefficient bound, by monotone first differences since $|t|(2k+1)<.05/d$. On the closest frequency the bound $O(M/\sqrt U)$ follows trivially if $U\le2$; otherwise consecutive phase differences within $\sqrt{|t|}$ of an integer occupy $O(1+|t|^{-1/2})$ positions, and the first-difference estimate on the other intervals gives the same cost.

For each dyadic group $d\asymp D', U\asymp U'$ the integral of $|A_0|^2$ on its assigned pieces is $\ll (U'/M^2)(X+(D')^2)\|a\|_2^2$ by [C117](pass-117.md)'s arc-mean large sieve at each shift. Cauchy and $\|T_B\|_2\ll ML$ give, in units $\sqrt X M\|a\|_2$, the cost
$$
 O\!\left(L\left((D'U')^{-1/2}+\sqrt{D'/(XU')}\right)\right)
$$
for the first quadratic term **when the bound on that term is $M/(\sqrt d\,U)$**. With only $M/\sqrt{dU}$ one instead gets $O(L((D')^{-1/2}+\sqrt{D'/X}))$, still enough when $d>R$. The second quadratic term costs $O(L^2\sqrt{M/X})$ by Parseval.

It remains to check $d\le R$ outside the majors, so $U>R$. If $U>X^{.1}$ use $|G_b|\ll M X^{-.05}+\sqrt d\,L$ and global Parseval: the normalized cost is $\ll L (M X^{-.05}+\sqrt R\,L)/\sqrt X$, sufficient since $.52501-.05<.5$. For $U\le X^{.1}$, after inserting the offset congruence every completed linear frequency is a rational of denominator dividing $mcd$ plus either $-t$ or zero (use $c=1$ in the first case). Any nonzero rational is at distance at least $1/(mcd)$ from integers; the moving perturbation is $O(U/M)=o(1/(mcd))$. The closest such mode costs $O(mcd)$ before its coefficient by first differences, and all other noncentral modes cost $O(dL)$ together. A zero rational mode costs $O(M/U)$ since the derivative is of order $U/M$ over $V$. Hence
$$
       |G_b|\ll M/(\sqrt d\,U)+mc\sqrt d\,L .
$$
This gives the first displayed dyadic cost with $(D'U')^{-1/2}$ and $\sqrt{D'/(XU')}$; the added term costs $O(L^2 R^{.53}/\sqrt X)$ by Parseval. Summing the dyadic groups proves (104a).

On the major arcs compare the progression sum with its integral on classes modulo $[m,d]$ for $\lambda=-\xi$, or $[m,d,c]$ for $\lambda=j/c$, $c\le R^{.02}$. Here brackets denote lcm. The individual error is $O(R^3)$ by total variation. The leading term is $1/m$ times the conditional complete average at $k\equiv b\bmod m$ times $\int_V e(t f(v))\,dv$ with $f(v)=v^2-v$ or $v^2$, respectively. Each integral is $\ll M/(1+M^2|t|)$ by integration by parts.

For the prime sums use [Thorner-Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) at height $F_0=R^{12}$ with the [C103](pass-103.md) cutoff $a_\rho=1-\Re\rho<.00008$. Use a common list of primitive zeros of conductor $\le R^{1.01}$ for all choices of $m$, including zeta, with the constant term separately. For a wave $\rho$ induced by primitive $\psi$ set $b_\rho(x)=-x^{\rho-1}$, and put $b_1(x)=1$, $\psi=1$, $a_1=0$ for the constant. As in C103 enlarge conductor to $F_0$ only for the bound. There is at most one occurrence with $a_\rho<1/(50\log F_0)$, a simple real outlier $\beta$ of real character $\chi$ of conductor $w$ if present. Write $\delta=1-X^{\beta-1}$ or 1 if absent. Then
$$
                   \sum_{\rho\ne1,\beta} X^{-a_\rho}<10^{-12}\delta.
$$
Indeed C077's [repulsion](https://arxiv.org/pdf/2410.06082v3#page=1) and [zero count](https://arxiv.org/pdf/2208.11123#page=2) give the C103 bounds $10^{90}e^{-1/(100\tau)}$ or $10^{90}(704\tau\delta)^{1/(44\tau)}$ at the even smaller $\tau=\log F_0/L=.000012$. This is a **joint** sum, not a per-class error to be summed over all fractions.

For an interval of scale $Z=X$ or $M^2$ and any unit class modulo $[m,d]$, the cumulative error after retaining these waves is
$$
 \ll Z L^3/F_0+\sqrt Z L^2+Z^{1-.00008}F_0 L\ll ZR^{-11}
$$
as in C103. Partial summation and summing the classes cost $O(R[m,d])$, giving
$$
 P_A(h/d+t)
 =\frac1{\varphi(m)}
   \sum_{\rho} C_{A,\psi}(h/d)\int_I b_\rho(x)e(tx)\,dx+O(XR^{-8}),       \tag{104b}
$$
and likewise $T_B$ with $J$ and error $O(M^2 R^{-8})$. Here $C_{A,\psi}$ averages $\overline{\psi(u)}e(hu/d)$ on unit lifts of $A$ modulo the lcm of $m,d$ and the conductor of $\psi$. It vanishes if that conductor does not divide $[m,d]$ by primitivity. Use modulus two for modulus one. In (104a)'s dual normalization, substituting the prime and quadratic approximations in the major integrals costs $O(\sqrt X M\|a\|_2 R^{-4})$, even with an extra factor $R^{.03}$ in coefficient mass: use $\|A_0\|_\infty\le\sqrt X\|a\|_2$ and major length $O(R^3/M^2)$. For $A_0=P_A$ substitute its approximation too at total cost $O(XM R^{-4})$ by the same bounds.

### First moment including slow waves

Integrate $P_A(\xi)T_B(-\xi)G_b(\xi,-\xi)$. This counts actual pairs in the prescribed cell with $p\in I$ weighted by $\log p\log Q$, since $Q=p+k^2-k\in J$ and $n=p-k$ lies in the shell. For each pair of waves in (104b) extend the rational coefficient sum and the real integral as in C058. Here are the necessary changes.

* For the two primitive conductors take $u$ their lcm with $m$. Every nonzero prime coefficient has frequency $j/u+v/s$, $s$ squarefree coprime to $u$, $(v,s)=1$, and value at $j/u$ times $\mu(s)/\varphi(s)$. This follows by averaging on additional unit lifts. Parseval in $j$ gives squared sum $u\varphi(m)/\varphi(u)\ll m L^{O(1)}$ for either prime side. The conditional quadratic coefficient has modulus $\le\min(1,\sqrt2 m/\sqrt d)$ by differencing. Thus the total absolute product sum is $\ll mL^{O(1)}$ and the tail $d>R$ is $\ll m^2 L^{O(1)} R^{-1/2}$ by summing $1/\varphi(s)$ times $\sqrt2 m/\sqrt{\max(R,s)}$.
* The integral of each absolute product costs $\ll XM X^{-a_\rho-a_{\rho'}}$, and the tail $|t|>R/M^2$ gains $R^{-1/2}$. Use the linear-prime integral in sup norm, the quadratic-prime integral in $L^2$ by Plancherel, and the offset integral in $L^2$ by its displayed decay. This avoids differentiating the complex waves at a height much greater than $R$.

By Fourier inversion and CRT the main count is therefore
$$
 \frac{\mathfrak C_m}{\varphi(m)^2}\int_V\int_I
     \sum_{\rho,\rho'} b_\rho(x)b_{\rho'}(x+v^2-v)\,
         E_{\psi,\psi'}\,dx\,dv,\qquad
 \mathfrak C_m=\prod_{\ell\nmid m}\left(1+\frac1{(\ell-1)^2}\right),
$$
up to $O(XM R^{-.4})$ including the minor arcs. Here $\ell$ ranges over primes, and $E_{\psi,\psi'}$ is the average of $\overline{\psi(p_0)\psi'(p_0+k_0^2-k_0)}$ on lifts of $p_0\equiv A,\ k_0\equiv b\bmod m$ modulo $u$ with both outputs units. Indeed additive orthogonality gives the relation of the two prime residues. At primes of $m$ the relation is automatic at the prescribed level, giving the factor $m$ that cancels the offset denominator. At other primes the legal count is $(\ell-1)^2+1$ out of $\ell^2$ before normalizing by the prime unit densities. Higher powers just lift the same conditions. Thus the completed multiplier has modulus at most its unsigned value, without any logarithmic loss on slow waves.

Terms involving any nonexceptional zero in the integrand have total modulus $<10^{-10}\delta$. For the constant and exceptional waves apply the sign selection of C058 and [C059](pass-059.md):
* If there is no outlier or $w\nmid24r$, take $m=r$, $a'=a$, all legal $b$, $\eta=1$. In the latter case some odd prime $\ell\ge5$ divides $w$ but not $r$, and the three sign averages have modulus at most $1,1,\ell$ respectively divided by $(\ell-1)^2+1$, leaving at least $10/17$ as in C058.
* Otherwise take $m=[r,w]\mid24r$ and a lift $a'$ of $a$. If any lift has quadratic sign not identically $+1$ on its legal cells, take such a lift and the positive fraction with both signs negative, $\eta=1$. Otherwise take a lift and the half with linear sign negative and quadratic sign positive, $\eta=\delta$. These fractions are C059's local calculation: the largest odd conductor prime tends to infinity for an outlier, and the nonconstant quadratic sign has mean at most $1/2$. The real product on selected cells is at least $\eta$. In the last case $\eta\gg m^{-1/2}/L$ by [Bennett et al., Proposition 1.11](https://arxiv.org/pdf/1802.00085#page=9) as in [C077](pass-077.md), since $w\mid m$.

Hence for each selected $b$, writing $N_b$ for the number of actual hits in $V$ of that residue, and $U_m=Mm/(\varphi(m)^2 L^2)$,
$$
 \sum_{X<n\le2X,\ n\equiv a'\ (m)} N_b(n)\gg (X/m)\eta U_m .             \tag{104c}
$$
The power error fits even in the last case because $m\le R^{.01}$.

### Second moment without losing the small factor

Use C060's Selberg upper $W$ on the linear prime, now of radius $R^{.01}$ and supported on primes $5\le\ell\le R^{.0001}$ not dividing $m$. Its proof gives
$$
 W(p)=\sum_{c\le R^{.02}}\gamma_c\sum_{j\bmod c}^* e(jp/c),
 \qquad |\gamma_c|\le12^{\omega(c)}/(c G_0),\qquad G_0\gg L\varphi(m)/m .
$$
Here $c$ is squarefree, $(c,m)=1$ and the total absolute coefficient mass is $\le R^{.03}$ eventually. For any $\|a\|_2=1$ supported on the start shell, pair it with
$$
 F(n)=\sum_{k\in V,\ k\equiv b\ (m)}
          1_{n+k^2\in J,\ n+k^2\equiv B\ (m)}\Theta(n+k^2) W(n+k).
$$
Each $(c,j)$ contributes the integral in (104a) without absolute values, with $\nu=\lambda=j/c$. Minor and approximation errors together are $O(\sqrt X M R^{-.4})$. On the majors the conditional complete quadratic coefficient vanishes unless $c\mid d$, by translation by $[m,d]$. We bound the remaining terms of **one** quadratic-prime wave in (104b) in the Euclidean norm over distinct output centers $h/d+j/c$.

Let $u$ be the lcm of $m$ and this wave's conductor, and $d_0$ its conductor part supported outside the primes of $m$ (including powers). Write $h/d=z/u+v/s$ as above. For a nonzero coefficient the reduced denominator of $z/u$ is divisible by $d_0$ by primitivity on those primes. Thus the conditional quadratic coefficient is at most $\sqrt{2/(d_0s)}$ by the same differencing, unaffected by the added linear term. Also $c=c_0 c_1$ with $c_0\mid d_0,\ c_1\mid s$. Write the output center as $z'/u+g/f$ with $(g,f)=1$, $f\mid s$.

Fix $f,g$. For given $s,c,j$, the shift specifies $v\bmod s$ and translates $z$ to $z'$; discarded terms can only reduce the norm of this particular vector. By Parseval the input prime-coefficient vector at denominator $u$ has norm $(u\varphi(m)/\varphi(u))^{1/2}=(m d_0/\varphi(d_0))^{1/2}$. The triangle inequality over the choices and the at most $c$ numerators gives a norm over $z'$ of at most
$$
 \ll \frac{\sqrt m}{G_0}
   \frac{13^{\omega(d_0)}}{\sqrt{\varphi(d_0)}}
   \sum_{s:\ f\mid s}\frac{13^{\omega(s)}}{\varphi(s)\sqrt s}
 \ll \frac{\sqrt m}{G_0}\frac{26^{\omega(f)}}{f^{3/2}},
$$
where the sum is over squarefree $s$. The conductor factor is uniformly bounded by divisor estimates. Squaring and summing over $f,g$ costs a constant. This norm omits the prefactor $1/(m\varphi(m))$ and the two real integrals.

Distinct output centers have denominator at most $R$ since $c\mid d$. At each fixed shift $t$, the large sieve gives norm $\ll\sqrt X$ for $A_0$ on these centers translated by $t$, as $R^2\ll X$. Integrate the offset and prime transforms by Cauchy at cost $\ll M X^{-a_\rho}$ as before. If $\eta=\delta$ in the suppressed case, the exceptional character is **constant** on $B\bmod m$; combine its term with the principal one before this step. Their integral then has weight $1-y^{\beta-1}=O(\delta)$ on $J$ with the very same arithmetic coefficients, giving the factor $\delta$. Other waves sum to $O(\delta)$; when $\eta=1$ use the ordinary absolute bound. Thus by duality
$$
 \|F\|_{\ell^2(X,2X]}\ll \sqrt{X/m}\,\frac{\eta M}{\varphi(m) G_0},
 \qquad
 \sum_{X<n\le2X,\ n\equiv a'\ (m)} N_b(n)^2\ll(X/m)(\eta U_m)^2 .
$$
Every counted hit contributes at least $L$ to $F$, with no negative contributions. This **restricted** norm is important: a full output norm at length $M^2$ would lose a power. Combining with (104c) gives $\gg X/m$ starts with $\gg\eta U_m$ hits in each selected offset class, allowing different starts for different classes. Double count the incidences as in C059 and use $m/r\mid24$ and $C_m(a')\asymp C_r(a)$ to prove (104).

### A sparse replacement with a constant success price

Use the same candidates, sparse layout and admissibility tests as [C115](pass-115.md), and $g$ and $T=X^{2.5\cdot10^{-12}}$ as in [C103](pass-103.md). On each candidate replace the raw three entries by
$$
 \lambda=X^{-.00002},\qquad
 x'_k=\lambda-g(Q),\quad y'_k=((\Pi_T-1)g)(Q),\quad
 c'_k=(\Pi_Tg)(Q)-\lambda,
$$
zero otherwise. Thus $x'=y'-c'$, with unchanged full rational exclusion on the exterior **before** the candidate restriction; $c'\gg\log L$ by C103. There is no raw composite phase. This is a **different sufficient test**, not an estimate for (94a).

Put $S'_n=\sum_k x'_k$, $\mathcal H'=\sum_n(S'_n)_+^4$. Recompute C115's $\mathcal W_{\rm s}'$ with these entries, requiring (94b) for $x'$ in the certificate. On each training role distribute the positive part of its total **uniformly over its composite candidates**, or zero if that part vanishes. On a positive role more than half its candidates are composite since each hit costs at least $L-\lambda$. The normalized ceiling is therefore $O(L^3/N)$, and each entry is at most $\lambda$. No run-length rule is needed. C113's marginal contraction and C114's divisor truncation on these measures use only this ceiling, the unchanged insertion counts and the $O(L)$ raw bounds. The concentration and final Young argument of C115 consequently give, on every member of one certified family,
$$
 \left|\mathcal W_{\rm s}'-\mathcal H'/\kappa^4\right|
      \le\epsilon\mathcal H'/\kappa^4+O_\epsilon(XN^2 L^8).
$$
Here $N\asymp X^{.50016}$ and $\kappa$ is as in C115. A missing row still has $S'_n/\kappa\gg\lambda N/L^3$ by C085. Thus the **open** upper $\mathcal W_{\rm s}'\ll X^{1.0001}N^2$ on one certified member still excludes a single failure, since $\lambda^4N^2/X^{1.0001}\asymp X^{.00014}$.

By (104), in every stated progression a positive fraction now have $S'_n\le-c\eta C_r(a)M/L$: here $c>0$ is absolute, the total charge is at most $\lambda M$, $C_r(a)\gg1/L$ by the local root counts and Mertens, and $\eta\gg X^{-5\cdot10^{-9}}/L$. This margin also beats the sparse errors after division by $\kappa$, so their bills vanish on every certified member, including a positive fraction of the hypothetical old large-loss rows just discussed. This does not prove vanishing on **all** suppressed rows or a converse to (102). With C117's additional input, the new bills also vanish except on $O_A(XL^{-A})$ starts, directly by its genuine hit count. Neither fact supplies the required one-sided upper.

### Optional cross-check through A119's actual double composites

In this modified test choose [A119 (1)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b8c16861bf6745902f45e76c43d2285c1964b74b/research/almost-all/pass-119.md)'s marks on $V$ with its square-root cutoff and deterministic legal choices. Except on $O(\sqrt M)$ unmarked offsets per start, its second moved start $n+t$ at offset $k-v$ keeps $Q$ exactly and forces the linear partner composite. Thus writing $C$ for A119's double-composite indicator we can replace the raw prime term $g(Q)$ in both $x'$ and $y'$ by
$$
          (\log Q)\,1_{\rm marked}\,(1-C(n+t,k-v)),
$$
with zero on unmarked offsets. Do not change the projected terms. Add the unmarked sets to C115's simultaneous count requirements. The replacement changes each sparse role total by at most
$$
              O(L(L+\sqrt M/b))=X^{.237655+o(1)}
$$
with the **block length** $b=\lceil X^{.02485}\rceil$, within the $L^2\sqrt N$ error. Recompute the training weights uniformly on positive entries (including any unmarked hits) and repeat the same calibration. The conclusion still compares to the **unchanged** $\mathcal H'$ because only the role error in (94b) is needed. This extra version is a physical replacement after selection, not an assertion that the altered $y'$ has the original exterior support. The new predicate reads off the same prime bit, not an independent event, and the moved starts need not belong to this shell.

**Mutual checks.** C2 checked the smooth cutoff, exact physical bandwidth, trace and presieve price, signed tiled bracket and alternating denominator identity. C1 checked (104a) on the two required slope types, common zero list, conditional lift norms, twisted quadratic factors, output-center grouping, exceptional sign, sparse prices and A119 coda. Council and handoff follow separately.
