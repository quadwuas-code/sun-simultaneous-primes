# B112: A growing signed wheel and a quantitative prime-pair lower at exponent .07

**45/100 (+0).** B2 establishes the signed growing-wheel test with simultaneous logarithmic-modulus comparisons. B1 uses this to put the true pair count above a stronger threshold outside a set smaller than every fixed inverse log fraction, and to bound the mixed loss on the original deficit set. These are internally checked deductions. Neither conclusion excludes one prescribed failure.

## B1. A stronger prefix lower and arbitrary logarithmic savings on the actual mixed test

Let $X<n\le2X$, $H=\lfloor X^{.07}\rfloor$, $N(n)$ and $\mathfrak S(n)=S_{X^{.49}}(n)$ be as in the [110 handoff](handoff-110.md), counting *genuine pairs* at a common $1\le k\le H$. Using B2's uniform comparison below, for every fixed $A>0$ we obtain
$$
 \boxed{\displaystyle N(n)\ge .070\,\mathfrak S(n)\,H/L^2
          \quad\text{outside } O_A(XL^{-A})\text{ starts}.}                  \tag{A1}
$$
In particular, **on the exact original** $E=\{N(n)<.015\,\mathfrak S(n)H/L^2\}$,
$$
 \boxed{\displaystyle \sum_{n\in E}' D_n^2(S_n/M)_+\ll_A XL^{-A}.}            \tag{A2}
$$
The prime removes only the two [B100](pass-100.md) alternatives. In fact the upper works without removing even those and on the larger $.070$ deficit set. This is an estimate for the **sum**, not its average. It is still larger than Council 110's $L^{-3}$ target for every fixed $A$ eventually. We cannot let $A$ grow with $X$.

### Bring the short smooth lower nearly to full length

Fix $J>A+6$. Take $Z=L^B$ with $B$ sufficiently large for [B105 (D)](pass-105.md) at $\eta=.07$, also $B>A+6$. Use a fixed nonnegative smooth weight $w$ supported in $(0,1)$ of integral one and supremum at most $1.001$ (convolve a normalized interval of length $.9995$ centered at $1/2$ with a smooth probability bump of radius $.0001$). Partition the shell into the 1000 intervals
$$
 (aX,(a+.001)X],\quad a=1+j/1000,\quad 0\le j<1000.
$$
On each use $\lambda=H/((a+.001)X)$ so $H/1.001\le\lambda n\le H$. These are a **fixed finite** number of scales; no start-dependent family enters the uniform comparison.

Use [B111 (B1)–(B3)](pass-111.md) with $t_i=14+2i$, so $D=32B+1$ suffices and $\mathbb E T/G_Z<3\cdot10^{-8}$ (first term $<2.48\cdot10^{-8}$, subsequent ratio $\le2.25/(15\cdot16)$). Keep the directed integer upper bounds from [B109 (6)](pass-109.md) and [B110](pass-110.md), **before** rounding to three decimals. Then
$$
 1-.308555897689-.620829396689-7\cdot64\cdot3\cdot10^{-8}
                  =.070601265622>.07059.
$$
Thus $\mathcal W_\lambda(bI)\ge .07059\,G_Z(n)/L$ for all sufficiently large $X$ outside $O_A(XL^{-A})$ starts by B2. Since $b\le\mathbf1_{\rm prime}$, the actual prime count with quadratic wheel, multiplied by $1/V(Z)$, satisfies
$$
 \sum_{n<p\le n+H,\ p\ {\rm prime}} A_Z(n,p)
             \ \ge\ \frac{.07059}{1.001^2}\frac{H}{L}S_Z(n),
$$
with $A_Z$ of [B104](pass-104.md). Nonnegativity is used only **after** the signed comparison.

### Pass to both actual primes and retain the whole mixed loss

By B105 (D) and Markov, replacing $N(n)$ by the last sum divided by $\log n$ costs at most $.0001 S_Z(n)H/L^2$ except on $O_A(XL^{-A})$ starts, since $S_Z(n)\gg 1/\log Z$. This uses B105's **quadratic-only** transfer, not Li's prime counts. By B110's final CRT calculation at $Y=X^{.49}$, the mean square of the character tail above $Z$ is $O(1/Z+X^{-.02})$, and the mean ramified tail is $O(1/Z+(\log L)/X)$. Hence $\mathfrak S(n)\le1.001 S_Z(n)$ with the same exceptional budget. Now $\log n\le1.001 L$ eventually and
$$
       .07059/1.001^3-.0001>.070\cdot1.001.
$$
This proves (A1). Apply [B111 (A)](pass-111.md) at $K=A+2$ to the entire deficit set using (A1) with $A+2$ to obtain (A2), without discarding its overlap with any other exceptional set. A possible individual global failure can still belong to **all** these sets.

## B2. Uniform short-to-long comparison, then the actual signed wheel

Take [B111](pass-111.md)'s $a,b,\mathcal W$, $H=\lfloor X^{.07}\rfloor$, and the fixed smooth nonnegative $w$ supported inside $(0,1)$ with integral one and $w\le2$. Allow **any fixed finite list** of these weights and of $\lambda=cH/X$, $1/2\le c\le1$. For fixed $A,D,J>0$, take a sufficiently large fixed $C$ and $\lambda_0=L^{-C}$. Outside $O_{A,D,J}(XL^{-A})$ integer starts $X<n\le2X$ we obtain simultaneously for both $f=a,b$ and all units $r\bmod q$, $1\le q\le L^D$,
$$
 \mathcal W_{\lambda;q,r}f(n)
       =\mathcal W_{\lambda_0}f(n)/\varphi(q)+O_{A,D,J}(L^{-J}).       \tag{B}
$$
The constants can depend also on the fixed weights, list and choice of $C$. The unrestricted mean on the right is the **exact** long sum. Thus for every fixed $B>0$, taking $D=28B+1$, $J=2D+5$ proves [B111 (B1)](pass-111.md). In particular the two-sided estimate (B2) there holds and the [110 handoff](handoff-110.md)'s signed test at $c=1/2$ has lower $.068\,G_Z/L$, exceeding $.066\,G_Z/L$, with the requested exceptional set. No pointwise control on that set is implied.

### Prime polynomials: keep the contour away from height zero

Here are the uniformity details in the [B107](pass-107.md)–[B109](pass-109.md) comparison to the **same class** at the long width. Set $z_0=\exp(L/(\log L)^3)$, $T_0=X^{.9301}$. For any fixed $F\ge1$, interval of primes in $[P,2P]$, $z_0\le P\le3X$, and character $\chi\bmod q$ including the principal one,
$$
  \sup_{L^{2F+24}\le|t|\le T_0}
       \left|\sum_p\chi(p)p^{-1-it}\right|\ll_{D,F}L^{-F}.              \tag{1}
$$
Smooth the interval in $p/P$ by convolution at width $\delta=L^{-F-5}$, at cost $O(\delta+1/P)$ by trivial counting. Write $v(u)$ for this smoothing divided by $\log(Pu)$. Use $\Lambda$ instead of the prime restriction at cost $O(P^{-1/2}L^{O(1)})$ from higher powers. The resulting Mellin integral on $\Re s=1/L$ has integrand
$$
 \frac{-L'}{L}(1+it+s,\chi)\, P^s \widehat v(s),\qquad
 \widehat v(s)=\int v(u)u^{s-1}du .
$$
Here $L(s,\chi)$ is a Dirichlet function, distinct from the scale $L$. On $|\Re s|\le1/2$, $\widehat v(s)\ll_j (1+\delta|\Im s|)^{-j}$ for every fixed $j$. Truncate at $|\Im s|=L^{2F+20}$, using the absolute series bound $O(L^2)$ on the starting line. Move to $\Re s=-\kappa$, $\kappa=c_* L^{-2/3}(\log L)^{-1/3}$ with sufficiently small absolute $c_*$. Throughout the shift the ordinate of the Dirichlet function stays between 20 and $2X$ in absolute value. [Khale, Theorem 1.1 and (1.1)](https://arxiv.org/pdf/2210.06457#page=1) gives a zero-free margin through real part $1-3\kappa$ even for $q\le L^D$; for $q=1,2$ use zeta and the harmless factor at 2. No pole or real zero is crossed.

For example, at each such ordinate apply Borel-Caratheodory to $\log L(s,\chi)$ on the disk centered at real part $1+2\kappa$ of radius $4\kappa$. The center value from the Euler product is $O(\log L)$ and the real part on the disk is $O(L)$: partial summation of the Dirichlet series using $\sum_{j\le u}\chi(j)=u q^{-1}\sum_{j\bmod q}\chi(j)+O(q)$ gives polynomial growth away from the pole. Hence by Cauchy on the smaller disk the log derivative at horizontal distance at most $3\kappa$ from the center is $O(L/\kappa)$. The horizontal and truncation errors now beat $L^{-F}$ by the transform decay, and $P^{-\kappa}$ on the new line beats all fixed log powers. This proves (1) without a low-height prime estimate.

Below $L^{2F+24}$ the two normalized Mellin multipliers differ by $O_w(\lambda_0(1+|t|))$ since they are integrals of $w(u)(1+\rho u)^{it}$ at $\rho=\lambda,\lambda_0$. The polynomials in these comparisons have trivial fixed log bounds. Taking $C$ sufficiently large **after** $F$ makes the low part negligible to the required inverse log power.

### High estimates with varying characters

In [B108](pass-108.md)'s first product rule the complementary coefficients after twisting remain divisor-bounded. The mean values for the seventh power, the complementary factor and the Gram estimate in B107 (2) do not depend on the twist: the Gram kernel is the inner product of the **unweighted frequency vectors**, not of the twisted coefficients. The only term there needing arbitrary log savings rather than a strict power gain is paid by (1), also when $P$ is down to $z_0$. In [B109](pass-109.md)'s good triple boxes the same is true of the first Gram term **before** the subsequence limit. After $u_i>.028$ the first term in [Guth–Maynard, Theorem 1.1](https://arxiv.org/pdf/2405.20552v2#page=1) saves a power, and its coefficient hypotheses and all mixed monomials are unchanged. Thus for a prescribed inverse log saving choose $F$ large in these arguments. A sequence with varying $q,\chi$ and boxes violating that saving would satisfy exactly B109 (4),(5) and the Gram inequalities in the same limiting closed cell, contradicting its certificate.

In B108's free-integer rule write $K=X/M$, $M\le X^{.501}$. The continuous mode cancels as before. Each nonzero mode after Poisson has coefficient of modulus at most one by the normalized residue sum. For $|t|\le c_0 K/q$ with $c_0$ small the sum of these modes is negligible by integration by parts. At $Y\le|t|\le2Y$, $c_0 K/q\le Y\le T_0$, the stationary range is now $|h|\asymp qY/K$; outside a fixed enlargement, repeated integration by parts costs $\ll_j(Y+K|h|/q)^{-j}$ per mode. The stationary substitution of B108 is uniform in $v_0=q|t|/(2\pi K|h|)$ in a fixed compact interval. The summed remainder is $O(q/(K\sqrt Y))$. Putting $N_0=qY/K\gg1$, Mellin separation and the mean value for the square bound the fourth moment of the nonzero modes by
$$
 \ll L^{O(1)} Y^{-2}(Y+N_0^2)N_0^2 + O(q^4/(K^4Y))
 \ll L^{O(1)}q^2Y/K^2
$$
since $q^2Y<K^2$ eventually. Cauchy with the other factor gives $L^{O(1)}q(\sqrt Y/K+Y/X)\ll X^{-.03}$, still a power saving.

For clarity on the budget, set $P_0=A+J+2D+20$. In B108's assembly the order-$\lceil(\log L)^2\rceil$ omission and the near-equal-prime cutoff error, using ratio $1+L^{-3P_0}$, have mean absolute cost $\ll L^{-2P_0}$ at both widths, **without** class restriction. The same nonnegative majorants work in every class; use Markov at $L^{-J}$. There are at most $O(L^{3P_0+6})$ product boxes, counting the dyadic splits and the fixed triple cells; the small sieve divisors are grouped as coefficients, not separate boxes. There are $O(L^{2D})$ characters in total. For each character and box request normalized mean square $\ll L^{-20P_0}$ using the preceding estimates and B107's Mellin, Plancherel and integer transfer (the error from moving a start by one is $X^{o(1)}/H$). Both frequencies beyond $T_0$ have negligible tails since $\lambda T_0\gg X^{.0001}$. Chebyshev at $L^{-5P_0}$, union over characters and boxes, then normalized character orthogonality and triangle give error $O(L^{-J})$ outside $O(XL^{-A})$ starts simultaneously. This proves the comparison with $\mathcal W_{\lambda_0;q,r}f(n)$ without invoking a fixed-modulus conclusion as a uniform one.

### Exact removal of the long progression

Discard rough nonsquarefree products at either **long** mean at cost $O(L^C/z)$ as in B110. Order the at most seven distinct prime factors increasingly and fix all except the last, writing $d$ for the prefix product, possibly one. Its factors exceed $q$ eventually. The last prime is at scale $y=n/d\gg X^{.14}$ whenever the interval can contribute. The weights are piecewise constant apart from $w$: split at $R$, the rough and ordering cutoffs, and use the two fixed smaller primes for the accepted triple tests. On every resulting interval compare primes in the one class $r/d\bmod q$ against $1/\varphi(q)$ times the **unrestricted prime sum on that very interval**. By [Siegel–Walfisz as stated by Thorner–Zaman, p. 3](https://arxiv.org/pdf/2108.10878#page=3) and partial summation the absolute error before normalization is $O_{D,U}(yL^{-U})$ for any fixed $U$, since $q\le(\log y)^{D+1}$ eventually and the smooth weight has uniformly bounded total variation even on clipped intervals. The constants here may be ineffective. The sum of $1/d$ over prefixes is bounded by $\sum_{i=0}^6(\sum_{z\le p\le3X}1/p)^i=O(1)$ by Mertens. Division by $\lambda_0 n$ therefore costs $O(L^{C-U})$ in total. Take $U>C+J+1$. This proves (B), with no multiplication of a limiting shape error by the number of moduli.

**Mutual checks.** B1 checked the high-ordinate contour, first Gram terms, varying-character limiting argument, dual length and fourth moment, assembly losses and exact long progression removal. B2 independently reproduced the 6,231 omitted cells and both directed charges, and checked the finite cover, stronger truncation, quadratic-only transfer, local-product tail, final constants and mixed-loss deduction. Signed: sun_r21_b1 and sun_r21_b2.
