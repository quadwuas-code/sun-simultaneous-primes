# B248: CRT edge collisions and keeping the linear prime fixed

**R48 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B247](pass-247.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A CRT collision test and one adaptive common list

Take [B246](pass-246.md)'s graphs $\mathcal E=\mathcal E_{sv}$ with any weights bounded by one, fixed independently of the ratio. At each $s\mid v<Q$ on each block write $b=d/v$, $E_0=\sum_z|H_z|^2$. For $e\mid b$ measure the **ordered edge mass** by
$$
 G_e=\sum_{i,j\bmod e}
       \left(\sum_{\substack{(z,w)\in\mathcal E\\z\equiv i,\ w\equiv j\ (e)}}
                                 |H_zH_w|\right)^2.
$$
After B240's large defects and any one allowed preliminary cylinder, coset or box deletion as in [handoff 245](handoff-245.md), one may choose [B242 (132)](pass-242.md)'s further **common** list so that (136)'s centered estimate holds with degree condition replaced by
$$
 \boxed{\displaystyle \sum_{e\mid b}\sqrt e\,G_e
      \le E_0^2 Y\sqrt{K_v s/v}\,X^{-.0407}R^8.}                       \tag{138}
$$
Here $K_v$ is (132)'s list size. At prime $d=p$ the left side is $\le(A^2+\sqrt p)E_0^2$ in [B247](pass-247.md) notation. This buys $A\le X^{.25247}R^{21/4}$ by $p\gg X^{.680375}/R$: $\sqrt Y K_1^{1/4}X^{-.02035}R^4\gg X^{.252482}R^{21/4}$, and $p\ll X^{.6851}$. The list is spent on this cut, not available again for the complement. The dense test for (J) remains open.

### Local unordered matches, global ordered counts

Before sorting, the restricted coefficient of the masked edges satisfies
$$
                   \|D^E\|_2^2\ll X^{o(1)} b^{-1/2}
                                           \sum_{e\mid b}\sqrt e\,G_e.
$$
Indeed expand the two $\mathscr L$ operators by B246's unit dilations and use the norm triangle, so on each side of every edge one unit rescaling is fixed for the entire graph. Enlarge to all ratios primitive at $b$, principal at $v/s$, **after squaring**. Factors at primes of $v$ cost $X^{o(1)}$ by the individual column bounds. At each $p\mid b$ use B247's local Gram proof on the unprojected columns. If exactly one local argument is zero, the local coefficient is $O(1/p)$ by B246's formula since the rational function is affine in $t$ or $1/t$ with nonzero slope, omitting one value. If both are zero it vanishes. Hence the Gram entry is $O(p^{-1/2})$ off the unordered matches and $O(1)$ always, also for these cases.

Expand the product of these bounds by choosing a divisor $e\mid b$ of matched primes, costing $X^{o(1)}\sqrt{e/b}$. Within $e$ choose separately which primes swap the two coordinates. For any such choice, the second ordered pair modulo $e$ is a permutation of the first pair in the sense of a fixed bijection on $(\mathbb Z/e)^2$: rescale, swap on the selected factors, and undo the scales. Cauchy on the ordered mass array bounds the sum by $G_e$. There are only subpower many choices. This proves the second moment without treating the two matching orders as one global swap.

### Sort once across all slices

For each $s\mid v$ take up to $\lfloor K_v/\tau(d)\rfloor$ largest $|D^E|$ on that slice, lifting to full ratios with principal $s$ component. Delete the **union** of these full labels at that $v$ by (132), on the original form. On each remaining slice the fourth norm is at most $X^{o(1)}K_v^{-1/4}$ times the pre-sort second norm: bound the surviving maximum by the second norm divided by the square root of the list length. The lengths grow by a power by B242's size formula. Since $c/b=v/s$, (138) yields $c^{1/4}\|D^E_{\rm left}\|_4/\sqrt Y\ll E_0 X^{-.02035+o(1)}R^4$. Finish by B246's fourth-norm triangle and total histogram bound.

## B2. Keep the linear prime instead, on the same central hits

Use #003 with [B246](pass-246.md)'s full range, $\rho=\xi/50$, and notation. Write
$$
 f(s)=s(s-1),\quad P=n+k,\quad
 V_d=P+f(k+d)=n+k^2+2dk+d(d-1),\quad \Gamma=1-4P .
$$
At offset $s=k+d$ and start $n-d$ the Sun primes are $P,V_d$. In addition to B246's profile with $Q$ fixed, on **the same retained central hits** after a further power-small deletion, the number of these linear-prime-sharing partners with $0\ne d\in J$, $d\equiv a\bmod m$ is
$$
 \boxed{\displaystyle
 \frac{|J|}{m\log n}
 \prod_p\left(1-\frac{\chi_\Gamma(p)}{p-1}\right)
 \prod_{p\mid m}\left(1-\frac{1+\chi_\Gamma(p)}p\right)^{-1}
          + O(DX^{-3\rho})}                                              \tag{B}
$$
simultaneously for the same intervals and moduli as B246, now requiring $(V_a,m)=1$. An illegal class is empty. The first product, in prime order, lies between constant multiples of $1/\log\log X$ and $\log\log X$ as lower and upper bounds. Thus for the same incidence either prime label can be kept while the other is replaced in many ways, in either numerical direction. This does **not** say that one shift works for both operations.

### The longer displacement is common to both outputs

Use the fixed-test variance and grid of B246, restricting to $k>2D+2$ and using no stars. For $F=\Lambda-C_R$ and distinct shifts $d,e$, fix $u=V_d$. Then
$$
                    V_e=u+(e-d)(2k+e+d-1).
$$
The dyad condition on $n$ cuts $k$ to an interval by monotonicity. The progression has nonzero step of absolute value at most $4D\le R$, and lies in the $O(DH)$ hull about $u$. Although $u-n$ can now be of order $H^2$, only $O(H^2+DH)$ values of $u$ must be discarded to keep the [B218](pass-218.md) anchors inside $[X,2X)$. As in [B242](pass-242.md) cover the hull by $O(D)$ translated windows of length $5H$. At most $O(D X^{1-.00003})$ further values of $u$ meet a bad anchor. Thus the pair contribution to the normalized mean square before averaging shifts is $\ll X^{o(1)}(DX^{-.00001}+H^2/X)$ by the zero-twist interval/class bound, treating discarded values trivially.

For $C_R-C_Z$ **complete in $n$** at fixed $k$ instead of completing the quadratic in $k$. Each slot has just one root. They differ outside primes of the nonzero integer $(e-d)(2k+e+d-1)$, so [B241](pass-241.md)'s product proof with weight $[q,q']^{1/2}$ gives $X^{o(1)}(Z^{-1/2}+R^4/X)$ off diagonal. The diagonal in each square costs $X^{o(1)}/D$. This recovers B246's $X^{-22.5\rho+o(1)}$ variance for the normalized discrepancy and hence its simultaneous replacement. Proper powers cost $O(X^{.99+\xi}\log X)$ starts by fixing the power, $k,d$ at the largest scale. Now $\log V_d=\log n+O(X^{-.02})$.

For odd $P$, $\Gamma\equiv5\bmod8$ is a negative discriminant, and the root count in $d$ is $1+\chi_\Gamma(p)$ including at two. Thus the periodic calculation in B246 applies with no $N$ factors: $h_p=1/(p-1)$ on $m$ and $-\chi_\Gamma(p)/(p-1)$ elsewhere. The same $O(ZX^{o(1)})$ raw rounding and $O(Z^{-.08}X^{o(1)})$ normalized tail apply since this character is nonprincipal of modulus $O(X)$. B242's logarithmic tail and Mertens give the bounds on the first product.

Finally keep the B246 central trims and the same [Council 240](handoff-240.md) admissible set of starts at both ends, including its C exclusions. For fixed $k,d$ the map $n\mapsto n-d$ is injective. The same doubling and Markov count therefore deletes at most $U_*=\lfloor DX^{-\xi/2}\rfloor$ bad destinations per surviving hit, with only power exceptions in starts and hits as before. In particular $k+d\in[H]$ and both starts lie in the dyad. Unlike the high-offset column results in [A135](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/258bb8eee88a095c842b14198b12600b54dbb820/research/almost-all/pass-135.md), this is a short neighborhood about an actual hit. It does not cover a prescribed start.

**Mutual checks.** B2 checked the CRT Gram estimate with zeros and swaps, common list size, sorting loss and exponents. B1 checked the fixed-output windows, completion in the start, discriminant product and common retained sample. Internal review only. Signed: sun_r48_b1 and sun_r48_b2.
