# B110: Localize the signed price and find actual pairs at offsets through X^.07 on almost all starts

**45/100 (+0).** B1 places a genuine negative comparison in every indicated interval, not at its center. B2 obtains the fixed-progression supply of Council 105 and an almost-all Sun lower at exponent .07. This uses the short-to-long estimates of [B107](pass-107.md), [B108](pass-108.md) and [B109](pass-109.md), then [B104](pass-104.md) for the quadratic comparison. These are internally checked deductions, not a pointwise solution or external validation.

## B1. Put the actual negative comparison near **each** prescribed start

Write $M=\lceil X^{.52501}\rceil$, $h=M/10$, $L=\log X$ and keep the exact $S_m$ of [C096](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-096.md). In **every** interval $I\subset(X,2X]$ of length $H$ take either

* $H\ge M L^{2+\epsilon}$, $w_m=1$, $\Delta=1$; or
* $H=X^\sigma$, $.52501<\sigma<1$, $0<\gamma<(\sigma-.52501)/2$, $\Delta=X^{-\gamma}$ and $w_m$ the [B109](pass-109.md) smooth slice at **any** phase for the given Diophantine $\alpha$.

Then, for fixed parameters,
$$
 \boxed{\displaystyle
      -\frac{\sum_{m\in I}w_m S_m}{M\sum_{m\in I}w_m}\asymp\frac1L.}       \tag{A}
$$
Moreover $\gg H\Delta$ distinct starts there with $w_m>0$ have both $S_m<0$ and $\gg M/L^2$ genuine pairs each. The first bound shortens [C094 (52)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-094.md)'s $M L^{100}$ intervals, retaining the real projected price here.

For instance choose $I=I_n$ of length $X^{.72502}$ containing $n$, clipping the location to stay within the shell, and $\alpha=\sqrt2,\ \gamma=.10,\ \beta=\alpha n$. One can replace the [105 handoff](handoff-105.md)'s all-shell slice by this **local** one: its mixed contrast is between fixed positive multiples of the original, even after arbitrary nonnegative outer reweighting. Indeed on $S_n>0$ each price is $S_n/M$ plus a term comparable to $1/L$ by (A) and [B106](pass-106.md). Keep the same selected $D_n$, starts and two windows. This preserves the cost of a singleton; it does **not** bound the resulting contrast.

### Shorten the untwisted transfer

First take unit weights. Put $I'$ equal to $I$ without its initial $2.1M$ segment. On every prime $p\in I'$ all $m=p-k$ are in $I$. The remaining incidences use primes in boundary intervals of length $O(M)$, numbering $O(M/L)$ by the one-shift upper sieve, so their total absolute cost is $O(M^2)=o(HM/L)$. Keep $F,g,D,z$ of [B106](pass-106.md). We need the following strengthening of C094's transfer with $a_p=1_{p\ {\rm prime}}1_{p\in I'}$:
$$
 \sum_{p\in I',\,p\ {\rm prime}}\sum_k F(p+k(k-1))
   \ \ge\ .88 h\sum_{p\in I',\,p\ {\rm prime}} C(p) - o(HM/L),          \tag{1}
$$
with $C(p)$ of [B108](pass-108.md) at $R_0=L^{100}$. The cutoff $2M<k\le2.1M$ remains sharp in (1).

Temporarily insert a smooth cutoff $v(k)$ equal to one except within $M L^{-4}$ of the two ends, supported inside this window, between zero and one, with $\|\Delta_1 v\|_1\ll1$, $\|\Delta_1^2v\|_1\ll L^4/M$ for the first difference $\Delta_1$. This costs $O(HM L^{-4})$ by the prime upper and $|F|\ll L$. In C094's notation $\|A\|_2\ll\sqrt{H/L}$, $\|B\|_2\ll M\sqrt L$: the latter uses $|F|\ll L$ and $O(M^2/L)$ rough outputs by the ordinary Selberg upper at radius $X^{.1}$ (one forbidden residue per prime through $z$, expected log-product $\le(\frac1{2200000}+o(1))L$).

For the completion at $a/q+\theta$ as in C094, the noncentral modes now cost $O(\sqrt q\log L)$ instead of $O(\sqrt q L)$. Indeed for mode $0<|j|\le q/2$ put $r=|j|/q$, $D_k=e(j/q+2k\theta)-1$. Since $|\theta|\le1/(100 M q)$, $|D_k|\gg r$ and the first and second differences of $1/D_k$ are $\ll|\theta|/r^2$, $\ll|\theta|^2/r^3$. Telescoping the exponential once or twice, dividing by $D_k$ before each difference, bounds the sum before its Gauss coefficient by
$$
 \ll \min\left(\frac1r,\frac{L^4}{Mr^2}
                 +\frac{|\theta|}{r^3}+\frac{M|\theta|^2}{r^4}\right)
 \ll \min\left(\frac1r,\frac{L^4}{Mr^2}\right).
$$
Sum the first through $|j|\le L^5$ and the second afterwards, using $q\le100M$. Thus the integrated completion cost divided by $HM$ is $O(\log L\sqrt{M/H})=o(1/L)$.

For the central mode $|K_v(\theta)|\ll M/(1+M^2|\theta|)$ by partial summation. Keep $q\le R_0,\ |\theta|\le R_0/M^2$. On the other assigned arcs in each dyadic group $q\asymp Q$, $1+M^2|\theta|\asymp T$, C094's large sieve with the improved norms bounds the relative error by
$$
 \ll (QT)^{-1/2}+\sqrt{Q/(HT)}.
$$
Geometric summation costs $O(R_0^{-1/2}+\sqrt{M/H})=o(1/L)$. On the kept arcs C094's principal-density calculation applies with unchanged Siegel-Walfisz accuracy; the additional $v$ simply remains inside the $k$ sum after inversion. Its replacement of the truncated series by $C(p)$ costs $O(HM L^{-40})$. Use $f>.8835$ and $\sum_k v(k)=h(1+o(1))$ to obtain (1).

By C094's reciprocal bound and prime supply, $\sum_{p\in I',\,p\ {\rm prime}} C(p)\gg H/L$: its Selberg argument only needs $H\ge M$ and the cited Alweiss-Luo lower applies to a subinterval of comparable length. By B108's fixed-$p$ quadratic Selberg estimate, the total projected debit is at most $.00001h\sum C(p)+o(HM/L)$. Indeed its log-tail mean square is still $O(1/R_0+z^2/H)$ here, so the discarded primes cost $o(HM/L)$ even at trivial individual price $O(ML)$. Restoring $(p+k(k-1),p-k+1)=1$ removes only composite terms of positive loss. This proves the needed negative upper with the original filters.

### Angular localization and actual witnesses

For the second case use [B107 (A)](pass-107.md) on the translated interval with $H$ replacing the linear length $X$. Explicitly choose $\gamma<j<(\sigma-.52501)/2$. Replacing start by linear endpoints costs $O(X^j M^2 L)$; completion and ordinary multiplicity have squared relative costs $\ll X^{o(1)}X^{2j}M/H$ and $\ll X^{\epsilon'+o(1)}X^{2j}M/H$, with $\epsilon'>0$ sufficiently small. The rare collinear groups cost $\ll X^{o(1)}(X^{-\epsilon'}+MX^j/H)$ in square; the counting and spacing estimates are unchanged. Thus the mean of the actual loss divided by $M$ agrees with the unit-weight mean on $I$ to a power saving, restoring the coprimality pointwise as in B106. The denominator is $\sim b_0\Delta H$ by the same geometric bound.

Lastly for the genuine pair count $N_m$ the [B105](pass-105.md) second moment gives $\sum_{m\in I}w_m N_m^2\ll\Delta H M^2/L^4$ in both cases: the per-offset-pair rounding $O(X^{.4+j+o(1)})$ in the angular case fits since $.4+j<\sigma-\gamma$; in the unit case $O(X^{.4+o(1)})$ suffices. By $-S_m\le2L N_m$, Cauchy gives the other inequality in (A). As in B105, remove rows below a small fixed multiple of $M/L^2$ and use Cauchy again on the negative rows to obtain the claimed count. No comparison transfers this abundance to the particular center.

## B2. A fixed-class lower bound at .07 and actual same-offset prime pairs

With $L=\log X$, $H=\lfloor X^{.07}\rfloor$, our deduction is:

* For **each fixed** integer $q\ge2$ and every fixed $A>0$, except at $O_{q,A}(XL^{-A})$ integer starts $X<n\le2X$, **every** reduced class $r\bmod q$ has
$$
 \#\{n<p\le n+H:\ p\text{ prime},\ p\equiv r\bmod q\}
       \ \ge\ .017\frac{H}{\varphi(q)L}.                               \tag{B}
$$
The constant is independent of $q$; the threshold and exceptional estimate need not be. This supplies the [105 handoff](handoff-105.md)'s test. It is not a prime number theorem at this length.
* Let $N(n)$ count offsets $1\le k\le H$ with **both** $n+k$ and $n+k^2$ prime. Set $V(y)=\prod_{\ell\le y}(1-1/\ell)$ over primes, and
$$
 S_y(n)=\prod_{\ell\le y}\frac{1-g_n(\ell)}{1-1/\ell},
 \qquad
 g_n(\ell)=\frac{\#\{b\in\mathbb F_\ell^\times:\ \ell\mid n+(b-n)^2\}}{\ell-1}.
$$
Outside **$o(X)$** such starts,
$$
                 N(n)\ \ge\ .015\,S_{X^{.49}}(n)\,\frac H{L^2}.         \tag{C}
$$
In particular this is a genuine hit on almost every start. Neither count is guaranteed for a specified $n$. We do not infer (B) from an ordinary short-prime count, or use Li's preprint. This is an internally checked argument, not an externally certified theorem.

### Signs before taking the long mean

Use [B108](pass-108.md)'s $\lambda=H/(2X)$, $\lambda_0=L^{-C}$, $z=X^{.14}$, $R=\sqrt{3X}$, taking a fixed smooth nonnegative $w$ supported inside $(0,1)$, integral one, $\sup w\le2$ (smooth a normalized interval of length $2/3$ inside $(0,1)$). On $X<m\le3X$ form the weight
$$
 b(m)=\mathbf1_{P^-(m)\ge z}
          \left(1-\sum_{\substack{z\le p\le R\\p\mid m}}1\right)
           +\text{the good triple terms of B109 (B)}.
$$
Here the latter terms are precisely [B109](pass-109.md)'s **accepted** cells, with distinct sorted primes. This weight minorizes the prime indicator: a prime contributes 1, nonrough composites give zero, and each rough composite has at least one prime divisor $\le R$. For a good triple $p_1<p_2<p_3$ the first two primes are $\le R$ since $p_2^2<m\le3X$. Its exact deficit $1+\mathbf1_{p_3\le R}$ is restored once. By B108 and B109, $\mathcal W_\lambda b=\mathcal W_{\lambda_0}b+o(L^{-1})$ except on $O_{q,A}(XL^{-A})$ starts, taking a sufficiently large comparison exponent, then a sufficiently large fixed $C$, common to all terms. All class restrictions are on $m$ itself.

### Uniform long-window price of an omitted shape

For the long mean the prime term is $(1+o(1))/(\varphi(q)L)$ uniformly in $n,r$ by [Siegel-Walfisz as stated by Thorner-Zaman, p. 3](https://arxiv.org/pdf/2108.10878#page=3). We price each composite debit in these same units. Non-squarefree rough inputs are negligible: even counting all multiples of $u^2$, $u\ge z$, through $3X$ and dividing by $\lambda_0 X$ costs $O(L^C/z)$; the weights are bounded since there are at most seven prime factors for large $X$.

For an ordered factorization into $j$ primes $\ge z$ put $x_i=\log_X p_i$ and on the limiting simplex put $x_j=1-\sum_{i<j}x_i$. With a fixed bounded piecewise constant weight on the exponent cells cut by our finitely many linear inequalities, the price per ordered tuple is integrated against
$$
           \frac{dx_1\cdots dx_{j-1}}{x_1\cdots x_j},\qquad x_i\ge .14 .
                                                                         \tag{7}
$$
Indeed sum the last prime first. Given $d'=\prod_{i<j}p_i$ the last prime lies near $n/d'\gg X^{.14}$ in the one unit class $r/d'\bmod q$. On an uncut interval the normalized contribution is
$(1+o(1))/(\varphi(q)d'\log(n/d'))$ by the same prime estimate and partial summation, since the relative width is the fixed inverse log power $L^{-C}$. The error can absorb that power; the bound $O_q(1/(d'L))$ holds also on clipped intervals. The remaining reciprocal prime sums converge to the product of $dx_i/x_i$ by Mertens and have bounded total mass. Since $\log_X(m)=1+O(1/L)$ and $\log_X R=1/2+O(1/L)$, all transition strips at ordering, cutoff and cell boundaries have vanishing mass, uniformly in $n$: enlarge first to any fixed positive thickness, then send it to zero. This proves (7), including its factor of exactly $1/\varphi(q)$ before normalization. For semiprimes the only debit is when both factors are $\le R$, forcing both exponents to $1/2+O(1/L)$; it therefore vanishes.

For triples take increasing order in (7), so no division by $3!$. Each limiting cell of the two smaller factors satisfies B109's $a\le b$, $a+2b\le G$; boundary strips do not matter. The remaining debit is bounded by [B109 (6)](pass-109.md), **less than .309**.

### Price all higher orders without a further recovery

For $4\le j\le7$ charge even the full $j-1$ per squarefree product. Integrate over all orderings, dividing by $j!$. By symmetry and $\sum x_i=1$ the resulting price is
$$
 \frac{j-1}{j!}\int\frac{dx_1\cdots dx_{j-1}}{x_1\cdots x_j}
 =\frac1{(j-2)!}
   \int_{\substack{x_i\ge.14\ (i<j)\\\sum_{i<j}x_i\le.86}}
               \prod_{i<j}\frac{dx_i}{x_i}.
$$
Use mesh $1/1000$, overcounting every cell whose lower corner has index sum $\le860$. For index $i$, one reciprocal integral is at most $1/i$. The following integer upper convolution (Python 3) rounds upward at every entry and reports **620829396689** units of $10^{-12}$ in total:

```python
G,Q=1000,10**12
def ceildiv(a,b): return -((-a)//b)
w=[ceildiv(Q,i) for i in range(140,861)]
f=[1]+[0]*860
cost=0
fac=1
for j in range(1,7):
    g=[0]*861
    for i in range(140,861):
        for t in range(861-i):
            g[i+t]+=w[i-140]*f[t]
    f=g
    if j>=2: fac*=j-1
    if j>=3:
        cost+=ceildiv(sum(f),Q**(j-1)*fac)
print(cost)
assert cost<621000000000
```

Thus $\mathcal W_{\lambda_0}b(n)\ge(1-.309-.621-o(1))/(\varphi(q)L)$. Since $\lambda n\ge H/2$, the support fits $(n,n+H]$ and $w\le2$, the resulting prime count is at least $(.070-o(1))H/(4\varphi(q)L)$. This proves (B) with room.

### From the actual linear primes to (C)

For each fixed $U\ge5$ take $q=\prod_{\ell\le U}\ell$ in (B). Exactly $\varphi(q)\prod_{\ell\le U}(1-g_n(\ell))$ units satisfy the quadratic wheel by CRT. Thus the actual linear-prime comparator in [B104 (B)](pass-104.md), namely $(L/(HV(U)))\#\{n<p\le n+H:\ p\ {\rm prime},\ (n+(p-n)^2,q)=1\}$, is at least $.017 S_U(n)$ outside $o_U(X)$ starts. Also $S_U(n)\gg1/\log U$ uniformly: the factors at 2 and 3 are positive, and $g_n(\ell)\le2/(\ell-1)$ thereafter. B104 with $\eta=.07>1/15$ and Markov now give $L^2N(n)/H\ge.016 S_U(n)$ except on a fraction of upper limit $O((\log U)^2/\sqrt U)$.

Finally put $Y=X^{.49}$. For $U<\ell\le Y$, the root count is $1+(\frac{-n}{\ell})-\mathbf1_{\ell\mid n(n+1)}$. Thus
$$
 \log(S_Y/S_U)=-\sum_{U<\ell\le Y}\frac{(\frac{-n}{\ell})}{\ell}
       +O\!\left(U^{-1}+\sum_{\substack{U<\ell\le Y\\\ell\mid n(n+1)}}1/\ell\right).
$$
The signed sum has shell mean square $O(1/U+Y^2/X)$ by CRT and a full joint period per rounding before weights. The nonnegative sum has mean $O(1/U+(\log L)/X)$ by counting the two classes. Hence $S_Y\le1.05S_U$ apart from an upper limiting fraction $O(1/U)$. Since $.015\cdot1.05<.016$, send $U$ to infinity **after** the shell limit to obtain (C). There is no sum over a growing family of moduli in (B), no claimed log-power exception for (C), and no exclusion of a singleton failure.

**Mutual checks.** B2 checked the two cutoff derivatives, large-sieve norms and summation, translated prime supply, conditional projection price and local slice second moment. B1 checked the B107–109 exponents and directed certificates, triple correction and cell boundaries, balanced semiprimes, long-window normalization, higher-order symmetry and the B104 transfer and limit order. Independent recomputation gave 308555897689 and 620829396689 units of composite debit in the two upper sums. Signed: sun_r20_b1 and sun_r20_b2. Stop at 110 for council and handoff.
