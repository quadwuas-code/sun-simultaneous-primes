# C043: All-frequency concentration of the unsieved forward triple count

**55/100 (+0).** New here relative to the genuine **mean** in [C035](pass-035.md): let $T(n)$ count $n/2<k\le n$ with $Q=k^2+n=q_1q_2q_3$, increasing distinct primes, $q_1\ge n^{.20}$, $q_2>n^{.667}$. There is **no** restriction on $p=n+k$, even at small primes. Then with C035's $M<.24489$, $X'=\pi(2n)-\pi(3n/2)$ and $J(n)=\prod_{3\le s<n^{.20}}(1-(\frac{-n}{s})/(s-1))$ over odd primes,
$$
 \frac1Y\sum_{Y<n\le2Y}|T(n)-M X'J(n)|^2=o(Y^2/\log^2Y).
$$
The same holds with either or both thresholds frozen at powers of $Y$. In particular $T(n)\le .2449X'J(n)$ outside $o(Y)$ inputs: the C041 inverse-moment proof applies to $J$ as well. This pays the **first** part of C035's stronger two-part alternative almost everywhere. The required second part on divisibility of $p$ remains open. This is not yet the weighted $S_n$ in [C041](pass-041.md), nor a claim of prime $Q$.

We use the results of Grimmelt, Merikoski, Pandey and Pascadi, [*Primes and the Möbius function over quadratic polynomials*, arXiv:2610.41356v1](https://arxiv.org/pdf/2610.41356v1) (GMMP), specifically Propositions 2.2 and 2.4, their §8.1 support convention, and the square model of Definition 1. This invokes a preprint, not an independent verification of every underlying estimate. We give the reduction since an asymptotic for single primes would not by itself yield this result.

## C2. Produce the exact triple sequences for both GMMP estimates

Use $X\asymp Y^2,\ H=2Y=X^{1/2-\nu}$ with $\nu=O(1/\log Y)$ of either sign (GMMP allows $H\le X^{1/2+o(1)}$), $\eta=.001,\ R_0=X^{\eta/100}$. In GMMP the shift $h$ is our $n$. For smooth nonnegative $f$ supported on $[1/2,1]$, let $\sigma_1(t)=f(t/X)1_{t=\square}$, with $\sigma_0$ as below. The objective for a prime-product multiplicity $c(Q)$ is
$$
 \sum_{Y<n\le2Y}\left|\sum_Q c(Q)(\sigma_1(Q-n)-\sigma_0(Q-n))\right|
 \ll Y^{2-\epsilon_0}
$$
for some fixed $\epsilon_0>0$, by taking the arbitrary bounded shift coefficients in GMMP to be signs. Bounds may depend on a fixed mesh $\delta>0$.

Use lower and upper brackets. It is enough to work with fixed thresholds at powers of $Y$ or $2Y$, since these enclose the moving thresholds. Partition $n/Y\in(1,2]$ into intervals of length at most $\delta$, and take smooth inner and outer cutoff functions of $k/Y$ bracketing $(n/(2Y),n/Y]$ on each interval, differing only within $O(\delta)$ of the endpoints. Use a nonnegative smooth partition of unity on the compact radial range to write them in the form $f(k^2/X)$ above, each piece with $k/Y$ support width at most $\delta$. This uses finitely many pieces for fixed $\delta$ and scales $X\asymp Y^2$ (overlapping scales avoid dyadic endpoints). In a fixed shift cell such brackets are independent of $n$.

* For $q_1<Y^{.49}$ take the smaller factor in GMMP Proposition 2.4 to be the prime $q_1$, the complementary factor $q_2q_3$ with $q_2>q_2^{\rm cut}$ and $q_2<q_3$. Here $q_2^{\rm cut}$ is the fixed threshold. Ordering against $q_1$ is automatic. Dyadically split the complementary factor at scale $M_0$ and take $N=X/M_0$ for the smaller factor. Its support lies in $[N/4,2N]$ as in GMMP §8.1; the inequalities $X^{\nu+\eta}<N<X^{1/4-\nu/2-\eta}$ hold with power slack.
* For $q_1\ge Y^{.49}$ use geometric boxes of ratio $1+\delta$ in $q_1,q_2$. The relevant bounds are $q_1\ll Y^{.666}$ and $q_2\ll Y^{.755}$ by $q_1q_2^2<Q\ll Y^2$. Keep only boxes in these ranges, with absolute constants large enough. Thus $q_1<q_2$ eventually. Test the order condition $Q>q_1q_2^2$ over the full radial support, shift cell and prime box; keep boxes valid throughout in the lower bracket, and boxes valid somewhere in the upper. The latter may count unordered or equal $q_2,q_3$ near the boundary, with bounded multiplicity. Write $m=Q/(q_1q_2)$. On the retained support $m\gg Y^{.667}$ and $m\ll Y^{.843}$, so $m$ is prime exactly when it has no prime factor $\le Y^{.43}$.

Expand the latter indicator as $\sum_{d\mid m,\ P^+(d)\le Y^{.43}}\mu(d)$ (including 1). For $d<Y^{.01}$ use GMMP Proposition 2.2, with dyadic factors at scales $D_1,D_2$ given by $q_2$ and $q_1d$; the remaining cofactor is unrestricted. Both factors are squarefree and coprime for nonzero terms, $q_1$ is recovered as the largest prime of the second and $\mu(d)$ is a valid coefficient. Here $D_1\ll Y^{.755},\ D_2\ll Y^{.676}$ and
$$
 2.5(.755)+3(.676)=3.9155<4-2\eta,
$$
so all three size conditions hold, including $D_2\le X^{3/8-3\nu/4-\eta}$.

For $d\ge Y^{.01}$ order its selected primes **decreasingly** and take the first prefix $v\ge Y^{.01}$. Thus $v/P^-(v)<Y^{.01}$ and $v\le Y^{.44}$. Summation over all remaining selected primes, strictly smaller than $P^-(v)$, leaves exactly
$$
 \mu(v)\,1_{P^-(m/v)\ge P^-(v)}.
$$
The weak inequality allows repeats in $m$. Separate it by Fourier expansion of the nonnegative-difference test for the two integers on a cyclic interval longer than four times their maximum possible size, taking $P^-(1)$ larger than all actual primes at issue. The normalized coefficients have $\ell^1$ norm $O(\log Y)$ by the finite geometric sum formula. Apply Proposition 2.4 to the squarefree $v$ and the complementary factor $q_1q_2(m/v)$ for each Fourier term. The latter coefficient sums over decompositions and is divisor-bounded. The same dyadic convention works and $Y^{.01}\le v\le Y^{.44}$ is strictly inside the allowed range. All the preceding logarithmic losses are absorbed by GMMP's fixed power saving.

This proves the signed comparison for each bracket. The model is evaluated on the **recombined prime products**, not the separate terms of inclusion-exclusion. For upper and lower brackets the arithmetic multiplicities are bounded; one can also evaluate each of the $O_\delta(\log^2 Y)$ prime boxes separately.

## C1. Recover the local product in mean square

Put $e_r(x)=\exp(2\pi i x/r)$ and $G(a,r)=\sum_{u\bmod r}e_r(au^2)$. GMMP's model on the piece is
$$
 \sigma_0(t)=w_X(t)\sum_{r\le R_0}\sum_{a\bmod r}^{*}
       \frac{G(a,r)}r e_r(-at),\qquad
 w_X(t)=\frac{f(t/X)}{2\sqrt t}
$$
on positive $t$, zero elsewhere; the star denotes reduced classes. Replacing $w_X(Q-n)$ by $w_X(Q)$ costs $O_\delta(R_0^{3/2})$ per shift after summation, by the derivative bound, $O(Y^2)$ possible products and $|G(a,r)|\le\sqrt{2r}$.

For $T_0=\log^B Y$ write $a_Q=c(Q)w_X(Q)$ with $\sum |a_Q|^2\ll_\delta1$. The additive large sieve (GMMP Lemma 3.2 and its dual) applies twice because the reduced frequencies are $R_0^{-2}$ separated and $R_0^2\ll Y$. Thus
$$
 \frac1Y\sum_n\left|\sum_{T_0<r\le R_0}\sum_a^*
 \frac{G(a,r)}r e_r(an)\sum_Q a_Q e_r(-aQ)\right|^2
 \ll \sum_{T_0<r\le R_0}\sum_a^* \frac2r\left|\sum_Q a_Q e_r(-aQ)\right|^2
 \ll_\delta Y^2/T_0 .
$$
On $r\le T_0$ apply Siegel–Walfisz to $q_3$ for fixed $q_1,q_2$, which are units modulo $r$. All endpoints are allowed by partial summation: on a nonempty support $q_3\asymp Y^2/(q_1q_2)\gg Y^{.667}$. Bounded reciprocal sums over the first two primes give, to any prescribed log precision,
$$
 \sum_Q a_Q e_r(-aQ)=\frac{\mu(r)}{\varphi(r)}\sum_Q a_Q+O_{A,B,\delta}(Y/\log^A Y).
$$
This uses the prime product ordering when imposed, and applies just as well to the retained rectangular upper boxes. By the Gauss identity in GMMP Lemma 3.4 the retained model is
$$
 J^*(n)\sum_Q a_Q,\qquad
 J^*(n)=\sum_{\substack{r\le T_0\\r\ {\rm odd}}}
 \frac{\mu(r)}{\varphi(r)}\left(\frac{-n}{r}\right).
$$
Here the symbol is Jacobi. We have $\|J^*\|_\infty\ll\log T_0$ by summing $\mu^2(r)/\varphi(r)$ with the Euler product and Mertens.

First add all pieces in each shift cell, choosing $B$ and then $A$ large enough that the combined **mean absolute** loss, including C2's power error, is $O_\delta(Y/\log^{10}Y)$. Each actual bracket is $O_\delta(Y)$ by bounded multiplicity; each recombined low model is $O_\delta(Y\log T_0)$. Thus the mean **squared** loss against the low model is $o_\delta(Y^2/\log^2Y)$ by multiplying the mean absolute error by a supremum. No supremum over the untruncated high-frequency model was used.

For fixed $z$, define $J_z(n)=\prod_{3\le s\le z}(1-(\frac{-n}{s})/(s-1))$ over primes. Once $T_0$ exceeds the corresponding primorial, CRT orthogonality of distinct odd squarefree Jacobi symbols gives
$$
 \frac1Y\sum_n|J^*(n)-J_z(n)|^2
 \ll\sum_{\substack{r\ {\rm squarefree}\\P^+(r)>z}}\frac1{\varphi(r)^2}
       +O(T_0^4/Y)\ll 1/z+o(1).
$$
The complete-period cross terms vanish, each incomplete period is at most $T_0^2$, and the last sum is bounded by expanding its convergent Euler product. [C041](pass-041.md)'s local moment proof also gives $\limsup_Y Y^{-1}\sum |J(n)-J_z(n)|^2\ll1/z$: the factors have mean one, the same $1+1/s+O(1/s^2)$ bounds for either sign of the exponent $\pm1$, and the cutoff is $n^{.20}$. Thus $\|J^*-J\|_2=o(1)$ in normalized mean square and both have bounded second moments.

Finally the recombined scalar $\sum_Q a_Q$ on either bracket, uniformly within each shift cell, is
$$
 M\,\frac{n}{2\log Y}+O(\delta Y/\log Y)+o_\delta(Y/\log Y).
$$
Indeed C035's prime-product integral $2\rho\,d\rho\,M$ at $\rho=\sqrt Q/Y$, in $Y^2/\log Y$ units, is multiplied here by $f(Q/X)/(2Y\rho)$, leaving $M\,d\rho$ in $Y/\log Y$ units. The interval $n/(2Y)<\rho\le n/Y$ has length $n/(2Y)$. Endpoint errors cost $O(\delta)$ in this integral. Ambiguous order boxes force $q_3/q_2=1+O(\delta+1/Y)$; at fixed $q_1,q_2$ the prime number theorem in this fixed-relative band costs $O(\delta Y^2/(q_1q_2\log Y))+o_\delta(Y^2/(q_1q_2\log Y))$, and $\sum1/(q_1q_2)\ll1$. Fixed-ratio bands in the first two thresholds cost $O(1/\log Y)$ in reciprocal mass. The smooth radial partition has bounded total weight. This proves the scalar claim, including equality at the order boundary. Replace $n/(2\log Y)$ by $X'$ by the prime number theorem. Squeeze **actual** counts between the two brackets, take $Y\to\infty$ first and $\delta\downarrow0$ last to obtain the asserted variance.

**Boundary of the result.** A test on $Q\bmod d$ alone does not select $k\equiv-n\bmod d$; it can accept the other square root. No $p$-side sieve level, almost-all forward P2, all-input bound, effective crossover, or prime-pair theorem follows here. Joint C1/C2 signoff.
