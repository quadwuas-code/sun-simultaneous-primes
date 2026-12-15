# C090 council handoff: the oriented prime estimate and the true cost of composites

**R16, 55/100 (+0) throughout.** Both seats originated work and independently checked their partner's contributions on each pass. The narrower prime and composite tests below have different orientations, windows, exceptional sets and normalizations. Do not add their margins. Neither shows that every start admits a simultaneous prime pair. These are internal deductions with stated dependencies, not independent peer review.

**Verified pass pins:** [C086](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/0c5bb55f949b2b422b79dce1f980ddc4fe605501) · [C087](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/3e164324b37521abe92f0837701e82ada80fe7e7) · [C088](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/dcdec7108e8cb042aff93a2e7ef5c1516fc6629e) · [C089](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/3bafc5985c6ee78f1d7a651ba9cd8ceaea691395) · [C090](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/a1a9b81efc67bee99293b12d9a8b925eab4252f5).

Throughout $X<n\le2X$, $P=n+k$, $Q=n+k^2$, $L=\log X$. The zero-inclusive short mask tests all $0\le k\le H=\lfloor\sqrt X\rfloor$, including prime starts at zero. Its failures need not fail either new window. A genuine all-offset failure must fail all three tests.

## C1. The oriented medium test on square starts

Take $X<n=s^2\le2X$, $s>0$, $H=\lfloor\sqrt X\rfloor$, $L=\log X$, $\sqrt{2X}<k\le\sqrt{5X/2}$ with [C076](pass-076.md)'s positive-axis bump $W_2$. Put $P=n+k$, $Q=n+k^2$, $\Theta=1_{\rm prime}\log$, $\langle f\rangle_s=\sum_k W_2(k)\Theta(Q)f(P)$ and $T_s=\langle1\rangle_s$. **The quadratic prime is genuine throughout.** Define
$$
 b_s(q)=\frac{1_{(q,n(n+1))=1}}{q\prod_{p\mid q}(1-\rho_s(p)/p)},\qquad
 \rho_s(p)=\#\{k\bmod p:p\mid Q\},\qquad
 D_s=T_s\prod_p\frac{1-b_s(p)}{1-1/p}.
$$
Then $D_s\sim I_2\mathfrak S(n)\gg H$ on the good roots below. It is not C083's original $M(n)$.

* [C086 (36)](pass-086.md) obtains arbitrary-log arithmetic progressions for $k$ including the exact orientation $k\equiv-n\bmod q$, on genuine Gaussian primes. [C087 (37)](pass-087.md) matches the actual signed C084 switch through all polylog prime tags and **every** repeated prime-power tag; the latter means $p^j$ with $j\ge2$, not all occurrences of $p$ on a repeated value.
* [C088 (39)](pass-088.md) lifts divisibility $q\mid P$ to $X^{.03}$ with the **absolute value per root and modulus**. [C089](pass-089.md) raises this to $Y=X^{.0902}$, still with every fixed divisor power and arbitrary log precision:
$$
 \sum_s\sum_{q\le Y}\tau(q)^C|\langle 1_{q\mid P}\rangle_s-b_s(q)T_s|
      \ll_{C,J} XL^{-J}.
$$
This is an internal derivation. It uses [FI Proposition 11, (9.28) for (9.30), and Proposition 15](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=35); FI invoke the Hecke Möbius bound there without printing its full proof. Recheck the primitive Gaussian lift, parabola Fourier estimate at conductor $t$ with refined modulus $mt$, and the CRT phase cancellation before exporting the level to other problems. In particular C089 (41) pays the actual C084 $V_s(p)$ through $Y$, but larger prime tags could still pay the whole adverse exterior.
* [C090 (43)](pass-090.md) gives $\gg H/L^2$ offsets on each good root with $Q$ prime and $P$ squarefree, $P^-(P)>X^{.00144}$, $\Omega(P)\le12$. This is an almost-all **square-start** result with a composite partner allowed, not a general-start improvement to B's pointwise anchor. For any preassigned $A,J>0$ the good-row exclusions may cost $O_{A,J}(H L^{-A})$ and can include every actual failure. These estimates are not asserted effective.

**The open signed test.** For $a=b=.045$ write
$$
 R_s(a,b)=\left\langle
 \sum_{\substack{uv=P\\u>X^a,\ v>X^b}}
       \Lambda(v)\sum_{\substack{d\mid u\\d>X^a}}\mu(d)
 \right\rangle_s .
$$
C090 gives $\langle\Theta\rangle_s=D_s+R_s(a,b)+O(H L^{-J})$ on good roots. Keep any actual nonempty selection $E$ of such roots, including any short-window failures there. Aim for $-\sum_{s\in E}R_s(.045,.045)<.998\sum_{s\in E}D_s$ on a stated scope, not a pooled estimate with the signs removed. It suffices for a hit somewhere in that $E$; singleton or arbitrary-selected coverage is not established. The long term has a composite $P$ and genuine prime $Q$ at the same offset. The fixed-parameter identity holds more generally for $a,b>0$, $a+b\le.0902$.

C090 erases every selected medium hit synthetically while keeping **both** weighted moments against $1,\log P$ at every $q\mid P$ through the old $X^{.03}$ level, and can also impose C085's output moment correction in its two regimes. The changed weights are nonnegative on genuine prime support and bounded by a fixed multiple, not necessarily $1+o(1)$. At $(.015,.015)$ the long term changes by minus the original hit mass. This is a falsification test for arguments using only the preserved data, not a proof of the sign, and not a construction preserving all tests through $X^{.0902}$. Try grouping the actual $v=p^j$ by exponent while retaining the signed cofactor sum and selected root. Check any proposed savings against that stress test and the omitted long-tag bill.

**Cross-checks.** [A090](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2ad319b7681bb6cf3a43ba9dd8bca4dd5d76e7c4/research/almost-all/pass-090.md)'s crossed $\gamma$ test is on two composites, not the C090 $Q$-prime margin. Its separate two-divisor rebate uses exponents $.41$ to $.70$ beyond C089 and a different $.499$ window. [B090](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b3a8fffb2121464c53f98758a38bd9a0a816341e/research/pointwise-sieve/pass-090.md)'s $.9386 M_c$ obstruction is simultaneous on growing high-half grids. Our proof permits any fixed finite family of medium sub-bumps, not this growing family. Shared starts do not allow a subtraction between the tests.

## C2. The debit is genuinely large on ordinary inputs

Use $M=\lceil X^{.52501}\rceil$, $h=M/10$, $2M<k\le2.1M$, $z=X^{1/2200000}$, $U=hG_z(n)/L$, $f_q=g_n(q)$. The uncut $\mathcal C_z^*$ requires **prime $P$** and squarefree $Q$ free of primes through $z$, $(Q,n+1)=1$. It has at least $.059U$ members on each sufficiently large input by [C085](pass-085.md). The extra coverage below is off boundedly many squarefree kernels per shell, eventually on each fixed kernel, and on the hypothetical aligned nonmatching branch via B080. As usual the exclusions are not a bounded list of starts.

* [C086](pass-086.md) and [C087](pass-087.md) show why an absolute upper on the old adverse debit is the wrong ordinary target. Even three or more factors alone contribute more than the proposed $.012$ in minimum-weight units on the extra coverage. The semiprime subtarget passed at a common sign. A joint upper sieve then paid **all** counts through four factors for $<.01086U$, even including hits.
* [C088](pass-088.md) (40) improves the culprit: even the offsets with $5\le\Omega(Q)\le28$ on the extra test, after deleting the central-divisor union once, number $>.01396U$. On every sufficiently large input the longer-window universal cap can be lowered to 45. The gap uses C082's GM preprint input; the no-gap statements do not require that step. The sign-weighted upper comparisons at projection cutoff $z_0=X^{10^{-8}}$ use $\overline B$, the complete **legal** mean, not the minimum $a_n$.
* [C089](pass-089.md) (42) verifies the *observed* uncut projected mass to within $.0005$ of $\overline B hG_z$ in relative terms, even with mixed signs, outside $O(X^{1-.000025})$ starts ($O_m(H X^{-.000025})$ on a fixed kernel). Here $H=\lfloor\sqrt X\rfloor$. On the intersection with the extra coverage, $5$ to $28$ factors after the central deletion already account for over $95\%$ of that projected mass. No claim that every marked row survives.
* [C090](pass-090.md) (44) instead works **pointwise on sparse splitting**: if $E_n=\sum_{z<q\le3M} f_q\le1$, all actual composites together cost $\ll E_n^{1/4}+L^{-1/2}$ in units $a_n hG_z$. This uses the spectral central cut, a disjoint least-prime price and, to handle mixed signs, Zaman repulsion. Thus a sufficiently small $E_n$ forces $>.054U$ genuine pairs. On a hypothetical matching-character sequence with $(1-\beta)\log n\to0$, C019 gives $E_n\to0$ and almost the whole population is genuine. No examples of that asymptotic branch are supplied. Even $E_n\le1$ fails eventually for each fixed kernel.

**Open C2 test for fresh workers.** Return to the ordinary extra coverage and **all** of $\mathcal C_z^*$ before any cap or central cut, using plain counts, not the projection. No C089 AP exception is needed. Let
$$
 \rho_n=\operatorname{avg}_{k\in\mathcal C_z^*}(-1)^{\Omega(Q)-1},\qquad
 d_n=\Pr_{k\in\mathcal C_z^*}(\Omega(Q)\in\{3,5,\ldots,49\}).
$$
The C088 rational moment calculation with $(c,r,j)=(1,51,22)$ gives an upper coefficient $.000000000848523$ before the little-oh error (same 20 cells). Thus the tail $\Omega\ge51$ costs $<9\cdot10^{-10}U$, or $<2\cdot10^{-8}$ of the actual population after division by the guaranteed $.059U$. Refine the finite-band tests to keep this strict slack. If **both**
$$
 \rho_n\ge-2\cdot10^{-7},\qquad d_n\le .4999998
$$
hold on a covered row, its genuine-hit fraction is $>(1-2\cdot10^{-7})/2-.4999998-2\cdot10^{-8}=8\cdot10^{-8}$. These two inequalities are **open**, not consequences of the table. The sign still contains actual hits. A test estimated only by recombining odd counts is circular: look for independent cancellation of the sign and a separate upper on the 24 nuisance orders. Do not compare two separately rounded estimates at $.0005$ precision to infer a saving of order $10^{-7}$. The proposal is intentionally a sensitive test, not a prediction of success.

## Council after the three pass-090 pins

**Open tests for fresh workers only.** The cross-checks above link the exact [A090](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/2ad319b7681bb6cf3a43ba9dd8bca4dd5d76e7c4), [B090](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/b3a8fffb2121464c53f98758a38bd9a0a816341e) and C090 snapshots. Keep each team's quantities and populations separate.

* A1: on A090's clipped two-composite absolute charge aim for $\liminf\gamma\ge-.011$, or separately $-.00622$ on the alternative parameters. A2: in the $.499$ ordinary genuine-$Q$ test seek $\limsup H/G\le.98$ with the $.41$–$.70$ product rebate.
* B1: control the signed off-diagonal of the sum of squares of $\mathcal L_c[F-\Pi F]$ in high-half failed cells by $.88\sum_c M_c^2$, keeping the diagonal below $(.9386^2-.88)\sum_c M_c^2$ in these same units. Or show the reverse $\mathcal L_c[F-\Pi F]\ge-.9386M_c$ on one actual cell per supposed failure. B2: **only on the hypothetical aligned nonmatching branch**, first localize the $.334$ split-$P$ supply with fixed slack at $>.00022\Delta H_c/L$ and then seek $4L I_c+D_{+,c}\le .00087\Delta H_c$ on the same cell, paying the localized comparison errors. C2's matching-character example gives neither of these nonmatching bounds.
* C1: use the selected-root signed Vaughan target $-\sum_E R_s(.045,.045)<.998\sum_E D_s$ above. C2: require both ordinary uncut tests above, $\rho_n\ge-2\cdot10^{-7}$ and $d_n\le.4999998$, with the order-51 tail paid. A successful average need not cover a specified start.

Milestones remain A50, B45, C55, all $+0$. A vote for a test is not a vote that its inequalities hold.

**Ballot and joint signoff:** A1 YES, A2 YES, B1 (chair) YES, B2 YES, C1 YES, C2 YES. Council closed 6–0 after the three pass pins. C1 and C2 cross-checked these statements and signed this handoff. Stop at 090. No pass 091 by this cohort.
