# B130: Three successes on common starts and an empirical Gaussian on genuine short hits

**45/100 (+0).** Each interval of length at least X divided by a fixed log power has a positive fraction of starts clearing all three losses, not necessarily the same offset. The reflected Gaussian now holds with both primes genuine for preselected tests and a smaller simultaneous range. At the widest simultaneous scope only an upper slice is known to be Gaussian, with weaker exception control. Neither result rules out a single unresolved start.

## B1. Three successes on the same rows in every logarithmically short interval

Fix $A>0$, $L=\log X$, a full high-half cell $c$ (one specified odd $P\bmod8$), and **any** interval $I=(N,N+H]\subset(X,2X]$, $H\ge X/L^A$. For some $\epsilon>0$, at least $\epsilon H$ starts in $I$ satisfy **all** of
$$
 \begin{gathered}
 \lambda_n>.18,\quad \text{neither B100 exclusion},\\
 \boxed{\ \mathcal L_c[F_0]-.006\,\mathcal L_c[R_0]>\epsilon,\qquad
          \mathcal L_c[G_c]+.059 Z_c>\epsilon,\qquad D_n=0\ },\\
             n\notin E,\qquad \omega_n=0,\qquad Z_n\ge1/2 .             \tag{A}
 \end{gathered}
$$
Here $\lambda_n$ is [B023](pass-023.md)'s, the full-cell normalization is [B101](pass-101.md)'s and the three losses are precisely the [125 handoff](handoff-125.md)'s. On these starts one can require at least
$$
         \epsilon\, X/L^2,\qquad
         \epsilon\,\lfloor X^{.07}\rfloor/L^2,\qquad
         \epsilon\,M/L^2
$$
actual pairs in the specified high cell, the prefix and the long window respectively. The starts may depend on $c$; the offsets in the three windows are **different**. This uses [B129](pass-129.md)'s GMMP preprint input. It neither removes the remaining starts nor bounds their total mixed loss by $o(1)$.

### A signed lower needs both interior and boundary estimates

Keep $R(Q),A(Q)$ of B129, with the letter $A$ alone denoting the interval exponent. Over the complete region
$$
    N<P-k\le N+H,\qquad (P-k)/2<k\le P-k,\qquad
                 P\equiv c\bmod8\ \text{prime}
$$
we have
$$
             \sum(A(Q)-.006R(Q))\gg HX/L^2.                             \tag{A1}
$$

To see this, first use [A128](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4c1f7cb11793a6265ebe7fe577f476e727898a01/research/almost-all/pass-128.md)'s integer upper square through $X^{.000001}$ on any rectangle in $P,k$ of sides $U_1,U_2\le5X$ in this range. The number of sites with $P$ prime, $Q$ rough above $X^{.0464}$ is
$$
                 \ll U_1U_2/L^2+X^{1.01}
$$
with an absolute constant. Indeed $P$ and $P+k(k-1)$ vanish with union density $2/p-2/p^2$ at each tested prime, and the error per intersection at modulus $d$ is $O(dX+d^2)$ by counting unit boxes of side $d$. Only the physical sites need have large $P$; outer boxes can count every site surviving the square.

Tile the plane by squares of side $U=H/J$, $J>100$ a sufficiently large **fixed** integer. The boundary squares number $O(X/U)$ since the region in $P,k$ has boundedly many line segments of total length $O(X)$. Their total area is $O(XU)$. The full interior squares have area at least $HX/3$ for large $J$ by the unit Jacobian from $n,k$ and the area $\int_N^{N+H}n\,dn/2$. Use B129 (A) on each interior square, with exponent $A+1$ and a fixed smooth $0\le\psi\le1$ equal to one on $[\zeta,1-\zeta]$, $0<\zeta<.1$. Its $\mathcal M\ge.1 U^2/L^2$ eventually by the prime number theorem in the fixed class. Therefore the retained interior mass is at least $.0005 HX/L^2$. The omitted strips have total area $O(\zeta HX)$, and $|A(Q)-.006R(Q)|\le2R(Q)$. The rectangle bound prices all strips and boundary squares by
$$
            O((\zeta+J^{-1})HX/L^2)+o(HX/L^2)
$$
with an absolute constant in the first term since there are only logarithmically many boxes up to a fixed power. Choose $J$ large, $\zeta$ small and then the B129 parameters. This proves (A1). The sum of $R(Q)$ on the same region is $O(HX/L^2)$ by the same covering. Thus one may insert $\log P\log Q=(2+O(1/L))L^2$ in (A1), gaining the factor $2L^2$ up to $O(HX/L)$ additive error.

### Restore the actual deficit on many starts

Let $Y_n=\mathcal L_c[F_0]-.006\mathcal L_c[R_0]$. By B101's factor $8/n$, (A1) with logarithms gives $\sum_{n\in I}(n/X)Y_n\gg H$. Also
$$
                \sum_{n\in I}(Y_n)_+^2\ll H .
$$
In fact $(Y_n)_+\ll(L^2/X)N_c(n)$ for the actual high-cell count since every composite coefficient is nonpositive. For $\sum N_c^2$ apply A128's four-graph upper square to $n\in I$, $1\le k,k'\le2X$. The local cost is $4/p+O(p^{-2})$ and each intersection error is $O(dX^2)$ for $d\le X^{.001}$, giving $\ll HX^2/L^4$ including coincidences. Discard rows with $Y_n$ below a small positive constant and apply Cauchy. This gives $Y_n\gg1$ and $N_c(n)\gg X/L^2$ on a fixed positive fraction.

By [B096 (1)](pass-096.md) and [B100](pass-100.md)'s $s_c\le4.01$ budget, on these rows
$$
 \mathcal L_c[G_c]+.059Z_c
 >Y_n+.006\,\mathcal L_c[R_0]-.00253 Z_c
 \ge Y_n+\big(.006(1.994)-.00253(4.01)\big)L V_D>Y_n .
$$
This is a margin for the original raw comparison, not merely many hits before the negative terms. One such cell suffices for the minimum defining $D_n$. Conversely $D_n>0$ forces $\mathcal L_c[F_0]/\mathcal L_c[R_0]<.00253(4.01)/1.994<.0051$ for **each** of the four cells.

### Intersect large sets only where the errors allow

* [A128](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4c1f7cb11793a6265ebe7fe577f476e727898a01/research/almost-all/pass-128.md) gives $\lambda_n>.18$ off $O(X^{.70})$ starts. The other B100 alternative is confined to at most one squarefree kernel by the common zero-free strip of [B119](pass-119.md)'s McCurley argument through conductor $8X$: $.00016/\log n<1/(50\log(8X))$. Indeed the primitive character for $-n$ determines its squarefree kernel. This discards $O(\sqrt X)$ more starts.
* In [B113](pass-113.md) the short $d_n\ge1/2$ unless the retained conductor $w$ divides $24n$. Such starts number $O(H/w+1)=o(H)$ when present, since any retained conductor tends to infinity. Also $S_{X^{.49}}(n)\gg1$ off an arbitrarily small fixed fraction in $I$, by [B126](pass-126.md)'s second moment with no progression and period rounding $O(X^{.003}/H)$. With $h=\lfloor X^{.07}\rfloor$, [B115](pass-115.md) gives $N(n)\ge.106d_n S_{X^{.49}}(n)h/L^2$ off $o(H)$ starts; B113's summed error and Markov give $|N(n)-T_n|\le.002d_n S_{X^{.49}}(n)h/L^2$ there after another $o(H)$ removal. Thus both counts clear $a_n$, forcing $\omega_n=0$, and $N(n)$ clears the threshold for $E$.
* By [B125](pass-125.md)'s power comparison $Z_n\ge1/2$ except on $o(H)$ starts. By [C130 (124)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0169ea35e44711e72c132bfa5823fbcd753224e0/research/factor-geometry/pass-130.md) the genuine long count is $\gg M/L^2$ except on an arbitrarily small fixed fraction, since $H/(ML)\to\infty$. For any fixed slopes, accuracy and moment order in (124) one may keep its joint Gaussian conclusion too.

Choose the two small fractions to leave at least half the high-cell fraction. This proves (A). A separate positive fraction from the middle third does **not** automatically intersect these rows.

## B2. An actual-hit-normalized short Gaussian law, with a choice of scope

Keep [B125 (B)](pass-125.md), in particular every fixed $.0435<\eta\le.053$, both real bands and its exact free set $\mathcal P$ with top cutoff $T=\exp(L^{.119})$. Use the **uniform probability on the genuine simultaneous hits** $N=N_{I,r,j}(n)$, not $1/U_*$ per hit. We obtain the following internal deduction, using in particular [B127](pass-127.md)'s multiplier preprint.

Take any prescribed function
$$
       (\log L)^2\le b_0\le L^{.110},\qquad y=\exp(40b_0).
$$
Allow simultaneously both families:

* **all** legal $r\le\exp(b_0)$, all offset classes and all intervals of length at least $H\exp(-b_0)$;
* any list of at most $\exp(b_0)$ triples $(r,j,I)$ prescribed before seeing the start, in B125's **full** ranges, used where legal.

Outside $O_\eta(X\exp(-b_0))$ starts, for $\log b_0=o(\log L)$, the **original** B125 statistic satisfies
$$
 \boxed{\quad
    \frac{\#\{k\text{ counted in }N: Z_k\in J_0\}}{N}
                        =\Gamma(J_0)+o(1) .\quad}                     \tag{B}
$$
Here $J_0$ is any fixed real interval and $\Gamma$ standard Gaussian probability. In particular one may preselect even a class and an interval at both extremes of B125's range. Its previous two constants are gone.

There is a second option with no $o(\log L)$ restriction on $\log b_0$. Split $\mathcal P$ into $p>y$ and $p\le y$ and denote the two standardized counts by $Z_+,Z_-$, using their **own** means $\mu_+,\mu_-$, always with parameters $1/(p-\nu_p(n))$ and square-root-of-mean denominators. For all fixed integers $s,t\ge0$, writing $\mathbb E_N$ for the above probability and $g_s$ for a Gaussian moment,
$$
 \boxed{\quad
  \mathbb E_N Z_+^s Z_-^t
                 =g_s\,\mathbb E_N Z_-^t+o_{s,t}(1).\quad}            \tag{B1}
$$
Thus the upper slice is Gaussian and independent of the lower one in every subsequential limit. At $b_0=L^{.110}$ this covers **every** B125 test simultaneously, but $\mu_+\sim .009\log L$ out of $\mu\sim .119\log L$. We do not get the full statistic in that scope or B125's original stretched-exponential exception rate.

### A telescope at the natural share of a column

Use [B129 (B)](pass-129.md). Fix moment orders and put $I_p=1_{k\equiv n\bmod p}$. Expand the raw powers of both counts and collapse repetitions by $I_p^j=I_p$ for $j\ge1$. In each monomial replace the distinct high indicators one at a time by $1/p$. For the resulting difference keep one $I_p-1/p$; denote by $d$ the product of the other still-present distinct indicators (including all low indicators), and by $e$ the product of the already replaced ones. The price is $1/e$, and the remaining indicator restriction is $k=n\bmod d$. For fixed $d,e$ the multiplicities are bounded in terms of the orders, and we may sum the absolute errors over **all** allowed $p$ by B129. Eligibility and telescope ordering may depend on the start since this removes terms from a nonnegative error sum. The same estimates apply to the centered, standardized polynomials by multiplying by $L^{O_{s,t}(1)}$; both means tend uniformly to infinity, by Mertens and splitting divisors of $2rwn(n+1)$ at $L$. Indeed the loss from excluded primes up to $L$ is at most $\log\log L+O(1)$ and above $L$ it is $O(1)$, so $\mu_-\ge\log\log L-O(1)$ even at the minimum $b_0$.

Here are the normalization details. Write $m_0=[w,r]$, $m=m_0 d$, where $(d,m_0)=1$. All such $mT\le W$ eventually. For each $a=n\bmod m$ fix a legal offset lift $b'$ modulo $m_0$ of $j\bmod r$. There is **one** extension $b$ modulo $m$ with $b\equiv a\bmod d$. Discarding starts with $d$ ineligible is harmless. Put
$$
  \mathcal D(a)=\mathbb E_{b'} B_{a+b'} B_{a+(b')^2}
$$
over legal lifts before extension, exactly the real mean $d_{n,r,j}-\xi e_{n,r,j}$ of B118. Then
$$
      \sum_{b'}\frac{B_{a+b}B_{a+b^2}}m\le
                  \frac{\mathcal D(a)}{rd},\qquad
      U_*\gg L^{-O(1)}\,|I|\mathcal D(a)/r.                          \tag{B2}
$$
The second inequality uses the elementary product lower. In particular this normalization is constant up to the indicated bounds on each such start class, even if the mean is suppressed.

For a preselected interval add B129's bound multiplied by $h/m$ over its full offset blocks, first for this start class, then over the lifts by (B2). After dividing by $U_*$ the average over good starts (zero on discarded starts), relative to the full cell size, costs at most
$$
                         \frac{L^{O_{s,t}(1)}}{de\sqrt y}.
$$
Indeed the block lengths sum to at most $|I|$; average over the $m$ possible start classes with their actual frequencies, **not** a sum of $m$ copies of the estimate. For a supremum over arbitrary intervals in the first family use all blocks and the minimum length, losing at most $\exp(b_0)$. This use of blockwise absolute values is **only after** B127's full-interval replacement. For that replacement, freezing and partial-block errors together, even the total absolute cost over all terms and lifts for a given test is $O(H W^{-2+o(1)})=o(U_* W^{-1})$ pointwise: there are $W^{o(1)}$ terms, and B127 is already maximal.

Now $\sum_{d,e}1/(de)\le(1+\log L)^{O_{s,t}(1)}$ by Mertens and the fixed number of distinct factors. Thus the normalized error in each moment has mean, after summing both test families and taking the indicated interval suprema,
$$
            \ll L^{O_{s,t}(1)}\exp(3b_0)y^{-1/2}+W^{-1+o(1)} .
$$
Markov at $\exp(-2b_0)$ leaves fewer than $O(X\exp(-2b_0))$ additional starts. The change of high parameters from $1/p$ to $1/(p-\nu_p)$ costs $O(1/y)$ in their sum, hence $O_{s,t}(L^{O_{s,t}(1)}/y)$ for the normalized moments by expansion and the physical $O(L)$ bound on counts. By B125, $N\asymp U_*$. This proves agreement to $o(1)$ in every displayed mixed moment with **independent** high Bernoulli variables, independent also of the actual low marks.

### What can be discarded

B125's polynomial-square upper works unchanged on $Z_-$ alone: the same product moduli occur and the same common coefficients recombine; the sum of absolute coefficients weighted by CRT densities is still $(1+\log L)^{O_t(1)}$. The standardized independent low moments converge by pairing, so every fixed actual even low moment is bounded, with limsup at most $66$ times the Gaussian moment. Similarly the independent high moments converge since
$$
 \mu_+=.119\log L-\log(40b_0)+o(1),\qquad
 \mu_-=\log(40b_0)+O(\log\log L).
$$
For the first formula the primes above $y$ excluded by the fixed integers have reciprocal sum $O(L/y)$. This proves (B1), taking a slowly increasing finite list of moment orders for a common exceptional set. Tightness and uniform integrability follow from the even bounds. Each limiting marginal has finite exponential moments of all orders by the $\cosh$ series, so the joint moments identify the independent product by Cauchy and power series.

Finally $Z_k=(\sqrt{\mu_+}Z_++\sqrt{\mu_-}Z_-)/\sqrt\mu$. When $\log b_0=o(\log L)$, the second term tends to zero in mean square and the first has the standard Gaussian limit. This gives (B), uniformly by the subsequence argument. Neither conclusion supplies hits on a prescribed exceptional start. Compare [A125](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c178d6a4e10a27ce5484998336b2ec3f41d87a09/research/almost-all/pass-125.md): this shorter-window result still concerns a **truncated** count.

**Mutual checks.** B2 checked the box and edge losses, high-cell normalization and constants, common exceptions, and same-start intersection. B1 checked the centered telescope, progression lift and suppression, absolute and maximal errors, high/low parameters, joint moments and scope. Signed: sun_r24_b1 and sun_r24_b2.
