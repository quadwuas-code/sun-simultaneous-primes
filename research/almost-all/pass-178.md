# A178: Restricted Gaussian characters and a dual curvature count

## A1. Isolate the costly Gaussian characters of a primitive prime power

At $p^j\parallel c$, $j\ge2$, use [A162](pass-162.md)'s ordinary primitive $\chi$, Gaussian $\psi$ and additive parameters $A,B,C$ modulo $p^m$, $m=\lfloor j/2\rfloor$, with the same sign convention. Write
$$
 s=\max\{0\le l\le m:\ p^l\mid A+C,\quad p^l\mid B\},\qquad
 \omega_j=\lceil m/2\rceil\ge j/5 .
$$
The local Gaussian coefficient of the ordinary inverse wave, using unit probability and allowing conjugation as there, satisfies **classically**
$$
 |b_{p^j}(\psi)|\ll (j+1)p^{-j/2}\min(1,p^{s-\omega_j}).             \tag{1}
$$
Moreover all $\psi$ in a fixed $s$ group have the **same restriction** to the kernel of unit reduction modulo $p^{j-s}$, since on $1+p^{j-s}(v+iw)$ their value is $e(-Cv/p^s)$. This second assertion uses $s\le m$ and is essential; the worst coefficient need not satisfy the improved power.

### Count the exceptional classes before the final digit

The first price in (1) is A162. To gain anything take $s<\omega_j\le m$. Its stationary equations in the variables $z=x+ir$, $y=x+r^2$ prescribe
$$
 \alpha=r^2/y=-(A+C)/C,\qquad
 \beta=2(1-\alpha)r-r/y=-B/C\pmod {p^m}.
$$
Both $y,z$ are units. Thus $v_p(r)\le s$ and
$$
             2(1-\alpha)r^2-\beta r-\alpha=0\pmod {p^m}.
$$
The polynomial has a unit coefficient for odd $p$, and for $p=2$ at worst a common factor 2 of valuation one. A primitive quadratic or lower-degree polynomial modulo $p^l$ has at most $2p^{\lfloor l/2\rfloor}$ roots: three different classes modulo $p^{\lceil l/2\rceil}$ would force every coefficient divisible by $p$ by Lagrange interpolation, since each denominator has valuation at most $2(\lceil l/2\rceil-1)<l$. Dividing out the possible 2 and lifting costs an absolute factor (also for $m=1$). For each candidate $r$, $r/y$ is prescribed, leaving at most $p^s$ choices of $y$. There are therefore $O(p^{\lfloor m/2\rfloor+s})$ stationary classes out of $\asymp p^{2m}$. This gives (1) directly for even $j$, also for odd $j$ at two up to a constant.

For odd $j=2m+1$ at odd $p$, use A162's final quadratic mean. Positive rank supplies the remaining $p^{-1/2}$. At rank zero a contributing class must have all $p^2$ lifts stationary modulo $p^{m+1}$. The lifted parameters reduce to $A,B,C$ and $s<m$, so the preceding argument at $m+1$ leaves $O(p^{\lfloor(m+1)/2\rfloor+s-2})$ such base classes. This is enough even without oscillation in that digit. This proves (1).

Consequently on $c_2=\prod_{p^j\parallel c,\ j\ge2}p^j$ and a fixed list of local $s$ values, $h=\prod p^s$ fixes the restriction to the kernel of reduction from $c_2$ to $c_2/h$. Relative to [A172](pass-172.md)'s coefficient maximum, CRT gains the factor
$$
                     \min(1,h/c_2^{1/5})
$$
up to $Y^{o(1)}$. The individual restrictions matter: if $h$ is large this maximum alone does not pay the moving operator. No #003 or #384 input is used.

## A2. Keep the dual equality: a curvature count on the detector grid

With [A177 (2)](pass-177.md)'s precise test, **classically**
$$
 \boxed{\displaystyle X^{.485}\le P\le X^{.499+1.30\epsilon}:
        \qquad \text{normalized cost}\ll X^{-.0557+\epsilon+o(1)} .} \tag{2}
$$
This still allows the enlarged shift range of A174 and arbitrary joint divisor coefficients as in A172. The improvement is to count the square-root spacings **with** the dual additive equality left by the fourth integral.

### A grid lemma

Put $b_i=j_i/J'$ and $v_i=k_i/N$ with positive integer $j_i\asymp J'$, $k_i\asymp N$. The number of quadruples of such pairs with
$$
 k_1+k_2=k_3+k_4,\qquad
 \left|\sqrt{b_1v_1}+\sqrt{b_2v_2}-\sqrt{b_3v_3}-\sqrt{b_4v_4}\right|
                      \le N^{-5/3}
$$
is
$$
        \ll X^{o(1)}(J')^4N^2\left(N^{-1/3}+(J')^{-1}\right).          \tag{2a}
$$
Here $N,J'$ are polynomially bounded, $N$ large. Fix the common sum $m\asymp N$ and set $t=k_1/m$, $u=k_3/m$. Both lie in a fixed compact subinterval of $(0,1)$. Write
$$
 f(t)=\sqrt{b_1t}+\sqrt{b_2(1-t)},\qquad
 G_0(u)=\sqrt{b_3u}+\sqrt{b_4(1-u)} .
$$
The condition becomes $|f(t)-G_0(u)|\le\zeta$ with $\zeta=C N^{-5/3}$ for a fixed constant $C$. Both negative second derivatives have magnitude $\asymp1$. By symmetry take $|f'(t)|\le |G_0'(u)|$.

Set $\eta=N^{-1/3}$. For fixed four $j_i$, if $|G_0'|\le\sqrt\zeta$ the count is $O((1+N\sqrt\zeta)^2)$. On each dyad $|G_0'|\asymp q$ between $\sqrt\zeta$ and $\eta$, at most $O(1+Nq)$ values of $k_1$ qualify by the slope ordering; for each there are $O(1+N\zeta/q)$ values of $k_3$ by monotonicity on either branch. These costs fit $O(N^{2/3}\log N)$ per $m$.

For $|G_0'|\ge\eta$, solve $G_0(U(t))=f(t)$ on the corresponding branch, slightly enlarging the compact interval. This is possible since $\zeta=o(\eta^2)$; $|U(t)-u|\ll\zeta/|G_0'(u)|$, so $k_3$ has at most one choice and
$$
                 \|mU(k_1/m)\|\ll N\zeta/\eta\ll N^{-1/3}.
$$
At the exact inverse point put $p=f'(t)$ and $w=G_0'(U)$. We have $|p|\le2|w|$, $|w|\gg\eta$ and
$$
 U''=\frac{f''w^2-p^2G_0''(U)}{w^3},\qquad |U''|\ll1/|w|.
$$

### Almost straight branches

At fixed $m,k_1,j_1,j_2$ we show that $|U''|\le\eta$ permits only $O((J')^2\eta+J')$ pairs $j_3,j_4$. Put $A=f(t)$ and $y=U(t)$. Then
$$
 b_3=y(A+2(1-y)w)^2,\qquad b_4=(1-y)(A-2yw)^2,\qquad
 G_0''(y)=-\frac{A+2(1-2y)w}{4y(1-y)}.
$$
The last derivative is bounded away from zero at all relevant points. Thus $|U''|\le\eta$ implies $|p|\asymp |w|$ and
$$
 \left|f''w^2+p^2\frac{A+2(1-2y)w}{4y(1-y)}\right|\le\eta |w|^3.
$$
As a polynomial in $w$ the left expression inside absolute values has two roots of opposite signs, separated by $\gg|p|$, each a smooth function of $y$ of size and first derivative $O(|p|)$. Indeed divide by $p^2$ and use $w/|p|$ as variable; the leading and constant coefficients are uniformly separated from zero with opposite signs. Hence $w$ lies within $O(\eta |p|^2)$ of one root. The formulas for $b_3,b_4$ therefore locate the grid pair within $O(\eta)$ of two curves of bounded length. Covering them by disks of radius $\eta+1/J'$ gives the asserted count. This includes exact straight coincidences, without a lower curvature hypothesis on every detector tuple.

### Curved branches

Fix all four $j_i$ and a branch, now sorting $|w|\asymp q\gg\eta$, $|U''|\asymp R\gg\eta$, $R\ll1/q$, with $|p|\le 2|w|$. Each such range has $O(1)$ component intervals: the formulas are of bounded algebraic complexity, since
$$
 U=\frac{(\sqrt{b_3}f(t)\pm\sqrt{b_4}\sqrt{b_3+b_4-f(t)^2})^2}{(b_3+b_4)^2}.
$$
One can remove the boundedly many radicals in each inequality by squaring with sign splits and use the bounded degrees of the resulting polynomial sign tests. Each interval has length $O(q)$ by $|p|\ll q$.

Apply the normalized squared geometric sum of length $H=\lfloor cN^{1/3}\rfloor$, $c>0$ sufficiently small, to majorize the distance test up to a fixed constant. Its Fourier coefficients are $O(1/H)$. At frequency $1\le l<H$, the phase $lmU(k_1/m)$ has second derivative of size $\asymp lR/N$ in $k_1$. By [the second derivative test, Theorem 2.2](https://assets.cambridge.org/97805213/39278/excerpt/9780521339278_excerpt.pdf#page=8) the count on each interval is
$$
 \ll \frac{Nq+1}{H}
       +\frac1H\sum_{l=1}^H
             \left(Nq\sqrt{lR/N}+\sqrt{N/(lR)}\right)
 \ll N^{2/3}.
$$
Indeed $q\sqrt R\ll1$ and $HR\gg1$. Summing the dyads and the preceding cases over $m$ proves (2a).

### Apply the count at the moving carrier

For $g>X^{.023}$ use [A176](pass-176.md)'s argument per $g\mid h$ with $R'=P/g\le X^{.476+1.30\epsilon}$, which suffices even at the enlarged shift endpoint. Otherwise $R'\ge X^{.462}$ and $D/g\ge X^{.002+o(1)}$. Repeat A177 through the substitution $r=r'\sqrt s$: the two meshes still give arbitrary savings since $g\xi/B\le X^{-.002+o(1)}$, $F\le X^{.375}$, and its stationary errors are harmless with $N\le X^{.197}$.

Integrate by parts to arbitrary fixed order instead of twice there. We have $F/N^{5/3}\ge X^{.036}$ since $N=FR'/B$, $F\le X^{.375-\epsilon}$ and $R'\le X^{.499+1.30\epsilon}$. Thus outside (2a) there is arbitrary power saving. Inside it, the supremum in the linear twist still costs $O(N)$ in fourth powers. We obtain the price per block
$$
 \ll \frac{X^{o(1)}J'}{g M\sqrt F} N^{3/4}
                  \left(N^{-1/12}+(J')^{-1/4}\right).
$$
Sum over $g$ and the detector blocks, dominated up to logarithms by $J'=M$. The two upper exponents are $-.05816\ldots+.70\epsilon$ and $-.05575+.975\epsilon$, proving (2).

Together with A177 this permits $T=X^{.2495+.65\epsilon}$ in [A174](pass-174.md), since $B/T^2\ge X^{.168}$ still pays the constant square. By A176's rough replacement the assigned $Q_G(\rho Z)$ is unchanged up to $o(\delta e^{-9\lambda})$ on raising the actual signed cutoff to $X^{.249+.65\epsilon}$. We have not bounded the remaining square.

**Mutual checks.** A2 checked the stationary quadratic, interpolation, final odd digit and restriction kernel. A1 checked the inverse branches, curvature count, both sampling meshes and cutoff powers. Signed: sun_r34_a1 and sun_r34_a2.

**Milestone 50/100 (+0).** A1 separates the costly prime-power characters, not yet the full large-conductor operator. A2 retains the exact additive constraint and pays more short complements but not the remaining packet. Neither proves an every-start pair.
