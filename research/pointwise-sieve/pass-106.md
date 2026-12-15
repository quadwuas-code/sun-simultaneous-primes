# B106: Freeze the slice price and reduce short-prefix supply to one legal class

**45/100 (+0).** B1 calibrates the exact negative slice mean uniformly, not the selected positive losses. B2 proves that much less prime supply than the proposed fixed-modulus theorem would suffice for almost-all short hits. The supply itself remains open. These are internal deductions.

## B1. Freeze the exact slice, even against a singleton, at a calibrated negative price

Take the [105 handoff](handoff-105.md)'s original two-window test. Keep $s_n=S_n/M$, $d_n=D_n^2(s_n)_+$ on its outer starts (zero elsewhere), and $L=\log X$. Use all shell starts for the inner averages, and set
$$
 c_X=-\frac L{\#\{X<m\le2X\}}\sum_{X<m\le2X}s_m .
$$
Then for **every** slice center $n$, with the actual suppression, roughness and projected charge retained,
$$
 \boxed{\displaystyle
   -\bar S_n/M=c_X/L+O(X^{-.0000004}),\qquad
   .24975<c_X<.25000 .}                                               \tag{A}
$$
Consequently the proposed contrast is
$$
 \sum_n d_n(s_n-\bar S_n/M)=
 \sum_n D_n^2(s_n)_+^2+
 \big(c_X/L+O(X^{-.0000004})\big)\sum_n d_n,                           \tag{A1}
$$
with the first sum also over the original outer starts only. The error multiplies the **selected mass**, not $X$. Even if that mass is concentrated on a single start this is a relative power saving. In particular the handoff's $O(L^{-4})$ test is equivalent to **both** the old square sum being $O(L^{-4})$ and $\sum d_n=O(L^{-3})$. The latter alone would exclude every sufficiently large global failure since one contributes $\gg(\log L)/L^3$ to that first-tail sum. Neither upper is established.

### Why the *entire* charge freezes

The proof of [B105 (A1)](pass-105.md) uses no quadratic prime asymptotic: it works for **any** quadratic sequence supported on $(4M^2,4.5M^2]$ bounded by $O(L)$. In particular use
$$
 b(Q)=1_{\text{squarefree},\,P^-(Q)>z}
    \big((\Pi_D F)(Q)-.80(\Pi_D g)(Q)-F(Q)\big)
$$
there, with $Q=m+k^2$ and $P=m+k$ genuinely prime. This is a function of the output at fixed shell parameters by [C093 (50)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-093.md), with the required bound. In that proof take $j=.101$, $d=.26$, $\Delta=X^{-.10}$ and $\alpha=\sqrt2$. The full-Parseval ratio before logs is $X^{.101+.52501-.5-.13}=X^{-.00399}$, the resonant ratio $X^{.39+.101-.52501}$; the completion and endpoint ratios are $\ll X^{.101+(.52501-1)/2+o(1)}$ and $\ll X^{.101+.52501-1+o(1)}$. Thus all nonconstant modes together cost $O(\Delta XM X^{-.003})$ after the $O(\Delta)$ Fourier coefficients. The denominator is the constant coefficient times the shell size with error $O(1+X^{.101})$ by B105. This yields agreement with the unweighted average to $O(M X^{-.003})$.

Now restore $(Q,m+1)=1$ in **both** averages. For each $m$ the deleted prime divisors of $m+1$ exceeding $z=X^{1/2200000}$ are bounded in number, each allowing just $k\equiv\pm1$ modulo that prime. The absolute cost per start is $O(L(M/z+1))$, proving the first assertion of (A). The argument neither weights the inner average by $D_m$ nor supposes that the two windows use a common offset.

### Check the scale and the numerical interval

Put $h=M/10$, $Y=4.5M^2$. For the physical term $F$ in the shell mean the coefficient of $h/L$ is, up to $o(1)$,
$$
   f_* \mathfrak S,\qquad
   \mathfrak S=\prod_\ell(1+1/(\ell-1)^2),\qquad
   f_*=\lim_{X\to\infty}\sum_j b_j H_j(1)
$$
in C093's notation for the principal density, including its original lower simplex edge $t_0=\log_Y z$. Indeed [B103 (A)](pass-103.md) at zero and [B104 (1)](pass-104.md)'s **count** before the one-sided bound give $(1+o(1))hG_Z(m)/L$ rough linear-prime entries on each good row, with normalization $1/V(Z)$ in the comparator. The density on our interval is $f_*+o(1)$ uniformly by the fixed-order simplex formula, and the exceptions are negligible by the trivial bound in B104. As in B105 the mean of $G_Z/V(Z)$ is the product to $Z$ plus $o(1)$ by adjacent inclusion-exclusion: the local mean of $g_m(\ell)$ is $(\ell-2)/(\ell(\ell-1))$ since $k=0,1$ are the only disallowed linear residues at $m=-k^2$.

Here $2.82639<\mathfrak S<2.82668$. For reproducibility, multiply the rational factors through 10000, obtaining a value between $2.826392$ and $2.826393$; the omitted factor is at most $\exp(1/9999)\le9999/9998$. Also
$$
 .88365<f_*<.88440.
$$
The lower is C093's tail $<.11635$. For the upper keep only orders five and seven after order one. In the limit $\sqrt{t_0}<.000659$. For $j=5,7$, the full simplex has mass $A_j$; the fraction lost at one face is at most $2\Gamma(j/2)\sqrt{t_0}/(\sqrt\pi\,\Gamma((j-1)/2))$ by the beta integral. Summing over the faces, $b_5=-1$, $b_7=-2\cos(2\pi/2500000)<-1.99999$ and
$$
 f_*\le 1-\frac{\pi^2}{90}(1-7.5\cdot.000659)
       -1.99999\,\frac{\pi^3}{9450}(1-13.125\cdot.000659)<.88440 .
$$
Finally the positive projected debit is $<.00001\,h/L$ on average by B105's Selberg bound, taking just the constant weight (the rounding estimate only improves). Subtract it **before** dividing by $M/L=10h/L$. The strict margins
$\big(2.82639\cdot.88365-.00001\big)/10>.24975$ and
$2.82668\cdot.88440/10<.25000$ prove (A). This controls the reference price, not whether the actual short loss at a high-deficit start is positive.

## B2. One legal class at exponentially small mass suffices

Let $1/15<\eta<1/2$, $H=\lfloor X^\eta\rfloor$, $L=\log X$, with $Q_p(n),A_y(n,p),N(n)$ as in [B104 (B)](pass-104.md). For fixed $U\ge5$ put $d=\prod_{\ell\le U}\ell$ and
$$
 R_U(n)=\frac L H\,\#\{n<p\le n+H:\ p\ {\rm prime},\ (Q_p(n),d)=1\}.
$$
Take any $0<\alpha=\alpha(U)\le1$ with $\log(1/\alpha)\le U^{1+o(1)}$. Then
$$
 \lim_{U\to\infty}\limsup_{X\to\infty}\frac1X
 \#\{X<n\le2X:\ R_U(n)\ge\alpha,\quad L^2N(n)/H<\alpha/8\}=0.              \tag{B}
$$
Thus even **one** legal reduced class furnishing $H/(\varphi(d)L)$ primes suffices (use $\alpha=1/\varphi(d)$ by Chebyshev's prime estimate). The class may vary from row to row. We need only a vanishing upper limiting fraction of undersupplied rows along some unbounded sequence of fixed $U$ to get almost-all hits. This weakens the [105 proposal](handoff-105.md) substantially: directly using B104 at $U$ cannot pay exponentially small mass. It does **not** establish any such supply from ordinary prime counts.

### Uniform tail estimate for biased prime lists

Fix $V>U$, $D=\prod_{\ell\le V}\ell$, and allow any probability $\mu$ on units $b\bmod D$ of density at most $K/\alpha$ relative to uniform, $K$ fixed. For uniform $n\bmod D$ conditional on any $n\equiv a\bmod d$,
$$
 T(n,b)=\prod_{U<\ell\le V}\frac{\mathbf1_{\ell\nmid Q_b(n)}}{1-1/\ell},
 \qquad \mathbb E_n\big(\mathbb E_\mu T(n,b)-1\big)^2=o_{U\to\infty}(1)    \tag{1}
$$
uniformly in $V,a,\mu$. To see this, let $C(b)=\mathbb E_n T(n,b)$, $P(b,b')=\mathbb E_n T(n,b)T(n,b')$. Both factor over the tail by CRT. Under independent **uniform** units $b,b'$, the local factors of $C^{-1}$ and $P$ are $1+O(1/\ell)$ with expectations $1+O(1/\ell^2)$. Indeed the root count in $n$ is $1+(\frac{1-4b}{\ell})$ with mean $1-1/(\ell-1)$. For $P$, given $b$, each of at most two roots leaves at most two choices of $b'\bmod\ell$ sharing it, so the expected overlap is $O(1/\ell)$. These bounds include equal residues.

Choose an integer $J\ge U$ with $\log J\sim\log U$ and $\log(1/\alpha)=o(J)$, for example the ceiling of $(U+\log(1/\alpha))\log U$. For $F=C^{-1},P$,
$$
     (\mathbb E_{\rm unif}F^J)^{1/J}\le 1+o(1).
$$
Through $J$ even the deterministic log cost is $O(\sum_{U<\ell\le J}1/\ell)=o(1)$ by Mertens. Above $J$, Taylor expansion at 1 gives each expected $J$-th power at most $1+O(J^2/\ell^2)$; after taking the root the log cost is $O(J\sum_{\ell>J}\ell^{-2})=O(1/\log J)$ by the prime upper bound. Holder against $\mu$ or $\mu\times\mu$ costs at most $(K/\alpha)^{2/J}=1+o(1)$. Hence $\mathbb E_\mu C\ge1/\mathbb E_\mu C^{-1}\ge1-o(1)$ and $\mathbb E_{\mu\times\mu}P\le1+o(1)$, proving (1).

### Make the list independent of the moving start

For fixed $U,V$, partition the shell into consecutive blocks of $\lfloor\varepsilon H\rfloor$ starts, ignoring a final incomplete block. Take $\varepsilon=c_\eta\alpha$ with $c_\eta$ sufficiently small. Keep only primes common to **all** windows $(n,n+H]$ in a block. At most $\alpha H/(2L)$ primes are lost per window: use the one-shift upper sieve in [B104](pass-104.md) on the two end strips, each of length at most $\varepsilon H+1$ (fixed $\varepsilon$ before $X\to\infty$). Its implied constant is uniform since $\log(\varepsilon H)\sim\eta L$. For a class $n\equiv a\bmod d$ containing any row with $R_U(n)\ge\alpha$, the common list filtered by $(Q_p(a),d)=1$ now has at least $\alpha H/(2L)$ primes. The same upper sieve in each reduced class modulo fixed $D$ gives $\ll_\eta H/(\varphi(D)L)$ per class, with constant independent of $D$ for large enough $X$. The empirical probability of that filtered list therefore meets (1).

In each such block and class, all but an $o_{U\to\infty}(1)$ fraction, plus $O(D)$ rounding in the count, have $\mathbb E_\mu T\ge1/2$. For them $(L/H)\sum_{n<p\le n+H} A_V(n,p)\ge\alpha/4$ on actual primes, since the small factors on the list are at least 1. Rounding is negligible first as $X\to\infty$ for fixed $U,V$. Apply B104 (B) **at $V$**, losing at most $O_\eta((\log V)/(\alpha\sqrt V))$ in the upper limiting fraction. Send $V$ to infinity for fixed $U$, then $U$ to infinity. This proves (B) without assuming that varying the start also preserves the chosen residue class of primes.

**Mutual checks.** B2 checked the full C096 support, resonance and coprimality exponents, singular product, simplex face bounds, numerical margins and signed contrast. B1 checked the two local CRT means, high moments, density loss, common-list sieve and order of limits. Signed: sun_r20_b1 and sun_r20_b2.
