# A182: Crowded scalar orbits and a variable-tolerance grid

## A1. Average along the crowded lines, not just over their union

For the exact sharp [A181](pass-181.md) test write $c=c_1c_2$ as in [A179](pass-179.md). Classically, any list of primitive ordinary characters with $c<Y^{.063}$ on a clipped denominator dyad $q\asymp Q$ satisfying
$$
        \frac{Q^{3/2}}{\sqrt Y\,\sqrt{c_1}c_2^{1/5}}\le Y^{-.00625}
$$
has $\sup_D\mathcal T_D\ll Y^{-.0000008}$. In particular we can take **all** conductors through $q\le Y^{.3291}$, using A179 above $Y^{.063}$. Even up to A181's highest denominator this pays $c\ge Y^{.03125}$ and every squarefree $c\ge Y^{.0125}$. Neither #003 nor #384.

### Additive coefficients on a scalar orbit

Use [A163](pass-163.md)'s notation updated as in A179: $H=u r'\asymp C=Q/d$, $u=c/d_1$, $r'=r/d_2$ squarefree, $d=d_1d_2$, $W_q=|a_q|/\sqrt d$. On the full annuli, $S\gg Y^{.12}$ and $ST\asymp\sqrt Y$. For $m\mid r'$, fix the frequency outside $m$ and let its component modulo $m$ run over $\lambda h$ for all units $\lambda\bmod m$, with $(h_1,h_2,m)=1$. Write $v_q(\lambda)$ for the resulting additive coefficient of $F_q$. Then
$$
 \boxed{\frac1m\sum_{\lambda\bmod m}^* |v_q(\lambda)|^2
   \ll Y^{o(1)}\frac{W_q^2}{C^2}\left(\frac1S+\frac1m\right).} \tag{1}
$$

At odd $p\mid m$, the active local factor of $J_q$ is [A157](pass-157.md)'s $c_p(x+y^2)/\sqrt{p-1}$ on the Gaussian units minus its inactive constant there, zero elsewhere. Restore the full-plane function for the main term in its additive transform. The omitted error is $O(p^{-3/2})$ by A157's inactive bound and because deleting $O(p)$ nonunits removes only $O(1)$ points of the zero parabola. At nonzero $(\lambda A,\lambda B)$ the full transform vanishes if $A=0$; otherwise by the quadratic Gauss identity it is, up to a constant of modulus $O(1/p)$ independent of $\lambda$,
$$
            \left(\frac{\lambda}{p}\right)e_p(-\lambda B^2/(4A)),
   \qquad e_p(t)=e(t/p)
$$
for the negative Fourier sign in $x,y$ (the sign of the last exponent may be reversed with convention). For $a=x_0+iy_0$ in the short sum, $A,B$ are the components after the inverse transpose of multiplication by $a$: up to a common fixed unit,
$$
       A=(x_0h_1-y_0h_2)/N(a),\qquad B=(y_0h_1+x_0h_2)/N(a).
$$
Nonunit $a$ contribute zero. CRT scalings only change the fixed units. Keep $p=2$, if present, in the error at constant cost.

Expand by the error primes with product $l\mid m$. Fix $\lambda\bmod l$; the amplitude bound for each short summand before $x_a/S$ is $Y^{o(1)}W_q/(C\sqrt l)$ by [A162 (1a)](pass-162.md) elsewhere. On the remaining $m'=m/l$ the quadratic character of $\lambda$ is common, and the phase is additive linear in $\lambda$. Each phase fiber in the $O(S)$ square has
$$
                  \ll Y^{o(1)}(S+S^2/m')
$$
points. Indeed at each prime the prescribed value gives a nonzero polynomial
$$
 (y_0h_1+x_0h_2)^2-z_p(x_0h_1-y_0h_2)(x_0^2+y_0^2)=0
$$
of degree at most three, nonzero by its quadratic part. For each $y_0$ group by the product $b\mid m'$ of primes where it vanishes identically in $x_0$. Those primes impose at most three classes each on $y_0$, by any nonzero coefficient polynomial. The remaining primes give at most three classes each on $x_0$ for fixed $y_0$. Sum $(1+S/b)(1+Sb/m')$ over $b\mid m'$ with divisor losses. This proves the claim. Enlarge the squared sum to every $\lambda\bmod m'$ after removing the common unit character and extending the phase formula. Orthogonality and Cauchy on fibers use $\sum|x_a|^2\le1$. The factor $l^{-1}(1/S+1/m')\le1/S+1/m$ and a divisor loss for the expansion give (1).

### Replace the linear crowded price

In [A163 (1b)](pass-163.md) the second price $R^2u/C$ can now be multiplied by
$$
                  E=1/S+1/\sqrt{r'} .
$$
Indeed a nonzero shortest vector $v$ with $|v|\le R\ll\sqrt{r'}$ fixes a scalar orbit modulo $m=r'/b$, $b=(v_1,v_2,r')\le R$. At primes of $m$ the frequency is a unit multiple of $v$; at primes of $b$ allow every frequency. Thus per vector count $u^2 b^2$ fixed outside choices and use (1) on the $m$ scalars. Sum over $O((R/b)^2)$ vectors per $b$ as in A163. This gives the stated factor; for $R$ beyond the shortest-vector ceiling simply use that ceiling.

Consequently in the squared normalized operator price of A179, $B^2+Z^2+Z$ becomes
$$
                         B^2+Z^2+\sqrt E\,Z ,
$$
since $\min(B^2/R,ERu/C)\le B\sqrt{Eu/C}$. Use A179's first price, $B\ll Y^{-.088}$ as in A181. Keeping the divisors there gives
$$
 Z\ll Y^{-1/12}+d^{-2}Q^{3/2}/(\sqrt Y\,\sqrt{c_1}c_2^{1/5}).
$$
If $r'\ge Y^{.12}$ then $\sqrt E\ll Y^{-.03}$; otherwise $d\ge d_2\gg Y^{.142}$. Thus the frozen operator after divisor sums costs at most
$$
 Y^{o(1)}\left(Y^{-.015}+Q^{3/2}/(\sqrt Y\,\sqrt{c_1}c_2^{1/5})\right)
           \left(\sum_q |a_q|^2\right)^{1/2}.
$$
Use [A165](pass-165.md)'s unchanged angular, height and list prices $.006105+.000056+.000016<.00625$, joint Hilbert-Schmidt interpolation and error restoration. This proves the claim. The second, area term still leaves an intermediate-conductor obstruction.

## A2. A variable-tolerance count and packet-dependent deletions

Keep [A181 (2)](pass-181.md)'s entire class, $x$, detector and carrier. Choose $0\le\eta\le.008$ subject to $\eta=0$ if $\xi\ne0$, and if $\xi=0$ require $D\ge X^{.0249+3\eta}$. Then classically
$$
 \boxed{\displaystyle Q_G(C_T)\ll X^{-.0004}/M,\qquad
 T=X^{.263+.50\epsilon+\eta/2}.}                                       \tag{2}
$$
Thus every packet permits $\eta=0$, and at the broadest shift scales with zero carrier the length can grow by a further power. This does not estimate the remaining signed square.

### The detector grid at its actual tolerance

In [A178 (2a)](pass-178.md), for $N^{-5/3}\le\zeta\le N^{-10/7}$ replace the spacing tolerance by $\zeta$. Then the grid count is
$$
       \ll X^{o(1)}(J')^4 N^2(\zeta^{3/10}+(J')^{-2}).                 \tag{2a}
$$
We give the changes to [A180](pass-180.md), absorbing constant multiples of $\zeta$ in the bounds. Use the same slope ordering. The small slopes through $\zeta^{3/10}$ cost per denominator and detector tuple
$O((1+N\zeta^{3/10}+N^2\zeta)\log N)$ by A178. This fits since $N\zeta^{7/10}\le1$. On the other dyads $|w|\asymp q\gg\zeta^{3/10}$ the exact inverse exists as before, now with $O(1)$ choices for the last numerator since $N\zeta/q\ll1$.

Remove the cases $|U''|\le\zeta^{2/5}/q=:\nu\ll\zeta^{1/10}$. For distinct sums $S\ne R$ the derivative in [A179](pass-179.md) costs $O(1+N\nu q^4/|S-R|)$ choices, so the harmonic sum suffices. For equal sums there are $O((J')^2(1+\nu J'))$ tuples and $O(1+Nq)$ first numerators; use $\nu q=\zeta^{2/5}$. On the remaining curves write $|U''|\asymp R_*$, so $\zeta^{2/5}\ll qR_*\ll1$, $\sigma=\zeta/q$ and the cell width $d=\sqrt{\sigma/R_*}$ satisfies
$$
             \zeta^{1/2}\ll d\ll\zeta^{3/10}.
$$
The rank-three cost divided by $N^2$ is $O(N\zeta)$; rank one costs $O(\sqrt{q/d}/N)\ll\zeta^{3/10}$ since $N^{-1}\le\zeta^{3/5}$. For rank two the short-line price is $O(\zeta/d)$. For longer lines A180 (2b) applies unchanged: the largest normalized prices in its last display are
$$
  \zeta^{3/10}q^{7/10}R_*^{1/10}+\zeta^{3/5}(qR_*)^{-1/5}
  \ll\zeta^{3/10}.
$$
Indeed the others are bounded by constants times $d+\zeta^{1/3}+\zeta^{1/2}q^{1/2}R_*^{1/6}+\zeta^{2/3}+(d\zeta)^{1/2}$, which also fits. This proves (2a).

### Retain all the short windows that the packet allows

Work at $X^{.515}\le P\le X^{.526+\epsilon+\eta}$, with A181's notation. For $g\le X^{.023}$ take
$$
 H_0=X^{.0249+3\eta},\qquad
 \zeta=\max(N^{-5/3},X^{.0001}/F).
$$
Here $N\ge X^{.132}$, $N\le X^{.229}$, and $F/N^{10/7}\ge X^{.037}$ since $N=FR'/B$, $F\le X^{.375-\epsilon}$ and $R'\le X^{.526+\epsilon+\eta}$. Thus (2a) applies, and integration by parts outside the tolerance saves arbitrary powers. The derivative charges $H_0/D$ and $H_0\xi/B$ stay bounded. The stationary errors in A181 still save powers even at this larger $N$.

For A181's exceptional pairs the relative cost is $O(H_0/N)$ **without** the length ratio. Indeed if $c$ is on the shorter side, interchange $b,c$ for the count: $\bar c/b+\bar b/c\equiv1/(bc)\pmod1$, and $v/(bc)=o(1/N)$ since $v\le2H_0/g$ and $bc\asymp P/g^2$. Thus the shorter denominator still exceeds $v$ ($N_i\gg X^{.243}$) and the longer variable contains at most a constant times its length divided by the shorter one in periods. The exceptional fraction is $\ll X^{-.083}$, sufficient by A181.

The rectangle argument and (2a) give A181's small-gcd price with its last bracket replaced by
$$
                N^{-1/8}+(X^{.0001}/F)^{3/40}+(J')^{-1/2}.
$$
For $g>X^{.023}$ fix $h$ as there: $F/N^{5/3}\ge X^{.021}$, and when the carrier is present $\eta=0$ gives $F/N^{5/3}\ge X^{.035}$. This beats its derivative price. Use A180's original bound, gaining at least $X^{-.023(5/8)}$ from $g$, more than the largest $H_0^{1/4}$ saving required.

Summing as in A181, the total up to the factor $X^{.00001+o(1)}$ is bounded by
$$
 H_0^{-1/4}\left((KM)^{1/8}(P/B)^{5/8}
       + X^{.0000075}(KM)^{7/40}(P/B)^{3/4}
       + (KM)^{1/4}(P/B)^{3/4}M^{-1/2}\right).
$$
The three exponents are at most $-.0556+.50\epsilon$, $-.0560925+.575\epsilon$, $-.055475+\epsilon$. Lower blocks use A177–180 and [A172](pass-172.md) as in A181: even $T\le X^{.272}$ leaves $T\sqrt{KM}/B\le X^{-.2205}$. Also $B/T^2\ge X^{.136}$ pays the constant square of [A174](pass-174.md). This proves (2). In particular [A176](pass-176.md)'s classical rough replacement permits $X^{.2625+.50\epsilon+\eta/2}$ in the actual signed unmarked convolution at squared error $o(\delta e^{-9\lambda})$ in the sense of that pass.

**Mutual checks.** A2 checked the Ramanujan transform on units, prescribed cubic fibers, scalar-orbit counts and squared synthesis. A1 checked the variable grid tolerance, cell and line prices, exceptional inverse count, carrier margins and combined exponents. Signed: sun_r35_a1 and sun_r35_a2.

**Milestone 50/100 (+0).** A1 extends the classical band for every conductor, leaving an intermediate-conductor obstruction near the top. A2 lengthens the classical deletion, not a bound on the remaining signed square. No every-start prime pair follows.
