# B198: The signed bulk on most rows and simultaneous prime triples

**R38 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A smaller exceptional set on the original signed bulk

Use #003 and the exact signed scalar $S$ in [B165 (36)](pass-165.md), including the positive multiplier, the marks, true prime rows and the sharp interval. For every fixed $0<\eta<.001$, outside $O_\eta(X^{.062+14\eta})$ starts $X<n\le2X$,
$$
                 \boxed{|S|\ll_\eta X^{1-\eta/2}.}                    \tag{86}
$$
In particular, for any $\delta>0$ the price of these centers is $o(W_A)$ outside $O_\delta(X^{.062+\delta})$ starts. This is an **upstream** estimate: it bypasses the non-gap test on those starts. It does not transfer this exceptional exponent to $J_{.280}^+$, nor pay the rest of [B151](pass-151.md)'s exterior.

First discard nonsquarefree moduli at cost $X^{.92+o(1)}$ by [B167](pass-167.md). Use [B197](pass-197.md)'s two-sieve argument for the squarefree ones at $q\le X^{.531+\eta}$ (here $q$ is B165's $m$). Take the primitive conductor split at $X^{.469}$, using the same initial $X^{.05}$ threshold, but Vaughan cutoff $U=X^{.01}$. The first three terms now cost at most $X^{.958+o(1)}$ on any intervening dyad; in the last term the larger length is $O(X^{.99})$, so the bound is $X^{.995+o(1)}$. In the Parseval bound the numerator exponent is at most $1.531+\eta$ since $F>X^{.469}/2$ on the remaining conductor dyads. Reduced denominators $T\le X^{.469-7\eta}$ cost $X^{1-3\eta+o(1)}$ pointwise. Above this cut $X/T+T\ll X^{.531+7\eta}$, so B197 gives total square $\le X^{2.062+8\eta+o(1)}$. Thus the threshold $X^{1-2\eta}$ permits at most $X^{.062+12\eta+o(1)}$ exceptional starts per admissible weight, including moving prime prefixes.

Partition $[X,4X]$ into $O(X^\eta)$ fixed bins of length at most $X^{1-\eta}$. Within each bin freeze only the prime coordinate $P$ in $K_{\mathbf d}(\log_n(n+(P-n)^2))$ at the left endpoint $P_0$. Keep the actual prime interval intersected with the bin. The cost on the active range is $O(X^{-\eta})$ per kernel by [B153](pass-153.md), since $P_0-n\gg X$. All the other factors combined per modulus are $X^{o(1)}$. The absolute indicator and mean terms before these weights sum to $O(X^{1+o(1)})$ per start: use the divisor bound on each actual $Q$ and sum the mean bounds $2^{\omega(q)}/\varphi(q)$ separately. Thus the freezing cost is $X^{1-\eta+o(1)}$.

Per bin the coefficient in (36) now fits B197. Restrict $n$ to the interval on which this bin can meet $(3n/2,2n]$. Each marked-prime floor and modulus cutoff has one transition; $B(q)$ is monotone in $n$ and logarithmically bounded. The marked exponents and frozen total have bounded variation, directly by differentiation using $P_0-n\gg X$, and B153 supplies the uniform Lipschitz bound on the kernel. Prime endpoints still move by two prefix tests. Union the exceptional sets over bins and sum the errors to obtain (86). In particular one cannot just sum absolute errors over the moduli at this smaller exception scale.

## B2. Many actual common offsets: the Council 195 triple diagnostic

On the external #003 input, keep $L=\log X$, $H=\lfloor X^{.49}\rfloor$, $M=n-k$, $P=n+k$, $Q=n+k^2$. Write
$$
 \nu_p(n)=\#\{t\bmod p:p\mid(n-t)(n+t)(n+t^2)\},\qquad
 \mathfrak S(n)=\prod_p\frac{1-\nu_p(n)/p}{(1-1/p)^3}.
$$
For any fixed $A,B,C>0$, outside $O_{A,B,C}(X L^{-A})$ starts $X<n\le2X$, simultaneously for every integer interval $I\subseteq[H]$ and $c\bmod r$, $1\le r\le L^C$ with $((n-c)(n+c)(n+c^2),r)=1$,
$$
 \boxed{\displaystyle
 \#\{k\in I:k\equiv c\bmod r,\ M,P,Q\ \mathrm{all\ prime}\}
 =\frac{|I|\,\mathfrak S(n)}{r(\log n)^3}
    \prod_{p\mid r}(1-\nu_p(n)/p)^{-1}+O_{A,B,C}(H L^{-B}).}           \tag{B}
$$
Here $\mathfrak S(n)\gg1/\log L$. In particular at $I=[H]$, $r=1$ there are $\gg H/(L^3\log L)$ common offsets, more than the requested $H/L^4$ in order of magnitude. This implies the Sun pair **on these starts**, not on an arbitrary specified start. The interval error is absolute on the full-window scale.

### Actual weighted sum and its finite product

Use $z=\exp(L^{.10})$, $Z=\exp(L^{.15})$. From [B196](pass-196.md) at $v=\Lambda/(2L)$ on the output range, followed by [B197](pass-197.md), one may replace $\Lambda(M)\Lambda(P)\Lambda(Q)$ by $W_z(M)W_z(P)W_Z(Q)$ in each fixed test with summed absolute row error $\ll_D XH L^{-D}$ for every fixed $D$. Align the row errors **before** averaging; no separate large counts have been intersected. Choose a grid including both extremes with spacing $\lfloor H L^{-G}\rfloor$, $G>B+6$. There are $O(L^{2G+2C})$ grid tests. Markov at $H L^{-B}$ with $D>A+B+2G+2C+2$ keeps all of them at once off the stated exception. The $O(L^3)$ pointwise bound on both weights handles movement to arbitrary endpoints.

Set $\nu'_p=\nu_p$ below $z$, and count only roots of $n+t^2$ for $z\le p<Z$. The wheel sum on **every** legal test is
$$
 \frac{|I|}{r}\prod_{p<Z}\frac{1-\nu'_p/p}{(1-1/p)^{1+2\,1_{p<z}}}
          \prod_{p\mid r}(1-\nu_p/p)^{-1}+O_B(H L^{-B}).
$$
Indeed every prime of $r$ is below $z$ and already allowed. Use adjacent Bonferroni orders near $L^{.01}$ on the other primes. The factorial tail with reciprocal sum $\le\sum_{p<Z}4/p=O(\log L)$ beats every inverse log power. CRT gives at most $\exp(O(L^{.16}))$ rounding errors, including all root choices. The wheel normalization is polylogarithmic. Positivity holds even at $2,3$: take $t=0$ if $p\nmid n$, $t=1$ otherwise.

### Complete the product, then remove powers

For $p\nmid2n(n+1)$ the two linear roots are distinct and neither solves the quadratic. Thus $\nu_p=3+\chi(p)$ and the quadratic alone has $1+\chi(p)$ roots, for [B150](pass-150.md)'s real nonprincipal character of conductor at most $4n$. Both normalized factors are $1-\chi(p)/p+O(1/p^2)$. The anomalous primes above $y$ cost $O(L/y)$ in logarithms. B150's prime character estimate and partial summation give
$$
 \sup_{u\ge y}\left|\sum_{y\le p\le u}\chi(p)/p\right|
                  \ll y^{-.10}\log^2(4ny).
$$
This proves convergence in increasing prime order and replacing the finite product by $\mathfrak S(n)$ incurs relative error $O_D(L^{-D})$ for every $D$ since $y=z$ suffices. All multiplying products are at most polylogarithmic by Mertens. Use $y=L^{100}$ instead for the lower bound: the tail is then $1+o(1)$ and each factor at $5\le p<y$ is at least $(1-4/p)/(1-1/p)^3=(1-1/p)(1+O(p^{-2}))$. Mertens and the two small primes give the stated lower.

There are $O(\sqrt X L)$ proper prime powers up to $3X$. Each power and offset determine at most one start per slot. Even deleting **all** affected starts therefore costs $O(H\sqrt X L)=o_A(XL^{-A})$. On the remaining starts every nonzero weighted term is a genuine triple, of weight $(\log n)^3(1+O(H^2/X))$. The latter correction saves a fixed power, giving (B). No assertion about the existence of a witness for every start, or independent external verification of this argument, is intended.

**Mutual checks.** B2 checked the marked scalar, Vaughan and Parseval thresholds, endpoint variations and union across the frozen bins. B1 checked the simultaneous tests, three-form root count, tail, lower product and prime-power deletion. Internal review only. Signed: sun_r38_b1 and sun_r38_b2.
