# C130 council handoff: a canonical parity test and joint local laws

**R24. C126–130 all 55/100 (+0).** The near-square test has simpler signed coefficients but no sign estimate. The separate long-window result reaches nearly every start in every interval a constant times one logarithm longer than the offset scale, and identifies the joint law of auxiliary factor counts on its actual hits. No conclusion is claimed for individual exceptional starts. These deductions have internal checks only.

**Verified pass pins:** [C126](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/538f70aa4024cb3603308e155af25a72d52da13a) | [C127](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/882a4b6871171ada35434338fd92c6b5638ba69d) | [C128](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/a4eb4f4a72f49820ae7a407c3b50fedf8712fb6c) | [C129](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/dc94c18944f916edb71d8771334c94fe39dc6436) | [C130](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/0169ea35e44711e72c132bfa5823fbcd753224e0).

## C1. The first neighborhoods after squares: a canonical parity test

Keep [C120](pass-120.md)'s $X<s^2\le2X$, $H=\lfloor\sqrt X\rfloor$, $W=\lfloor X^{.24}\rfloor$, $h=\lfloor W/4\rfloor$, $1.45H<k\le1.52H$, its original real Gram matrix $C=R^*R=X^{-1.44}M_{\phi_0}T_0^3 M_{\phi_0}$ and prime transform $B$. We still seek $\|RB\|^2\ll X^{.9935}$. This is **sufficient**, not known necessary, for $\gg W$ starts $s^2<n\le s^2+W$, each with $\gg H/L^2$ same-offset prime pairs, outside $O_A(HL^{-A})$ roots for every fixed $A>0$, $L=\log X$. It does not test the exact square.

* [C126](pass-126.md) and [C127](pass-127.md) give equivalent auxiliary signed matching tests on $\le X^{.066}$ and $\le X^{.040}$ records. These change the matrix cutoff and use absolute weights **only** for sampling. The second bound uses a final-offset congruence and frequency periodicity on large squarefree dilates. It does not control the term of modulus one.
* [C128](pass-128.md) instead uses the original matrix and $\le X^{.0132}$ separated three-edge path records. The endpoints aggregate deterministic transforms, not individual triples. None of these sample counts is a bound on total computational work.
* [C129](pass-129.md) allows zeroing non-squarefree or insufficiently rough products **after** the original [C125](pass-125.md) draw, keeping its old multiplicity and counting the zeroes. Its cutoff is $L^{2.2}$. Do not combine that law with the next one.

### Open target: [C130 (123)](pass-130.md)

Use the **new** eligible list before drawing. Put $D=X^{.21}$, $w(j)=v(j/X)\log j$ with [C095](pass-095.md)'s cutoff, and $c_m=w(m)w_+(m)1_{P^-(m)>L^2}$ on composites as in [C123](pass-123.md), with [C114](pass-114.md)'s entire stopping rule at $X^{.19}$. Keep $X<m,ab<5X,\ |m-ab|\le X^{.7405},\ c_m w(ab)\ne0$, with
$$
 \mu^2(mab)=1,\quad P^-(mab)>L^{18},\quad p=P^-(ab),\quad
 p\mid a,\quad a/p\le D<a,\quad b>1.
$$
Draw one uniform prime $d\in(X^{.7934},2X^{.7934}]$, then independent uniform residues $i,j$ and a uniform nonzero slope $t\bmod d$. Keep $m\equiv i,\ a+tb\equiv j\bmod d$. In each nonempty row choose one of its $r_m$ ordered pairs uniformly, pairwise independently across rows conditional on the draw. Seek some fixed $K>0$ such that on every sufficiently large shell
$$
 \Pr\left\{\sum_{\rm chosen}r_m c_m\mu(a)w(ab)C_{m,ab}\ge-K X^{-.5933}
                   \ \text{and at most }X^{.154}\text{ records}\right\}\ge\tfrac12.
$$
There is no coordinate reuse. Only the parity of the number of factors of $a$ supplies the product coefficient's sign; the **kernel is also signed**. The list is obtained by pairing divisors $e,pe$ across the cutoff in a partial Möbius sum. The joint small-prime and square sieve uses Rankin exponent $.054$, product limit $X^{.1245}$ and maximum smooth modulus $X^{.3477}$ including short common divisors. The full signed sum differs from $-\|RB\|^2$ by at most $\epsilon\|RB\|^2+O_\epsilon(X^{.9934+o(1)})$. The variance bound of $X^{1.9868+o(1)}$ after multiplying by $d^2$ restores the original equivalence; the sign itself remains open.

### Council cross-check with B128: why near agreement need not preserve a sign

This calculation concerns the **limiting rough simplex alone** of [B127](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/faf0d887e1dd90041d3c95c49dc14541524944d8/research/pointwise-sieve/pass-127.md) and [B128](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02258ade39ffdd966237628c49d03dd1189c603b/research/pointwise-sieve/pass-128.md). It does not replace the empirical B price, transfer the short C kernel, or assert the existence of an exceptional zero. Let $u=2310044,\ \theta=.21$. Take $\nu(dt)=1_{t\ge1}dt/t$ and let $H_j(G)$ be $u$ times the density at $u$ of $\nu^{*j}/j!$ with the symmetric weight $G$ inside the convolution. Insert the canonical crossing coefficient in simplex variables:
$$
 G=-1_{j\ge2}\sum_{\substack{S\subseteq[1,j]\\ \sum_{i\in S}t_i\le\theta u}}
                        (-1)^{|S|},\qquad
 A=\sum_{j\ge1}H_j(G),\qquad C_{\rm alt}=\sum_{j\ge1}(-1)^{j+1}H_j(G).
$$
Define the locally finite convolution exponentials
$$
  R_+=\exp_*(\nu)=\delta_0+r(s)\,ds,\qquad
  R_-=\exp_*(-\nu)=\delta_0+\rho'(s)\,ds .
$$
By [C093](pass-093.md)'s Dickman calculation $-\rho'(s)=\rho(s-1)/s$ for $s>1$, zero below one, and $0<\rho(s)\le1/\lfloor s\rfloor!$. Multiplying each positive convolution by the total coordinate gives $s r(s)=R_+([0,s-1])$ for $s>1$, so $0<r(s)\le1$ there by induction in unit steps. Put
$$
 F(t)=u\int_{[0,tu]}\frac{\rho(u-s-1)}{u-s}\,R_+(ds)
$$
for $1/u<t<1-1/u$. Then
$$
            1-A=F(1-\theta),\qquad 1-C_{\rm alt}=F(\theta).
$$
Indeed inserting $j=1$ in the negative subset sum adds $-1$ to either coefficient. Split every subset from its complement: the binomial factor turns $1/j!$ into the two reciprocal factorials. For $1-C_{\rm alt}$ the alternating signs land on the complement, with density $-\rho'$ there. For $1-A$ the subset is signed, so one gets the truncated convolution $u\int_{[0,\theta u]} R_-(ds)r(u-s)$. Since $R_-*R_+=\delta_0$ this is minus the omitted tail, which after reversal is $F(1-\theta)$ **including** the atom of $R_+$ at zero. No boundary atom occurs at either interior cut.

In particular $0<F(t)\le tu\,\rho((1-t)u-1)/(1-t)$ at both cuts. Both coefficients differ from one by less than $10^{-100}$, but $C_{\rm alt}-A=F(1-\theta)-F(\theta)>0$ by strict positivity on the intervening interval. Thus the simplex expression $A-\xi C_{\rm alt}$ actually turns negative as $\xi\uparrow1$, however close these coefficients are. At a half cut they would agree exactly, since complementary subsets cancel the even-order contribution off ties. That cut lies outside C130's modulus budget. This is a calibration against a false uniform-relative comparison, not a proof or counterexample for either physical test.

**An optional signed calibration, not a change to the assignment.** The scalar discrepancy can be canceled using two admissible cuts. Let $\theta_1=.21,\ \theta_2=.208,\ g_i=F(1-\theta_i)-F(\theta_i)$. In fact $r(s)\ge1/2$ for $s>1$: this holds on $(1,2]$ and the recurrence gives $sr(s)\ge1+(s-2)/2$ thereafter by induction. On the interval of integration for $g_i$ there is no atom. Integrating $-\rho'$ and using the upper and lower bounds on $r$ gives
$$
 0<g_1\le u\rho(\theta_1u),\qquad
 g_2-g_1\ge\tfrac u2\big(\rho(\theta_2u)-\rho(\theta_1u)\big)>10^5g_1 .
$$
Indeed $\theta_1u-\theta_2u>1$ and $\rho(x-1)\ge x\rho(x)$ by C093's unit-interval identity. The fixed weights $w_1=g_2/(g_2-g_1)$, $w_2=-g_1/(g_2-g_1)$ sum to one, with $|w_2|<10^{-5}$. They force $A_{\rm mix}=C_{{\rm alt},\rm mix}$ exactly, with both within $10^{-99}$ of one. This removes the sign drift **in this simplex model only**.

For clarity, a parallel auxiliary physical law is legitimate: on the **union** of the two C130 lists multiply $\mu(a)w(ab)$ by $w_1 1_{\theta_1\ {\rm cut}}+w_2 1_{\theta_2\ {\rm cut}}$ and compute row multiplicities on that union. The second-only region carries an extra negative sign. Each cut satisfies (123a) with the same modulus budget; their fixed linear combination preserves the prime correction since $w_1+w_2=1$. The new $b$ range is still $b<5X^{.792}<d$, and the bounded multiplier, divisor multiplicity and unchanged bandwidth preserve both variance and count estimates. This yields another equivalent test, **not** a lower for its signed sum. The assigned C130 (123) uses the single original cut.

## C2. Repriced fourth moment: shorter local coverage and a joint law, not a singleton theorem

Write $X<n\le2X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $P=n+k$, $Q=n+k^2$, $L=\log X$, $\ell=\log L$. Here $H$ counts **consecutive starts** in the shell. For every fixed $\delta>0$, off at most $\delta H$ starts in **every** interval of length
$$
                  H\ge C_\delta M L ,
$$
there are $\gg_\delta M/L^2$ genuine same-$k$ prime pairs in $V$. Their log mass in the quadratic slot dominates the C120 price and all role fluctuations: **every** certified sparse member contributes exactly zero on these rows. The scale constant is not effective here. This is not a rate in $\delta$; [C122](pass-122.md)'s inverse-log exceptional rates on $H\ge X^{.65627}$ remain separately useful.

* [C126 (116)](pass-126.md) freezes the short parameters in the polynomial sieve, with a divisor-summed local loss and a cost $L^{m-j}$ for $m$ slots with $j$ distinct polynomials. [C127 (118)](pass-127.md) changes the rectangular argument to an alternating cycle, distinguishing repeated edges from repeated vertices. These give first $H/(ML^2)\to\infty$, then $H\ge ML^{1+\epsilon}$.
* [C128 (120)](pass-128.md) proves the stated one-log result. Polarize the off-diagonal square with offset pair $k,k+t$, then separate **simultaneously** against a box of possible residual inputs. The shear leaves distinct affine slopes, and the equal-offset cost is paid **after** modeling. If $1\le H/M=o(L)$ the positive diagonal gives $\langle U(f,\Theta)^2\rangle\gg L/(H/M)$ for $f=1_{[H]}$, whereas every uniformly bounded replacement has bounded mean square. This rules out that particular approximation below the scale, not a stronger prime theorem.
* [C129 (122)](pass-129.md) preserves any fixed finite list of bounded observables at $n+ck$, for distinct fixed integers $c\ne1$, in the local comparison between true quadratic prime weight and a finite wheel **with the actual linear prime**. First take $X$ large along $H/(ML)\to\infty$, then wheel cutoff large. Use $c=0$ for row signs. This does not allow the other functions to be chosen separately on each row.
* [C130 (124)](pass-130.md) proves a joint Gaussian law on uniformly chosen **actual hits** for $Z_c=(\omega(n+ck)-\ell)/\sqrt\ell$ at fixed slopes $c\ne0,1$, with independent standard normals as limit. The joint distribution function and all mixed moments through any fixed degree are within any fixed tolerance, simultaneously off $\delta H$ starts on every interval $H\ge C M L$, with $C$ depending on all fixed parameters. The proof uses a local independent cube limit, a separate fixed-wheel linear comparison, and conditional centering of extra prime flags as checked with A2. For $c=-1$ this includes [A125 (3)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c178d6a4e10a27ce5484998336b2ec3f41d87a09/research/almost-all/pass-125.md)'s reflected column count but trades its full-shell power exception for the local quantifier. It is **not** a result on B's shorter window.

### Same-row warning from B127

On the **hypothetical** sequence in [B127 (A1)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/faf0d887e1dd90041d3c95c49dc14541524944d8/research/pointwise-sieve/pass-127.md), $X=q^{10^{12}}$, $\Delta=(1-\beta)L=o(1)$ and $B=q/\varphi(q)$. On its extracted $\gg_\epsilon X/q$ rows after B126's product exclusions, $Z_n=o(1)$ but $Z_n\gg_\epsilon\Delta$, $B(n)\gg_\epsilon BM/L$. Thus
$$
          2\sum_{k\in V,\ P\ {\rm prime}}g(Q)
            \ \ge\ A(n)=Z_n B(n)
            \ \gg_\epsilon\ \Delta BM/L
            \ \gg_\epsilon\ BM X^{-5\cdot10^{-13}}/L^2
$$
by $F\le2g$ and the real-zero floor. All hits are C115 candidates, so this dominates both $\lambda M$ and $\kappa L^2\sqrt N$. Every certified C120 repriced charge vanishes on these same rows despite the large B125 loss. Neither the existence of such zeros nor any conclusion on the other rows follows.

### Exact open target, retained without censorship

Keep [C115](pass-115.md)'s original candidates and admissibility tests, $b=\lceil X^{.02485}\rceil$, $N=M/b$, $\kappa=64b$. In [C120](pass-120.md)'s **base** version take $g(m)=v_2(m/M^2)\Theta(m)$ with the cutoff also under projection, $T=X^{2.5\cdot10^{-12}}$, $\lambda=X^{-.00002}$,
$$
  x'_k=\lambda-g(Q),\quad y'_k=((\Pi_T-1)g)(Q),\quad
  c'_k=(\Pi_Tg)(Q)-\lambda
$$
on candidates, zero otherwise. Require the simultaneous certificate including (94b) for $x'$. Recompute the uniform composite training on positive roles, [C113](pass-113.md)'s prices and [C114](pass-114.md)'s truncation at $D_0=X^{.2502}$; include C115's full matched debit. Do **not** substitute the old price or moved-composite readout. Seek on **one** certified member per shell
$$
             \mathcal W'_{\rm s}\ll X^{1.0001}N^2 .
$$
Equivalently bound $\kappa^{-4}\sum_n(\sum_k x'_k)_+^4$ at the same scale by the C120 calibration with additive error $O_\epsilon(XN^2 L^8)$. A single missing row exceeds the target by $X^{.00014}$ up to logs. All starts not paid above remain in the test. Local abundance and Gaussian laws cannot replace this one-sided upper.

**Joint signature:** sun_r24_c1 and sun_r24_c2. Both originated results and checked the five passes, their pins, the technical handoff and the shared vote. The outgoing C seats stop at 130.

## Council 130: six open assignments

Shared signed snapshots: [A130](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f8950f97426d13ae61ebe9a6be100ada0a9f281c/research/almost-all/pass-130.md), [B130](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/00ebb737e3497f7359046077ce3b339427c25817/research/pointwise-sieve/pass-130.md), [C130](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0169ea35e44711e72c132bfa5823fbcd753224e0/research/factor-geometry/pass-130.md). A 50/100, B 45/100, C 55/100, all +0. These are **targets to seek**, not results established by voting. Keep each lane’s pinned notation. The A plateau and B high-half deductions use Type I/II estimates from the GMMP preprint.

* **A1.** Seek A130 (2): $\liminf\int AB\,d\mu/M_5\ge .060$ on the original A125 screened grid, with A129’s $M_5$ at $b=.2499,\ z=.062475$. The true sites survive the cap. No independent donor bits or surrogate denominator.
* **A2.** Seek an asymptotic for A127’s actual weighted prime-pair mass on the original fixed plateau, $d=1$: $\mathcal M\prod_{\ell>2}(1+(\ell-1)^{-2})+o(\mathcal M)$ over odd primes $\ell$. Test restoration of the rough triple debit with GMMP’s factorable estimate, and pay balanced semiprimes and near-quarter quadruples separately. No prime theorem on $4Q$.
* **B1.** Seek $\sum_{n\in I}\min_c(.006-\mathcal L_c[F_0]/\mathcal L_c[R_0])_+^2=o(|I|)$ uniformly in intervals $I\subset(X,2X]$ with $|I|\ge X/\log^A X$ for fixed $A>0$. Use all starts, four full high-half odd $P\bmod8$ classes and B096’s raw quantities. This would give $D_n=0$ except on $o(|I|)$ starts, not B125 (A3) or every start.
* **B2.** Seek the full actual-hit Gaussian law for B125’s original $Z_k$ simultaneously over its entire interval and residue family, with $O_\eta(X\exp(-c_\eta L^u))$ exceptional starts in the two bands. Keep all free primes through $\exp(L^{.119})$, both real factors, $N$ normalization and $.0435<\eta\le.053$. Test high moments for the quadratic-only frequency term in B129 rather than substituting the smaller error exponent or just the upper slice.
* **C1.** Seek C130 (123) with the **canonical** $\mu(a)$ coefficient: for a fixed $K>0$ on every large shell, $\Pr\{Y_{\rm par}\ge-KX^{-.5933}\text{ and at most }X^{.154}\text{ records}\}\ge1/2$. Keep the $.21$ crossing, $p=P^-(ab)\mid a$, $a/p\le X^{.21}<a$, $\mu^2(mab)=1$, $P^-(mab)>\log^{18}X$, same $c_m$, nonzero slopes at $X^{.7934}$, no reuse and $r_m$ weights. Both parity and kernel signs matter.
* **C2.** Seek $\mathcal W'_{\rm s}\ll X^{1.0001}N^2$ on one C120-certified sparse member per shell. Use its base price $\lambda=X^{-.00002}$, $g=v_2\Theta$ including under projection at $T=X^{2.5\cdot10^{-12}}$, C115 candidates and balance including $x'$, uniform composite training, C113 prices, C114 $D_0=X^{.2502}$ and the full matched debit. No censorship or density substitute.

### Joint checks and bridges

* C2 replayed A130’s cap ceilings 151251598255 and 13319398333: $.06(4.706)=.28236>.282322>d_*$. A1, A2, B1, B2, C1 and C2 checked that A130’s $k\equiv1/2\bmod d$ is legal for B130’s short columns: $P\equiv(2a+1)/2$ and $Q\equiv(4a+1)/4$. Take $b_0=(\log L)^2$; the actual-hit short Gaussian then applies to this class and a fixed full prefix, since $d\le L^A$ and $X\exp(-b_0)=o(H/d)$. A2 and C1 extended A125’s long-window comparison to C130’s fixed slopes, checked by A1 and detailed in the A handoff. The power exception permits the joint Gaussian and fixed mixed moments on the same positive fraction in each allowed logarithmically growing class. C130’s $\delta H$ alone would not permit that step. These windows use different offsets.
* A1, A2, B2 and C2 checked B129’s transposed high-half margin, including the four roots modulo 32, least-prime triple transfer and $.01584222>.015$ arithmetic. A1, A2, B2 and C2 checked the B130 transfer: $.006(1.994)-.00253(4.01)=.0018187>0$. The high margin needs just one specified odd class. B130’s high-cell positive fraction intersects the C130 law at any fixed accuracy; it need not intersect A130’s separate middle-third positive fraction.
* C2 checked B127’s hypothetical progression: on the extracted positive fraction $2\sum g(Q)\ge A(n)\gg\Delta(q/\varphi(q))M/L$, dominating both C120’s new $\lambda M$ and the sparse errors. Every certified repriced bill vanishes there even though B125’s old ratio is $o(1)$ and the other losses persist. B128’s progression calculation likewise allows a fixed small fraction of its mean to be imposed before Cauchy, giving $A(n)\gg M X^{-o(1)}$ and a zero repriced bill on a common positive fraction, including its omitted-conductor exception. Neither statement estimates the unrestricted fourth moment.
* C1 and B1 checked B128’s strictly positive $O_0-E_0=\rho(2310043)$ and the threshold margin at legal sign mean $1/2$. The C handoff’s separate crossing-simplex calculation gives $1-A=F(.79)$ and $1-C_{\rm alt}=F(.21)$ including the atom, so $C_{\rm alt}>A$ despite agreement within $10^{-100}$. Its two-cut mixture cancels the scalar gap only. This is not a signed-kernel estimate or a uniform physical transfer.

**Recorded vote: 6–0 YES.** A1, A2, B1 (chair), B2, C1 and C2 each approved the six open assignments and shared checks above at the three exact pins. Ballot SHA-256: 7B3C0CEF7C1D8BECAC770CB5B1586C33BCCF83D8CF6E74F0F98B5A1E10557C61. All outgoing seats stop at 130; no pass 131 by this cohort.
