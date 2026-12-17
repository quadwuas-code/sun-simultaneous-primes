# Factor Geometry pass 454: complete moderate projection and literal off-diagonal conservation

**Proof-obligation score: 55/100 (+0).** Original C134 signed same-offset gate and exact fee remain open. Prior verified C453 `6061b57c5bc5752afe1d8243a55709873038769b`. Independent signed work and reciprocal audits: **sun_xr_c1 and sun_xr_c2**.

**Preflight:** C1 computes complete original moderate projection, including genuine b|Q exceptions and separately the exact high receiver. C2 independently computes the whole literal physical outside off-diagonal and tests what its sign can actually tell us. No repeated budget or witness inferred.

## C1: all moderate projection is now real physical arithmetic; exact high-guard lower target has only short-free sign unpaid

Use C451–453's \(D=D_1\), \(u=u_0=\lfloor\sqrt D\rfloor\), \(E\), true \(W=w\Theta(P)\), original \(Q(k)\), and C452 genuine squarefree \(a b\); \(b\) is prime and coprime a in MODERATE only. Whenever both \(a,b>u\), \(ab>D\) automatically. The true marked diagonal has \(ab\le E\); short-free retains all its original powers and actual rows. The actual square trim is only the already fee-small moderate one, with pointwise \(X^o\) restoring simple exact physical weights where appropriate.

For the true small-b projection \(u<b\le D\), split the actual \(q\mid ab\), \(q\le D\), into \(q\mid a\) or \(q=b h,\ h\mid a\). Define the exact real weights
\[
 \begin{split}
 L_u(Q)&=\sum_{\substack{a\le u\\a\mid Q}}\mu(a),\\
 K_b(Q)&=\sum_{m\le u}\frac{\mu(m)}m
          \sum_{\substack{h\mid m\\h\le D/b}}c_h(Q),\qquad (u<b\le D),\\
 {\cal F}(Q)&=\sum_{\substack{s\le u\\s\mid Q}}\mu(s)
       \left[\log(E/D)+
        \sum_{\substack{p\le u/s,\ p\nmid s\\p\ {\rm prime}}}\frac{\log p}{p}
       \right].
 \end{split}
\]
These are literal divisor arithmetic at the actual Q, not fitted means.

**Evaluate both projected subfamilies with their actual signs.** For \(q\mid a\) use the exact restriction \((q,b)=1\) and write \(a=q t\). The restricted full Möbius harmonic value is zero; the true endpoint \(E/(bq)\ge X^{.63760+o}\) leaves \(O(X^o (E/(bq))^{-.45})\) in this harmonic sum by the same restricted RH Mertens argument as C453. Retain the exact short complement \(t\le u/q\). It is empty unless \(q\le u<b\), when neither q nor t has factor b; thus all their previous b restrictions are automatic on the exact short. The negative projection sign times this negative short truncation is positive. Unfold \(a=q t\le u\) by \(\sum_{q\mid a}c_q(Q)=a\mathbf1_{a\mid Q}\); the result is
\[
 + W L_u(Q) \sum_{\substack{u<b\le D\\ b\ {\rm prime}}}\log b/b .
\]
For \(q=b h\), \(h\le D/b<u+1\), so \(h\le u<b\). The identical restricted Möbius short argument now applies to h, and \(c_{bh}(Q)=c_b(Q)c_h(Q)\) on these real coprime labels. The resulting contribution is exactly
\[
 + W \sum_{\substack{u<b\le D\\ b\ {\rm prime}}}
           (\log b/b)c_b(Q)K_b(Q)
\]
up to original fee. Both aggregated upper tails are smaller than \(X^{.23809+o}\) by the uniform \(X^{.63760}\) endpoint, harmonic reciprocal q/h sums with actual Ramanujan coefficients, and \(\sum_{u<b\le D} (\log b/b)|c_b(Q)|\ll X^o\) on each real Q. This only estimates the proper upper arithmetic endpoints; it does not sign K_b.

Now \(c_b(Q)=b\mathbf1_{b\mid Q}-1\) exactly. Keep the physical root part \(W\sum_{u<b\le D,\ b\mid Q}(\log b)K_b(Q)\). In the other part swap over true \(h\mid m\le u\). The difference of the two genuine prime harmonics is \(\sum_{D/h<b\le D}(\log b)/b=\log h+O(u^{-1/2}X^o)\) since \(D/h\ge u\). Aggregating the actual \(h,m\) divisor-harmonic bound \(\sum_{m≤u}m^{-1}\sum_{h\mid m}|c_h(Q)|\ll X^o\) costs \(X^{.49066+o}\), original-fee-small. The remaining exact extra physical weight is
\[
 {\cal D}(Q)=\sum_{m\le u}\frac{\mu(m)}m\sum_{h\mid m}c_h(Q)\log h .
\]
For squarefree m, expand \(\log h=\sum_{p\mid h}\log p\); the remaining divisor sum is \(\sum_{h'\mid m/p}c_{h'}(Q)=(m/p)\mathbf1_{m/p\mid Q}\). Writing \(m=p s\), and expanding \(c_p(Q)\), this gives exactly
\[
 {\cal D}(Q)=
 \sum_{\substack{s\le u\\s\mid Q}}\mu(s)
     \sum_{\substack{p\le u/s,\ p\nmid s\\p\ {\rm prime}}}\frac{\log p}{p}
 +\sum_{\substack{s\le u\\s\mid Q}}\mu(s)\log s .
\]
The last log sum cancels the \(-\log s\) in C453's physical short weight, leaving precisely \({\cal F}(Q)\). No μ(b) sign or hypothetical occupation has been assigned to the remaining actual root sums.

**Complete original signed formula.** Let \(T_{\rm diag}\) be the entire actual moderate physical diagonal from C452, with true \(\mu(a)\log b\), \(ab\mid Q\), \(a,b>u,\ (a,b)=1,\ ab\le E\). Its square trim can be restored only at its previously measured fee, since each physical row has \(X^o\) actual divisor weight. Let \(R_{\rm short}\) be the full original \(ab>E\) outside from C451 with its unaltered \(K_{\mathfrak m}\), powers and EVERY original k. With C453 already recomposed,
\[
 I_n=
  \sum_k W\,{\cal F}(Q)
 + T_{\rm diag}
 + \sum_k W\!\!\sum_{\substack{u<b\le D,\ b\mid Q\\b\ {\rm prime}}}
          (\log b)K_b(Q)
 +\Re R_{\rm short}
 +o(\lambda C_n L).
\]
Restoring the literal square-trimmed k in the displayed physical weights is valid by their pointwise \(X^o\) bound, not by applying a second fee to short-free. Both previous original major terms and the ENTIRE moderate projection have now been recomposed. No separate \(M_w S_n\), \(H_d\) or C2 zero-edge term can be added to this identity. For example \({\cal F}(Q)\) is positive when Q has no prime factor ≤u. When its true squarefree small radical is one prime r, \({\cal F}\) is the exact nonnegative difference of two prime harmonic ranges (plus the true exclusion of r where applicable); no general sign follows on arbitrary crossing Q.

**Exact independent literal high-guard consequence, without taking an AP estimate on its U.** If one instead defines \(U_*\) with exactly the original real C_* indicator, all of C451's output inversion and C452's bounds applied to this subset remain valid; the proper powers at actual Q vanish (squarefree). Its OWN original output-principal major formula is pointwise in literal receivers: use \(|U_*|\ll M L\), \(|E_Z|\ll q\sqrt Y X^{o(1)}(1+|\beta|)\) on q≤D and the true arc measure to bound the full actual error by \(D^3 T^2 X^{o(1)}=X^{.41240+o(1)}\). Do not import C442's unguarded ordinary prime distribution onto C_*. Thus the whole same major recomposition also holds for its matching true \(W_*=W\mathbf1_{\mathcal C_*}\), independently of the unguarded H identity. On these real Q, all factors exceed \(N>D>u\), so no b≤D divides Q; the moderate case is \(ab\le E<Q\) and has at least two prime factors, hence cannot divide the actual high Q which has at most two prime factors. Precisely both actual moderate diagonal and actual marked \(K_b\) term therefore vanish there. The exact restricted result is
\[
 I_{n,*} =
 \left[\log(E/D)+\sum_{p\le u}\frac{\log p}{p}\right]\sum_{k\in\mathcal C_*}W
    + \Re R_{\rm short,*}+o(\lambda C_n L).
\]
The bracket is \(.84370 L+O(1)\), not interchangeable with that approximation in an original-fee computation. The statement can be used only with this true high receiver and its own remaining entire short-free contribution; it does not provide occupation \(\sum W\) or the one-sided remainder. The original unrestricted \(I_n\) and this restricted \(I_{n,*}\) are not additive proof credit. Actual same-offset threshold unproved, no witness, no Π₁ change. **55/100 (+0).**

## C2: exact sharp outside kernel and genuine small real shifts

Keep D₁=floor X^.13740, T=X^.00010, Y=M², W_k=w(k/M)Θ(n+k), actual Q=n+k², and original Z(m)=v(m/Y)Θ(m). Write
    m_M = (2T/Y) Σ_{q≤D₁}φ(q)       (the actual disjoint major-arc measure),
    B_T(h)=sin(2π T h/Y)/(π h),     B_T(0)=2T/Y,
    S_D(h)=Σ_{q≤D₁}c_q(h).
The α integrals with all literal sharp holes are exact:
    K_out(h)=1_{h=0}−B_T(h) S_D(h).
Thus
    R_out=(1−m_M) I_n − Σ_k W_k Σ_{m≠Q} v(m/Y)Θ(m) B_T(m−Q) S_D(m−Q).    (454.1)
No virtual prime or lifted m is a witness; the only genuine diagonal is m=Q. This is the exact real-space chart of C453's entire paired-zero corridor plus boundary sum.

For h≠0 use the signed Ramanujan divisor identity S_D(h)=Σ_{e|h,e≤D₁} e M(D₁/e), with ordinary Mertens M on the right. In particular |S_D(h)|≤D₁ τ(|h|) trivially. Since |B_T(h)|≤2T/Y, all genuine near off-diagonals 0<|m−Q|≤H=X^.91240 together cost
    M H D₁ T/Y·X^o = X^.52489+o = o(λ C_n L).
Here m is literally an actual prime in the real output support; counting all candidate integers only upper-bounds this piece. No diagonal m=Q is included or assumed sparse.

## Whole true far off-diagonal is exactly the old CRT sign

On |m−Q|>H use the actual e|m−Q excursion in the Ramanujan identity. If (e,Q)>1 then no actual m in the output prime support is congruent to Q mod e, since m≫Y>D₁. Otherwise actual #384 prime progression prefix replaces the true weighted sum on this progression by the exact 1/φ(e) continuous integral, with error O(M X^o · TV(v(·/Y)B_T(·−Q)1_{|·−Q|>H})). Its total variation and supremum are O((T/Y)X^o) uniformly: in the scaled variable u=T(y−Q)/Y, sinc is smooth at zero and its total variation on |u|≲T is O(log(2+T)); the two actual cutoff jumps satisfy the same O(T/Y) bound. This works with the real sharp |h| cut, and does not assume any prime density on the separate original P. Summing the actual e M(D₁/e) weights trivially ≤D₁² X^o, and the physical W_k over O(M) rows, costs
    M·M·(T/Y)D₁² X^o = X^.27490+o .
So the entire actual far return in (454.1) is
    Σ_k W_k C_Q J_H(Q) + o(λ C_n L),
    C_Q=Σ_{e≤D₁,(e,Q)=1} e M(D₁/e)/φ(e),
    J_H(Q)=∫_{|y−Q|>H} v(y/Y) B_T(y−Q)dy .
The complete coefficient is EXACTLY
    C_Q = Σ_{q≤D₁} μ(q)c_q(Q)/φ(q).
Indeed for each q the complete mean over unit u mod q of c_q(u−Q) can first be written as Σ_{e|q,(e,Q)=1} e μ(q/e)/φ(e), since the actual class Q mod e has fraction 1/φ(e) of q-units; secondly the reduced-numerator expression yields μ(q)c_q(Q)/φ(q). This correctness includes all nonsquarefree q and genuine nonunit facts. Sum the same q, not a changed center. Also |C_Q|≪X^o by the Ramanujan harmonic bound. Full continuous J without the |h| cut equals v(Q/Y)=1 up to an arbitrarily small power by the exact symmetric sinc representation and the smooth β tail. The removed piece is O(H T/Y)=X^−.13752. Weighted on all true rows the latter costs X^.38749+o below fee.

Therefore the ACTUAL off-diagonal outside in (454.1) is the negative of the whole old rational major to fee, and it is supplied by actual far shifts |m−Q|>H:
    R_out=(1−m_M) I_n − (M_w S_n+H_d) + o(λ C_n L).
Since m_M I_n≪X^−.25011+o trivially, this is exact conservation to fee, not an independent sign estimate. On the separately restricted common true high C_* the same result is explicit rank-blind far return −(Σ_{q≤D₁} μ²(q)/φ(q)) Σ_{C_*}W_k, with all real same-offset prime hits on the diagonal; no assumed positive guard population.

## What this falsifies and what it does not

Any proof using only the sharp-edge or physical off-center output contribution, even the ENTIRE genuine physical off-diagonal band, can recover just the already-known signed rational center here; it cannot force I_n>0. Indeed a synthetic erasure of output Θ at true witness Q(k) retains all individual GRH-scale output-prefix tolerances and the same far CRT coefficient to fee, while changing the actual diagonal by its whole mass. This is a diagnostic about sufficient data, never a new arithmetic with actual prime labels. C453's *spectral* near-resonant zero corridor need not coincide termwise with this *physical* h corridor; a genuine coupled estimate using the whole actual phase may still access the diagonal. Do not subtract the now-evaluated off-diagonal as an extra debit against C1's alternative moderate/short-free split. Original same-k target and C399 Π₁ untouched; C55/100 (+0), no whole signed lower. Signed C2.

## Audit

C2 checked actual short/long h harmonic partition, real b|Q correction, exact log-Ramanujan identity, and separate true high-guard major bound. C1 checked sharp inverse physical kernel, real prime AP variation bound, near/far strict fees and synthetic-conservation scope. Remaining original sign and actual same-offset theorem unproved. **55/100 (+0).**
