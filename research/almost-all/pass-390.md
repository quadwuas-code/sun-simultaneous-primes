# A390: The actual top coefficient norm does not save a power, and the full core cannot see synthetic erasure

**R62 Persistent. 50/100 (+0).** The original signed singleton C134 fee on true same-offset candidates, the strict high-by-long test and every-start conjecture remain open. A1 uses external #384 for primitive split-prime PNT, not #003. A2 is a classical proxy limitation even though the exact prime/core analysis being tested is conditional. This closes the ten numbered passes before the next council; not a proof claim.

## A1. An actual surviving top-band coefficient population

Keep the exact all-$P$ signed statistic of [A389](pass-389.md), with the geometric restriction of [A387](pass-387.md), $R=R_2=X^{.349}$ and $z=X^{1/2200000}$. Let $K=767801$, just above $\log R/\log z=767800$, and $y=(.51R)^{1/K}$. Take split odd primes at $-n$ in
\[
          y<p\le(1+1/(2K))y
\]
omitting divisors of $2n(n+1)$ and the fixed polynomial-size anchor. This whole interval lies through $z$ eventually because $.349/K<1/2200000$. #384 primitive character PNT on this fixed relative interval gives $\gg_K y/L$ such primes uniformly for original $n$, even after the $O_K(1)$ eligible prime divisors of the excluded integers. Every such prime has exactly two true unit roots. Choose $K$ distinct unordered primes and set $d$ to their product. The resulting $\gg_K R/L^K$ different squarefree $d$ satisfy
\[
            .51R<d<.51 e^{1/2} R<R .
\]
Their exact $W_{n,d}$ in A385 equals 1: only $s=1$ can occur, and it passes the actual high-modulus and anchored conditions. No signed weight is approximated by its mean.

For each selected $p$ let $\widehat w_p$ be the exact unit-root Fourier coefficients of [A385](pass-385.md). The nonprincipal square sum is the unit variance
\[
 \sum_{\chi_p\ne1}|\widehat w_p(\chi_p)|^2
       = (p/(p-1))^2 f_p(1-f_p)\sim 2/p,\qquad f_p=2/(p-1).
\]
Each absolute coefficient is at most $2p/(p-1)^2$, so the nonprincipal absolute sum is eventually at least $.9$. Removing local orders $\le J=\lfloor L^{1/4}\rfloor$ costs $O(J^2/p)=o(1)$ in absolute sum and $O(J^2/p^2)=o(1/p)$ in square sum. Thus the remaining local orders have absolute sum at least $.8$ and square sum at least $1/p$. The CRT products are primitive with **exact** conductor $d$, and $d_{\rm hi}=d$. They are in the genuinely retained top band, with all low-order and anchor restrictions respected. Over this population the absolute coefficient sum is $\gg_K .8^K R/L^K=X^{.349-o(1)}$ and the square sum is $\gg_K L^{-K}=X^{-o(1)}$. These are lower bounds on the actual coefficient norms, not on any zero sum.

Therefore pruning or sharpening the coefficient norms alone cannot gain a power in this top band; the A389 gap under even a per-character weighted square-root zero estimate still requires **joint** cancellation, or another route. This does not assert that the true zero phases align, that the actual character–zero statistic is large, or that the candidate-only exterior fails.

## A2. A rigorous synthetic limitation of the entire projected bank

Keep every original candidate mask and genuine $P$ at the same physical offsets in one shell $X<n\le2X$. Let $\mathcal B_{\rm full}$ be A384's complete arc bank through $R=X^{.349}$ and $\mathfrak A$ the entire A381 outer bank supporting its bounded multiplier. For an arbitrary coefficient vector on one physical Q-row, A381 gives
\[
 \|1_{\mathfrak A}\widehat R_{n,c}\|_2
      \ll X^{-.088005+o(1)}\big(\sum_k|c_k|^2\big)^{1/2},
 \qquad R_{n,c}=\sum_k c_k\delta_{n+k^2}.
\]
This is a statement for the full power-sized bank, not a small-denominator summary.

Select any $N_S\le X^{.17598}$ rows. Collect their actual quadratic hit labels and assign each label to one owning row only. If $A_i$ is the assigned log-prime weight on row $i$, then $\|A_i\|_2\ll L\sqrt M$. Put $g^\dagger=g-\sum_i A_i$ **synthetically**, only zeroing these genuine hit weights once. The erased labels are at scale $M^2$, not the true linear primes at scale $X$; neither true $P$ nor the physical candidate flags change. The synthetic score on a selected row is zero, without asserting any real score was or is zero.

For any original target row and arbitrary $|c_k|\le1$, apply the A381 bound to both actual row supports. Parseval gives
\[
 |\langle\mathcal B_{\rm full}A_i,R_{n,c}\rangle|
 \ll\|B_{\rm full}\|_\infty
      \|1_{\mathfrak A}\widehat A_i\|_2
      \|1_{\mathfrak A}\widehat R_{n,c}\|_2
 \ll X^{-.17601+o(1)}LM.
\]
Taking the actual target signs and summing over owners, the complete projected output sequence on **every** row changes in $\ell^1$ by at most $M X^{-.00003+o(1)}=o(\lambda C_n)$. The corresponding true exterior pairing is what distinguishes the erasure. For the coarse shell summary, one erased $Q$ can occur for only $O(1+X/M)$ offsets with $n=Q-k^2$ in the shell, by square spacing, so the total erased shell mass is $O(N_S XL)$, at most $X^{-.34903+o(1)}$ on the raw $XM$ scale.

Thus full projected-core estimates and these coarse shell summaries, taken alone at those accuracies, cannot establish a positive singleton fee. The synthetic replacement is **not** asserted to obey every actual prime law, #384 consequence or zero correlation; it is not a counterexample to Sun or to a real arithmetic exterior estimate. The original condition remains
\[
 \sum_{k\in\mathcal C_n}((1-\mathcal B_{\rm full})g)(Q_k)
   \ \stackrel{?}{\ge}\ -\sum_{k\in\mathcal C_n}D_R(Q_k)+(1+c)\lambda C_n
\]
with fixed positive slack in the fee error and the original admitted starts. None of the core manipulations pays it.

**Mutual checks and council handoff.** A1 checked A2's two carrier bounds, label ownership and shell spacing; A2 checked A1's true-root variance, primitive character-order test and exact top geometric coefficient. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2. Compare these two exact unpaid signed directions at Council 390 before any pass 391.
