# A383: Both all-P cap signs are occupied; a separate paired narrow-core price

**R62 Persistent. 50/100 (+0).** The open obligation remains the exact signed C134 fee on the true same-offset candidate list, not the sign of a part or occupancy of noncandidates. The original strict high-by-long test and every-start conjecture remain open. #384 is external primitive Dirichlet GRH, distinct from #003. See [A381](pass-381.md), [A382](pass-382.md), and [XR018 §3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-018.md).

## A1. There are actual opposite-sign cap masses above the fee scale

Keep A381's exact all-true-linear-prime window $\mathcal P$ and rough subset $\mathcal Z$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $z=X^{1/2200000}$ and the original admitted rows. Under #384, let $N_j$ count real $k\in\mathcal P$ for which the actual small support of $Q=n+k^2$ is exactly $j$ distinct primes in $(\sqrt z,z]$; require these primes to be split at $-n$ and not divide $n(n+1)$. For $j=1,2$,
\[
 N_j\asymp |\mathcal Z|\gg C_n,\qquad
 |\mathcal Z|\asymp I V_n(z),\quad I=\int_V\frac{du}{\log(n+u)}.    \tag{A383.1}
\]
Here $f_{r,n}=\#\{a\bmod r:(a,r)=1,\,(a-n)^2+n=0\bmod r\}/\varphi(r)$ and $V_n(z)=\prod_{r\le z}(1-f_{r,n})$. Indeed $f_2=0$ by oddness, $f_3\le1/2$, and otherwise $f_r\le2/(r-1)$. Mertens and the summable quadratic correction give the dimension-two upper product condition with a fixed constant and $V_n(z)\gg L^{-2}$.

Let $\mathcal S$ be the above split-prime band with the exceptional divisors omitted. At each of these primes both roots are $P$-units: a root at $P=0$ requires $p\mid n(n+1)$. The primitive negative discriminant character has conductor $\le8X$; #384 and partial summation give
\[
 \sum_{p\in\mathcal S}(p-1)^{-1}=\tfrac12\log 2+o(1),\qquad
 \sum_{p\in\mathcal S}(p-1)^{-2}=o(1)
\]
uniformly; at most $O(1)$ divisors of $n(n+1)$ fell in this power band. For fixed unordered $J\subseteq\mathcal S$, $|J|=j\le2$, force $a=\prod_{p\in J}p\mid Q$ and sieve away all other primes through $z$. On squarefree $d\le X^{.02490}$ supported on those other primes, CRT gives $2^j\prod_{r\mid d}(\varphi(r)f_{r,n})$ actual unit classes for $P$ modulo $ad$. The genuine prime AP count per class is $I/\varphi(ad)+O(X^{1/2}L^{O(1)})$ by #384 at the two endpoints. Thus the main for the sieve is $I\prod_{p\mid a}f_{p,n}$, with the ordinary multiplicative local factors for $d$.

Apply the [Diamond–Halberstam–Richert](https://doi.org/10.1016/0022-314X(88)90046-7) dimension-two upper and lower sieve (log level/log $z=54780$, beyond its limit $\beta_2<5$). The standard fixed sieve-product constant here is uniform by $f_r\le2/(r-1)$ and Mertens, including at 2 and 3. The two sieve factors are bounded on either side by positive constants. Even summing over both labels and with the fixed divisor powers in the remainders, the total AP error is $O(X^{.52490+2/2200000+o(1)})=o(M/L^3)$. Omitting the forced primes changes $V_n(z)$ by $1+o(1)$. The unordered label density sums are $\asymp1$ for $j=1,2$ by the reciprocal moments. An actual offset occurs only in its exact small-prime label; the same argument at $j=0$ counts $\mathcal Z$. No additional squarefree or $n+1$ mask was imposed on the nonunit sites.

A382 now supplies an actually occupied positive subreturn of size $\asymp L|\mathcal Z|$ at the one-mark sites and a genuinely negative one of this size at the two-mark sites. Fixed constants can be very small, but either sign's magnitude asymptotically exceeds $\lambda C_n$. Thus an all-$P$ proof cannot omit the finite cap of A381 or discard the actual adverse two-mark sector separately at the fee scale. The net of the cap is not bounded here. These are noncandidate offsets with no new genuine prime pair, and no result on the literal candidate exterior follows.

## A2. A genuine two-split inner band is covered by three new inert banks

Use only the original omitted narrow $T_0=X^{.0005}$ inner cores and keep the exact candidate mask outside the original Fourier input. For the union below A382's #384 projection error is $O(X^{.52375+o(1)}+X^{.435995+o(1)})=o(\lambda C_n)$ once, retaining the actual Ramanujan factors.

Write $\delta=1/2200000$, $J_z=\prod_{p\le z}(1-1/p)^{-1}$, and $F_I(Y)$ for the sum of $\mu^2(d)/\varphi(d)$ over $d\le Y$ whose factors are either $\le z$ or odd inert at $-n$. These are actual units on all literal candidates. For fixed $\alpha>\delta$, the full harmonic product with this allowed prime set through $X^\alpha$ divided by $J_z$ is $\sqrt{\alpha/\delta}+o(1)$ by #384's character PNT and partial summation starting at $z$. Its coefficient-only normalized log-divisor mean is $(\alpha+\delta)L/2+o(L)$: an included prime occurs with probability $1/p$ and the inert part gives half the weighted log-prime sum. Markov and the full product thus give
\[
 (\tfrac12(1-\delta/\alpha)+o(1))\sqrt{\alpha/\delta}\,J_z
       \le F_I(X^\alpha)
       \le (\sqrt{\alpha/\delta}+o(1))J_z .                       \tag{A383.2}
\]
No model for the actual $Q$ is used.

Take $q=dpr\le R_2$, two distinct split prime labels $X^{.170}<p<r\le X^{.174}$, neither dividing $n(n+1)$, and $d\le R_2/(pr)$ from the $F_I$ list. The labels are unique. With $\nu_p(Q)=1/(p-1)-p\,1_{p\mid Q}/(p-1)$ the exact principal sum is
\[
  \sum_{p<r}\nu_p(Q)\nu_r(Q)F_I(R_2/(pr)).
\]
Only a pair with exactly one divisor on the actual site is negative. There are at most six present labels since $Q\ll X^{1.05002}$; for each, the other-prime harmonic sum is at most $\log(.174/.170)+o(1)$. As $R_2/(pr)\le X^{.009}$, the negative loss is less than $19.7J_z$ eventually; zero- and two-present cases are retained with positive sign.

For a disjoint positive supply take $q=dp_0$ with $p_0$ inert in $(X^{.25},X^{.28}],(X^{.28},X^{.31}],(X^{.31},X^{.34}]$ and $d$ from the $F_I$ list with respective caps $X^{.069},X^{.039},X^{.009}$. The large prime is unique. These are disjoint from both the A382 banks and C2's smaller inert and larger one-split banks, and $q\le X^{.349}$ throughout. Every factor is a true unit. Using the inert reciprocal limits $\frac12\log(\text{upper exponent}/\text{lower exponent})$ and (A383.2) gives over $21.7J_z$. For outward checks the Markov fractions exceed $.49997$, square roots exceed $389.61,292.91,140.71$, and the three reciprocal limits exceed $.05666,.05089,.04618$ respectively. This gives $>21.7384J_z$ in the limiting bounds; the opposing coefficient is $<6\cdot.02326\cdot140.72=19.6388832$.

The original candidate sum of this **union** of new cores is therefore $>1.9J_z C_n$ eventually including the one projection error. Keep its exact principal expression once in the signed exterior. This does not infer a lower on omitted arities or on the total original $E_C$. No inert reserve from an earlier pass is reused, and the all-$P$ adverse sectors of A1 are on a different carrier.

**Mutual checks.** A1 checked A2's actual split labels, negative incidence cap, harmonic product and outward constants. A2 checked A1's unit classes, sieve dimension, AP error and exact actual label multiplicity. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.
