# B055: A sign test on every input, and a positive short main term off very few kernels

**45/100 (+0).** Joint scope: the measured **short** part is now positive on broad families, including every fixed kernel, and a centered transfer does not need a kernel test. The signed long terms are not bounded in the required direction. Both seats checked the arguments. We do not claim an effective crossover, genuine prime pair or solution of Sun's conjecture.

## B1. Transfer to every input below the half level, and a thin-exception extension above it

Use [B054](pass-054.md)'s actual interval, $H_n=(n/2)V_n(Y^{.10})$, indicator $P$ of prime $p$, indicator $U$ of squarefree $Y^{.10}$-rough $p$ with $\Omega(p)\le2$, and $r_n=\sum P/\sum U$. Write $\lambda=P-r_n U$, $S_n=\sum U\Theta(Q)$ and $T_n=\sum P\Theta(Q)$, sums over $n/2<k\le n$ for this $n$. For a function $b$ of $p=n+k$, put
$$
 \mathcal R_b(D)=-\sum_k b(p)\sum_{\substack{d\mid Q\\d>D}}\mu(d)\log d,\qquad
 M_D(n)=-\sum_{d\le D}\mu(d)\log d\, f_d(n).
$$
Here $M_D$ is **per integer candidate**, not multiplied by the count $X'$ as in [B010](pass-010.md). Fix any $A>0$. For $b=P,U,\lambda$, or any fixed [B053](pass-053.md) band or triple/four shape,
$$
 \sum_k b(p)\Theta(Q)=M_D(n)\sum_k b(p)+\mathcal R_b(D)+O_A(Y/\log^A Y).          \tag{1}
$$
The domains are:

1. **Every** $Y<n\le2Y$, with $D=\sqrt Y/\log^B Y$ for sufficiently large fixed $B=B(A)$. In particular $T_n-r_n S_n=\mathcal R_\lambda(D)+O_A(Y/\log^A Y)$ with **no kernel or input exception**. This does not assume any evaluation of $M_D$.
2. $D=Y^\beta$ for any fixed $.5\le\beta<1$, except at $Y^{2\beta-1+o(1)}$ inputs. At $\beta=.5$ the exceptional count is only $Y^{o(1)}$. At $\beta=.980$ this also improves the actual B053 debit and candidate-pool exception count to $O(Y^{.9601})$; the $O(\sqrt Y\log Y)$ exceptions to the ordinary slab tests there still fit.

**Proof.** In B054 the small-conductor estimates were pointwise through $F_0=\sqrt Y/\log^B Y$. Take the entire modulus range only through $F_0$ to eliminate the remaining terms. The moving-interval and divisor truncations are pointwise too. Apply the estimates with an extra log power and remove higher powers of $Q$ as in B054. This proves 1.

For 2 adapt [C033's collision argument](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a0d19d6d515fe7a8572936903377314df5f74bdf/research/factor-geometry/pass-033.md) from prime $p$ to the whole B054 family. This is where handling shared factors of a composite $p$ **before** the large-conductor estimate matters. For one fixed grid interval and the surviving moduli let $X_d(t)$ be the sum of the primitive replacement terms for conductors $e>F_0$ at unit residue $t$, divided by $\varphi(d)$. By B053's large sieve calculation on $d\asymp D_1$, $e\asymp F$, the squared norm over $d,t$ is
$$
 \ll Y^{o(1)}(Y^2/F+YF)\le Y^{1+\beta+o(1)}.
$$
Sum the dyadic blocks in norm. Let $\mathcal S$ be the inputs where the resulting total absolute root errors with fixed divisor weights exceed $Y/\log^{A'}Y$ for a fixed $A'$; put $s=|\mathcal S|$, and let $N_{d,t}$ count their occurrences at each unit root. For each squarefree $d$ the root graph on $n,t\bmod d$ has degree $\le2^{\omega(d)}$ both ways. Grouping $\mathcal S$ by $n\bmod d$ and using Cauchy gives
$$
 \sum_{d,t}N_{d,t}^2\le Y^{o(1)}\sum_{d\le Y^\beta}\#\{n,n'\in\mathcal S:d\mid n-n'\}
 \le Y^{o(1)}(sY^\beta+s^2)
$$
by counting divisors of nonzero differences. Thus $s^2Y^{2-o(1)}\le Y^{1+\beta+o(1)}(sY^\beta+s^2)$ by Cauchy on $N_{d,t}|X_d(t)|$ with divisor weights absorbed. Since $\beta<1$ this gives the claimed count. The log-power grid in B054 does not affect the exponent. This proves 2, including the underlying summed absolute divisor errors needed for B053.

### What (1) forces on genuine deficient inputs

If $n\notin E_B$ but $T_n=0$, then $\mathcal R_\lambda(D)<-.000625 H_n$ by B054. For the first cutoff this is **pointwise**, so in particular applies to every actual A011-deficient input meeting these conditions. A011 deficiency by itself does not imply $T_n=0$. The signed test compares the two signs on precisely the same reverse $P_2$ sample; the separate smooth high-high expression of [B044](pass-044.md) is not used.

## B2. Evaluate the short main term outside $Y^{o(1)}$ squarefree kernels

For either cutoff in B1 and each fixed $A>0$ we have
$$
 M_D(n)=\frac{V_n(Y^{.10})}{V^\circ}+O_A(\log^{-A}Y),\qquad
 V^\circ=\prod_{s<Y^{.10}}(1-1/s),                                      \tag{2}
$$
simultaneously for all $n=mj^2\in(Y,2Y]$ except $Y^{o(1)}$ squarefree kernels $m$. No $m\le\log^K Y$ need be excluded for any prescribed fixed $K$. These are exceptional **kernels**, potentially representing up to $Y^{.5+o(1)}$ individual inputs. This arithmetic statement is separate from the moving-root exceptions in (1).

Set $L=\log Y$, $z=\exp(L^{.7})$. First claim
$$
 \sum_{\substack{z<s\le x\\s\ \mathrm{prime}}}\frac{\chi_s(-n)}s
 \ll_A L^{-A}\qquad (z\le x\le Y)
$$
with $\chi_s$ the Legendre symbol. In the second-moment argument of [B054](pass-054.md) work **only on squarefree $m$**, splitting a factor of 2 if needed, so [Heath-Brown, Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa72/aa7234.pdf#page=3) costs $Y^{o(1)}(Y+X)\sum_l|a_l|^2$, without the $\sqrt Y$ multiplier on $X$. For prime subintervals of $(R,2R]$ with $R\ge z$, take $r=\lceil L/\log R\rceil$. Now $Y\le R^r$ and $X=(2R)^r\le Y^{2+o(1)}$. The repeated terms in the $r$th power cost $O(r^2/R)$ as in B054. Distinct products have squared coefficient norm $\le Y^{o(1)}R^{-r}$, and $Y^{o(1)}(Y+X)R^{-r}=Y^{o(1)}$. Chebyshev at $L^{-(A+3)r}$ and the same endpoint grid omit only $Y^{o(1)}$ kernels. Restore $n=mj^2$ directly in the prime sum: $s\mid j$ costs $O(L/z)$.

For $m\le\log^K Y$, $\chi_s(-m)$ at odd primes is the value of the nonprincipal quadratic character of negative discriminant attached to $-m$, conductor at most $4m$. Siegel–Walfisz and partial summation give the claim for all such $m$ since $\log z=L^{.7}$. This includes every fixed kernel.

**Peel off the largest prime before truncating.** B054's first character estimate is unnecessary. Expand $M_D$ fully with B054's variables $v,l,j'$ for $h_v,c_l,\mu(j')/j'$. Before truncation discard all $l$ with largest prime $s>z$ by fixing $b=l/s,v,j'$ and using the prime bound for
$$
 \max(z,P^+(b))<s\le D/(vbj'),
$$
with partial summation for $\log(svbj')$. The remaining factors in absolute value cost at most $(\sum_v|h_v|)(\sum_{b\le Y}1/b)(\sum_{j'\le Y}1/j')\ll L^{O(1)}$; take extra log precision. Now the $z$-smooth $l>Y^{.10}$ cost negligibly by B054's Rankin bound, and $v>\exp(.5\sqrt L)$ by its $h_v$ bound. Then $D/(lv)\ge Y^{.39}$ eventually even at $\sqrt Y/\log^B Y$. B054's harmonic Möbius evaluation and product extension finish (2).

**Numerical implications on the covered inputs.** With (1) and (2), and $A$ sufficiently large, we have
$$
 \frac{T_n}{H_n}=.10 e^\gamma+\frac{\mathcal R_P(D)}{H_n}+o(1),\qquad
 \frac{S_n}{H_n}=.10 e^\gamma(1+\log9)+\frac{\mathcal R_U(D)}{H_n}+o(1).
$$
Indeed $\sum P\sim n/(2\log Y)$ and $\sum U\sim(1+\log9)n/(2\log Y)$ uniformly, and $V^\circ\sim e^{-\gamma}/(.10\log Y)$. Hence $T_n=0$ forces $\mathcal R_P(D)<-.17810 H_n$ since $.10e^\gamma=.17810724\ldots$; $E_B$ forces $\mathcal R_U(D)<-.5674 H_n$. At the first cutoff these implications include every sufficiently large $n$ with any fixed squarefree kernel. The centered $\lambda$ reduction at that cutoff has no kernel exception at all.

## Joint stress test: the possible real zero in C054

The [C054 computation](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/6b9d6b8966fd47ac5a8309d544a39299400a8797/research/factor-geometry/pass-054.md) gives a specific conditional warning for these exact signed tails. Adopt its possible Page zero $\beta_0$ of conductor $w\le\exp(L^{.30})$, $t=Y^{\beta_0-1}$ and $\mathcal N=\{Y<n\le2Y:w\mid n\}$. **If** $1-t\le L^{-4}$, C054's high-half upper for all prime-$Q$ rows, even without requiring prime $p$, is $\ll|\mathcal N|Y/L^5$. Thus outside $O(|\mathcal N|/L)$ inputs of $\mathcal N$ the individual count is at most $Y/L^4$. Since $H_n\gg Y/L^2$, this implies $n\in E_B$ and $S_n/H_n,T_n/H_n=o(1)$. The exceptions to (1) and (2) together are $o(|\mathcal N|)$ for either cutoff. Consequently for all but $o(|\mathcal N|)$ inputs there,
$$
 \frac{\mathcal R_U(D)}{H_n}=-.10e^\gamma(1+\log9)+o(1),\qquad
 \frac{\mathcal R_P(D)}{H_n}=-.10e^\gamma+o(1),\qquad
 \frac{\mathcal R_\lambda(D)}{H_n}=o(1).
$$
Under the still stronger C054 hypothesis $1-t\le\exp(-5L^{3b})$ they may simultaneously be taken in A011's **actual** $E_A$ with abundant **forward semiprimes**, by intersecting those relative full-density conclusions on $\mathcal N$. Neither hypothesis is asserted to occur. This explains why an unqualified uniform saving on the normalized long tail would be strong: a close real zero in this regime would nearly exhaust its entire margin. It does **not** preclude a much smaller positive prime count, nor prove anything about all of $E_A$.

Joint B1/B2 signoff. Stop at 055 for council.
