# Critical jump sizes and infinite pruning

**Independent structural audit, 1 January 2027.** I checked [the continuation draft](../continuation.md) §§4–6 from the definitions, including the weighted sum over primitive forms in [the earlier proof](../../round2/parity.md). I also tested the structure of the minorant and transfer in [the shorter-shift draft](../scales.md). I treat the one-step assertion in continuation §2 and the stated [GMPP propositions](https://arxiv.org/pdf/2610.41356v1#page=5) as inputs where indicated. I did not verify all their analytic proofs.

**Assessment.** I find the determinant estimate and pruning argument sound under those inputs. The qualifier $k\asymp p$ is essential to a credible novelty claim. Infinite chains with much smaller $k$, even with the adaptive choice of rules and the nontrivial linked rows, admit a classical argument below. I found no direct precedent for the branching theorem at the prescribed critical scale or for the $0.385$ comparison. This is a limited search. The shorter-shift estimate has a clearer numerical case for publication if its analytic inputs are secure.

## 1. The uniform estimate survives reduction and sieving

Let $h\asymp X$ be any positive integer, $L=\log X$, and $X^{0.99}\ll D\ll X$. Count occurrences of $r^2+h=d\kappa p'$ with $|r|\ll X$, odd prime $d\in[D,2D)$, $\kappa=1$ or 4, and prime $p'$ above the small sieve limit. We may take all $r$ in the indicated range when making an upper bound. Primes $d\mid h$ force $d\mid r$ and contribute $O(X/D+1)$ altogether. Otherwise the matrix with entries $d,r,\kappa p'$ is primitive as a quadratic form because $(d,2r)=1$. Reduction in an oriented integral basis gives
$$
 A=\begin{pmatrix}a&b\\b&c\end{pmatrix},\quad
 ac-b^2=h,\quad |2b|\le a\le c,\quad (a,2b,c)=1,\quad
 G=\begin{pmatrix}x&w\\s&y\end{pmatrix},\quad xy-sw=1 .
$$
Here the initial matrix equals $G^\top AG$. Choosing a shortest primitive vector first and reducing the cross term proves existence. Overcounting ties is harmless.

Put $P=(D/a)^{1/2}$, $Q=(Da/h)^{1/2}$, $t=\max(1,X/D)$. Then $a\le 2\sqrt{h/3}$, $Q\ll P$ and $tPQ\asymp\sqrt X$. Completing the square gives $|s|\ll Q$ and $|ax+bs|\ll\sqrt{aD}$. The case $s=0$ forces $d=a$ and is impossible. The exact relation
$$
  sr=dy-(ax+bs)
$$
therefore gives $|y|\ll t|s|+1/P\ll t|s|$. This matters because the enclosing rectangle in $x,y$ may have lengths $U_1\asymp P$, $U_2\asymp t|s|$ even when $s$ is exceptionally small. Enlarge both to at least $|s|$ within those orders. The condition $xy\equiv1\bmod |s|$ determines $w$ and costs $O(tP)$ pairs per $s$, hence $O(\sqrt X)$ per form. The form count below makes the contribution from $a<X^{0.4}$ at most $O(X^{0.9}L)$. Otherwise $Q\gg X^{0.195}$, so $|s|<X^{0.1}$ costs $O(X^{0.905}L)$ over all forms. Both fit $O(X^{0.92})$.

### The inverse-pair discrepancy

For $R=|s|\ge X^{0.1}$ and $(j,R)=1$, prescribe both coordinates modulo $j$. For the above rectangle the count is
$$
 \frac{U_1 U_2\varphi(R)}{j^2R^2}
  +O\left(\frac{U_1 U_2}{R}R^{-1/2+o(1)}\right).
$$
Indeed, Fourier inversion modulo $R$ for the two progressions gives complete Kloosterman sums. For frequencies $m\ne0\bmod R$ divisible by $e\mid R$, the sum of the absolute progression transforms is $O((R/e)\log(2R))$, since multiplication by $j$ permutes those frequencies. The zero transforms cost $O(U_i)$. Apply the [Weil bound, equation (3.2)](https://arxiv.org/pdf/1801.06089#page=5) with $(m,n,R)^{1/2}\le\sum_{e\mid(m,n,R)}\sqrt e$. After division by $R^2$, the two-nonzero error is $O(R^{1/2+o(1)})$ and the one-nonzero error is $O((U_1+U_2)R^{-1/2+o(1)})$. Both fit because $U_i\ge R$. The zero-zero rounding error is smaller. This also proves the discrepancy with the longer rectangles in the earlier proof.

For odd $\ell\nmid s$, let $e=1+(-h/\ell)$ and let $e_a$ count roots of $av^2+2bv+c\bmod\ell$. There are $\ell-e_a$ allowable $x$ for the first diagonal entry. With any such $x$, the relation for $sr$ makes $r$ uniform in $y$. The second entry passes exactly when $r^2+h\not\equiv0\bmod\ell$. Thus the passing fraction is $(1-e_a/\ell)(1-e/\ell)$, positive even at 3. The cofactor 4 never enters. Both tests are legitimate for the target pairs.

With $v=X^{1/10000}$ and $H=X^{1/200}$, [Selberg's bound, p. 11](https://arxiv.org/pdf/math/0209360#page=11) gives a leading factor at most twice the product of passing fractions. The expected log of the random divisor from the sieve denominator is at most $4\log v+O(1)$ against cutoff $\tfrac12\log H$. Even charging $j^2$ pairs of classes for every squarefree $j<H$, the total weighted error per $s$ is
$$
 \ll tP\, H^{3+o(1)}R^{-1/2+o(1)}
 \ll tP\, X^{-0.035+o(1)}.
$$
Restoring missing odd primes dividing $s$ costs at most $\prod_{\ell\mid s}(1+C/\ell)$, with bounded average by expansion. Summing $s$ therefore gives $O(\sqrt X)$ times the two full products, plus $O(\sqrt X\,X^{-0.035+o(1)})$ per form. The product from $e$ is $\ll S(h)/L$ by Mertens. It remains to save another logarithm on the form side.

### Why high prime powers in the determinant do not spoil the saving

For odd $\ell$, one has $e_a=e-\mathbf1_{\ell\mid a}$ on primitive forms. If $\ell\mid a$ and $\ell\nmid h$, then $b\ne0\bmod\ell$ and the quadratic becomes linear. If $\ell\mid a,h$, then $\ell\mid b$ and $\ell\nmid c$. In particular this last case has zero roots. Write $R^*(a)$ for the primitive root count of the earlier proof, and
$$
 F(a)=R^*(a)\prod_{\ell>2,\ \ell\mid a,\ e(\ell)>0}
           \frac{\ell-e(\ell)+1}{\ell-e(\ell)} .
$$
The primitivity test on $\ell^j\Vert a$ when $\ell\mid2b$ is $\ell^{j+1}\nmid b^2+h$, independent of the lift of $b\bmod\ell^j$. Hence $R^*$ and $F$ are multiplicative. There are at most $2R^*(a)$ reduced forms at each $a$. If $\ell\nmid2h$, simple lifting gives $R^*(\ell^j)=e(\ell)$. If $\ell\mid2h$, let $s_j$ count the unrestricted roots at $\ell^j$. Then $R^*(\ell^j)=s_j-s_{j+1}/\ell$, since each nonprimitive root lifts in all $\ell$ ways. The series telescopes because $s_j\le4\ell^{\lfloor j/2\rfloor}$, obtained by dividing out the even valuation of $h$ if it is below $j$, or counting square roots of zero otherwise. Thus
$$
 1+\sum_{j\ge1}F(\ell^j)\ell^{-j}
 =
 \begin{cases}
 (1-e(\ell)/\ell)^{-1},&\ell>2,\\
 3/2,&\ell=2.
 \end{cases}
$$
Uniformly in $h$, $\sum_{\ell^j\le u}F(\ell^j)\log(\ell^j)\ll u$. The first two powers use Chebyshev and bounds $O(1),O(\ell)$. Higher powers cost $O(u^{5/6}\log^2(2u))$ by the root bound. Expanding $\log a$ over exact prime powers and dropping coprimality on the complementary part therefore gives
$$
 \sum_{a\le B}F(a)\ll \frac B{\log B}\sum_{a\le B}F(a)/a
 \quad(B\ge3).
$$
Here $a\le\sqrt B$ is bounded separately by $\sqrt B\sum_{a\le B}F(a)/a$. The Euler factors give $O(B\log B)$ forms up to $B$. To see the cancellation at $B=2\sqrt h$, bound
$$
 \sum_A\prod_{2<\ell<v}(1-e_a(\ell)/\ell)
 \le 2\prod_{2<\ell<v}(1-e(\ell)/\ell)\sum_{a\le B}F(a).
$$
Indeed the correction in $F$ is exact for every odd $\ell<v$ dividing $a$, and factors added at $\ell\ge v$ are at least one. The Euler factors above cancel those below $v$. The residual product from $v$ to $B$ is bounded by Mertens because $\log B/\log v$ stays bounded. This proves
$$
 \sum_A\prod_{2<\ell<v}(1-e_a(\ell)/\ell)\ll\sqrt X/L .
$$
Consequently the full dyadic cost is $\ll X S(h)/L^2$. The discarded errors are negligible even at $S(h)\asymp L^{-1}$. No constants here deteriorate when $0<\delta<1/500$ approaches zero. Summing the $O(1+\delta L)$ intervals is valid. The same argument for the earlier additional linear test uses its local factor in place of $1-e/\ell$ and leaves the weighted form sum unchanged.

## 2. Infinite depth and linked rows

Given the one-step assertion, the possible exceptional conductor can depend on the level. For each divisor $d>\sqrt{d_*}$ of its odd squarefree part, a linear obstruction removes $O(1)$ classes modulo $d$. Composing a rule with the next obstruction gives a quadratic in $k$ with fixed nonzero leading coefficient $A$. The number of classes is at most $(A,d)2^{\omega(d)}$ by the Chinese remainder theorem, allowing the entire residue field when the leading coefficient vanishes. The total lost fraction for each parent and rule is therefore
$$
 \ll d_*^{-1/2+o(1)}+d_*^{o(1)}/X_j .
$$
This saves every log power under the two bounds on $d_*$ in continuation (2). Crucially this is a bound for each parent before the recursion. For the pure square rule $h=p$ the conductor is smaller than the prime and coprime to it.

For a fixed child and rule, the possible values of $k^2+b_i k$ lie in an interval of length $a_i X_j$ and adjacent values are separated by $\gg X_j$. This gives bounded incoming multiplicity even after dividing the offset interval by 4. If a parent fails a rule during pruning, it had at least twice the promised branching available after the congruence removal and lost at least half to other discarded children. Counting these incidences gives, with $L_j=\log X_j$ and $d_j$ normalized by $X_j$ excluding the congruence removals,
$$
 d_j\le C\exp(-cL_j^{1/10})+CL_j^2d_{j+1}.
$$
For the proposed inductive bound $\exp(-cL_j^{1/10}/2)$ the second term divided by the bound is at most
$$
 O(L_j^2)\exp\left(-\tfrac c2(1.9^{1/10}-1)L_j^{1/10}\right)
$$
which tends to zero. This gives induction independent of terminal depth. At a fixed level the decreasing sequence of retained subsets of a finite set stabilizes. Every retained parent therefore keeps its promised children for each rule in the intersection. There is no interchange of a nonuniform limit with an infinite union. The choices may adapt along a path. The sets can depend on the initial scale and the finite list of rules. Avoiding a given finite list of offsets at every level is guaranteed once the starting scale is large enough for its size.

For $n=p-k-1$ in the scaled version, $2(k+1)<p$ for large $X_j$. The unwanted linear primes have roots $p-1,p$ in $k$, yielding $p^2,p(p+2)$ on the quadratic. Outside primes dividing $2p(p+2)$ there is one extra excluded residue per test. Compared with the quadratic product, the additional factor is $\ll (\log L_j)/L_j$ by Mertens and the elementary bound on $(p(p+2))/\varphi(p(p+2))$. The CRT sieve error $O(X_j^{1/50+o(1)})$ fits even with the smallest local product. The exclusions may be made before pruning. Neither a prescribed prime nor a prescribed row follows.

### A counterexample to pruning from arbitrary log-power errors alone

At levels $X_{j+1}=X_j^2$, put $\lfloor X_j/L_j\rfloor$ abstract vertices. Give each $\lfloor X_j/L_j\rfloor$ distinct children with no overlap between parents. This fits since the used proportion of the next level is $O(1/L_j)$. Keep this unpruned forest for measuring ancestry. Delete the outgoing edges of every vertex with at least
$$
 m_j=\lfloor\tfrac12\log_2 L_j\rfloor
$$
generations of ancestry. There are no deletions if $m_j>j$. Otherwise the affected proportion is bounded by $\prod_{i=j-m_j}^{j-1}O(1/L_i)\le (C/\sqrt{L_j})^{m_j}$, smaller than every fixed inverse log power. Still, every path from a fixed level eventually satisfies $j-j_{\rm start}\ge m_j$ and stops. This forest has incoming multiplicity one and even larger ordinary branching than required. It invalidates an inference based only on those abstract size bounds. It gives no counterexample to the arithmetic statement.

## 3. A classical way to get weaker infinite chains

The following deductions are my comparisons for this audit. I did not find them stated as chain theorems in the sources. They show why the abstract existence of infinite paths is a poor measure of novelty.

### A collision bound when $k$ is smaller than the parent

Let the parent scale be $P$, let $L=\log P$, and let $k\asymp K$ with child scale $K^2\gg P$. Assume that for each rule all but $O_A(P/L^A)$ starting primes have at least $2cK/L^2$ prime children in the next interval. Fix one rule and a set of bad children of size $\epsilon K^2$. Suppose $M$ parents lose at least $cK/L^2$ children to it. Write $r(q)$ for the number of incidences at $q$ from those parents, allowing all offsets in the given range. Coincidences from different parents satisfy
$$
 (k-l)(k+l+b)=a(p'-p).
$$
There are $O_a(\tau(|p'-p|))$ choices. For each $p$, Cauchy–Schwarz and $\sum_{n\le P}\tau(n)^2\ll P L^3$ give $O(M^{1/2}P^{1/2}L^{3/2})$ in total over the other parents. The divisor bound follows directly from $\tau(n)^2\le\tau_4(n)$ and counting products of four integers. The diagonal contributes $O(MK)$. A second Cauchy–Schwarz gives
$$
 (MK/L^2)^2\ll\epsilon K^2\sum_q r(q)^2
 \ll\epsilon K^2(MK+M^{3/2}P^{1/2}L^{3/2}).
$$
Hence
$$
 \frac MP\ll\epsilon L^4\frac KP+\epsilon^2L^{11}.
$$
When $K/P\ll L^{-5}$ and $\log(K^2)\ge L$, this closes the backward induction with any fixed exponent $A>11$, using the one-step exceptional bound with exponent $A+1$. The same retained sets work for all $A$ since the pruning threshold is independent of $A$. A fixed finite menu only changes the constants. At the draft's $K\asymp P$, the first term fails to contract.

For $K=P^\theta$, fixed $1/2<\theta<1$, the [Baier–Zhao corollary (2.3)](https://arxiv.org/pdf/math/0701577#page=3) supplies the hypothesis for ordinary squares with any fixed positive affine shift $ap+c$. Take their $z=K^2$ and their shift ceiling a sufficiently large constant times $P$. The child interval $(z,2z]$ gives $k\asymp K$. Their singular series is $\gg1/L$. Squares among the outputs count at most $\tau(ap+c)$ by factorization and higher prime powers cost $O(K^{2/3}\log K)$ even as unrestricted integers. Thus this older estimate already gives infinite square-gap chains from almost every starting prime, with branching on this smaller offset scale. [Zhou, Theorem 1.2](https://arxiv.org/pdf/1704.01908#page=2) can bring $K$ closer to $P$ at the cost of log factors depending on the desired error.

### Even the linked rows admit a shorter-jump comparison

Take $K^2=CP$ with $C$ a sufficiently large fixed constant depending on the rules. For $1.05K<k<1.25K$ all target outputs then lie in $[CP,2CP]$. Here is an independent classical circle-method argument supplying the one-step hypothesis for both $b=0,1$, including the odd-shift condition when $b=1$. It uses the same basic Fourier ingredients as [Lyall–Rice, §3](https://arxiv.org/pdf/1103.5030#page=3), applied to the individual shift variable.

Fix a nonzero smooth $0\le f\le1$ supported inside $(1.05,1.25)$ and a smooth compactly supported $g$ on the positive axis equal to 1 on $[C,2C]$. For $t=ap+c$ and $F_b(k)=k^2+bk$, the desired smoothed von Mangoldt count is the $t$-th Fourier coefficient of
$$
 \sum_m \Lambda(m)g(m/P)e(\alpha m)
 \sum_k f(k/K)e(-\alpha F_b(k)).
$$
Let $Q=L^D$ with $D$ arbitrarily large and fixed. Use major arcs $|\alpha-u/d|\le Q/P$ with $d\le Q$ and reduced $u/d$. On the complement Dirichlet approximation gives $Q<d\le P/Q$ with error $\le1/d^2$ up to harmless rounding. The quadratic sum squared is $\ll K^2/d+(K+d)\log(2d)$ by differencing and summing $\min(K,\|2h\alpha\|^{-1})$ in blocks of length $\ll d$ with sufficiently small absolute constant. Indeed any two points in a block of length $d/8$ differ by at least $1/(2d)$ modulo one. Partial summation handles $f$. Thus Bessel and Parseval bound the total squared minor-arc errors by $O(PK^2 L^{3-D})$.

On a major arc write $\beta=\alpha-u/d$. Siegel–Walfisz and partial summation replace the first sum by
$$
 \frac{\mu(d)}{\varphi(d)}\int g(v/P)e(\beta v)\,dv
$$
up to $O_B(P/L^B)$ with any fixed $B$ after allowing for $D$. Splitting $k$ modulo $d$ replaces the second by
$$
 \left(\frac1d\sum_{r\bmod d}e(-uF_b(r)/d)\right)
 \int f(x/K)e(-\beta F_b(x))\,dx
$$
with error $O(Q^2)$. Total arc length is $O(Q^3/P)$, so integrated errors are negligible. Extend the integrals in $\beta$ to the real line by rapid decay of the first transform. Fourier inversion gives $K\int f$ as the common archimedean factor. At odd primes the sum over $u$ of the second local coefficient times $e(-ut/d)$ equals the root count minus one, namely $(-h/\ell)$ for $h=4^bt-b$. At 2 the full local coefficient including $\mu(2)$ equals 0 or 1 for $b=0,1$, respectively. Thus the series is
$$
 T_Q(h)+bT_{Q/2}(h),\qquad
 T_Z(h)=\sum_{d\le Z,\ d\ {\rm odd}}\frac{\mu(d)(-h/d)}{\varphi(d)} .
$$
For clarity, approximate these sums by the odd product through $B_0=Q^{1/2}$, expanded through degree $\lceil\log L\rceil$. The degree tail is smaller than every inverse power of $L$ because the sum of absolute single-prime contributions is $O_D(\log\log L)$. All retained indices are $P^{o(1)}$ and indices through $B_0$ agree. Orthogonality over $t\asymp P$ as in continuation §3.2 bounds the normalized mean square of the difference by $B_0^{-1+o(1)}+P^{-1+o(1)}$. Extending the product to $P^{1/8}$ costs the same order plus $O(P^{-3/4})$ in mean square for its logarithmic tail. Products are $O(L)$, so choosing $D$ large and using Chebyshev gives the main term $K S(h)\int f$ with error $O(K/L^3)$ outside $O_A(P/L^A)$ shifts. Here $S(h)$ uses the cutoff $P^{1/8}$. This calculation is valid on odd $t$ when required.

Since $S(h)\gg1/L$, removing prime powers as above suffices. For $b=1$ the square-output factorization uses $(2m-2k-1)(2m+2k+1)=4t-1$. For the Sun rule the sieve of §6 still removes both unwanted prime conditions at negligible relative cost on an interval of length $\asymp K$. The same sieve powers of $P$ give error $O(P^{1/50+o(1)})\ll K/L^3$, and $2(k+1)<p$ eventually. The collision bound now gives infinite adaptive chains on these scales using classical estimates. This leaves a substantial difference from the draft's quadratic growth and linear-sized offset.

## 4. Structural stress tests of the $0.385$ estimate

* At the shortest range, $v=0.1151$, $w=0.19245$, $z=0.07735$, $u=0.3848$, $b=0.2698$. In particular $2z>v$, $2w>u$, $1-2b>u$. A composite with $g=0$ and no $C_*$ mark has a divisor in $[U,\sqrt Y]$. For two or more $S$ marks, complementary pairs can duplicate a division only for exactly four marked prime factors covering the entire output. There are then three divisions and the weight is at most zero. For $g\ge1$ the coefficient of $-D$ is nonnegative and the constant part is $-\binom{g-1}{3}$. These checks use squarefree support.
* The delicate switch is inserting $\mu^2(R_1R_2kd_2)$ after expanding roughness on $n$ but before expanding it on $k$. At precisely this point $(k,d_2)=1$ because $k$ remains rough. Every newly excluded square has a prime factor at least $Z$. After expanding $k=d_1l$, the second prefix must be ordered on the union of the two labelled products. Strict order across the cut rules out common prefix and remaining small primes. The residual comparison $rt_2\le\lfloor V/e_2\rfloor$ is separable. Coprimality with $l$ still needs the truncated Möbius expansion. Its length $Y^{\eta/1000}$ is below the Type II saving $Y^{\eta/400}$, and the omitted terms lie on the large-square support. This last bound must be applied to the assembled signed model.
* In the short case $d_0=eR_1R_2d_1d_2\le2V^2$ since the starting prime is already in $rd_1d_2$. The exponents $2v=0.2302$ and $1/2+2v=0.7302$ fit the stated [Proposition 2.3](https://arxiv.org/pdf/2610.41356v1#page=6). After separating the cutoff on $R_1d_1l$ there is no further free weight on $l$. The fixed compact bump times $x^{it}$ is legitimate by uniform boundedness on smooth functions with that fixed compact support, provided the proposition holds with its stated uniformity in the other data. One can apply it to each sequence of parameter choices to avoid any ambiguity about the $Y^{o(1)}$ notation. The divided model correction uses the original compact support and only the final band in the small kernel sum.
* At $0.385$ the closest factorable ceiling is $b+v=0.3849<0.384995$. It absorbs fixed factors, including 2, only asymptotically. Both factorable cases still use Proposition 2.2. The [reported support issue](../../audit/inputs.md) occurs in the proof of that input. It requires a documented correction before claiming an unconditional, independently verified result. I found no structural counterexample to the deduction from the stated estimates. I did not independently certify the numerical enclosure here.

## 5. Publication judgment and checks

[GMPP Theorems 1.1–1.2 and footnote 1](https://arxiv.org/pdf/2610.41356v1#page=2) distinguish the proved $0.400$ from the unverified $0.391$ suggestion. Their [discussion on p. 4](https://arxiv.org/pdf/2610.41356v1#page=4) already anticipates better exceptional sets. Their stated one-step log-power bounds suffice for every fixed number of ordinary-square steps by taking larger fixed exponents in the backward recurrence where the relevant interval estimate is available. The divided prime output needs its own transfer since $\Lambda(4q)=0$ for odd prime $q$. [Tao–Ziegler, Theorem 1.4](https://arxiv.org/pdf/1603.07817#page=4) treats fixed polynomial patterns in a different size range.

I would recommend a focused submission on the shorter average after the analytic inputs and exact enclosure have independent verification. For the chain, lead with simultaneous branching at $k\asymp p$ and with the uniform endpoint lemma. Include all details of the primitive form sum in the paper. The adaptive rule choice and the Sun reformulation are corollaries. A separate paper on the chain would need to explain the value added beyond GMPP and the smaller-jump argument above. The comparison here establishes neither priority nor journal acceptance.

[The independent standard-library check](structure_check.py) passed 15,900 local density tests over all nonzero coefficient triples at primes 3, 5, 7 and 11, 24 complete periods combining inverse conditions and several local tests, 416 prime-power identities and 1,152 quadratic obstruction tests. These verify finite identities only. Run with assertions enabled.

~~~text
python -B generalization/audits/structure_check.py
~~~
