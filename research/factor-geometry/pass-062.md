# C062: Genuine quadratic primes and almost-prime linear values on almost every translated row

**55/100 (+0).** These are internal deductions, not a simultaneous-prime lower bound on every input. In contrast to [C061](pass-061.md)'s positive fraction with both values prime, we get a stretched-exponential exceptional count **in every translated block at that same length**, giving up primality of the linear value. The key distinction is control of a prescribed signed divisor sum, not of individual errors summed in absolute value.

Fix $17/30<\theta\le1$, $L=\log X$, $Y=\lfloor X^\theta\rfloor$, $H=\lfloor\sqrt Y\rfloor$, $V=(H/2,H]$, $J=(X,X+3Y]$, $P=n+k$, $Q=n+k^2$. For all sufficiently large $X$, outside $O_\theta(Y\exp(-c_\theta L^{.272}))$ starts $X<n\le X+Y$, the following holds simultaneously for every $r\le\exp(L^{.27})$ and every $b_0\bmod r$ with $(r,(n+b_0)(n+b_0^2))=1$:

* There are $\gg H\exp(-4L^{.28})$ offsets $k\in V$, $k\equiv b_0\bmod r$, with **$Q$ prime and $P$ squarefree with every prime factor $\ge Y^{.1188}$**. In particular $P$ has at most 14 prime factors, at most 8 when $\theta=1$.
* The exceptional bound is absolute, not relative to the potentially much smaller set of starts lacking any simultaneous prime pair. Even the union of our exceptional rows could include every actual failure.

## Cells, phases and weights

Use C061's same AP level $D=\exp(L^{.29}+L^{.27})$ and possible exceptional character of conductor $w$. Its endpoint proof also holds for $\theta=1$ by using any fixed smaller exponent in the choice of truncation height and the actual length bound $3Y$ for the integrals. Set
$$
 (m,K,z_0)=
 \begin{cases}
 ([r,w],\,\exp(L^{.285}),\,\exp(L^{.282})),&w\text{ present and }w\le\exp(L^{.28}),\\
 (r,\,\exp(L^{.275}),\,\exp(L^{.272})),&\text{otherwise}.
 \end{cases}
$$
Thus $m^{O(1)}L^{O(1)}=z_0^{o(1)}$, $mK\le D$. In the first case $m\le\exp(2L^{.28})$ and we retain the character on each cell. In the second case, if present, $w>mK$ and it does not enter the AP estimates at $[m,d]$ for $d\le K$. Work first in a fixed cell $n\equiv a$, $k\equiv b\bmod m$ with $(m,(a+b)B)=1$, $B=a+b^2$. Put
$$
 T_*(x)=\Theta(x)1_{x\in J,\,x\equiv B\ (m)},\qquad
 F(n)=\sum_{k\in V,\,k\equiv b\ (m)}T_*(n+k^2)W(n+k),
$$
where $\Theta$ is the log weight of genuine primes. The signed weights $W$ below may depend on $X$ and the cell but **not on the individual $n$ within it**.

## C1. A square-root-in-$H$ divisor range for shifted Fourier minor arcs

Keep [C060](pass-060.md)'s transform notation with $T_*$ from [C061](pass-061.md), and use $W(x)=\sum_{d\mid x,\ d\le D_0}a_d$, squarefree support prime to $m$, $|a_d|\le\tau(d)^A$ for fixed $A$. Take $D_0=Y^{1/4-\delta}$ with any fixed $0<\delta<1/4$; below we use $\delta=.01$. By expanding divisibility,
$$
 \gamma_c=\sum_{c\mid d}a_d/d,\qquad |\gamma_c|\ll_A \tau(c)^A L^{O_A(1)}/c .
$$
This follows by Euler product over primes $\le D_0$. We prove the discarded norm in C060 (1) is still $\ll\sqrt Y H K^{-1/3}$ at this enlarged range.

Assign every **input** frequency $\xi$ a reduced approximant $j/d$, $d\le H$, $\xi=j/d+t$, $|t|\le1/(dH)$ by Dirichlet, preferring C060's disjoint arcs $d\le K$, $|t|\le K/Y$ where applicable, breaking any ties measurably. Put $R=d\max(1,H^2|t|)\le H$. Expand the congruence on $k$ into $m$ linear phases $\mu/m$ with coefficients of modulus $1/m$, and $e(jk^2/d)$ into linear phases $a/d$ with coefficients of modulus $\le\sqrt{2/d}$ by squaring and differencing. We must bound
$$
 S(\lambda)=\sum_{k\in V}e(tk^2+\lambda k),\qquad
 \lambda=a/d+h/c+\mu/m,\quad (h,c)=1.
$$
Uniformly $|S|\ll H\sqrt{d/R}$: for $|t|\le H^{-2}$ this is trivial, otherwise use the second-derivative test $O(H\sqrt{|t|}+|t|^{-1/2})$ since $|t|\le H^{-1}$. If $\|\lambda\|>4R/(dH)$ the first-derivative bound gives $|S|\ll1/\|\lambda\|$ by distance of the phase derivative from integers.

Consider first **only nonzero** $\lambda\bmod1$, and group by dyadic $R\asymp R_0$. As an operator from $\widehat T_*(\xi)$ to $\widehat F(\alpha)$ each term is translated by $h/c$. Its sum has absolute row bound $\ll Y^{o(1)}D_0 H/\sqrt{R_0}$: at fixed output and $c,h,\mu$, only $O(1)$ of the $a$ have distance $\le 4R/(dH)$ since $R\le H$; among farther phases bound the nearest two individually by $H\sqrt{d/R}$, the rest by harmonic summation $O(d\log(2d))$. Include the Gauss coefficient and use $d\le R\le H$. Sum over $h,c$ with $\sum c|\gamma_c|\le D_0 Y^{o(1)}$.

At fixed **input**, hence fixed $d,t$, the absolute column bound instead is $\ll Y^{o(1)}D_0\sqrt{R_0}$. For fixed $c,\mu$, let $h$ run over *all* residues mod $c$ and $a$ over all residues mod $d$. This lists the shifted grid of spacing $1/q$, $q=[c,d]$, each point repeated $(c,d)$ times. Omitting zero, the distance to an integer is at least $1/(mq)$. Consequently the number within $4R/(dH)$ is $\ll m c R/H$ counting repetitions, and the sum of inverse distances for all nonzero points is $\ll mcd\log(2q)$. The near terms cost $\ll mc\sqrt R$ after the Gauss coefficient, the farther terms $\ll mc\sqrt d\log(2q)$, proving the column bound. The zero phases must be excluded **before** this upper count. Cauchy on the weighted translate sum followed by translation in its integral (Schur's test) bounds the norm by the geometric mean of the row and column bounds times $\|\widehat T_*\|_2$. Including $O(L)$ bins this costs at most
$$
 Y^{o(1)}D_0\sqrt H\,\sqrt Y=o(\sqrt Y H/K)
$$
because $D_0\ll\sqrt H\,Y^{-\delta}$.

The zero phases together give the complete coefficient in C060, vanish unless $c\mid d$ since $(c,m)=1$, and have total coefficient $\ll d^{-1/2}$ for each $c,h$ by the Gauss expansion. Use $S(0)$ **without** integral substitution until $d\le K, |t|\le K/Y$. On the other terms the C060 shifted overlap proof applies with $U=H$, $A_d(t)=H/\sqrt{d\max(1,H^2|t|)}$: at fixed $t$, both input and output reduced centers have denominators at most $\min(H,1/(H|t|))$, with individual widths bounded by $1/(dH)$ for input and $1/(vH)$ for output denominator $v\mid d$. The output arcs now have bounded multiplicity on each dyadic $v$-scale (spacing $\gg v^{-2}$), so pay $O(\log H)$ in squares by Cauchy across scales. The input assignment is disjoint. The same $\sqrt{v/d}$ column gain and $d^{o(1)}$ divisor costs give norm $\ll\sqrt Y H K^{-1/3}$ since the discarded terms have $R\gg K$. Among retained terms also discard denominators with prime-to-$m$ part $s>K/m$ by the very same zero-phase Schur estimate, since then $d>K/m=K^{1-o(1)}$. This leaves all $R'/m+v/s$ once $s\le K/m$ is fixed and prime to $m$. On the retained arcs replace $S(0)$ by $\int_V e(tx^2)\,dx$ at cost $O(1+K)$ per term by variation; now $c\mid d\le K$ so even full triangle loss is negligible. This proves the asserted bound without a $D_0$ loss against a stretched exponential.

On these retained arcs C061's AP formula at $[m,d]\le D$ gives the untwisted coefficient $C_{B,0}(-j/d)/\varphi(m)$ multiplying $\int_J F_B(x)e(-tx)\,dx$, where $F_B(x)=1-\chi(B)x^{\beta-1}$ if the character is retained at $w\mid m$, and 1 otherwise. The AP replacement errors are negligible in the stated norm by C061. For $\alpha=j/d+h/c+t$ use Fourier inversion with the factor $e(n\alpha)$. Extending $t$ to the whole real line costs $O(H K^{-1/2+o(1)})$ per $n$ **in total**: the two integrals are $\ll Y/(1+Y|t|)$ and $\ll H/(1+Y|t|)$, and the absolute coefficient sum is $K^{1/2+o(1)}$ by [C058](pass-058.md)'s prime projection (write $d=l s$, $l\mid m$, $(s,m)=1$, $s$ squarefree), Gauss and $\sum_{c\mid d} c|\gamma_c|\ll d^{o(1)}L^{O(1)}$. Indeed at each $d$ sum $\varphi(d)$ frequencies with coefficient $\ll1/(\varphi(m)\varphi(s)\sqrt d)$ before the divisor cost, then sum $d\le K$. Here $d^{o(1)}$ can be bounded uniformly by $K^{o(1)}$ via the maximal divisor bound. The resulting continuous integral is $\int_V F_B(n+v^2)\,dv$ by Fourier inversion, as $n+v^2\in J$ on our interval. The remaining rational factors are evaluated below.

## C2. The exact conditional projection, including the rare quadratic sign

Put $\rho_p(n)=\#\{u\bmod p:n+u^2\equiv0\bmod p\}$ and let $c_s$ be the Ramanujan sum. Define
$$
 U_n=\prod_{p\le z_0,\ p\nmid m}\frac{p-\rho_p(n)}{p-1},\qquad
 g_n(p)=
 \begin{cases}
 1_{p\nmid n(n+1)}/(p-\rho_p(n)),&p\le z_0,\\
 1/p,&p>z_0
 \end{cases}
 \quad(p\nmid m)
$$
with multiplicative extension to squarefree arguments. For any **one** prescribed polynomial as above, off $O(Yz_0^{-1/4})$ starts in this cell we have
$$
 F(n)=\frac{\int_V F_B(n+v^2)\,dv}{\varphi(m)}
 \left(U_n\sum_d a_d g_n(d)+O_A(\exp(-cL^{.003}))\right).             \tag{1}
$$
Indeed the prefactor is $\gg Hm^{-3/2}$, even for $\chi(B)=+1$, by the class-number estimate in C061. The discarded Fourier norm costs $O(Y K^{-1/3})$ exceptional rows by Chebyshev at threshold $H K^{-1/6}$; the pointwise integral tails also fit after division. In (1) the additive error **inside** the parentheses is relative to the original, possibly suppressed, prefactor.

Write $j/d=R'/m+v/s$ in lowest components off $m$, $s\le K/m$, $(v,s)=1$. The prime coefficient is $e(-R' B/m)\mu(s)/\varphi(s)$ before the prefactor, so only squarefree $s$ survive and $c\mid s$. Summing over all $R'\bmod m$ cancels the $1/m$ in the offset completion because $n+b^2\equiv B\bmod m$. The rational sum left after removing the prefactor is
$$
 \sum_{\substack{s\le K/m\\(s,m)=1}}^{\flat}
 \sum_{c\mid s}\gamma_c B_{s,c}(n),\quad
 B_{s,c}(n)=\frac{\mu(s)}{\varphi(s)}\mathbb E_{k\bmod s}
 c_s(n+k^2)c_c(n+k).
$$
Here $\flat$ means squarefree. This follows by summing the units $v$ and $h$ in the two phases; the offset progression has uniform reduction modulo $s$. By CRT, at a prime $p\mid s$ we get the factor
$$
 u_p=\frac{1-\rho_p(n)}{p-1}\quad(p\nmid c),\qquad
 v_p=\frac{\rho_p(n)-p1_{p\mid n(n+1)}}{p-1}\quad(p\mid c),
$$
using $c_p(x)=p1_{p\mid x}-1$.

For the terms with a prime $p>z_0$ in $s$, use a mean square over starts in the class. Their normalized square average is $\ll_A L^{O_A(1)}z_0^{-1/2}+Y^{-1+o(1)}$. To see this expand in $s,c$ and $s',c'$, completing $n$ modulo $[s,s']$ (coprime to $m$); the total endpoint loss is $Y^{-1+o(1)}$ since the moduli, number of terms and suprema are $Y^{o(1)}$. Bound the outside coefficient pair by $L^{O_A(1)}\tau(c)^A\tau(c')^A/(cc')$. At each prime in the union the complete expectation has modulus $\ll p^{-2}$ **including** the local $1/c,1/c'$ factors: a singleton $u_p$ has mean zero since $\mathbb E\rho_p=1$; a singleton $v_p/p$ has mean $O(p^{-2})$ since $p\mid n(n+1)$ on at most two residues; common primes have two factors each $O(1/p)$ pointwise. Insert $(s/z_0)^{1/2}\ge1$ in the absolute bound on complete means and sum the resulting convergent Euler product with local costs $O_A(p^{-3/2})$. This proves the estimate. Chebyshev at $z_0^{-1/10}$ suffices for (1).

For the remaining smooth terms, extend $s$ to all squarefree products with primes $\le z_0$ off $m$. This is a **pointwise** step: the absolute coefficient after summing $c\mid s$ is $\ll_A L^{O_A(1)}C_A^{\omega(s)}/s$. Insert $(sm/K)^{1/\log z_0}$ on the tail. The cost is at most $L^{O_A(1)}\exp(-\log(K/m)/\log z_0)\ll\exp(-cL^{.003})$ by Mertens. Reinsert $\gamma_c=\sum_{c\mid d}a_d/d$. Each $d$ contributes the product of $1+u_p$ if $p\nmid d$ and $1+u_p+v_p$ if $p\mid d$, over the allowed small primes. As
$$
 1+u_p=\frac{p-\rho_p(n)}{p-1},\qquad
 \frac{1+u_p+v_p}{p(1+u_p)}=\frac{1_{p\nmid n(n+1)}}{p-\rho_p(n)},
$$
this proves (1), including the $1/p$ for the larger prime factors of $d$ that do not occur in the smooth product.

## C2. Lower sieve on the same rows

Take $D_0=Y^{.24}$, $z=Y^{.1188}$ and the ordinary Rosser lower coefficients on primes below $z$ not dividing $m$. We use the [linear sieve](https://matwbn.icm.edu.pl/ksiazki/aa/aa37/aa37127.pdf#page=2) in the explicit coefficient form [Kumchev–Tolev (4.11)–(4.21)](https://www.prime.sdu.edu.cn/__local/3/07/0F/32C1A34A2B081008AF70E53CBBB_B422122B_9C4B8.pdf#page=33). See also [Matomäki, Lemma 2](https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/Goldbach_k2pl2p1.pdf#page=3) on the weight independence. These coefficients are fixed by $D_0,z,m$ independently of the row; in particular one is **not** invoking a sum over absolute distribution errors. They give $W(P)\le1_{(P,\prod_{p<z,p\nmid m}p)=1}$ and
$$
 \sum_d a_d g_n(d)\gg\prod_{p<z,\ p\nmid m}(1-g_n(p))
 \gg\frac m{\varphi(m)L}.
$$
Indeed $s=\log D_0/\log z>2$ is fixed, $0\le g_n(p)<1$ and $g_n(p)\le1/p+O(p^{-2})$ uniformly, proving the dimension-one upper product condition by Mertens and the stated lower product since every $p\mid m$ is below $z$. For $p=2$ the small-prime density is zero, and at $3$ it is zero or $1/3$. Zero densities can be omitted in evaluating the main sum since the Rosser coefficient on the other divisors is unchanged. Also $U_n\gg1/\log z_0$ by $\rho_p\le2$ at odd primes and $\rho_2=1$.

Thus after removing the logarithm on $Q$, each such legal cell supplies
$$
 \gg \eta_B\,\frac{Hm}{\varphi(m)^2L^2\log z_0}
$$
offsets with $Q$ prime and $P$ free of prime factors below $z$, since legality already handles the primes of $m$. Here $\eta_B=1-X^{\beta-1}\gg m^{-1/2}$ for a retained positive sign on $B$, and $1$ otherwise. The last step has not replaced the linear almost-prime by a prime.

Over the **entire** block the number of pairs $(n,k)$ with a prime square $\ell^2\mid P$, $\ell\ge z$, is
$$
 \ll H\sum_{z\le\ell\le\sqrt{3X}}(Y/\ell^2+1)\ll H(Y/z+\sqrt X).
$$
Hence off $O(Y^{.94})$ rows, removing all such pairs loses at most $H Y^{-.05}$ per row since $1/(2\theta)\le15/17$. This is negligible even in the smallest cell. The bound for $P$ follows from $P\le3X$ and $15(.1188)(17/30)>1$ (at $\theta=1$, $9(.1188)>1$).

Finally sum the exceptional counts over $r$ and all cells: there are at most $\exp(O(L^{.28}))$ with the larger $z_0$ and $\exp(O(L^{.27}))$ with the smaller one. This gives the stated absolute allowance. Every original legal $b_0$ has a legal lift at the **specified** $n$ by CRT, since at a new prime at most three classes are forbidden and at 2 and 3 direct inspection leaves at least one. Use one such cell with $m\le\exp(2L^{.28})$ to obtain the displayed common floor. No agreement of exceptional subsets across separate results is assumed.

**Mutual checks.** C2 checked the shifted rational grid, near/far bounds, zero-phase overlap and total integral-tail cost. C1 checked the conditional projection, local factors, CRT completion, sieve and row-exception count. No proof for an arbitrary prescribed input is claimed.
