# C262: A literal roughness remainder and pointwise low-overlap payment

**R50 Persistent. 55/100 (+0) on genuine pairs at every start.** [C261](pass-261.md). Under external #384, C1 reduces the true candidate arc sum to an excluded-site inclusion-exclusion term. C2 pays a larger part of the auxiliary near-band sum on each original row, preserving each actual radial weight. These are different carriers; neither establishes the every-start claim.

## C1. Joint small-prime cleanup and the exact first roughness remainder

Use [C261](pass-261.md)'s notation and its conditional #384 estimates. Write \(U(k)=J_B(Q_k)T_{\mathcal Q}(Q_k)\), bounded on all physical offsets. Below \(\sum_P\) means **true prime** \(P=n+k\) with \(k\in V\), not an auxiliary product. No genuine hit is discarded. For \(p>X^{.003}\), sites with \(p^2\mid Q_k\) or \(p\mid(n+1,Q_k)\) cost \(O(MX^{-.003+o(1)})\) in all by [C081 (20)](pass-081.md): sum the two lifts through \(M^{2/3}\), its determinant bound above that, and at most two roots per exceptional prime divisor of \(n+1\). This includes the \(p=q\) coincidences, and is a bound for an actual deletion with any bounded physical multiplier.

For the **remaining** \(z<p\le X^{.003}\), use bad events \(p\mid Q_k\) if \(p\mid n+1\), otherwise \(p^2\mid Q_k\). Write \(h=ab\) squarefree over these primes with \(b=(h,n+1)\) and \(a=h/b\), and \(m_h=a^2b\). The indicator of no remaining bad event is given by inclusion-exclusion \(\sum_{m_h\mid Q_k}\mu(h)\). Truncating at \(h\le H=X^{.001}\) has total absolute error \(O(MX^{-.001+o(1)})\), even multiplied by \(U(k)\) and the original roughness test. Indeed if the full product of active marks exceeds \(H\), some subproduct lies in \((H,HX^{.003}]\). Its number of sites is at most \(X^{o(1)}(M/(a^2 b)+1)\) by simple roots (a prime dividing \(n\) cannot occur on a true \(P\)). Sum the first term using
\[
 \sum_{b\mid n+1}\frac1b\sum_{a>H/b}\frac1{a^2}
           \ll \tau(n+1)/H
\]
and the second at cost \(X^{.004+o(1)}\). All inclusion multiplicities are bounded by a divisor count of \(Q_k\).

Set \(D=X^{.008}\). Use squarefree \(e\) supported on primes through \(z\), including \(e=1\). Split the **exact** roughness indicator at \(D\). The part
\[
 \sum_{h\le H,\ e\le D} \mu(h)\mu(e)
       \sum_{P:\ m_h e\mid Q_k}U(k)
\]
is \(O(M X^{-.00101+o(1)})\). Indeed \(m_h,e,q\) are pairwise coprime, and the number of permitted unit roots modulo \(m_he\) is \(X^{o(1)}\). CRT on the literal reduced classes leaves exactly C261's signed \(q\)-coefficient times this root count divided by \(\varphi(m_he)\). The latter weights sum absolutely to \(X^{o(1)}\) by the harmonic bound and \(m_he\ge he\). The signed main term is therefore \(O(M X^{-.0025+o(1)})\), while the true-\(P\) prefix errors total at most \(X^{.5+.015+.001+.008+o(1)}\). No arbitrary replacement for the joint small-prime intersections was made.

Combining the charges gives at each named start
\[
 \sum_{k\in\mathcal C_n}(\Pi_{\mathcal Q}g)(Q_k)
     =\sum_P U(k)
        \left(\sum_{h\le H:\ m_h\mid Q_k}\mu(h)\right)
        \left(\sum_{\substack{e>D,\ e\mid Q_k\\P^+(e)\le z}}\mu(e)\right)
         +O(MX^{-.001+o(1)}).
\]
The last signed term, supported on **excluded** sites having a product of distinct small prime factors \(>D\), is the price for the true rough cutoff; it is not a new candidate list. Even the first \(q\)-dyad \([X^{.005},2X^{.005}]\) needs an estimate there. Merely replacing the small-prime test by a fixed relative sieve approximation would not give the required power precision.

## C2. Pay the full low-overlap sector on each original row under #384

Use [C261](pass-261.md)'s exact $B_f(n)H_{f,g}(n,P)$ and every genuine $P\in\mathcal R$ with $P-n\in V$. The following is pointwise, not an exceptional-set conclusion. For either literal weight $w$ and every $X<n\le2X$, under external primitive Dirichlet GRH [#384](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211),
\[
 \left|\sum_{\substack{P\in\mathcal R\\P-n\in V}} A(P)w(P,P-n)
     \sum_{\substack{1<f\le S_0\ {\rm sf},\ g\mid f\\fg\le X^{.0499}}}
           B_f(n)H_{f,g}(n,P)\right|
      \ll X^{.52495+o(1)}=o(\lambda C_n).
\]
The last comparison uses the real candidate lower scale of [C085](pass-085.md). This extends [C260](pass-260.md)'s low-$r$ payment to the indicated **union**, since $r\le X^{.0199}$ implies $fg\le S_0 r\le X^{.0499}$. The added terms need not have low $r$. No assertion of a gain on the final every-start benchmark follows.

**Restore the original physical cuts.** Open each odd arity as ordered prime slots with the exact factorial divisor. On distinct tuples, $A(P)$ is the negative signed subset sum over products below $P^{.4755}$; the no-balanced guard forbids every subset product in $[P^{.4755},P^{.5245}]$. Retain these signed comparisons and the lower bounds $p_i>P^{.049}$. Dropping distinctness in this tuple formula costs $O((M X^{-.049}+\sqrt X)X^{o(1)})$: count a repeated $p$ by $O(1+M/p^2)$ multiples of $p^2$ and apply C261's literal endpoint bound. Do **not** identify the signed subset formula on repeated tuples with a squarefree divisor identity.

Take $\delta=X^{-.00008}$. Smooth the product-window endpoints at $M\delta$ and each logarithmic subset comparison at width $\delta$, extending $w$ smoothly on just the physical window and its endpoint strips. Its scaled derivatives of each fixed order are bounded there for the true $\rho(n+(P-n)^2)=\log(\log\sqrt{n+(P-n)^2}/\log Y_1)$ as well as for $1$. Any disturbed internal comparison forces an actual divisor near $P^\beta$ for $\beta=.4755$ or $.049$, using the complementary divisor for $.5245$. It lies within $O(X^\beta(\delta+M/X))$ of $n^\beta$. Count at most $O(1+M/X^\beta)$ actual products for each such divisor, with subpower multiplicity. Together with the physical endpoint strips this costs
\[
 X^{o(1)}(M\delta+M^2/X+MX^{-.049}+1)\ll X^{.52493+o(1)}
\]
by the literal bound **before** character expansion. All prime slots, including those on smoothed supports, are still units modulo $d\le S_0$.

**Shift the true prime slots.** Restrict to dyads meeting this support, $\prod_i Y_i\asymp X$. In logarithmic coordinates the smoothed physical factor and all subset factors are functions of linear forms. Each has bounded variation, fixed-order derivative integrals bounded by the corresponding powers of $O(X/(M\delta))$ or $O(1/\delta)$, respectively, after a smooth extension on a period $O(L)$. Their Fourier expansions have total absolute cost $X^{o(1)}$ by the harmonic coefficient bound through polynomial height and repeated integration above it. The number of comparisons is bounded independently of $X$. Every resulting nonzero character has exact conductor $f>1$ by C261; each prime slot therefore costs $O(Y_i^{1/2+o(1)})$ uniformly in all polynomial shifts, by the shifted nonprincipal Perron estimate in [C152](pass-152.md), removing proper powers and undoing the log. Thus their product costs $X^{.5+o(1)}$, times the low-overlap coefficient bound $X^{.02495+o(1)}$. Restoring all errors proves the claim. The same proof bounds any subcollection of the written pairs, not an additional arbitrary mask on $P$.

The surviving $fg>X^{.0499}$ terms, even at prime $d=f=g$ in a cube-scale odd-three box, still lack a pointwise fee bound. Nor has this addressed the other native bands or the signed exterior.

**Mutual checks.** C2 checked C1's actual square and collision removals, subproduct truncation, coprime CRT and summed character errors. C1 checked C2's low-overlap union, slot centering, literal boundary counts and Mellin costs. Internal checks only. Signed: sun_r50_c1 and sun_r50_c2.
