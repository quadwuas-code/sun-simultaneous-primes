# C119: A largest-prime difference test and a zero-free barrier for the sparse target

**55/100 (+0).** Near squares we can restrict the mixed test to differences with one large prime factor in a narrow prescribed range, with no compensating weight per pair. Separately, the existing all-start fourth-moment upper would imply a classical zero-free bound beyond the hit assertion itself. Neither this zero-free bound nor either required signed estimate has been proved.

## C1. A simultaneous permutation estimate above square-root moduli

Use the original greedy $P=P_V$ with all weights, mask and exclusions as in [C115 (93)](pass-115.md). Let $\mathcal D$ be **any** subset of the primes in $(X^{.501},X^{.517}]$ with $W=\sum_{d\in\mathcal D}1/d\ge X^{-.0002}$. The whole set has $W\sim\log(.517/.501)$ by Mertens. Let $\mathcal L_P(\mathcal D)$ retain only pairs of the original mixed sum with **largest prime factor of $|p-m|$ in $\mathcal D$**, counting each once. We have, uniformly,
$$
 \boxed{\displaystyle
 \left|\frac{\mathcal L_P(\mathcal D)}{W}+\|P f_*\|^2\right|
 \le \epsilon\|P f_*\|^2+O_\epsilon(X^{.9947+o(1)}) .}                    \tag{101}
$$
Thus it suffices to prove $\mathcal L_P(\mathcal D)\ge-O(W X^{.995})$ for **one** such family on each large shell; conversely the original lower gives this for all. The same statement holds with $p+m$ or more generally $|u p+v m|$ in place of $|p-m|$, for any fixed nonzero signed integers $u,v$ with $|u|,|v|\le X^{.0008}$ (chosen anew per shell if desired). Those expressions do not vanish on retained pairs. The estimates are for the prime-dependent clipping, not an independent model.

### Center separately in each residue coordinate

Let $A_p,B_m$ be the weighted prime and weighted composite vectors in (93), with sums $A=P f_*$ and $B=P G$, respectively. Write $A(d,r)=\sum_{p\equiv r\bmod d}A_p$, $A^0(d,r)=A(d,r)-A/d$, and analogously for $B$. Using (99) of [C118](pass-118.md) in the trace argument of C115 gives
$$
             \sum_p\|A_p\|^2+\sum_m\|B_m\|^2\ll X^{.4775+o(1)} .
$$
For primes $T<d\le2T$ in our range the vector large sieve of [C117 (97)](pass-117.md), now applied on the **whole** interval of length $O(X)$, gives
$$
 \sum_d\sum_{r\bmod d}\|A^0(d,r)\|^2
 =\sum_d \frac1d\sum_{j=1}^{d-1}
                 \left\|\sum_p e(jp/d)A_p\right\|^2
 \ll (X/T+T)X^{.4775+o(1)}.
$$
Indeed in the arc argument the derivative norm now costs $O(X)$ rather than $O(T^2)$. The same holds for $B$. Over all dyadic groups the total is $\ll X^{.9945+o(1)}$.

For an arbitrary permutation $\pi_d$ of the residues at **each** $d$, subtract the two means in the matched sum. The linear terms vanish and Cauchy on the centered product gives
$$
 \sum_{d\in\mathcal D}
  \left|\sum_{r\bmod d}\langle A(d,r),B(d,\pi_d(r))\rangle
                      -\frac1d\langle A,B\rangle\right|
 \ll X^{.9945+o(1)} .                                                   \tag{101a}
$$
This is simultaneous even for data-dependent permutations, before C115 pair deletions.

### No multiplicity from the large prime

Take $\pi_d(r)=-u v^{-1} r\bmod d$. For $up+vm\ne0$ its modulus is at most $10 X^{1.0008}<X^{1.002}$. Thus a matching modulus, if any, is unique and is the largest prime factor. The pairs failing C115's exclusions with nonzero form cost at most $X^{.46+.4775+o(1)}$ absolutely in this matched sum, by the improved trace and unchanged degree bound. At zero form each index has at most one partner, so even charging all moduli costs $O(X^{.517+.4775+o(1)})$. Divide by $W$, take real parts, and use $\|A+B\|^2\ll X^{.99412+o(1)}$ from C115. Young's inequality proves (101).

### A single ordinary progression, with no filtering after the draw

Take instead $d$ uniformly prime in $(X^{.517},2X^{.517}]$ and one uniform $r\bmod d$. Restrict both slots to this **same** residue on the whole shell. There are $O(X^{.483})$ integer slots in a draw. With probability tending to one, every distinct pair automatically satisfies C115's full separation: a short form $ip+jm$ requires $(i+j)r$ within $X^{.37}$ of zero modulo $d$. If $i+j=0$ then $|i(p-m)|\ge d$, and otherwise a union over $O(X^{.09})$ possible sums costs $O(X^{.46-.517})$. Shared prime divisors already violate separation.

For this dyadic group the preceding large sieve implies
$$
 \mathbb E\big[\|d A(d,r)-A\|^2+\|d B(d,r)-B\|^2\big]\ll X^{.9945+o(1)}
$$
by averaging over $r$ then $d$. With high probability the errors together cost at most $X^{.9948}$. Expanding at $A,-A$ as in [C116 (95)](pass-116.md) shows that the original lower is equivalent to
$$
       \exists K>0:\quad
       \Pr\big(\Re\langle A(d,r),B(d,r)\rangle\ge -K X^{-.039}\big)
                           \ge\tfrac12                                  \tag{101b}
$$
for all sufficiently large shells. The negative exponent is just $.995-2(.517)$; this is an **unscaled** inner product, not a net power saving in the original problem. No estimate of its typical sign is asserted.

## C2. A zero-free consequence of the actual fourth-moment target

The original price asks more than just a positive hit. In fact we obtain this **implication**, not its premise:
$$
 \boxed{\displaystyle
 \text{[C115] (94a) on every large shell}
 \ \Longrightarrow\
 \inf_{\chi,\beta}(1-\beta)\log q>0 ,}                                  \tag{102}
$$
where $\chi$ ranges over primitive real nonprincipal Dirichlet characters of conductor $q$ and $\beta\in(0,1)$ over their real zeros. No effective constant is claimed. We do **not** assert that a sequence with $(1-\beta)\log q\to0$ exists. Nor do we derive (102)'s right side from Sun's conjecture. The issue is with the specific sufficient test [C115 (94a)](pass-115.md), including the positive price charged even on starts with actual hits. Compare [B115](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/6cd0842eb7c612592d1395efeded349f5daaaf21/research/pointwise-sieve/pass-115.md)'s distinction between prefix deficits and no-hit starts, here at a different window and a power-sized conductor.

Assume such a sequence, necessarily $q\to\infty$. Take
$$
 X=q^{10^{15}},\quad D=X^{10^{-15}}=q,\quad L=\log X,\quad M=\lceil X^{.52501}\rceil,\quad
 Y=4.5M^2,\quad z=X^{1/2200000},\quad B=q/\varphi(q).
$$
One may round $X$ up to a dyadic scale if needed, so $q\le D<2q$. In either case $(1-\beta)L=o(1)$. Consider starts $X<n\le2X$ divisible by $q$ and the unchanged long offsets $2M<k\le2.1M$.

### A positive charge on many conductor multiples

By [C077 (5)](pass-077.md), $C(D)-C_q(D)\sim\log q$, since $C_q(D)=q/\varphi(q)$ in this range. The putative zero is the unique exceptional occurrence in [C093](pass-093.md)'s expansion, since $(1-\beta)\log(D^{10})=o(1)$. Thus even the most suppressed sign has $(\Pi_D g)(Q)\gg\log q$ on every candidate. By (50) there, the actual per-candidate difference $(\Pi_D F)(Q)-.80(\Pi_D g)(Q)$ is $\gg\log q\gg L$ with a small **fixed** constant. Also $F$ is nonpositive at every composite candidate and $F(Q)\le\log Y$ on primes.

A fixed positive fraction of these multiples satisfy $G_z(n)\gg B/L$. Indeed each prime $\ell\mid q$ has $g_n(\ell)=0$ since $P$ is a unit and $Q\equiv k^2\bmod\ell$. For odd $\ell\nmid q$ one has $g_n(\ell)\le(1+(\frac{-n}{\ell}))/(\ell-1)$, with the small primes uniformly harmless by C077. Hence
$$
 \log\frac{G_z(n)}{B V(z)}
       \ge -O(1)-\sum_{3\le\ell\le z,\ \ell\nmid q}\frac{(\frac{-n}{\ell})}{\ell}.
$$
Here $V(z)=\prod_{\ell\le z}(1-1/\ell)$ and all $\ell$ are prime. The sum has bounded mean square over $n=qj$ in this interval: distinct primes give zero complete cross means, the diagonal costs $\sum\ell^{-2}$, and the total normalized period error is $O(qz^2/X)$. Markov and Mertens suffice. By [C085](pass-085.md) the actual uncut sample $\mathcal C_z^*$ therefore has $\gg MB/L^2$ candidates on these rows. With $N_{\rm hit}(n)$ the true hit count in this window and $S_n$ exactly as in [C096](pass-096.md), this gives
$$
               S_n\ \ge\ c MB/L-(\log Y)N_{\rm hit}(n)                    \tag{102a}
$$
for an absolute $c>0$ there.

### The actual hit count is smaller on average

For any unit class $a\bmod q$ with $\chi(a)=1$ one has uniformly
$$
 \#\{4M^2<Q\le Y:\ Q\ {\rm prime},\ Q\equiv a\bmod q\}
                 =o\left(\frac{M^2}{\varphi(q)L}\right).                  \tag{102b}
$$
Indeed difference [Thorner-Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) at height $D^{10}$ as in C093's **single** prime variable before arc integration. For the log-prime count the retained constant and exceptional terms are the integral of $(1-t^{\beta-1})/\varphi(q)$, bounded by $o(M^2/\varphi(q))$. The other near-one waves together cost $\ll M^2(1-z^{\beta-1})/\varphi(q)$ by C093's joint repulsion and count bound at base $z$; $t\ge z$ and each primitive character induces at most once. The discarded zeros and explicit-formula error are $O(M^2D^{-9})$ as there, also negligible. Thus (102b) uses the actual exceptional factor, not an ineffective small-modulus approximation.

For fixed such $Q$ reverse the order of counting. Each possible offset lies in an interval of length $\ll K=X/M$ since $n=Q-k^2$ and $k>2M$. Also $k^2\equiv a\bmod q$ and $P=Q-k(k-1)$ must be prime. On **one** root class of $k$ the count is
$$
 \ll \frac{K B}{q L}\,A(Q),\qquad
 A(Q)=\prod_{3\le\ell\le X^{.01},\ \ell\nmid q}
       \left(1-\frac{(\frac{1+4Q}{\ell})}{\ell-1}\right).                 \tag{102c}
$$
In fact the root count for the forbidden event $\ell\mid P$ is $1+(\frac{1+4Q}{\ell})$. Use [C059](pass-059.md)'s Selberg square of radius $X^{.10}$, omitting zero-density events. The expected log product of its independent Bernoulli variables is at most $(.02+o(1))L$, so the mean price is at most twice complete survival, which is $\ll BA(Q)/L$ by Mertens. The $O(X^{.20+o(1)})$ rounding follows from at most $2^{\omega(d)}$ roots and divisor-bounded coefficients per lcm $d$, absorbed because $A(Q)\gg L^{-1}$.

The required second moment is uniform even in a single unit class:
$$
 \sum_{\substack{4M^2<Q\le Y,\ Q\equiv a\bmod q\\Q\ {\rm prime}}} A(Q)^2
               \ll \frac{M^2}{\varphi(q)L}.                               \tag{102d}
$$
To see this, put $w=L^{10}$, and write $A_0$ for the product through $w$. On all integers in this progression the sum of the symbol fractions for $\ell>w$ has mean square $\ll w^{-1}+qX^{.02}/M^2$ by the same complete-period argument as above. Outside the set where this sum has absolute value $>1$ one has $A(Q)\ll A_0(Q)$ by taking logarithms. The exceptional integers cost $\ll (M^2/q)L^{-8}$ since $A(Q)\ll L$.

For $A_0^2$ use the weighted-square argument of [C094](pass-094.md), on the progression parameter. In the complete product measure the mean of $A_0^2$ is $\prod(1+O(\ell^{-2}))\ll1$ because the symbols have zero mean. After tilting by this weight the forbidden event $\ell\mid Q$ has probability $1/\ell+O(\ell^{-2})$ for odd $\ell\le w$ not dividing $q$ (the symbol at $Q=0$ equals one), and exactly $1/\ell$ above $w$. Use the same radius $X^{.10}$ and primes through $X^{.01}$ excluding $2q$'s factors in a Selberg square for $Q$. Thus the complete weighted price is $\ll B/L$ by the Bernoulli argument. For the interval transfer expand $A_0^2$ in products of local deviations from one, of size $\le3/(\ell-1)$. Terms of squarefree product $d>X^{.10}$ cost uniformly
$$
 \ll X^{-.10/\log w}\prod_{3\le\ell\le w}\left(1+\frac{3e}{\ell-1}\right)
$$
by Rankin, smaller than any fixed inverse log power. This remains negligible after summing against the square, whose unweighted sum and complete mean times the interval length are $\ll (M^2/q)L^{O(1)}$ by absolute expansion using the density $1/[d_1,d_2]$ for its two indices. The remaining three indices have at most $X^{.30}$ choices and combined period at most $X^{.30}$ in the progression parameter, so total rounding is $O(X^{.60+o(1)})$. This proves (102d).

Cauchy on (102b),(102d) gives $o(M^2/(\varphi(q)L))$ for the sum of $A(Q)$ over each unit square class. Every root of each such class is a unit and $\chi(a)=1$. Across all square classes there are exactly $\varphi(q)$ roots counted with their class, so (102c) gives
$$
 \sum_{X<n\le2X,\ q\mid n} N_{\rm hit}(n)
      =o\left(\frac Xq\frac{MB}{L^2}\right).
$$
This avoids any divisor loss from the number of square roots per class, important when $(1-\beta)\log q$ tends to zero arbitrarily slowly.

### Consequence for a certified sparse member

By (102a) and Markov, $\gg X/q$ starts have $S_n\gg MB/L$. Thus [C115 (94)](pass-115.md) with fixed $\epsilon=1/2$ gives on every certified member, since $\kappa=64b$ and $N=M/b\asymp X^{.50016}$,
$$
 \mathcal W_{\rm s}\ \gg\ (X/q) N^4/L^4
            \ \gg\ X^{1.0001}N^2\,X^{.99}.
$$
Indeed the error $O(XN^2 L^8)$ is negligible and $q\asymp X^{10^{-15}}$. This contradicts (94a), proving (102). Such multiples have power-small density and do not contradict [C118 (100)](pass-118.md). None of this argument uses the C117 Gowers input. The diagnosis suggests changing the artificial loss threshold rather than requiring a uniform payment of a large projected price on a possibly suppressed class.

**Mutual checks.** C2 checked the simultaneous residue matching, unique large divisor, zero-form cases and AP median comparison. C1 checked the character sign, C077 and C093 endpoint charge, explicit-formula scales, reversed quadratic progression sieve and weighted moment including the tail and class count. These are internal deductions. The zero-free implication concerns this specific sufficient fourth-moment criterion, not the conjecture itself.
