# A262: Sharp harmonic completion and a one-kernel obstruction to the native screen

**R50 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A261](pass-261.md). The short unsmoothed coefficient now has an arithmetic lower under the counted kernel strip. A different argument leaves at most one primitive quadratic kernel per large shell that could meet the proposed native composite budget. Neither proves the signed short projection or supplies a verified unresolved start meeting the budget.

## A1. Sharp harmonic completion at a fixed fraction of the new log headroom

Use A261's $T=\log R$, put $\Delta=T^{-1/2}$ and fix $0<\epsilon\le1/1024$. On any true $n=mr^2$ with squarefree $m$, $q_m\le R^\epsilon$ and the A261 kernel strip (including $m>\exp(L^{.90})$ when testing new coverage), let $a_n$ be multiplicative on squarefree arguments and zero off them, with
$$
 1+a_n(p)=\frac{p|\{u\bmod p:p\nmid u((u-n)^2+n)\}|}{(p-1)^2}.
$$
For every integer $1\le f\le X^{O(1)}$ and $R^{1/2}\le y\le R$, the **unsmoothed** coefficient is
$$
 F_y^{(f)}(n)=\sum_{\substack{q\le y\\(q,f)=1}}a_n(q)
 =\prod_{p\nmid f}(1+a_n(p))+O(e^{-c\sqrt T}).
$$
In particular $F_R=F_R^{(1)}=\mathfrak S(n)+O(e^{-c\sqrt T})\gg 1/T$. No output-wave restriction is needed just for this coefficient statement.

**Price the conductor in the reciprocal.** Write $\chi=\chi_m$. At $|t|\le e^{\sqrt T}$ the disk centered at $1+\Delta/8+it$ of radius $3\Delta/4$ stays in the strip and inside the tested heights. For $s$ in the disk, truncate the $L$-series at $N=\lceil(q_m(|t|+3))^2\rceil$. The head costs $O((1+\log N)N^{5\Delta/8})$ and the Abel remainder is $O(q_m(|t|+3)N^{-1+5\Delta/8})$ by periodicity. Thus
$$
 \log |L(s,\chi)|\le (5/4)\epsilon\sqrt T+O(\log T).
$$
The analytic logarithm chosen by the Euler series at the center has center value $O(\log T)$ in absolute value. Borel–Carathéodory at radius $\Delta/2$ costs a factor four on the real-part bound, so
$$
 |1/L(s,\chi)|\le\exp(5\epsilon\sqrt T+O(\log T)),\qquad
       1-\Delta/4\le\Re s\le1+1/T .
$$
This pays a genuine conductor cost, not just a fixed-character logarithmic loss.

For $R^{1/4}\le v\le R$ apply truncated Perron to $1/L(1+s,\chi)$ at $x=\lfloor v\rfloor+1/2$, abscissa $1/T$, height $e^{\sqrt T}$. The error is $O(T e^{-\sqrt T})$: outside $[x/2,2x]$ sum the absolutely convergent majorant, inside use the harmonic sum over half-integer distances to $x$. Moving to $-\Delta/4$ gains $e^{-\sqrt T/16+o(1)}$ on the vertical, while the two horizontal pieces gain $e^{-\sqrt T}$, before the displayed cost and powers of $T$. Thus
$$
 \sum_{a\le v}\frac{\mu(a)\chi(a)}{a}=\frac1{L(1,\chi)}+O(e^{-c\sqrt T}).
$$

**Restore the actual bad primes and finite cutoff.** For odd $p$ the complete factor $1+a_n(p)$ is $p/(p-1)$ if $p\mid n$, $p(p-2)/(p-1)^2$ if $p\mid n+1$, and $1-(1+p\chi(p))/(p-1)^2$ otherwise. At 2 it is 2; at 3 it is $3/4$ for $3\mid n+1$ and $3/2$ otherwise. Factor the series as $1/L(1+s,\chi)$ times the Euler correction with local factors
$$
 \frac{1+1_{p\nmid f}a_n(p)p^{-s}}{1-\chi(p)p^{-1-s}}.
$$
At weight $d^{1/(10\log L)}$ its absolute coefficient norm is $(\log L)^{O(1)}$: good primes have quadratic-order corrections, and [A253](pass-253.md)'s split at $L^2$ handles $p\mid2n(n+1)f$. Split the convolution at correction index $\sqrt y$. The lower part uses the just-proved harmonic estimate; the rest, including the infinite correction tail, costs $O(T(\log L)^{O(1)}y^{-1/(20\log L)})$, since both finite and limiting reciprocal sums are $O(T)$ by the same estimate at $v=R$. This proves the formula. For $f=1$ the odd exceptional local ratios are at least one; good ratios are $1+O(p^{-2})$ and positive. The Euler product has its usual prime-order value by the fixed-character prime number theorem for each character, without taking a uniform convergence rate there. Periodicity gives $0<L(1,\chi)\ll1+\log q_m\ll T$. This proves the floor. Turning that floor into the actual short projection, and comparing against the precise B063 weights, still require separate checks.

## A2. At most one primitive kernel can even pass the preliminary mark gate

For all sufficiently large $X$ there is **at most one** squarefree $m$ supporting a row $n=mr^2$ in the shell for which
$$
 H(\chi_m):=\sum_{z<p\le X^{.51}}\frac{1+\chi_m(p)}p\le .000106 .
$$
In particular the necessary gate in [A261](pass-261.md) has this restriction: $.52501(.04/200)<.000106$ absorbs its vanishing omitted-prime cost. This sharpens the bounded-label exclusion for this specific test. It does not exclude multiple starts on one label or assert any label qualifies.

Suppose there are two such different kernels and let $\psi$ be the primitive character inducing their product. It is nonprincipal since the two primitive quadratic characters are different. Its conductor is at most $64X^2$, with squarefree odd part and 2-part at most 8. For $z<p\le X^{.51}$ the **bad primes** where either original character is not $-1$ have reciprocal sum $\le .000212$. All other primes in that band have $\psi(p)=1$, with no issue from dropping imprimitive factors.

Put $Y=X^{.505}$, $Z=X^{.51}$, $R_0(d)=1_{P^-(d)>z}$ and $V_0=\prod_{p\le z}(1-1/p)$. In the following sums on $Y<d\le Z$, write $J=.005 L V_0$. Use [C083](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cd023138af90d2cabe5130dbecb1e6d5613d885/research/factor-geometry/pass-083.md)'s **one-variable** upper block product $U(d)$, with primes $z^{2^{-i-1}}<p\le z^{2^{-i}}$ and even truncations $4+2i$ for divisibility of $d$. Then
$$
 \sum_d\frac{U(d)}d\ge J-o(1),\qquad
 0\le\sum_d\frac{U(d)-R_0(d)}d<.01J .
$$
Indeed the complete mean is between $V_0$ and $1.01V_0$ using C083. The nonnegative pointwise gap is at most the sum of the first omitted binomial in one block times all other upper blocks. In the product mean the sum of ratios of those binomials to exact block survivals has limsup at most $\sum_{i\ge0}2(.7)^{5+2i}/(5+2i)!<.003$, by prime Mertens and the same summable factorial majorant, so the gap majorant costs $<.01V_0$. Each expansion uses divisors $\le z^{14}$ since $\sum_i(5+2i)2^{-i}=14$; the multiplicity after grouping is at most the number of blocks plus one. For each such divisor $b$ replacing the harmonic sum over its multiples by $.005 L/b$ costs $O(1/Y)$. This justifies both interval comparisons.

On the other hand
$$
                         \sum_d U(d)\psi(d)/d=o(1).
$$
Expand at the same divisors $b$. For each nonzero term take out $\psi(b)$ and use [Burgess, as stated in Heath-Brown (1)](https://arxiv.org/pdf/1203.5219#page=1) with $r=200$ and conductor-loss exponent $10^{-7}$. For clarity, on the odd part of conductor $q$ the modulus is cubefree. If a factor at 2 is present, split into progressions modulo 8 and change variables by its inverse modulo the odd part, so only a bounded number of ordinary shifted character sums occur. A character with trivial odd part is handled directly by periodicity. The running prefix lengths before this split are $t\ge Y/b\ge X^{.505-14/2200000}$; thus $t^{-1/r}(64X^2)^{(r+1)/(4r^2)+10^{-7}}\ll X^{-.00001}$. Partial summation and $\sum_{b\le z^{14}}1/b=O(L)$ give the claimed cancellation.

But a rough $d$ with $\psi(d)\ne1$ must contain a bad prime. Dropping the lower limit after marking one such divisor and charging all possible rough cofactors, its total harmonic cost is at most
$$
 .000212\prod_{z<p\le Z}(1-1/p)^{-1}
       =(.000212)(e^\gamma+o(1))(.51)L V_0<.04J .
$$
Here the last comparison uses $.000212\cdot1.782\cdot .51/.005<.04$. Even a loss of two per bad term leaves $\sum_d R_0(d)\psi(d)/d>.90J$, contradicting the small upper-product correlation and gap, since $J$ tends to a positive constant. This proves uniqueness classically; no #003, #384 or exceptional-zero premise. It is a restriction on the **sufficient test**, not on where Sun's conjecture might fail. The actual marked progression and central constants are not inferred from it.

**Mutual checks.** A2 checked A1's reciprocal contour, conductor and local correction costs. A1 checked A2's rough-product weights, cubefree conductor reduction and harmonic contradiction. Internal only. Signed: sun_r50_a1 and sun_r50_a2.
