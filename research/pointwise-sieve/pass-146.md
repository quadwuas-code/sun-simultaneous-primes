# B146: The actual hidden-cofactor split and a conditional test for untruncated parity

**R28. Team B 45/100 (+0).** The six-factor identity is exact, but its signed terms are unpriced. A sufficiently close real zero would impose a split-prime restriction for the proposed reflected parity law. Neither that zero nor such a restriction is asserted.

## B1. The exact signed split on the actual list, and a failed variable cutoff

Take [handoff 145](handoff-145.md)'s [B033](pass-033.md) starts **without deleting any exceptional start**. First use every squarefree rough $Q$ on a prime-$P$ row, with no restriction on the number of factors. Let $L$ be the complete list of its factors of exponent $x=\log_n q\le .5$, $j=|L|$, $R=Q/\prod_{q\in L}q$, $U=\log_n R$ and $b=.499$. Test the original pair and triple conditions on $L$. For $j=3,4,5$ require $U>(6-j)/2$; for $j=6$ require $R=1$. On rows passing these tests set
$$
 h_j=\left(7-j-U/b-\sum_{q\in L}(x/b-1)_+\right)_+ ,
$$
and zero otherwise, in particular on other list sizes. Put $H_j=\sum h_j$, $D_j=\sum h_j\mu(R)$ and $Z_3=\sum h_3 1_{R\ {\rm prime}}$. These are sums on the **same physical rows**, not products of separate averages. Then eventually on every start
$$
 \boxed{\displaystyle\sum_{C_6(Y)}w_6=
 H_6+H_5+\tfrac12(H_4+D_4)+\tfrac12(H_3-D_3)-Z_3 .}                 \tag{1}
$$
The far target is equivalently the single limsup of the right side divided by $W_Y$ being at most $.072$: the difference from the far sum costs $O((\xi+1/\log n)W_Y)$ by [handoff 140](handoff-140.md), before taking $\xi\downarrow0$.

Indeed $P$ prime forces $k<n$, hence $Q<n^2$ and at most three hidden factors. For $h_j>0$, $j<6$, the residual satisfies $(6-j)/2<U<(7-j)b$, so its number of factors is between one and $6-j$. The five-visible case is forced, the four-visible case needs even residual order, and the three-visible case needs odd order **minus the singleton**. Each hidden factor costs exactly $x/b-1$ when computing $w_6$. For a positive six-factor weight each individual exponent is below $2b$, and each pair sum below $3b$, giving the required five- and four-factor inequalities since $\log_n Q=2+o(1)$. The smaller product tests involving a hidden factor hold automatically. This proves (1); in particular a signed estimate can keep the prime credit $Z_3$, rather than paying both odd orders as triples. Also $0\le\sum H_j-\sum_{C_6(Y)}w_6\le|\mathcal U_5(Y)|$: all discarded competitors have at most five factors and weight at most one. No cancellation of these signed sums is assumed.

### Why the specific B145 split cannot be reused

In [B143](pass-143.md)'s flat model mark three visible exponents with sum $t<.5$ and a hidden $x=.5+S z$, $S=.5-t>0$. Sift the remaining two at $v=.5$. If $q$ is the density of the three-visible, three-hidden stratum relative to unordered visible harmonic measure and $f(z)$ the marginal density of a uniformly chosen hidden coordinate after scaling, the constraint necessarily gives
$$
            3q\,x(1-z)f(z)\le .24 .                                \tag{2}
$$
Indeed the fourth mark contributes $3x f(z)/S$ in harmonic units and the cap is $.24/(S(1-z))$. Use the ordered-by-type disintegration: among four marks exactly one is above $.5$, so the unordered factorial becomes $1/3!$ on both sides.

In [B145](pass-145.md) take every visible exponent in $(.150,.155)$ and $1/6<z<.20$. They qualify for the exception; here $f=3$, $q\ge .87(.105)$ since the parent hidden density is at least $(1+\log(2U-1))/U>1$ for $U=1.5+S$ in this range. Thus the left side exceeds $9(.87)(.105)(.5)(.8)>.328$, a violation on a positive-measure box. This rules out **that construction** at variable cutoffs, not a new distribution with the same low list. It is not an arithmetic upper on (1). The nearly-square signed divisor pairing in [C144](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9a6dace6685f99a94b8a8aaaf42e21823a978256/research/factor-geometry/pass-144.md) does not supply $\mu(R)$ against these actual gated rows; [A145](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c863cacc8320711d9935ac059d59aa2a01c658ab/research/almost-all/pass-145.md)'s count allows exceptional starts.

## B2. A necessary split-prime test for full reflected parity

Here is a **conditional obstruction**, not an assertion that such a conductor or such a bias exists. In [B125 (B)](pass-125.md)'s short shell, keep any fixed $.0435<\eta\le .053$. Suppose along some sequence there is a primitive real character $\chi$ of conductor
$$
 w\le \exp(\tfrac12 L^{.110}),\qquad
 \Delta=(1-\beta)L\le L^{-7},\qquad L=\log X ,
$$
with real zero $\beta$. This is the active [B113](pass-113.md) band. Put $z=L^{.107}$, $r=[w,\prod_{p\le z}p]$, and take **one original legal test** $I=(0,H]$, $j=0\bmod r$ on
$$
 \mathcal A=\{X<n\le2X:(n,r)=1,\ \chi(n)=-1\}.
$$
Write $M=n-k$, $I_p=1_{p\mid M}$, $\varepsilon(M)$ for [handoff 145](handoff-145.md)'s sign with **no cutoff**. On these hits $\varepsilon(M)=(-1)^{\omega(M)}$: $M$ is coprime to $r$, and any prime of $M$ dividing $n$ or $n+1$ would divide the larger prime $P=n+k$ or $Q=n+k^2$ respectively. Let $y,T$ be as in [B145](pass-145.md). Separate split primes by
$$
 S_-=\sum_{\substack{z<p\le y\\\chi(p)=1}} I_p,\qquad
 B_-=\sum_{\substack{z<p\le y\\\chi(p)=1}}\frac1p,\qquad
 B_+=\sum_{\substack{y<p\le T\\\chi(p)=1}}\frac1p .
$$
Then on all but $O_\eta(X/L^3)$ starts of $\mathcal A$, **with the true hit denominator**,
$$
 \boxed{\displaystyle
 \mathbb E_N\varepsilon(M)=-e^{-2B_+}\mathbb E_N(-1)^{S_-}+o(1),\qquad
 \mathbb E_N(-1)^{S_-}\ge1-132B_--o(1).}                           \tag{B}
$$
In particular the council target would force $\liminf B_-\ge1/132$ on **every** such sequence with bounded $B_+$. If $B_-+B_+\to0$ the full sign averages $-1+o(1)$ on almost all of $\mathcal A$, despite B145's truncated parity tending to zero there. Neither extra split-prime condition is assumed known.

Indeed $r y^2\le\exp(L^{.110})$ eventually by the prime number theorem and $\log y=L^{o(1)}$. Uniform units project uniformly to units modulo $w$, so $|\mathcal A|\sim X\varphi(r)/(2r)\gg X/\log L$ by Mertens (primes above $L$ in $r$ cost $o(1)$ in reciprocal sum). Both prime outputs have negative sign; the real mean in [B117 (B)](pass-117.md) is $(1+X^{\beta-1})^2$. Thus $N\ge .10 U_*\gg H/(rL^3)$ by B125 and the elementary product lower $S_{X^{.49}}^{(r)}\gg1/L$, using $\nu_p\le3$ away from the small primes. Each pin $p^e\mid M$ for $p\nmid r$, $r p^e\le\exp(L^{.110})$, is impossible or costs
$$
                 \mathbb P_N(p^e\mid M)\le
                     \frac{66}{p^{e-1}(p-\nu_p(n))}.
$$
Indeed there is one extended offset class; the joint real mean is unchanged and the quotient of B117's local scales is exactly this fraction without the 66. Summing at $e=1$ gives the second inequality in (B) by the union bound, since $\sum_{p>z}p^{-2}=o(1)$. Summing at $e=2$ for $z<p\le L^8$ costs $o(1)$.

By [Tao-Teravainen, Proposition 3.5 (3.22)](https://arxiv.org/pdf/2109.06291#page=17) with quality $((1-\beta)\log w)^{-1}$ and $T>w$, the reciprocal mass of split primes in $(T,2X]$ is $\ll\Delta$. For each fixed $k$ the number of starts with such a divisor of $M$, or with a square divisor $p^2$ for $p>L^8$, is $\ll X(\Delta+L^{-8})$: count **all** multiples through $2X$ before imposing the row and hit conditions. Summing over $k\equiv0\bmod r$ and discarding starts with more than $H/(rL^4)$ such offsets costs $O(X/L^3)$ starts. This loses the original exception rate, but cannot erase $\mathcal A$.

On the remaining hits outside these debits $M$ is squarefree with $\chi(M)=-1$, hence its sign equals minus the parity of the split primes through $T$. B145's total variation factors out precisely the part above $y$, giving the multiplier $\prod(1-2/(p-\nu_p(n)))$ on the free split primes in that range. This equals $e^{-2B_+}+o(1)$ uniformly, since the primes dividing $n(n+1)$ above $y$ have reciprocal sum $O(L/y)$ and no split prime above $y$ divides $r$: any such divisor of $r$ would divide $w$ and have $\chi(p)=0$. This proves (B). We did not assume independence of the low primes or apply the unsuppressed denominator on positive real classes. This is an internal deduction using B145's preprint input, not the desired general cancellation or a failure of Sun.

**Mutual checks.** B2 checked the residual orders, the prime subtraction, the four subset restrictions and the mixed-cutoff factorials. B1 checked the legal lifts, square and large-split debits, the exceptional budget and the remaining low-vector term. Internal checks only. Signed: sun_r28_b1 and sun_r28_b2.
