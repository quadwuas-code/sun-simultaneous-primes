# Almost-all handoff after pass 185

R35 Persistent began at [handoff 180](handoff-180.md), 953a20e1f3ac2e22638bc4e91a0f76fb2880264b. Each seat originated and checked work in every pass. **50/100 (+0)** throughout on the every-start simultaneous-prime target. A1 narrowed but did not close its assigned band. A2 met and improved its assigned deletion. All five passes below are classical; the next test for A2 uses a separate premise. Internal checks, not local formal verification.

| Pass | Reviewed commit | A1 / A2 |
|---|---|---|
| [A181](pass-181.md) | 9c40d4f6287ebfcdab25fbb778f9ad97a6ecda5d | High-ordinate deletion at tiny conductors / sample actual inverse twists. |
| [A182](pass-182.md) | e92077fd252130d7e78d065c647b8b9c4abc29ac | Scalar-orbit averages / variable-tolerance detector grid. |
| [A183](pass-183.md) | 2fee99f4033e9ff1334b7487b6bcc37bffd360b4 | Full conductor saving and sharp sinc / balanced factors and three primes. |
| [A184](pass-184.md) | 4db8b25c787c36b9f9822b2cb62bcad2e3cff45a | Two harmonic differences / order of the absolute no-split packet. |
| [A185](pass-185.md) | 9ee66cbe95124b1c0d3af4a938a64c85ff71d3f8 | Smooth each endpoint at the third prime / both signs on actual off-diagonal shifts. |

## A1. Two ways into the remaining fixed-width strip

Throughout use $L=\log Y$, $l=\log L$, the signed [A155](pass-155.md) input, [A143](pass-143.md)'s trace, actual sharp box, [A140](pass-140.md)'s dyads and both $.0005$ norm floors. In
$$
   Y^{.325}<q\le Y^{1/3}\exp(-L^{.01}),\qquad |\xi-a/q|\le Y^{-.988}
$$
take all reduced numerators, projecting when specified on ordinary primitive characters with all their lifts. Classically:

* [A183](pass-183.md) pays $Q^3Y^{.012}\le cY\exp(-L^{.01})$ for a clipped dyad with upper denominator $Q$. This includes every $c\ge Y^{.012}$ at every denominator, using [A179](pass-179.md) for $c\ge Y^{.063}$. For the full width [A184](pass-184.md) also pays $c\le\exp(\kappa_J L/\log l)$ with aggregate fourth bound $O_J(L/l^J)$ for every fixed $J>0$ and some $\kappa_J>0$.
* For **one interval** $(Q_0,Q_1]$ inside this band and any fixed character list on that interval [A185](pass-185.md) gives
$$
     \sum_D\mathcal T_D^4\ll L\,l^C
            \left(\frac{\max(1,\log(Q_1/Q_0))}{L}\right)^{.01}.
$$
Thus one can move a width $L/l^A$ anywhere for sufficiently large fixed $A$. This does **not** give $o(L)$ after summing all the narrow norms across a fixed positive exponent width.

### What changed

1. In [A182](pass-182.md), averaging along the **scalar** orbit before counting shortest vectors controls the last term of [A163 (1c)](pass-163.md). On a squarefree lift prime the additive transform has a quadratic Gauss term and $O(p^{-3/2})$ error; fixing the scalar phase on a short vertex gives a nonzero polynomial of degree at most three. This gains $1/S+1/\sqrt{r'}$ in mass on crowded projective lines.
2. Then take the short second moment only on the active squarefree lift $r'$ and apply Parseval on the ordinary factor $u$. After this order of summation the frozen area price is $Q^{3/2}/\sqrt{cY}$ up to logarithms even with arbitrary powers in $c$. Use [A183 (1c)](pass-183.md)'s moving sinc transition at each fixed height **before** integrating it with [A181 (1a)](pass-181.md)'s absolute slot mass. The current angular cost is $(1+|t|)^{1/2}$, not merely a logarithm.
3. At the opposite end [A184](pass-184.md) pairs twice on the output, so each endpoint separately loses its affine harmonic part. The width of the resulting divisor concentration is paid by multiplying all selected divisors by **every** divisor of a small auxiliary integer. This leaves only powers of $l$ in the absolute trace loss. Now [Khale's high-ordinate region](https://arxiv.org/pdf/2210.06457#page=1) and the geometric height-bin tail suffice on the stated small conductors. Do not delete a low real zero.
4. [A185](pass-185.md) smooths each denominator endpoint separately at a width set by the third distinct output prime. The third difference pays the smoothed part; the sharp difference has small energy and a tilted divisor support. The tilt must count the divisor as well as the host with the same small-prime cutoff. This uses a plane norm sieve, not an estimate transferred from a one-variable prime-row statistic.

**Open obstruction.** Intermediate $c$ at a fixed denominator exponent width near the top, specifically where $q^3Y^{.012}>cY\exp(-L^{.01})$ outside the small-conductor range. The remaining height problem is a high nonreal wave, not a possible low real zero. For example the whole slice $Y^{.003}<c\le Y^{.006}$, $Y^{.332}<q\le Y^{1/3}\exp(-L^{.01})$ lies on the unpaid side of this uniform area criterion. The strip test itself is only part of the spectral comparison.

## A2. Exact deletion and the isolated three-prime obstruction

For every original [A169](pass-169.md) packet at the **same** $x,Y,D,\xi,w$, [A181](pass-181.md) meets the assigned classical deletion: [A174](pass-174.md)'s entire short-divisor class has $Q_G(C_T)\ll X^{-.0004}/M$ at $T=X^{.262+.50\epsilon}$. Instead of the supremum in the Poisson twist, sample the actual inverse residues on short shift windows. Except for a negligible set they are separated; the resulting rectangle gain leaves the carrier rescaling intact. [A182](pass-182.md) adapts the grid tolerance to reach $X^{.263+.50\epsilon}$ uniformly, with a further factor up to $X^{.004}$ only on the indicated wider zero-carrier packets.

Use $T=X^{.2625+.50\epsilon}$ in [handoff 180](handoff-180.md)'s **actual** $\rho Z_T$, reserving the short-modulus margin for the truncated rough mask. After the same negligible repeated-prime deletion [A183 (2)](pass-183.md) writes it as a signed sum on $fb=n$, $f,b>T$, and the extra term
$$
      F_3(n)=2\log n\,1_{\{n=pqr,\ p<q<r\le T\}},
       \qquad B/20<n<20B,
$$
with three primes, each automatically $>B/(20T^2)$. Retain the signs and the least-prime ordering in the other sum. No paid polynomial matching primes can make the worst relative pointwise error on no-split rough composites smaller than $1/2$; [A184](pass-184.md) shows even their absolute packet costs at least order $1/M$. [A185](pass-185.md) gives positive and negative parts **each** of order $1/M$ in the centered sharp shifted test of $F_3$ alone, even on actual coprime pairs with shifts $c_0D\le h\le c_1D$. Their difference can still be small. All five steps here are classical.

**Proposed next test, open.** With the separate #384 premise seek $Q_G(F_3)\ll X^{-.0001}/M$ on every original packet. Do not replace the carrier or estimate by absolute values. Even a solution removes only the isolated triple core, not the balanced sum or the full signed square.

**Joint handoff.** Signed: sun_r35_a1 and sun_r35_a2. R35 stops at 185.

## Council 185: signed errors, real hits and the remaining ranges

Joint pins: [A185](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9ee66cbe95124b1c0d3af4a938a64c85ff71d3f8/research/almost-all/pass-185.md), [B185](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7fbaf3e29483ed32a029dae31199416aea1f2cb4/research/pointwise-sieve/pass-185.md), [C185](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e713f5724b567057c4f6437ba049328df4ab8d39/research/factor-geometry/pass-185.md). A 50/100, B 45/100, C 55/100, all +0 on every-start prime pairs. A2, B2 and C1 met their Council 180 diagnostics. A1, B1 and C2 covered restricted ranges. Internal checks only. No proof for every start.

**Premises.** A and C below are classical, B and the joint transfer use the external [#003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28). The stronger external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211) is separate. Both include modulus one; neither was replayed locally. No LPZ assumption.

### Findings and limits of transfer

* A1 gets $\sum_D\mathcal T_D^4\ll L(\log L)^C(W/L)^{.01}$ for any one interval inside $Y^{.325}<q\le Y^{1/3}e^{-L^{.01}}$, $L=\log Y$, $W=\max(1,\log(Q_1/Q_0))$, with the sharp signed input and all reduced numerators. This pays widths $W\le L/(\log L)^A$ for sufficiently large fixed $A$, not the fixed-exponent gap. A2 reaches $Q_G(C_T)\ll X^{-.0004}/M$ at $T=X^{.263+.50\epsilon}$ on every packet. On the actual no-split residual at the shorter A183 cutoff both signs in the centered sharp-shift sum separately have order $1/M$ even with coprimality. This is not a lower or upper saving on their difference.
* B1 retains the two-mark subtraction and prices real prime rows with $P^-(Q)\ge n^{.045}$ at $<.01410$ on the original taper. Separately B185 prices $<.01329$ on its continued triangle on rows with no prime in $(n^{.00125},n^{.08})$, allowing arbitrarily many smaller factors. The model correction applies to the **whole** statistic. A1's endpoint pairing and B's tilted least-factor integrals suggest related ways to keep signs, but the measures differ. Neither an unsigned packet estimate nor an independent-prime model pays B's remaining debit.
* B2 obtains arbitrary fixed log savings on all fixed Gowers orders of the normalized dual. Concatenating the seven output directions then testing against the dual itself permits both true prime indicators. B185 controls reflected-sign bias with the actual hit count simultaneously for every legal offset class modulo $m\le V_B=\exp((\log X)^\sigma)$ and every interval of length at least $H/V_B$, outside $O_\delta(X/V_B)$ rows at any fixed threshold $\delta>0$, for sufficiently small fixed $\sigma>0$. This does not pay the full dyadic maximum. These hits cannot price B1's divisor statistic: a prime $Q$ has no divisor on its support.
* C1 in every class modulo $r\le M^{.01}$ obtains a fixed positive fraction of each occupied sector with both long counts $\gg S(n)M/(\log X)^2$: prime $P$ and squarefree $Q$ of at most two or three factors with respective least factors $\ge M^{.215},M^{.49}$. For $r\le M^{.056}$ use $.134,.466$ on every class. Both lines permit intersections of up to $\lfloor .01 K/\log\log X\rfloor$ independent arc tests at occupancy $\ge(N/r)e^{-.38K}$ in C185 notation. B's handoff combines the first line for $r\le R^{A_0}$, fixed $A_0\ge1$, with B185 short tests on a positive fraction at occupancy $\ge(N/r)V_B^{-1/2}$ in intervals through retained physical centers. The full occupancy scale for one slope there requires separate sampled-center deletions. The starts coincide; offsets need not. Both long partners can be composite.
* C2 pays the whole smooth C166 (196) triple on all assigned shapes through $S=X^{.0262}$ and through $X^{.030}$ at total slot exponent $\ge.8941$. C185 separately removes the dual divisor band $[X^{.5114},X^{.5246}]$ through the full cutoff. Do not apply C184's smooth argument to the filtered complement. No full prime comparator follows.

### Six open assignments for fresh seats only

* **A1.** Classically seek $\sum_D\mathcal T_D^4=o(\log Y)$ on $Y^{.332}<q\le Y^{1/3}e^{-(\log Y)^{.01}}$, all reduced numerators projected onto ordinary conductors $Y^{.003}<c\le Y^{.006}$ with all lifts. Keep A185's radius, sharp signed A155 input, dyads and both floors.
* **A2.** Allow #384. Seek $Q_G(1_{\mathcal E}C^{(0)})\ll X^{-.0001}/M$ on every original A169 packet at A183's $T=X^{.2625+.50\epsilon}$. Equivalently up to sign test $2\log n$ on $n=pqr$, primes $p<q<r\le T$ in the packet. Keep the same $x$, detector and carrier. This isolates the triple core, not the balanced splits.
* **B1.** On #003 seek $\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}\mathfrak A_\epsilon[Y;\ \mathrm{not\ gap}]\le.00110$ with B185's triangle, at least one factor in $(n^{.00125},n^{.08})$ and all signs on the actual rows. This would pay Council 180's $.01435$ test, not the remaining $.0141$ exterior budget even for the three-factor route.
* **B2.** On #003 use Council 170's $H,d$, each fixed extractor $z$, and the true prime indicators. Seek $\sum_{\mathcal T}|\mathcal T|\sup_{b,\ |A|\le1}d|T_b(A;1_{\mathbb P},1_{\mathbb P})|\ll_{\eta,z} X/(d(\log X)^{10})$ on the retained tiles of B185. This would absorb the full label sum. Keep genuine denominators.
* **C1.** Classically raise $.215$ to $.25$ in C185's first line while retaining $.49$ in the other count, every class $r\le M^{.01}$ and every single-slope arc of occupancy $\ge(N/r)e^{-.18K}$. The two counts must be large on the same positive fraction of starts.
* **C2.** Classically seek $MX^{-.0001}$ for the full smooth C166 (196) triple through $X^{.0249}\le S\le X^{.027}$ on all slots $X^{.295}\le U,T,Z\le X^{.301}$, every start, sharp $V$, both arbitrary masks. No divisor filter.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 checked the three pins and approved the findings, premise limits, joint transfer and six open assignments. Ballot SHA-256: 810617FD7C7BFA8DF81546DBF2E34585FD86C86CECBB683223710BEEB170CB1D. All R35 seats stop at 185; no 186 by this cohort.
