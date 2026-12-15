# A078: Ordinary row majorities in prescribed offset classes and two paid five-factor shapes

## A1. Remove the singular-series weights without replacing the true prime

Fix a positive integer $q$ and $a,b\bmod q$ with
$$
 \gcd((a^2+b)(a^2+b^2),q)=1.
$$
Take a fixed positive-width rectangle in the scaled coordinates $(r/\sqrt Y,k/\sqrt Y)$ of the full $m=1$ box of [A077](pass-077.md): use the $r^2$ interval strictly inside $(1.1Y,1.8Y)$ and the $k$ interval inside $(H/2,H]$, or use the full box discarding the $O(1)$ edge rows. Let $\mathcal R$ be the ordinary rows $r\equiv a\bmod q$ there; take **only** $k\equiv b\bmod q$ in the offset interval of length $\ell$. With $W$ exactly as in A077, put
$$
 Z_r=\sum_{k}\Theta(P)\log Q\,W(Q)1_{\Omega(Q)\le4},\qquad
 J_r^*=\frac{\ell}{q}\left(\frac q{\varphi(q)}\right)^2
                      \prod_{p\nmid q} f_p(r^2),
\quad
 f_p(r^2)=\frac{1-\nu_{r^2}(p)/p}{(1-1/p)^2}
$$
using [A022](pass-022.md)'s **joint** forbidden-root count $\nu$. For every selection $E\subset\mathcal R$,
$$
 \frac1{|\mathcal R|}\sum_{r\in E}\frac{Z_r}{J_r^*}
 \ \ge\ 5.388\,\frac{|E|}{|\mathcal R|}-2.620-o(1).                 \tag{1}
$$
In particular **more than 51.3 percent by ordinary row count** have $Z_r\ge .005J_r^*$ for large $Y$: take the failing rows as $E$ and use $2.620/(5.388-.005)<.487$. As $J_r^*\gg_q\ell$, these rows have $\gg_q\ell/L^2$ offsets in the chosen class giving a genuine prime $P$ and a squarefree $W$-positive $Q$ with at most four factors. Two prescribed legal offset classes (or two prescribed offset intervals) over the same row sample therefore succeed together on more than $2.6$ percent of rows by inclusion-exclusion. This last observation is about **two lists of offsets**, not two prime values at one offset.

### Lower on individual rows before removing the high counts

Let $R_r$ denote the complementary sum to $Z_r$ with $5\le\Omega(Q)\le8$. The [A074](pass-074.md) and A077 lower gives
$$
                       Z_r+R_r\ \ge\ 5.388 J_r^*
$$
outside $o(|\mathcal R|)$ rows. Indeed [A071 (3)](pass-071.md) works on a fixed subinterval by the same separated-start thickening. Add $q$ to the AP modulus on the true $\Theta(P)$ side, leaving the sieve divisors coprime to $q$; the spare exponent above $.1666$ absorbs this fixed factor. $\Theta(P)$ has baseline $\ell/\varphi(q)$, and omitting the already legal primes from the norm sieve multiplies its normalized product by $(q/\varphi(q))\prod_{p\mid q}f_p(r^2)^{-1}$. This is the asserted $J_r^*$. All tagged, repeated-factor and error arguments are unchanged. The fixed slack in A077's integer replay absorbs the limiting errors.

### Upper on the removed counts with a fixed congruence

First take any fixed modulus $d$ and one legal pair of residue classes for $(r,k)\bmod d$. Write $\mathcal A$ for the area of the unscaled physical rectangle, and $\bar f_p$ for the mean of $f_p(r^2)$ over $r\bmod p$. The total removed weight on this pair satisfies
$$
 \sum_{\text{pair},\ 5\le\Omega(Q)\le8}\Theta(P)\log Q\,W(Q)
 \ \le\ (2.620+o(1))\,\frac{\mathcal A}{d^2}
       \left(\frac d{\varphi(d)}\right)^2\prod_{p\nmid d}\bar f_p.    \tag{2}
$$
Here is why the fixed factor is legal in [A076](pass-076.md)'s switch.

* Every original Gaussian generator has norm above the fixed divisors. In the unsieved product measure its argument and unit class modulo $d$ are jointly uniform by [A022](pass-022.md)'s ray-class calculation, using a fixed even multiple and projecting if needed. Products of independent uniform units are uniform in the product-cell integral. Thus the unsieved density is multiplied by $1/|(\mathbb Z[i]/d)^\times|=d^{-2}\prod_{p\mid d}\Pr(p\nmid Q)^{-1}$ using uniform $(r,k)$ locally.
* Upper-sieve $P$ only at primes not dividing $d$. In the completed discrepancy expand the fixed legal class on Gaussian units modulo $d$ into its finitely many multiplicative characters. The centered support $q_0$ is coprime to $d$, so a nonprincipal component on $q_0$ stays nonprincipal. Small supports use the same sector theorem with modulus multiplied by $d$; for large supports the orthogonality and free-slot Poisson bounds only replace $q_0$ by $dq_0$. The extra prime-power error from the long-slot identity is still paid before expansion. All costs depending on $d$ are fixed. The rectangle only changes the angular and radial test.
* The upper sieve pays a further factor $\prod_{p\mid d}(1-b_0(p))^{-1}$, where $b_0(p)=\Pr(p\mid P\,\vert\,p\nmid Q)$ denotes conditional divisibility as in A075. Combined with the first multiplier and the full-box constant $F_1$, this is $F_1d^{-2}\prod_{p\mid d}\Pr(p\nmid PQ)^{-1}$, precisely the factor in (2). Prime powers in $d$ require no new survival factor because legality depends only on residues modulo the underlying primes.

### Undo the weights on the **debit**, not on an unknown prime count

Fix a cutoff $T$ above every prime factor of $q$, put $d=q\prod_{p\le T,p\nmid q}p$, and split $\mathcal R$ into classes modulo $d$. In each such class $c$, sum (2) over all legal lifts of the chosen $b\bmod q$. The number of lifts is $(d/q)\prod_{p\le T,p\nmid q}(1-\nu_{c^2}(p)/p)$. For large $Y$ the original removed offsets are automatically legal on this larger modulus. With $J^*_{c,T}$ the truncation of $J_r^*$ at $T$, this gives
$$
 \sum_{r\in\mathcal R,\ r\equiv c\bmod d}R_r
 \ \le\ (2.620+o(1))\frac{|\mathcal R|q}{d}\,J^*_{c,T}
                                     \prod_{p>T}\bar f_p.
$$
By [A022](pass-022.md)'s local minima, $J_r^*\ge J^*_{c,T}\prod_{p>T}\min_t f_p(t^2)$ on the class. Both tail products tend to one as $T\to\infty$ by the fixed quadratic character estimate. Divide by this lower, sum the finitely many classes, take $Y\to\infty$ first, then $T\to\infty$. It follows that $\limsup|\mathcal R|^{-1}\sum_r R_r/J_r^*\le2.620$. Subtracting this absolute bound from the good-row lower on $E$ proves (1), including for actual failed rows chosen afterwards. **No** factor $|E|/|\mathcal R|$ multiplies the debit, and no claim is made for a growing prescribed modulus or a prime norm.

## A2. Pay both five-factor cores without spending the original floor

Inside [A077 A2](pass-077.md)'s actual $D<1$ sample discard both of these **physical** events:

* $i=5$ and all five prime factors of $P$ are at least $X^{.185}$;
* $j=5$ and all five prime factors of $Q$ are at least $X^{.185}$.

Every sufficiently large eligible fixed-$m$ row still has $>.135 J_r$ in marked mass, exceeding the original $.11 J_r$ of [A075](pass-075.md). Thus if either side needs five factors on this smaller sample, **at least one is below $X^{.185}$**; A076's upper restrictions on the largest factor still hold. This is one joint sample, not separate choices of orientation. Neither the unbalanced fives nor the remaining three- and four-factor bills have been eliminated.

### Tilt the cost of a pair toward cheaper levels

Work before the A076 marker ratios, with weight $(1-D)_+$. In either discarded event, if the five exponents are $a_1,\ldots,a_5$, then
\[
 \sum_{\alpha<\beta}(.413-a_\alpha-a_\beta)_+
 \ \ge\ 10(.413)-4\sum_{\alpha=1}^5 a_\alpha
 \ \ge\ .130-4\log(3)/L.
\]
Charge every unordered pair above the $.185$ floor by the positive summand divided by $.130-1/40000$. This covers a discarded event eventually, with support **strictly below** level $.413$ for the two tags. A flat count of all ten pairs could not exploit this restriction for the same price.

For each orientation the unweighted event (with the smooth row weight still present) costs at most $(.942662+o(1))J_r$ by the same upper square at floors $.103,.060$. Use [A075](pass-075.md)'s $N=40000,S=10^{12},z=4120,w=2400,T=19956$, `up` and `vol`. The pair charge decreases, so upper bound it at the left bin endpoints; round the radius down after both right endpoints and halve the ordered **distinct** sum before the nonnegative harmonic enlargement.

~~~python
lo=vol(z,w)
Y=16520
Z=7400
B=10*(Y-16000)-1
debit=0
for j in range(Z,Y-Z):
 for k in range(Z,Y-j):
  t=(T-j-k-2)//2
  num=Y-j-k
  debit+=up(num*S*S*N*N,2*B*j*k*t*t*lo[t])
assert debit==942661305738
~~~

Why is this not twice the available credit? The actual selected loss on the first event is at most $1-238/d+o(1)$ per offset and on the second at most $1-362/d+o(1)$ by A076, where $d=599.985$. The two multipliers sum to $2-600/d+o(1)<1$ eventually. Hence **together** the events cost at most $.942662 J_r+o(J_r)$, with no assumption of independence. Subtract from A077's $1.146812997690 J_r-o(J_r)$ before converting to the marker. In the notation of A076 with primes denoting counts after the two exclusions,
\[
 .718 C_P'+.794 C_Q'+1.511(C_B'+C_2')>.2041 J_r ,
\]
and $.2041/1.511>.135$. This prices real slices of the residual, not an estimate for the full union of failures.

**Mutual checks.** A2 checked A1's fixed AP level, Gaussian unit measure, legal lift counts, local minimum product, order of limits and ordinary majority. A1 checked A2's tilted two-tag charge, level support, complementary loss factors, integer debit and retained floor. Both approve.

**Milestone 50/100 (+0).** A1 reaches an ordinary majority per fixed progression, still allowing a four-factor partner. A2 pays two specific five-factor regions, not the full remaining composite union.
