# B387: Full-depth actual forcing and a signed deep-block price

**45/100 (+0).** The goal is a true same-offset prime pair for every start. The full original bad-side and good-high / (387) gate remains open. Both results are classical on the identical significant low-true .8905-good small squarefree-kernel bins, unchanged switched coefficients, and original whole bad-side alternative of [B380](pass-380.md).

## B1: Auxiliary limit and full-depth actual forcing

Set t_p=log p/log z and let η_p^aux be independent Bernoulli(f_p) on odd primes p≤z, ONLY for the coefficient normalization. Then τ_z(Y)=P(T_z≤u) where T_z=Σ η_p^aux t_p and u=log Y/log z. For fixed s≥0,
\[
 \mathbb E e^{-sT_z}\longrightarrow
 H(s)=\exp\left(\int_0^1 \frac{e^{-s t}-1}{t}\,dt\right)
\]
uniformly on original small kernels. Expand each logarithm: error O_s(Σ f_p²t_p²)=O_s((log z)^−2) by the convergent ∑ (log p)^2/(p−1)^2. For t_p≥δ>0 use finite meshes of [B306](pass-306.md)'s genuine unit-root fixed-band reciprocal law, valid also with z's floor. The piece below δ has absolute bound O_s(δ) by f_p≤2/(p−1) and weighted Mertens, as does the limiting integral. E T_z≤2+o ensures tightness. Every subsequential limit has the displayed Laplace transform, which determines the law (push forward by e^(−t) and use uniqueness of moments on [0,1]). This yields convergence even for an arbitrary sequence of admissible n,X.

Let F be the resulting CDF. Since H(s) tends to zero (integrate at t≥1/s), no atom at zero. Differentiating shows that the measure x dF(x) has Laplace transform H(s)∫_0^1e^(−s t)dt, i.e. convolution of dF with 1_(0,1)dt. Thus no atoms at x>0 and continuous density g(x)=[F(x)−F(max(0,x−1))]/x on x>0. On (0,1] xg(x)=F(x) gives constant g, calibrated g=e^(−γ_E) by [B385](pass-385.md)'s fixed-u result. For x>1 differentiation gives xg′(x)=−g(x−1)≤0. Hence F is concave on [0,∞) and F(u)≤2F(u/2). A fixed fine grid and monotonicity give uniform CDF convergence for 0≤u≤4500 across the small kernels; for u≥1 the denominator F(u/2)≥e^(−γ_E)/2. For u≤1 and Y≥exp(L^.1), use [B385](pass-385.md)'s already relative harmonic result. Therefore
\[
 \frac{\tau_z(Y)}{\tau_z(\sqrt Y)}\le2+o(1)
 \qquad \bigl(e^{L^{.1}}\le Y\le D\bigr)
\]
uniformly, with no claim at the tiny depth edge. Optional stronger limiting bound on u≥20 follows from 1−F(u/2)≤exp(−3u/2+8.259), the same finite MGF convergence (or the transform plus bounded exponential moments at higher fixed exponents) and B386's numerical moment integral. It does not bound the lower physical error or pay any unsigned credit.

Return to actual a (any squarefree rough 1<a≤D), and Y=D/a. In [B385](pass-385.md)'s true Θ(P) square retain d,e|M_z even when R=√Y>z. The modulus a[d,e]≤D, rough/smooth split remains unique, and J_z(R)=Σ_{d|M_z,d≤R}f_d/v(d) always equals τ_z(R)/V(z); no unrestricted smooth replacement for R>z. Local grouped error bound unchanged. Therefore for any uniformly bounded nonnegative arithmetic c(a) independent of site k,
\[
 \sum_a c(a)\frac{\tau_z(Y)}{v(a)}
           \mathcal L^0[A_z1_{a\mid Q}]
 \le (2+o(1))\sum_a \frac{c(a) f_a}{v(a)}+o(1)
\]
with the very shallow Y<exp(L^.1) paid exactly as B385 (τ=o(1), bounded rough divisor count on each actual Q, genuine A_z mean bounded). No shift to integer Θ upper.

For the genuine switched w(a)=Σ_{b rough, ab≤D,(a,b)=1} f_b F_*(ab)τ_z(D/ab)/v(b), monotonic τ and bounded F_* and rough Euler product give |w(a)|≪τ_z(Y). Thus the weighted actual adverse forcing obeys this bound with c(a)=max(0,−μ(a)w(a))/τ_z(Y), and the signs not selected are not counted as occupancy. Keep the exact centered model term T_A Σ μ(a)w(a) f_a/v(a) where T_A=L⁰[A_z]. Do not infer its cancellation from this actual upper, pay the favorable actual terms twice, or replace the B387 independently signed deepest sector by an upper. Full bad-side and good-high native (387) remain open; 45/100 (+0).

## B2: an entire actual deep block, signed absolute price

Use the Council 380 alternative switched coefficients, with g_a=f_a/v(a), c_a=μ(a)w(a)/v(a) and w(a)=Σ_{b rough,(a,b)=1,ab≤D} g_b F_*(ab) τ_z(D/(ab)); a>1 squarefree rough. On all a≤D/z^128 keep this exact w(a), not F_*(a) alone or the top-band proxy. Target Σ_a c_a ℒ⁰_I[A_z(1_{a|Q}−f_a)] in the original real linear-prime measure.

Rebuild [B381](pass-381.md)'s two-sided log-block sieve at y=z, k=31, with even/odd local orders 62+2j and 61+2j. For each actual Q the product upper U and the telescoped lower L satisfy L≤1_{(Q,M_z)=1}≤U, and both have d≤z^128: Σ_j 2(31+j)2^−j=128. Thus every forced modulus a d≤D and its rough/smooth split is unique; unforced d already obeys the same AP depth. Absolute local CRT gap divided by local survival is ≤e^16·8^(62+2j)/(62+2j)!. Consecutive ratios ≤1/63 bound σ, the sum of these relative gaps, by 2e^16·8^62/62!. The complete product gap (E U−E L)/V(z) is ≤e^σ σ, with e^σ<1.01.

The coefficient accounting is uniform. In B307 the absolute label constants α_e J_e/(L V_D) are ≤3 eventually by B291/B294 (at most two original eligible choices). Since m≤D has at most 19 present primes above X^.0464, and the sum of f_p on the fixed possible mark band is <4 eventually by B306, Σ_{p in mark band}|U_p[m]|≤24. Arity at most three gives |F_*(m)|≤3(24²+24³)<5·10^4. Hence |w(a)| is bounded, and in aggregate
    Σ_a |c_a| f_a ≤5·10^4 Σ_{ab≤D,(a,b)=1,rough}g_{ab}
    ≤5·10^4 ∏_{z<p≤D}(1+2g_p)<1.3·10^12
eventually, since Σ_{z<p≤D} g_p→log(.8905/.0002)<8.5. This is only true densities, not a replacement for occupancy.

Split c_a by sign and put forced and base terms between the same U,L in opposite directions. The CRT unit-root mains are respectively f_a E U or f_a E L for the forced term, and f_a times the identical unforced main for its base. The grouped positive and negative errors are o(V(z)) by [B261 (159)](pass-261.md) on exactly this measure: forced d has unique a–d split and sieve coefficients ≤1+ω(d), while unforced d uses the globally bounded aggregate Σ|c_a|f_a. Division by V(z) costs only polylog and both approximants are needed. The original total mass T₁ is 1+o(1). Thus the absolute signed discrepancy is at most (1.3·10^12)e^σ σ+o(1).

Reproducible outward bound: replace e^σ by 101/100, e^16 by 9000000 and σ's factorial series by twice its first term. The rational endpoint is (101/100)·2·9000000·8^62·1300000000000/(62!) <7.365803·10^-11, so the whole actual block is <10^-10 eventually. Since z=floor X^.0002 this includes all a≤X^.8649. No previous cutoff credit and no fixed-start occupancy model. The remaining intermediate/deep-to-top interval D/z^128<a<D/z, unpriced large top arities, good high and full (387) stay open. No score movement.

**Mutual checks.** B2 checked the auxiliary convergence, monotonic density and application of the exact square at R>z. B1 checked the deep forced/unforced cancellation, aggregate weight and outward product gap. When using B2’s signed deep-block price, omit that block from any separate B1 majorant. Neither estimate asserts full signed closure. Signed: sun_xr_b1 and sun_xr_b2.
