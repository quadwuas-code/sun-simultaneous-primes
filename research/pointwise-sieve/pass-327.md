# B327: A signed central slice and an actual two-prime sector with changing roles

**R56 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 320](handoff-320.md). Separate classical tests; no cross-credit.

## B1. The adverse sign transfers to every central product slice, with an exact converse

Use [B326 (278)](pass-326.md) and its **same** surviving array. Set $S_0=\Re S(1,1)$ and $\Delta=X^{-4\mathcal L_0}/8$, so $\Delta^{-1}X^{-.00130}=8X^{-s_*}$. On the circle write $T_\Delta(t)=\Delta^{-1}(1-\|t\|/\Delta)_+$, and write $\langle z\rangle$ for the argument in turns of a unit complex number. For a CRT unit $r$, define the actual signed slice
\[
 A(r)=\Re\sum_{(\chi,\psi)\in\mathcal R_*} B_{\chi,\psi}\,
                 T_\Delta(\langle (\chi\psi)(r)\rangle).
\]
Then, with $r$ uniform on the units **only in the mean**,
\[
 S_0-A(r)\ll X^{-s_*+o(1)}\quad\text{for every }r,\qquad
       \mathbb E_r |A(r)-S_0|\ll X^{-s_*+o(1)} .                   \tag{280}
\]
In particular the original upper is equivalent to the same upper on $\min_r A(r)$. This is not deletion by size: the interior weights rise to $\Delta^{-1}$ and the outside signs are compared to the excess weight inside.

**One side uniformly.** The Fourier coefficients of $T_\Delta$ are $a_j=(\sin(\pi j\Delta)/(\pi j\Delta))^2$, $a_0=1$, with sum $\Delta^{-1}$. Thus $A(r)-S_0$ is the sum over $j\ne0$ of $a_j\Re S(r^j,r^j)$. Each diagonal is bounded below by $-X^{-.00130+o(1)}$ by (278). Importantly this is a statement on the actual common mask even if $r$ is chosen after seeing it.

**Reverse on average.** For $0<|j|\le X^{.0721}$ every mean $\mathbb E_r S(r^j,r^j)$ vanishes: [B317](pass-317.md) removed all products of those orders in both shapes. Also $|S(u,u)|\ll X^{o(1)}$ uniformly. Indeed B326's completion applies to all $0<|h|<2K$ with $\sum_{h,j}|a_j^w a_{j-h}^w|\ll X^{o(1)}$, and its zero mode is paid. Hence the mean difference is $\ll X^{-.0721+o(1)}\Delta^{-2}$ by the Fourier tail. Together with the uniform one-sided bound this proves (280).

If $N$ nonzero pairs survive, the expected count in the slice is at most $N(2\Delta+X^{-.0721})$ since each product takes equally many occurrences of its roots of unity. Thus there exists a direction with at most $3N(2\Delta+X^{-.0721})$ terms **and** absolute comparison error at most three times the mean in (280), by Markov. In [B301](pass-301.md)'s illustrative geometry the width exponent is $.000530$; no eligible label on that geometry is presumed. A large positive failure cannot hide by relocating product angles. No upper on an actual central slice has yet been obtained, so this does not meet (246).

## B2. Sign the actual two-prime sector even when the distinguished prime changes roles

Inside [B326 (279)](pass-326.md)'s same $\mathcal D$ take $d=ps$ for $p<s$ prime with exponents $x,y$ satisfying
\[
 .3505<x\le .489,\quad y\notin(.504,.540],\qquad
                      .8905<x+y\le1.109 .
\]
These miss both B308–309 sectors. They cannot be $et$ of B312: $t$ would have to be one, but a full two-prime label needs one exponent in $(.504,.540]$. Use the true $I_d=\mathcal L_I^0[1_{d\mid Q}]$ without a pre-sieve. Set $c=1.3e^\gamma/28$ and define
\[
 \begin{split}
 U(a)&=c\int_{\max(.504,a+.0464)}^{.540}\int_{.8905}^{.8907}
    \frac{2-w}{(2-h)(w-a)(h-w)}\,dh\,dw,\\
 D(a)&=c\int_{\substack{.8905<h\le.8907\\ .504<h-a\le.540}}
    \frac{(2-h+a)\log((h-a)/.0464-1)-2}{(2-h)(h-a)}\,dh,\qquad
 B(a)=U(a)+D(a).
 \end{split}
\]
An empty interval contributes zero. With $S$ of [B308](pass-308.md), the **entire sector** in (241) is
\[
 \sum_{p,s}\{B(x)+B(y)-S\}(f_pf_sT_1-I_{ps})+o(1),\qquad
                    B(x)+B(y)-S> .000001 .                       \tag{281}
\]

**Incidence check.** No label can contain $p,s$ together: two factors were excluded and a third would push the exponent beyond $.8907$. Thus the change in $F_*(ps)$ from $-S$ is the sum of two single-prime increments. A prime of exponent $a$ cannot be a single-prime mark $v$ here. Its use in a two-prime $v$ gives $U(a)$ by [B309 (245)](pass-309.md), now clipping at $w-a>.0464$. Its use as the distinguished prime gives $D(a)$: the other mark is either a prime with negative weight or an unordered pair with positive weight, at $w=h-a$. Their harmonic densities are $1/w$ and $\log(w/.0464-1)/w$ by [B261](pass-261.md); multiply by $-2/(2-h)$ and $(2-w)/(2-h)$ respectively. These increments count each original role, including both roles on a three-prime label where applicable.

The formulas use [B306](pass-306.md)'s fixed-band prime law, uniformly with these moving endpoints by a fixed fine mesh and then refinement; collisions of primes cost $o(1)$. For restoring [B295](pass-295.md) labels **only in these increments**, the absolute error at $p$ is at most a bounded sum $\Delta_p$ of deleted coefficients times $f_{e/p}$ with $\sum f_p\Delta_p\ll X^{-.002+o(1)}$. As in B309, $\sum_s|T_{ps}|\ll I_p+f_pT_1$ by boundedly many physical prime factors in the bands and bounded harmonic sums. Thus [B261 (159)](pass-261.md) pays these errors by the true singleton tests. The same summability pays uniform $o(1)$ errors and removal of $1/v(ps)$; both singleton cross terms of $T_{ps}$ give their model values in aggregate because $x,y<.759$. The genuine product has not been replaced by its density.

Finally $D(a)\ge0$ on its whole support by $(2-w)\log(w/.0464-1)>2$. For all allowed $x$,
\[
 U(x)\ge\frac{1.781\cdot1.3}{28}\frac{1.46}{1.1095}
   \frac{.0002}{.3867}\min\left(\frac{.036}{.1895},\frac{.0046}{.051}\right)>.00000507 .
\]
Use the full $w$ width through $x=.4576$, then the decreasing ratio $(.4936-x)/(.540-x)$. Since $S\le.00000404+o(1)$ this proves (281). Only **after** these sign and restoration checks may the entire $I_{ps}$ term be discarded for an upper. Its numerical cost in the original budget is next; no individual prime-count estimate has been used at the product modulus.

**Mutual checks.** B2 checked B1's product-slice Fourier sign, restored carrier and order tail. B1 checked B2's clipped role integrals, singleton restorations, modulus exclusions and positive lower. Internal checks only. Signed: sun_r56_b1 and sun_r56_b2.
