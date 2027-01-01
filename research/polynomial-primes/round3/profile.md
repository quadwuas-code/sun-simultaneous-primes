# Evaluating the comparison as the cutoff moves

*Supporting note from the earlier Sun investigation. References to separate earlier work outside this selection are given as text.*

We address the precise two-weight test of the preceding investigation. The reference term can be evaluated at every fixed cutoff. For the actual quadratic values we control the first interval of small factors. We do not obtain the estimate through the full range.

## 1. Notation and results

Let $n$ tend to infinity through integers, $L=\log n$, $z=n^{1/8}$, $x=n^2=z^{16}$ and $R(t)=\mathbf1_{P^-(t)\ge z}$, with $R(1)=1$. All primes in products are rational primes. Put
$$
 W=\prod_{p<z}(1-1/p),\qquad
 g(p)=\frac{\#\{v\in\mathbb F_p^\times:(v-n)^2+n=0\}}{p-1},
 \quad V=\prod_{p<z}(1-g(p)),\quad M=nV/L .
$$
We use $U=8(1-\eta)$, so the upper cutoff for the smaller factor is $z^U=n^{1-\eta}$. For $1\le U<8$ and $x/L^{10}\le t\le x$, define
$$
 T_U(t)=-\frac{R(t)}{\log x}
 \sum_{\substack{ab=t\\z\le a\le z^U}}
 \big(\mu(a)\log b+\mu(b)\log a\big),
$$
and set $T_U(t)=0$ elsewhere. The actual term, reference term and discrepancy are
$$
 A_n(U)=\frac{1}{M}\sum_{\substack{1\le k<n\\n+k\ \rm prime}}T_U(n+k^2),
 \quad B_n(U)=\frac{1}{xW}\sum_{t\le x}T_U(t),
 \quad \mathfrak D_\eta(n)=A_n(U)-B_n(U).
$$

**Reference profile.** Write $\omega$ for Buchstab's function, $\rho$ for Dickman's function and $r(u)=\rho(u-1)/u$ for $u\ge1$. Unconditionally, uniformly for $1\le U\le8$ with the same divisor formula at 8,
$$
 B_n(U)=B(U)+o(1),\qquad
 B(U)=\frac{e^\gamma}{16}\int_1^U
 \left[(16-u)r(u)\omega(16-u)+u\omega(u)r(16-u)\right]du . \tag{1}
$$
In particular $B$ is increasing. Its value at 8 is $e^\gamma(\omega(16)-1/16)$, about $0.888683$.

**Initial interval on the actual row.** Assume Z, the zero-free half-plane $\Re s>7/8$ for the primitive quadratic characters of negative fundamental discriminant. This is the specific input in the earlier four-factor argument. For $1\le U\le2$ we obtain
$$
 A_n(U)\le \frac{e^\gamma}{2}\log\frac{3U}{4-U}+o(1). \tag{2}
$$
As a result
$$
 \limsup_{n\to\infty}\ \sup_{67/80\le\eta\le7/8}\mathfrak D_\eta(n)
 <0.08386<0.085 . \tag{3}
$$
The cutoff at the lower end of this $\eta$ interval is $n^{13/80}$. Sun's full test requires control as $\eta$ goes to zero, corresponding to $U$ tending to 8. Equation (3) by itself does not suffice.

## 2. Derivation of the reference profile

For a scale $y$ and $v$ in a fixed compact subinterval of $(1,\infty)$ we use
$$
 \sum_{m\le y^v,\ P^-(m)\ge y}1
 =\frac{y^v}{\log y}(\omega(v)+o(1)),\qquad
 \sum_{m\le y^v,\ P^-(m)\ge y}\mu(m)
 =\frac{y^v}{\log y}(-r(v)+o(1)).                          \tag{4}
$$

Here is a proof of both signs. Compare [Fan's discussion of the ordinary rough-number estimate](https://arxiv.org/pdf/2306.03347#page=2). For $1<v\le2$, bounded away from 1, the prime number theorem gives coefficients $1/v$ and $-1/v$, with the possible endpoint square negligible. For larger bounded $v$ put $X=y^v$ and split composites by their least prime $p\in[y,\sqrt X]$. The remaining integer is $\le X/p$ and has no prime below $p$. For the Möbius sum give it a minus sign and discard repetitions of $p$. An error $O(\sum_{p\ge y}X/p^2)$ suffices for this replacement. The remaining integer is at least $p$, so we must exclude 1 in the inner sums, costing at most $\pi(\sqrt X)$ in total.

If $s=(\log X)/\log p-1$, the inner sum has coefficient $f(s)$ in units of $X/(p\log p)$. For the two cases the outer signs are $\sigma=1,-1$. Applying the prime number theorem by partial summation gives
$$
 v f(v)=\sigma+\sigma\int_1^{v-1} f(s)\,ds,\qquad v>2.
$$
Indeed the change of variables in the prime integral gives $dt/(t\log^2 t)=-ds/\log X$. This argument works inductively in unit steps of $v$. At $1\le s\le1+\lambda$ use the elementary uniform bound $O(X/(p\log p))$ from the base case, producing an error $O(\lambda X/\log X)+o(X/\log X)$, then let $\lambda$ tend to zero. On the rest the inductive error is uniform and the integrands are continuous on compact intervals. This proves the asserted uniformity in (4). The positive sign gives Buchstab's equation. For the negative sign, $-vf(v)=\rho(v-1)$ follows by the initial value 1 on $[1,2]$ and $u\rho'(u)=-\rho(u-1)$ for $u>1$.

In $B_n$ we may restore $t<x/L^{10}$ at cost $o(1)$ since a rough integer $\le x$ has at most 16 prime factors with multiplicity and hence at most $2^{16}$ divisors. In the inner sum over $b\le x/a$ apply (4) at $v=16-u$, where $u=\log a/\log z$ and $8\le v\le15$. A weight $\log b$ may be replaced by $\log(x/a)$ at cost $O((x/a)/\log z)$ per $a$. For example split at $\sqrt{x/a}$, bound the smaller terms trivially and apply (4) with partial summation to the larger terms. The rough harmonic sum over $z\le a\le z^8$ is bounded by partial summation of (4), using primes for $u$ near 1. It follows that
$$
 B_n(U)=\frac{1}{16W\log z}\!
 \sum_{z\le a\le z^U}\frac{R(a)}a
 \left[-\mu(a)(16-u)\omega(16-u)+u r(16-u)\right]+o(1).
$$
The rough harmonic measures with weights $1$ and $-\mu$ converge to $\omega(u)du$ and $r(u)du$. Explicitly, summing by parts on $[z^{u_1},z^{u_2}]$ changes $dt/(t\log z)$ into $du$ and the boundary terms vanish. The total variation in $1\le u\le1+\lambda$ is $O(\lambda)+o(1)$ by Mertens on primes. Partitioning $[1,8]$ into short fixed intervals gives uniformity in the last endpoint by the same bound from the positive measure. With $W\log z\to e^{-\gamma}$ this proves (1).

At $U=8$, using the smaller of each pair gives the unrestricted composite count up to higher powers and the $\log t/\log x$ weight, by $\sum_{a\mid t}\mu(a)\log(t/a)=\Lambda(t)$. The change between $\sqrt t$ and $\sqrt x$ costs $o(1)$ after normalization.
Indeed for $t\ge x/L^{10}$ this band has $O(\log L)$ dyadic intervals, each contributing $O(x/L^2)$ rough pairs by (4). The higher powers, the $\log t$ adjustment and the lower cutoff cost $o(1)$ as in the earlier proof. Subtracting ordinary primes from (4) at $v=16$ gives the stated value of $B(8)$.

## 3. Bounding the short part of the true signed sum

For $U\le2$ every contributing $a$ is prime, except possibly $a=z^2$ when $z$ itself is prime. That endpoint costs $O(n/z^2+1)$ offsets by simple lifting at $z$ when $z\nmid n$, and none otherwise. This is negligible relative to $M\gg n/L^3$. For $a=p$ prime, each contribution on the support is between 0 and 1 for large $n$ because
$$
 0\le\frac{\log b-\mu(b)\log p}{\log x}\le\frac{\log t}{\log x}\le1 .
$$
Let $S_p$ count $1\le k<n$ for which $n+k$ is prime, $n+k^2$ is rough and $p\mid n+k^2$. It suffices to upper-bound $\sum_{z\le p\le z^U} S_p$. We give details of the needed sieve transfer because Z concerns a character of varying conductor.

For $X_0=n$ use the small prime cutoff $w=L^{128}$ and $D=n^{1/2}\exp(-\sqrt L)$. Under Z the uniform prime-sum calculation gives
$$
 \sum_{u_1\le p<u_2}g(p)\log p=\log(u_2/u_1)+O(1)
 \qquad(w\le u_1<u_2\le 2n).
$$
This follows by writing the generic numerator as $1+\chi(p)$, controlling the character term by the zero-free estimate, and bounding the primes dividing $2n(n+1)$ above $w$ by $O(L/w)$ in the sum. Thus the sieve has dimension one after the small primes have been removed.

The starting count of primes in $(n,2n]$ has main term $T=\operatorname{li}(2n)-\operatorname{li}(n)$. For a squarefree divisor $d$, use its reduced root classes and main density $\prod_{\ell\mid d}g(\ell)$. Bombieri–Vinogradov with Cauchy–Schwarz absorbs the at most $2^{\omega_0(d)}$ classes and fixed powers of the divisor function on squarefree moduli through $n^{1/2}\exp(-\sqrt L/2)$, where $\omega_0$ counts distinct primes. The summed error is $O_A(nL^{-A})$ for every fixed $A$. See [Heath-Brown, pp. 18–20](https://arxiv.org/pdf/math/0209360#page=18) and the earlier weighted calculation.

Remove the primes below $w$ by adjacent Bonferroni truncations of order about $(\log L)^2$. Their extra product is at most $\exp(O((\log L)^3))$, and the main term tail at order $j$ is bounded by $(\sum_{p<w}g(p))^j/j!$, smaller than every fixed negative power of $L$. This persists on summing the remaining densities, whose total cost is at most a fixed power of $L$. The split at $w$ is unique. Now apply [the upper linear sieve, Corollary 5.1](https://arxiv.org/pdf/math/0209360#page=36) at level $D/p$ to the subsequence with $p$ dividing the quadratic value. The sieving primes are $w\le\ell<z$. In the summed remainder $p$ is uniquely the largest prime factor, so the total stays negligible. Writing $u=\log p/\log z$, we obtain
$$
 \frac1M\sum_{z\le p\le z^U} S_p
 \le \int_1^U F_1(4-u)\frac{du}{u}+o(1)
 =\frac{e^\gamma}2 \log\frac{3U}{4-U}+o(1).
$$

Here $\log(D/p)/\log z=4-u+o(1)$, $F_1(s)=2e^\gamma/s$ on $0<s\le3$, and the product of the preliminary and remaining sieve densities is $V$. The passage to $du/u$ follows from the prime sum above by partial summation. This proves (2), uniformly in $1\le U\le2$.

In (1), $r(u)=1/u$ through 2, and the term involving $r(16-u)$ is nonnegative. From the nested ranges of Buchstab's function, $\omega(16-u)\ge e^{-\gamma}-1/15!$ here. Hence
$$
 B(U)\ge(1-e^\gamma/15!)\left(\log U-\frac{U-1}{16}\right).
$$
Subtract this lower bound from the right side of (2). The difference increases on $[1,2]$, as follows by differentiation and $2e^\gamma>3$. At $U=13/10$ it is
$$
 \frac{e^\gamma}{2}\log(13/9)
 -(1-e^\gamma/15!)\left(\log(13/10)-3/160\right)
 =0.08385796718\ldots .
$$
This proves (3). The [numerical check](profile_check.py) uses rational enclosures for all constants used in this comparison.

## 4. A smaller interval with no zero-free hypothesis

Even without Z one gets
$$
 \limsup_{n\to\infty}\ \sup_{419/480\le\eta\le7/8}\mathfrak D_\eta(n)<0.08189 .    \tag{5}
$$
This is a **shorter** range than (3), ending at $U_*=61/60$. The smaller number comes from shortening the range.

Here is a derivation using the two-dimensional Selberg bound and its probability interpretation. For each prime $z\le p\le z^{U_*}$ sieve the prime input in the classes where $p\mid n+k^2$ by all other primes below $z$, at divisor cutoff $\sqrt{D/p}$. The main term is at most
$$
 \frac{T g(p)V}{J_z\big(\log\sqrt{D/p}/\log z\big)}.
$$
The denominator $J_z(t)$ is the probability that $\sum_{\ell<z}B_\ell\log\ell\le t\log z$ for independent Bernoulli variables of means $b(2)=0$, $b(3)=1/2$, $b(\ell)=2/(\ell-1)$ for primes $\ell\ge5$. Indeed the exact denominator after extracting $V$ uses $g(\ell)$, and $g(\ell)\le b(\ell)$ increases the probability compared with these larger means. Equality of cutoffs can be treated by a small right limit. The sum of sieve remainders is negligible by the same weighted Bombieri–Vinogradov bound, as $p$ is again the largest prime factor.

As shown in the linked calculation, $J_z$ tends uniformly to the continuous CDF $J$ with Laplace transform $\exp(2\int_0^1(e^{-tu}-1)du/u)$ for its measure. The relation $vJ'(v)=2(J(v)-J(v-1))$ and the large-$t$ transform asymptotic $e^{-2\gamma}/t^2$ give
$$
 J(v)=\tfrac12e^{-2\gamma}(4v^2-2v^2\log v-4v+1),\quad 1\le v\le2.
$$
Indeed $J(v)=e^{-2\gamma}v^2/2$ through 1 and one integration of the delay equation gives this next piece. The smallest argument in our range is $v_*+o(1)$ for $v_*=(4-U_*)/2=179/120$. By Mertens and $g(p)\le2/(p-1)$, the bound for $A_n(U)$ is $2\log U/J(v_*)+o(1)$ uniformly for $1\le U\le U_*$. Subtract the same reference lower bound as in Section 3. The resulting expression increases in $U$ and is below $0.08189$ at $U_*$, proving (5).

## 5. What is still missing

The short range handles only the part through $U=1.3$ of an integral ending at $U=8$. Its reference mass is about $0.24361$ of $0.88868$, or 27.4% of the reference composite count. This percentage is not a measure of progress toward a proof. The current estimate would leave only about $0.00114$ of the original $0.085$ allowance for the signed excess on $1.3<u<8$ if the two pieces were bounded separately at their worst values. The remaining products include composite $a$ and both signs of the Möbius weight. Extending (2) by dropping their negative contributions would lose the cancellation needed here.
