# A169: The one-third fourth-trace endpoint and a shifted-prime necessity

## A1. Pay the entire Council 165 top strip under #003

Use exactly [Council 165](handoff-165.md)'s A1 test. Under the external [#003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), without #384, for every fixed $A>0$ we obtain
$$
 \boxed{\displaystyle \sum_D\mathcal T_D(f_{\rm top})^4
               \ll L^{.96+o(1)}=o(L),\qquad L=\log Y.}                \tag{1}
$$
This is an internal deduction, not a local formal replay. The input is the actual signed one in [A155](pass-155.md), on all reduced arcs $Y^{1/3}/L^A<q\le Y^{1/3}$ of radius $Y^{-.988}$ with the sharp box and both $.0005$ norm floors. The result is **aggregate**, not uniform smallness of every trace. It does not pay the complementary spectrum.

### Three corners after fixing one: a classical estimate

Write $\Delta(n)=\sup_u\#\{d\mid n:e^u<d\le e^{u+1}\}$, with natural exponentials. For fixed original vertices $a,b$ in a dyad let
$$
 P_1=P(ab'),\qquad P_2=P(a'b),\qquad P_3=P(a'b'),\qquad
 P(k+ir)=k+r^2 .
$$
Then, uniformly in these vertices and the dyad,
$$
 \sum_{a',b'}\prod_{i=1}^3 \Delta(\operatorname{rad}(P_i))
                    \ll Y L^{-2+o(1)}.                              \tag{1a}
$$
Use the genuine two norm floors on $a',b'$ and require the three indicated products in the box. Thus $1\le P_i\ll Y$. The enclosing coordinate rectangles have total volume $O(Y)$ and all sides $\gg Y^{.12}$. The following proof of (1a) uses neither strip.

At every prime $p<Y^{.0005}$, $a,b$ are units. On the complete $(a',b')$ space each single $P_i=0\bmod p$ has density $1/p+O(1/p^2)$; the same holds with the two new vertices restricted to units, counting relative to the full space. For $P_1,P_2$ use a unit change of variables; for $P_3$ condition on one vertex. On a nonzero nonunit the image is an isotropic line on which $P$ has at most two roots, and a zero vertex costs $p^{-2}$. Pair intersections of any two different edges cost $O(p^{-2})$: for a shared vertex use conditioning as above, including the zero case. Intersections with either norm zero also cost $O(p^{-2})$ by the same line estimate. In particular the union of all three edge zeros and both norm zeros has density
$$
                   (5+2\chi_4(p))/p+O(p^{-2}).
$$
These are congruence counts on the free variables, even when some **individual** choices coincide with the fixed vertices.

### Discard products containing too much small-prime mass

Set $\theta=.00005$, $u=(\log L)/\sqrt{\log\log L}$ and $Z=Y^{1/u}$. All statements are for sufficiently large $Y$, so $Z<Y^{.000001}$. Put $d_i=\prod_{p\le Z,\ p\mid P_i}p$. For any fixed $J>0$,
$$
     \#\{(a',b'):\ d_1d_2d_3>Y^\theta\}\ll_J Y L^{-J}.              \tag{1b}
$$
Indeed some $d_i>Y^{\theta/3}$ then has a divisor $d\in(Y^{\theta/3},Y^{\theta/2}]$ by adding primes one by one. The single-edge count for $d\mid P_i$ costs $\ll Y C^{\omega(d)}/d$ by CRT and the rectangle mesh, for an absolute constant $C$. With $\alpha=(\log u)/(2\log Z)$ the union bound divided by $Y$ is
$$
 \ll Y^{-\theta\alpha/3}\prod_{p\le Z}(1+C p^{-1+\alpha})
 \le \exp\left(-\tfrac{\theta}{6}u\log u+
               O(\log L+\sqrt u\log u)\right).
$$
Use $p^\alpha-1\le \alpha\sqrt u\log p$ and $\sum_{p\le Z}(\log p)/p\ll\log Z$. Here $u\log u/\log L\to\infty$.

The exceptional contribution to (1a) is negligible even with the weights. In fact for any fixed $j$, $\sum_{a',b'} 2^{j\omega(P_i)}\ll_j YL^{C_j}$. Omit the bounded number of prime factors $>Y^{\theta/2}$, and partition the others into at most a fixed $h$ groups of product $\le Y^\theta$ by closing each group once its product first exceeds $Y^{\theta/2}$. The group with the most primes bounds the weight by a constant times
$\sum_{d\mid P_i,\ d\le Y^\theta,\ d\ {\rm squarefree}}2^{jh\omega(d)}$.
Apply the same single-edge estimate and an Euler product. Thus Cauchy on (1b) and Holder on the three sixth moments suffice.

### Sieve the remaining three local divisor lists jointly

Now $d_1d_2d_3\le Y^\theta$. Each $P_i$ has $O(u)$ primes above $Z$, so
$$
       \Delta(\operatorname{rad}(P_i))\le 2^{O(u)}\Delta(d_i)
                                             =L^{o(1)}\Delta(d_i).
$$
Fix the three squarefree $d_i$, write $d=[d_1,d_2,d_3]$, and let $h$ be the product of the primes occurring in at least two lists. On primes of $d$ require all specified edge divisibilities. By the local counts their combined density is
$$
              \ll \frac{C^{\omega(h)}}{dh}(\log L)^C:
$$
a shared prime costs $O(p^{-2})$ even if in all three, while a single prime costs $(1+O(1/p))/p$. The product of the latter correction factors is bounded by splitting divisors of $d$ at $L^2$.

At all other primes through $Z$ enforce the avoidance of both norm zeros and all three edge zeros, dropping a fixed small initial segment for this sieve. By the union density and fixed-class Mertens this costs $\ll(\log L)^C/(\log Z)^5=L^{-5+o(1)}$ in the upper bound, including the omitted factors at primes dividing $d$. More explicitly, apply [A139](pass-139.md)'s upper square to that union, through $Z$ with radius $Y^{.0004}$. Its mean log index condition holds since $Z\le Y^{.000001}$ and the densities are $\le20/p$ after the fixed omission. The main factor multiplies the conditions modulo $d$ by CRT. The lattice error relative to their density and rectangle volume is negligible: each composite modulus is $\le Y^{\theta+.0008}$, the mesh costs $O(Y^{\theta+.0008-.12})$, and at most $Y^{.0008}$ terms with divisor-size coefficients occur. This counts **exact** small-prime lists by an upper bound, not just simultaneous divisibility without avoidance.

Write $d_i=h_i m_i$ with $h_i\mid h$ and the $m_i$ pairwise coprime off $h$, so $d=h m_1m_2m_3$. Use $\Delta(d_i)\le2^{\omega(h)}\Delta(m_i)$. There are at most $4^{\omega(h)}$ shared-prime assignments, and $\sum_h (32C)^{\omega(h)}/h^2<\infty$. For the remaining three sums drop coprimality. By [Koukoulopoulos and Tao, Theorem 1](https://arxiv.org/pdf/2306.08615v4#page=2) and partial summation,
$$
              \sum_{m\le Y}\frac{\Delta(m)}m\ll L(\log L)^{11/4}.
$$
Consequently the bound in (1a) is $Y L^{-5+o(1)}L^{3+o(1)}$ as claimed. No distribution theorem for three correlated divisor functions was assumed.

### Close the trace by matching the same sharp corners

By [A167 (1), (1a)](pass-167.md), uniformly on the box,
$$
   |W(P)|\ll L^{-1}(\log L)^C \Delta(\operatorname{rad}(P)).
$$
Indeed $m/\varphi(m)\ll\log L$, the $t$ sum costs $O(\log L)$, there are boundedly many rough marks, and the large squarefree divisor strip spans $O(\log L)$ natural log units. Thus (1a) bounds the absolute sum of the product of the **other three** entries, for each fixed first edge, by $YL^{-5+o(1)}$. By [A168](pass-168.md) the sum of absolute first entries over all dyads is $\ll Y L^{-2.04+o(1)}$. Hence
$$
       \sum_D\mathcal T_D(W)^4
        \ll \frac{L^8}{Y^2}\,Y L^{-2.04+o(1)}\,Y L^{-5+o(1)}
        \ll L^{.96+o(1)} .
$$
Restore A167's $O(L^{-1/2})$ error per dyad by the triangle inequality and $(x+y)^4\le8(x^4+y^4)$, proving (1). Neither removal of rare edges in a surrogate grid nor a claim about delocalization of singular vectors is needed.

## A2. A necessary shifted correlation of actual distinct primes

Use [A168](pass-168.md)'s #384 line (RH suffices), $H,M,\delta,\psi$ and the centered lattice detector
$$
 A_M(u)=\left|M^{-1}\sum_{b=1}^M e(bu)\right|^2-1/M,\qquad e(u)=\exp(2\pi iu).
$$
If the same $x$ violates the Council 165 exclusion, some $H\le Y\le T_0$, $\xi\in\{0,T_0\}$ and smooth real $w$ from a **fixed finite list** below must satisfy, writing $D=B/Y$,
$$
 \boxed{\displaystyle
 \frac1D\sum_{\substack{p,\ p+h\ {\rm prime}\\
         De^{-10\lambda}<h<De^{10\lambda}}}
 \frac{\log p\log(p+h)}{\sqrt{p(p+h)}}\,
 \psi\left(\frac{x}{Kp}\right) A_M(x/p)
 \Re\!\left[(1+h/p)^{i\xi}\ell_w(Y\log(1+h/p))\right]
                  \gg \delta e^{-5\lambda}.}                         \tag{2}
$$
Here $\ell_w(s)=(2\pi)^{-1}\int w(t)^2 e^{its}\,dt$ and $X^{.025}e^{-3\lambda}\le D\le X^{.055-\epsilon}e^{12\lambda}$. The surviving correlation has no equal prime, higher prime power or zero-frequency lattice term. This is not an upper bound.

### Smooth packets with a moving carrier

By [A168](pass-168.md)'s concentration at $T=T_0$, the positive-ordinate square integrated on $E$ above height $H$, divided by $B$, is $\gg\delta e^{-4\lambda}$. Change bounded weights on the two length-$O(H)$ end intervals at squared cost $\ll HL^3/B$ by the same Gram bound.

Take $H'\in[H,2H)$ with $T_0/H'$ a power of two. Choose smooth $\rho$ equal to one on $(-\infty,1]$ and zero on $[2,\infty)$. Use $1-\rho(\gamma/H')-\rho((T_0-\gamma)/H')$. This is a sum of $O(L)$ packets $w((\gamma-\xi)/Y)$: take $1-\rho(8u)-\rho(8(1-u))$ at $(Y,\xi)=(T_0,0)$ and telescope the ends with $\rho(u/2)-\rho(u)$ at $\xi=0$ and its reflection at $\xi=T_0$, $Y=H',2H',\ldots,T_0/16$.

Thus some packet $S(y)=\sum_\gamma w((\gamma-\xi)/Y)y^{i\gamma}$ has $\int_E|S(x/(Kr))|^2dr/(Br)\gg\delta e^{-4\lambda}/L^2$. Since $|M^{-1}\sum_b e(bKr)|\ge 1/2$ there, and the constant $1/M$ costs $\ll T_0L^3/(BM)$ by Gram, we get
$$
 B^{-1}\int\psi(r) A_M(Kr)|S(x/(Kr))|^2\,dr/r\gg\delta e^{-5\lambda}.     \tag{2a}
$$

### Convert the packet, not its sharp partial sum

Write $\kappa(v)=(2\pi)^{-1}\int w(t)e^{itv}\,dt$. Uniformly on $B/3\le y\le4B$,
$$
 S(y)=-Y\sum_{B/20<n<20B}\frac{\Lambda(n)}{\sqrt n}
 (y/n)^{i\xi}\kappa(Y\log(y/n))+O(X^{-3}).                           \tag{2b}
$$
For clarity take smooth $\chi$ supported in $(-1,1)$ and one near zero. Put $k(v)=Y\chi(v)e^{i\xi v}\kappa(Yv)$ and $G(z)=\int k(v)e^{-zv}dv$. Integrate $(-\zeta'/\zeta)(s)y^{s-1/2}G(s-1/2)$ on $\Re s=2$ with measure $ds/(2\pi i)$, giving the prime sum with the cutoff by Fourier inversion. Shift to $\Re s=-10.5$. Here $G(s-1/2)\ll_A(1+|\Im s|/T_0)^{-A}$ throughout the fixed strip by integration by parts. Standard heights avoiding zeros by $\gg1/\log |\Im s|$ give vanishing horizontal integrals by the unit count and partial fractions, and the left line costs $O(B^{-11}T_0 L)$ by the functional equation. At the pole and trivial zeros, $G$ saves any power of $Y$: Taylor expand $e^{-zv}$ at zero, since all uncut moments vanish by $w$ being identically zero near $-\xi/Y$. At each nontrivial zero, RH gives $G(i\gamma)=w((\gamma-\xi)/Y)+O_A(Y^{-A}(1+|\gamma|/T_0)^{-2})$ by Schwartz tails and two integrations by parts. This proves (2b), since removing $\chi$ on the fixed prime range costs arbitrarily little.

Insert (2b) into (2a), letting $y=x/(Kr)$, and expand in $n,m$. Put $z=Y\log(y/n)$ and $v=Y\log(m/n)$. Freeze $\psi(r) A_M(Kr)$ at $r=x/(Kn)$ at cost $\ll (1+KM)|z|/Y$ inside the integral by differentiation. The product $\kappa(z)\overline{\kappa(z-v)}$ integrates to $\ell_w(v)$, and its absolute first moment is $\ll_A (1+|v|)^{-A}$. Since $|v|\asymp |m-n|/D$, summing the freezing errors costs $\ll L^2(1+KM)/Y\ll X^{-.24}$. Thus (2a) uses the kernel of (2), with $p,p+h$ replaced by $n,m$ and their logs by $\Lambda$. One can pair conjugate terms before freezing, always choosing $n\le m$.

### Delete the diagonal and both tails

We have $\sum_{n\asymp B}|A_M(x/n)|\ll B/M$: for the nonnegative square the integral has this bound by $u=x/n\asymp K$ and periodicity, and the sum differs by $O(1+KM)=o(B/M)$ by variation. The constant term has the same bound. Hence the terms $0\le m-n\le De^{-10\lambda}$ cost $\ll L^2(e^{-10\lambda}+1/D)/M$ and the terms $m-n\ge De^{10\lambda}$ cost $\ll L^2 e^{-10\lambda}/M$ by rapid decay. Both are $o(\delta e^{-5\lambda})$. The $O(\sqrt B L)$ higher prime powers as either argument cost $\ll B^{-1/2} L^3$ even without this lattice saving, by decay in $|m-n|/D$. This proves (2). No LPZ conjecture or shifted-prime estimate is used.

**Mutual checks.** A1 checked the smooth end decomposition, Mellin sign and carrier, pole removal, freezing, and diagonal and prime-power costs. A2 checked the joint three-edge local densities, Rankin and upper-square cutoffs, shared-prime sum, divisor concentration theorem and final trace normalization. Signed: sun_r32_a1 and sun_r32_a2.

**Milestone 50/100 (+0).** The A1 conditional top-band test is met, not the missing complementary spectrum or the every-start theorem. A2 obtains a necessary shifted-prime correlation, not its exclusion.
