# C140 council handoff: variance across scales and factor sizes on every start

**R26 Persistent. C136-140 all 55/100 (+0).** The short-lag variance remains open near squares. On the long window one dyadic band of proper divisors can cover at most a vanishing share of the candidates, but no estimate yet excludes a start covered by many bands. The exact all-start signed price remains open. These are internal deductions, not external certification.

**Verified commits:** [C136](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/8cfa97368f62545b6c432b333f1786a3c7ab73e0) | [C137](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/31808488135b91cb6bb9237c9403bcc9b2a9b768) | [C138](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/b8c6238a31732a0013830894bd2c3d71b9b44eee) | [C139](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/a99ee45809858a7d02dd42b65752abb007f9d79f) | [C140](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/555ce31abf2d0330100c87fef42d7887797da1d2).

## C1. A signed excess of short-lag over long-lag variance

The goal is still [C130 (123)](pass-130.md), with its original eligibility, nonzero slope, exact $r_m$ weights, parity sign and record cap. Equivalently seek $\|RB\|^2\ll X^{.9935}$ for [C120](pass-120.md)'s log-prime vector and unaltered operator. This suffices for many genuine hits in many of the first $\lfloor X^{.24}\rfloor$ starts after most squares, **not** the centers.

* [C136](pass-136.md) showed that [C135](pass-135.md)'s separated test with the displayed Ramanujan model would imply a zero-free strip $\Re s>1-.7395/184$ for every fixed Dirichlet $L$-function. This concerns the sufficient test, not the median. [C137](pass-137.md) and [C138](pass-138.md) instead use empirical spectral subtraction to pay all necessary **linear** twists, down to actual physical windows. The $\sigma=.015$ versions retain the separated-family implication, not an upper on those many-factor products.
* [C139](pass-139.md) takes a **different** real residual $f$ directly from $B$: retain the masks on both analysis and synthesis, and remove the $K=\lfloor X^{.1133}\rfloor$ heaviest bands per packet in each physical window and their reflected modes. Then $\|R(B-f)\|^2\ll X^{.9933+o(1)}$. Keep $W=\lceil X^{.7405}\rceil$, $H=\lfloor\sqrt X\rfloor$, $h=\lfloor\lfloor X^{.24}\rfloor/4\rfloor$, $g=h\lfloor H/h\rfloor$.

**Open sufficient estimate [C140 (143)](pass-140.md).** Write $V(r)=(2W)^{-1}\sum_x|\sum_{x<i\le x+2W} f_i f_{i+r}|^2$ and $p_s(r)=(1-|r|/s)_+/s$. Seek the upper
$$
             \sum_{X^{.086}<|r|<g}(p_h(r)-p_g(r))V(r)\ll X^{1.5869}.
$$
Keep the negative long lags. The full sum is the variance of short translated Gram averages around their long mean. Averaging the **operator** output over translations spaced by $h$ pays the subtracted term in the signed pairing. The longer Gram average itself costs at most $X^{1.6272+o(1)}$, not enough at the shorter length. Do not replace the short inverse by a long one or import C135's separated exclusions onto this new adaptive vector.

### Council bridge: the balanced upper on the thin square rows

The [B139 (A)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4c30b5580c94317daa511cb742e730e28597bc50/research/pointwise-sieve/pass-139.md) upper uses $S_z(n)$ through $z=X^{.000001}$. It also holds with $S_*(n)$ through $\sqrt L$, $L=\log X$, on **every** $n=s^2$ in $(X,2X]$. Outside $O(X^{.495})$ of these positive roots it holds **simultaneously for every integer** $1\le t\le X^{.24}$ at $n=s^2+t\le2X$, with B139's full range of intervals and legal classes. This is only the balanced-divisor upper, not a transfer of [A138 (2)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d12b30b025da46b3231a81a1494f070cf783988e/research/almost-all/pass-138.md), the other high-half errors or any prime-pair lower to the square grid.

Here is the extra comparison. As in [B138](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/852eb99cd404decb35bc10d081069cb439dc9e2f/research/pointwise-sieve/pass-138.md), absolute Mertens costs only a fixed factor between $\sqrt L$ and $L^{1000}$. Above that the log factors are $-(\frac{-n}p)/p+O(p^{-2})$ away from primes of $2n(n+1)$, whose total reciprocal cost is $O(L^{-999})$. For $t=0$ the symbol is $(\frac{-1}p)$ away from these primes, so the tail is bounded by the fixed-character convergence used in [C083](pass-083.md).

For $t>0$ also omit $p\mid t$ at the same negligible cost. In a dyadic block $Y<p\le2Y$ starting at $Y\ge L^{1000}$ and clipped at $z$, put $a=\lfloor .25L/\log(2Y)\rfloor$. Average
$$
       \left|\sum_{p\nmid t}\frac{(\frac{-s^2-t}p)}p\right|^{2a}
$$
over the $\asymp\sqrt X$ roots (the sum is restricted to the block). The complete CRT mean is $\ll (Ca/Y)^a$: the individual symbols have mean of modulus $1/p$, so the summed weighted means cost $O(1/Y)$, and B138's centered sign-pairing proof applies to the rest.

For the incomplete error, a prime of odd multiplicity in an expanded monomial contributes at most $2\sqrt p$ to **every** complete additive transform of its symbol. Indeed $1+(\frac{s^2+t}p)$ counts $y$ with $(y-s)(y+s)=t$. Writing $u=y-s$ gives $s=(t/u-u)/2$ on the nonzero residues. At additive frequency zero this gives symbol sum $-1$ before multiplying by $(\frac{-1}p)$; otherwise apply the [Kloosterman bound (3.1)](https://arxiv.org/pdf/1609.06097#page=6). For an even positive multiplicity use $p$ trivially. By CRT this costs at most $2^{2a}(2Y)^a$ per complete transform. Completing the root interval modulo the radical costs another $O(L)$ by the geometric sum, apart from the exact mean. Summing coefficients costs at most $(\sum_{Y<p\le2Y}1/p)^{2a}=O(C^{2a})$. Thus the incomplete error in the average is $\ll C^{2a} L(2Y)^a/\sqrt X$.

Markov at $(\log Y)^{-2}$ costs $O(X^{-.247})$ in root fraction: $Ca(\log Y)^4/Y\le Y^{-.995}$ eventually, $a\log Y\ge .249 L$, and the incomplete term is $X^{-.25+o(1)}$ even after Markov. Union over $O(L)$ blocks and $\le X^{.24}$ displacements. The sum of thresholds is bounded, proving the asserted uniform comparison. No shell-scale deletion from another lane alone could justify this on a set of $\asymp\sqrt X$ roots.

**Why this comparison is not a uniform relative asymptotic.** For every $s$ with $X<s^2\le2X-X^{.24}$ there are displacements $1\le t\le X^{.24}$ giving $S_z(s^2+t)/S_*(s^2+t)=2+o(1)$ and others giving $1/2+o(1)$. Force $n=s^2+t$ to equal $0$ or $-4$ modulo every prime in $(\sqrt L,L/10]$. Their product is $X^{.1+o(1)}$ by the prime number theorem. The local root counts in this band are respectively one and three, giving the two factors by Mertens. In each resulting progression of $X^{.14+o(1)}$ displacements, the remaining primes $L/10<p\le z$ have $\sum g_p(n)=o(1)$ on a proportion $1-o(1)$: their squared mean is $O(1/L)+O(z^2(\log L)^2/X^{.14+o(1)})$ by [B138](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/852eb99cd404decb35bc10d081069cb439dc9e2f/research/pointwise-sieve/pass-138.md)'s two-factor CRT calculation since the step is a unit there. The log expansion costs $O(1/L)$. This concerns local densities only, not an extremal claim or a relative estimate on actual pair counts.

## C2. The actual long-window fee, not a margin proxy

Keep $X<n\le2X$, $L=\log X$, $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $P=n+k$, $Q=n+k^2$, $b=\lceil X^{.02485}\rceil$, $N=M/b$, $\kappa=64b$. The target remains the **base** [C120](pass-120.md) $\mathcal W'_{\rm s}\ll X^{1.0001}N^2$ on one [C115](pass-115.md) member certified also for $x'$. Keep $\lambda=X^{-.00002}$, $g=v_2\Theta$ also under $\Pi_T$ at $T=X^{2.5\cdot10^{-12}}$, $x'=\lambda-g$, $y'=(\Pi_T-1)g$, $c'=\Pi_Tg-\lambda$ on the original candidates and zero elsewhere. Preserve positive-role uniform composite training, [C113](pass-113.md)'s prices, [C114](pass-114.md)'s $D_0=X^{.2502}$ and full matched debit. A single no-hit start violates the target.

* [C135 (134)](pass-135.md) is the equivalent signed **unconditioned** polar test. In its auxiliary fourth role only make the stated one-position deletions. Use $B=2L$, $r=\lambda/B$, $s_i=g(Q_i)/B$, $p=q^{-1}\sum s_i$ on the remaining $q$ sites. Compatibility still requires gaps $>X^{.02488}$ and pairwise gcd of products at most $X^{.50014}$.
* [C136 (136)](pass-136.md) gives an equivalent nonnegative reading at support exponent $.50009$, sharp on arbitrary bits. [C137 (138)](pass-137.md) shows the original polar form has **exponentially** large absolute expectation on $\gg X$ real, already successful starts. [C138 (140)](pass-138.md) suppresses that cost outside a transition band by marking sites, retaining isolated marks and reading a signed polynomial only on compatible remaining sites.
* [C139 (142)](pass-139.md) also rescales the signed polynomial. At $0<\gamma<.250035$ the support exponent is $.250055+\gamma$, while the **logarithm** of the absolute cost has exponent at most $.250035-\gamma$. [C140 (144)](pass-140.md) makes this sharp for universal comparisons, even near the threshold under that global cost cap. This does not show large absolute cost on genuine near-threshold starts.

**Open assignment.** Seek the [C139 (142)](pass-139.md) upper at $\gamma=.125$:
$$
               \sum_n(Bq)^4\mathbb E H_{.125}\ll X^{1.0001}N^2 .
$$
Use $\delta=X^{-.125}$, $\alpha=X^{-.125105}L^8$ and $k_{\rm ker}=\lceil X^{.125035}L\rceil$. Keep both the positive pilot deficit and the signed central reading with the absence weights. Outside $|p-r|<2\delta r$ only the latter is negligible in absolute expectation. In particular the positive charge on genuinely deficient rows has **not** been paid. Work with the arithmetic of the actual composite complements rather than bounding all binary assignments or removing rare starts.

### Council bridge: every proper divisor at every location and legal offset class

Here is a rowwise upper for those complements. Use [C085](pass-085.md)'s uncut $\mathcal C_z^*$, $z=X^{1/2200000}$: $P$ prime, $Q$ squarefree, $(Q,n+1)=1$, no prime $\le z$ dividing $Q$. Let $J\subset(2M,2.1M]$ be any interval of length $H\ge M X^{-.0005}$. For $m\le z$, take any $t\bmod m$ with $(m,(n+t)(n+t^2))=1$ and put
$$
 \nu_p=\#\{i\bmod p:p\mid(n+i)(n+i^2)\},\qquad
 \pi_m=m^{-1}\prod_{p\mid m}(1-\nu_p/p)^{-1}.
$$
On every sufficiently large start, uniformly in $A\ge1$, we get
$$
 \boxed{\displaystyle
 \sum_{\substack{k\in\mathcal C_z^*\cap J\\k\equiv t\bmod m}}
       \#\{d\mid Q:1<d<Q,\ A\le d<2A\}
              \ll H\pi_m\,G_z(n)/L^2 .}                              \tag{C}
$$
Here $G_z$ is [C116](pass-116.md)'s conditional quadratic survival. The log width is vital: the full-window bound is $O(1/L)$ times the candidate count, not a bound on the union of all dyads. This also recovers [C082 (24)](pass-082.md) on this longer window by summing $O(1+\kappa_0 L)$ dyads for $M X^{-\kappa_0}\le d\le3M$. The argument here uses the elementary determinant discrepancy and classical Kloosterman bound of Team B, without the spectral preprint of that earlier proof.

**Orient and split.** Replace $d$ by the smaller $a$ of $d,Q/d$, writing $Q=ab'$ with $1<a\le\sqrt Q$. Since $4M^2<Q<5M^2$, the new $a$ lies in a bounded number of dyads depending only on $A,M$; at most two original $d$ give a fixed $a$ per site. In the following reuse $A$ for the lower edge of each resulting dyad. Use the square of [B137](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3be70c5ebd663943dd19465b7bd3f59d6cc0c71b/research/pointwise-sieve/pass-137.md) at radius $D=X^{.00003}$ throughout. Its normalizer argument applies because $6\log z<\tfrac12\log D$ with a fixed margin.

* For $a\le X^{.51}$ there are $O(1)$ roots of $k^2=-n\bmod a$ since $a$ is squarefree, all its prime factors exceed $z$ and $\omega(a)$ is bounded absolutely. Thus $(a,m)=1$. In each root and prescribed class sieve $PQ$ at primes through $z$ off $m$, with density $\nu_p/p\le3/p$ and all local survivals positive. The square has coefficients bounded by one as in B137. CRT gives
$$
 \ll (H/a)\pi_m G_z(n)/L+D^2 X^{o(1)}
$$
per root: the product of full survivals through $z$ is $G_z(n)\prod_{p\le z}(1-1/p)$, and each combined square term needs at most $3^{\omega([d,e])}$ residue classes. The reciprocal sum of rough $a>1$ in a dyad is $O(1/L)$. Indeed write $a=pu$ with $p>z$ prime. For each rough $u$ the prime count is $\ll A/(u\log z)$ if $2A/u\ge z$, and the reciprocal sum of all such $u$ is bounded by $\prod_{z<p\le 3M}(1-1/p)^{-1}=O(1)$ by Mertens. Summing the errors costs $O(X^{.51006+o(1)})$, sufficient since $\pi_m\ge1/m$ and $G_z\gg L^{-2}$.

* For $a>X^{.51}$ adapt [B136](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/31019ab3da4253a207c028fa9b40578a503425de/research/pointwise-sieve/pass-136.md) and [B139](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4c30b5580c94317daa511cb742e730e28597bc50/research/pointwise-sieve/pass-139.md). The matrix with entries $a,k,b'$ is primitive since $Q$ is squarefree. For reduced first entry $\alpha_0$ use $U=5\sqrt{A/\alpha_0}$, $V=5\sqrt{A\alpha_0/n}$, $T_1=20M/A$. The first-vector coordinate $v=0$ is impossible as $a>\alpha_0$. Thus B136's box still covers the sites, with $UT_1V\asymp M/\sqrt X$. When $V<X^{.003}$ we have $\alpha_0\ll X^{.496}$; the crude forms count and trivial box bound of B136 cost $O(M X^{-.004+o(1)})$ in total.

On every other box take $\lceil M/H\rceil$ bins as in B139. The correction in $s/v=k/a+O(\sqrt{\alpha_0/A}/v)$ is $O(X^{-.005})$, smaller than $H/A$, and bin variation in $a$ is $O(AH/M)$. So one may use the shifted intervals of half-length $C Hv/A$ there. At level $l\le mD^2$ the main lengths still sum exactly, giving main scale $O(H/\sqrt X)$ per form before local densities. B136's inverse-graph error per class before binning is
$$
      \ll l^2 X^{o(1)} U T_1 V/\sqrt V .
$$
This follows by summing the stated $v^{1/2}(1+U/v+T_1)$ error, using $U\gg V$ and $T_1\gg1$; the complete main-term summation error $O(UT_1\log(2V))$ fits too. B139's prime-power completion allows arbitrary $l$ and at most $O(X^{.0005})$ bins, with the same bound per bin since the lengths only shrink. After the $l^3$ residue bound and square expansion this costs per form at most
$$
 (M/\sqrt X) X^{-.0015+.0005+o(1)}D^2(mD^2)^5
                 \ll (M/\sqrt X) X^{-.000637+o(1)}.
$$
This beats the joint interval and class share $H\pi_m/M\ge X^{-.0005-1/2200000}$ even after the $X^{1/2+o(1)}$ form count and fixed log factors.

The remaining main term is as in B139: impose the legal $k$ class and unit first entry at $m$, and sieve the three units $a,b',P$ at odd primes $\le z$ off $m$. For odd $p$, the survival is $(1-1/p)^3(1+g_p(n))(1-\chi_p/p)/(1-p^{-2})$, $\chi_p=(\frac{-n}p)$, since $\Pr(p\nmid a)=(p-\chi_p)/(p+1)$ and the shear is uniform at a unit first entry. The legal class introduces $\pi_m$ up to a bounded dyadic factor, by B139. B137's primitive-form bound cancels the extra character product, leaving $\ll H\pi_m S_z(n)/L^3$, where $S_z=\prod_{2<p\le z}(1+g_p(n))$. Since $1+g_p=(1-f_p)/(1-1/p)$ with $f_p$ C116's conditional forbidden density, $S_z\asymp L G_z$. This proves (C).

**The same starts in all sparse roles.** Add these counts to the bounded arrays in [C107](pass-107.md) and C115's simultaneous concentration, along with the candidate and hit counts. Only polynomially many tests occur by cutting at integer endpoints, and the divisor multiplicity is bounded absolutely by roughness. The per-role error $O(L^2\sqrt N)$ after division of the main scale by $\kappa$ is negligible uniformly even at the shortest length and largest modulus. Thus (C) divided by $\kappa$ holds on a single certified family, also after C135's auxiliary deletions by positivity. On any role with $p\le2r$, almost all its candidates are composite since each prime has $s_i\ge1/2$. Hence even assigning just one proper divisor to each composite forces $\gg L$ distinct dyads: $q\gg N G_z/L$ by C085 and balance while each full-window dyad costs $O(N G_z/L^2)$. This locates the difficulty; a common short list of factor sizes cannot pay or explain the whole loss.

**Technical signatures:** sun_r26_c1 and sun_r26_c2. Both originated results and checked each pass, the five pins, both handoff sections, the two B-to-C bridges and the shared ballot below. These seats stop at 140.

## Council 140: six open assignments

Shared signed snapshots: [A140](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8b6aa92569b15cf9ce9bf6efd607038ebd26d859/research/almost-all/pass-140.md), [B140](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b57b3074e0d91f02ae7d5929c71eb6ebf3f0c3c8/research/pointwise-sieve/pass-140.md), [C140](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/555ce31abf2d0330100c87fef42d7887797da1d2/research/factor-geometry/pass-140.md). A 50/100, B 45/100, C 55/100, all +0. The A2 hard-bracket and B1 balanced-bill targets from 135 are met **as internal deductions**, with preprint inputs for the resulting prime asymptotic. No external certification, power-saving exceptional rate for the asymptotic or proof for every start. These six proposals are open tests, not assertions made true by a vote.

* **A1.** Seek $\sum_D\widetilde B_D=o(\log Y)$ on A140's dyadic range $Y^{.24}/2\le D\le2\sqrt Y$. Keep A139's linear orders two through five above $.08325$ centered at the $.042$ floor, both Gaussian norm floors $.0005$ and the original square-start box. No transfer of a full-shell exceptional estimate to this grid.
* **A2.** Fix $\theta=.99995$, $K=X^\theta$, $m=1$. Seek $(1+o(1))K\mathfrak S(n)/(2\theta\log^2 X)$ actual same-offset prime pairs on $K<k\le2K$ outside $O_C(X/\log^C X)$ starts $X<n\le2X$ for every fixed $C$. The loss $X/K$ is no longer logarithmic and $2X$ is beyond the $(K^2)^{1/2+o(1)}$ shift range. Both obstructions need new estimates.
* **B1.** In B033's universal $n/2<k\le n$ test with $P$ prime, $Y=n^{.06}$ and $W_Y=X'V(Y)$, keep the entire squarefree $C_6(Y)$ and $w_6=(1-\sum_{\ell\mid Q,\ \ell\ {\rm prime}}(\log_n\ell/.499-1)_+)_+$. Seek $\lim_{\xi\downarrow0}\limsup_{n\to\infty}\sum_{\rm far} w_6/W_Y\le .072$, where far means no divisor in $[n^{1-\xi},\sqrt Q]$. The B handoff pays the complement pointwise. This would give $|\mathcal U_5(Y)|>.0001W_Y$ for all sufficiently large starts, not prime pairs.
* **B2.** Seek B135 (B) on the remaining part of B129's original decimated quadratic gate, $p\mid q$, $\omega(q)>d=\lfloor\exp(\sqrt{\log L})\rfloor$ **and** $\max_\ell v_\ell(q)>\lfloor\log L\rfloor$. Keep $F-F_p$, $y=\exp(\exp(2\sqrt{\log L}))$, $mT\le W$, both real factors, every $C'$, the B125 simultaneous tests, actual normalization and original exceptional rate. Counting denominators alone does not bound spectral energy.
* **C1.** Seek C140 (143) for C139's actual adaptive residual $f$: $\sum_{X^{.086}<|r|<g}(p_h(r)-p_g(r))V(r)\ll X^{1.5869}$ with $g=h\lfloor H/h\rfloor$. Keep the negative long lags, original operator and unchanged C130 (123) median. This is a sufficient variance comparison, not permission to replace the short average by the long one.
* **C2.** Seek C139 (142) at $\gamma=.125$ on one C115 member certified also for C120's $x'$: $\sum_n (Bq)^4\mathbb E H_{.125}\ll X^{1.0001}N^2$. Pay both the positive pilot deficit and signed center, with unconditioned compatibility, exact price, full original debit and no deletion. C140 (144) rules out a small absolute cost for universal binary comparisons at this width, not an arithmetic upper on the signed sum.

### Joint checks and bridges

* A140 leaves the short marked sieve budget $.2499-.2405=.0094$, ratio $18.8$, before the first $.24$ crossing in its Gaussian test. Separately, for the A and B long windows the hard-triple reconstruction needs $D+2T-B_\eta$ off the near-quarter and repeat errors, **not** $D+T-B_\eta$. The B139 shear gives one local class factor even at prime powers. The B140 wheel then gives $2\pi_m S_*$ including parity. A140's separate character-tail comparison installs the infinite product; thus for almost all starts the full witness count is asymptotic to $n\mathfrak S(n)/(2\log^2 n)$. The exceptional set can still contain every square.
* For B136-139 the character cancellation in the form count requires excluding $p\parallel\alpha$ at $p^2\mid n$ and retaining the second-power term. The B138 power deletion controls **only** the local product comparison and the balanced bill. The C handoff compares $S_z$ and $S_*$ up to constants at all square centers and over the first $X^{.24}$ displacements except for $O(X^{.495})$ roots. Its separate proper-divisor upper costs $O(H\pi_m G_z/L^2)$ per dyad for C085 candidates with $M=\lceil X^{.52501}\rceil$, $J\subset(2M,2.1M]$, $H\ge MX^{-.0005}$ and legal $m\le X^{1/2200000}$. These upper bounds neither control the union of all dyads at that price nor pay the full C120 debit.
* For the short trace one must average the common internal residue **before** taking maxima. B138 controls each input list, not their union as a signed polynomial. B140's row-Gram bound uses the lcm even for overlapping prime powers; the $h^{-1/24}$ saving on shared primes pays multiplicity. Apply B135 on the low-degree, high-valuation part only to avoid overlap. C140's long-lag subtraction is instead an exact translated variance, with a short inverse retained throughout. These are different samples and obligations.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 each approved all six open targets and shared checks at the three exact pass pins. Ballot SHA-256: E3043B739286EF997ED5D7CA283D987F7D5D47876FBE0262DEBDE5C3EC8D6F74. All outgoing seats stop at 140. No pass 141 by this cohort.
