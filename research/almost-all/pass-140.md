# A140: A larger Gaussian obstruction and the full Sun-interval asymptotic

## A1. Move the four-corner obstruction above the .24 norm scale

Keep **exactly** [A139](pass-139.md)'s centered $h(P)$, so the linear order test is two through five above $.08325$, and the centering floor is $\sigma=.042$. Change only the **auxiliary** Gaussian annuli: use
$$
      \tfrac12Y^{.24}\le D\le 2\sqrt Y,\qquad
      \tau=.0005,\qquad P^-(N(a)),P^-(N(b))\ge Y^\tau
$$
with the same dyadic norm ranges. Write $\widetilde B_D$ for A139's $L^8/Y^2$ four-corner sum on these annuli. Then
$$
 \boxed{\quad 0\le\widetilde B_D\ll1,\qquad
   \liminf(.94R+.06W)<-.2757
     \quad\Longrightarrow\quad
        \limsup\frac1L\sum_D\widetilde B_D>0.\quad}                   \tag{1}
$$
Both Gaussian norms must now have size $\gg Y^{.24}$ in the box test. Their prime-factor floors differ from A139, so this **does not** delete terms from the previous nonnegative trace without payment. The original signed quantities, the two screens and $M_5$ do not change. Proving $\sum_D\widetilde B_D=o(L)$ would suffice; the remaining four-corner cancellation is open.

### The short linear forms can be centered even on the reverse transfer

Write $\langle f\rangle=(L^2/\mathcal N)\sum_{\rm box} f$, with $z=k+ir,\ Q=N(z),\ P=P(z)$. By [A136](pass-136.md) failure as in (1) forces $R<-.1637$ on a subsequence. By [A132 (2)](pass-132.md), on genuine norm primes the linear $E$ mass is $A-R+o(1)$. On those same norm primes, [A066 (2)](pass-066.md)'s level $.333$ bounds the linear $\sigma$-rough mass by $V_\sigma+.00008+o(1)$ using A139's delay replay. Hence on this subsequence
$$
                 \langle h(P)1_{\{Q\ {\rm prime}\}}\rangle>.163 .
$$
This is a signed sum, not an assertion that the prime pairs themselves are plentiful.

On the reverse side we need [A132](pass-132.md)'s norm-divisor distribution at level $.2499$ with **either** linear population in $h$. For $E$ this is exactly that pass. For all $\sigma$-rough linear arguments sum over the prime and orders two through 23. Use [A067 (2)](pass-067.md) on the prime (equivalently remove its log by partial summation or a $1+O(1/L)$ squeeze on the positive sieved masses). On higher orders use A132 with its short exponent threshold decreased to $.04$. The least slot below $.375$ has lower bound $.042$, the changed conductor bound is $.960$ and the zero-mode exponent is at most $-.042/2+.2499\epsilon$ as in [A138](pass-138.md). Only two slots can both be above $.375$, and the original two-slot expansion then applies. Thus both populations use the same conditional law $g_*$; their limiting single-coordinate masses before the norm sieve are $A,V_\sigma$ in units $\operatorname{area}(\mathrm{box})/L$, not yet the $L^2/\mathcal N$-normalized two-coordinate masses.

### A signed pre-sieve, leaving only long products

Let $\mathcal P$ be the primes in $[Y^\tau,Y^{.24})$. On $Y^\tau$-rough norms expand
$$
 1_{\{P^-(Q)\ge Y^{.24}\}}
  =\sum_{j=0}^{2000}\frac{(-1)^j}{j!}
    \sum_{\substack{p_1,\ldots,p_j\in\mathcal P\ {\rm distinct}\\
                     p_1\cdots p_j\mid Q}}1.
$$
The upper limit follows from $Q\le3Y$ for sufficiently large $Y$. Partition each exponent interval into fixed bins of width $\le .00000025$. In a tuple of bins call the term short if the sum of the lower edges is $<.24$, including $j=0$. Every short product $d$ is $\le Y^{.2405}$.

The **total absolute cost after centering each short bin tuple** in the preceding expansion, in $\langle\cdot\rangle$ against $h$, is at most $.00001+o(1)$. Here is the payment. On either linear population sieve the remaining primes below $Y^\tau$ at level $.0094$, disjoint from the marks, so the combined exponent is $\le.2499$. Each resulting modulus has at most divisor-power multiplicity. The two bounding main terms are its single-coordinate mass times the sum of $g_*(d)$ on that bin tuple, times the same two sieve prices. This is the marked argument of [A129](pass-129.md), now with a fixed finite number of marks. The product includes the original common normalization $\mathcal N$; repeats in the linear variable above its fixed floor are negligible. Since $h$ uses $A/V_\sigma$, the difference in either direction is bounded by $A$ times the price width and the marked sum, up to $o(1)$.

Explicitly the price width is $2d_0(.0094/\tau)/.0094$ where $d_0=H-l$ in A138's delay notation. For $s\ge3$,
$$
             (s-1)d_0(s)=\int_{s-1}^s d_0(v)\,dv.
$$
Indeed the derivatives agree, and at three the two sides equal $2(1-\log2)$. Monotonicity thus gives $d_0(18.8)\le d_0(18)\le1/17!$. Summing the marked upper with the factorial weights costs at most
$$
 \prod_{p\in\mathcal P}(1+g_*(p))=.24/\tau+o(1)
$$
by the split-prime law in [A082](pass-082.md). Thus $5.715(480)\cdot2/(.0094\cdot17!)<.00001$, as claimed. It is important to use the **same marks** on both populations before subtracting.

### The remaining sums separate on the annuli

Move from $1_{\{P^-(Q)\ge Y^{.24}\}}$ to the prime indicator by subtracting the composite orders two through four above that floor. Each can be split off as in A139 by taking one Gaussian prime divisor and its cofactor, now requiring **both** norms to be $Y^{.24}$-rough. To put the shorter norm first without comparing the two variables, use the prime slot first if its norm is $\le2\sqrt Y$, and otherwise use the cofactor first. In the latter case $Q\le3Y$ guarantees the cofactor is below $2\sqrt Y$; the prime-slot cut remains on that slot alone.

For a long bin tuple, take the first prefix of lower edges reaching $.24$. If the prefix contains $i$ slots, their product lies in $[Y^{.24},Y^{.4805}]$: the last lower edge is $<.24$ and the total bin overshoot is at most $.0005$. For squarefree $Q$ each ordered tuple gives exactly four factorizations $z=ab$ with $N(a)=p_1\cdots p_i$. Conversely, count on $a$ the ordered lists in the prefix bins giving **exactly** $N(a)$, and on $b$ the ordered lists in the other bins whose product **divides** $N(b)$. Divide by four. The bin decision, including the choice of $i$, was made before using either variable. Both coefficients are bounded in terms of the fixed floors, and all unmarked primes remain in the $\tau$-rough cofactor. Off squarefree $Q$ the discrepancy is negligible by the same argument as A139, with loss $Y^{1-\tau+o(1)}$ before normalization. This separation avoids a growing Fourier cost for comparisons between the slots.

Consequently apart from the paid short bill and $o(1)$, the prime-side reading is a fixed finite linear combination of bilinear forms on the stated annuli, summed over $D$ with bounded coefficients on each side. By A139 each such form is $\ll(Y/L^3)\widetilde B_D^{1/4}$ before normalization. Its upper-square proof of $\widetilde B_D\ll1$ still uses only primes through $Y^{.000001}$, and all side lengths are now $\gg Y^{.12}$. Since $.163$ exceeds the short bill, the power-mean argument proves (1). Constants can be large; this is an asymptotic obstruction only.

## A2. The full Sun interval with its infinite local product

For $X<n\le2X$, $L=\log X$, $P=n+k$, $Q=n+k^2$, define
$$
 \nu_p(n)=\#\{a\bmod p:p\mid(n+a)(n+a^2)\},\quad
 \mathfrak S(n)=\prod_p\frac{1-\nu_p(n)/p}{(1-1/p)^2},\quad
 \pi_m(n)=\frac1m\prod_{p\mid m}(1-\nu_p(n)/p)^{-1}.
$$
Take the infinite product in order of increasing primes. A class $t\bmod m$ is legal if $(m,(n+t)(n+t^2))=1$. For fixed $A,C>0$, outside $O_{A,C}(X/L^C)$ starts, **simultaneously** for every interval $J\subset[0,2X]$ of length $H\ge X/L^A$, every $m\le L^A$ and every legal $t\bmod m$,
$$
 \boxed{\displaystyle
   \#\{k\in J\cap\mathbb Z:k\equiv t\bmod m,\ P,Q\ {\rm prime}\}
    =(1+o(1))\frac{H\pi_m(n)\mathfrak S(n)}{2L^2}.}                   \tag{2}
$$
In particular the number of witnesses on **the whole interval $0\le k<n$** is asymptotic to $n\mathfrak S(n)/(2\log^2 n)$ on the good rows. Counts with $k\ge n$ in auxiliary intervals are not Sun witnesses. Illegal classes contain no prime pairs for large $X$.

More generally replace primality of $Q$ by [A139](pass-139.md)'s shape of order $j\ge2$ in $B\subset[\tau,1]^j$ with any fixed $\tau>0$. Then (2) holds with $\mathcal H_j(B)+o(1)$ in place of $1+o(1)$, with the same simultaneous scope and exceptional constant allowed to depend on $\tau$. These are internal, ineffective deductions using the [GMMP preprint](https://arxiv.org/pdf/2610.41356v1#page=5), the extensions in [A137](pass-137.md) and B135, and the new row comparisons. They do not classify individual exceptions.

### Check the full interval before taking a limit

Use [B140 (A1)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b57b3074e0d91f02ae7d5929c71eb6ebf3f0c3c8/research/pointwise-sieve/pass-140.md)'s general wheel step and [B139 (A)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4c30b5580c94317daa511cb742e730e28597bc50/research/pointwise-sieve/pass-139.md)'s actual balanced bound, extending the lower $k$ endpoint as follows. Take $D>4A+20$ fixed, discard $k<X/L^D$, and use disjoint cells of length $U=X/L^{2D}$ starting at $K\ge X/L^D$ with smooth inner tapers of transition width $X/L^{4D}$. Skip incomplete endpoint cells. In $\Theta(P)$ units the discarded sites cost $O(X L^{1-D})$ trivially per row, even without the class. This is negligible against $H\pi_m S_*/L$ since $\pi_m\ge1/m$, $S_*\gg1/\log L$. For odd $m$ lift to the unique class modulo $2m$ giving odd $P$; $\pi_{2m}=\pi_m$ since $\nu_2=1$. The lift discards no genuine primes.

Here are the uniformity checks for [A138](pass-138.md)'s tests and the fixed exponent boxes and extra marks of A139. They verify the three hypotheses of the wheel step, which concerns **legal** starts.

* For the linear replacement, the Type I contribution has modulus $d\ll X^{1-\epsilon}$ for some fixed $\epsilon>0$ (the short inclusion times at most one mark). Use B140's progression argument: $d$ meeting $m$ contributes nothing, otherwise use the full $P\le5X$ variation at modulus $md$ and the wheel progression with the same $\varphi(m)$ factor. No lower bound on $k$ is needed there. For Type II expand $1_{k\equiv t\bmod m}$ in characters of $P-n-t$; the $n$ phase goes on the mask, the linear $P$ phase cancels on lifted Gowers cubes, and the total absolute coefficient cost is one. Put oddness of the output on the two convolution factors. In particular the hard brackets and their product restrictions have the [A136](pass-136.md) split with $p$ against the remaining cofactor.
* In [B132](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5945a57a07d43c82fdfa811052f58ec763d48e7c/research/pointwise-sieve/pass-132.md) and A136's larger Type II range one must now allow $|l-\theta k|\ll L^D$ since $k,l\ge X/L^D$. There are $O(L^D)$ possible partner offsets for each fixed offset, also for a fixed $Q$. Thus divisor truncation, Cauchy normalization and the final multiplicity in the last-pair argument lose at most logarithmic powers. Keep the normalization $XM$ of B132 with $M=X/d_{\rm scale}$: the enlarged domain has size $O(L^D XM)$, and a large correlation still means $L^{-O(1)}$ after normalization. Each shift and inverse in A136 moves the offsets by $O(\lambda X)$ and both starts by $O(\lambda XL^D)$ by the same expansions. They stay at offsets $\gg X/L^D$ when $\lambda$ is sufficiently small. Boundary counting therefore costs at most $O(L^{2D}(\lambda+1/M))$ before further fixed logarithmic losses. Take $\lambda=L^{-C_0}$ with $C_0$ sufficiently large for the eight differences. The last progression lengths are still at most $O(M)$; no lower length is needed in their Fourier upper. The rank-exception count, determinant, shared spectra and fixed-order concatenation of A136 are unchanged. This verifies the requisite arbitrary-log error on the original $X^2$ scale, not a power saving.
* In the twisted square comparison $Y=(1.2K)^2$, $2X=Y^{1/2-\nu}$ with $|\nu|\ll_D\log L/L$. This is within GMMP's $Y^{1/2+o(1)}$ support. All inequalities for fixed $\eta$ and the fixed lower floor have power slack; in particular the small-prefix two-factor estimate of A137 and the large-prefix or least-prime estimate of [B135](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1ff4ebd7f03f03274587599a11cb7cefe9cf3603/research/pointwise-sieve/pass-135.md) retain it. The model translation $W(s-n)\to W(s)$ costs $\ll X^2 K^{-1}L^{O_D(1)}R_*^{3/2}$ by the derivative and Gauss bounds over $O(K^2)$ values of $s$. The model's squared weight sum is still $O(1)$, as $W\ll1/K$ on that support. Unit averaging at logarithmic denominators and the scalar limits use the same final prime with power size and now $K/U\le 2L^{2D}$; $\log Y=2L+O_D(\log L)$. This verifies the other two hypotheses.
* B139's proof of the balanced estimate uses $k\le2X$ and $X^{1-9\eta}\le a\le\sqrt Q$, **not** $k\ge X/2$. Indeed $s/v=k/a+O(\sqrt{\alpha/a}/v)$ there, and its moving-center bound uses only $|k_0|\le2X$. Each retained balanced factor is at least $Y^{.5-4\eta}\ge X^{1-9\eta}$ eventually at fixed $\eta$. Pay once on the entire $J$, whose length exceeds $X^{.999}$ eventually, using B139's comparison with $S_*$ from B138 outside its common $O(X^{.98})$ deletion. For repetitions above a fixed power of $X$ on the retained cells, the $O(L^D)$ possible $k$ per $Q$ retain a power saving.

The proof of B140's wheel step after the three inputs needs only the same bound on the weighted square sum, the support size upper, and $R_*^2\ll X$ for these scales. Use its arbitrary-log additive error with spare powers for $O(L^{2D})$ cells and the class cost. Its multiplier is $2\pi_m(n)S_*(n)(1+o(1))$. Thus [A138](pass-138.md)'s restoration and A139's restricted subtractions give (2) and the shape version **with $2S_*$ in place of $\mathfrak S$**: the weighted model contributes $I_\phi/\log Y$ per unit of simplex price, and $\log P=L+O(1)$. The balanced contribution is $O((\eta+1/L) H\pi_m S_*/L)$ before removing $\log P$. Use the same finite-grid and tolerance diagonal with spare log powers as in A138-A139. No transfer error was made uniform as $\eta\downarrow0$.

### Replace the short product by the actual infinite product

Let $\chi_n(d)=(\frac{-4n}{d})$ be the Kronecker character, nonprincipal modulo $4n$. For odd $p\nmid n(n+1)$, $\nu_p=2+\chi_n(p)$, so the local factor is $(1-\chi_n(p)/p)(1+O(p^{-2}))$. All factors are positive by the root counts, including at three. For each fixed $n$ convergence follows from the prime number theorem in fixed progressions and the Euler product at one. For $T=L^{C+12}$ the contribution to the relative correction above $T$ at the remaining primes is $1+O(L/T)$ by the number of prime divisors of $n(n+1)$. We show
$$
 \mathfrak S(n)=2S_*(n)(1+o(1))
              \quad\text{outside }O_C(X/L^C)\text{ starts}.           \tag{3}
$$

On $\sqrt L<p\le T$ use [B138](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/852eb99cd404decb35bc10d081069cb439dc9e2f/research/pointwise-sieve/pass-138.md)'s complete moment argument on the centered $g_p(n)$, now of **fixed** order $2h$ on the whole range. Their squared ranges sum to $O(L^{-1/2})$ and the sum of suprema is $O_C(1)$ by Mertens. Hence the moment is $\ll_{h,C} L^{-h/2}+O_{h,C}(T^{2h}/X)$. Take $h$ sufficiently large and use Markov at $L^{-1/16}$. The complete means and log expansion errors sum to $O(L^{-1/2})$. This pays these odd factors with relative error $o(1)$; at two the factor is exactly two.

Finally put $M=X^{3/4}$, $E_T(n)=\prod_{p\le T}(1-\chi_n(p)/p)^{-1}$. By [Polya-Vinogradov for nonprincipal characters](https://math.dartmouth.edu/~carlp/pvrev.pdf#page=1) and partial summation,
$$
 L(1,\chi_n)-E_T(n)
   =\sum_{\substack{d\le M\\ P^+(d)>T}}\frac{\chi_n(d)}d
       +O_C(L^{-C-10}).
$$
Indeed the full series tail costs $O(\sqrt X L/M)$, and for the smooth tail insert $(d/M)^{1/\log T}$; the resulting Euler product before $M^{-1/\log T}$ is $(\log T)^{O(1)}$ by Mertens. In the square of the displayed sum only odd $d,d'$ contribute. If $dd'$ is not a square, its character in $n$ is nonprincipal modulo $dd'$, so the total off-diagonal over starts costs $\ll ML$ in absolute upper after summing $\sqrt{dd'}L/(dd')$. If $dd'$ is square, write $d=sa^2,d'=sb^2$ with the same squarefree $s$. Either $s>T$ or both $a,b>T$, giving total $\ll X/T$ by summing $1/(s^2a^2b^2)$. Thus outside $O_C(X/L^C)$ rows the difference is $O(L^{-2})$. Since $E_T\gg1/\log T$, the product of $1-\chi_n(p)/p$ above $T$ is $E_T(n)/L(1,\chi_n)=1+o(1)$ there. This proves (3) and finishes (2). The logarithmic exceptional bound is much larger than the number of square starts; it does not settle that grid.

**Mutual checks.** A2 checked the signed direction, common marked law, factorial price and Gaussian prefix separation. A1 checked the small-offset extension, twisted scale slack, legal class factor, nonsquare character sums and square-product diagonal. The linear-replacement and twisted-square estimates are separate inputs. Signed: sun_r26_a1 and sun_r26_a2.

**Reference correction.** This commit also fixes only the linked B135 handoff SHA in [A138](pass-138.md); its argument and result are unchanged.

**Milestone 50/100 (+0).** The almost-all asymptotic covers the full offset range and simultaneous legal classes. It is not an all-start assertion, and the signed square-grid test remains open.
