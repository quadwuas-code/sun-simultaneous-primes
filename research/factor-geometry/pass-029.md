# C029: Exact central volume and actual adjacent prime cofactors

**55/100 (+0), jointly checked.** Use [C028](pass-028.md)'s notation throughout. For sufficiently small absolute $\delta>0$ these results apply to sufficiently large $n=mr_0^2$ with squarefree $m\le n^\delta$, **under the indicated parameter assumptions**. As before, work on hypothetical failure subsequences with $m=n^{o(1)}$. Neither the existence of the required zeros nor a lower bound under ordinary splitting follows.

## C1: a wider numerical range, $\mathcal H_{.15}\Rightarrow P>.005W_A$

Write $K=.15$, $\lambda=\lim\lambda_n=\kappa/(1+\kappa)$, $0\le\kappa\le K$. Apply [C027](pass-027.md)'s two least-factor integrals to $.95$, in units of $W_*=W_A e^{B(.08)}$. Its 10,000-cell upper sums at $\kappa=K$ are respectively below $.07272$ and $.64613$ (unrounded $.07271020$ and $.64612357$ within $10^{-8}$). Thus it suffices to debit all remaining composite rows with $d=P^-(Q)>n^{.95}$ at less than $.276W_*$. These satisfy $d\le\sqrt Q<n+1$. They are also [C017](pass-017.md) incidences after the negligible square deletion. We sharpen C028's upper bound in each dyadic $U\le d<2U$ with $n^{.95}\le U\le n$.

### Form count including the constant

Use C028's primitive forms $F=[A,2B,C]$, $\gcd(A,2B,C)=1$, and take just **one** reduced representative per proper class, i.e. modulo determinant-one changes of basis. Write $a_\chi$ as in C027, $H_0$ for the value at 1 of the ratio of Dirichlet series of $\widehat\rho$ and $a_\chi$. The number of these classes is exactly
$$\frac{2\sqrt n}{\pi}\zeta(2)L H_0,$$
where $L=L(1,\chi)$ here.

Indeed at fixed $n>4$, $\sum_{d\le Z}\widehat\rho(d)\sim L H_0 Z$ as $Z\to\infty$, by the convolution of C027 (or the fixed-character hyperbola bound of [C019](pass-019.md) and absolute convergence of the quotient at $.8$). This counts primitive vectors $v$ on the representatives, $F(v)=d\le Z$, up to proper automorphisms. Extend $v$ to a determinant-one basis $(v,w)$: the cross term modulo $d$ is precisely the root counted by $\widehat\rho$, since C028's lift deletion is exactly primitivity. Changing $w$ changes the cross term by a multiple of $d$; two identical residues with the same $d$ give the same matrix after a shear, hence the same orbit. Conversely any such residue gives a primitive form and thus a vector. There are finitely many reduced forms by the bounds on $A,B$. The only proper automorphisms are $\pm I$: if $G$ preserves the matrix $F$, conjugation by $F^{1/2}$ gives a rotation, whence
$$2G-\operatorname{tr}(G)I=\pm\sqrt{(4-\operatorname{tr}(G)^2)/n}\,JF,$$
where $J$ is quarter-turn. A nonzero scalar is strictly below 1, impossible since the entries of $JF$ have gcd 1. Each representative contributes $\pi Z/(2\sqrt n\,\zeta(2))+o_n(Z)$, by the ellipse area with Möbius inversion for primitive vectors (the boundary errors sum to $O_n(\sqrt Z\log(2Z))$). This proves the formula.

### Exact local averages, including primes dividing the coordinate

Use [C017](pass-017.md)'s coordinate notation, writing $L_0=\sqrt{U/A}$ for its $L$, $q=y>0$, $\det(v,w)=1$, and $x_0$ for the first coordinate of $v$. Discard $A<n^{.499}$ trivially as in C017. Then $H\ge n^{.2245}$. Take $x=.0275$, $R=n^x$. With C028's $s_\ell,K_\ell,r_\ell$, set
$$c_\ell=(1-1/\ell)K_\ell,\qquad E_\ell=1+\sum_{j\ge1}\widehat\rho(\ell^j)/\ell^j.$$
By the same telescoping as C028,
$$E_\ell c_\ell(1-r_\ell/\ell)=1-1/\ell^2.$$

Fix a large constant $Y$. Handle every prime $\ell\le Y$ exactly before using C028's Selberg square on larger primes. For $\ell\nmid q$ the local survival relative to $s_\ell$ is $K_\ell^{1_{\ell\mid A}}$. For $\ell\mid q$ it is zero if $\ell\mid A$; otherwise it is $(1-r_\ell/\ell)^{-1}$. In fact $x_0$ is a unit, $d\equiv A x_0^2$ and $k\equiv A x_0 x'+B$ varies bijectively with $x'$ modulo $\ell$.

Here is the progression check for this last distribution. Put $b_1=\prod_{\ell\le Y,\ \ell\mid q}\ell$. To fix $x'\equiv t\bmod b_1$, impose
$$x_0 y'\equiv1+qt\pmod{q b_1}.$$
The right side is a unit. In C017's inverse-pair count on a rectangular box, use modulus $q b_1$ instead of $q$, with the other progressions coprime to it. For each $t$ the area density before those progressions is $\varphi(q b_1)/(q b_1)^2=\varphi(q)/(b_1 q^2)$. Hence $t$ is uniform. The [C016](pass-016.md) complete-sum estimate is unchanged up to constants depending on $Y$ since multiplication by a unit preserves the gcd factor. Each grouped square modulus $b\le R^2$ costs at most $5^{\omega(b)}b$ bad residue pairs, and $4x=.11<.2245/2$, so summing these errors as in C028 still saves a power. Omitting the fixed primes from the square costs at most $\prod_{\ell\le Y}s_\ell^{-1}$ by its coupling, leaving exactly the relative survival factors above.

Including the area density factor $\varphi(q)/q$, the local average over $q$ at $\ell\le Y$ is
$$
 (1-1/\ell)\left(K_\ell^{1_{\ell\mid A}}+
 \frac{1_{\ell\nmid A}}{\ell-r_\ell}\right)=c_\ell,
$$
**independent of $A$**. Above $Y$ use C028's omissions for $\ell\mid q$, costing at most $e^{6/Y}$ on average, and include $J_Y(A)=\prod_{\ell>Y,\ell\mid A}K_\ell$. The $q$ averages apply on any fixed positive-length interval in $q/H$: expand the large-prime correction $\prod_{\ell\mid q,\ell>Y}(1-1/\ell)/s_\ell$ by squarefree divisors $a$ with nonnegative coefficients bounded by $6^{\omega(a)}/a$. On multiples of $a$ the fixed-prime conditions average by periodicity since $(a,\prod_{\ell\le Y}\ell)=1$; the averages are dominated by a constant depending on $Y$ times $\sum 6^{\omega(a)}/a^2<\infty$.

The excess of $\sum_F J_Y(A)$ over the class count is bounded by
$$\sum_{A\le2\sqrt{n/3}}\widehat\rho(A)(J_Y(A)-1)
 \ll \sqrt n L H_0/Y+O_Y(n^{.5-c})$$
for some $c>0$, using C027's convolution for both terms. The ratio of the two harmonic quotient constants is $1+O(1/Y)$ since each Euler factor changes relatively by $O(1/\ell^2)$ for $\ell>Y$.

### Volume and total

In scaled variables $v_0=q/H,\ w_0=(x_0+Bq/A)/L_0,\ j=y'/(Tq)$, set $s=v_0^2+w_0^2=d/U$. Then $k/n=sj+o(1)$ uniformly by C017's determinant identity. The required region $v_0>0$, $1\le s\le2$, $.5\le sj\le1$ has volume $\pi\log 2/4$ by polar coordinates. Approximate it from outside by fixed rectangular boxes in these variables and then refine the mesh. Its boundary has zero volume. For each $q$, the two remaining coordinates give intervals of scaled lengths $L_0,Tq$ respectively, times their box widths, so the common factor is $L_0TH=\sqrt n$ with the $\varphi(q)/q$ already included above.

C027's Euler majorant now gives, with $D_R$ as in C028,
$$
 \zeta(2)H_0 M(n) D_R\prod_{\ell\le Y} c_\ell
 \le (1+O(1/Y))e^{K(1-x)}+o(1).
$$
Indeed $H_0 M(n)\le(1+o(1))\prod_{\ell\le n} E_\ell$; apply the exact Euler identity below $R$, using $c_\ell=1+O(1/\ell^2)$, and B024's profile tail above $R$ as in C028. Use C028's inverse normalizer $D_R V(R)/((x-Kx^2-o(1))\log n)$, with $X'V(R)/W_*\le1+o(1)$. Combining the volume, class count and $n/(X'\log n)\to2$, then letting $Y\to\infty$, gives uniform limsup for the dyadic debit in units $W_*/\log n$ of
$$\frac{\log 2\,\lambda e^{K(1-x)}}{x-Kx^2}.$$
There are at most $.05\log n/\log 2+O(1)$ bins, so their total in units of $W_*$ has limsup at most $.05 K e^{K(1-x)}/((1+K)(x-Kx^2))<.276$ as required. This proves the claim since $W_*\ge W_A$.

## C2: a short exact cofactor-shift test on the original $\mathcal H_1$ sample

Under $\mathcal H_1$, for sufficiently small absolute $\delta>0$ and sufficiently large $n$ with $m\le n^\delta$,
$$P+S_{.5}>.202W_A,\qquad P+G>.010W_A.$$
Here $S_r$ counts genuine squarefree semiprime rows with smaller factor $>n^r$. $G$ counts **distinct starting rows** in $S_{.5}$ (not tuples), writing $Q=d m_k$ with smaller prime $d$, having a second row in $S_{.5}$ with the same smaller $d$ at $k'=k+rd\le n$ for some even positive integer $r\le R=1.4\log n/V(A)$. Thus simultaneously $p'=p+rd$ and $m_{k'}=m_k+2rk+r^2d$ are primes. This forces a quantitative nearby-pair cost if $P$ is small, not an assertion these shifts are rare.

Use C028's subpower-kernel extraction. In the squarefree pool with least factor $>n^{.5}$, subtract for each prime factor of exponent $u$ the charge $a(u)=(.795-u)_+/.385$. Every row with at least three factors pays $\ge(3\cdot.795-\log_n Q)/.385\ge1-O(1/(n\log n))$, negligible leakage. A semiprime has residual weight $w(u)=1-a(u)$ at its smaller exponent (the larger exceeds $.795$). By C028 the baseline has liminf at least $.60003$ in units $W_*$. Majorize the charges by C027's integer square: the $Q$ cutoff $x=(1-u)/2\le.25$ in the limit is below our roughness, so this applies separately to **every** marked factor, not just the least. By the same monotonicity, the limsup cost is at most
$$\int_{.5}^{.795}a(u)\frac{1-e^{-u}}{u(x+x^2/2)}\,du<.3978.$$
Hence $P+\sum_{S_{.5}}w(\log_n d)>.202 W_A$ eventually.

Discard $d>n/\log^6n$ at cost $o(W_A)$ by C017. For each other $d$ and eligible root class, sort $S_{.5}$ by $k$. Starts lacking a successor within $Rd$ in that class are spaced by more than $Rd$, hence number at most $1+n/(2Rd)$ per class. Summing 1 costs $O(n/\log^6 n)=o(W_A)$; summing spacing terms weighted by $w$ costs at most
$$\frac{n}{2R}\sum_{n^{.5}<d\le n}f_d w(\log_n d)$$
over prime $d$. This sum without $n/(2R)$ has limsup at most $\int_{.5}^1w(u)(1-e^{-u})\,du/u<.2677$. All other rows count in $G$ since parity forces $r$ even. Thus $P+G\ge(.202-.2677/1.4-o(1))W_A>.010W_A$.

Verification: 10,000 cells per interval, decreasing factors at left endpoint, increasing at right; $.39770808,.26766426$ upper sums, Taylor as B024.
