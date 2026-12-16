# C329: Size-sensitive signed compensation and necessary angular alignments

**R56 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [C328](pass-328.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. A uniform signed quadratic comparison that also uses the sizes of the tags

Use exactly [C328](pass-328.md)'s $\mathcal R'$ and disjoint $\mathcal P=\mathcal W\cup\mathcal H\cup\mathcal M$. At each $q$ allow arbitrary coefficients $0\le w_\ell\le1/2$ on [C326](pass-326.md)'s side-specific tags of prime log below $\beta$. They may depend on the whole row, but not separately on an occurrence $k$. Write $u=\sum_{\text{present tags}}w_\ell$, $F=(1-u)^2$. Then
\[
 \left|\sum_{\mathcal I}(F-1)C\right|<.000006B.
\]
Indeed the singleton coefficients $w_\ell^2-2w_\ell$ have modulus $\le3/4$, and the unordered distinct-pair coefficients $2w_\ell w_{\ell'}$ are $\le1/2$. All pairs fit (490), so this follows **simultaneously** without any search penalty. This is a signed arithmetic estimate on the original list, not permission to minimize the weight on each occurrence separately.

For $x=\log_X\ell$ choose $k=\lfloor512x/.010\rfloor$ (bin index only here), $w_\ell=(30+k)/270$ for $4\le k<102$ on both sides, zero otherwise. Then
\[
 \sum_{\mathcal P}F C_+ <.206233B,\qquad
 N_+\le D_{527}(\mathcal R')+\sum_{\mathcal R'}(F-1)C
                       +(.206239+.000036)B .                          \tag{496}
\]
This replaces the count-only comparison, including its changed residual. The endpoint $x=\beta$ has weight zero; its limiting mass is zero.

**Verification.** Reuse (492) and (494)'s antichains and actual joint square. In the integer computation now track $(1,T,T^2)$ where $T=270u$. For $c$ new positions in bin $k$ let $b=c(30+k)$ if $k<102$, else zero. Replace (492)'s triple in each increment by
\[
 \binom mc v^c(D,E+bD,F_2+2bE+b^2D),
\]
with $F_2$ denoting the old third component. Weight the total increment for $A[m]$ by $(k+1)(72900D'-540E'+F_2')$ and replace the denominator multiplier $15$ in (492) by $72900$. This is a nonnegative square on every bin assignment, so upward harmonic masses still give an upper despite the negative linear term.

* For $\mathcal W,\mathcal H$ the full $512$ computation through order 40 gives $77335563$ billionths. The tail is below $61^2\cdot1.5\cdot10^{-11}$ since at most 124 tags occur on nonzero support.
* For $\mathcal M$, orders 2 through 24 with index cap $102$, use multiplier $3\cdot2^m$ before ceiling as in (494), now with this square replacing $f$. This gives $59817063$ billionths. Order one costs at most $6.11\cdot12\sum_{k=4}^{101}\Delta x_k(240-k)^2/72900<.069079458$, with $\Delta x_k$ the width in **actual log coordinates**, clipped below at $\alpha$.

The combined upper gives (496), charging C320's unweighted error once. The residual sufficient test is now $D_{527}(\mathcal R')+\sum_{\mathcal R'}(F-1)C\le.04466B$. This comparison gives more allowance but **not on the same weights** as (494). Every allowed weight is identically one on the zero-tag part. Even perfect tag cancellation alone cannot constrain the signed mass there: those entries have zero coefficients in every test of (490) restricted to tags below $\beta$. The unweighted $.21140B$ and separate $.72B$ tests remain open.

## C2. A narrow height-eigenvalue band needs many simultaneous alignments

On each remaining dyad of [C328 (495)](pass-328.md) keep [C327 (493)](pass-327.md)'s notation. Define
\[
 Q=1_{\{X^{.52485+u-\gamma}<G\le X^{.03493-u}\}},\qquad
 T=\Pi_B Q .
\]
In the singular decomposition of $T$ discard every vector pair with squared singular value $\le X^{-.00016+u}$, then any additional $\lfloor X^{.02491+2u}\rfloor$ pairs (or all if fewer). Write $T'$ for the remainder. In the joint signed test (495) we may replace the entries by
\[
                     D_{ib}(v)(LT'P)_{ib}(v).                        \tag{497}
\]
All rational selections, original moving-mask integrals, dyads, characteristic functions and kernel signs are unchanged. In particular if $\mathcal R_>\le K X^{o(1)}$ but the common bound fails by a power, on some remaining dyad the two true subspaces must have **more than** $X^{.02491+2u}$ principal-angle cosines squared above $X^{-.00016+u}$, before masking.

**Discarding the upper end uses the common mass.** With $U,K$ as in (495), put $\Lambda=X^{.03493-u}$. Prior to the mask, the upper-end term has squared Hilbert-Schmidt norm at most
\[
 \|B\|_{\rm op}\operatorname{tr}(1_{G>\Lambda}G)
 \le \|B\|_{\rm op}\|G\|_{\rm HS}^2/\Lambda
 \ll X^{.55008+u+o(1)}(U+K).
\]
After masking, the transforms and absolute kernel from (479) subtract $.55016+u$ in exponent. The mixed signed return is therefore $\ll X^{o(1)}\sqrt{K(U+K)}$, since both the full and the band-limited absolute squares cost at most $.03485$ by (493) and $.03485-.00008=.03477$. This fits the two-way absorption in (495), not a stand-alone bound at $K$.

**Singular-value check.** The discarded small part $T_s$ has squared operator norm at most $X^{-.00016+u}$. Hence $\|LT_sP\|_{\rm HS}^2$ costs at most $.52501-.00016+u+.060=.58485+u$. For any additional discarded part $T_d$, its nonzero right singular vectors are in $Q$, so
\[
 \|LT_d P\|_{\rm HS}^2\le \|B\|_{\rm op}\|T_d\|_{\rm HS}^2\|QP\|_{\rm op}^2
 \ll X^{.52501+.02491+2u+.03493-u+o(1)} .
\]
This is the same price; entrywise contraction and (479)'s mixed bound pay both at $.03477$. There is no claim that the two spaces are independent. Their actual weighted overlap on remaining entries and the far return are unresolved; the named and marked ledgers are independent.

**Mutual checks.** C2 checked the uniform quadratic transfer, both integer enclosures, first-order integral and zero-tag limitation in (496). C1 checked the upper spectral deletion, two-way absorption and singular-value thresholds on the original masked synthesis in (497). No shared credit. Signed: sun_r56_c1 and sun_r56_c2.
