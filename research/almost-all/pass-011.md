# A011: Stretched-exponential saving in the number of bad rows

**Joint work.** A1: effective short-interval progression bound at a subpower level, including the exceptional zero and both frequency ranges. A2: conductor split, paired truncations and transfer to genuine pairs with stretched errors. This is a proposed deduction from the cited inputs, not a claim of publication or novelty.

Write $L=\log X$, $H=\lfloor\sqrt X\rfloor$ and use $T=4H^2$, $z=\exp((\log T)^{1/10})$, $W,\Theta,\Psi,C_z$ from [A001](pass-001.md). There is an effective fixed $b>0$ such that for sufficiently large integer $X$, outside
\[
 O(X\exp(-L^b))
\]
integers $X\le n<2X$, at least $H\exp(-4L^{3b})$ different $1\le k\le H$ give **two primes** $n+k,n+k^2$. This improves the exceptional count of [A009](pass-009.md), at the cost of a weaker uniform abundance floor. In particular the bound on the number of exceptions is still unbounded, and is not a power saving in $X$.

## A1. An effective quantitative linear input

Let $D=\exp(L^{1/5})$. With the possible level-$z$ zero $\beta$ and primitive real character $\chi_*$ of conductor $q$ from A009, put $J_\beta(y)=\int_y^{y+H} t^{\beta-1}\,dt$ and
\[
 E^*(n;d)=\max_{(a,d)=1}
 \left|\sum_{\substack{n<p\le n+H\\p\equiv a\ (d)}}\log p
 -\frac{H-1_{q\mid d}\chi_*(a)J_\beta(n)}{\varphi(d)}\right|.
\]
Omit the correction if absent. We claim effectively
\[
 \frac{1}{XH}\sum_{X\le n<2X}\sum_{d\le D}2^{\omega(d)}E^*(n;d)
 \ll \exp(-L^{.08}). \tag{1}
\]
This is not obtained by making the fixed log-saving parameter of [A008](pass-008.md) grow. Here are the quantitative details.

*Primitive zeros.* For conductors $e\le D$ and $10\le|\gamma|\le X$, [Khale, Theorem 1.1](https://arxiv.org/pdf/2210.06457#page=1) gives $1-\Re\rho\gg L^{-3/4}$ (for zeta use (1.1) there). Below height 10 the classical effective zero-free region and Landau–Page theorem give the same bound with at most one exceptional primitive simple real zero, since the Page strip has width $\gg1/\log(10D)$. Remove the selected model zero if present. A Page zero of conductor at most $z$ sufficiently close to 1 to violate our weaker strip must be that zero, since $L^{-3/4}=o(1/\log z)$. If a remaining offending zero has conductor $q_0>z$, set aside all moduli $q_0\mid d$. Their normalized cost in (1) is $\ll L^{O(1)} q_0^{-1/2}$, by $E^*\ll HL/d$ and the divisor estimate in A009. Keep any mirror near 0 in the sum below; no division by a possibly tiny real zero is needed.

For a primitive character $\chi$ of conductor $e$ (including zeta for $e=1$), write $F_\chi(y)$ for its sum of $\Lambda(t)\chi(t)$ over $(y,y+H]$, minus $1_{e=1}H$, plus $1_{\chi=\chi_*}J_\beta(y)$. The truncated explicit formula as used after [(2.8) of Koukoulopoulos](https://arxiv.org/pdf/1405.6592v2#page=7), applied at the two endpoints with common height $\asymp X$ at most $X$, gives
\[
 F_\chi(y)=-\sum_\rho{}'\int_y^{y+H}t^{\rho-1}dt+O(L^2),\qquad X\le y\le2X .
\]
Here the prime omits the selected zero; set-aside conductors are excluded. The constant terms cancel in the difference, a possible logarithmic term costs $O(L)$, and endpoint conventions cost $O(L)$. The same difference formula applies to zeta with its pole term already removed. This uses the formula before any ineffective zero exclusion in that reference.

*Mean square.* Group the nontrivial zeros by $U\le1+|\Im\rho|<2U$, $U$ dyadic. Write $u=\max(1,UH/X)$ and $\sigma_\rho=\Re\rho$. For each character, the integral over $X\le y\le2X$ of the squared absolute value of this block is
\[
 \ll XH^2 L^2 u^{-2}\sum_{\rho\text{ in block}}{}' X^{2\sigma_\rho-2}.
\]
Indeed when $U\le X/H$ use Cauchy inside the interval and Fubini, giving $H^2\int_X^{3X}|\sum_\rho{}'t^{\rho-1}|^2dt$. At higher $U$ bound the two endpoint squares separately using $t^\rho/\rho$ and $1/|\rho|\ll1/U$. In either expansion integration costs a kernel $\ll(1+|\gamma-\gamma'|)^{-1}$ after extracting the corresponding powers of $X$. Its row sums are $O(L^2)$ by the unit-height zero count $O(L)$ per character; use $2ab\le a^2+b^2$.

Sum the weighted zero count over **all** these primitive characters. Real parts below $1/2$ cost $\ll u^{-2}D^2 U L/X \ll X^{-.48}$. For $\sigma\ge1/2$, the effective classical density estimate [(1.2) and references there](https://arxiv.org/pdf/1405.6592v2#page=2) with relaxed exponent $3$ gives
\[
 u^{-2}X^{2\sigma-2}\sum_{e\le D}\sum_{\chi\bmod e}^* N(\sigma,2U,\chi)
 \ll L^{O(1)} X^{-(2-3\cdot .51)(1-\sigma)}u^{3(1-\sigma)-2},
\]
using $2D^2U\le X^{.51}u$. For surviving zeros use bins of width $1/L$ with lower endpoint $\sigma\le1-cL^{-3/4}$, losing a constant per bin and $O(L)$ bins. Thus the normalized zero count per block is $\ll\exp(-c' L^{1/4})$. Cauchy over the $O(L)$ blocks and the explicit formula remainder (normalized cost $O(D^2L^4/H^2)$) give
\[
 \sum_{e\le D}\sum_{\chi\bmod e}^{*\,\mathrm{kept}}\int_X^{2X}|F_\chi(y)|^2dy
 \ll XH^2\exp(-c'' L^{1/4}).
\]

*Returning to primes.* Orthogonality majorizes the unweighted sum over retained moduli by the primitive absolute errors with weights $\sum_{d\le D:e\mid d}1/\varphi(d)\ll L^{O(1)}/\varphi(e)$. Cauchy over characters and $y$ costs $\sum_{e\le D}\varphi(e)^{-2}\#\{\chi\bmod e\text{ primitive}\}\ll L^{O(1)}$ in the squared bound. Imprimitive primes dividing $d$ and removing proper prime powers cost $O(L^2)$ per modulus per row: for each exponent at least two, successive powers around $X$ are spaced $\gg\sqrt X$. For $n\le y<n+1$ the integer interval is unchanged and $J_\beta$ moves by at most 1. The resulting $D L^{O(1)}/H$ is negligible. Restore $2^{\omega(d)}$ by Cauchy using $E^*\ll HL/d$ and $\sum_{d\le D}4^{\omega(d)}/d\ll L^4$. Adding the set-aside cost proves (1).

## A2. Using the savings without a parameter loop

Take the fixed Gowers order $s\ge2$ needed by [MTW v3, Proposition 3.1](https://arxiv.org/pdf/2405.12190v3#page=6), increasing order 1 to 2 as in A001. Write $c_s>0$ for the stretched exponent of [Leng v5, Theorem 7](https://arxiv.org/pdf/2312.10772v5#page=32), and choose $6b<\min(.05,.08,c_s)$. Keep the linear prime indicator real. Use adjacent even and odd Bonferroni depths around $L^{.05}$: every squarefree sieve modulus $m$ is at most $\exp(O(L^{.15}))$, the sum of local excluded proportions is $O(\log L)$ and the elementary symmetric tail is $\le\exp(-c L^{.05}\log L)$ by the factorial bound in A001.

1. Absent zero or $q>\exp(L^{3b})$: discard the exceptional terms. The correction in Gowers norm is $\ll_s q^{-c'_s}$ by [Tao–Teräväinen, Theorem 2.5 (2.9)](https://arxiv.org/pdf/2107.02158#page=9), using this conductor bound and **not** its ineffective log-power corollary. The row-sign estimate in A001 loses a fixed power in MTW and $O(L^2)$ from normalization, so the mean absolute transfer error is $\ll\exp(-L^{2b})$. The dropped linear AP correction costs $\ll L^{O(1)} q^{-1/2}$ as in A009. The sieve comparison therefore gives the plain main term $C_z(n)\gg L^{-.1}$ with that mean error.
2. $q\le\exp(L^{3b})$: keep both corrections as in A009. Here $qm<D$, and summing over legal classes costs at most $q$ times (1) up to powers of $L$. Leng alone suffices for MTW. Freeze the nonnegative sign factors **relatively** as in A009, not by an additive log error. The positive part of $c C_{\rm corr}(n)-H^{-1}\sum_{k\le H}\Theta(n+k)\Theta(n+k^2)$ has mean $\ll\exp(-L^{5b})$ for an absolute $c>0$. The effective class-number estimate there gives
\[
 1-n^{\beta-1}\gg\min(1,L/(\sqrt q\log^2(2q)))\ge\exp(-L^{3b})
\]
for large $X$. Even squaring this lower bound, the corrected main term is at least $\exp(-3L^{3b})$.

In both cases quadratic proper prime powers cost $O(X^{-1/2} L^3)$ in mean as in A001. Apply Markov separately at half the applicable floor and remove the two log weights. This proves the stated bound.

**Mutual checks and limit.** The large-conductor transfer error cannot be compared with the smaller second-case floor; it is used only against the plain floor. The high-frequency power of $u$ stays negative even at $\sigma=1/2$; low-frequency real zeros use the integral, not $1/\rho$. Neither estimate controls a prescribed bad row.

**Milestone: 50/100 (+0).** Strict quantitative improvement inside almost-all; no effective finite reduction or pointwise prime-pair guarantee.