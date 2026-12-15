# B047: A genuine $5/11$ reverse level, and a positive majorant at $.49$

**45/100 (+0).** B2 increases the genuine prime-$Q$ reverse level and the matched signed cutoff. B1 prices the consequences for actual triples, and gives a longer switch with an explicit nonnegative excess. Both seats checked both. No simultaneous primality or pointwise P2 follows.

## B1. Genuine triple restrictions and a longer majorant

On [B046](pass-046.md)'s genuine $\Theta(Q)$ parent use $D=.4545$ from B2 below. Its normalized credit on the same 10,000 cells is now $.4836792595\ldots-o(1)$. The B045 upper integrals for triples with largest prime above $Y^{.400}$ are below $1.10617,.14610$ (replace $.54$ by $.600$, same $.0001$ mesh). These and the fours together cost $<.47460$ in $Z$ units. Hence a positive proportion of inputs have $\gg Y/\log^2 Y$ rows as in B046 with largest triple prime $\le Y^{.400}$ and every pair product $>Y^{.600}$. Also, with all five quantities $P,A,A_0,B,B_0$ unchanged from B046,

$$
 P\le .001\quad\Longrightarrow\quad
 A/A_0>3.56,\qquad B/B_0>2.86.
$$

Indeed subtract $.001$ and respectively $.02806$ or $.3418$ from $.48367$, then divide by the upper references $.12746,.04917$. The B045 switch alone still loses more.

### A different assertion at $.49$

Let $a=.278$, $u=.491$, $v=.770$, and $t=t(Q)$ count **distinct** prime divisors of $Q$ in $[Y^a,Y^u)$. On the same full high half define

$$
 R(Q)=(\log Q)\left[
 \mathbf1_{P^-(Q)\ge Y^a}\left(1-t+\binom t2\right)
 -\mathbf1_{Y^u\le P^-(Q)\le Y^v}\right].
$$

Then $R\ge\Theta$; the only excess is (i) semiprimes of least prime $>Y^v$, and (ii) $Y^a$-rough numbers with $t\ge3$, at multiplier $\binom{t-1}2$. This follows directly since $3v>2$ and $Q\asymp Y^2$. Writing $R_d=\sum_{n,k}R(Q)\mathbf1_{d\mid p}$, we have for every fixed $A,C>0$

$$
 \sum_{d\le Y^{.49}}^{\flat}\tau(d)^C|R_d-g(d)R_1|
 \ll_{A,C}Y^2(\log Y)^{-A}.
$$

This majorant has scale $R_1\asymp Y^2$ by [B042](pass-042.md) for the lower and the following shape count for the upper: fix all but the largest prime, apply the prime number theorem to the latter, and sum the bounded reciprocal masses of primes above $Y^a$ as in B045. Each $Q$ has at most one $k$.

### Units, arithmetic mode, and stopping the expansion

Terms with $(Q,d)>1$ cost $Y^{2-a+o(1)}$ on summing: a shared prime $s\ge Y^a$ divides $p$ and $k(k-1)$ with $s\le Y^{.49}$, giving $O(Y^2/s^2)$ rows per $s$, and only divisor-many choices of $d$ per row. On units use B046's smooth brackets in $\sqrt Q/Y$ and the angular variable, now on the nonnegative population $R$. In the arithmetic mode, removing the unit restriction in the actual sum with its $1/d$ coefficient costs $Y^{2-a+o(1)}$ by summing $O(Y^2/s)$ integers $Q$ per $s$ with $\sum_{d\le Y^{.49},\ s\mid d} \tau(d)^{C+1}/d\ll Y^{o(1)}/s$ (here the sum runs over multiples $d$ of that $s$ in range). Even $d$ vanish.

For odd $d$ use [B043](pass-043.md)'s expansion with $\chi_e(1+4Q)$ in place of $\chi_e(1-4p)$. At scale $Y^2$ the ordinary primitive large sieve there suffices for all $e$ beyond a sufficiently large log power: normalized cost on $e\asymp E$ is $\ll(\log Y)^{O_C(1)}E^{o(1)}(E^{-1/2}+\sqrt E/Y)$. For smaller $e$, the mean $\mu(e)/\varphi(e)$ with arbitrary log precision follows as in B045 by fixing all primes but the largest in the above **actual shapes**, which have boundedly many factors. Ignore repeated prime factors here at cost $Y^{2-a+o(1)}$; the largest prime is on finitely many intervals and of power size, and the smooth radial and log weights allow partial summation. The main term is thus $g(d)$ times the corresponding $d=1$ arithmetic mode. All bracket errors are harmless using the $O(Y^2\log Y)$ trivial radial mass and choosing transition widths sufficiently small; comparison to the full $R_1$ also uses the $d=1$ oscillatory bound.

For the oscillatory modes retain $(Q,d)=1$ and separate $\log Q=\log m+\log l$ for the two groups below. The subtracted least-prime range is immediately [B041](pass-041.md) Type II: use its least prime as $m$ and require $P^-(l)\ge m$. Such an ordering cut separates by the finite Fourier expansion of an interval as in B041, here on the integer $P^-(l)$ (clip at a bound for $m$), at logarithmic cost. Every Type II use below has $Y^u\le m\le Y^v$; the four B041 powers save since $.49<u$ and $2.5(.49)+v=1.995<2$. As in B046, its proof permits the slight extension below $.5$.

For each of the first three terms open inclusion-exclusion on primes below $Y^a$, in descending order. Also select zero, one or two distinct medium primes from the $t$ available as indicated by the binomial. These primes are marked as divisors, not sifted away. If two, use ordered distinct choices with coefficient $1/2$. Start a prefix with the first medium prime if any (otherwise $1$), **leaving the second medium prime outside this prefix**, and multiply in the selected small primes until the first crossing of $Y^u$.

* No crossing: the entire selected divisor including any second medium prime is $m<Y^{2u}$; $l=Q/m$ is unrestricted except for units. Group by $m$ at divisor cost. The B046 Poisson bound applies since $2u=.982<1$, $D=.49$ and the normalized factor after summation is $\ll Y^{.49-1/2+o(1)}$ or smaller.
* Crossing: take the prefix product as $m$. It is $<Y^{u+a}=Y^{.769}$; the last selected small prime $s$ is its least prime. The alternating sum of all further small choices is exactly the restriction $P^-(l)\ge s$ on the cofactor $l=Q/m$, because any second medium prime is larger than $s$. The prefix coefficient and first-crossing condition depend only on $m$. A required second medium prime contributes its divisor count on $l$, excluding equality with the first; split the disequality into two orderings of the marked primes. Each ordering, and the cut at $s$, separates by the same finite Fourier device, summing the bounded marked choices in the corresponding coefficient. The resulting terms are Type II.

This proves the stated level. The longer interval is obtained by keeping the excess explicitly; discarding it in a claim about the genuine prime level would be incorrect.

## B2. A joint dual moment raises the genuine reverse level to $5/11$

[B042](pass-042.md) (1) now holds for **every fixed $D<5/11$**. In particular, the high-high signed reduction in [B046](pass-046.md) holds with $.4545$ instead of $.421$. This does not prove strict positivity.

### Factor grouping without the middle Vaughan range

Keep B046's brackets and reduction to $\Lambda$ on units. Put $z=Y^{.4}$, $\nu=\mu_{\le z}$. On $Q\asymp Y^2$ use
$$
 \Lambda=\sum_{i=1}^{6}(-1)^{i-1}\binom6i\nu^{*i}*1^{*(i-1)}*\log .
$$
Indeed $\Lambda*(\mathbf{1}_{=1}-\nu*1)^{*6}$ vanishes there by support. Apply a smooth dyadic partition to all individual factors. Their scale exponents sum to $2+O(1/\log Y)$. One of two cases always applies:

* Some subset has sum in $[5/11,19/22]$. Use these factors as B041's shorter variable. Its four terms as in B046 save powers since $D<5/11$ and $5D/2+19/22<2$.
* A single factor exceeds $19/22$. It must be unweighted or log-weighted up to the smooth dyadic cutoff. Use it as $l$, the product of all others as $m\asymp M\ll Y^{25/22}$.

Otherwise all factors are below $5/11$. Merge groups whenever their sum is below $5/11$, until no further merger is possible. There must be at least five groups since $4(5/11)<2$. Some pair has sum at most $4/5+o(1)$ by averaging, which gives the first case. The grouped coefficients cost $Y^{o(1)}$ by fixed divisor bounds.

### The dual frequencies, retaining both indices

Use B046's Poisson calculation through reciprocity, and its notation $d=bc=bgq$, $j=gJ$, $h=gr$. Write $d\asymp R$, $r\asymp P=H/g$, $J\asymp K=HM/(Yg)$ with $(J,q)=1$. Nonempty ranges have $P,K\gg1$. We retain the phase independent of $r$ from the Gauss sum too. Apart from factors depending only on $m$ or only on $J,r$ the summand is
$$
 e_1\big(m\alpha_{J,r}\big)e_q\big(-J\overline{4bm}\big),\qquad
 \alpha_{J,r}=\frac{r^2\bar q}{4bJ}
$$
where $\bar q$ is the inverse modulo $4bJ$. Indeed the normalized quadratic Gauss sign separates by multiplicativity of the Jacobi symbol on units. The roots at $b$ factor independently of $m$.

The smooth residual amplitude in B046 can be separated in $m/M$ at log cost. For explicit justification, in B046's integral set $x=x_0+\sqrt{m/M}\,w_0$ with $x_0=hm/(2jY)$. After removing the stationary value the phase is $-jY^2 w_0^2/(dM)$, independent of $m$. Thus any fixed number of scaled derivatives in $m/M$ applied to the remaining amplitude (including the smooth $l$ cutoff) costs only log powers with the same second derivative bound. Extend with a fixed smooth cutoff in $m/M$; its Fourier series has coefficients $\ll Y^{o(1)}(1+|v|)^{-2}$ uniformly in $J,r$, allowing absorption of its twist in the $m$ coefficients.

Divide by $ML$ as in B046. For each $b,g$ the cost at one modulus is at most
$$
 \frac{Y^{o(1)}}d\,\sqrt{\frac{g}{bHY}}\ E_d^{1/2},
$$
where $E_d$ majorizes the $m$ mean square of the sum over $J,r$ with arbitrary separated-from-$m$ coefficients of modulus at most one. This is Cauchy in $m$, enlarged to a fixed smooth majorant on $m\asymp M$ retaining only $(m,q)=1$; any $b$-root multiplicity was absorbed before Cauchy. We give a bound uniform in the coefficients.

### Near collisions and arithmetic cancellation

Opening the square and completing in $m$ modulo $q$, each pair $J,r;J',r'$ costs negligibly unless
$$
 \|q(\alpha_{J,r}-\alpha_{J',r'})\|\le Y^\epsilon q/M ,
 \qquad\text{hence}\qquad
 \left\|\frac{r^2}{J}-\frac{r'^2}{J'}\right\|\le \Delta=4Y^\epsilon(2R)/(gM).
$$
Here $\epsilon>0$ is arbitrarily small and $\|\cdot\|$ denotes distance to the nearest integer. The implication uses multiplication by $4b$. Because $HM/Y\gg1$ we have $M\gg Y/H$, hence $q/M\ll Y^{2D-1+o(1)}$. Poisson with the smooth majorant leaves at most one frequency up to negligible tails. Its normalized complete sum is bounded by
$$
 Y^{o(1)} q^{-1/2}(q,J-J')^{1/2}
$$
by the ordinary Weil Kloosterman bound at each prime, including the case of zero linear coefficient; use the trivial bound at primes dividing the difference. This is valid also when $q=1$.

We need the following elementary energy estimate: among $J\asymp K,r\asymp P$ the number of ordered pairs with distance as above is
$$
 \ll Y^{o(1)}(P+K)^2(1+K^2\Delta).
$$
In fact at a fixed reduced residue $a/t$ modulo 1, necessarily $J=kt$ and $r^2\equiv ak\bmod kt$. Write $k=z_1 u^2$ with $z_1$ squarefree. Then $r=z_1 u w$, $z_1w^2\equiv a\bmod t$. Hence $(z_1,t)=1$ and there are $\le Y^{o(1)}$ root classes, also for even $t$ and $t=1$. Summing their counts gives multiplicity
$$
 \ll Y^{o(1)}\sum_{z_1u^2\ll K/t}
 \left(1+\frac{P}{z_1 u t}\right)
 \ll Y^{o(1)}(K+P)/t .
$$
The sum of squared multiplicities is $\ll Y^{o(1)}(P+K)^2$ by summing over $t$ and residues. Distinct fractions are spaced by $\gg K^{-2}$; use twice a product bounded by the sum of squares on neighboring pairs. When $J=J'$ the distances are multiples of $1/J$, and $K\Delta\ll Y^{2D-1+\epsilon+o(1)}=o(1)$. Thus that part needs only the exact-collision estimate without the $K^2\Delta$ term.

For $J\ne J'$ sum the Kloosterman bound in $q\asymp R/(bg)$ before counting the pairs. Its average (sum divided by $R/(bg)$) is $\ll Y^{o(1)}\sqrt{bg/R}$ by summing over divisors of $|J-J'|$, since we have already replaced the frequency restriction by a $q$-independent one. Cauchy over moduli and the preceding estimates bound the total normalized cost at $R,H,M$ by
$$
 \frac{Y^{o(1)}}{\sqrt{HY}}\!
 \sum_{bg\ll R}\frac{\sqrt{g/b}}{bg}(P+K)
 \left(1+(bg/R)^{1/4}K\sqrt{\Delta}\right)
 \ll
 Y^{\epsilon+o(1)}
 \sqrt{\frac HY}(1+M/Y)
 \left(1+\frac{H\sqrt M\,R^{1/4}}Y\right).
$$
Here $P+K=H(1+M/Y)/g$, $K\sqrt{\Delta}\ll Y^{\epsilon/2}H\sqrt{MR}/(Yg^{3/2})$ and both sums in $b,g$ converge after extending to infinity. With $H\ll R\log^F Y$, $M\ll Y^{25/22}$ the two exponents before $\epsilon$ are bounded by $(D-1)/2+3/22$ and $7D/4+9/44-1$, both negative for $D<5/11$. This completes the estimate.

In B044's smooth model the new linear cutoff $.4545$ still leaves $L\ge Y^{.5455}$ and $d'\ge Y^{.5445}$ for nonzero modes, so the error $Y^{.51425-.5455+o(1)}$ pays the $.0145$ frequency cost. The $d>Y^{1.014}$ tail and strict $-1$ gate are unchanged. None of these pooled estimates moves the gate by itself.
