# B115: Bracket actual prefix counts and distinguish suppressed successes from no-hit starts

**45/100 (+0).** Outside a stretched-exponentially sparse set of starts, the full prefix through $H=\lfloor X^{.07}\rfloor$ now has between $.106$ and $2.36$ times the corrected scale $d_n S_{X^{.49}}(n)H/L^2$ genuine pairs. The statements below also track both legal signs in subintervals and progressions. Under a hypothetical sufficiently close real zero many starts in the original deficit set could already have many pairs. Neither the mixed singleton price nor an individual guarantee follows. These are internally checked deductions, not external certification.

## B1. An upper companion, and when the original prefix deficit can contain genuine hits in bulk

Use the [B114](pass-114.md) shell, bands, $Y=X^{.49}$ and all its interval and progression sizes, **without** the free-conductor restriction. Write $N_{I,r,j}(n)$ for the actual pair count, $d=d_{n,r,j}$ and $e=e_{n,r,j}$ for its two legal means in (B1), and
$$
              U=\frac{|I|r}{\varphi(r)^2 L^2}\,S_Y^{(r)}(n).
$$
Except on $O(X\exp(-c_0 L^u))$ starts, simultaneously on every such legal choice,
$$
 \boxed{\displaystyle N_{I,r,j}(n)\le (2.36 d+.277|e|)U.}                \tag{A1}
$$
On [B114 (B2)](pass-114.md)'s classes the $|e|$ term can be omitted, including at $r=1$. This is an upper bound at the short prefix only.

### A positive majorant supported on the same rough integers

Let $a(m)=1_{P^-(m)\ge z}$ with $z=X^{.14}$, $R=\sqrt{3X}$ and $\alpha_p=\log p/\log(3X)$. Take
$$
 C(m)=a(m)\left(1-\sum_{\substack{z\le p\le R\\p\mid m}}\alpha_p\right)
      -1_{\text{good triple},\ p_3>R}\,\alpha_{p_3},
$$
using the distinct increasing prime triples in the accepted cells of [B109](pass-109.md). On $X<m\le3X$, $1_{m\ {\rm prime}}\le C(m)\le a(m)$: the subtracted logarithms are from distinct prime divisors, with product at most $m$. In the good triple term both smaller primes are $\le R$.

The equality of B114 (B1) holds also with $C$ in place of $b$. Indeed the extra mark $\alpha_p$ in [B108](pass-108.md)'s first subtraction has modulus at most one, and goes into the weighted divisor coefficient $pd'$ of the free-integer rule or $pl$ of the variable least-factor rule. It never changes the distinguished small-prime polynomial. On good triples the third prime polynomial is restricted above $R$ and weighted by $\alpha_{p_3}$: [B113](pass-113.md)'s supremum persists by partial summation over subintervals with total variation at most one, and every divisor moment and mixed monomial estimate is unchanged. The same last-prime progression calculation applies by bounded variation. The wheel comparison may use $0\le C\le a$ in the two bracket errors. This proves the equality without transferring a bare prime upper into the signed minorant.

### Evaluate the surviving largest-prime weight

Use [B110 (7)](pass-110.md)'s limiting ordered simplex with exponents $x_1\le\cdots\le x_j$ and sum one. Repeated factors are still negligible at the long width. A composite pays zero in the limit unless $x_j>1/2$ and it is not an accepted triple. In that case its weight $x_j$ **cancels the last denominator**. Let $U_j$ be the resulting integral at order $j$.

* $U_1=1$, $U_2=\int_{.14}^{.5} dx/x=\log(.5/.14)$, and $U_j=0$ for $j\ge5$ since $4\cdot.14>.5$.
* $0\le U_3\le .082740508904$. In the integer certificate of B109, keep just the omitted cells with $2(a+b)\le G$ and charge $\lceil Q/(ab)\rceil$ in units $1/Q$ instead of the former debit. Indeed $x_1+x_2<1/2$ and the integral of $1/(x_1x_2)$ over that cell is at most $1/(ab)$. The identical recursion gives 3587 such cells and **82740508904** units at $Q=10^{12}$.
* Put $a_0=.14$, $b_0=.08$. In the remaining three exponents for $U_4$ write $x_i=a_0+t_i$, $s=\sum t_i\le b_0$. Their product is at least $a_0^2(a_0+s)$. Integrate in the full simplex, dividing by $3!$ for order. Hence
$$
 U_4\le\int_0^{b_0}\frac{s^2\,ds}{12a_0^2(a_0+s)}
     =\frac{b_0^2/2-a_0 b_0+a_0^2\log(1+b_0/a_0)}{12a_0^2}<.003652.
$$

Thus $LW_0 C=\sum_j U_j+o(1)<2.3594$. By B2's long character evaluation below, the same shapes with a twist have
$$
     LW_0(C\chi)=X^{\beta-1}(-1+U_2-U_3+U_4)+o(1).
$$
The absolute value is eventually below $.2767$ since $1.27296<U_2<1.27297$. The continuous factors $\alpha_p$ in this calculation converge uniformly to the exponents and can alternatively be squeezed on a fixed fine mesh at cost bounded by its width times the bounded rough mass.

### The upper needs the edges too

Set $\varepsilon=1/\lceil\exp(2L^{.110})\rceil$. Use B114's affine weights now with the base probability density obtained by smoothing the normalized indicator of $[\varepsilon,1-\varepsilon]$ by a smooth probability bump of radius $\varepsilon/2$. It is at least one on $[2\varepsilon,1-2\varepsilon]$. This variation of B114 is valid: the derivative of each fixed order $j$ costs $O_j(\varepsilon^{-j})$ in supremum, the variation is bounded, and Mellin tails may use the smaller scale $\delta\varepsilon$ with $\delta\varepsilon\lambda X^{.9301}$ still growing as a fixed power. The long shapes still use mass one and bounded clipped integrals.

Round $I/(\lambda n)$ outward on the mesh $\varepsilon$ inside $[0,1]$, with $\lambda=H/X$. There are $\le\exp(5L^{.110})$ grid intervals; the chosen length $\delta$ satisfies $\delta\lambda n=(1+o(1))|I|$. Except on edges of total length $O(\varepsilon H)$ in offsets the rescaled weight is at least $1/\delta$ on that interval. At a legal lift the individual $B(X,Q)$ is $\le4d$: the proof of B113's table still gives $d\ge1/2$ unless the quadratic sign is constant $+1$. Indeed each odd conductor prime is free or fixed by $r$, and the dyadic part on legal lifts of a fixed residue is constant or balanced by the odd-unit calculation there. In the constant case the factor equals $d$. Thus the missing edge contribution to the comparator before division by $\log n$ is at most
$$
       O\big((1+\varepsilon H/r)d\log Z\big)=o(dLU).
$$
Use B114's comparison with $C$, the same relative transfer, and both directions $S_Y^{(r)}/S_Z^{(r)}=1+o(1)$ on the good set (use tolerance $1/L$ in the same CRT tail). This gives (A1) with the indicated slack, since $|e|\le d$. When $e=o(d)$ its cost fits the slack as well.

**Why the distinction matters.** If a retained zero has $1-X^{\beta-1}\le .0063$, on every constant-positive quadratic row outside the stated exceptions one has
$$
 0<.070\,d_n S_Y(n)H/L^2\le N(n)
    \le 2.36\,d_n S_Y(n)H/L^2<.015\,S_Y(n)H/L^2 .
$$
There are $\gg X/w$ such rows before and after exceptions, since all multiples of $w$ qualify and $u=.140>.135$ when retained. This is **conditional**, not an assertion of such a zero. On this branch the exact $E$ would therefore contain many genuine successes. This does not lower-bound their $D_n^2(S_n/M)_+$, nor permit deleting them from the original unnormalized test.

## B2. Resolve the tilted sign and strengthen the prefix lower on every legal class

Use B1's $d,e,U$ and $\xi=X^{\beta-1}$, with $\xi=e=0$ in the inactive band. On the same exceptional budget as (A1), simultaneously for every indicated legal class and interval, we get
$$
            \boxed{\displaystyle N_{I,r,j}(n)\ge
                        [.106\,d-1.2345\,\xi e]_+\,U.}                 \tag{B1}
$$
On [B114 (B2)](pass-114.md)'s classes, including $r=1$, we can take $.106\,d\,U$ regardless of sign. On a class fixing $\chi(n+k)=-1$, $e=-d$, so (B1) gives $(.106+1.2345\xi)d\,U$. On an unfavorable class (B1) can be zero. This is a simultaneous lower **outside** the exceptional rows, not a positive lower on every class or every start.

### Long character evaluation with the parity of each shape

For a product of $j$ increasing distinct primes at least $z=X^{.14}$, let $F_j$ be one of the bounded shape weights above or in [B110](pass-110.md), and let $J_j$ be its limiting integral in (7) there on the ordered simplex (including its sign). Then at the long width of [B113](pass-113.md), uniformly for [B114](pass-114.md)'s affine weights, including the varying base density just used by B1,
$$
         L W_0 F_j=J_j+o(1),\qquad
         L W_0(F_j\chi)=(-1)^j\xi J_j+o(1)                            \tag{B2}
$$
in the retained case for the second formula. These weights may include the continuous factors $\alpha_p$. Rough repetitions cost $o(1)$ in this normalization by B110 with the additional $\delta^{-1}$ and $\lambda_0^{-1}$ losses.

Indeed use [Thorner–Zaman, Corollary 1.4 and Remark 1.5](https://arxiv.org/pdf/2108.10878#page=3) at conductor $w$. Summing over units with weights $\chi$ cancels the principal term and leaves the derivative density $-t^{\beta-1}dt$ for log primes; for ordinary log primes the density is $dt$. For either measure on primes remove the logarithm by partial summation. At each endpoint of scale $y\gg X^{.14}$ the cumulative error is $O(y\exp(-c L^{.45}))$, absorbing even $w$ times the class errors as in B113. Replace the $j$ prime measures by their continuous counterparts **one coordinate at a time**. With the other variables fixed, $y=n/\prod_{i\ne l}t_i$ for coordinate $l$; ordering and shape restrictions give finitely many clipped intervals. The variation and supremum of the weighted integrand before normalization are $O(1/\delta)$, including the $\alpha_p$ factors. Each remaining prime or continuous measure has bounded absolute reciprocal mass on $[z,3X]$. Thus each replacement costs $O((\lambda_0\delta)^{-1}\exp(-cL^{.45}))$ after normalization, still negligible. The product of the twisted densities differs from the ordinary one by the factor
$$
       (-1)^j\Big(\prod_i t_i\Big)^{\beta-1}
                       =(-1)^j \xi(1+o(1))
$$
uniformly on the support. B110's ordinary simplex limit applies as in B114 (the ratios $\alpha_p$ converge uniformly to the corresponding exponents). This proves (B2); no independence of prime signs in a short interval was used.

### Directed improvements to the actual debit

Write $c_o,c_e$ for the limiting nonnegative composite debits of $b$ on odd and even orders respectively. We prove
$$
                      1-c_o\ge .67065,\qquad c_e\le .56382.            \tag{B3}
$$

**Triples.** Keep exactly the same 6,231 omitted cells of [B109](pass-109.md); only price them more accurately. Split each into $16^2$ microcells. For lower corner $(i/G,j/G)$ meeting the ordered region $x\le y\le1-x-y$, we have $i\le j$, $i+2j\le G$. The product $xy(1-x-y)$ is at least its value at the lower corner: the corner is ordered, the segment to any ordered point in the cell stays in that convex region, and both partial derivatives there are nonnegative. The extra unit of debit when $1-x-y\le1/2$ requires $2(i+j+2)\ge G$. This gives an upper charge of **.288921385325951535** in total. For reproducibility append each $(a,b)$ to a list named PAIRS at the bad-cell increment in B109, then use:

~~~python
Q,K,G=10**18,16,16000
def up(a,b): return (a+b-1)//b
count=cost=0
for a,b in PAIRS:
    for i in range(K*a,K*(a+1)):
        for j in range(max(i,K*b),min(K*(b+1),(G-i)//2+1)):
            count+=1
            cost+=up(Q*G*(1+int(2*(i+j+2)>=G)),i*j*(G-i-j))
assert (count,cost)==(1525366,288921385325951535)
~~~

**All orders.** Let $R_j$ be the unrestricted rough integral at order $j$, on the ordered simplex, with weight one. As in B110 multiply by $\sum x_i=1$ and use symmetry. This leaves the integral of $\prod_{i<j}dx_i/x_i$ over $x_i\ge.14,\sum_{i<j}x_i\le.86$ divided by $(j-1)!$. Use mesh $1/100000$, lower corners and the reciprocal upper per cell. For $a_0=14000$, put $F(t)=\sum_{i\ge a_0}t^i/i$. The cumulative coefficient through degree 86000 of $F^{j-1}/(j-1)!$ majorizes $R_j$. There is a linear-time recurrence at each order: for $P_l=F^l/l!$, $tP_l'=P_{l-1}t^{a_0}/(1-t)$. Round each new coefficient **up**:

~~~python
prev=[Q]*86001
out=[Q]
for l in range(1,7):
    cur=[0]*86001
    for m in range(14000*l,86001):
        cur[m]=cur[m-1]+up(prev[m-14000],m)
    prev=cur
    out.append(cur[-1])
assert out[1:]==[1815331495291390588,995184104104799731,
                 189886542477706483,10106327298495801,
                 59647438298185,14694056]
assert 1000*sum(out)<4011*Q
~~~

Thus $R_j\le\text{out}[j-1]/Q$, in particular $LW_0 a<4.011$ eventually. The semiprime debit vanishes in the limit by B110. For $4\le j\le7$ first charge $(j-1)R_j$. At $j=4$ save one unit where the largest factor exceeds exponent $1/2$. In this region the other three have sum $s<1/2$ and
$x_1x_2x_3 x_4\le (s/3)^3(1-s)\le1/432$. The contribution saved is at least $432\cdot .08^3/(6\cdot 3!)=.006144$, using the translated simplex volume and sorting the three smaller coordinates. Hence
$$
 c_o\le .288921385325951535+4R_5+6R_7,\qquad
 c_e\le3R_4+5R_6-.006144,
$$
which proves (B3).

### Use the signs before taking bounds

By (B2), the coefficient in braces in B114 (B1), multiplied by $L$, is
$$
 \begin{aligned}
 d(1-c_o-c_e)-\xi e(1-c_o+c_e)+o(d)
   &=(1-c_o)(d-\xi e)-c_e(d+\xi e)+o(d)\\
   &\ge .10683\,d-1.23447\,\xi e+o(d).
 \end{aligned}
$$
Both factors $d\pm\xi e$ are nonnegative, so both directed substitutions are valid even when the twisted term has opposite sign. All additive $o(1)$ errors from (B2) are multiplied by $d$ or $e$ with $|e|\le d$. For the lower use B1's improved mesh **rounding inward** as in B114. Its base weight has supremum $1+o(1)$ and the chosen length is $(1+o(1))|I|/(\lambda n)$. The same transfer and tail are uniform with relative error $o(1)$ on the scale $dU$. Since $|e|\le d$, the rounding in (B1) has positive slack, and actual counts are nonnegative. B114's free classes have $e=o(d)$, giving the additional assertion. This concludes the lower without discarding any suppressed sign by assumption.

**Mutual checks.** B2 checked the logarithmic majorant on the marked products and accepted triples, independently reproduced the 3,587 upper cells and charge, and checked the four-factor integral, mesh edges, sign bound and conditional threshold. B1 independently reproduced all 1,525,366 microcell charges in aggregate and the six rough-integer upper sums, checked the parity calculation and uniform long comparison, the four-factor saving and the directed sign substitutions. Signed: sun_r21_b1 and sun_r21_b2. Stop at 115 for council and handoff.
