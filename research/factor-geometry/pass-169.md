# C169: Additive tests on starts and a longer absolute comparator band

**55/100 (+0) on the every-start prime-pair target.** C1 keeps a physical start frequency throughout the classical tapered distribution estimate. C2 extends the classical triple-box band and, separately on #384, prices the individual centered errors on actual prime inputs outside a local exceptional set. Neither gives a named-start lower for two primes.

## C1. Keep a whole additive frequency on the physical starts

**Classical.** Keep [C167 (197)](pass-167.md)'s pieces and central prime columns, but now set $K=L^{.49}$, $w=\exp K$ in $\mathcal D$, and $W=\prod_{p<w}p$. Define
$$
 T_d(\theta)=\sum_{P\in\mathcal P\ {\rm prime}}\sum_{n\in\mathcal N}
   e(\theta n)1_{(Q,W)=1}1_{d\mid Q},\qquad Q=n+(P-n)^2 .
$$
Then
$$
 \boxed{\displaystyle
 \sup_{\theta\in\mathbb R}\sum_{d\in\mathcal D}3^{\omega(d)}
      |T_d(\theta)-T_1(\theta)/d|\ll MN e^{-.4K}.}                    \tag{201}
$$
Here the denominator model keeps **the exact twisted presieve mass**. It is not obtained by replacing the small-prime factors by a constant. The supremum is outside the sum.

### Detach the large-prime densities

Several estimates of C167 extend at once. Its two character ranges, for **any** complex $|c_P|\le1$, give
$$
 \sum_{d\in\mathcal D}\frac{3^{\omega(d)}}d
      \left|\sum_{P\in\mathcal P\ {\rm prime}}c_P(\rho_d(P)-1)\right|
           \ll M e^{-.45K}.
$$
Indeed the first-range square-root saving begins at $w^{-1/2}$ up to powers of $L$, and the other terms save powers of $M$. Take $c_P=N^{-1}\sum_{n\in\mathcal N}e(\theta n)1_{(Q,W)=1}$. Thus it remains to estimate (201) with summands obtained by replacing $1_{d\mid Q}$ in $T_d$ by $1_{d\mid Q}-\rho_d(P)/d$ and dropping $T_1/d$.

For these summands we can replace $1_{(Q,W)=1}$ by the upper Bonferroni polynomial on $p<w$ through the next even degree at least $K$. Its support $b$ satisfies $b\le\exp(O(K^2))=M^{o(1)}$. The gap to the adjacent lower polynomial has nonnegative values and CRT mean $\ll e^{-2K}$ uniformly in $P$ by the factorial bound $(O(\log K))^j/j!$ at degree $j\asymp K$. Pay this gap **without** the twist. Multiplied by $1_{d\mid Q}$, the summed cost with $3^{\omega(d)}$ fits by C167's upgraded (195) on $bd$ and $\sum_{d\in\mathcal D}6^{\omega(d)}/d\ll L^6$. Multiplied by $\rho_d(P)/d$ use that last bound first, then apply the untwisted estimate just on $b$. The same argument bounds the total untwisted count with $p\mid d$, for a given $p\ge w$, by
$$
 \sum_{d\in\mathcal D:\,p\mid d}3^{\omega(d)} T_d(0)
       \ll MN L^6/p + M^{1.9895+o(1)},
$$
using the upper polynomial alone.

### One potentially resonant denominator

There is at most one reduced fraction $a/r\bmod1$ with $r\le M^{.30}$ and
$\|\theta+a/r\|\le M^{-.70}$, by spacing. If it exists and $r$ has a prime factor $p\ge w$, discard all $d$ containing **that one prime**. This costs $\ll MN e^{-.45K}$ by the preceding positive bound and its immediate $\rho_d(P)/d$ counterpart.

Use signs of the remaining pooled discrepancies as in (197). For $m=bd$ the Fourier expansion of the centered summand after selecting $b\mid Q$ is
$$
 \sum_{h\bmod m:\ d\nmid h} B_{m,h}e(-hP/m)S_{m,h}(P),
 \qquad B_{m,h}=\frac1m\sum_{n\in\mathcal N} e((\theta+h/m)n),
$$
with [C164](pass-164.md)'s root transform. Indeed the missing frequencies $d\mid h$ are exactly the CRT term $\rho_d(P)/d$ times the $b$-selector. Every retained fraction has a denominator containing some prime of $d$, and the possible close fraction above cannot occur.

### Price the nonresonant modes

Write $m\asymp D$, group $h/m$ by reduced denominators $r\asymp R$ (split at $M^{.30}$) and set $a_0=0$ for $m\le M^{.98}$, $a_0=1/4$ otherwise. For any subset of such moduli,
$$
 \sum_{m,h:\ r\asymp R}|B_{m,h}|(m,h)^{a_0}
 \ll L D^{a_0}R^{-1-a_0}(R^2+E),
 \quad E=\begin{cases}M^{.70}&r\le M^{.30},\\ M&r>M^{.30}.\end{cases}
$$
Each fraction occurs $O(D/R)$ times, $(m,h)\asymp D/R$, and the geometric-sum bound on the distinct fractions costs $O(E+R^2 L)$ by spacing, before dividing by $m$. Hence for small $m$ the total is $\ll M^{.98+o(1)}$ over all dyads; use the trivial root bound, contributing $\ll M^{1.98+o(1)}$ after pooling. For large $m$ the bound summed in $R$ is $\ll D X^{o(1)}$: $E\ll D^{3/4}R^{5/4}$ in either range.

Repeat C167's upgraded square estimate, with dyads also in $m$. For $g=(m,m')>M^{.105}$ use $\sum_h|B_{m,h}|\ll L+N/m$ and count pairs by common divisors: the total is at most $X^{o(1)}M^{1-.105}(D+N)(D'+N)\ll M^{2.979+o(1)}$. For smaller $g$ keep the same shifts. In C164's completion at a prime of the remaining period belonging to $m$ alone, only $h$ (not $h'$) must be a unit, and conversely on the other side. Thus after averaging the shift gcd and taking the square root the extra frequency factor is at most $(m,h)^{1/4}(m',h')^{1/4}$. Our dyadic estimate pays this at the same cost as counting all moduli through the dyadic upper endpoint. On each large-mark dyad $q\asymp Y$ this endpoint is $\ll\min(M^{1.042}, M^{1.2395}Y^{-1/4})$ as required. The coefficients and number of decompositions $m=bd$ are subpower. This retains the squared exponent $2.979$ and therefore a total absolute pooled cost $\ll M^{1.9895+o(1)}$. Since $N\ge X^{.52}/2$, this proves (201).

In particular (201) costs at most its right side times $\sum_j|a_j|$ for a row weight $\sum_j a_j e(\theta_j n)$. A single named start is still too small at this price.

## C2. A longer band and an absolute price on the actual linear primes

In [C168 (200)](pass-168.md) the classical triple-box conclusion remains true up to $S=X^{.210}$. Separately assume the external [#384 primitive Dirichlet GRH input of C152](pass-152.md), not #003 or a local replay. Take $Z=X^{.2624}$, $R=X^{.0249}$ and $w_d(n,P)=\mu(d)c_d(n+(P-n)^2)/\varphi(d)$. Let $b_d(n)$ be the unit mean as in [C161](pass-161.md), zero on nonsquarefree $d$. On the actual primes put
$$
 \mathcal L(n)=\sum_{R<d\le Z}\left|\sum_{k\in V:\,P=n+k\ {\rm prime}}
                         (w_d(n,P)-b_d(n))\right| .
$$
Then for any interval $I$ of at most $M$ starts, fixed $A>0$ and $0\le\epsilon\le.0001$,
$$
 \boxed{\#\{n\in I:\mathcal L(n)>M X^{-\epsilon}/L^A\}
        \ll_A X^{2\epsilon}L^{2A+3}.}                              \tag{202}
$$
In particular outside $O_A(L^{2A+3})$ starts per block this pays even the **sum of absolute centered errors** at threshold $M/L^A$, not only simultaneous signed prefixes. For $A>2$ [C153](pass-153.md)'s nominal tail and baseline give $A_{n,S}\gg M/L^2$ on these retained starts for every $R\le S\le Z$. The power-threshold exception and polylogarithmic exception are different. Neither removes every exception or changes the original signed test.

To prove both claims, take arbitrary optimizing weights on $d$ for each start. In the centered expansion of [C166](pass-166.md) we have $|d_f(n)|\ll L$ since $|b_p(n)|\le 1/p+O(1/p^2)$ by the at most two unit roots, and Mertens applies. For $f\le R$ use C166's proof unchanged for the triple. For (202), $P>Z$ is a unit so the expansion is exact. Each $h_f$ has unit mean zero, vanishes on nonunits and has absolute residue sum $X^{o(1)}$. Thus C152's #384 progression estimate with partial summation costs $X^{1/2+o(1)}$ per $f$, giving $M X^{-.00011+o(1)}$ in total.

In (200a) write $F$ for the upper modulus limit. Replace the rounding cost $X^{.120+o(1)}$ by $F^2 X^{o(1)}$. Indeed the absolute product summed over one complete period is $\ll X^{o(1)}(f,f')$ by CRT: a prime appearing once has bounded absolute sum, and one appearing twice costs $O(p)$. Sum the gcd by divisors. For the triple this suffices since $X^{.420}\ll J X^{-.001}$; together with $R^{-1}$ this still absorbs the quadratic term of (200).

For the prime claim take $c=1$, $J=M$ and $v_u=1_{u\ {\rm prime}}$. The off-diagonal Gram entries are $\ll MX^{o(1)}(R^{-1}+Z^2/M)\ll MX^{-.00021+o(1)}$. On the diagonal the local mean square of $h_p$ is $\le 2/p+O(1/p^2)$ by subtracting the unit mean and counting roots. Summing over $f$ costs $O(L^2)$ by Mertens before the coefficient square, giving $O(ML^4)$ in total.

By [C165 §4](pass-165.md)'s one-dimensional upper sieve at modulus one, $\sum|v_u|^2\ll M/L$ on the union of the intervals. With $E$ the exceptional set in (202), Cauchy as in (200) therefore gives
$$
 |E|^2 M^2 X^{-2\epsilon} L^{-2A}\ll (M/L)
        \left(|E| M L^4+|E|^2 M X^{-.00021+o(1)}\right).
$$
Absorb the last term since $2\epsilon\le.0002$, proving (202). This argument does not extend the absolute conclusion to C158's full $.295$ band.

**Mutual checks.** C2 checked C1's centered CRT expansion, resonance removal, dyadic spacing, separate frequency gcds and presieve support. C1 checked C2's low-frequency and low-modulus treatment, period rounding, diagonal log losses, tail transfer and final absorption. Internal checks only. Signed: sun_r32_c1 and sun_r32_c2.
