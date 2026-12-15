# B117: Lower the long-window degree and address every legal sign

**45/100 (+0).** B1 reduces the long-window transfer to three global differences and localizes the allowed linear frequencies. B2 gets at least $.52$ of the joint corrected scale on every legal progression in the short window, including classes suppressed in both prime coordinates, outside a sparse exceptional set. These are internal deductions, not a proof for every input.

## B1. Three global differences suffice; localize the possible linear phases

Use the full unequal ranges in [B116 (A)](pass-116.md). Say a normalized magnitude is **large** along a sequence $X\to\infty$ if it is $\ge X^{-o(1)}$. Constants and factors $X^{o(1)}$ may change between estimates; one can always pass to a subsequence. Thus to prove a uniform saving by *some* fixed power, it suffices to rule out any such sequence. We give two parts of a lower-degree replacement argument; they are not themselves a bound on the true mixed loss.

### Stop after just one concatenation

If the normalized left side of (A) there is large, then for each $v=f,g$,
$$
 \boxed{\displaystyle
  \mathbb E_{j,j'\in[M]}\|\Delta_{j-j'}v\|_{U^3(G)}^8\ge X^{-o(1)}.}       \tag{A1}
$$
The same holds on the **linear dual**
$$
 F(p)=\mathbb E_{k\in J} f(p-k)b(p+k^2-k)
$$
if $f$ is supported in $X<n\le 2X$. Indeed Cauchy makes $\mathbb E_{p\in G}|F(p)|^2$ large; substitute $\overline F$ for $g$. Here $F$ is supported on $[1,3X]$, with no cyclic convention for evaluating the displayed integer arguments.

Take the three-direction average from B116 on $[J_0]$ with $J_0=M X^{-o(1)}$. For fixed first difference $u$ apply [Kravitz–Kuca–Leng, Lemma 6.1](https://arxiv.org/pdf/2407.08636v3#page=41) just **once**, with $s=1$, $H_r=a_r[J_0], K_r=b_r[J_0]$, ambient set $G$, input $\Delta_u v$. By Jensen we retain a large average over $u,r,r'$ of three-direction boxes
$$
             K_r,\quad K_{r'},\quad H_{r'}-H_r .
$$
As in B116 discard pairs with large gcd or both coefficients small, with threshold $X^{o(1)}$ chosen to cost less than half this average. The last difference law has largest atom $X^{-1+o(1)}$. **For each fixed shift** in this direction, averaging the other two still gives a nonnegative box power of a difference function. Thus we can dominate this law by $X^{o(1)}$ times uniform measure on $G$ and restore all pairs by positivity. The two remaining laws can now be averaged **independently** in $r,r'$. Each is the law of $b_r(i-i')$ for $r\in[R]$ and $i,i'\in[J_0]$ uniform. Its zero atom is $1/J_0$; every other atom has mass $\ll X^{o(1)}/(RJ_0)$ by the divisor bound applied to the boundedly many nonzero integer lifts. Replace the two laws by uniform ones successively for the upper bound, using the same positivity with the other direction still averaged against its **full** difference law; in each replacement charge the zero atom trivially at power cost. This yields the large $U^3$-power after averaging in $u$. Extend $[J_0]$ back to $[M]$ by positivity. This proof uses divisor losses and claims a power-scale implication only.

### How close to a rational must a frequency be?

Let $A$ be one-bounded with $|A(p+d)-A(p)|\le X^{o(1)}/Q$ at a positive integer step $d=X^{o(1)}$, and $\alpha\in\mathbb R/\mathbb Z$. For **arbitrary** one-bounded $f,b$ in (A) suppose
$$
 \frac1{XM}\left|\sum_{n\in\mathbb Z,\ k\in J}
          f(n)b(n+k^2) A(n+k)e(\alpha(n+k))\right|
      \ge X^{-o(1)} .                                                 \tag{A2}
$$
Then for some $1\le l\le X^{o(1)}$,
$$
 \boxed{\displaystyle
 \|l\alpha\|\le X^{o(1)}
 \begin{cases}
      M/X,& Q=M X^{o(1)},\\
      M/Q^2,& Q=X^{q_0+o(1)},\quad 1/3\le q_0\le .47499 .
 \end{cases}}                                                        \tag{A3}
$$
In particular the successive resolution exponents, starting from $.52501$, would be $.47499,.42497,.32493$ in three applications, not $.52501$ throughout.

Partition $J$ into intervals of length $V=QX^{-o(1)}\le M$, chosen small enough that within each residue modulo $d$ freezing $A(n+k)$ to an anchor in the same interval and residue costs less than half (A2). Use intervals of comparable lengths, absorbing the final remainder. Pigeonhole a contributing interval and residue, expand the congruence into $d$ additive characters, and absorb the frozen factor and $e(\alpha n)$ into $f$. There is then a sum of size $\ge XV X^{-o(1)}$ with kernel
$$
           K(\xi)=\sum_{k\text{ in interval}} e(\xi k^2+\alpha' k),
                      \qquad \alpha'=\alpha+j/d,
$$
integrated against the Fourier transforms of the new $f$ and $b$ with opposite signs. In the second range restrict $b$ to the possible outputs for this interval, an interval of length $O(X+MV)=X^{1+o(1)}$. Parseval and Cauchy imply $|K(\xi)|\ge V X^{-o(1)}$ somewhere. Dirichlet approximation to $\xi$ with limit $V^2 X^{-o(1)}$ and the differencing estimate in [C074 after (29)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/20a098a29257cafc4477caec31572ee1f7c68292/research/factor-geometry/pass-074.md) force
$$
         \xi=a/q+\beta,\qquad q=X^{o(1)},\qquad |\beta|\le X^{o(1)}/V^2 .
$$
Indeed choose the subpower divisor of the limit larger than a sufficiently high power of $V/|K|$ times $L^2$ so that the $q\log q$ term in the squared estimate cannot dominate; this gives the claimed small denominator. Splitting into $q$ classes and summing the linear phase by parts, the modulation costs $O(1+MV|\beta|)$ in total variation per class. Hence $\|q\alpha'\|\le X^{o(1)}M/V^2$, sufficient with $l=qd$.

For the first range the preceding Parseval step alone would waste a power. Use the moving-resonance estimate of [B103](pass-103.md) on the new interval, valid with the $-k$ term in its quadratic removed (the rational Fourier coefficients still have magnitude $\le\sqrt{2/q}$). For clarity assign each $\xi$ a reduced approximant of denominator $q\le100M$ with $|\beta|\le1/(100Mq)$, and put $T=1+M^2|\beta|$. The completion error $O(\sqrt q\,L)$ costs $O(ML\sqrt{XM})$, negligible. The nearest mode has size $O(M/\sqrt{qT})$. On a dyadic group $q\asymp D,T\asymp U$ its integral divided by $XM$ is
$$
 \ll\min\{D^{-1/2}+\sqrt{D/X},\ M/\sqrt{XDU}\}.
$$
These are B103's integrated large-sieve bound and full Parseval; the former uses only spacing and the squared norm of the input, not primality. Some group must be large. Thus $D=X^{o(1)}$, $U\le (M^2/X)X^{o(1)}$. For this group if $\|q\alpha'\|>10qT/M$, first differences bound the nearest mode by $O(\sqrt q/\|q\alpha'\|)$; any large contribution from that region forces $\|q\alpha'\|\le X^{o(1)}/\sqrt X$ for some denominator by full Parseval. Otherwise directly $\|q\alpha'\|\le 10qT/M\le (M/X)X^{o(1)}$. Again take $l=qd$. No ordinary prime estimate at the resonance has been assumed.

The remaining step is to lower (A1) for $F$ to progression averages while tracking the envelopes of (A2). A large uniformity norm by itself need not be a large mean. Even such an inverse result would need to be used on the genuine arithmetic inputs, not assumed to resolve the sign on a selected row.

## B2. A lower even on adverse legal classes, with both real factors

Let $1/15<\eta\le .07$ be fixed, $H=\lfloor X^\eta\rfloor$. Keep [B113](pass-113.md)'s exact bands and [B114 (B1)](pass-114.md)'s legal means $d=d_{n,r,j}$ and $e=e_{n,r,j}$. Put $\xi=X^{\beta-1}$ when retained, zero otherwise. Except on $O_\eta(X\exp(-c_\eta L^u))$ starts, simultaneously for **every** legal $j\bmod r$ with $r\le\exp(L^{.110})$ and all intervals $I\subset(0,H]$ with $|I|\ge H\exp(-L^{.110})$, we obtain
$$
 \boxed{\displaystyle
 N_{I,r,j}(n)\ \ge\ .52\,(d-\xi e)
       \frac{|I|r}{\varphi(r)^2 L^2}\,S_{X^{.49}}^{(r)}(n).}            \tag{B}
$$
The multiplier $d-\xi e$ is the legal mean of **the product** $B(X,n+k^2)B(X,n+k)$, strictly positive even if both signs are constantly positive. No free conductor coordinate is required. This does not remove the exceptional starts.

### Which sign requires a new minorant?

As in B114, first fix a legal linear lift $t$ modulo $m_0=[w,r]$, so in the retained case $\sigma=\chi(t)$ is fixed. Before inserting the quadratic factor we need a long restricted coefficient
$$
 L(W_0 b+\sigma W_0(b\chi))\ge (.522-o(1))(1-\sigma\xi).
$$
In the inactive case use just $LW_0 b$. Use [B116](pass-116.md)'s $z=X^{.143}$, accepted triple and four-prime shapes. Its proof includes $\eta=.07$ by choosing $.93<\theta<14/15$. For its original minorant the total limiting debit is $\le .430253$ and the even debit $\le .015596885738+5(.000032498430)<.01576$. By [B115 (B2)](pass-115.md), the odd shapes have multiplier $1-\sigma\xi$ and the even shapes $1+\sigma\xi$. Thus when $\sigma=-1$, or when $\delta=1-\xi\ge.4$, the even price is magnified by at most four, giving at least $1-.430253-3(.01576)>.522$. All relative errors are harmless there. Only $\sigma=+1,\ 0<\delta<.4$ remains.

### Truncate by the actual square root and mark the split primes

In this remaining case use zero off squarefree $z$-rough $m$. On that support take
$$
 b_+(m)=\sum_{l\mid m,\ l\le\sqrt m}\mu(l)
   -\tfrac32\sum_{\substack{p,q\ {\rm distinct\ primes}\\pq\mid m,\ pq\le\sqrt m}}
                     \mathbf1_{\chi(p)=+1},
$$
with **ordered** pairs. Override this formula by zero on the accepted triple and four-factor shapes of B116. The resulting weight minorizes the prime indicator on $\chi(m)=+1$; it need not do so on the other sign.

Indeed there are at most six factors. The Möbius sum is one at a prime, zero for even orders $j\ge2$ by pairing complementary divisors, and for triples is $-2$ when the largest prime is below $\sqrt m$, zero otherwise. At order five every single prime is below $\sqrt m$ since $4(.143)>.5$. If $t_*$ pairs exceed $\sqrt m$, then $t_*\le4$: such pairs intersect pairwise and hence form a star or a triangle. Exactly $t_*$ triples are below $\sqrt m$, so the Möbius sum is $6-2t_*$. Since the product has sign $+1$ and odd order, some prime has sign $+1$. That prime has at least $4-t_*$ eligible companions. Subtracting $\tfrac32(4-t_*)$ suffices.

### Verify the moving cutoff and the marked terms

Use [B113 (B)](pass-113.md)'s comparison **only for moduli divisible by $w$** and with [B114](pass-114.md)'s interval list, using B115's inward mesh. Here are the additional details for $b_+$.

* Before overriding accepted shapes, each new term has the form $a(m)\sum_{l\mid m,\ l\le R}c_l$, with $a$ the rough indicator and bounded coefficients supported on rough $l$. For the mark, $l=pq$ receives both label choices. At any fixed $R\ll\sqrt X$ this is precisely [B108](pass-108.md)'s assembly with $l$ in place of the original mark: factor $m=lv$, sieve $v$, group $l$ times the small sieve divisor in the free-integer rule or $l$ times the complementary integer in the least-factor rule. Coefficients remain divisor bounded, and $\sum_{l\le R}|c_l|/l\ll L$ suffices in both discarded-error bounds. Repeated factors can be discarded at either width as in B116.
* Take a grid in $[\sqrt X,2\sqrt X]$ of ratio $1+\rho$, $\rho=\exp(-L^{.149})$. Round $\sqrt n$ to this grid. For both widths all $m$ in the support have $\sqrt m$ within relative $O(\rho)$ of the rounded endpoint. A bounding band of divisors there costs $O(\rho+X^{-1/2}\lambda_0^{-1})$ times the affine weight supremum in the unrestricted long mean: sum the number of multiples of each such divisor separately. At short width use the same comparison for this positive rough divisor band, then sum over the units modulo $w$. The summed additive errors still save $\exp(-L^{.151})$ up to constants. Thus these boundary losses beat $\exp(-L^{.148})$, even after the wheel unions below since $v=.145$.
* To override the accepted products use the labeled-tuple argument of B116. Split every prime interval additionally at ratio $1+\rho$, so comparisons to the square root for single or pair products are fixed by representatives up to the same divisor-band error. For the mark use $(1+\chi(p))/2$; the extra prime twist only multiplies a character by $\chi$ with $w$ dividing the tested modulus. Thus all three grouped polynomials still satisfy the required high-frequency estimates. The grid and extra subdivisions cost $\exp(O(L^{.149}))$ boxes, within B113's budgets. The long class evaluation there remains valid: for fixed preceding primes and fixed class modulo a multiple of $w$, the last prime's sign is determined, so the exact unrestricted coefficient on that sign is $W_0 b_++W_0(b_+\chi)$ for sign $+1$ after extracting $1/\varphi(q)$ at modulus $q$. Equivalently use unrestricted and $\chi$-twisted sums on the same shapes. Only unrestricted reciprocal masses are needed to sum the endpoint errors. This uses no assertion of short-interval independence.

### Pay the signed shape price relative to the attenuated prime

Replace the long prime measures one at a time as in B115 (B2), **before** taking simplex limits. The absolute replacement errors there still beat $\exp(-L^{.3})$, hence are $o(\delta/L)$ by B113. At product $m\asymp X$, the odd multiplier is $1-m^{\beta-1}=(1+O(1/L))\delta$. For a marked $p$ of exponent $x=\log_Xp$, on an order-$j$ shape the joint multiplier for the mark and $1+\chi(m)$ is
$$
 \tfrac12(1-p^{\beta-1})(1+(-1)^{j-1}(m/p)^{\beta-1}).
$$
This follows by expanding the two sign indicators, using $\chi(p)^2=1$. Since $-\log(1-\delta)/\delta<1.28$, the first factor before halving is at most $1.28 x\delta$. The second factor after halving is at most one, and at most $.2+o(1)$ for **even** orders. All subsequent shape clipping is now at bounded cost **after dividing by $\delta$**.

An omitted triple with largest exponent $>.5$ pays at most $1.92(x_1+x_2)\le .96$ on its only eligible pair (including both orders); otherwise it pays two with no mark. So the B116 triple price suffices. At each remaining order $j$, summing the marked exponents over ordered pairs costs at most $j-1$ in the limit. The omitted four-factor integral is at most half B116's four-factor debit upper; the five-factor Möbius part costs at most two by $t_*\le4$. Thus in units of $\delta$ the limiting lower is at least
$$
 1-.382010429127-.2(1.92)3(.015596885738)/2
      -(2+4(1.92))(.008120650531)-.2(1.92)5(.000032498430)>.530 .
$$

### A one-sided bracket whose absolute error also contains a split mark

B114's absolute rough bracket alone would not suffice relative to $\delta$. On the sign $+1$ lift use
$$
 A_+(m)=a(m)\sum_{\substack{z\le p\le\sqrt{3X}\\p\mid m}}\mathbf1_{\chi(p)=+1}.
$$
Then $b_+\ge-12 A_+$ there: an even-order loss comes only from marks, and a negative odd Möbius term requires a split prime below $\sqrt m$ (all factors below it on a losing triple or on order five). Each such prime has at most five companions. The comparison for $A_+$ is the bounded fixed mark rule above. Its long coefficient $W_0 A_++W_0(A_+\chi)$ is $O(\delta/L)$ by the same marked estimate and $\sum x_i=1$ in each shape.

Use the **lower** Bonferroni polynomial $U-E$ from B114 on the wheel outside $m_0$, with survival $I'$ and $0\le I'-(U-E)\le E$. On this lift
$$
             b_+ I'\ge b_+(U-E)-12 A_+ E.
$$
The degree-$J$ density is negligible relative to the wheel product as in B114. The new bracket error is therefore negligible **also relative to $\delta$**. All additive losses fit since $\delta\gg\exp(-O(L^{.135}))$. Summing the lift bounds with their nonnegative quadratic factors gives exactly $d-\xi e$ in the main scale. This is at least $\delta^2$ in the active case; $u=.140>.135$ there, so B114's genuine quadratic transfer, inward rounding as in B115 and CRT product tail give (B) with room.

**Mutual checks.** B2 checked KKL Lemma 6.1 with a single direction, the successive positive-law replacements, both kernel estimates and the resolution exponents. B1 checked complementary pairing and the intersecting-pair cases, the moving cutoff and grouped mark, the joint real-sign factors, both numerical bounds, and the lower bracket on each lifted class. Signed: sun_r22_b1 and sun_r22_b2.
