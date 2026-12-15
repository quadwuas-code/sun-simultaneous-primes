# C031: A fixed ordinary central strip and average moving-root dispersion

**55/100 (+0).** Both workers checked the two lines. This is a fixed-width saving against part of an existing lower bound, not a positive prime-pair lower bound. No special zero hypothesis.

Use $n/2<k\le n$, $p=n+k$ prime, $Q=n+k^2$, $X'=\#\{p\}$ before sieving $Q$, $a=.08$, $A=n^a$, $W_A=X'V(A)$ as in [C030](pass-030.md). Use [B021](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-021.md)'s $\mathcal R$: $Q$ squarefree, $P^-(Q)\ge A$, at most four factors, no pair of distinct prime factors with product $\le n^{.21}$. Always count rows, not ordered factorizations. Statements in the two sections have **different exceptional sets**.

## C1: ordinary determinant strip on the actual sample

For every sufficiently large square, and for every $n\in[Y,2Y]$ for sufficiently large $Y$ except for $O(\log Y)$ possible squarefree kernels, put $\eta=4.5\cdot10^{-8}$. Then the **actual semiprimes** in $\mathcal R$ with smaller prime $d\ge n^{1-\eta}$ number $<.00127W_A$. In particular deleting them retains $>.00133 W_A$ of $\mathcal R$. This is a very small but fixed exponent interval (not just $o(\log n)$ dyadic bands). No useful crossover is asserted.

### Replication of the determinant accounting

Use [C017](pass-017.md), [C028](pass-028.md), [C029](pass-029.md); $A_0$ denotes the leading form coefficient. For a proper class of primitive forms $[A_0,2B,C]$ of determinant $n$, primitive vectors of norm at most $Z$ contribute $\pi Z/(2\sqrt n\zeta(2))+o_n(Z)$ after dividing by $\{\pm I\}$; $n>4$ excludes any extra proper stabilizer by C029's integral rotation argument. Completion to determinant one and shear sends their orbits bijectively to the primitive root data. At $\ell\mid2n$ the deleted roots have all $\ell$ lifts because the derivative vanishes; at other primes no deletion is needed. Thus $\gcd(A_0,2B,C)=1$ is used, and the class factor is $2\sqrt n\zeta(2)L H_0/\pi$, not twice this. Actual rows qualify: any common odd prime would divide $p$ and $k$, and $d$ is odd. Simultaneous negation fixes $k$ and lets us keep $q=y>0$ only.

For $\ell\mid q$ and $\ell\nmid A_0$, fixing $x'$ mod $\ell$ requires $x_0 y'\equiv1+q x'\pmod{q\ell}$; the right side is a unit, giving density $\varphi(q)/(q^2\ell)$ before the other progressions. The pairing reduces to $A_0 x_0 x'+B$ modulo $\ell$, hence $k$ is uniform. For $\ell\mid(A_0,q)$ there is no survival. Averaging with the cases $\ell\nmid q$, including $\varphi(q)/q$, gives $(1-1/\ell)K_\ell=c_\ell$ either way. The primitive Euler sums $E_\ell$ are $1+1/\ell$ at $\ell\mid 2n$ by telescoping, and elsewhere $1$ or $(\ell+1)/(\ell-1)$ for $r_\ell=0,2$. Hence $E_\ell c_\ell (1-r_\ell/\ell)=1-\ell^{-2}$, including at $2$. The half-annulus $s=v_0^2+w_0^2\in[1,2]$, $v_0>0$, contributes $(\pi/2)\int_1^2(1/(2s))\,ds=\pi\log2/4$ with the pairing constraint. Combined with $L_0TH=\sqrt n$ and $n/(X'\log n)\to2$, this leaves exactly $\log 2$ times the Euler and sieve factors per bin.

Numerically C029's conditional final strip expression is $.2755362$ to rounding. For C030 the three recursion indices are $580,448,298$, multipliers $<1.045,1.280,4.156$; the first floor change costs at most $t=2\log(.05\cdot28/1.3)<.149$, and $e^{.149}(.99717-1.046\cdot.149)>.976$. At the stated Poisson endpoints $.289,.005$, the left ratios exceed $.00001258,.00001243$, respectively, exceeding their targets $.0000125,.000010$. With **$.05$, not $.08$**, $F_1(.01595)>.00008527$, $F_2(.029)>.0000027175$; the integer and determinant prices are below $.235,.317$ in units of $W_a$ of C030. These checks do not transfer C030's conditional prices to ordinary inputs.

### Ordinary Euler normalization

Work on the convergent slab tests of [B017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-017.md), with prime measure $du/u$ on $(0,1]$. Use three independent-product comparisons, each separately:

* the Bernoulli products with probabilities $f_\ell$ and $r_\ell/\ell$ below $A$;
* the product over $\ell\le n$ with powers $\ell^j$ of probabilities proportional to $a_\chi(\ell^j)/\ell^j$, $j\ge0$, $a_\chi=1*\chi$ for the primitive input character.

Their log-base-$n$ limits are the canonical Bernoulli $1/\ell$ limits at cutoffs $n^a,n^a,n$, respectively. Indeed on any fixed band away from zero, the Laplace log equals the sum of the first-order terms up to $o(1)$ by $\sum_{\ell\ge n^\epsilon}\ell^{-2}=o(1)$ and $a_\chi(\ell^j)\le j+1$. Anomalies at divisors of $2n(n+1)$ cost $o(1)$ there. Below $n^\epsilon$ the expected log-base-$n$ contribution is $O(\epsilon)+o(1)$ by log-Mertens. At cutoff $n^b$ the canonical law has density $e^{-\gamma}/b$ through $[0,b]$ by the squarefree harmonic sum and Mertens as in [C030](pass-030.md).

Write $\Pi=\prod_{\ell\le n}\sum_{j\ge0}a_\chi(\ell^j)/\ell^j$. The third comparison on $[1/2,1]$ gives $(M(n)-M(\sqrt n))/\Pi\to e^{-\gamma}/2$. By [B023](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-023.md)'s harmonic estimate the numerator is $L\log n/2+o(1)$. Thus $L\log n/\Pi\to e^{-\gamma}$; no smallness of $L$ is assumed. Consequently [C029](pass-029.md)'s Euler step with $D_A=\prod_{\ell<A}(1-r_\ell/\ell)$ gives
$$
 \limsup \zeta(2)L\log n\,H_0 D_A\prod_{\ell\le Y_0}c_\ell
 \le (1+O(1/Y_0))e^{-\gamma}/a.
$$
Indeed $H_0\Pi=(1+o(1))\prod_{\ell\le n}E_\ell$, and the tail costs $\exp(\int_a^1du/u)=1/a$.

For $x=.0312$, $R=n^x$, the determinant square normalizer $G$ satisfies
$$
 \liminf G V(A)D_A/\log n\ge F=(.56145/a)^2 x^3/6>.00024931.
$$
Use C030's lcm restriction with one harmonic sum and the first two comparisons, integrating $(x-u-v)_+$ against the two independent canonical laws. Discard $A_0<n^{.4999}$ as in C017 (the trivial per-form bound and C016's root count apply at any fixed exponent below $.5$). Now $H\ge n^{(.4999-\eta)/2}$ and $4x=.1248<(.4999-\eta)/4$. Thus all of C029's summed progression errors save a power. The large-prime local omissions and class-average correction there pass unchanged, with the same order of limits: $n$ first, then $Y_0\to\infty$.

Sum at most $\eta\log n/\log2+O(1)$ bins from $n^{1-\eta}$ to $n$ ($d\le\sqrt Q<n+1$). The normalized limsup is at most
$$
 \eta\frac{.56146}{aF}<.00127 .
$$
B017's finite-test argument with slack gives the asserted exceptional set. Use B021's $|\mathcal R|>.0026W_A$ for the remaining mass. Every retained row could still be composite.

## C2: distribution in moving root classes almost up to exponent one

For fixed $1/2<\theta<1$, $\epsilon>0$, $A_1,B_1>0$, all $Y<n\le2Y$ outside $O(Y^{\theta+\epsilon})$ **integers** satisfy
$$
 \sum_{\substack{d\le Y^\theta\\d\ {\rm squarefree}}}\tau(d)^{B_1}
 \sum_{\substack{a_0\bmod d,\ (a_0,d)=1\\(a_0-n)^2+n\equiv0\bmod d}}
 |E_n(d,a_0)|\ll Y/(\log Y)^{A_1},
$$
where $I_n=(3n/2,2n]$, $E_n(d,a_0)=\#\{p\in I_n:p\equiv a_0\bmod d\}-X'/\varphi(d)$. Constants depend on the fixed parameters. This weights the **actual** reduced root classes of each $n$; it does not estimate simultaneous primality.

Since $p>d$ here, split the character expansion of $E_n$ into primitive conductors $r\mid d$, $r>1$, with sums $S_\chi(n)=\sum_{p\in I_n}\chi(p)$. Set $\rho=(1.5-\theta)/2<.5$, so $1-\rho<\theta$. For $1<r\le Y^\rho$ Möbius inversion and orthogonality give
$$
 \sum_{\chi\bmod r}^{*}\overline{\chi(a_0)}S_\chi(n)
 =\sum_{s\mid r}\mu(r/s)\varphi(s)E_n(s,a_0).
$$
There are at most $2^{\omega(d)}$ root classes. For fixed $s$, summation over $r,d$ with $s\mid r\mid d$ therefore costs at most
$$
 \varphi(s)\sum_{\substack{d\le Y^\theta,\ s\mid d\\d\ {\rm squarefree}}}
 \frac{\tau(d)^{B_1+2}}{\varphi(d)}
 \ll \tau(s)^{B_1+2}(\log Y)^{O_{B_1}(1)}
$$
by Mertens. Thus [B013](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-013.md)'s divisor-weighted Bombieri–Vinogradov argument at this fixed exponent gives arbitrary log savings for this part for each $n$.

For the larger conductors write $E_n^>$ for their contribution including $1/\varphi(d)$. To handle $\max_n$ first expand $I_n$ into $O(\log Y)$ disjoint aligned dyadic blocks $J$ in $[1,4Y]$. Use Cauchy and sum over all possible blocks. On a block use the same primitive-character sums restricted to the block (no assertion of equality with the imprimitive version on arbitrary blocks). Parseval over units gives
$$
 \sum_{d\le Y^\theta}\sum_{a_0\bmod d}^{\times}\max_n |E_n^>(d,a_0)|^2
 \ll\log Y\sum_J\sum_{Y^\rho<r\le Y^\theta}
 \left(\sum_{\substack{d\le Y^\theta\\r\mid d}}\frac1{\varphi(d)}\right)
 \sum_{\chi\bmod r}^{*}\left|\sum_{p\in J}\chi(p)\right|^2,
$$
with the outer $d$ squarefree. The parenthesis is $\ll (\log Y)^{O(1)}/r$. Apply B017's primitive large sieve on dyadic $r\asymp R$, using the interval length cap $O(Y)$ and $\sum_J\#\{p\in J\}=O(Y\log Y)$. The result is
$$
 \ll(\log Y)^{O(1)}\sum_{R\ {\rm dyadic}}\frac{(Y+R^2)Y}R
 \ll Y^{1+\theta}(\log Y)^{O(1)} .
$$

Finally on $d\asymp D$ there are $\le D Y^{o(1)}$ pairs $(d,a_0)$ to sum for each input. For fixed $d,a_0$, the root congruence is **monic quadratic in $n$**, hence has at most $2^{\omega(d)}(1+Y/d)$ such inputs by squarefreeness. Cauchy on each input, summation over $n$ and the preceding maximum bound give the second moment of the large-conductor left side $\ll Y^{2+\theta+o(1)}$, even including the divisor weights and dyadic recombination. Chebyshev gives the assertion.

**Limit.** A sparse set of inputs, possibly including every square, can escape the second result. It cannot simply be used in a pointwise argument. Even at this level a single marked factor need not resolve the remaining parity problem. Jointly checked by C1 and C2.
