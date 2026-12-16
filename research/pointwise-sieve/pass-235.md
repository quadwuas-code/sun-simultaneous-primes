# B235: Joint inverse cuts and a grid of genuine triples

**R45 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B234](pass-234.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A simultaneous physical and spectral cut on the same-band sum

Classically the compact bands of [B234 (124)](pass-234.md) now let us make **all four** reductions in one order, including two tails of character magnitudes. Write $S_*=sB$ and
$$
                 \mathcal W=(T/D)S_*^2 R^4 X^{.68515}.
$$
First apply [B233 (123)](pass-233.md)'s arbitrary local trimming, point threshold, light-bin and block deletions to $F$, using $A_0=A1_{F_0>0}$. Form B234's compact $b_j$ from $A_0$, with its arbitrary translation. Put
$$
 Z(w)=\sum_{j\bmod Y}\sum_{k\bmod d} b_j(k+rw)\overline{b_j(k)}
$$
on **all** differences. On $w=gu$, $g=(w,d)<X^{.02035}R^{-4}$, $c=d/g$, define
$$
 D_\chi=\sum_{u\bmod c}^* Z(gu)\overline{\chi(u)},\quad
 N_g^2=\sum_{u\bmod c}^* |Z(gu)|^2,\qquad
 V_g=1+X^{.01636}/(Rg).
$$
On each such slice with $N_g>0$ keep just the characters in
$$
             X^{-.01018}R^2\le |D_\chi|/N_g
                      \le\ X^{.01018}R^{-2}\sqrt{V_g},
$$
and even remove any further list of size $\le c X^{-.0408}R^8/V_g$. On the original sample set
$$
 C_*(gu)=\frac{1}{\rho(rgu)\varphi(c)}
                 \sum_{\chi\ \mathrm{kept}}D_\chi\chi(u)
$$
using B234's multiplier, and set $C_*=0$ on larger gcd or zero-norm slices. Then
$$
 \boxed{\displaystyle\sum_{r,d}\sum_{w\in\Omega_{r,d}}
        |C_{r,d}(w)-C_*(w)|^2\ll\mathcal W X^{-.00002}.}             \tag{125}
$$
Thus [handoff 230 (H)](handoff-230.md) is equivalent up to constants to bounding the remaining signed sample of $C_*$. The bands enter before the character projection; the latter need not preserve short additive support.

### Short support on the whole slice, not just on the sample

The larger gcd slices are paid directly on the original $C$ by [B231 (121)](pass-231.md). On the others (123) replaces it by $C_0$ at the displayed cost. By the proof of B234, $Z(w)=\rho(rw) C_0(w)$ up to arbitrarily small inverse powers uniformly, and $|\rho(rw)|\gg1$ on the requested sample. Also $|\rho|\le1$ everywhere. By Parseval and $0\le F_0\le F$,
$$
 \sum_{r,d,g} N_g^2\ll (T/D) S_*^2(D+S_*^2)X^{o(1)}
$$
using [B224 (114)](pass-224.md).

Crucially, $Z(w)\ne0$ requires $|rw|_d\le 2d X^{.00001}/Y$ by the two compact supports. Hence all occupied $ru\bmod c$ have distinct signed representatives of magnitude $\ll c X^{-.33437}$, nonzero since $c>1$. By [B232](pass-232.md)'s product count, now applied to $Z(gu)$ on the **full** group,
$$
 \varphi(c)^{-1}\sum_\chi |D_\chi|^4\ll V_g N_g^4 X^{o(1)}
$$
since $.6851-2(.33437)=.01636$. Thus in the normalized second moment the upper tail costs $\ll N_g^2 X^{-.02036+o(1)}R^4$. The same bound for the lower tail follows by counting; the extra list costs $\ll N_g^2 X^{-.0204+o(1)}R^4$ by Cauchy with the fourth moment. Parseval on the entire group bounds the error before sample restriction. Division by $\rho$ is only on the sample. Summing gives (125) by the norm triangle since $S_*^2\ll X^{.7054}$. This does not estimate the remaining band of magnitudes or pay the full divisor piece.

## B2. A grid of genuine triples with one macroscopic common step

On #003 take [B233](pass-233.md)'s simultaneous retained starts and long $I\subseteq[H]$, $\lfloor X^{.219}\rfloor\le H\le X^{.49}$. Take any interval $J\subseteq(X,2X]$ of the **same** length $\ell=|I|$, and start and offset classes $a,b\bmod r$, $r\le X^\xi$, $((a-b)(a+b)(a+b^2),r)=1$. Put
$$
 L=\ell/r,\qquad \sigma_0=(r/\varphi(r))^3/(\log X)^3.
$$
Fix $t\ge2$ and $\delta>0$. Select any $\ge\delta L$ retained starts in $J$ in the start class, and on each any $\ge\delta L_0(n)$ genuine triple offsets of the test. Then there are
$$
 \boxed{\gg_{t,\delta} L^3\sigma_0^{t^2}
        \text{ distinct } (n_0,k_0,D),\qquad D\gg_{t,\delta}\ell,}       \tag{B}
$$
such that for **every** $0\le i,j<t$ the pair $n_i=n_0+iD$, $k_j=k_0+tjD$ is selected. All $3t^2$ numbers $n_i-k_j,n_i+k_j,n_i+k_j^2$ can be required to be distinct primes. In particular each linear sign gives a whole length-$t^2$ prime progression of step $D$. The grid moves the start; it is not a statement for a prescribed start.

For $r\le X^{\xi/4}$ the full retained families qualify with $\delta=.001$ except at $O(X^{1-\xi/2})$ left endpoints of $J$, simultaneously in all the other choices. Indeed by dyadic lengths and double counting, intervals with more than $\ell X^{-\xi/3}$ exceptional starts have $O(X^{1-2\xi/3}\log X)$ possible left endpoints by B233. On all remaining intervals that deletion is $o(L)$ even charged to a single class.

### No loss from a rare set of small singular products

Use $S_3(n;r)$ from [B230](pass-230.md). Uniformly over the entire indicated start progression in $J$,
$$
 \sum_{n\equiv a\ (r),\ n\in J}\frac{(r/\varphi(r))^3}{S_3(n;r)}\ll L .
$$
Indeed truncate the product away from $r$ at $y=(\log X)^{100}$ by [B198](pass-198.md), also allowing $O((\log X)/y)$ in logarithms for excluded primes. For $p\ge5$ the root count is at most $3+(-n/p)$ with Legendre symbol, including collisions. The inverse factor is at most $(1+(-n/p)/p)(1+O(p^{-2}))$; $2,3$ cost bounded factors. Expand the majorant product over squarefree $d$ supported on $5\le p\le y$, $p\nmid r$. For $1<d\le\sqrt L$ the nonprincipal Jacobi symbol sums to $O(d)$ on this progression by complete periods; weight $1/d$ gives $O(\sqrt L)$ altogether. The larger indices have total absolute weight at most
$$
 L^{-1/(2\log y)}\prod_{p\le y}(1+p^{-1+1/\log y})=o(1)
$$
by Mertens and $L\ge X^{.21}$. This proves the estimate. Hence at least half the selected starts have $S_3(n;r)\gg_\delta (r/\varphi(r))^3$. There are $\gg_\delta L^2\sigma_0$ selected pairs in total, with no assumption on how the offsets were chosen across rows.

### Use two independent coordinates, not two independent rows

Adapt [B040](pass-040.md) with [B234](pass-234.md)'s wheel argument. Now $m=t^2 2^{t^2-1}$, $R=X^{1/(100m)}, z=R^{1/10}$, and the bad probability for uniform $(n,k)\bmod p$ is $h_p=(3p-4)/p^2$: count the union of $n=k,-k,-k^2$, also directly at $2$. With $w,W,B$ as in B234 for these probabilities, one allowed residue pair mod $rW$ has $\gg_\delta L^2\sigma_0/(W^2 B)$ selected pairs. Index it by $(x,y)$ from the first points in $J,I$ at common spacing $rW$. Take a prime $16tL/W<N<32tL/W$ and representatives in $[0,N)^2$. B234's orthogonal square on both coordinates has $G\asymp_t B/\sigma_0$ by Markov and Mertens, since $1-h_p=(1-1/p)^3(1+O(p^{-2}))$. Thus $f=G$ on this support and zero elsewhere has mean bounded below in terms of $t,\delta$ and $0\le f\le\nu$.

Apply [Conlon–Fox–Zhao, Definition 2.8 and Theorem 2.12](https://arxiv.org/pdf/1305.5440#page=5). For vertices $v=(i,tj)$ use scalar variables $u_v\bmod N$ and on the edge omitting $v$ take both functions at $L_v=\sum_{q\ne v}(q-v)u_q$. Any tested copy has rank two since the vertices affinely span. For two distinct copies a variable exclusive to the first moves it by $q-v$ times $rW$ on a wrap piece. **Both** signed linear coefficients are nonzero modulo every included prime for large $X$, since $i+tj$ and $i-tj$ are each injective labels. The quadratic has degree two or, if only the start moves, degree one. Thus at most four values give a hit in that copy with the others fixed. The joint hit costs $O(p^{-2})$, so B234's wrap, CRT and signed tensor estimates give the full hypergraph forms condition with error $o(1)$.

Consequently $\mathbb E\prod_v f(L_v)\gg_{t,\delta}1$: otherwise relative removal deletes less than the mean divided by twice the number of vertices per edge in $f$-mass, killing all configurations. On $\sum_q u_q=0$ every edge tuple is uniform and all arguments coincide at a uniform vector, contradicting that deletion budget. The base and step $(\sum q u_q,-\sum u_q)$ are jointly uniform. Steps $|d|_N\le\epsilon N$ cost at most $2\epsilon+o(1)$ in this average using $\nu$ instead: in the forms $(x,y)+vd$, fixing one copy leaves $d$ free modulo each included prime, so a different copy again has at most four bad values. Apply the same calculation on this strip.

Take $\epsilon$ small fixed. The support side length $\le2L/W$ ensures every lifted grid has common integer step and offset step exactly $t$ times that step. Reverse both axes if negative. Thus $D\ge rW\epsilon N$ and the count is $\gg N^3/G^{t^2}$ before removing the wheel loss $W^3$ by B234's slow-choice argument. For fixed $n_0,D$ each possible prime collision excludes at most two $k_0$ by the nonidentical linear or quadratic polynomials, so $O_t(L^2)$ triples suffice to discard all collisions. This is negligible and proves (B).

**Mutual checks.** B2 checked the compact difference support, both character tails, menu cost and order of deletions. B1 checked the uniform inverse singular average, triple wheel, hypergraph removal, macroscopic step and collision cost. Internal review only. Signed: sun_r45_b1 and sun_r45_b2.
