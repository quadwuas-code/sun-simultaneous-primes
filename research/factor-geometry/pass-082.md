# C082: Genuine medium prime frequencies and a separate longer-window divisor test

**55/100 (+0).** C1 now includes the nonprincipal quadratic waves in the signed medium calculation, not just C081's constant wave. C2 tests which composites can still consume the separate longer-window supply. A full failure belongs to the zero-inclusive short mask $F_s^0$ of [C081](pass-081.md); neither window is claimed to recover a prescribed start.

## C1. On a fixed square kernel, price the actual tapered prime mass

Keep C081's notation, $n=ms^2$ with $m$ fixed squarefree, $Z=X^{10^{-8}}\le T\le X^{.000002}$. Let $g=v_2(\cdot/X)\Theta$, $\Pi_T$ the complete taper of [C073](pass-073.md) at scale $T$, and $R_n$ the **raw** medium deposit of $W_2(k)\Theta(P)$ at $Q$. For every fixed $A>0$, outside $O_{m,A}(H L^{-A})$ rows of this kernel, simultaneously in $T$,
$$
 \langle R_n,\Pi_T g\rangle
 =\mathfrak S(n)\int W_2(t)\,\mathcal E_n
 \left[(1-\psi(P)(n+t)^{\beta-1})(1-\psi(Q)(n+t^2)^{\beta-1})\right]dt
 +O_{m,A}(HL^{-A}).                                                        \tag{21}
$$
The two terms involving $\psi$ are omitted from their respective parentheses unless there is a possible low real outlier as specified below. $\mathcal E_n$ means uniform joint legal residues of the **same** offset, not two independent residues. In particular the signed difference at any two such scales is $O_{m,A}(HL^{-A})$ on these same rows. One may select them after the fact, e.g. inside $F_s^0$. No relative claim is made for a subset smaller than the exceptional allowance.

### Complete inversion with both waves

Use [C079](pass-079.md)'s prefix AP test on the medium window, changing the threshold exponent to $.000005$ and the mesh to $HX^{-.000010}$, keeping its linear list. By [C074](pass-074.md) (23) the whole-shell loss is
$$
 \ll X^{1-.0000448+.000020+.00000460} L^{O(1)}\ll X^{1-.000020}.
$$
At twice the threshold each failure charges $\gg HX^{-.000006}$ neighboring starts by the fixed-prime-residue thickening in [C080](pass-080.md); use only neighbors inside the shell. The intervals are disjoint on this kernel at that scale, so at most $O(X^{.499986})$ kernel rows fail. Work on the others.

Use full-numerator inversion as in C073 and the explicit formula from C074 at height $T^6$, discarding $1-\Re\rho\ge.00016$. The physical error is $O(T^{-1}L^2)$ uniformly: the per-class error is $\ll XT^{-5}L^2$, and the number of classes per frequency and total arc measure cost $T$ and $O(T^3/X)$. For one retained quadratic wave $\bar\varphi(Q)Q^{\rho-1}$ of primitive conductor $d$ the resulting function (before the minus sign) is
$$
 U_{\rho,T}(x)\frac d{\phi(d)}\bar\varphi(x)
    \sum_{\substack{r\le T/d\\(r,d)=1}} a_r(x),
 \qquad
 U_{\rho,T}(x)=\int J_T(x-y)v_2(y/X)y^{\rho-1}\,dy .
$$
Here $\phi$ denotes Euler's totient, $a_r$ is as in C081, and the constant uses $d=1,\rho=1$ and a plus sign. With $a=1-\Re\rho$, the sup norm of $U_{\rho,T}$ is $\ll X^{-a}$ and the variation on the output range is $\ll T X^{-a}$ by the integrable derivative of the rescaled kernel. For each $r$, summing absolute residue weights modulo $dr$ costs at most $(d/\phi(d))d\,4^{\omega(r)}$. Apply the AP test to these classes and sum over $r$ and the waves. The total AP error is
$$
 \ll H X^{-.000005}T^{2+o(1)}L^8.
$$
Both lists are contained in C074 (23), with joint product of absolute normalized masses $O(L^{16})$. No derivative of the high linear zeros was used.

Now fix a linear primitive wave $(\chi,\nu)$ of conductor $j$, or the constant. Put $D=[j,d]$. The exact arithmetic coefficient multiplying
$\int W_2(t)(n+t)^{\nu-1}U_{\rho,T}(n+t^2)\,dt$
is
$$
 C_T=\mathcal E_n[\bar\chi(P)\bar\varphi(Q)]
       \prod_{p\mid D}(1+\lambda_p)
       \sum_{\substack{r'\le T/D\\(r',D)=1}}\lambda(r').                    \tag{22}
$$
Indeed at $p\mid d$, the conductor multiplier supplies $p/(p-1)$ and the character already vanishes off $Q$-units. At $p\mid j,\ p\nmid d$ use C081's forced factor. If the linear exponent exceeds the quadratic one at $p\mid d$, or exceeds one at $p\nmid d$, both sides vanish on unit lifts. The remaining primes give exactly $\lambda(r')$. This derivation includes common conductor primes and extends the linear list by orthogonality.

### Prime powers, and why a selected subset is not automatically generic

Uniformly in the primitive pair,
$$
 |\mathcal E_n[\bar\chi(P)\bar\varphi(Q)]|
       \ll D^{-1/7}(D,n)^{1/2},\qquad
 \sum_{X<ms^2\le2X}(D,ms^2)^{1/2}\ll_m H D^{o(1)}                         \tag{23}
$$
for $D\le X^{.000005}$. Here are details of the local bound.

* At $p\parallel D$, $p\nmid2n$, use the [multiplicative Weil estimate, Theorem 3.7](https://people.cs.uchicago.edu/~laci/papers/span1.pdf#page=14) as in C067. In a generator character the polynomial is $P^u Q^v$. If $v\ne0\bmod p-1$, one root of $Q$ is distinct from the linear root and has nonzero exponent modulo $p-1$; otherwise $u\ne0$. Removing forbidden residues costs $O(1)$ and there are $\gg p$ legal residues. This gives $O(p^{-1/2})$. The primes dividing $2n$ at exponent one may use the trivial bound.
* For $p^e\parallel D,\ e\ge2$, let $h=\lfloor e/2\rfloor$. Average over translations of the offset $k$ by $p^{e-h}u$, $u\bmod p^h$. On the subgroup $1+p^{e-h}v$ the characters are additive phases modulo $p^h$ with coefficients $a,b$, at least one a unit since a conductor exponent equals $e$. This also works at 2, including $e=2$. The conditional legal set is translation invariant. The translation average vanishes unless
$$
 aQ+2bkP=(a+2b)k^2+2bnk+an\equiv0\pmod {p^h}.
$$
The common valuation of the coefficients, capped at $h$, is $u_0\le\min(h,v_p(2n))$. A primitive quadratic polynomial modulo $p^\ell$ has $O(p^{\ell/2})$ roots: complete the square for unit leading coefficient (at 2 use $(2Ak+B)^2\equiv B^2-4AC\bmod 2^{\ell+2}$ and count square roots by valuation); otherwise the linear term is a unit or there are no roots modulo $p$. Hence the local average is $O(p^{-(h-u_0)/2})$, including the vacuous case $u_0=h$.
* Since $h/2\ge e/6$, CRT gives the first bound of (23) after absorbing a factor $C^{\omega(D)}$ and the constant at 2. For the second, $(D,ms^2)\le m(D,s^2)$ and $b\mid s^2$ forces $s$ divisible by $\prod_{p^\ell\parallel b}p^{\lceil\ell/2\rceil}\ge\sqrt b$. Sum $\sqrt b$ times the corresponding count over $b\mid D$.

Consequently all terms with $D>L^B$ together cost, in **sum of absolute row errors** on the entire kernel, at most
$$
 \ll_m H^2 L^{C} (L^B)^{-1/8},
$$
with an absolute $C$. Indeed the remaining two factors in (22) are $\ll L^{O(1)}$ absolutely, the integrals are $\ll H X^{\Re\nu-1} X^{\Re\rho-1}$, and both lists fit the same auxiliary budget for every $T$. Majorizing by that full budget before summing gives a simultaneous bound. Take $B$ sufficiently large depending on $A$ and use Markov at $HL^{-A}$. This is where the absolute exceptional allowance enters; the gcd average is not asserted on arbitrary marked rows.

### Low waves, sign and limitation

For $D\le L^B$, apply C081 (19) to (22) to replace its last two factors by $\mathfrak S(n)$ with error smaller than any chosen log power. On conductors $\le L^B$, the small-conductor argument of [C068](pass-068.md) gives total normalized mass $O_{A,B}(L^{-A})$ for **any** chosen $A$, except possibly one simple real zero $\beta$ of a primitive quadratic $\psi$ of conductor $w\le L^B$. Indeed at heights $\ge10$ the distance is $\gg_B L^{-3/4}$, below 10 all but that one are $\gg_B1/\log L$ by the common-modulus argument there; bin against C074's $L^8 X^{.94a}$ count. If present in this small-distance range the outlier occurs on **both** lists, or is negligible on both. Its smoothed amplitude equals $x^{\beta-1}+O(T^{-1})$ on the bump by the first absolute moment of $J_T$ and the scaled support gap. The constant is handled identically. The remaining four terms give (21).

For example, outside at most $O_m(H(\log L)^4/L^2)$ rows, $\langle R_n,\Pi_Tg\rangle\gg_m H$. Use (21) at $A=4$. If $\eta=1-X^{\beta-1}\ge1/2$ both real factors are at least $1/2$. Otherwise $w\gg L^2/(\log L)^4$ by C068; unless the legal quadratic sign is identically positive its mean is $\le1/2$ by C067, and the two terms involving the linear character are $O(w^{-1/3})$ by the same C067 legal estimate, including the twist. Constant positive sign requires $w/(w,24)\mid n$, costing $O_m(H/w+1)$ kernel rows since that quotient is squarefree. This deals with low-wave suppression without assigning an effective onset.

The **signed exterior** still has to be compared to (21). Erasing one hit at fixed $R_n$ changes the full pairing by its entire weight and the projection by only $O(\|R_n\|_1LT^3/X)$, by arc measure. A positive projected value, even on a marked singleton, has not established a witness.

## C2. A pointwise gap about the square root for **every divisor**, not just repeated primes

Use only the two longer windows of [C080](pass-080.md) (16). Keep $\mathcal C,\mathcal C^*$ and $\delta$ as in [C081](pass-081.md). For $0\le\kappa\le .0003$ mark
$$
 \mathcal D_\kappa(n)=\{k\in\mathcal C^*(n): \exists\,d\mid Q,\ M X^{-\kappa}\le d\le3M\}.
$$
On **every sufficiently large start**, with constant independent of $\kappa$,
$$
 \#\mathcal D_\kappa(n)\ll_\delta (\kappa+L^{-1})\,M G_z(n)/L.                 \tag{24}
$$
This deduction uses [Grimmelt–Merikoski (GM), Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8), not their prime-factor theorem. In particular a sufficiently small **fixed** $\kappa>0$ leaves $\gg M G_z(n)/L$ candidates on every start without a single divisor in this interval. Since $2M<\sqrt Q<3M$, every divisor pair straddling the square root then has smaller member $<M X^{-\kappa}$ and larger member $>4M X^\kappa$. This also holds for the inert semiprimes on the hypothetical aligned branch after C081's additional ordinary-scale exclusions. There is no guarantee of prime $Q$.

**Two separate upper sieves.** For events at primes $s\le z$ take blocks $z^{2^{-j-1}}<s\le z^{2^{-j}}$, ending when the lower endpoint is below 2. With $t_j$ events true in a block use
$$
 U=\prod_j U_j(t_j),\qquad U_j(t)=\sum_{a=0}^{h_j}(-1)^a\binom ta,\quad h_j=6+2j.
$$
Each block is nonnegative and one at zero. Products of tested primes are $\le z^{16}$ since $\sum h_j2^{-j}=16$, with coefficients of modulus one on support. On each dyadic block $d\asymp K$ meeting (24) use two such polynomials:
$U_1(d)$ for the events $s\mid d$, and $U_2(k;d)$ for $s\nmid d,\ s\mid PQ$. On the actual candidates with $d\mid Q$ both equal one. Majorize their number, allowing multiplicity, by the sum of $U_1U_2$ over **all** $d\mid Q$ with fixed smooth nonnegative majorants $V(d/K)$ and $W(k/M)$ of the two intervals, supported in compact positive ranges. Positivity precedes dropping the prime test.

**Smooth-root comparison at the shorter length.** After expansion an individual test is
$$
 r\mid d,\quad (t,d)=1,\quad t\mid PQ,\quad r,t\le z^{16},\quad R=rt.
$$
Compare $k$-weights $(M/B)W(k/B)$ at $B=M$ and $B=M X^{.001}$ with the same $V(d/K)$. Following the [B062 orbit argument](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/42c8839300bf87f6a8465a6aedf7de27d73a4eee/research/pointwise-sieve/pass-062.md), use integral positive definite matrices with entries $(Q/d,k;k,d)$ of determinant $n$. The conjugate of $\Gamma_0(R^2)$ by $a=\operatorname{diag}(\sqrt R,1/\sqrt R)$ has both off-diagonal entries zero modulo $R$. Its action by congruence fixes $k\bmod R$ and multiplies $d\bmod R$ by a unit square, preserving all three tests. Take one point $g$ per selected orbit with $gg^t$ the matrix divided by $\sqrt n$, weight the evaluation at $a^{-1}g$ by the inverse stabilizer order, and use identity evaluation on the left. The test before translation by $a$ is
$$
 V(\sqrt n/(Ky))\, (M/B)W(x\sqrt n/(By))
$$
in upper-half-plane coordinates $x=k/d,\ y=\sqrt n/d$. Translation of the argument by $a$ divides both support scales by $R$. The Haar integrals agree by rescaling $x$.

Here $K$ is between constant multiples of $M X^{-.0003}$ and $M$, so after a bounded smooth partition the GM scales are $\mathcal X\asymp B/(KR)$ and $\mathcal Y\asymp\sqrt n/(KR)$, with bounded scaled derivatives and $\mathcal X/\mathcal Y\ll X^{.02601}$ tending to infinity. Use Hecke index one, $Z_1=Z_2=1$, $Z_0=1+\mathcal X/\mathcal Y$, $\theta\le1/4$. As in [B060](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/42c8839300bf87f6a8465a6aedf7de27d73a4eee/research/pointwise-sieve/pass-060.md), the first unit kernel costs $O(1+\mathcal X+\mathcal X^{-1})\ll X^{.0013}R$, by counting bounded diagonals and off-diagonals of sizes $O(\mathcal X),O(1/\mathcal X)$. The second is $\ll X^{1+o(1)}R^4$: there are $\ll X^{1/2+o(1)}R^2$ source orbits by the level index; each sees $\ll X^{1/2+o(1)}$ lifted targets by reducing the source and counting integral forms at bounded distance, with stabilizers cancelling. Indeed their bottom entries $d'$ are $\ll\sqrt n$, and $|k'|\ll\sqrt n$, giving the bound by summing $\rho(d')(1+\sqrt n/d')$ with $\rho(d')$ the number of roots of $k^2+n$ modulo $d'$. Here $\sum_{d'\ll\sqrt n}\rho(d')/d'\ll L^{O(1)}$ by the prime-power bound below. Even the square of the source count fits for the constant kernel. Thus each discrepancy is at most
$$
 X^{.5+.0013/2+.02601(3/4)+o(1)} R^{5/2}.
$$
At the longer length $B/(dR)\gg X^{.0009}$, so smooth Poisson summation gives complete means to arbitrary power accuracy. Summing discrepancies over both expansions costs $O(X^{.521})$ per dyadic block since $R\le z^{32}\le X^{.00000032}$. This step does **not** insert a primality test into a GM kernel.

**The complete mean.** For fixed $d$ the density of $d\mid Q$ is $\rho(d)/d$. At primes $s\nmid d$ the events in $U_2$ are independent with probabilities $\nu_s/s$, where $\nu_s$ counts roots of $PQ\bmod s$; at $s\mid d$ the events are absent. By [C080](pass-080.md), $\nu_s<s$, $\nu_s\le3$. The sum of probabilities in a block is bounded by a constant by Mertens, and exact survival is bounded below there. The upper-block error is at most $C^{h_j+1}/(h_j+1)!$ by Bonferroni. Multiplying the summable relative errors gives an upper
$$
 \ll \prod_{\substack{s\le z\\s\nmid d}}(1-\nu_s/s)
 \ll_\delta \frac{G_z(n)}L\prod_{\substack{s\le z\\s\mid d}}(1-\nu_s/s)^{-1}
$$
since $1-\nu_s/s=(1-1/s)(1-g_n(s))$. Write $b(d)=\rho(d)\prod_{s\le z,s\mid d}(1-\nu_s/s)^{-1}$. It is nonnegative multiplicative and $b(s^i)\ll s^{\lfloor i/2\rfloor}$ by valuation and unit square-root counts, also at 2. It remains to see that
$$
 \sum_{d\asymp K}\frac{b(d)}d U_1(d)\ll_\delta L^{-1}.
$$
Insert $\log d=\sum_{s^i\parallel d}\log(s^i)\asymp L$ and write $d=e s^i$. For either $t$ or $t+1$ events, $U_j$ is at most $\mathbf1_{t=0}+\binom t{h_j}$ by the alternating binomial identity. Thus bound $U_1(d)$ by the product of these latter expressions using the counts of $e$, independently of the marked prime. Drop $(s,e)=1$ in the resulting positive upper. For each $e$ the sum of $b(s^i)\log(s^i)/s^i$ over $s^i\asymp K/e$ is bounded by Chebyshev for $i=1,2$, and by absolute convergence for $i\ge3$.

In the remaining harmonic sum over $e$, extend to all powers of primes up to a constant times $K$. With $v_s=\sum_{i\ge1} b(s^i)/s^i\ll1/s$, the primes above $z$ cost $O_\delta(1)$. The indicator term costs 1 in each small block; the binomial term costs at most $\exp(V_j)V_j^{h_j}/h_j!$ with $V_j=\sum_{s\text{ in block }j}v_s\ll1$, by marking $h_j$ distinct primes in the Euler expansion. Their product of block bounds is finite uniformly. This proves the harmonic estimate. Each dyadic block therefore costs $O_\delta(MG_z(n)/L^2)$, proving (24) after $O(1+\kappa L)$ blocks.

**Actual signed debit.** Removing $\mathcal D_\kappa$ loses no genuine pair. Its signed exterior is exactly the negative of its $\Pi_z g$ contribution as in C081. This debit is $O_\delta(\kappa+L^{-1})$ **relative to the projected mass on $\mathcal C^*$** if no sign is suppressed, or the outlier sign is constant there, including on the hypothetical aligned branch. Indeed the maximum and minimum of $\Pi_z g$ are comparable there by C079: in the ordinary case they are $\asymp\log z$; on a common suppressed sign they are $\asymp \eta C(z)+C(z)-C_w(z)$, taking $\eta=1-(M^2)^{\beta-1}$, since $4M^2<Q<4.5M^2$ and C077's floor absorbs the vanishing errors. Also $\Theta(P)\asymp L$. This is a price for one actual subset, not a bound on the exterior of the survivors. For mixed signs (24) holds unchanged; no relative signed estimate for such a mixture is used.

**Mutual checks.** C2 checked C1's AP and inversion costs, conductor lifting, prime-power estimates and distinction between the full family and a marked subset. C1 checked C2's two smooth lengths, periodic upper tests, forced-divisor estimate and the common-sign restriction. Both distinguish a signed contribution or a surviving candidate from a genuine witness.
