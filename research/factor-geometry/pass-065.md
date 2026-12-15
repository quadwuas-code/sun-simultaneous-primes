# C065: Power exception for genuine dyadic pairs; a shorter translated two-factor range

**55/100 (+0), pointwise rubric.** The main advance is a **proposed** power bound on the number of actual starts without a high-half short prime pair. The count is over a full dyadic interval, the sufficiently-large threshold is ineffective, and a power-sized set can still contain every counterexample. This is internal research for independent audit, **not** a proof of Sun's conjecture.

The separate second argument lowers the translated interval exponent for one prime with a squarefree partner of at most two factors from $.717$ to every fixed $\theta>125/183$. A final conditional corollary concerns a retained exceptional sign; it is **not** needed for either unconditional argument. The sections use independent notation.

## C1. A proposed power-saving exceptional set for genuine pairs

This is a separate dyadic argument, **not** a claim on every start, not an assertion of novelty, and not a published result. It uses a power-scale zero model for both inputs rather than invoking a power-saving Gowers estimate. It merits fresh independent audit.

**Claim under audit.** There exists an absolute $c>0$ such that for all sufficiently large $X$, apart from $O(X^{1-c})$ integers $X<n\le2X$, one has
$$
 \#\{H/2<k\le H:n+k,\ n+k^2\ \text{both prime}\}\gg_\epsilon H X^{-\epsilon}
 \quad\text{for each fixed }\epsilon>0,\qquad H=\lfloor\sqrt X\rfloor .
$$
The lower bound is ineffective. The power in the exceptional count need not be useful numerically. In particular the claim would **not** by itself yield a bound of this form in every translated interval of length $X^{17/30+\epsilon}$.

### 1. Parameters and wave budgets

Write $L=\log X$, $V=(H/2,H]$, $P(t)=n+t,\ Q(t)=n+t^2$, $\Theta(x)=1_{x\text{ prime}}\log x$. Fix a smooth nonnegative nonzero bump $w$ supported in $(.30,.90)$, $0\le w\le1$, and put $W(v)=w(v^2/X)$ for positive $v$; it vanishes off $V$ for large $X$ and $I=\int_V W\asymp H$. Choose $\sigma>0$ sufficiently small, below $10^{-14}$, and set
$$
 U=X^\sigma,\quad R=U^{100},\quad D=U^{300},\quad T=X^{.51},\quad a_0=.00004 .
$$
Put $a(\rho)=1-\Re\rho$. List nontrivial zeros with multiplicity, by primitive character (zeta included), with $a(\rho)<a_0$. List $\mathcal A$ uses conductor $\le D$ and $|\Im\rho|\le T$, list $\mathcal B$ uses conductor and height $\le U$. Define
$$
 A(t,v)=1-\sum_{\mathcal A}\bar\chi(P(t))P(v)^{\rho-1},
 \quad B(t,v)=1-\sum_{\mathcal B}\bar\psi(Q(t))Q(v)^{\rho-1}.
$$
The first argument is a formal integer offset for residue averages; the second is real. Write $B_*(x)=1-\sum_{\mathcal B}\bar\psi(x)x^{\rho-1}$. A subscript on $A_d$ restricts conductors to divisors of $d$. We will use the following **total**, not per-character, estimates.

**Linear list.** For an absolute $C$,
$$
 \sum_{\mathcal A} X^{-a(\rho)}\ll L^C,\qquad
 \sum_{\mathcal A,\ \mathrm{cond}(\chi)\le L^J}X^{-a(\rho)}=o(1)
 \quad\text{for every fixed }J. \tag{1}
$$
Here are the modifications needed to [A016, spaced large values](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/43fd0c6e439a13d97245f15c17618eb31da8aa3d/research/almost-all/pass-016.md). For $0<a\le a_0$ bound the joint count with $a(\rho)\le a$ by $\ll L^C X^{.94a}$. At heights $\le L^2$ this follows from [Jutila (1.8), p.46](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2), giving $\ll(D^2 L^2)^{2.1a}$. Otherwise retain a maximal $L^2$-spaced subset **separately for each character**, costing $O(L^3)$ by the unit-height zero count. Use $M=X^{.23}, Z=X^{.47}, \delta=.0004$, $b(m)=\sum_{d\mid m,\,d\le M}\mu(d)$ and $v_m=e^{-m/Z}(1-e^{-m/M})$. The Mellin shift of A016 for the detector with $\sum_{d\le M}\mu(d)\chi(d)d^{-s}$ leaves
$$
 \left|\sum_{m>M}b(m)\chi(m)m^{-\rho}e^{-m/Z}\right|\ge1/2 .
$$
Indeed on $\Re s=1-\delta$ the residue-class expansion and [Ford's bound as given in Khale (2.4)](https://arxiv.org/pdf/2210.06457#page=3) give $|L(s,\chi)|\ll_\delta d^\delta(3+|\Im s|)^{4.45\delta^{3/2}}\log(3+|\Im s|)$ for **any** character of modulus $d$, principal or imprimitive included (sum the initial terms separately). Thus the shift costs at most
$X^{-.47(\delta-a)+.23\delta+4.45\delta^{3/2}+300\sigma\delta+o(1)}=o(1)$; the possible pole at 1 costs exponentially little by the height cutoff.

Move the characters **into the test vectors**, with entries $\sqrt{v_m}\chi(m)m^{1/2-\rho}$, against common coefficients $1_{m>M}b(m)e^{-m/Z}/\sqrt{m v_m}$ of squared norm $O(L^4)$. The diagonals are $O(L X^{.94a})$. In the off-diagonal Mellin integral of A016 replace zeta by $L(s+u,\chi\overline{\chi'})$ of modulus $\le D^2$, $s=\rho+\bar\rho'-1$. The factor $Z^u-(Z^{-1}+M^{-1})^{-u}$ cancels the gamma pole at zero. There is no pole of the $L$-function unless the two primitive characters agree, when spacing makes the residue negligible. Shifting to $\Re(s+u)=1-\delta$ now costs
$X^{-.23(\delta-2a)+4.45\delta^{3/2}+600\sigma\delta+o(1)}\ll X^{-.00003}$.
The maximum Gram row sum therefore gives for the selected count $N$,
$N/4\ll L^4(LX^{.94a}+NX^{-.00003})$, as required. Summing in $1/L$ bins gives the first part of (1). For conductors $\le L^J$, [Khale, Theorem 1.1 and (2.3)](https://arxiv.org/pdf/2210.06457#page=2) at high and bounded ordinates respectively, and [Siegel's bound as in Thorner–Zaman (1.2)](https://arxiv.org/pdf/2108.10878#page=2) for a possible real exception, give $a(\rho)\gg_J L^{-3/4}$ (include zeta by induction to a fixed modulus). Hence the second assertion follows from the same bins.

**Quadratic list.** There is at most one zero with $a(\rho)<1/(50\log U)$, necessarily a simple real zero $\beta$ of a quadratic character $\psi_*$, by [McCurley's region (1.2)](https://arxiv.org/pdf/2410.06082v3#page=1) applied to the lcm of any two conductors multiplied by a fixed integer. Put $\eta=1-X^{\beta-1}$ in this case and $\eta=1$ otherwise. By Siegel, $\eta\gg_\epsilon X^{-\epsilon}$ for any fixed $\epsilon>0$. We claim, choosing $\sigma$ small enough,
$$
 \sum_{\mathcal B}^{\prime} X^{-a(\rho)}
 \le 10^{-4}\eta , \tag{2}
$$
where only the single indicated occurrence, if present, is omitted. Jutila (1.8) gives $\ll U^{6.3a}$ zeros with $a(\rho)\le a$, $a\le a_0$, with **no log factor**. Summing bins from any lower bound $a_*$ in steps $1/L$ thus costs $\ll\exp(-a_* L/2)$. For $\eta\ge1/2$ take $a_*=1/(50\log U)$. For $\eta<1/2$, $(1-\beta)L\le2\eta$ and [Benli–Goel–Twiss–Zaman, Cor. 1.1](https://arxiv.org/pdf/2410.06082v3#page=1) applies at height $U$ and modulus $400001[\mathrm{cond}(\psi_*),\mathrm{cond}(\psi)]\le400001U^2$: the exceptional zero satisfies their strict hypothesis. Thus we can take $a_*=\log(1/(C_1\sigma\eta))/(C_1\log U)$ for an absolute sufficiently large $C_1$. This yields (2) uniformly even as $\eta$ tends to zero.

### 2. Two AP comparisons, then the nonlinear inverse

In the following, "outside a power exception" means outside $O(X^{1-c'})$ starts, where the absolute constant $c'>0$ can shrink finitely often. Errors $O(HX^{-c'})$ may likewise use different positive constants.

**Linear AP.** Outside a power exception, simultaneously for every $d\le D$, every $t\bmod d$ with $(P(t),d)=1$, and every prefix $V'$ of $V$,
$$
 \sum_{k\in V',\ k\equiv t\ (d)}\Theta(P(k))
 =\frac1{\varphi(d)}\int_{V'} A_d(t,v)\,dv+O(HX^{-b}),
 \qquad b=10^{-7}. \tag{3}
$$
Use the von Mangoldt formula just before [Thorner–Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9), differencing the two endpoints at common height $T$. The constants cancel; all zeros contribute by integrals of powers, including the possible exceptional zero. Induced characters have the primitive nontrivial zeros in the open strip, one lift per primitive conductor dividing $d$. Modulus 1 can also be treated by modulus 2. The remainder is $\ll(X/T)L^2$, and higher prime powers in length $H$ cost $O(L^2)$ by spacing at each fixed exponent.

For clarity, the discarded zeros of a character, $a(\rho)\ge a_0$, have normalized mean square over real $y\in[X,2X+1]$ at most
$$
 \frac1X\int_X^{2X+1}\left|\frac1H\int_{V'}\sum_\rho(y+v)^{\rho-1}\,dv\right|^2dy
 \ll L^2\sum_{\rho}X^{-2a(\rho)}\ll X^{-10^{-5}} .
$$
Use Cauchy in $v$ then integrate the powers of $y+v$. The cross kernel after extracting the two weights is $\ll(1+|\Im(\rho-\rho')|)^{-1}$ by integration by parts, with row sum $O(L^2)$. For $a_0\le a\le1/2$ use $1/L$ bins and [the bound in Jutila (1.3)](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2) $\ll(dT)^{3.1a}$; $2-3.1(.51+300\sigma)>.4$. The rest cost $O(TL/X)$ before logarithms. Average over characters by convexity. Discretize on $[n,n+1)$ **holding the target prime residue $P(t)\bmod d$ fixed**, not an offset evaluated at a real number. The actual sums change by $O(L)$ and the normalized retained model by $O(L^C T/X)$ using (1). Chebyshev and a union bound over $O(D^2 X^{2b})$ classes and prefix grid points with mesh $HX^{-2b}$ give (3). Moving off the grid costs $o(H X^{-b})$ by (1) and the trivial prime weight bound.

**Quadratic AP.** For $c_d$ the Ramanujan sum set
$$
 V_R(x)=\sum_{d\le R}\frac{\mu(d)}{\varphi(d)}c_d(x),\qquad
 h(x)=1_{X<x\le4X}(\Theta(x)-V_R(x)B_*(x)).
$$
Then $\|h\|_\infty\le X^{o(1)}$ since (2) controls $B_*$ and
$|c_d(x)|\le\sum_{j\mid(d,x)}j$ gives $|V_R(x)|\ll\tau(x)L^{O(1)}$ here. Uniformly on every subinterval and every class modulo $\ell\le U$, $\sum h=O(XU^{-1/2})$ on that progression. For the primes use the same explicit formula at height $U$, now with remainder $O((X/U)L^2+\sqrt X L^2)$; discarding zeros of $a(\rho)\ge a_0$ costs $\ll X^{1-a_0}UL$ after averaging. For the model, on one class modulo $\ell$ the average over complete periods of $V_R(x)\bar\psi(x)$ is the same as for
$$
 \frac{m}{\varphi(m)}1_{(x,m)=1}\bar\psi(x),\qquad m=[\ell,\mathrm{cond}(\psi)] .
$$
Indeed every squarefree $d\nmid m$ averages out by a missing prime, and the full divisor expansion on $m$ is present since $m\le U^2$. This gives the required class density per integer $\bar\psi(x)/\varphi(\ell)$ on units if the conductor divides $\ell$, zero otherwise. The constant term uses conductor 1. Nonunit classes have no primes in the range. Endpoint and partial summation errors cost $\ll R^2 U^3 L^{O(1)}$ by period $\le d U^2$, $|c_d|\le\varphi(d)$ and variation $\ll U X^{-a(\rho)}$ on each wave. This proves the AP comparison.

**Power transfer.** Consequently outside a power exception
$$
 \sum_{k\in V} W(k)\Theta(P(k))\Theta(Q(k))
 =\sum_{k\in V} W(k)\Theta(P(k)) V_R(Q(k)) B_*(Q(k))+O(H X^{-c'}). \tag{4}
$$
To see this, take $N=\lceil4X\rceil$, $f$ the conjugate phase of each row error supported on the starts, $g=\Theta$ restricted to $[1,N]$. Expand $w((Q(k)-n)/X)$ by Fourier inversion, giving modulations $e(-s n/X)$ on $f$ and $e(s x/X)$ on $h$. The part $|s|>U^{1/20}$ is power-small by smoothness, the trivial $O(XH)$ support count and the subpower sup norms. On the remaining part apply [Peluse–Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122v2#page=2) to the three functions after normalizing by sup bounds $\ge1$, with $\delta=U^{-\kappa}$ for sufficiently small fixed $\kappa>0$. If the normalized correlation exceeds $\delta N^{3/2}$, the small-$N$ alternative is impossible and the last function has a Fourier coefficient $\gg X U^{-1/20}$ at a frequency $\alpha$ with $q\le U^{1/20},\ \|q\alpha\|\le U^{1/20}/N$. But summing in classes modulo $q$ and partial summation including the modulation bound the unnormalized coefficient by $\ll q(1+U^{1/20})XU^{-1/2}$, impossible. Integrate using $\|\widehat w\|_1<\infty$, undo the subpower normalization and use Markov on the absolute row errors. This is where the genuine prime on the quadratic side enters; the $k$-restriction is **not** a free arbitrary modulation.

### 3. Completing the Euler factors without an unjustified long product

For residue averages use $\langle\cdot\rangle_P$ for uniform formal offsets $t$ conditioned on $P(t)$ a unit at the primes involved, and $\mathcal E$ for the same average conditioned on **both** $P(t),Q(t)$ units. Use the CRT on any common multiple of the moduli in question: adding irrelevant primes with independent conditions does not change the average. At $p=2,3$ check nonemptiness directly, and at larger $p$ at most three residues are forbidden.

Set
$$
 \lambda_p(n)=\frac{\Pr_{P\ {\rm unit}\ (p)}(Q\ {\rm unit}\ (p))}{1-1/p}-1,
 \qquad F_R(n)=\sum_{d\le R}^{\rm sf}\prod_{p\mid d}\lambda_p(n).
$$
Here and below sf means squarefree. Thus $\lambda_p=\langle -c_p(Q)/(p-1)\rangle_P$ and $|\lambda_p|\ll1/p$. Also $\mathbb E_{n\bmod p}\lambda_p=1/(p-1)^2$: in counting $n,t$ the two forbidden $n$ residues coincide precisely at $t=0,1$. Let $\chi,\psi$ range over the characters in the two lists **and** the trivial conductor-one character for either constant term. Write $q_\chi,q_\psi$ for their conductors, $f=[q_\chi,q_\psi]$ and define
$$
 S_{\chi,\psi}=\sum_{d\le R}\frac{\mu(d)}{\varphi(d)}
 \left\langle\bar\chi(P)\bar\psi(Q)c_d(Q)\right\rangle_P .
$$
Outside a power exception, uniformly,
$$
 S_{\chi,\psi}=F_R(n)\mathcal E[\bar\chi(P)\bar\psi(Q)]+O(U^{-1/2}),\qquad
 L^{-C'}\ll F_R(n)\ll L^{C'}. \tag{5}
$$

First, if $q_\chi>U^2$, only $q_\chi\mid[d,q_\psi]$ can contribute, by unit-lift cancellation of the primitive character on $P$. Thus $h_0=q_\chi/(q_\chi,q_\psi)>U$ must divide $d$. Since $\langle|c_p(Q)|\rangle_P\le 5$, summing $5^{\omega(d)}/\varphi(d)$ over these squarefree multiples costs $\ll L^{O(1)} h_0^{-1+o(1)}$. For the legal average, any exponent of $q_\chi$ greater than both 1 and the corresponding exponent of $q_\psi$ gives zero by the same lift cancellation; otherwise at each $p\mid h_0$ the balanced linear character loses at most two residues, giving a factor $O(1/p)$ (adjust the constant at 2 and 3). This suffices as $|F_R|\le L^{O(1)}$ by the absolute Euler product bound.

Otherwise $f\le U^3$. Split $d=g h$ with $g\mid\mathrm{rad}(f)$, $(h,f)=1$. The $h$-part factors as $\prod_{p\mid h}\lambda_p(n)$. For every such $f,g$ replace the cutoff $h\le R/g$ by $h\le R$ at cost $\le U^{-10}$ on that inner sum outside a common power exception. Indeed the mean square of the added tail over the starts is
$$
 \ll \sum_{u>R/U^3}\frac{C_2^{\omega(u)}}{u^2}+\frac{R^4}X
 \ll (R/U^3)^{-1/2}+R^4/X .
$$
To check this, group the two indices by their lcm $u$. The complete residue mean at a prime is $O(1/p^2)$ both for singleton occurrences by the exact mean and repeated occurrences by the size bound. There are at most $3^{\omega(u)}$ assignments. Replacing intervals by complete means costs at most $O(R^2/X)$ times the product sup norm per pair, which is bounded. Chebyshev and even $U^6$ choices suffice. The sum over $g$ of the absolute outer coefficients costs $\ll L^{O(1)}$. Completing $g$ inserts $\prod_{p\mid f}p1_{p\nmid Q}/(p-1)$, so leaves precisely the legal average times $\prod_{p\mid f}(1+\lambda_p)$ and the common $h$-sum. The identical decomposition of $F_R$ with these same $f,g$ gives the comparison in (5).

For the lower bound let $\xi_p=(1+\lambda_p)^{-1/2}-1$ and $J_R=\sum_{d\le R}^{\rm sf}\prod_{p\mid d}\xi_p$. Then $|\xi_p|\ll1/p$ and $\mathbb E_{n\bmod p}\xi_p=O(p^{-2})$ by Taylor expansion, so $|J_R|\ll L^{O(1)}$. In the product $F_R J_R^2$ grouped by the lcm of the three indices, the term for 1 is 1 and every lcm $1<u\le R$ contributes zero, since $ (1+\lambda_p)(1+\xi_p)^2=1$ and no cutoff binds for divisors of $u$. The remaining tail has mean square $\ll R^{-1/2}+R^{12}/X$: group the **six** indices by their lcm $>R$, and use the preceding local mean argument with at most $63$ assignments at each prime. This proves $F_R J_R^2\ge1/2$ outside a power exception, giving (5) with no positivity assumed for a truncated Ramanujan sum.

Now expand the right side of (4) over $d$ and quadratic waves. On each class modulo $m=[d,q_\psi]\le U^{101}$, use (3) and partial summation with $W(v)Q(v)^{\rho-1}$ of variation $\ll U X^{-a(\rho)}$ (or $W$ alone). The errors cost $\ll H X^{-b}RU^{102}$ by (2). In the main term $A_m$ may be extended to $A$ inside the $P$-unit average: all extra characters vanish by averaging over their unit lifts above that class. Thus each pair of characters has coefficient $S_{\chi,\psi}$, and (1), (2), (5) give
$$
 \sum_{k\in V}W(k)\Theta(P(k))\Theta(Q(k))
 = F_R(n)\int_V W(v)\mathcal E[A(t,v) B(t,v)]\,dv + O(H X^{-c'}). \tag{6}
$$

### 4. Positivity in the presence of many linear waves

Uniformly in $n,v$,
$$
 \mathcal E A=1+o(1),\qquad
 \mathcal E[A\psi_*(Q)]=\mathcal E[\psi_*(Q)]+o(1) \tag{7}
$$
when the latter character exists. Indeed the absolute legal average of a nontrivial primitive $\bar\chi(P)$, with or without $\psi_*(Q)$, is $\ll q_\chi^{-1/3}$. At odd prime powers of exponent $>1$ in $q_\chi$, the average vanishes on unit lifts since the quadratic character has conductor exponent $\le1$ there. At 2 an exponent $>3$ likewise vanishes. At odd $p\mid q_\chi$ of exponent 1 and with no Page component, delete at most two residues from a balanced sum. With Page component and $p\mid n$ the component on $Q$ is constant 1 on legal offsets and the linear sum vanishes. Otherwise write both characters as powers of a generator of order $p-1$. The polynomial $P(t)^j Q(t)^{(p-1)/2}$, $0<j<p-1$, has at most three distinct roots and at least one simple root of $Q$ distinct from the root of $P$; its multiplicity in the product is $(p-1)/2$. Thus the [multiplicative Weil bound, e.g. Thm. 3.7](https://people.cs.uchicago.edu/~laci/papers/span1.pdf#page=14) (also [Theorem 4 here](https://arxiv.org/pdf/1505.02983#page=10)) gives a complete sum $O(\sqrt p)$ even in the shared-root case. Multiplication of normalized bounds and absorption of $C_3^{\omega(q_\chi)}$ proves the estimate. Now split (1) at $q_\chi=L^J$ with $J$ fixed sufficiently large, say $J>10(C+10)$, to obtain (7), including the conductor-one zeta waves in the small part.

By the sign calculation in [C055](pass-055.md) and [C059](pass-059.md), $\mathcal E[\psi_*(Q)]\le1/2$ unless $\psi_*(Q)$ is identically $+1$ on legal offsets. Therefore by (7) the constant and possible Page part of the integrand average contribute at least $.4$ before multiplication by $W$, except in the identically positive case. There combine the two terms **first**: they give $(1-Q(v)^{\beta-1})\mathcal E A\ge .9\eta$ for large $X$. Without a Page character the contribution is $1+o(1)$.

A direct sup bound on $A$ would still lose logarithms on the other quadratic waves. Instead, for each such wave let
$$
 b(t,v)=\bar\psi(Q(t))Q(v)^{\rho-1}X^{a(\rho)},\qquad q=q_\psi .
$$
We show, uniformly on the good rows of (3),
$$
 \left|\int_V W(v)\mathcal E[b A]\,dv\right|\le 2I . \tag{8}
$$
Here $|b|\le1$ and its variation in $v$ is $O(U)$. First relax the $Q$-unit constraints outside the primes dividing $q$ and the primes $\le z=L^J$, retaining all $P$-unit constraints. In either (8) or its version with $b$ replaced by 1, this changes the average by $O(L^C/z)$: a changed linear character term has a conductor prime $p>z$ not dividing $q$, averages to zero after relaxation and has factor $O(1/p)$ before it by deleting at most two residues. Let $Z_0$ be the probability of the remaining $Q$-unit constraints under the $P$-unit law. We have $Z_0\gg L^{-C_4}$ by Mertens and nonempty local cells.

Keep $1_{(Q,q)=1}$ exactly. For the other constraints use the even Bonferroni polynomial
$$
 \mathcal W(Q)=\sum_{\substack{e\mid Q,\ e\ {\rm sf}\\p\mid e\Rightarrow p\le z,\ p\nmid q\\\omega(e)\le 2\lceil\log L\rceil}}\mu(e).
$$
This is nonnegative on integers. Its absolute indicator error has $P$-unit expectation $\le (C_5\log\log z)^j/j!$ for $j=2\lceil\log L\rceil+1$ by independence and the odd adjacent bound. That is smaller than every negative power of $L$, sufficient after division by $Z_0$ and (1). Every $e\le z^{2\lceil\log L\rceil}=X^{o(1)}$. Apply (3) **in reverse** on classes of modulus $eq\le U^2$, using partial summation with $W b$ (or $W$). Once again extra linear characters in the formal $P$-unit average vanish by unit lifts. Consequently
$$
 \int_V W(v)\mathcal E[b A]\,dv
 =\frac1{Z_0}\sum_{k\in V}W(k)\Theta(P(k))1_{(Q(k),q)=1}\mathcal W(Q(k))b(k,k)+o(H).
$$
The reverse AP errors are $\ll Z_0^{-1}H X^{-b_0}U^3 X^{o(1)}=o(H)$ with $b_0=10^{-7}$ the exponent of (3). The same equality holds replacing $b$ by 1 **without changing $q$ or the weights**. By nonnegativity the absolute discrete sum is bounded by that version, whose normalized value is $(1+o(1))I$ by (7). This proves (8); no positivity of the formal linear model was presumed.

By (2) and (8) all non-Page quadratic waves together cost at most $.0002\eta I$. Thus the integral in (6) is $\gg\eta H$. For precision, let $c_6>0$ be a fixed exponent valid for the final additive error in (6), after absorbing all logarithms. The sum of errors there comes from (4), $O(HX^{-b}U^{202})$ and $O(HL^{C}U^{-1/2})$, all with fixed positive savings. Choose $\epsilon_0=\min(\epsilon/2,c_6/2)$ and apply Siegel to the final size comparison: $\eta\gg_{\epsilon_0}X^{-\epsilon_0}$. By (5) the main term is $\gg_{\epsilon_0}H X^{-\epsilon_0}L^{-C'}$, dominating the additive error. Removing both logarithms costs at most $\log^2(4X)$ and gives the stated count. The constant in the power **exceptional count** can be chosen independently of $\epsilon$. This argument still pays for **exceptional starts** in (3), (4), (5); it cannot discard even a single specified candidate for a counterexample.

## C2. A two-factor partner for all $\theta>125/183$ via a pooled signed estimate

We improve [C064](pass-064.md)'s two-factor interval threshold, **not** its roughness exponent. With that pass's notation, simultaneous legal cells, exceptional allowance $O_\theta(Y\exp(-c_\theta L^{.272}))$ and floor $\gg H\exp(-4L^{.28})$, we get a genuine $Q$ prime and squarefree $P$ with at most two prime factors and $P^-(P)>Y^{.011}$ at the same offset whenever $125/183<\theta\le1$. This is not a genuine prime pair theorem.

### Pooling a possibly adversarial set of rows

Take $g=244/125$, fix $\max(.70,1/(\theta g))<\delta<\delta'<3/4$, and let $y=Y^\delta$. Thus $3X<y^g$ eventually. Fix one legal lifted cell $n\equiv a,\ k\equiv b\bmod m$ as in [C062](pass-062.md). Write
$$
 A_n=\varphi(m)^{-1}\int_V F_B(n+v^2)\,dv,\qquad
 V_n^0=\prod_{p\le z_0,\ p\nmid m}(1-g_n(p)).
$$
For **any** subset $E$ of these input rows with $|E|\ge Y z_0^{-1/16}$, pool the values $P$ for $n\in E$, $k\in V$ in the cell, $Q$ prime and $P$ free of primes $\le z_0$. Use multiplicity with weight $\log Q$. Set
$$
 X_G=\sum_{n\in E} A_n U_n V_n^0\gg |E|H m^{-3/2}L^{-2},
 \qquad \rho(p)=1_{p>z_0}
$$
with multiplicative extension to squarefree $d$. Denote the pooled mass divisible by $d$ by $X_G\rho(d)/d+R_d$. For every fixed $J>0$,
$$
 \sum_{d\le y}\mu^2(d)3^{\omega(d)}|R_d|\ll_J X_G L^{-J}.       \tag{G}
$$

Indeed $R_d=0$ if a small prime divides $d$. On the rest use **one** divisor polynomial with coefficients $3^{\omega(d)}\operatorname{sgn}R_d$, fixed after choosing $E$ and independent of each individual row. Replace the small-prime indicator by its upper Bonferroni polynomial through even order $h\asymp L^{.20}$ over $p\le z_0,\ p\nmid m$ (the other primes cannot divide $P$ by legality). The absolute replacement error is bounded by the same polynomial of **absolute** divisor coefficients times the difference between this upper bracket and the lower one through $h+1$. Apply C064's signed projection separately to the two resulting products. They have squarefree support $\le y z_0^{h+1}<Y^{\delta'}$, coefficients bounded by a fixed divisor power, and disjoint prime ranges in their two factors. Hence the main terms factor. On the large primes $g_n(d)=1/d$; the small-prime bracket error costs at most
$$
 \frac{(O(\log L))^{h+1}}{(h+1)!}\sum_{d\le y}\frac{\mu^2(d)3^{\omega(d)}}d
$$
before multiplying by $A_n U_n$, negligible to every log power. The projection error is likewise negligible since $U_n,V_n^0\gg L^{-1}$.

For either prescribed product at most $O(Y z_0^{-1/4})$ rows can fail its projection. Both the predicted and actual mass per such row are $O(H L^{O(1)})$: for the actual one use $\sum_{k\le H}\tau(n+k)^C\ll_C H L^{O_C(1)}$. To see this, separate the $O(1)$ prime factors larger than $\sqrt H$ with multiplicity and greedily pack the rest into blocks with product $\le\sqrt H$. Adjacent blocks have product $>\sqrt H$ and $P\le3X=H^{O(1)}$, so there are $O(1)$ blocks. By submultiplicativity, $\tau(P)^C\ll\sum_{d\mid P,\ d\le\sqrt H}\tau(d)^{C'}$ for a fixed $C'$ (take a block of maximum divisor count or $d=1$). Sum by divisors using $\sum_{d\le\sqrt H}\tau(d)^{C'}/d\ll L^{O_{C'}(1)}$ by Euler products. As $m=z_0^{o(1)}$, the bad rows are negligible compared with $X_G$, proving (G). This is **not** a simultaneous absolute level on each individual row.

### Weighted linear sieve with an explicit kernel check

Use [Greaves, Theorem 1, pp. 72–75](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4716.pdf#page=3) with $R=2$, $U=.968$, $V_G=.016=(1-U)/2$, $V_G+2U=g$, and
$$
 W(t)=\min\{(t-V_G)_+,\, U-V_G,\, c t^2\},\qquad c=9(U-1/3)=714/125.
$$
These satisfy (1.5)–(1.8). Use $W(1)$ for primes above $y$, as in (2.9) and Lemma 1 when there is no small factor. Nonnegative weights and multiplicities are allowed by summing the pointwise sieve inequalities with those weights; equivalently approximate by rationals, replicate and divide, using the absolute error (G). The degree condition was checked above; the density conditions $(\Omega_1),(\Omega_2)$ follow by Mertens with fixed upper constants and lower discrepancy $\log z_0+O(1)=o(\log y)$, as only primes through $z_0$ were removed. Thus it suffices to certify the strict positivity of
$$
 \mathcal M=\int_0^{1/2}\frac{W(t)}{t(1-t)}dt
 -\int_{1/2}^U\frac{U-t}{t(1-t)}dt
 -\int_0^{1/2}\frac{W(t)}t h(t,1)\,dt .
$$
We do not assume an optimized numerical constant from that paper.

For the last integral use Greaves's definition of $h=\sum_{i=2,4,\ldots}h_i$ on p. 74. For original variables $x_1>\cdots>x_i>t$, write $R_j=1-\sum_{\ell<j}x_\ell$ and $v_j=R_j/x_j$. Then $\prod dx_j/x_j$ becomes $\prod dv_j/v_j$ in absolute value by triangularity. The conditions are $v_j\ge3$ for $j<i$, $2<v_i<3$, $v_j<v_{j+1}+1$ for $j<i$, and $0<t<R_i(1-2/v_i)$; this last bound implies $t<x_i$. For fixed $v_i=x$, integration in $t$ against the remaining denominator $u=R_i(1-1/x)-t$ costs at most
$$
 \int_0^{R_i(1-2/x)}\frac{ct}{R_i(1-1/x)-t}\,dt
 =cR_i B(x),\qquad B(x)=(1-1/x)\log(x-1)-(1-2/x).
$$
Since $R_i=\prod_{j<i}(1-1/v_j)$, the previous variables contribute $K^{i-1}1(x)$ with
$$
 Kf(x)=\int_3^{x+1}\frac{v-1}{v^2}f(v)\,dv\quad(x\ge2).
$$
The kernel is positive, $K1(x)\le 2(x-2)/9\le x^2/36$, and $K(v^2)(x)=(x^2-4)/2$. Iterating gives
$$
 \sum_{i=2,4,\ldots} K^{i-1}1(x)\le D(x)=2(x-2)/9+(x^2-4)/108.
$$
Thus the debit is at most $c\int_2^3 B(x)D(x)\,dx/x$. An outward rational replay gives $\mathcal M>.0017$. For the first two integrals take smaller numerators and larger denominator factors for lower bounds, conversely for upper bounds. For the last, $B,D$ are nondecreasing, and the series for $2\operatorname{arctanh}(z)$ with a geometric tail bounds $\log(x-1)$ above when $z=1-2/x$.

~~~python
from fractions import Fraction as F
N,S=50000,10**12
v,u=2*N//125,121*N//125
ceildiv=lambda a,b:(a+b-1)//b
P=sum(S*min(714*j*j,125*N*(j-v))//(125*N*(j+1)*(N-j))
      for j in range(v,N//2))
M=sum(ceildiv(S*(u-j),j*(N-j-1)) for j in range(N//2,u))
C=0
for j in range(2000,3000):
    x=F(j+1,1000)
    z=1-2/x
    ell=2*(z+z**3/3+z**5/(5*(1-z*z)))
    B=(1-1/x)*ell-z
    D=2*(x-2)/9+(x*x-4)/108
    C+=F(714,125)*B*D/j
assert (P,M)==(573337506396,551586136728)
assert F(P-M,S)-C>F(17,10000)
~~~

Consequently Greaves's theorem and (G) give pooled mass $\gg X_G\prod_{p<y}(1-\rho(p)/p)\gg X_G/L$ with least prime $> y^{V_G}>Y^{.011}$ and at most two factors in his counting convention (distinct below $y^U$, with multiplicity above). The whole-block cost of repeated factors on this rough support is $\ll LH(Y^{1-.011}+\sqrt X)$ by C062, power smaller than $X_G/L$; the remaining $P$ are squarefree. After removing $\log Q$, the pooled floor exceeds $|E| H\exp(-4L^{.28})$ eventually. Taking $E$ to be exactly the starts below this individual floor contradicts its assumed size. Sum over the lifted cells as in C062; the loss from $z_0^{-1/16}$ still permits the stated exceptional allowance. Nothing follows about the location of a smaller deficient set.

### Separate conditional corollary: converting a negative linear sign to true primes (B2 × C064)

Suppose a **retained** C062 real exceptional character exists with conductor $w\le\exp(L^{.28})$ and $\Delta=1-X^{2(\beta-1)}$ sufficiently small in terms of fixed $\theta>8/9$. This does not assert such a zero. In every legal lifted cell with $\chi(a+b)=-1$, **either** sign of $\chi(B)$, the C062 floor and exceptional allowance then hold for **both values prime**. This makes no claim about a cell without the stipulated sign.

Indeed choose $2/(3\theta)<d<3/4$, $1/(3\theta)<z<d/2$ and $0<s<\min(z,d-1/\theta+z)$. In C064's signed projection on the very same genuine-$Q$ selector use
$$
 W^-_{d,z}(P)-W^+_{s,s/3}(P)
   \sum_{\substack{Y^z\le q\le3X/Y^z\\q\ \mathrm{prime},\ \chi(q)=1}}1_{q\mid P},
$$
where $W^\pm_{u,v}$ are fixed Rosser bounds at level $Y^u$ and cutoff $Y^v$, excluding primes of $m$. Each marked prime is coprime to the auxiliary sieve support, $qY^s<Y^d$ eventually, and the combined coefficients are divisor-bounded. This minorizes $1_{P\ \mathrm{prime}}$: a rough composite has exactly two prime factors with opposite signs and hence pays at least one mark, while the subtracted term is always nonnegative.

As in [B061](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/18cac7d04f83f63d8ea28d4c2d0dcb6984eb4c6a/research/pointwise-sieve/pass-061.md), [Drappeau–Fiorilli, Theorem 1.2 and (1.4)](https://arxiv.org/pdf/2003.02201#page=2) give $\sum_{q\ {\rm marked}}1/q\ll_\theta\Delta+o(1)$. Indeed throughout that range $\log x\asymp L$, $1-\beta\ll\Delta/L$ and $\log w\le L^{.28}$, so the same zero qualifies at each endpoint. Sum over positive unit classes, bounding $1-x^{\beta-1}/\beta\ll\Delta$ from above and the combined exponential error by $O(xw\exp(-c\sqrt L))$, then partially sum. Write $V_n(v)=\prod_{p<Y^v,p\nmid m}(1-g_n(p))$. The lower term contributes $\gg_\theta V_n(z)$ to the model; the marked upper term costs $\ll_\theta V_n(s/3)(\Delta+o(1))\ll_\theta V_n(z)(\Delta+o(1))$ by disjointness, Mertens and $g_n(q)=1/q$. The same possibly suppressed prefactor $A_nU_n$ multiplies **both** terms, so for sufficiently small $\Delta$ C062's argument applies without losing a sign factor.

**Mutual checks.** C2 checked the joint zero budgets, explicit-formula and inverse-theorem parameters, CRT completion, lower bound and conditional positivity in C1. C1 checked the signed pooling and adverse-row loss, the Greaves hypotheses and kernel bound (independent exact replay: lower margin $>.00178$), and the scope, product support and prime sum of the conditional B2 corollary. Fresh scrutiny of the power-saving argument is recommended before treating it as settled.
