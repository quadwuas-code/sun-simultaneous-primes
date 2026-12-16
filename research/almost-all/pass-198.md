# A198: A curved zero window and simultaneous integer-alias tests

## A1. Only count zeros in an explicit curved region

Keep [A197](pass-197.md)'s classical setting. The same conclusion (1) holds **without limiting the number of zeros in the entire rectangle**: count at most two with multiplicities, including the match, only where
$$
 \boxed{\displaystyle d\le J,\quad |\tau|\le R_*,\quad
 d\le\Delta+35+\tfrac{25}{8}\log(1+(\tau/100)^2).}                 \tag{1}
$$
Here $J,R_*$ are sufficiently large fixed constants as before. Thus right at the matched ordinate only deficits through $\Delta+35\le83$ can matter for this test, independent of implied density constants. This still assumes a matching zero and a restriction on its neighbors.

### Use the logarithmic derivative at the match

Sum over all nontrivial zeros of this character. The completed logarithmic derivative at $1+100/L+i\gamma$ as in [A176](pass-176.md), divided by $L$, gives
$$
 \sum_\rho \frac{100+d}{(100+d)^2+\tau^2}
 \le \frac{\log(c(2+|\gamma|))}{2L}+\frac1{100}+o(1)\le.0191.
$$
Indeed the real gamma term costs $\tfrac12\log(2+|\gamma|)+O(1)$ before division, the ordinary logarithmic derivative is bounded by $-\zeta'/\zeta(1+100/L)$, and the two exponent ceilings are $.006,.012$.

For each zero above the curved ceiling in (1) put $v=1+(\tau/100)^2$ and $t=d-\Delta-35-(25/8)\log v>0$. Its weight $e^{-.32(d-\Delta)}$ divided by the displayed kernel is at most
$$
 e^{-11.2}\frac{e^{-.32t}}v
       (183+(25/8)\log v+t+100(v-1))\le183e^{-11.2}
$$
by $\log v\le v-1$. Hence their total weight is below $.000048$. With exponent $.65$ in place of $.32$ it is below $5\cdot10^{-10}$ by another factor $e^{-.33\cdot35}$.

### Preserve the two-frequency margin

Take $J$ as in A197. If the match is alone under the curved ceiling through $|\tau|\le R_0$, integrate on the whole scale interval: all retained pairs having either $|\tau_i|>R_0$ are negligible in aggregate for sufficiently large fixed $R_0$ by [A196](pass-196.md), say below $e^{-64}\int m_1$. In the remaining terms, after normalizing as in A197, the single wave in either slot is perturbed by at most the respective weight sums just proved since $x>.32$, $y-x>.65$. Their product still has real part $>.99$ after factoring out $e^{-\Delta y}$.

Otherwise take A197's two zeros through $R_0$, normalizing by the smaller deficit $d_0\le\Delta$. For all retained terms with $|\tau|\le R_*$ the smooth product integral again has its untwisted value up to $o_{J,R_*}(1)$. The respective normalized slot errors from above the curve are no larger than before. Both leading slots have modulus at most two, so the perturbation of their product, even after averaging in $x$, is less than $.000097$. Apply A197 (1a) to the leading two only. On an interval of length $\gg_{J,R_0}1$ a fixed rotation of their contribution **including** $e^{(-d_0+i\tau_0)y}$ has real part above $.00129e^{-d_0 y}$ by the same derivative bound. Subtracting the perturbation leaves more than $.00119e^{-50.4}>e^{-57.16}$, still above the $e^{-57.2}$ transfer threshold. Average the remaining distant pairs on that interval, choosing $R_*$ after $R_0$ as in A197, at cost below $e^{-64}$ times its integral of $m_1$. Together with the $d>J$ tail of the same size this proves the claim. This is a conditional obstruction to the auxiliary estimate, not to Sun's conjecture.

## A2. One frequency test must survive every thinning of the integer aliases

Keep the full [A196 (2)](pass-196.md) setup and [A197](pass-197.md)'s $A,D_a$. Again use only RH from the external [#384 premise](handoff-195.md), with no LPZ or local replay. Fix a smooth compactly supported $\phi$ on the positive axis, identically one on $[1/40,40]$, and write
$$
 \sigma=Y/V=U/D,\qquad N=\lfloor\sigma\rfloor,\qquad
 f_{a,h}(s)=\int w((\omega-\xi)/Y) A(\omega)D_a(\omega,h)
                       e^{i\omega s}\,d\omega/(2\pi).
$$
If $\mathcal R>X^{-.0002}/M^2$, there are **one** $a\in\{0,1\}$ and **one** $|h|\le X^{.4}$ such that, writing
$$
 C_k=\int_0^\infty|\phi(r) f_{a,h}(\log r)|^2 e(kVr)\,dr,\qquad e(z)=\exp(2\pi iz),
$$
we have for **every** complex vector $b$ on $1,\ldots,N$ with $\sum b_j=1$ and $\sum|b_j|^2\le X^{-.0003}D/M$
$$
 \boxed{\displaystyle
   \sum_{i\ne j} b_i\overline{b_j} C_{i-j}
       \gg X^{-.00021}/(\sigma M^2).}                                 \tag{2}
$$
Unlike merely counting large products of bands, (2) requires positive signed correlation on simultaneous tests of the **same** spectrum. These are integer sampling aliases, not Fourier coefficients of $G$.

### The continuous integral has to see the integer samples

By A197's common Fourier majorant for the prime threshold, Minkowski and the block contraction, some $a,h$ already satisfy
$$
        V^{-1}\sum_{V/40<v<40V}|f_{a,h}(\log(v/V))|^2
                       \gg X^{-.00021}/M^2.
$$
Indeed the two exterior factors from the $p$ sum are bounded by logarithms on this range. The common majorant has logarithmic mass and the cutoff and physical truncation errors are negligible. This extraction follows the supremum **inside** the original squared average.

Put
$$
    g_b(r)=\phi(r)e^{-i\xi\log r} f_{a,h}(\log r)
                    \sum_{j\le N} b_j e(jVr),
$$
zero off the positive axis. At every indicated sample $r=v/V$ the polynomial equals one. After demodulation its Fourier transform in $r$ has negligible tails outside $[-C Y,C Y]$ for a sufficiently large fixed $C$, uniformly in $b$. In detail the phase before the Fourier transform is $(\omega-\xi)\log r+2\pi jVr$ with derivatives of every fixed positive order $O(Y)$ on the support. Beyond $C Y$ repeated nonstationary integration gives arbitrary inverse powers of the transform frequency. The coefficient losses $\sum|b_j|$ and $\int |w A D_a|$ are at most polynomial by Cauchy and A197. Hence $\|g_b'\|_2\ll Y\|g_b\|_2+O(X^{-10})$. Integrate the derivative of the squared modulus on disjoint intervals of length $c/Y$ about $v/V$. This gives
$$
 V^{-1}\sum_v|g_b(v/V)|^2
      \ll \sigma\int |g_b(r)|^2\,dr+O(X^{-9}).
$$
The integral expands into the form in (2) including its diagonal. By A197,
$$
 |C_k|\le C_0\ll X^{o(1)}Q/U\ll X^{o(1)}/(MU).
$$
So the diagonal costs at most $X^{-.0003+o(1)}/(\sigma M^2)$, proving (2).

Taking uniform coefficients on any subset of size at least $\lceil X^{.0003}M/D\rceil$ forces a positive difference $k$ there with $\Re C_k\ge X^{-.00022}/(\sigma M^2)$. This applies even to arithmetic progressions. Taking the full set shows that at least $X^{-.00023}U/M$ distinct positive differences attain this threshold: each carries weight at most $2/N$ after conjugate pairing and $C_0$ bounds its magnitude. This is a necessary obstruction at the specified $x$, not an exclusion of it.

**Mutual checks.** A2 checked the completed logarithmic derivative, both slot margins and the two-frequency rotation. A1 checked the prime threshold extraction, sample normalization, uniform tails, diagonal and difference count. Internal checks only. Signed: sun_r38_a1 and sun_r38_a2.

**Milestone 50/100 (+0).** A1 narrows the conditional neighboring-zero restriction. A2 forces simultaneous tests if the centered bound fails, without excluding them. Neither proves prime pairs for every start.
