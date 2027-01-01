# Audit of the sieve weights and their integrals

**Conclusion.** I found no counterexample to the minorant in [scales.md](../scales.md) or to the two labelled divisor splits. An independent integer enclosure puts the limiting mass at exponent $0.385$ between $0.03569103$ and $0.03580834$. The mass at $0.390$ exceeds $0.16381499$. Both leave room for the stated weighted lower bounds in [review.md](../review.md). I also obtained a uniform positive lower bound for the separate minorant in [continuation.md](../continuation.md) before its semiprime correction.

I checked the applications against the **statements** of [GMPP, Definition 1 and Propositions 2.1–2.4](https://arxiv.org/pdf/2610.41356v1#page=5). The audit does not certify their proofs, the determinant estimate, the exceptional character estimates or the infinite iteration independently. The short-shift conclusions below take the four propositions as hypotheses. In particular the numerical evidence cannot settle the [support issue around GMPP (5.17)](../../audit/inputs.md) or the extension to nonsquarefree shifts used in [GMPP §6](https://arxiv.org/pdf/2610.41356v1#page=25).

## 1. Pointwise bound and labels

Write $A(g)=1-g+\binom g2$. It is nonnegative on all nonnegative integers. For $g\ge1$,
$$
 A(g)-\binom g3=-\binom{g-1}3,\qquad (1-g)\binom s2\le0.
$$
This proves the bound for all these $g$, including $g=1,2$ where $A(g)=0$. At $g=0$ the prime has weight one once $Y$ is sufficiently large. On a composite with $s\le1$, either $c\ge1$ or the smallest prime is at least $U$ and no larger than $\sqrt q$. In either case $c+D\ge1$.

For $s\ge2$, an $S$-pair has product $>Y^{2w}$ and its complement is at least $Y^{1-2b}/8$. The minimum margins $2w-u$ and $1-2b-u$ across the four rows are $0.0001$ and $0.0006$. The smaller side is therefore in the plateau of $\Psi_Y$ for all large $Y$. On squarefree outputs two pairs produce the same smaller divisor precisely when they coincide or are complementary. The second possibility forces exactly four prime factors, all in $S$. Then at least three divisors are counted and $1-4+6-3=0$. Extra contributions from the transitions only decrease the weight. Excluded outputs have weight zero.

In the preliminary rough expansion, ordered distinct marks in a block of size $a$ carry the factor $1/a!$. For a divisor of a squarefree output every marked label belongs to precisely one side. For two $G$-marks the assignments to opposite sides must therefore both occur, each with coefficient $1/2$. Assigning both to the same side still carries $1/2$. The remaining factors are uniquely $k,n$ once the divisor and marks are fixed. Across repeated large primes the representation may gain multiplicity, bounded by a fixed divisor power. Every such discrepancy forces a square at least $Z^2$, covered by the square-factor estimates of §3.

The final deletion of unwanted patterns can be implemented by ordering the **labels**, independently of their prime sizes. For each list of membership classes choose the first admissible index in $[v,w]$ if present and otherwise the first pair of $J$-indices. This rule depends only on that list. Each permutation still contributes $1/m!$ for $m$ labels. The chosen pair has product exponent in $[2z,w)$, with $2z>v$. Distinctness across sides can be dropped at the repeated-large-prime cost. No ordering condition on the actual primes is necessary.

## 2. Reconstruction of the two splits

In a term without $D$, the chosen first $G$-prime $r$, or 1, obeys $r<V$. For $rd\le V$, the patterns with $G$-marks alone fit $V^3$, and $C_*$ alone fits $UV$. For one $C_*$ and one or two $G$'s, the two factors are $C_*$ and the product of the $G$'s with $d$. For two $S$'s use one $S$ with $rd$, and the other $S$ separately. This gives precisely $(u,2v)$ and $(b+v,b)$ as upper bounds. The first $S$ is distinguished by label. Coprimality of the two factors is part of Proposition 2.2. A short-product constraint never joins the two coefficients.

For $D$, expand the sieve of $n$ first. In the long branch $rd_2>V$, the small factor is $r$ times the first increasing prefix of $d_2$ crossing $V/r$. The remaining $k$ is still rough. In the complementary branch one may insert $\mu^2(R_1R_2kd_2)$ because $k$ is still rough and the squarefree $d_2$ has all primes below $Z$. Any newly excluded term then has a repeated prime at least $Z$. Inserting this constraint after expanding the sieve of $k$ without preserving the coprimality would be unsafe.

Now put $k=d_1l$. In the second long branch set $d_i=t_i e_i$ with $t=r t_1t_2$ selected by the increasing prefix of $d_1d_2$ with its two membership labels. The three decisive tests are
$$
 V<t,\qquad t/P^+(t_1t_2)\le V,\qquad
 P^+(t_1t_2)<P^-(e_1e_2).
$$
They force a unique split with $t\le VZ=W$. The denominator in the second test must omit $r$ when finding the last appended prime. The draft does this. The remaining earlier-branch test is $rt_2\le\lfloor V/e_2\rfloor$. The two comparisons across sides each admit exact finite Fourier separation at logarithmic cost. Internal squarefreeness and these tests already separate the small-prime sets. The surviving cross condition with $l$ is $(t,l)=1$. A Möbius truncation at $Y^{\eta/1000}$ costs less than the Type II saving $Y^{\eta/400}$. Larger common divisors force large squares, and any overlap of marked primes costs the same type of error. The square-supported weight has to be assembled before using the signed model estimate.

In the short branch $rd_1d_2\le V$, write $e=1$ or $2$ as in the draft. Here
$$
 d_0=e (R_1R_2/r)(r d_1d_2)\le2V^2,\qquad
 d_0l=eR_2d_2(R_1d_1l)\le4V^2\sqrt Y.
$$
The first inequality uses at most **one** remaining $G$-prime. The squarefree indicator on $d_0l$ is exactly the one in Proposition 2.3. For $e=2$ it enforces odd $l$. The actual sequence at multiples of $d_0l$ counts the desired odd $q$ by the forced parity of the square. The model requires its stated separate division correction. After a smooth multiplicative partition, Mellin inversion places the factor depending on $eR_2d_2$ entirely in the outer coefficient. For any fixed $d_0$ its multiplicity is divisor bounded. The pointwise fixed-test bound in the proposition gives equicontinuity after half the saving is sacrificed, by uniform boundedness on the space of smooth functions supported in the fixed compact interval. Thus the cost for the test bumped by $x^{it}$ is polynomial in $|t|$, integrable against the rapid decay in the draft.

For all four rows the smallest slack among the transfer inequalities checked in [mass_check.py](mass_check.py) is $45\cdot10^{-6}$ at the upper Type II endpoint, after charging $\eta=5\cdot10^{-6}$. The largest exponent for $d_0l$ before fixed constants is $0.7302$. Type II and the divisor estimates apply with any fixed scale ratios for sufficiently large $Y$. No assertion about a practical threshold follows.

## 3. Independent certificate

I reran [the original integer certificate](../scales_certificate.py) and [the finite checks](../scales_sanity.py) and reproduced [the stored output](../scales_checks.txt). I then wrote a separate [integer calculation](mass_check.py) using **exact category counts** in place of the eleven marked moments and a different enclosure of the moving integrals. From the repository root run

~~~text
python generalization/audits/mass_check.py 320000
~~~

Python 3.10 or later suffices with assertions enabled. The default grid of 40000 already proves the required inequalities. These are the outward-rounded results on 320000 cells.

| Output exponent | Original enclosure at 80000 | Independent enclosure at 320000 | Claimed coefficient |
|---|---|---|---|
| 0.385 | [0.031298, 0.040201] | [0.03569103, 0.03580834] | 0.030 |
| 0.387 | [0.089254, 0.096917] | [0.09303358, 0.09313670] | 0.080 |
| 0.390 | [0.160822, 0.166896] | [0.16381499, 0.16390263] | 0.160 |
| 0.400 | [0.325707, 0.328229] | [0.32693474, 0.32699970] | 0.320 |

Partition the available factors into the five bands $J,G\setminus J,S,C_*\setminus S,[u,\infty)$. Endpoints may be chosen half-open for integration. For count vector $p$ let $F_p$ be the convolution of $p_i$ copies of $\mathbf 1_{B_i}(x)/x$ for each band $B_i$, divided by $\prod_i p_i!$. Keep $p_1\le1$ where the first band is $J$. The denominator follows by summing the ordered density over all assignments of these counts. The singleton has density $\mathbf 1_{B_i}(t)/t$. For at least two factors, multiplying by $t$ and cancelling one coordinate gives
$$
 tF_p(t)=\sum_{i:p_i>0}\int_{B_i}F_{p-e_i}(t-x)\,dx .
$$
The $p_i$ possible coordinates cancel the factorial ratio. This organizes the induction by total number of factors. Profiles with lower support endpoint at least 1 cannot contribute a positive density at 1, since the only singleton with support covering 1 is the final band, whose lower endpoint is $u<1$.

Start with cellwise lower and upper bounds for each parent density, zero off its support. Each band width is an integer number of cells, so the integral of either step function over the translated band is affine between consecutive grid vertices. The sum has the same property. Dividing by a positive affine function of the cell position is monotone or constant. Outward rounding at the two vertices and then taking the smaller lower and greater upper bound is valid throughout the cell. At $t=1$ use the single endpoint bound, including the exact prime contribution. The code uses arbitrary-size integers in units of $10^{-12}$.

For the divisor subtraction, split the counts into two vectors $p,p'$. The choices of labels on each side exactly replace $\prod_i(p_i+p'_i)!$ by $\prod_i p_i!p'_i!$ in the denominator. The sum over $u\le t\le1/2$ therefore uses $F_p(t)F_{p'}(1-t)$ with total low count at most one. The multiplier $A(g+g')$ is nonnegative and depends only on the total $G$ count. The program groups by the two counts $J,G$ before multiplying. This avoids the cancellation of the six separate terms in the original convolution. Complementary cells have index sum $N-1$ almost everywhere. There is no extra factor $1/2$. A divisor is a specified side, and each side with size below $1/2$ is already counted once.

**Endpoint clarification.** The original program uses left-closed cells starting at $w$ for singleton weights, whereas the pointwise minorant deletes $w$. Its cell inequalities are bounds almost everywhere, or pointwise after choosing right-continuous singleton representatives for the density. At the single point $t=w$ a literal pointwise lower bound for the open-interval singleton could fail. This has zero effect on the convolution or the evaluation at $t=1$. The proof should state the convention explicitly. The original recurrence, mark transitions and signed coefficients agree with the binomial expansions. The smaller independent enclosures lie strictly inside all four original ones.

## 4. Main term and weighted consequence

With $j=1,4$ the unweighted integral in $q$ equals $\sqrt Y I_f/j$. For ordinary squares the mean 2-adic multiplier is 1. For the divided case the local multipliers $1,0,1,2$ sum to 4. Odd-prime means are the same in both cases. Thus the leading factor is $\mathfrak S_j(h)\sqrt Y I_f/(\sqrt j\log Y)$. This gives exactly $|I|/(2\log X)$ and $|I|/(4\log X)$ multiplying the corresponding singular series when $\log Y=2\log X+O(1)$. The odd-root factor is already included. In the application $x=2k+1$, doubling the length restores the $X/(2\log X)$ factor. The common integral must stay unexpanded through local averaging, as in the draft.

For [review.md §1](../review.md), let $X=\sqrt N$ and $N^\beta\le H\le\sqrt N$. The test interval $[10^{-3}X,\sqrt{N-H}]$ has length at least $(0.999-o(1))\sqrt{N-h}$ uniformly. The fixed compact range permits the same finite-grid proof, including $H=\sqrt N$ where the smallest scales differ by a large fixed factor. Choose the fixed smoothing loss sufficiently small to retain $\kappa+0.0005$, possible even from the original lower bounds. Multiplying only the prime contribution by $\log N-2\log 1000$ works because the remaining von Mangoldt terms are nonnegative. For the $0.390$ row, $0.999(0.1605)=0.1603395$. Even the smallest limiting margin over the four rows is $0.0001795$. This proves the conversion with the stated range and exceptional-set size under the transfer hypotheses.

## 5. Continuation minorant

The continuation weight is positive on primes and can also be positive on semiprimes with both factors above $U$. It requires the separate endpoint estimate on actual outputs. Since $U^3>q$ and $q>U^2$ for all sufficiently large scales at fixed $\delta$, every other rough composite contributes at most zero and a semiprime has at most one factor at most $U$. Repeated prime factors do not increase the negative loss. The transfer exponents satisfy $VU=Y^{1/2-3\delta/4}$, $VZ=Y^{1/4-3\delta/4}$. At $\eta=\delta/10,\ \nu=o(1)$ both Type II endpoints and the short Type I range have slack.

There is a direct bound uniform for $0<\delta\le1/500$. Put $a=1/4-1/500$. On the larger simplex where each factor size is at least $a$, the triple product is at least $a^2(1-2a)$ by concavity of the log of the product. The unordered area is $(1-3a)^2/12$. The unordered four-factor volume is $(1-4a)^3/144$ and the product is at least $a^4$. No five factors fit. The limiting mass is at least
$$
 1-2\frac{(1-3a)^2}{12a^2(1-2a)}
   -3\frac{(1-4a)^3}{144a^4}
 =\frac{1808655629}{2792727504}>0.64763.
$$
At $a=1/4$ the same estimate gives $2/3$, agreeing with the draft's limiting bound. This calculation concerns the principal integral **before** the exceptional semiprime term is removed. For the suggested smooth support the offset ratios range between $\sqrt{1.20}$ and $\sqrt{1.48}$ up to $O(1/X)$, strictly inside the requested interval. The fixed positive integral and $Y=2\kappa X^2$ give a positive constant times $X S(h)/L$. A uniform endpoint bound $O((\delta+1/L)XS(h)/L)$ can then be absorbed by choosing $\delta$ sufficiently small once. The number $0.64763$ is not a constant for the resulting branching claim.

## 6. Assessment for publication

[GMPP Theorem 1.2 and its footnote](https://arxiv.org/pdf/2610.41356v1#page=2) give the benchmark $0.400,0.098$ and describe the unverified $0.391,0.0001953$ suggestion. [Their Lemmas 9.3–9.5](https://arxiv.org/pdf/2610.41356v1#page=49) already contain the greedy splitting and unmarked divisor mechanism. The plausible contribution here is the combined use of a starting marked prime, up to two marks in the weighted divisor estimate, and deletion of two low labels, together with the quantitative consequence. The $0.390$ row improves both short-end parameters relative to their theorem within the stated range. The $0.385$ row extends the range further at a smaller coefficient.

The numerical and combinatorial parts look suitable for a paper after the endpoint convention is made precise. A focused search did not establish priority. I would keep the analytic inputs explicit, document the external support repair and the nonsquarefree-shift dependency, and separate the one-step chain estimate from its iteration. This audit provides no proof of a claim for a prescribed shift or any particular initial prime.
