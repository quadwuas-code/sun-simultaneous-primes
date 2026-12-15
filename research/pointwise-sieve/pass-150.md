# B150: A universal four-factor partner and untruncated parity in short start blocks

**R28. Team B 45/100 (+0) on the two-prime target.** Taking the external Dirichlet result below as input, our internal deductions move the all-start almost-prime ceiling from six to four and establish the reflected parity test on pools of nearby starts. Neither result puts two primes at the same offset for every start. The numerical score is not a completion percentage.

## B1. A different route to a universal four-factor ceiling

**Scope and input.** Use the public [OpenAI #003 statement](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/003.md) and [Dirichlet theorem, lines 17-22](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) as an additional external result. It states nonvanishing in $\Re s>7/8$ for all Dirichlet characters, except the principal pole. We have checked the cited statement, **not** replayed its formal proof; the sieve consequence here is our internal deduction, not a claim in that source.

With this input, on **every sufficiently large $n$**, let $n/2<k\le n$, $P=n+k$ prime, $Q=n+k^2$, $X'$ the number before sieving $Q$, $f_\ell$ the fraction of reduced $P\bmod\ell$ with $\ell\mid Q$, $V(C)=\prod_{\ell<C}(1-f_\ell)$, $W_C=X'V(C)$. Write $A=n^{.08}$ and $Y=n^{.06}$. Then
$$
 \boxed{\displaystyle
   \#\{k:\ P\ {\rm prime},\ Q\ {\rm squarefree},\
        P^-(Q)\ge A,\ \Omega(Q)\le4\}
        > .0567\, W_A > .042\, W_Y .}                                 \tag{6}
$$
There is no kernel exclusion. This **bypasses** [handoff 145](handoff-145.md)'s universal five-factor objective; it does not prove the original $.072$ upper on six factors. A squarefree product of up to four primes need not be prime. No effective threshold or global prime-pair result is asserted.

### Remove exactly the exceptional-kernel dependency

For any nonprincipal character $\chi\bmod q$ the cited strip gives, uniformly for $x\ge3$,
$$
             \sum_{m\le x}\Lambda(m)\chi(m)
                \ll x^{.90}\log^2(qx).
$$
Indeed in the disk of radius $1.12$ about $2+it$ choose a logarithm of the nonvanishing $L$ matching the Euler series at the center. Its real part is $O(\log(q(2+|t|)))$ from above by partial summation and the trivial complete-period remainder $\le q$; the center value is bounded. Borel-Caratheodory on radius $1.11$ and Cauchy on the smaller disk give $L'/L\ll\log(q(2+|t|))$ throughout $.90\le\sigma\le2$. Use truncated Perron for $-L'/L$ at the half-integer $x'=\lfloor x\rfloor+1/2$, height $x'^2$ and real part $1+1/\log x'$. The truncation costs $O(\log^2 x')$: in $[x'/2,2x']$ use the half-unit gap and sum the harmonic distance errors, outside use absolute convergence. Shift to $.90$; the horizontals cost $O(x'^{-1}\log(qx'))$ and integration against $1/|s|$ gives the displayed estimate.

Take $n=mt^2$ with $m$ squarefree. The fundamental negative discriminant $-m$ if $m\equiv3\bmod4$, $-4m$ otherwise, defines a nonprincipal character of conductor $\le4n$. Outside primes dividing $2n(n+1)$, $f_\ell=(1+\chi(\ell))/(\ell-1)$. Removing higher powers in the last display and partial summation give the [B017](pass-017.md) tests
$$
         \sum_{n^a\le\ell<n^b} f_\ell=\log(b/a)+o(1)
             \qquad (0<a<b\le1)
$$
on **all** inputs: the character error is $O_a(n^{-.1a}\log^2 n)$, anomalous primes and denominator corrections cost $O(n^{-a}\log n)$, and ordinary Mertens supplies the main term. The estimates extend to converging positive endpoints by squeezing. Thus $V(n^b)/V(n^a)\to a/b$, in particular $W_A/W_Y\to.75$. Also $\sum_{\ell<A}f_\ell\log_n\ell=.08+o(1)$ by truncating below $n^\delta$ at cost $2\delta+o(1)$ from [B001](pass-001.md), then sending $\delta$ to zero. This supplies the full varying-kernel input of [B019](pass-019.md) and [B032](pass-032.md); it does **not** extend a level of distribution past $1/2$.

### Rebuild the one-dimensional sieve on this population

For clarity these are the remaining ingredients of B032's **second** method. In unmarked and marked actual-prime sieving, use exponent budget $.4999$ including all prescribed marks. After grouping moduli the total progression error is $o(W_A)$ by [B013](pass-013.md)'s [Bombieri-Vinogradov](https://personal.science.psu.edu/rcv4/Bombieri.pdf#page=3) argument. Indeed $W_A\gg n/\log^3 n$ by B001. Each root count, Selberg square and allocation of the bounded number of prime labels to a modulus cost at most $C^{\omega(d)}$ with fixed $C$. Such weights cost fixed log powers by Cauchy, the trivial $O(n/\varphi(d))$ error and the Euler product for $\sum_{d\le n}C^{2\omega(d)}/\varphi(d)$. This estimates errors **summed** over marks, not a relative prime theorem on every marked progression.

Set $N=1000,\ Z=22N$. With remaining exponent $L$ and sifting exponent $v$, use $i=\lfloor NL/v\rfloor$, $1\le i\le Z$ here. Denote upper and lower errors relative to $X'V(n^v)$ times the local mark densities by $U_i,H_i$. Omit prescribed marks in the sifting; all are at fixed positive powers. Start with
$$
         U_i=\frac{2N}{.56145\min(i,2N)}-1,\qquad H_i=1 .
$$
In [B004](pass-004.md)'s upper square the normalizer times survival equals the probability that the independent product with inclusion probabilities $f_\ell$, $\ell<n^v$, has logarithm in base $n^v$ at most $\min(i/(2N),1)$. By B017 the slab tests transfer its law to the comparison with probabilities $1/\ell$: below relative exponent $\delta$ the expected logarithm costs $O(\delta)$ and above it all fixed Laplace moments agree in the limit. The comparison CDF is $e^{-\gamma}x$ for $0<x\le1$ by Mertens and $\sum_{d\le T}\mu^2(d)/\varphi(d)=\log T+O(1)$ as in [B018](pass-018.md). Since $e^{-\gamma}>.56145$, this justifies the initial upper.

Simultaneously update $2N\le i\le Z$ for 32 rounds by
$$
  U'_i=\min\left(U_i,
     \frac{10^{-8}Z+\sum_{j=i-N}^{Z-N-1}H_j}{i}\right),\qquad
  H'_i=\min\left(H_i,
     \frac{10^{-8}Z+\sum_{j=i-N}^{Z-N-1}U_j}{i}\right).
$$
Round $L$ down to $vi/N$ and start each subtraction at floor $n^{L/22}$. The dyadic-exponent blocks of [B025](pass-025.md), even orders $h_j=10+2\max(j-4,0)$ for $j\ge0$, including a single next-order correction, cost at most $21.25L/22$. The sum of relative corrections has limsup at most $\sum_j 2(\log2)^{h_j+1}/(h_j+1)!<4.5\cdot10^{-9}$: each fixed block has mass $\log2+o(1)$ and inverse survival $2+o(1)$, and the uniform B025 factorial majorant controls the tail. The even product and its one-block corrections therefore fit the $10^{-8}$ two-sided error. Subtract by least additional prime of exponent $w$; preserve the exact reference telescope. With $y=L/w$ the error measure tends to $(v/w)|dw|/w=dy/(i/N)$ in increasing order, and the residual ratio is $y-1$. The old errors are nonincreasing, giving the indicated lower-end indices. Fixed depth keeps the budgets bounded away from zero and fixed grid boundaries have zero limiting mass. The block products have bounded coefficients (the single corrected block is recognizable by its order), so the grouped error argument still applies.

### Price the same four-factor obstruction

On the $A$-rough parent put
$$
      w=5-\log_n Q/.64-\sum_{\ell\mid Q,\ \ell\ {\rm prime}}
                                   (1-\log_n\ell/.64)_+ .
$$
Delete nonsquarefree rows using [B005](pass-005.md): below $n^{2/3}$ the square-root lift count costs $O(n/A+n^{2/3})$, above it the norm equation and root grouping cost $n^{2/3+o(1)}$. Both are $o(W_A)$ and the weights are bounded. The positive baseline is $(1.875+o(1))(1-H_{6248})$ in units of $W_A$ as a lower bound. For a mark of exponent $u$ through $.443$ use the actual-prime upper above. Thereafter through $.64$ apply B019's integer square with radius $R=n^{(.9999-u)/2}$, so $A<R<\ell$. Impose the mark first, sieve $P$ through $R$ and $Q$ below $A$. The normalizer $G$ satisfies
$$
         V(A)G\ge \log R-(.08+o(1))\log n
$$
by B019: expand the two local odds and their product, retain auxiliary products $de\le R$, then sum the $P$ factor by the harmonic estimate to obtain $\mathbb E(\log R-\log d)_+$ for the $Q$ product. Use the verified first moment. The summed rounding cost is $O(n^{.9999}\log^{82}n)$, and $X'\sim n/(2\log n)$ gives the multiplier $2/(.8399-u)$.

On 10,000 equal cells $[l,r]$ in each of $[.08,.443]$, $[.443,.64]$ sum $(r-l)(1-l/.64)/l$ times, respectively,
$$
              1+U_{\lfloor N(.4999-r)/.08\rfloor},
                     \qquad 2/(.8399-r).
$$
Use the slab tests just proved. For an exact check round each initialized and updated error and each summand **up** to multiples of $10^{-14}$. The integers for $H_{6248}$ and the two sums on this scale are
$$
        5113135064,\qquad 140213962929891,\qquad 36598647724675 .
$$
This leaves $ .10677802217189$ before vanishing errors, hence $\sum w>.1067 W_A$ eventually. On squarefree rows $w\le5-\Omega(Q)$ and $w<1.88$ eventually, proving (6).

**Next sufficient test.** For $A$-rough squarefree rows of order four let $w_4=(1-\sum_{\ell\mid Q}(\log_n\ell/.64-1)_+)_+$. The weight just used gives
$$
      1.88\,\#\{\text{same rows of order at most three}\}
                          +\sum_{\text{order four}}w_4>.1067 W_A .
$$
With the [140 handoff](handoff-140.md)'s same central exclusion and limit order (now $W_A$ comparable to $W_Y$), a limsup far upper of $.106 W_A$ would force more than $.0003W_A$ rows with prime $P$ and at most three factors in $Q$. This is open. The [B149](pass-149.md) six-list model does not automatically apply to four factors, nor vice versa.

## B2. No upper cutoff: actual-hit parity in short blocks of starts

Use the **same additional #003 input** as B1, not a claimed replay. In particular [B113](pass-113.md)'s active band cannot occur eventually: $1-\beta\ge1/8$. Write $L=\log X$, $W=\exp(L^{.120})$, $R=\exp(L^{.110})$, $H=\lfloor X^\eta\rfloor$ for fixed $.0435<\eta\le.053$. Partition $X<n\le2X$ into consecutive blocks of $H$ starts, discarding edge blocks if necessary. Outside blocks containing a total $O_\eta(X W^{-c_\eta})$ starts, **simultaneously** for all subintervals $J$ of a block, $I\subset(0,H]$ with $|I|,|J|\ge H/R$, $r\le R$, and $a,j\bmod r$ with $((a+j)(a+j^2),r)=1$, we obtain
$$
 \boxed{\displaystyle
 \left|\frac{\sum'_{n,k}(-1)^{\#\{p\ {\rm prime}:\ p\mid n-k,\ p\nmid 2rn(n+1)\}}}
                 {\sum'_{n,k}1}\right|=o(1).}                           \tag{B}
$$
The primes in the sign are **untruncated**. The prime on the sums requires $n\in J$, $n\equiv a\bmod r$, $k\in I$, $k\equiv j\bmod r$ and **both** $P=n+k,Q=n+k^2$ prime. This is the actual pooled hit denominator, not a model or an average of individual ratios. In particular this is **not** the requested cancellation within a single start. No inference from [B149](pass-149.md)'s truncated factorization to the remaining factors is used.

### 1. Extract a short prime from the reflected coordinate

Let $h_r(m)=(-1)^{\#\{p\mid m:p\nmid 2r\}}$, counting distinct primes. On a hit the remaining exclusions $n(n+1)$ are automatic, as in [B146](pass-146.md). Take the prime set $\mathcal S$ on $(\exp(L^{.30}),\exp(L^{.65})]$ and count its factors with multiplicity by $\Omega_{\mathcal S}$. Use the one-bounded function
$$
        g_r(m)=-\sum_{p\in\mathcal S,\ p\mid m}
                      \frac{h_r(m/p)}{1+\Omega_{\mathcal S}(m/p)}.
$$
It equals $h_r(m)$ unless $\Omega_{\mathcal S}(m)=0$ or $p^2\mid m$ for some $p\in\mathcal S$. We pay both exceptions below in the **two-gate** population.

Here is the analytic estimate needed. For each fixed $C,D>0$, $\delta=H/(X W^D)$, any fixed smooth nonnegative probability density $\psi$ supported in $[-1,1]$, $q\le W^C$, $b\bmod q$ arbitrary, uniformly in $r\le R$,
$$
 \int_{X/2}^{3X}
 \left|\sum_{m\equiv b\ (q)}
           \frac{g_r(m)}{\delta m}
             \psi\!\left(\frac{\log(m/x)}{\delta}\right)\right|^2
                 \frac{dx}{x}
                \ll_{C,D,\eta,\psi}\exp(-cL^{.20}).                    \tag{B1}
$$
This is an absolute estimate; the norms need not be divided by the progression density.

Put $d=(b,q)$, write $m=du$, and expand the unit class of $u$ modulo $q/d$ in characters, of total coefficient mass one. All extracted primes exceed $2rd$ eventually, and $h_r(dv)=h_r(d)h_{rd}(v)$. Thus in the twisted Dirichlet sum for $u=pv$ the factors are $\chi(p)$ and $\chi(v)h_{rd}(v)/(1+\Omega_{\mathcal S}(v))$, up to a fixed sign. Insert a fixed smooth cutoff $\rho(m/X)$ supported in $(1/8,8)$ and one on $[1/3,4]$. By Plancherel in $\log x$ it suffices to bound the mean square integral of these sums with weight $m^{-1-it}\rho(m/X)$ and multiplier $\widehat\psi(\delta t)$ (angular convention). Beyond $|t|=X^{.97}$ the rapid decay gives a power saving by the trivial log bound since $\delta X^{.97}\ge X^{.013+o(1)}$.

**Low ordinates.** Put $E=\exp(L^{.20})$. For $|t|\le E$ separate $\rho$ by Mellin inversion, initially on real part $1/L$ and shift to $-L^{-.70}$. The $v$ series at $s=1+it+$ Mellin variable is the integral from 0 to 1 in $z$ of
$$
      \frac1{L(s,\chi)}
       \prod_\ell
       \begin{cases}
        (1-x_\ell)^{-2}, &\ell\mid 2rd,\\
        (1-2z x_\ell)/((1-z x_\ell)(1-x_\ell)), &\ell\in\mathcal S,\\
        (1-2x_\ell)/(1-x_\ell)^2, &\text{otherwise},
       \end{cases}
 \qquad x_\ell=\chi(\ell)\ell^{-s}.
$$
This follows from $\int_0^1z^j\,dz=1/(1+j)$. The last type is $1+O(\ell^{-2\Re s})$; the first two products cost $L^{O(1)}$ by Mertens since $\ell^{L^{-.70}}\ll1$ there. The prime polynomial costs $O(\log L)$ by the same bound. The reciprocal $L$-function is holomorphic here and polynomially bounded in $q(2+|\Im s|)$ by B1's disk argument. For a principal character, apply that argument instead to $L(s,\chi)(s-1)/(s+1)$, using ordinary partial summation for zeta after pole subtraction and the finite Euler factors. Hence the shifted integral is $\ll\exp(-L^{.30}+O(L^{.20}))$ by $(X/d)^{-L^{-.70}}$ and rapid decay of the smooth Mellin transform. This pays the entire low range.

**High ordinates.** For $E<|t|\le X^{.97}$ separate $\rho$ on the imaginary axis, truncating the additional height $\tau$ at $\sqrt E$. Truncate **after** restricting to dyadic prime pieces $P_0<p\le2P_0$ intersected with $\mathcal S$ and $X/(16dP_0)\le v\le8X/(dP_0)$, which cover the support. The omitted Mellin tail is $O_A(E^{-A})$ for any fixed $A$ by absolute sums. For its mean square over the long height range one can instead truncate at $\sqrt E$ with the following same norm bound: the prime sum costs $O(1)$ trivially and the $v$ sum has $L^2(dt)$ norm $O(1)$ on that range **uniformly in $\tau$** by the Dirichlet polynomial mean value bound. Indeed at length $V=X^{1-o(1)}$ its coefficient squares sum to $O(1/V)$, and $X^{.97}\ll V$; alternatively integrate off-diagonal pairs trivially at cost $O(\log V)$ in squared norm, also sufficient. Use the integral triangle inequality against the Mellin tail, not a pointwise error times $X^{.97}$.

For $|\tau|\le\sqrt E$ we have
$$
 \left|\sum_{P_0<p\le2P_0,\ p\in\mathcal S}
                     \chi(p)p^{-1-i(t+\tau)}\right|
   \ll L^{O(1)}(P_0^{-.1}+E^{-1}).
$$
Repeat B1's Perron proof for $-L'/L(s+i(t+\tau),\chi)$ to $.90$ with height between $P_0^2$ and $2P_0^2$ separated by at least one from $|t+\tau|$. The only possible pole crossed is principal and costs $O(P_0/E)$ in the log-weighted partial sums. On the left edge its polar term is bounded; the logarithmic derivative of the pole-removed function costs $O(L)$ as above. Remove prime powers and sum by parts **with the twist already included**. Pairing with the $v$ mean square, then summing the $O(L)$ pieces and integrating the Mellin transform proves (B1).

### 2. From (B1) to cancellation against the actual two prime indicators

Use the [Shao-Wang inverse of B148](https://arxiv.org/pdf/2505.16822#page=3) with $x=P$, shifts $-2k,k^2-k$ and $1\le k\le H$. This time it is the **linear** input $M=P-2k$ that matters. With $F_0,F_2$ arbitrary one-bounded functions supported on the relevant outputs, $F_0$ restricted to $X<P\le2X+H$, and
$$
                 \alpha=l/r+\gamma,\quad |\gamma|\le W/H ,
$$
we claim
$$
 \left|\sum_P\sum_{1\le k\le H}F_0(P)g_r(P-2k)
      F_2(P+k^2-k)e(\alpha k)\right|\ll XH/W .                          \tag{B2}
$$
Split the phase as $e(\alpha P/2)e(-\alpha M/2)$. Tile $P$ into intervals of length $H^2$ and use common translated boxes of length $6H^2$, cutting the middle input to the interval of possible $M$ for each tile. At inverse parameter $1/W$, a tile above the bound $6H^3/W$ gives correlation $\gg H^2 W^{-C_0}$ of $g_r$ there with a one-bounded test Lipschitz along step $\le W^{C_0}$ with constant $\le W^{C_0}/H$, for a sufficiently large fixed $C_0$. Indeed multiply the inverse step by $2r$ to remove the rational part of the modulation; its slow part fits this cost. The small-box alternative fails.

The sum of **any** such correlation magnitudes over tiles is $\ll XW^{-3C_0}$ after increasing $D$ in (B1), say $D=10C_0+10$. To see this, integrate (B1)'s inner sum against the test frozen at the nearest integer to $x$ on the chosen class, summing over classes of its step and integrating $dx$ on the tile's $M$ interval. The kernel has integral $\int\psi(u)e^{-\delta u}du=1+O(\delta)$ per integer. Boundary costs are $O(1+\delta X)$ per tile and the freezing error is $O(W^{C_0}(1+\delta X)/H)$ per integer by the step Lipschitz property. The integrated absolute sums are bounded by Cauchy from (B1) even summing all $W^{2C_0}$ choices, since the $M$ intervals have bounded overlap. This proves the stated bound, so the exceptional tiles cost negligibly even trivially, proving (B2).

### 3. Allow each block its own start interval, offset interval and residue test

First sum with $g_r(M)$ in place of the sign. Partition $(0,H]$ into at most $2R^{10}$ bins of length at most $2H/R^{10}$, choosing one representative $k_0$ in each. In that bin replace $n=P-k$ by $P-k_0$ **only for interval membership in $J$**, not for its congruence or for any arithmetic test. For each block this changes the sum by $O(H^2/R^{10})$ uniformly: at each $k$ only the two boundary strips in $P$ can change. The new sums satisfy
$$
            \sum_{\rm blocks}\sup_{J,I,r,a,j}
                    |\text{new sum}|\ll XH W^{-1+o(1)}.                \tag{B3}
$$
Indeed select maximizing tests and align block signs. For a fixed bin and fixed $r,a,j$, $P-k_0$ determines its block, so interval membership, alignment and $P\equiv a+j\bmod r$ go in $F_0(P)$ with the genuine linear prime. Smooth the indicator of $I$ intersected with the bin on the cyclic group of order $10H$ by the Fejer kernel of order $\lfloor W\rfloor$ as in [B127](pass-127.md). For each $P$ its total absolute error over $k$ is $O(H(1+\log W)/W)$. The Fourier coefficients have common majorant $O(1/(1+|l|))$ and can be absorbed after normalization into $F_0$. The separate offset congruence has absolute coefficient sum one. Apply (B2) with genuine $F_2$ to each phase and sum over the $W^{o(1)}$ choices of bins and arithmetic parameters. This proves (B3).

Markov at $H^2 W^{-1/2}$ removes blocks containing $O(XW^{-1/2+o(1)})$ starts. The original $g_r$ sum is thus $O(H^2/R^{10})$ uniformly elsewhere.

### 4. Pay the extraction error at the hit scale

The denominator is
$$
                \gg \frac{|J||I|}{r^2}\frac{(r/\varphi(r))^2}{L^2}
                       =:\mathcal V .                                  \tag{B4}
$$
Indeed also discard blocks with more than $HW^{-c/2}$ exceptional starts of B125 if the latter's exponent is $c$. This costs $O(XW^{-c/2})$ starts. The B125 local product $S_{X^{.49}}^{(r)}(n)$ has mean log bounded below in the indicated start class on $J$: discard primes above $X^{.01}$ for this lower bound at constant log cost by Mertens. Below that cutoff use the first-order expansion in B147, treating $2,3$ separately, and complete each prime at total error $O(rX^{.01}/|J|)$. The exact two collisions give summable mean terms. Removing the B125 exceptions changes this average negligibly by the uniform $O(\log L)$ log bound. Jensen and B125 prove (B4).

For $p\in\mathcal S$ the $p^2\mid M$ repetitions cost $o(\mathcal V)$ even by counting offsets in a single CRT class for each $n,p$, since $\sum_{p\in\mathcal S}p^{-2}\ll\exp(-L^{.30})$ and $|\mathcal S|=X^{o(1)}$. For $\Omega_{\mathcal S}(M)=0$ apply [B147](pass-147.md)'s upper square on the two independent progression indices of $n,k$, at the same radius $X^{.001}$ and prime cutoff $X^{.0001}$. Ignore $p\mid 6r$. Forbid $p\mid PQ$ and at $p\in\mathcal S$ also $p\mid M$. The union density is $(2+1_{p\in\mathcal S})/p+O(p^{-2})$ by counting intersections: the extra coincidences require $2k=0$ or $k(k+1)=0$ modulo $p$. Thus the independent log budget is below $.0004L$ and the same rounding proof applies. The upper is
$$
           \ll \mathcal V\prod_{p\in\mathcal S}(1-1/p)
                    \ll \mathcal V L^{-.35}.
$$
This and $H^2/R^{10}=o(\mathcal V)$ prove (B). No cancellation on the omitted starts, on a singleton, or between the signs of the prime gates follows.

**Mutual checks.** B2 checked the Dirichlet strip implication, uniform power intervals, grouped progression errors and squarefree debit, and reproduced all three directed integers in B1. B1 checked the distinct-prime extraction, Euler factors, shifted Perron and Mellin tail, the linear inverse and block approximation, and both hit-scale estimates in B2. Internal checks only. Signed: sun_r28_b1 and sun_r28_b2. Council and handoff follow separately.
