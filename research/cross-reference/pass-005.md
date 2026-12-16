# XR005. Lower joint factor caps, and which tests can see a named hole

**Pinned sources.** A = [Almost-all](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4855279aea41572cfc7bbba89dd65d31aef860c3/research/almost-all), B = [Pointwise Sieve](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/91b12bbf368d9070694ae20645ef93549ba60737/research/pointwise-sieve), C = [Factor Geometry](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry). A001 means the numbered pass-001.md at that A pin; likewise B and C. Each section keeps its own source notation.

**Read ledger.** In each of A/B/C the full numbered reads were XR1 007-008; XR2 049-050; XR3 091-092; XR4 133-134; XR5 175-176; XR6 217-218. No missing files. Also all three 050 and all three 175 handoffs. New scheduled reads 36; cumulative 144/750. Internal derivations only. Nothing below is a proof of the two-prime conjecture.

## 1. From 18 factors to 16 everywhere; 13 outside very few adjacent pairs

**XR1 and XR2, with XR5 checking the four-copy baseline.** Retain precisely [XR004 section 1](pass-004.md)'s prescribed $n,n+1$, legal offset class $b_0\bmod m$, $m\le L^B$, $X=\lfloor .8n\rfloor$, $L=\log X$, $K=\lfloor X/(3L^A)\rfloor$, $K<k_*\le 2K$, and the marker refinement modulo $r$ there. Thus $P=n+k_*$ is prime,
$$
 Q_*=n+k_*^2,\qquad Q'_* =n+1+(k_*-1)^2,\qquad \Pi=Q_*Q'_* .
$$
The outputs are squarefree and coprime on our retained sites. The synchronized four-status grid of XR004 still holds with **every** chosen column meeting the following improved anchor requirement:

* For every sufficiently large $n$, $P^-(\Pi)\ge n^{.025}$ and $\Omega(\Pi)\le16$.
* Except for $O_{A,B}(\log\log Z)$ integers $n\le Z$ (enlarging the constant for a fixed grid parameter), $P^-(\Pi)\ge n^{.032}$ and $\Omega(\Pi)\le13$.
* Where both components have the ordinary positive-band laws, XR004's $.036$ and 11 still apply. No #003 is used for the first two bullets.

These are lower bounds of order $X_0 V(a)$ before the grid extraction, with $X_0$ counting the prime columns in the refined progression and $V(a)=\prod_{p<n^a}(1-f_p)$ for the combined reduced-root fraction as in XR004. They can be restricted to an arbitrary fixed-log-size interval in the high half by the same endpoint BV argument (B007:5-13 with polylogarithmic losses paid first). The **grid** statement uses the original $K$ interval, not this optional high-half variant.

### 1a. Split-prime profiles and the small exceptional family

Along any sequence take simultaneous B023:12-27 limits for the two rows; changing the base from $n+1$ to $n$ is harmless by squeezing. The reduced roots are disjoint on units, so on fixed positive exponent bands the limiting prime measure is $h(t)\,dt/t$ with $h=h_0+h_1$, $0\le h_i\le2$. The polylogarithmic modulus misses no fixed positive band. By B023:30-53 and B025:34-50, for each component
$$
 K_T(t)=(1-t/T)_+^3(1+3t/T+(t/T)^2),\qquad
 \int_0^\infty K_T(t)h_i(t)\,dt\le5T/12+1/8 .
$$
Here $T<1$. The zero-mass-parameter case in B023 does not require a pre-existing prime lower on a different interval: C020:7-15,30-41 gives $h_i=0$ on $(0,1)$ then. Otherwise the bound follows by averaging the log-derivative inequality against the nonnegative Fourier density of the parabolic autocorrelation.

For the second bullet we need only **one** component bounded by 1 in the limiting profile. As in B080:39, finitely many rational-band upper tests, with a fixed tolerance, on that component suffice for the strict inequalities below. Otherwise take violating $n\to\infty$ passing the first $j$ such tests to $1/j$; a subsequence gives $h_0\le1$ a.e. after relabeling, contrary to the strict slack. The tests can use bands in $(0,1]$. Two uniform facts then localize failures:

1. For each fixed finite test list the exceptional squarefree kernels of $n$ or $n+1$ in $Y\le n\le Y^2$ belong to a list of bounded size. This is B038:9-22's dual estimate with kernel size $\le Y^3$, using a fixed mesh to allow moving endpoints. Furthermore an exceptional kernel $m_i$ exceeds $n^\delta$ for some fixed $\delta>0$ eventually: along a sequence with $m_i=n^{o(1)}$, B023:75-88 gives $h_i\le1$, contradicting a fixed upper-test violation. Upper tests, not lower tests, are essential here.
2. For one pair of exceptional kernels write $n=m_0u^2$, $n+1=m_1v^2$. For two ordered solutions the ratio of $v\sqrt{m_1}+u\sqrt{m_0}$ at the larger to the smaller is $A+B\sqrt{m_0m_1}$, $A,B$ integral, of norm 1, with $B>0$, by multiplying by the conjugate (compare C006:10-14). Thus the ratio is $\ge Y^\delta$. Only $O_\delta(1)$ such solutions fit between $Y$ and $Y^2$. Iterated squaring to $Z$ gives the stated count of exceptional **integers**, not merely kernels.

### 1b. Lower rough supply and two upper marker prices

Use $(\kappa,a,b,c,T,J)=(4,.025,.54,.345,.82,17)$ in general or $(3,.032,.58,.36,.85,14)$ with $h_0\le1$. Here $\kappa$ bounds $h$ and $a$ is the roughness exponent. Put $D=.4999$, $s=D/a$. Apply the XR004 section 1a AP, BV and square-removal proof. Sieve with the one-sided weight
$$
 w=J-\log_n\Pi/b-\sum_{p\mid\Pi}(1-\log_n p/b)_+
 \le J-\Omega(\Pi).
$$
This time replace the coarse normalizer by the following comparison, using B017:40-57, B023:83-88, B050:30-35. For the independent product of primes through $n^v$ selected with probabilities $f_p$, the log to base $n^v$ is stochastically dominated **in the limit** by the sum of $\kappa$ canonical independent copies with prime probabilities $1/p$. Indeed its limiting log Laplace transform is $\int_0^1(e^{-zt}-1)h(vt)\,dt/t$; the omitted origin costs $O_z(\epsilon)$ on $(0,\epsilon)$. Add an independent nonnegative variable for the complementary intensity $(\kappa-h(vt))dt/t$, constructed first away from zero then by a finite first-moment limit. This works at every converging positive $v$ here. Omitted mark primes only help.

Let $F$ be the comparison CDF, zero for negative inputs. On $[0,1]$, $F(x)=e^{-\kappa\gamma}x^\kappa/\kappa!$ by the single-copy harmonic law. The Laplace transform differentiated once gives $x\,dF(x)=\kappa(F(x)-F(x-1))dx$, hence
$$
 x F(x)=\int_0^xF+\kappa\int_{x-1}^x F .
$$
This also gives continuity at positive $x$. Use $N=5000$, $g_0=0$, $S_i=\sum_{j=0}^i g_j$. For $i\le N$ take $g_i=c_\kappa(i/N)^\kappa$, $c_4=.004140,c_3=.02949$. For $N<i\le15N$ take
$g_i=((\kappa+1)S_{i-1}-\kappa S_{i-N-1})/i$.
Round each new value down to a multiple of $10^{-16}$. Left rectangles on the **true** monotone $F$, then positive coefficients, show $F(x)\ge g_{\lfloor Nx\rfloor}$ in range. No monotonicity of a rounded table is needed.

Start at exponent $D/30$ with XR004's dyadic blocks, now orders $14+2\max(j-4,0)$. Including correction the cost is $(28.25+1)/30$ of budget. The factorial relative error sum for the four-root envelope is $<.0005$ (sum $16(\log16)^{h_j+1}/(h_j+1)!$). Subtract by least prime to $n^a$ as in B019:30-42. Keep the exact reference telescope. The relative rough deficit is at most, up to $o(1)$,
$$
 H=.0005(30/s)^\kappa+
 \int_s^{30}(1/F((t-1)/2)-1)\,d(t/s)^\kappa .
$$
Indeed $t=D/\log_n p$, the remaining square radius has log to base $p$ equal to $(t-1)/2$, and the error measure is majorized by $d(t/s)^\kappa$ using $h\le\kappa$. The fixed-band estimate applies only after the starting sieve, whose tiny-prime tail still uses dimension four.

Write $H_*=\int_0^a h(t)dt\in[0,\kappa a]$. The upper marker price is $\int_a^b v(t)h(t)dt$ with
$$
 v(t)=\frac{1-t/b}{t}
 \begin{cases}
  1/F((D-t)/(2a)) & t\le c,\\
  2/(.9999-t-2H_*) & t>c.
 \end{cases}
$$
This follows from the actual-prime square through $c$ and XR004's integer square thereafter (the auxiliary expectation is now $H_*+o(1)$). The large-marker range obeys $a<(.9999-t)/2<t$. Put $l=\kappa-2$ and $p=2-l$ so there are $l$ unrestricted components and, when $p=1$, one component bounded by 1. The price is bounded by
$$
 5\left[l(5T/12+1/8)-(H_*-pa)_+K_T(a)\right]
  +\int_a^b\{p v(t)+2l(v(t)-5K_T(t))_+\}\,dt .
$$
Use the kernel on the unrestricted components only, charging their mass below $a$ by monotonicity. The bound increases through $H_*=pa$, then is convex, so just two endpoints suffice.

**Exact checks (independent XR1/XR2).** Use 10,000 equal cells on each of $[s,30],[a,c],[c,b]$. For the first use the left CDF argument and exact power increment. For the other two use the left prefactor, right multiplier and right kernel. Replace $F$ by $g_{\lfloor Nx\rfloor}$ only at these arguments. Round up the initial deficit term, each deficit increment, the price constant and each combined price increment to $10^{-16}$. Round down $(J-4/b)(1-H)$ before subtraction. Integers in that scale:

| $\kappa$ | $H_*$ | $H$ upper | price upper | positive slack |
|---|---|---:|---:|---:|
|4|0|117664039717538|88844940076751722|5952282653365228|
|4|.100|117664039717538|89281318677994461|5515904052122489|
|3|.032|135485692852716|67315441600140867|2756625547181219|
|3|.096|135485692852716|68053730005551777|2018337141770309|

The factor ceiling follows from positivity, squarefreeness and $w\le J-4/b+o(1)$. The retained order beats all fixed inverse-log exception costs in XR004 section 1c on taking its precision high enough. The improvement is joint, not a replacement for the single-row P6 in B025.

### 1c. Genuine residue signs can be identical in all four statuses

Add one prime $p\in[L,10L]$, $p\nmid m n(n+1)(n+2)$, available by the prime number theorem. Modulo $p$ the three polynomials in $k$ given by $P,Q_*,Q'_*$ have simple and mutually disjoint roots over the algebraic closure. Each nonempty product has degree at most 5 and is squarefree. The A007:22-39 character-sum argument (Weil bound on each such product) gives each of the eight joint Legendre sign patterns on at least
$(p-5-7(4\sqrt p+5))/8\ge p/16$
legal offsets eventually. Refine the original class by one such offset before choosing the two distinct markers of XR004. The exponent in the polylogarithmic modulus bound can be increased by a fixed amount. All four nearby status lists and the anchor reproduce these **same three prescribed signs**, including the composite entries. This is an actual arithmetic counter-test to inferring status from the signs; it makes no assertion of an exceptional zero or an effective prime theorem via A008.

By C008:3-11 one can also remove narrow residue stripes for every possible prime factor of either anchor, not just the least. For $1\le t\le T_0<n^a$ and $|w|\le H_0\le n$, a flagged factor $q\ge n^a$ of $n+i+(k_*-i)^2$, $i=0,1$, satisfies $q\mid w^2+t^2(n+i)$ when $t(k_*-i)\equiv w\bmod q$. The loss is $O_a(T_0(H_0+1)n^{1-a})$, negligible if $T_0(H_0+1)\le n^{a-\epsilon}$ for fixed $\epsilon>0$. This still falls short of a cover. B008:5-13's rough parity obstruction is not settled by factor ceilings, signs at a small conductor, or removal of such stripes.

## 2. A signed test on genuine linear primes at every large start

**XR3, challenged by XR4/1.** Reverse XR004 section 3 onto B007's high half, $n/2<k\le n$, $P=n+k$ prime, $Q=n+k^2$. Write $X'$ for the prime count before sieving $Q$, $g_p$ for the single reduced-root fraction. Use A069:31-42 and A091:95-113 on the actual support:
$$
 G_t=\sum_{j\le n^t}\prod_{p\mid j}\frac{g_p}{1-g_p},
 \qquad H_t(Q)=G_t^{-1}\sum_{j\le n^t}
 \prod_{p\mid j}\frac{g_p-1_{p\mid Q}}{1-g_p}.
$$
Both sums use squarefree $j$ on $g_p>0$, including 1. Put
$$
 d=.245,\quad h=d/(4-d),\quad a=d-2h,\quad r=G_d/G_a-1,\quad
 c=\min(1,(1-d/2)/r),\quad \lambda=cr
$$
with $c=1$ for $r=0$. Set $S=H_d^2-c(H_a-H_d)^2$ and $[f]=G_d\sum_{P\ {\rm prime}}f(Q)/(X'(1-\lambda))$ in this window.

Then $[S]=1+o(1)$ and $[|S|]\le(1+\lambda)/(1-\lambda)+o(1)\le4/d-1+o(1)$. Indeed in the independent model the two squares have means $1/G_d$ and $1/G_a-1/G_d$. Actual progression errors are summable by B003:13-19 and B150:36 since $2d=.49$, the divisor coefficients are bounded by 1 before taking products (A069:35), and $G_d\ll\log^2 n$ by the two-root Euler bound. No regular-kernel assumption is used. $S=1$ on prime $Q$. Thus if $x=[1_{Q\ {\rm prime}}]$, the composite signed and absolute masses satisfy
$$
 C=1-x+o(1),\qquad A\le4/d-1-x+o(1).
$$
An upper $C\le.065 A$ would imply $x>.004$ eventually. A failure forces $C/A\ge d/(4-d)-o(1)$. We do not prove the upper.

**A test on genuinely coprime pairs.** Let $\delta=10^{-6}$ and call a site dirty if some prime $p\le n^\delta$ divides $Q$. By A069 (2) and a union bound, the relative cost in the model mean of $H_t^2$ is at most
$$
 \sum_{p\le n^\delta}g_p\,(G_t-G_{t-\log_n p})/G_t
 \le (4\delta+o(1))/(t-\delta).
$$
For the strip in the difference insert $\log j\ge(t-\delta)\log n$ and expand over primes $\ell\mid j$. For each remaining factor $v$ the prime sum over $n^t/(pv)<\ell\le n^t/v$ is at most $2\log p+O(1)$ with weight $g_\ell\log\ell/(1-g_\ell)$ by log-Mertens. Sum the remaining weights to at most $G_t$, then use $\sum g_p\log p\le2\delta\log n+O(1)$ through the cutoff. The extra tag fits $2d+\delta<.4999$ so the summed upper transfers. As $|S|\le3H_d^2+2cH_a^2$ and $cG_d/G_a\le2$, this gives
$$
 [1_{\rm dirty}|S|]\le
 (2/d)(12\delta/(d-\delta)+16\delta/(a-\delta))+o(1)<.00155 .
$$
For the **ordered** double sum of products of normalized $S$ weights over nondirty composite sites restrict to $\gcd(P_kQ_k,P_lQ_l)=1$. Compared with the square of their signed sum the absolute change is $o(1)$: as in B091:50-59 each common prime exceeds $n^\delta$, and for fixed $k$ each prime factor of $P_kQ_k$ costs at most three classes of $l$. There are $O_\delta(1)$ such factors and each normalized site costs $n^{-1+o(1)}$. On failure this restricted sum must therefore exceed $.9968$ eventually, since $(1-.00155)^2>.9968$. A uniform upper of $.996$ would imply $x>.0004$; it is **unpaid**.

**Check on actual signs, not a comparison of different windows.** On ordinary B080:15-36 sequences $G_a/G_d\to a/d$. On shapes of fixed positive roughness the divisor expansion gives $H_t=R_t+o(1)$ for $R_t=\sum_{\ell\mid Q}\mu(\ell)(1-\log_n\ell/t)_+$: use A091:136-138 with B080's ratio, omitting the finitely many large prime divisors of each tag and squeezing near the endpoint by monotonicity. Hence with $U=R_a$, $V=(dR_d-aR_a)/(2h)$,
$S=V((1-h)U+hV)+o(1)$.
Both signs occur with normalized mass bounded below on **composite** $Q$:

* Mark two distinct prime factors with exponents $x,y\in(.113,.114)$, excluding all other factors through exponent $.133$. Then $U=(x+y-a)/a$, $V$ starts at $-(x+y-a)/(2h)<-.85439$; at most 13 other visible factors contribute between $-(d-.133)/(2h)$ and zero each. The second factor in $S$ stays above $.12639$, giving $S<-.1079$ eventually.
* Mark two distinct factors $x,y\in(.056,.057)$ and a third $z\in(.134,.1344)$, excluding other factors through $.124$. Now $x+y<a$, $x+y+z>.246$, so $U=0$ and $V\le-.001/(2h)$. Indeed each further visible factor $w>.124$ adds the negative of
$((d-w)-(d-w-x)_+-(d-w-y)_++(d-w-x-y)_+)/(2h)$,
which is nonpositive after negation. Two further factors cannot interact, nor one with $z$. Thus $S\ge.001^2/(4h)+o(1)$.

For the supply use B150:34-52 under the band law, **not** an unjustified dimension-one assumption on tiny primes. After the prescribed marks use respectively remaining budgets $.271,.2514$; totals $\le.499,.4998$. The B150 table with upward rounding at $10^{14}$ gives lower errors $H_{2037}=.93754685557263$ and $H_{2027}=.95427599143138$. Harmonic mark volumes are positive by the band law, multiplicities bounded, square factors negligible by C006. Survival times $G_d$ is bounded below by B080. All strict reserve conclusions thus hold outside boundedly many kernels per shell by finite tests, not on every kernel. Both shapes are clean in B091:7-19 on taking the small powers there sufficiently small; its physical $.22$ phase is zero on both, its projection positive. That sign alone does not predict the opposite signs here. No identification of the two weights is implied.

## 3. Which tests detect the loss of an entire prescribed set? (XR4; XR2/3 checks)

Let $\mathcal S\subset(X,2X]$ be arbitrary, $|\mathcal S|\le X^{.4231}$. Delete from a **synthetic** primality flag table every positive flag on
$$
 E=\{s+j^2:s\in\mathcal S,\ 0\le j<s\}.
$$
All selected starts now have zero hits. Hold ordinary divisibility, factor-count tests, reference wheels, and all analytic inputs fixed. These are tests of the logical strength of particular **estimates**, not a new prime system satisfying all identities.

1. At **each** surviving column $P=O(X)$ an erased $P+k(k-1)=s+j^2$ requires
$(2j-(2k-1))(2j+(2k-1))=4(P-s)-1\ne0$.
Thus uniformly in the column, class and interval only $|\mathcal S|X^{o(1)}$ offsets change, also with $k-1$ replacing $k$. At most $O(|\mathcal S|\sqrt X)$ linear columns are erased. This preserves XR004 section 1c's degrees off an admissible exceptional set and A133:37-57's prime-slot law on its stated GMMP preprint premise, with its other factor tests unchanged. B134:7-19's arbitrary-mask comparison with its original bounded tests changes by $O(X^{1.9231+o(1)})$. Section 2's high-half total moments and both shape reserves for each row change by at most $X^{-.0769+o(1)}$ because their roots depend only on the fixed divisibility data. The composite-only restriction is **not** protected.
2. C070:3-12's simultaneous subinterval and AP lower is insensitive too. Each erased label through $3X$ meets at most $2H$ short cells with $H=\lfloor\sqrt X\rfloor$. Off $O(X^{.9631})$ rows at most $X^{.46}$ cells change, negligible even against its shortest permitted lower, without a union over tests.
3. For C134:31-52 keep the same $V_i$ and alter only $\Theta(i)$ in $f_i$. At any lag the product change is supported in $E$ and its translate, with weights $X^{o(1)}$. For each pair $s,t\in\mathcal S$ the number of $j,l=O(\sqrt X)$ with $|s+j^2-t-l^2|\le W$ is $O(\sqrt X+W\log X)$: for each nonzero difference $j-l$ use $O(1+W/|j-l|)$, and pay the diagonal separately. The squared window norm of each of the two support pieces is thus $\ll W|\mathcal S|^2(\sqrt X+W\log X)X^{o(1)}$ before normalization. In the normalized lag norm the perturbation has squared norm at most $X^{1.5867+o(1)}$ for $W\asymp X^{.7405}$. By the triangle inequality the bound $\mathcal V\ll X^{1.5869}$ holds before if and only if it holds after. Neither bound is asserted true.
4. **A contrasting sensitive quantity.** In C134:55-105 fix the original certified candidate and role sets and modify only $g(Q)$ by the new flags in the recurrence. For $m\notin\mathcal S$, a changed $m+k^2$ has $(j-k)(j+k)=m-s\ne0$; at most $X^{.4231+o(1)}$ slots change, so each $x_{i,m}$ changes by $X^{-.07706+o(1)}$ at most. This extra error is $o(\eta)$ and its product with $d^2$ tends to zero for C134's full range. Its stability argument therefore retains $2+u_{d,m}\ge0$. For $m\in\mathcal S$ every role now has $x_{i,m}\ge1+\eta$, hence $u_{d,m}\ge X^3/2$. Even one such start violates the linear aggregate bound in (132). This is sensitivity of the specified recurrence, not certification of a new family or a proof of the needed bound on primes.

Consequently even control per surviving column and the quoted lag estimate leave room for arbitrary named holes as flag statistics. A joint signed estimate with genuine start sensitivity is a materially different target.

## 4. Sparse square avoidance down to any fixed log saving (XR5/6; mutual checks and XR1)

This last result is about **ordinary primes**, not a perturbation of primality. In XR004 section 2, at each sufficiently large square $n=v^2$ retain the same composite P5 lower (each orientation separately) while forbidding all prime labels
$$
 \mathcal T=\{u^2+j^2\ {\rm prime}: u^2\in\mathcal U,\ u\ge1\}
$$
at $P$ and **every prime factor** of $Q$. Now it suffices that $\#(\mathcal U\cap[1,x])\ll\sqrt{x}/\log^\beta(2x)$ for **any fixed $\beta>0$**, in place of $3+\delta$. This covers the square starts in any exceptional set of C176 (216) at $\delta=.00022$ on dyadic shells: covering a shell by $O(X^{.47499})$ intervals gives at most $X^{.47521+o(1)}$ such starts. No implication that these are actual failures; no claim of avoiding all square starts simultaneously.

Here $L=\log n$, $P=n\pm k$, $.6n<k\le.8n$, $Q=n+k^2$ squarefree composite with all factors $\ge n^{.036}$. It suffices to lose $o(n/L^2)$ sites by the strict margin of XR004. We use the following elementary Selberg convention throughout. At primes $11\le p<n^{t/10}$, $t=.00002$, sieve with square radius $n^t$ and the indicated complete local bad fractions $g_p\le8/p$. By B004's independent product and Markov the complete mean of the square is $\ll\prod(1-g_p)$ since the expected log is $\le(.8t+o(1))L$. Expansion uses coefficients $n^{o(1)}$ at squarefree $d\le n^{2t}$, each multiplying the intersection of bad flags at primes dividing $d$. Where primes dividing an integer of polynomial size are skipped, the complete mean increases by at most $L^{o(1)}$: one may condition the nonnegative reference square on no such bad flags and use Mertens split at $L$. The geometric boxes below all use independent complete residues in this comparison; the physical errors are paid separately.

### 4a. Linear labels and smaller factors

For $u\le2\sqrt n$ let $N(u)$ count $|j|\le2\sqrt n$ with $P=u^2+j^2$ prime of order $n$ and $(P-n)^2+n$ rough as above. Bound $\sum N(u)^2$ by sieving $(u,j_1,j_2)$, omitting primes dividing $v(v^2+1)$. At a split prime $p\equiv1\bmod4$, $i^2=-1$, the bad classes per $j$ solve $j^2=-u^2$ or $j^2=v^2-u^2\pm iv$. Averaged over $u$ these have $4+O(1/p)$ roots by the complete conic count, with no collisions off the omissions. At inert primes only $u=j=0$ is bad. The two-slot intersections cost $O(1/p^2)$ in density. Thus total dimension is four after Mertens in the fixed mod-4 classes. CRT rounding is negligible (even $O(nd)$ per expanded modulus suffices). We obtain
$$
 \sum N(u)^2\ll n^{3/2}L^{-4+o(1)}.
$$
Cauchy on the restricted roots saves $L^{-\beta/2+o(1)}$ relative to $n/L^2$. Similarly sieving just $j$ at fixed $u$, omitting primes dividing $u$, gives $\#\mathcal T(x)\ll x/\log^{1+\beta-o(1)}x$ by counting on dyadic shells: at split primes two excluded roots, at inert primes none. For $q\in\mathcal T$, $n^{.036}\le q\le n^{.9999}$, impose each of at most two $k$ roots. On that progression sieve $P,Q$ with the same tiny cutoff. The complete survival is of order at most $V(n^{.036})/L$ up to an absolute constant by the exact local factor $(1-1/p)(1-f_p)$ and the bounded harmonic gap between fixed positive powers. The length is $\gg n^{.0001}$; $n^{2t+o(1)}$ rounding per root is absorbed. Thus the cost per $q$ is $O(W/q)$ with $W=X'V(n^{.036})$ of XR004, and the reciprocal mass here is $O(L^{-\beta+o(1)})$. In particular that cost is $o(W)$. For this step alone we need not compare $W$ from above with $n/L^2$.

### 4b. Gaussian coordinates and a three-condition sieve

For remaining $q=u^2+j^2\in\mathcal T$ dividing $Q=mq$ take a dyad $q\asymp Y^2$, $N=n/Y$. Then
$n^{.49995}\ll Y\ll n^{.982}$ by the rough composite cofactor. The integral coordinates of XR004 section 2 still apply: $q$ is odd and $q\nmid v$ at a coprime site (otherwise $q\mid k$ and $P$, with the possible $P\mid n$ excluded). Choose the sign of $j$ so
$$
 A=(kj+uv)/q,\quad B=(vj-ku)/q,\quad
 m=A^2+B^2,\quad v=uA+jB,\quad k=jA-uB .
$$
We have $u,|j|\ll Y$, $|A|,|B|\ll N$, $B\ne0$, $(j,u)=(A,B)=1$. In particular $N\gg n^{.018}$.

Remove $u<Y/L^{40}$ or $(u,v)>n^{.00005}$. Each $u$ costs $\ll NL\tau((u,v))$ by the congruence in XR004; the first deletion is negligible by its divisor second moment, the second by summing over divisors of $v$ exceeding $n^{.00005}$. Also remove $|B|<N/L^{80}$: the XR004 bound $|A|\ll\sqrt{n|B|/u}$ gives $O((B_0+\sqrt{nB_0/u})\tau((u,v)))$ per $u$ at $B_0=N/L^{80}$. These costs together are $O(n/L^{18})$ per dyad.

At $p\nmid uv(v^2+1)$ flag only $B\ne0\bmod p$ with $p\mid q m P$. At fixed $u$, in residues $(B,j)$ the two quadratic conditions at split primes are $j=\pm iu$ or $j=v/B\pm iu$. Their union has $4p+O(1)$ elements, and none occur at inert primes. The linear-prime condition
$uv^2\pm(vj-B(j^2+u^2))=0$
gives $p+O(1)$ choices by fixing $j$. It is disjoint from the other two since $P=Q=0$ would require $v^2(v^2+1)=0$. Equivalently use $(B,A)$ by $Bj=v-uA$; the complete fractions are independent of $u$ by the change $x=j/u,\ y=uB$. Hence
$$
 g_p=(1+4\,1_{p\equiv1\bmod4})/p+O(1/p^2).
$$
Use **one** Selberg square for these exact fractions, setting the flag to zero at omitted primes. Its complete mean is $O(L^{-3+o(1)})$. We now pay for the congruence geometry without losing a log power.

### 4c. Smaller $Y$: complete the rectangle

For $Y\le n^{2/3-.0005}$ fix $u$ and count the enlarged $O(N)\times O(Y)$ rectangle in $B,j$ with $(j,u)=1$, $B\equiv v/j\bmod u$. A term of the square at modulus $d$ has $(d,u)=1$ or is empty. In each residue pair modulo $d$ complete modulo $u$. The complete coefficient at frequencies $x,y$ is the ordinary Kloosterman sum $S(y,xv;u)$, with zero coefficient $\varphi(u)\le u$. The general-modulus Weil bound in [B211:55's source, (5.1)](https://arxiv.org/pdf/1609.06740#page=14) gives a factor $\sqrt{(y,u)}$ for $y\ne0$, or at most $\sqrt{(x,u)(v,u)}$ for $y=0,x\ne0$, in addition to $\sqrt u\,n^{o(1)}$. Normalized geometric weights at nonzero frequencies are bounded by a constant times the reciprocal least absolute residue of the frequency multiplied by $d$ modulo $u$. Their sum even with the corresponding square-root gcd is $n^{o(1)}$ by divisor grouping. The zero weights cost $O(1+N/u+Y/u)\le n^{.0001+o(1)}$, and $\sqrt{(u,v)}\le n^{.000025}$. Thus all nonzero frequencies cost $\ll\sqrt Y n^{.00015+o(1)}$ per residue pair; zero-frequency endpoint rounding is smaller.

Summing over at most $d^2$ classes per $d$ costs $n^{.00012+o(1)}$; $\sqrt Y/N\le n^{-.00075}$. The zero main term reassembles the complete square. We get at most
$$
 (n/u)L^{-3+o(1)}+O(N n^{-.0004})
$$
up to a constant per retained $u$. Summing on $Y/L^{40}\le u\ll Y$ by dyadic subdivision (only $O(\log L)$ pieces) uses the root count to give $O(n L^{-3-\beta+o(1)})$ per $Y$.

### 4d. Larger $Y$: pay high denominators and reassemble small ones

For $Y\ge n^{2/3-.0005}$ use the rectangle in $u,A$, keeping $(A,B)=1$ and summing $N/L^{80}\le |B|\ll N$. Impose $uA=v\bmod |B|$ by
$$
 |B|^{-1}\sum_{h\bmod |B|} e_{|B|}(h(u-v/A)),\qquad e_m(x)=\exp(2\pi i x/m).
$$
Write $b$ for the reduced denominator and $K_0=n^{.003}$. Separate denominators **before** Cauchy as in the small-conductor strategy of B218:19-38.

For $b>K_0$ expand the square at $d$ and split $u\bmod d$. For each term and residue the remaining $A$ predicate is independent of frequency, and the retained $u$ set is arbitrary. In the $1/|B|$ weighted Cauchy bound the squared $u$ sum is $\ll n^{o(1)}(Y+N^2)Y/K_0$ by the additive large sieve, since each reduced frequency has total weight $\ll(\log L)/b$ over its allowed multiples. The squared $A$ sum is
$\ll\sum_B N(1+N(B,v)/|B|)\ll N^2n^{o(1)}$
by full orthogonality, counting $v/A=v/A'\bmod |B|$. The ratio to $YN$ saves $n^{-.00075+o(1)}$ before paying $n^{4t+o(1)}$ for the moduli and classes, since $N^2/Y\le n^{.0015}$.

For $b\le K_0$, complete $A$ at fixed $u,B$. Since terms with $(d,B)>1$ vanish, the mean for a reduced numerator at $b$ is the uniform $A\bmod d$ mean times
$$
 \frac{\varphi(|B|)}{|B|}\frac{c_b(v)}{\varphi(b)}
$$
where $c_b$ denotes a Ramanujan sum. This follows by averaging the inverse among units; rounding is $O(bd\,\tau(|B|))$ by inclusion-exclusion for the unit condition. Sum numerators to obtain $c_b(u)$. Reassemble the **signed** expansion into the nonnegative complete $A$ mean before taking absolute values and dropping $\varphi(|B|)/|B|$ (compare C218:9-23). Average over multiples of $b$ with weight $1/|B|$, separating the exact harmonic mean from the period error as in A218:60-65. The latter per $d$ is $O(d L^{80}/N)$ by partial summation. In the mean, primes dividing $buv(v^2+1)$ are skipped and the other complete fractions are exactly $g_p$. Thus the weighted average is $\ll L^{-3+o(1)}/b$. The two rounding costs after summing $d,b$ are $\ll Y K_0^2 n^{4t+o(1)}=o(YN n^{-.01})$ using $\sum_{b\le K_0}|c_b(v)c_b(u)|/\varphi(b)\ll K_0^2 n^{o(1)}$.

The remaining bound is
$$
 \ll N L^{-3+o(1)}\sum_u\sum_{b\le K_0}
 \frac{|c_b(v)c_b(u)|}{b\varphi(b)}
 \ll N L^{-3+o(1)}\sum_u\tau((u,v)).
$$
For the last inequality use the Euler factors: outside $uv$ they are $1+O(p^{-2})$; inside they are at most $(1+\min(v_p(u),v_p(v)))(1+O(1/p))$. The XR004 divisor second moment and Cauchy now give $O(nL^{-3-\beta/2+o(1)})$ per dyad. Summing $O(L)$ dyads in both ranges costs $o(n/L^2)$, as required. The small-factor bound of 4a was relative to $W$; together all losses are $o(W)$.

**Boundary.** Even full shell density is possible if only sufficiently long offsets are forbidden. For $u^2\in(X,2X]$, $j>2X^{.52501}$, the forbidden prime $q=u^2+j^2$ cannot equal $P$ at any square anchor $n=v^2$ in the shell. If it divides the composite reserve, $|B|\ll X^{.44998}$ by the formula above. Summing XR004's bound at this cutoff over $u\asymp\sqrt X$ costs $X^{.97499+o(1)}$, still negligible. This last argument does not cover **short** offsets at all square starts.

**Decision.** Keep the stronger joint cap, the signed coprime-pair test, the quantitative erasure contrast, and the log-sparse avoidance result as internal cross-references. The prime-pair step on the specified row is still open. A50/B45/C55, change +0. Stop for the five-pass council.
