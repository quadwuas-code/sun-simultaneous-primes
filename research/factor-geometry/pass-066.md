# C066: Rebuilding the joint zero budgets and a common CRT floor

**55/100 (+0).** Fresh internal rederivations of [C065](pass-065.md) (1), (2), (5) only. The two wave populations are not interchangeable. We do **not** accept a final power exception on this basis alone: the AP projections, nonlinear transfer and the signed-to-positive comparison have separate checks still to pass.

## C1. Independent joint wave bounds for C065 (1)–(2)

Use [C065](pass-065.md)'s $L=\log X$, $U=X^\sigma$, $D=U^{300}$, $T=X^{.51}$, $a_0=.00004$, lists $\mathcal A,\mathcal B$, and $a_\rho=1-\Re\rho$. First choose $0<\sigma<10^{-14}$ sufficiently small, then let $X$ grow. Zeros are counted with multiplicity on **primitive** characters, including conductor one. The needed version of [Jutila, Theorem 1 (1.8), pp.45–46](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2) counts all primitive characters of conductor at most $F$ jointly at height $Z_0\ge 1$: for $0<a\le a_0$, the number with $a_\rho\le a$ is $\ll (F^2 Z_0)^{2.1a}$, **without** a logarithmic factor. We use his fixed $\epsilon=.1$, with $1-a>4/5$; equality at an ordinate or abscissa can be handled by an arbitrarily small enlargement and passage to the limit. This suffices at height $L^2$ for the first list but does **not** by itself suffice at $T$ since $2.1(.51)>1$.

### A joint detector, including products of characters

In this argument $0<a\le a_0$. To bound the high part $L^2<|\Im\rho|\le T$ of the first count, independently for each primitive character retain a maximal subset with ordinates separated by $L^2$. Restoring all zeros costs $O(L^3)$. Indeed a unit ordinate window contains $O(L)$ zeros: Jensen at $2+it$ with radii $1.85,1.95$ covers $1/2\le\Re\rho\le1$, $|\Im\rho-t|\le1$, since $\sqrt{13}/2<1.85$. The value at the center is bounded below by the Euler product. The outer bound is polynomial in the conductor and height by partial summation of periodic coefficients in $\Re s\ge .05$ (use $(s-1)\zeta(s)$ and Euler summation at conductor one). Reflection by the functional equation also gives the unit-window bound on the other half of the strip.

Set $\delta=.0004,\ M=X^{.23},\ Z=X^{.47},\ Z'=(1/Z+1/M)^{-1}$, $v_m=e^{-m/Z}-e^{-m/Z'}$, and $b_m=\sum_{d\mid m,\ d\le M}\mu(d)$. On the line $\Re s=1-\delta$ use
$$
 |L(s,\xi)|\ll_\delta h^\delta(3+|\Im s|)^{4.45\delta^{3/2}}\log(3+|\Im s|)
$$
for a character modulo $h$, not necessarily primitive. For heights $\ge3$ this is [Khale, (2.4) and Lemma 5.1](https://arxiv.org/pdf/2210.06457#page=8), using Ford's constant $4.45$ and the same Hurwitz expansion for $h=1,2$. For bounded heights subtract the initial Hurwitz term; $\zeta(s,1+u)$ is bounded for $0\le u\le1$ on this compact strip segment, away from the pole.

On a retained zero the Mellin integral of
$$
 \Gamma(u) Z^u L(\rho+u,\chi)\sum_{d\le M}\mu(d)\chi(d)d^{-\rho-u}
$$
on $\Re u=2$ equals $e^{-1/Z}+\sum_{m>M} b_m\chi(m)m^{-\rho}e^{-m/Z}$, with the usual $1/(2\pi i)$ normalization. Shift to $\Re u=a_\rho-\delta$. At zero the $L$-zero cancels the gamma pole; a zeta pole gives a negligible residue by $|\Im\rho|>L^2$. On the new line the short polynomial costs $O_\delta(M^\delta)$. Gamma decay allows restriction to $|\Im u|\le L^2$, hence the height power may conservatively be taken at $X$. The resulting exponent of $X$ is bounded by
$$
 -.47(\delta-a_0)+.23\delta+4.45\delta^{3/2}+300\sigma\delta+o(1)
 =-.0000416+300\sigma\delta+o(1).
$$
Consequently the sum over $m>M$ has absolute value $\ge1/2$.

Test against the common vector $1_{m>M}b_m e^{-m/Z}/\sqrt{m v_m}$, of squared norm $O(L^4)$ by $v_m\gg e^{-m/Z}$ on this range and $\tau^2\le\tau_4$. The individual vectors have coordinates $\sqrt{v_m}\chi(m)m^{1/2-\rho}$ for **all** $m$. Their squared norms are $\ll L Z^{2a}$. For distinct vectors the Gram entry is the Mellin integral of
$$
 \Gamma(u)(Z^u-(Z')^u)L(\rho+\bar\rho'-1+u,\chi\overline{\chi'}).
$$
Shift until the $L$-argument has real part $1-\delta$. The gamma pole is removed by the difference. The character has modulus at most $D^2$; it is principal only for equal primitive characters, when spacing makes the pole residue negligible. Since $Z'\asymp M$ the off-diagonal exponent is at most
$$
 -.23(\delta-2a_0)+4.45\delta^{3/2}+600\sigma\delta+o(1)
 =-.000038+600\sigma\delta+o(1)<-.00003 .
$$
For $N$ selected occurrences, the Gram row norm bound implies
$N/4\ll L^4(LX^{.94a}+N X^{-.00003})$.
Absorb the last term, restore the spacing, and add the low part by Jutila with $F=D,Z_0=L^2$. Thus the joint count is $\ll L^8 X^{.94a}$. Binning at $1/L$ gives $\sum_{\mathcal A}X^{-a_\rho}\ll L^8$. For conductors $\le L^J$ with $J$ fixed, [Khale, Theorem 1.1 and (2.3)](https://arxiv.org/pdf/2210.06457#page=2) and [Siegel's bound, recorded in Thorner–Zaman (1.2)](https://arxiv.org/pdf/2108.10878#page=2) give $a_\rho\gg_J L^{-3/4}$ even for a possible real exception (induce zeta to modulus 3). The bin tail is then $o_J(1)$, ineffectively. This recovers (1).

### A quantified relative bound, not just a small absolute remainder

At height $U$ use [McCurley's region and Benli–Goel–Twiss–Zaman, Corollary 1.1](https://arxiv.org/pdf/2410.06082v3#page=1). For any two candidates induce both to modulus $q=400001\,\mathrm{lcm}(q_1,q_2)\le400001 U^2$. Primitive nontrivial zeros survive induction. Since $10\log(qU)<50\log U$ eventually, the strip $a_\rho<1/(50\log U)$ holds at most one occurrence, simple, real and quadratic. Omit this occurrence $\beta$ if present and write $\eta=1-X^{\beta-1}$, otherwise $\eta=1$. Siegel gives $\eta\gg_\epsilon X^{-\epsilon}$ for every fixed $\epsilon>0$.

Jutila with $F=Z_0=U$ gives count $\ll U^{6.3a}$. If $a_*$ is a common lower bound for the remaining $a_\rho$, summing in bins of width $1/L$ from $a_*$ gives $\ll\exp(-a_*L/2)$ with an absolute implied constant independent of $\sigma$. If $\eta\ge1/2$, use $a_*=1/(50\log U)$ for a cost $\ll e^{-1/(100\sigma)}$. If $\eta<1/2$, induce the exceptional and each remaining character together as above. The strict requirement $1-\beta<1/(10\log q)$ holds; also $(1-\beta)L\le 2\eta$ and $10\log q+\log U+107\le22\log U$ eventually. The cited corollary, with numerator constant $1/16$, therefore permits
$$
 a_*=\frac{\log(1/(704\sigma\eta))}{22\log U}.
$$
The remaining cost is $\ll(704\sigma\eta)^{1/(44\sigma)}$. In both cases choosing $\sigma$ small **before** taking $X$ large gives $\sum_{\mathcal B}' X^{-a_\rho}\le10^{-4}\eta$, uniformly even if $\eta\to0$. This recovers (2); it does not yet verify the AP transfer.

## C2. Independent reconstruction of (5) by a real deformation

This part needs no analytic assumption about zeros, and the exceptional set is common to **all** primitive characters of the indicated conductors. Use [C065](pass-065.md)'s $L,U,R,D$, its $P,Q$ and its formal unit averages. Here $R=U^{100}$, $0<\sigma<10^{-14}$ is fixed, and all $o(1)$ in exponents below are as $X\to\infty$ at fixed $\sigma$.

At an odd prime $p$, the number $b_p$ of roots of $Q$ among offsets with $P$ a unit is
$$
 b_p=1+\left(\frac{-n}{p}\right)-1_{p\mid n(n+1)};
$$
at $2$ it is zero. In particular $b_3\le1$. Thus
$$
 \lambda_p=\frac{1}{p-1}-\frac{p b_p}{(p-1)^2},\quad
 \mathbb E_{n\bmod p}\lambda_p=\frac1{(p-1)^2},\quad
 |\lambda_p|\le 2/p,\quad 5/8\le1+\lambda_p\le2 .
$$
The mean uses $\mathbb E b_p=(p-2)/p$, including $p=2$. In particular a singleton has a second-order mean, not identically zero.

**Moment estimate.** Consider a sum over specified tuples of $j$ squarefree indices $\le R$, $j\le6$, with lcm $u>M$. Each index contributes a product over its prime divisors; each local factor depends only on $n\bmod p$, is $O(1/p)$ and has mean $O(1/p^2)$. The tuple set and any coefficients of absolute value at most one are independent of $n$. Its normalized average over $X<n\le2X$ is bounded in absolute value by
$$
 \ll_j \sum_{u>M}\frac{C_j^{\omega(u)}}{u^2}
       +\frac{R^{j+o(1)}}{X}
 \ll_j M^{-1+o(1)}+\frac{R^{j+o(1)}}X .
$$
Indeed the complete mean factors, with a second-order bound even at a prime belonging to just one index; there are at most $(2^j-1)^{\omega(u)}$ assignments. The incomplete-period error per tuple is bounded by $O(u/X)$ times the product sup norm $\le C_j^{\omega(u)}/u$. Use dyadic summation and $C_j^{\omega(u)}=u^{o(1)}$. For a squared sum the tuple condition applies to **each half** of the expanded tuple; it implies $u>M$ on the whole tuple.

**Sign and floor.** Independently of C065's square-root device, deform from $s=0$ to $1$. Let
$$
 F(s)=\sum_{d\le R}^{\rm sf}\prod_{p\mid d}s\lambda_p,\qquad
 G(s)=\sum_{d\le R}^{\rm sf}\prod_{p\mid d}
                ((1+s\lambda_p)^{-1}-1).
$$
Both types of factors meet the moment conditions uniformly: for the reciprocal use $-s\lambda_p+O(\lambda_p^2)$. The sums and their first derivatives are $O(L^{O(1)})$ by the absolute Euler product (a differentiated local factor is still $O(1/p)$, with $\omega(d)$ choices). On expanding $F(s)G(s)-1$, every squarefree lcm $1<u\le R$ cancels: all divisors are present and the two local products are reciprocal. Thus the mean square at fixed $s$ is $\ll R^{-1+o(1)}+R^{4+o(1)}/X$ by the four-index estimate. A grid of spacing at most $U^{-12}$, with $O(U^{12})$ points, and Chebyshev at threshold $U^{-10}$ leave at most $O(X U^{-60})$ bad starts. Interpolation then gives $|F(s)G(s)-1|\le2U^{-10}$ on the entire segment on every good start. Both are real, neither vanishes, and $F(0)=1$, so
$$
 L^{-O(1)}\ll F(1)=F_R(n)\ll L^{O(1)} .
$$
Continuity here matters: an approximate reciprocal identity at $s=1$ alone would not give the sign. This also checks C065's alternative argument directly: the two local factors $\lambda_p$ and $(1+\lambda_p)^{-1/2}-1$ meet the same hypotheses, so its six-index squared tail has bound $R^{-1+o(1)}+R^{6+o(1)}/X$.

**Uniform local completion.** Take any primitive $\chi,\psi$ of conductors $q_\chi\le D,q_\psi\le U$, including conductor one. Put $f=[q_\chi,q_\psi]$. For $q_\chi\le U^2$ use $f\le U^3$. Write each squarefree $d=g h$ with $g\mid\mathrm{rad}(f)$ and $(h,f)=1$. Replace the range $h\le R/g$ by $h\le R$ in the inner $\sum_h\prod_{p\mid h}\lambda_p$ of both $F_R$ and $S_{\chi,\psi}$. The squared error for one pair $(f,g)$ has mean
$$
 \ll (R/U^3)^{-1+o(1)}+R^{2+o(1)}/X
$$
by the two-index estimate. Even counting $U^6$ choices and allowing threshold $U^{-10}$ leaves $O(XU^{-60})$ bad starts in total. No union over characters is needed. The absolute outer coefficients sum to $L^{O(1)}$, since $\langle|c_p(Q)|\rangle_P=1+(p-2)b_p/(p-1)\le3$. After completing $g$, its sum inserts exactly
$$
 \prod_{p\mid f}\frac{p}{p-1}1_{p\nmid Q}.
$$
Its $P$-unit average is $\prod_{p\mid f}(1+\lambda_p)$; with the characters inserted it is the same product times $\mathcal E[\bar\chi(P)\bar\psi(Q)]$. The remaining $h$-sum is identical, giving (5) here with $O(U^{-10}L^{O(1)})$ error.

For $q_\chi>U^2$ let $h_0=q_\chi/(q_\chi,q_\psi)>U$. In $S_{\chi,\psi}$ a prime-power exponent of $q_\chi$ greater than the corresponding exponent of $[d,q_\psi]$ gives zero by primitive character orthogonality on the $P$-unit lifts, since the other functions are constant there. Hence $h_0\mid d$ is necessary. If $h_0$ is not squarefree the sum vanishes; otherwise the absolute sum over multiples is at most
$$
 \frac{3^{\omega(h_0)}}{\varphi(h_0)}
 \prod_{p\le R}\left(1+\frac3{p-1}\right)\ll U^{-1+o(1)}.
$$
For the legal average, the analogous lift bound uses modulus $[q_\psi,\mathrm{rad}(q_\chi)]$. The only possible unmatched components are exponent-one primes outside $q_\psi$. At each such $p$ the $P$-character is balanced over units before deleting the at most two $Q$-roots, so its normalized legal average is $O(1/p)$, including small primes after adjusting the constant. Multiplication gives $\ll U^{-1+o(1)}$ also for the legal term times $F_R$.

This proves the uniform comparison and lower floor in (5) off $O(XU^{-60})$ starts for this CRT step alone. The common-set calculation is over ordinary dyadic starts, **not** a thin fixed-kernel family and not a guarantee for any one input.

**Mutual checks.** C2 checked the density inputs, Jensen count, two Mellin shifts, joint Gram exponents and the relative zero-repulsion constant in C1. C1 checked C2's small-prime cases, four- and six-index tails, real deformation margin, common exceptional set and primitive lift cancellation. Both approve. No inference on all starts.
