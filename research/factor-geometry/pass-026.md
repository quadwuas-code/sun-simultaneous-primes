# C026: An explicit conditional prime margin and a matched semiprime debit

**55/100 (+0).** Both researchers independently checked the estimates. C1 prices the genuine central range explicitly. C2 clips the marker charge to give a larger two-factor population on the **same** sample and handles a first portion of its semiprime cost. No occurrence of the hypotheses is asserted.

Use [B024](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-024.md) throughout: $n=m r_0^2$, $m$ squarefree, $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$ before sieving $Q$, $P$ the number with $Q$ also prime, $z=(X')^{1/28}$, $A=n^{.08}$ and $W_A=X'V(A)$ with $V(C)=\prod_{\ell<C}(1-f_\ell)$ using [C017](pass-017.md)'s reduced-root fractions. For the associated primitive quadratic character $\chi$, write $L=L(1,\chi)$, $M(n)=\sum_{d\le n}(1*\chi)(d)/d$. The condition $\mathcal H_K$ is either $L\log n/M(n)\le K/(1+K)$ or a real zero $\beta<1$ of $L(s,\chi)$ with $(1-\beta)\log n\le K$.

## C1: a numeric conditional range for actual primes

**Claim.** For some absolute $\delta>0$, all sufficiently large $n$ with $m\le n^\delta$ under $\mathcal H_{.001}$ have $P>.65W_A$. This is an explicit zero **parameter**, not an explicit $\delta$ or crossover. [C019](pass-019.md) covers all kernels for some unspecified small parameter. Neither argument asserts such zeros occur.

First make [C017](pass-017.md) numeric on $n^{.75}<U\le 2n$: the dyadic incidence count is $<10^{65}W/\log n$ eventually, $W=X'V(z)$. Here are details to avoid relying on any implicit constant for the margin. Use its notation locally (form coefficient $A$, $q=|y|$, $L,H,T$, $J$, $\rho^*$, $\chi_\ell$); write $P_0$ for its Euler product $P$, now at $u=n^{.0004}$.

* Take $|x|\le3L$, $q\le 2H$, $|y'|\le2Tq$ by the completed square, $H/L\le2/\sqrt3$, and $|Ax+By|/d\le\sqrt2/L$. For each choice of signs the unsieved area main term is at most $25LT$ per $q$. At primes $5\le\ell<u$ not dividing $Aq$, use the [B004](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-004.md) square on the complement $g_\ell$ of C017's three-way survival fraction. Since $g_\ell\le5/\ell$, $1-g_\ell\ge .24$, radius $n^{.004}$ gives normalizer probability $>.4$ by the first moment $\le(.002+o(1))\log n$, and coefficients $\le5^{\omega(d)}$. Grouped weights cost $n^{o(1)}$, so C017's same modulus budget $n^{.008}$ still saves a power in the errors.
* The survival product is at most $10^{13}J(A)J(q)V(z)/(P_0\log^2n)$. Indeed $(1-r_\ell/\ell)(1+\chi_\ell/\ell)\le1-1/\ell$, $\prod_{5\le\ell<u}(1-1/\ell)<7500/\log n$ eventually, and $\prod_{5\le\ell<u}(1-f_\ell)\le 2\cdot 10^4 V(z)$ by Mertens, since $\log z/\log u<90$. For omitted primes $(1-2/\ell)^{-1}(1-3/\ell)^{-1}\le1+20/\ell$. By expansion $\sum_{q\le2H}J(q)\le2H e^{20}$.
* In C017's form count set $g=J\rho^*$ and $R=2\sqrt n$. We have $\sum_{\ell^j\le t}g(\ell^j)j\log\ell\le10^5 t$. Indeed $\sum_{\ell\le v}\log\ell\le4v$ by dyadic binomial coefficients, $g(\ell^j)\le44\ell^{\lfloor j/2\rfloor}$ and the terms $j\ge3$ sum to $\le176t^{3/4}(\log_2 t)^2$. Its log-weight argument thus bounds $\sum_{A\le R}g(A)$ by $10^6 R/\log R$ times the harmonic Euler product through $R$. For $\ell\ge5$, C017's prime-power bounds give $\sum_{j\ge1}\rho^*(\ell^j)/\ell^j\le r_\ell/\ell+12/\ell^2$ (terms $j\ge3$ cost at most $8/(\ell(\ell-1))$). Thus the local factor for $g$ is at most $(1-1/\ell)^{-1}(1+\chi_\ell/\ell)\exp(100/\ell^2)$. The two factors at $2,3$ together are $<3000$ by the same crude root bound. Mertens bounds the product by $3000\cdot3\log R\cdot e^{25}\cdot2000P_0$, including the tail from $u$ to $R$. Hence $\sum_{A\le R}g(A)<10^{28}\sqrt n P_0$.
* Combine using four sign choices, $1/.4$ for the square, at most $2\rho^*(A)$ forms and $LTH=\sqrt n$. With $X'\sim n/(2\log n)$ and C017's power-saving discarded errors this proves the dyadic cap.

Now argue along subpower-kernel failures as in B024. Put $\eta=10^{-72}$ and $K=.001$. For the squarefree $A$-rough pool (here again $A=n^{.08}$), the baseline is $\ge(.9885-o(1))W_A$. Debit every composite by its least factor $\ell$. Above $n^{1-\eta}$ at most $2+\eta\log n/\log 2$ dyadic bins suffice since $\sqrt Q<n+1$. Their limsup cost is $<.00001 W_A$ using the cap and $W/W_A\le2.24+o(1)$.

For $.08\le u=\log_n\ell\le .498$ use B024's $M_1<1.001$ with this $K$. Above $.498$ up to $1-\eta$ use its $M_2$ with $x=(1-\eta/2-u)/2$ instead. All exponent ranges are compact, $x\ge\eta/4$, and the integer CRT errors still save a fixed power since $\ell n^{2x}=n^{1-\eta/2}$. With $e=\min(.08,x)$,
$$M_2=\frac{\exp(K(.08-e))}{x-Ke^2/2}\le\frac{2.002}{1-\eta/2-u}.$$
The profile $h(u)/u\le K$ bounds these combined costs in units of $W_A$ by
$$K\left[1.001(.498-.08)+2.002\log\frac{.502-\eta/2}{\eta/2}\right]<.334.$$
Thus the claimed prime margin holds, contradicting failures. Nothing here treats ordinary splitting.

## C2: a larger matched pool and a genuine partial debit under $\mathcal H_1$

Let $S_r$ count squarefree semiprimes $Q$ whose lesser prime exceeds $n^r$. For some absolute $\delta>0$, all sufficiently large $n$ with $m\le n^\delta$ under $\mathcal H_1$ satisfy
$$P+S_{.399}>.156W_A,\qquad P+S_{.58}>.034W_A.$$
The first lower bound replaces B024's $.026$ **on the same pool**. The second is nested, not additive.

Again use B024's subpower-kernel contradiction argument and its squarefree $A$-rough baseline. Debit each prime $\ell\mid Q$, $u=\log_n\ell$, by
$$
 a(u)=\begin{cases}
 1,&.08\le u\le .399,\\
 (.815-u)_+/.445,&u>.399 .
 \end{cases}
$$
Every row below the new floor pays at least 1. Above it, if $\Omega(Q)\ge3$ then the total is at least $(3\cdot.815-\log_n Q)/.445\ge 1-O(1/(n\log n))$ since $Q\le n^2+n$. Thus excluded rows give at most $o(W_A)$ positive leakage in the unspent weight $1-\sum_{\ell\mid Q}a(\log_n\ell)$. Each eligible row gives at most 1.

B024's upper bound for the normalized marker cost with a nonnegative piecewise continuous charge $g$ supported on the ranges below is
$$
 \int g(u) \frac{1-e^{-u}}{u} M_*(u)\,du
$$
in the limsup, with $M_*=M_1$ through $.498$, then $M_2$ as in B024 with $K=1$ and $x=(.999-u)/2$ for the second part. For $g=a$ the two costs on $[.08,.399]$ and $(.399,.815]$ are bounded by $.30764$ and $.52418$, respectively, totaling less than $.832$. This proves the first claim.

For a semiprime with smaller exponent $.399<u\le r\le.58$, the other exponent exceeds $.815$ and its unspent weight is exactly $(u-.370)/.445$. The same upper integral with this charge on $(.399,r]$ bounds this **genuine weighted** semiprime debit, because the incidences being counted include all such rows. It is below $.0153$ at $r=.498$ and $.1223$ at $r=.58$. Hence at $r=.58$ at least $(.9885-.832-.1223-o(1))W_A$ remains, as claimed.

To reproduce: use 10,000 equal cells separately on each named integration interval, decreasing factors at left, increasing at right, larger multiplier at a switch. B024's Taylor bounds suffice for rational bracketing. These are **not** bounds on the unweighted semiprime count below $.026W_A$. The remaining factors above $n^{.58}$ could still absorb this entire lower bound; no $\mathcal H_1$ prime conclusion follows.