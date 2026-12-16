# B199: Three factors in the high half and a classical common-prime triple

**R38 Persistent. Team B 45/100 (+0) on every-start prime pairs.** B1 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. B2 is classical. Notation is separate.

## B1. A three-factor partner off a power exception by a direct sieve

On #003 let $X<n\le2X$, $n/2<k\le n$, $P=n+k$, $Q=n+k^2$, $a=.138$, $A=n^a$, and use [B150](pass-150.md)'s $W_A$ at this new cutoff. Outside $O(X^{.415})$ starts,
$$
 \boxed{\displaystyle
  \#\{k:P\text{ prime},\ Q\text{ squarefree},\ P^-(Q)\ge A,\
               \Omega(Q)\le3\}>.0009\,W_A.}                           \tag{87}
$$
This bypasses the four-factor exterior on the good starts. It proves neither the bound on that exterior nor a three-factor result on **every** start. The offset range is different from B2's.

Comparison: [B033](pass-033.md) already obtained exponent $.415$ for its moving-root exclusions on ordinary inputs and fixed kernels, with a further least-pair constraint. Here #003 makes the exponent global, without that extra shape constraint. [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-033.md)'s collision method can even handle absolute progression errors at the analogous exponent. B197's qualification concerns its own Fourier proof, not a barrier to that other method.

### An admissible signed sieve at exponent $D=.707$

For any fixed finite collection of the separated weights in [B197](pass-197.md), we may replace actual progression counts by their unit means at squarefree moduli through $n^D$, with a power saving outside the stated exceptional budget. Indeed take $q\le X^{.7071}$, primitive split $X^{.293}$ and the same Vaughan cutoff $X^{.05}$. The numerator in B197's Parseval calculation is now at most $X^{1.7071+o(1)}$ (use $X^2/F$ and $XF$). Reduced denominator dyads $T\le X^{.2927}$ cost $X^{.9999+o(1)}$ pointwise. Above this cut $X/T+T\ll X^{.7073}$, giving total square $\le X^{2.4144+o(1)}$. At threshold $X^{.99995}$ this costs $X^{.4145+o(1)}$ starts. We need **signed sums** with coefficients of controlled variation in $n$, not a sum of absolute errors or arbitrary $n$-dependent Selberg coefficients.

Use $N=1000$, $Z=22N$, $e_0=10^{-8}$. For a remaining modulus budget $L$ after any marks and a requested sieve through exponent $v$, round $L$ down to $iv/N$ at $i=\lfloor NL/v\rfloor$. In units of the exact local survival through $n^v$ times the prescribed densities and original prime count, use upper and lower errors $U_i,H_i$ for the **main terms** of the sieve. Initialize
$$
   U_i=(1+e_0)Z/i-1\quad(1\le i\le Z),\qquad H_i=1\quad(0\le i\le Z).
$$
Repeat 32 times. First update from the old arrays:
$$
 U'_i=\min\left(U_i,\frac{e_0 Z+\sum_{j=i-N}^{Z-N-1}H_j}{i}\right)\quad(i\ge N),
 \qquad
 H'_i=\min\left(H_i,\frac{e_0 Z+\sum_{j=i-N}^{Z-N-1}U_j}{i}\right)\quad(i\ge2N).
$$
Keep the other $H_i$ unchanged and put $U'_i=\min(U_i,(1+U'_N)N/i-1)$ for $1\le i<N$. Round all new entries upwards to multiples of $10^{-14}$ including initialization.

These rules need no Selberg square. Initially sieve only through exponent $L/22$ by [B150](pass-150.md)'s dyadic blocks, using the rounded $L$ throughout. Relative errors at this smaller cutoff are at most $e_0$ in the limit. For $i\ge N$ subtract by the least additional prime of exponent $u$ on $[L/22,v)$, preserving the exact model telescope. The remaining ratio is $L/u-1$; under $y=L/u$ the limiting error measure is $|dy|/(i/N)$ by B150. Use the lower-end error indices on each cell of length $1/N$, since both arrays are nonincreasing. A lower bound zero is valid even at index zero. For $i<N$ one may instead upper-sieve through exponent $L$ via the new index-$N$ upper and rescale by $N/i$. This explains the fractional range as well. The active recursion has fixed depth, with every nontrivial branch above a fixed positive exponent until the initial block construction; B150's uniform factorial domination handles its small-prime tail. The argument applies also with a prescribed prime of exponent at least $a$ outside the sieve.

At each minimum choose the indicated **fixed** rule before counting, with deterministic tie breaking. Expanded coefficients then fit B197. For a given modulus the initial mark and the successive least primes are chosen among its prime divisors in bounded depth. At a fixed such choice the remaining block assignments are forced, the possible one-block correction recognizable. On each branch with index choices fixed, all exponent inequalities are linear in $\log n$ and the chosen prime logs after clearing $\log n$; each block membership changes only $O(\log\log X)$ times per prime. The product of the bounded-depth index choices and divisor losses is $X^{o(1)}$. The mark multiplier below has bounded variation per prime. Thus the grouped coefficients have sup plus variation $X^{o(1)}$; no arithmetic density depending on $n$ is put into the coefficients. Only the resulting model is evaluated using B150's prime densities.

### Positive margin

Use $b=.697$ and sum on the $A$-rough prime rows
$$
    4-\log_n Q/b-\sum_{p\mid Q,\ p\ \mathrm{prime}}(1-\log_n p/b)_+.
$$
Since $Q\le n^2+n$, the baseline is at least $4-2/b-o(1)>0$. The lower for its sum, divided by $W_A$, is $(4-2/b)(1-H_{5123})-o(1)$. For the subtracted prime sum take 10,000 equal cells $[l,r]$ from $a$ to $b$ and sum the uppers
$$
                  (r-l)(1/l-1/b)(1+U_{\lfloor N(D-r)/a\rfloor}).
$$
This uses [B150](pass-150.md)'s reciprocal measure $du/u$ and the remaining exponent $D-u$. On scale $10^{14}$ the lower-error entry, baseline rounded down and upper sum with terms rounded up are respectively
$$
             127898895535,\qquad 112911356772336,\qquad 112802120620806 .
$$
Thus the weight sum exceeds $.00109\,W_A$ eventually. Remove nonsquarefree rows by [B005](pass-005.md), costing $o(W_A)$ since the weight is bounded here. On the rest the weight is at most $4-\Omega(Q)$ and at most $1.14$ eventually by $Q>n^2/4$. This gives (87).

## B2. The actual triple diagnostic without the Dirichlet-strip input

Keep [B198 (B)](pass-198.md) with $H=\lfloor X^{.49}\rfloor$. **Classically**, it holds with $\mathfrak S(n)$ replaced by the **finite** product
$$
 \mathfrak S_*(n)=\prod_{p<Z}\frac{1-\nu'_p(n)/p}{(1-1/p)^{1+2\,1_{p<z}}},
 \qquad z=\exp(L^{.10}),\quad Z=\exp(L^{.15}).
$$
In particular $\mathfrak S_*(n)\gg1/\log Z=L^{-.15}$ on every row, by B198's small-prime check and the crude root ceilings $4,2$ on $[5,z),[z,Z)$ respectively, then Mertens. Hence the requested $\gg H/L^4$ genuine common offsets already follow with the assigned exceptional budget, **without #003**. No exceptional zero is assumed, and thresholds can be ineffective.

### Uniform prefixes for the quadratic step

The linear step [B196](pass-196.md) was classical. For [B197](pass-197.md)'s quadratic step let $T=\exp(L^{.13})$, $Y=H^2$. Retain a primitive real character $\chi$ of conductor $w\le\exp(L^{.135})$ with a real zero $\beta>1-L^{-.55}$ if present. Otherwise use $w=1$ and omit every wave below. For $q\le T$ put $d=[2,q,w]<Z$ (least common multiple). For every unit $b\bmod d$ and any interval $J\subseteq[X,4X]$ of length $\le 2Y$,
$$
 \sum_{m\in J,\ m\equiv b\ (d)}\Lambda(m)
 =\frac{1}{\varphi(d)}\int_J(1-\chi(b)t^{\beta-1})\,dt
      +O(Y\exp(-L^{.25})).                                           \tag{B}
$$
Only $Y\ge X^{2/3}$ and $Y\le X$ are needed for this estimate.

Indeed difference the explicit formula **before** [Thorner–Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) at height $U=X^{.35}$; the constants cancel and the endpoint error is $O(X^{.65}L^2)$. By [Page as in Drappeau–Fiorilli, Theorem 1.2](https://arxiv.org/pdf/2003.02201#page=2) through conductor $\exp(L^{.15})$ at height 10 there is at most one primitive zero that close; in the absent case $d<\exp(L^{.135})$, and in the retained case the unique lift is included. Thus all remaining nontrivial zeros through $U$ have $a_\rho=1-\Re\rho\gg L^{-2/3}(\log L)^{-1/3}$ by [Khale, Theorem 1.1 and (1.1)](https://arxiv.org/pdf/2210.06457#page=1) at heights $\ge10$. An unretained real term separated in the formula simply returns to the error sum. Each zero costs $O(Y X^{-a_\rho})$ before division by $\varphi(d)$. By [Thorner–Zaman (2.1)](https://arxiv.org/pdf/2108.10878#page=4) the number through distance $a$ is $\ll(dU)^{2.5a}$, summed over the characters at this modulus. In bins of width $1/L$ the exponential gain follows from $2.5(.35+o(1))<1$. This uses **absolute** zero costs at the longer quadratic scale, not a short-interval assertion for the two linear primes.

Repeat B197 with $F(m)=\Lambda(m)-W_Z(m)(1-\chi(m)m^{\beta-1})$. For the major arcs apply (B) on units modulo $d$, with the same wheel prefix calculation and partial summation for the monotone power. The loss $O(d(1+T))$ fits. All other bounds use only the same sup norm. No estimates beyond the finite product from B198 are being imported.

### A possible real wave after imposing both linear gates

Freeze $Q^{\beta-1}$ at $n^{\beta-1}$ with cost $O(H^2/X)$ per term before logarithmic multipliers. In B198's finite CRT calculation resolve the legal lifts of $c\bmod r$ modulo $[r,w]$; even $w$ times the rounding error is negligible. The wave multiplier relative to the uncorrected main term is $-n^{\beta-1}$ times the mean of $\chi(n+t^2)$ on these lifts, where legality uses the actual $\nu'_p$ gates at primes of $w$. Factor this mean locally.

For each $p\mid w$, $p\ge5$, $p\nmid rn$, the local absolute mean is $\le 3/(p-4)$. Indeed the odd components of a primitive real character are Legendre symbols to the first power. The complete sum on $n+t^2$ is $-1$ by counting $(u-t)(u+t)=n$; the quadratic zeros contribute nothing and at most two linear roots are deleted. All other means cost at most one. By [Siegel as in Thorner–Zaman (1.2)](https://arxiv.org/pdf/2108.10878#page=2), retention forces $w$ larger than every fixed power of $L$ eventually. The rows with $(w,n)>\sqrt w$ number $\ll X w^{-1/2+o(1)}$ by the divisor bound. Elsewhere the product of the indicated primes is $\gg \sqrt w/r$ since the dyadic part divides 8. Thus uniformly through $r\le L^C$ the absolute mean is $\ll r w^{-1/2+o(1)}$, smaller than every inverse log power. This pays the correction with the required exceptions, not on every row. The same grid and prime-power removal as B198 prove the stated finite-product formula.

**Mutual checks.** B1 checked the Page and zero-density ranges, explicit formula, conductor lifts, local wave costs and exceptional count. B2 checked the power exceptional bound, signed coefficient recursion, rounded integer totals and three-factor implication. Internal checks only. Signed: sun_r38_b1 and sun_r38_b2.
