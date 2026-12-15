# C148: Subtract turning phases and shorten the signed divisor squares

**55/100 (+0).** An alternative packet test pays the high logarithmic phases directly on the original square geometry. On the long window a count-dependent phase cuts the short divisor list further. The modified packet bound and the signed fourth-price upper remain open.

## C1. Pay the turning phases directly on the actual square geometry

[C147](pass-147.md) gives a reason not to insist on a short-lag variance theorem for an input carrying high logarithmic phases. Here is an **alternative sufficient test**. It does not estimate $\mathcal E_K(Y)$ or assume a zero-free strip. It pays the scalar twists from that argument directly on the original operator, with room even at the most expensive transition height.

Use [C139](pass-139.md)'s $W,H,h,K$, [C144](pass-144.md)'s whole signed $Y$, and [C120](pass-120.md)'s $R$. Put
$$
 |t|=X^\tau,\quad .8728\le\tau\le1.1731,\qquad
 b_\tau=(\tau-1.0195)_+,\qquad
 d_\tau=\min\{(\tau-.8728)/2,\ .0384-b_\tau/4\}.
$$
We construct a real vector $g$ on the shell, using only $Y$, for which $Z=Y-g$ satisfies
$$
 \boxed{\begin{aligned}
   \|Rg\|^2&\ll X^{.9925+o(1)},\\
   \left|\sum_{m\in I} Z_m m^{it}e(\alpha m)\right|
       &\ll X^{1-d_\tau-.0005}\qquad(\text{every interval }I,\ \alpha\in\mathbb R),\\
   \mathcal E_K(Z)\ll X^{1.5869}
       &\quad\Longrightarrow\quad \text{the original C130 (123) median}.
 \end{aligned}}                                                       \tag{159}
$$
Here $R$ on a physical vector acts on its Fourier transform. The last hypothesis is **open**. Only the auxiliary vector changes; the final median includes every original condition and charge. In the new test make a single list for $Z$ on each mask and packet, not one per order or phase.

The height range reflects the direct extension of [C146 (155a)](pass-146.md) for this scalar comparison. The derivative sweeps $O(X^{b_\tau})$ packets locally, still a frequency interval of length $o(1)$. The normalized squared test mass in the selected bands is $\ll W X^{.8728-\tau+b_\tau}$; outside the sweep and its neighboring packets it is $O(h^2)$. On the remaining modes Cauchy against the test on each mask and then Cauchy over these packets costs at most
$$
 \sqrt W X^{b_\tau/4}\Big(\sum_a F_{ja,k}^2\Big)^{1/4}
$$
up to a constant. Thus the hypothetical packet bound for an ordinary divisor-bounded input would enforce cancellation at exponent $d_\tau$ up to subpower losses. For $\tau\ge1.0195$ the selected-band saving $(\tau-.8728-b_\tau)/2=.07335$ exceeds the other saving. This argument forces a positive saving in the open range; it is not a classification of all possible obstructions.

### Sum over the roots before bounding the offset square

For any interval $J\subset(X,5X)$ of length at most $W$ let
$$
 u(m)=1_J(m)m^{it}e(\alpha m),\qquad
 \beta_\tau=\min\{.63-\tau/2,\ \tau/2-.3895,\ .1133\}.
$$
Uniformly,
$$
                         \|Ru\|^2\ll W X^{-\beta_\tau+o(1)}.            \tag{159a}
$$
First remove the multiplier $\phi_0$ in C120 **only for this estimate**. By the same first- and second-derivative estimates as in C146-147, $|\widehat u|\ll W\sqrt{|t|}/X+X/\sqrt{|t|}\ll X/\sqrt{|t|}$ everywhere, and $\ll h$ outside the derivative sweep enlarged by $1/h$. In this enlarged interval at most $O(1+q X^{b_\tau}/h)$ centers of denominator $q$ have a C120 bump intersecting it, since each radius is $\le1/H$. Their union over $q\le X^{.24}$ has measure $\ll H^{-1}X^{b_\tau+o(1)}$ by summing $1/(Hq)$ per center. Thus
$$
 \|(1-\phi_0)\widehat u\|^2
       \ll h^2+X^{1.5-\tau+b_\tau+o(1)}
       \ll W X^{-.1133+o(1)} .
$$
Here the smooth-to-truncated multiplier error is negligible. By [C110 (83c)](pass-110.md) and positivity it remains to bound $\langle T_0\widehat u,\widehat u\rangle$ by $Wh^2 X^{-\beta_\tau+o(1)}$: the normalization of the squared response costs $X^{-1.44}\|T_0\|^2\ll X^{-.48+o(1)}$.

With the original block labels $j$, left endpoints $u_j$, offsets $k\in K_j$ and $d_k=k(k-1)$, [C101](pass-101.md) gives this form exactly as
$$
 \sum_{j,z\in\mathbb Z}\Phi(z/h-3/2)
       \sum_{X<s^2\le2X,\ s>0}
             \left|\sum_{k\in K_j}u(s^2+u_j+z+d_k)\right|^2 ,
$$
where only the original blocks are included. For each fixed $j,z,k,l$, the two interval constraints on the roots after expansion cut out an interval of length $O(A)$, $A=W/H$. Thus $|z|>.05X$ costs $\ll Wh^2(h/X)$ by the inverse-square tail of $\Phi$. On the rest, the diagonal costs $O(Wh)$.

For $r=|k-l|\ge1$, set $a=u_j+z+d_k$, $c=u_j+z+d_l$. The additive twist is constant in $s$; the varying phase in cycles is
$$
              \frac{t}{2\pi}\log\frac{s^2+a}{s^2+c}.
$$
Its second derivative has constant sign and magnitude $\asymp\lambda=|t|r/X^{3/2}$. In fact the derivative in $y$ of $(y-s^2)/(s^2+y)^2$ is $(3s^2-y)/(s^2+y)^3\asymp X^{-2}$ between $a,c$ because $1.45H<k,l\le1.52H$ and $|z|\le.05X$, while $|a-c|\asymp Hr$. Therefore the root sum is $O(A\sqrt\lambda+1/\sqrt\lambda)$ by the increment proof in C147. Summing first over $r\le h$ with $O(h)$ pairs per block at each $r$, the normalized cost in units $Wh^2$ is
$$
   \ll (|t|h/X^{3/2})^{1/2}
      +A^{-1}(X^{3/2}/(|t|h))^{1/2}
    \ll X^{\tau/2-.63}+X^{.3895-\tau/2}.
$$
There are $O(H/h)$ blocks and $\sum_z\Phi(z/h-3/2)\ll h$. This proves (159a). The saving relies on the curvature and the original range of roots, not on distribution of primes.

### Adaptive subtraction at the varying prices

Partition the shell into consecutive disjoint blocks of $W$ sites, clipping the ends. In each block start with $Z=Y$. While a real or imaginary part $v$ of some $u$ as above on a subinterval of this block has
$$
                 |\langle Z,v\rangle|> W X^{-d_\tau-.0005},
$$
subtract $c_v v$ from $Z$ with $c_v=\langle Z,v\rangle/W$. This rule may choose a maximizer of the ratio to the threshold, by compactness modulo one in $\alpha$ and finitely many interval choices; any violating choice works. The decrease in squared norm is at least $W|c_v|^2$ since $\|v\|^2\le W$. The initial squared norm is $\le WX^{o(1)}$. Thus there are at most $X^{.0778+o(1)}$ steps per block, and
$$
          \sum_v |c_v|X^{-d_\tau-.0005}\le\sum_v|c_v|^2\ll X^{o(1)}.
$$
The stop gives the scalar bound by summation over blocks. By the piecewise linear formulas, $\beta_\tau-2d_\tau\ge.0085$ throughout (the narrowest margin is at $\tau=.9496$). Apply (159a) for both signs of the phase and use the last coefficient bound. The squared response to all the subtractions on this block is $\ll WX^{-.0075+o(1)}$. Since $R^*R$ has bandwidth at most $W$, only neighboring blocks can interact. Cauchy and summation prove the first line of (159).

### Transfer the modified packet test without a new uniform pointwise bound

The remaining $Z$ has squared norm $\ll WX^{o(1)}$ on every interval of length $O(W)$ by the blockwise decrease. Hence so does $B-g=Z+G+E$ by C144. In each mask and packet adjoin [C143](pass-143.md)'s bounded number of reserved bands to the minimizing $K$ for $Z$. The same triangle inequality as in C145 gives $\mathcal E_{K+O(1)}(B-g)\ll X^{1.5869}$ under (159)'s hypothesis. Use the heaviest $K+O(1)$ bands and their reflections on this real input in C139. Its selected part costs $X^{.9933+o(1)}$ in squared response because C139 uses only the order of the list size and the total squared input norm. Its remaining synthesis $f$ has the same local squared norm upper by bounded overlap. Thus [C142](pass-142.md)'s endpoint smoothing gives $\mathcal P(f)\ll X^{1.5869}$, and [C141](pass-141.md)'s short-lag comparison gives the full $\mathcal T_2^{[h]}(f)\ll X^{1.5869}$. These steps use the local squared norms, not a pointwise bound on $g$. Now [C135](pass-135.md) gives $\|Rf\|^2\ll X^{.99345+o(1)}$. Combining the three squared costs proves the implication to the unchanged median by [C130](pass-130.md).

Unlike shell averages that allow exceptional starts, this estimate is on test vectors on every local interval. It pays the scalar phase obstruction tested above, **not** arbitrary superpositions inside a packet. No implication that the remaining arithmetic is free of other zero-free consequences, or that a square center has a witness, is claimed.

## C2. A signed difference of short square energies with no moving product cutoff

On [C147 (158)](pass-147.md)'s actual sites put
$$
   Y_1=\sqrt{3M}=X^{.262505+o(1)}.
$$
Use its one medium-prime bit $E_i$ with range $(Y_1,\sqrt{Q_i})$, its small-divisor indicators $x_{i,a}$ now through $Y_1$ including $x_{i,1}=1$, and its small-prime logarithm $T_i$ with this same cutoff. Keep the separated readings. In exchange for shortening the quadratic list further, use a **count-dependent phase** computed from that list:
$$
 m_i=\sum_{p\le Y_1,\ p\ {\rm prime}}x_{i,p},\qquad
 \theta_i=\frac{\pi}{2\max(2,m_i)},\qquad
 u_i=\frac{e^{\mathrm i\theta_i}}{2\cos\theta_i}.
$$
In particular the phase is identical at counts zero, one and two. We have $u_i+\overline u_i=1$ and $|u_i|\le1/\sqrt2$. Form the signed combination of ordinary squares
$$
 S_{i,d}=\sum_{\substack{a\le Y_1\\d\mid a}}\mu(a)u_i^{\omega(a)}x_{i,a},
 \qquad
 J_i'=(1-E_i)T_i\sum_{d\le Y_1}\mu(d)|S_{i,d}|^2 .
$$
With $s_i'=(\log Q_i/B)1_{\{J_i'>1/2\}}$ in both lines of [C139 (142)](pass-139.md) at $\gamma=.125$, on the same certified family and with [C146](pass-146.md)'s $S,T$,
$$
 \boxed{\displaystyle
   \sum_S(Bq)^4\mathbb E H^\circ\ll T
        \quad\Longleftrightarrow\quad
   \sum_S(Bq)^4\mathbb E H'\ll T .}                                     \tag{160}
$$
There is no $a b<\sqrt{Q_i}$ constraint in these squares. The phase dependence on a list statistic is nonlinear and falls **outside** C147's lower-bound class.

### Two tails that cannot occur together

First ignore separation. When $E_i=1$ or $T_i=0$, the input is composite and $J_i'=0$. Otherwise $Q_i$ has a prime $>\sqrt{Q_i}$ and complementary cofactor $c<\sqrt{Q_i}<3M=Y_1^2$. All primes of $c$ are at most $Y_1$. The small indicators are exactly the divisors of $c$ up to $Y_1$, and $m=m_i=\omega(c)$. Suppress $i$ in $u_i$. Expanding the squares and using $\sum_{d\mid(a,b)}\mu(d)=1_{(a,b)=1}$ gives
$$
 \sum_{\substack{a,b\mid c,\ (a,b)=1\\a,b\le Y_1}}
       (-u)^{\omega(a)}(-\overline u)^{\omega(b)} .
$$
The unrestricted sum is $1_{\{c=1\}}$ since each prime contributes $1-u-\overline u=0$. The tails $a>Y_1$ and $b>Y_1$ are disjoint since $ab\mid c$. In the first tail sum freely over $b\mid c/a$; its factor is $(1-\overline u)^{m-\omega(a)}=u^{m-\omega(a)}$. Thus the **combined** tail is
$$
          2\Re(u^m)\sum_{a\mid c,\ a>Y_1}\mu(a)=0 .
$$
For $m=0,1$ the tail is empty, and for $m\ge2$ the phase gives the zero. On $c=1$ the multiplier $T_i$ is one. Hence $J_i'$ equals the prime bit exactly before thresholding.

In fact for $Y_1/z<d\le Y_1$ the square reduces to $|u_i|^{2\omega(d)}x_{i,d}$ when $\mu(d)\ne0$, even after separation, because any additional prime must exceed $z$. After separation the entire identity can change only at the C145 affected sites. This remains true even with a changed phase. The binary threshold allows the signed comparison of C146 at fourth cost $X^{1.9966+o(1)}$, proving (160) with the positive pilot deficit, signed center, original absence weights, independent slots and **unconditioned** compatibility. The projection, training, original prices and full matched debit of C120 have not changed. Bounding the separate square energies from above does not bound their signed deficit.

**Cross-lane scope.** [B146 (1)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/76b4612d53491bd2d71672a201074b79e755eb2e/research/pointwise-sieve/pass-146.md) keeps the sign of a different large cofactor. Here the single dominant prime and disjoint tails are essential. [A147 (3)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8bcdcacdd7878fd8dbec8a3d989a503a41ee44c6/research/almost-all/pass-147.md) averages a quadratic replacement over starts with a linear test. It does not pay the sign of (160) on a prescribed start.

**Mutual checks.** C2 checked the root curvature, localized multiplier cost, varying subtraction budget and endpoint transfer with local squared norms. C1 checked the dominant-prime split, coprimality in the square expansion, disjoint tails, count-dependent phase and top divisor range. Internal checks only. Signed: sun_r28_c1 and sun_r28_c2.
