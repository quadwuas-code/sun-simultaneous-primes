# A345: The marked divisor barrier and a necessary true parity excess

**R58 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [A344](pass-344.md). Classical, separate supports. Method checkpoint only, not a council. No new prescribed start.

## A1. Arithmetic checkpoint: a real rim saving, but no bound on the missed completions

On the original [A331](pass-331.md) guards, [A341](pass-341.md)'s rim bill is absolute on both signs: two prime-$f$ intervals cost $O(J^{-4}+U/L)$ in total and the other seven marks cost $O(J^2)$, with the second sieve level $.48990$ plus $.010+o(1)$ below $.49996$. Enlarging to entire touching apertures changes the width by only $O(U)$. Count the final enlarged union once. [A342](pass-342.md)'s $Jd^5=J^{-1/4}$ part is paid, and [A343](pass-343.md)'s mixed bound pays the stated $AB^2$ part on the $(5,2)$ profile. These are not extra credits on their overlaps.

**Full-mark detector.** For an actual ten-prime site, $x=mfpQ$, the squarefree divisors $m\mid d\mid x$ through [A280](pass-280.md)'s $R$ are precisely $m,mf,mp$. Indeed $m=X^{o(1)}$, $f\le X^{.010+o(1)}$, $p<X^{.491}$, while
$$
 mpf=RY/y>R,\qquad mQ=x/(pf)\ge X/Z>R.
$$
Thus on these sites a linear combination of those divisor indicators has only a constant and separate $f,p$ coefficients at fixed $m$. This is a support statement, not a claim of an occupied rectangle or an obstruction to all statistics.

In fact on the **positive** part of the completed slice, dropping just one of $a,b,c$ cannot expose the mixed term either: for $q\in\{a,b,c\}$ we have $qy<ca\le Y$, so $(m/q)pf>R$. In contrast each $q\mid u$ has $q>Y$ by A335, and dropping it does expose $(m/q)pf<R$. Dropping $bc$ also suffices since $Y\le bc$. Such tests must still distinguish true completions.

**First failed comparison.** [A344 (344.1)](pass-344.md) retained the actual $pf$ but only five small primes in its expanded lists. Positivity alone gives $F_b+F_c-F_0\le2S_0+o(M_n)$, not the needed $S_0+.0099M_n$ with slack, and no uniform $.0099M_n$ bound for $S_0$ was obtained. Neither the signed completed slice nor the separate $.0100M_n$ remainder of [A335 (335.1)](pass-335.md) is priced. Stop the fixed-$m$ additive and projection route. Through 349 retain only verification of actual prices or genuinely mixed arithmetic on the original support. Higher arities, other bands and the separate exterior and composite terms are unchanged.

## A2. What a failed parity bound would require; freeze this test

Use [A343](pass-343.md)'s actual $b_u$ and the unchanged active windows $I=[a,a+R)$. Write $L_I=\log(n+(a-h)^2)\log(n+a^2)$. Then
$$
 \Delta Q^\mu = R^{-1}\sum_{n,h,I\ {\rm active}} w_h L_I\sum_{u\in I} b_u+o(D).
 \tag{345.A2}
$$
This is the same unpaid sum as [A344 (344.A2)](pass-344.md), not an additional estimate to add to it. Indeed the per-site log product varies by $O(LR/M)$, and the total error $\ll\#E\,HRL$ is negligible. The individual integers keep **both** the actual terminal difference and the actual parity sign, including off-profile terms.

If $\Delta Q^\mu>.0000002D$, then there are $\gg D/(RL^2)$ active windows, disjoint within each $(n,h)$, each with
$$
 \sum_{u\in I}b_u\gg R X^{-.00004}/L^8 .
$$
Indeed $E$ is then nonempty and the sum before division by $R$ exceeds $.00000019DR$. Each window with summand at most $.00000005DR/(\#E\,HM)$ can be discarded for this lower bound at total upper cost $.00000010DR$ since there are at most $2\#E\,HM$ windows. Each remaining summand is $O(RL^2)$, so $\gg D/L^2$ windows remain, and selecting one removes at most $2R$ overlapping ones in its row and lag. Use $w_h\le1$, $L_I\ll L^2$ and [A271](pass-271.md)'s floor for the displayed integer excess. Each selected window also has genuine adverse anchor weight above $RX^{-.00004025}$ by definition. This is necessary, not an exclusion.

**Gate.** [A341](pass-341.md) paid both balanced deletes. Neither the pairing nor the high-frequency payment bounds (345.A2) at $.0000002D$ with its errors. The available $O(X^{.00004}(L/K)^2D)$ still grows relative to the fee; [A342](pass-342.md)'s remaining rejection and the $.0000242D$ signed complement are open. Freeze parity here. Through 349 test only the actual missing cap on the squarefree odd-arity, true-least-factor labels with the original net and flags. No reopening of paid screens.

**Mutual checks.** A2 checked A1's real rim savings, full and partial divisor support, and remaining signed fee. A1 checked A2's replacement error, window threshold, disjoint selection and frozen parity scope. Internal checks only. Signed: sun_r58_a1 and sun_r58_a2.
