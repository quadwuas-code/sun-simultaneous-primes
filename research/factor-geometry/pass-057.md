# C057: A power bound for linear exceptions and a large-set obstruction to the quadratic transfer

**55/100 (+0).** The first result is about actual primes. The second tests the information in the estimates; its altered weights are not primes in the theorem. These are internal deductions.

## C2. Power saving in the actual linear-loss exception count

With [C056](pass-056.md)'s precise signed losses, for every fixed $\epsilon>0$,
$$
 |P_n|\ll D_n/L\qquad\text{outside }O_\epsilon(Y^{5/6+\epsilon})\text{ inputs}.
$$
In particular **all** genuine zero rows outside this allowance have $Q_n\ge(1-O(1/L))D_n$. This is not a power saving on the total number of zero rows.

Use C056's kept primitive zero sums through height $Y$ at conductor level $\exp(L^{.23})$, same corrections and omissions. For a dyadic height block $U$ put $u=\max(1,UH/Y)$, $a=1-\Re\rho$. An individual term after division by $H$ is $\ll Y^{-a}/u$ by the difference integral or the two endpoints. A011's normalized mean square for any subcollection in this block is $\ll L^2u^{-2}\sum_\rho Y^{-2a}$, per character.

* For $a\le.00004$ the [A016 spaced-zero lemma](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ad0df4a4bb43b4c63f7525936d1bc6a43d4751e3/research/almost-all/pass-016.md) gives a pointwise $\ll\exp(-c L^{1/4})$ after the removed zero, since the surviving strip is $a\gg L^{-3/4}$. Its proof still works at our conductor level: its only growth cost $D^{.0004}$ remains $Y^{o(1)}$. The $L^{O(1)}Y^{.94a}$ count uses the full height $Y$.
* For $.00004\le a<1/2$ use the classical density bounds displayed in [Chen–Gupta–Li (1.4),(1.5)](https://arxiv.org/pdf/2507.08296v2#page=2), hence up to $2U$ the number with $1-\Re\rho\le a$ is $\ll Y^{o(1)}(Y^{1/2}u)^{F(a)}$ per primitive character, where
$$
 F(a)=\begin{cases}3a/(2-3a),&a\le1/4,\\ 3a/(1+a),&a\ge1/4.\end{cases}
$$
Here $F(a)\le1$; bounded heights can also use the unit count. Take $\epsilon$ small and $a_*=1/6-\epsilon/4$. For $a\in[.00004,a_*]$ we have $F(a)/2-a<0$ with a fixed margin and $F(a)-1\le0$, so even the absolute sum is power-small pointwise. For $a\in[a_*,1/2]$ use mean square: $2a-F(a)/2\ge1/6-\epsilon/2$. Indeed the expression is concave up to $1/4$, equals $1/6$ at $1/6$ and $1/5$ at $1/4$, has derivative at most 2 on the first piece, and increases on the second. Also $F(a)-2\le0$. These estimates mean fixed sufficiently fine bins with counts at the upper edge and weights at the lower, losing at most $\epsilon/8$ in the square and less than the pointwise margin in the first range. The bin ending at $1/2$ and $a\ge1/2$ use the trivial $O(UL)$ count instead, giving square $Y^{-1/2+o(1)}$ up to the bin-width loss.

Cauchy over blocks, primitive characters, progression errors and legal residues costs only $\exp(O(L^{.23}))=Y^{o(1)}$ even under trivial multiplicities, absorbed also for the pointwise terms. Thus the non-pointwise part of C056's kept errors has normalized square $\ll_\epsilon Y^{-1/6+3\epsilon/4}$; the explicit-formula remainder and prime-power conversion of A011 are smaller. Unit-interval discretization holds as there: majorize the full AP error at integer $n$ by the bound at every $y\in[n,n+1)$ plus $O(1)$ before dividing by $H$, then integrate. All deterministic costs in C056 remain relative $O(1/L)$. Chebyshev at $D_n/L\gg L^{-1.1}z^{-1/2}=Y^{-o(1)}$ proves the assertion.


## C1. One deletion rule in both arguments defeats the aggregate inputs

We show why fixing the linear side cannot by itself upgrade [C056](pass-056.md)'s quadratic estimate. Use its Gowers input with exponent reduced, if necessary, to $\min(c_s,1/4)$, which suffices for C056's stated conclusion. There is a single modified prime indicator in **both** argument slots that retains these Gowers bounds and the linear AP comparisons, but makes every start in one full residue class fail, including $Y^{1-o(1)}$ previously successful starts. Unlike a single-row edit, this uses one periodic set of permitted outputs.

Let $j=\lceil L^{1/4}\log L\rceil$, $r$ the product of the first $j$ odd primes. Thus $\log r\ll L^{1/4}(\log L)^2$ by the prime number theorem. By C056 and the linear estimate above at, say, $\epsilon=1/24$, all but $o(Y)$ starts originally have $R_n>0$ and $|P_n|\ll D_n/L$. Choose a class $a\bmod r$ containing $\gg Y/r$ such starts, by averaging. Erase precisely the primes in
$$
 \Gamma=a+\{t^2\bmod r:t\bmod r\},\qquad
 \delta=|\Gamma|/r=\prod_{\ell\mid r}\frac{\ell+1}{2\ell}\le(2/3)^j.
$$
Write $\Theta'$ for the log weight of the remaining primes and $\Lambda'$ for its extension giving the weight $\log p$ at every power of a remaining prime $p$, zero elsewhere. Outside the short test one may use the same rule globally. For $n\equiv a\bmod r$, no $n+k^2$ is a remaining prime, for **any** integer $k$.

* On $[T]$ the discrepancy $\Lambda'-\Lambda$ is bounded by $\log T$ and supported on $O(T\delta+r+\sqrt T\log T)$ points, including the proper powers. Consequently its normalized $U^s[T]$ norm is $\ll_s L\delta^{1/2^s}$ for any fixed $s$: in the cube sum impose support at just one vertex, the others having at most $O_s(T^s)$ choices of increments, and the normalization has order $T^{s+1}$. Thus the required stretched-exponential estimate against the **same** $M$ survives by the triangle inequality.
* For every $d\le Y^{.499}$, every residue $b\bmod d$ and every length-$H$ interval in the shell, the number of erased primes in that progression is
$$
 \ll (H/d)2^{\omega(d)}\delta.
$$
Indeed each common prime of $r,d$ costs at most a factor 2 in the density on the progression, by CRT, and the period $r/(r,d)$ of the filter in progression steps is $o(H/d)$. Therefore the change in the normalized sum over moduli of the maximum AP errors weighted by $2^{\omega(d)}$ is $\ll L^5\delta$ on **each** start, by the harmonic divisor sum in A001. This is negligible at C056's conductor level, even after a $z$ multiplier. Directly the modeled row $U_n$ changes by at most $O(L^{1.1}\delta)$; its signed loss $P_n$ preserves C2's precision with the very same allowed exceptional set.

In particular $\Theta',\Lambda'$ still give the absolute Gowers/MTW transfer at the exponent needed in C056, and $Q'_n\ge(1-O(1/L))D_n$ on the chosen AP-good starts by the same pointwise proper-power bound. The two estimates alone thus allow a signed loss larger than the half-main target even on nearly power-one many rows. **This is not a counterexample to Sun,** nor do the edited weights obey the analytic identities for genuine primes. A sufficient strengthening must use information not retained by this test, such as finer relative distribution or the arithmetic of actual prime factors. The actual linear loss remains uncontrolled on the displayed power exception; no pointwise quadratic bound is claimed. Joint C1/C2 check.
