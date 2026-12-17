# Factor Geometry pass 425: actual located occupation and near opposite-sign match fee

**Proof-obligation score: 55/100 (+0).** A real fixed-start band exceeds the requested plateau count in raw scale but does not satisfy its parity/largest-factor flags. Genuine close opposite effective-factor incidences can be removed at fee, leaving all far and cross-site signed competition unpaid. C134/C399/C418 remain open.

Signed independent work and crossover audits: **sun_xr_c1 and sun_xr_c2**. Parent C424: `5c8cecbdeeeb4d8418f699b90c43e8f314eb6a5e`.

## C1: a genuine fixed-start band above the numerical plateau count, without the required placement

Keep the original true n,P,Q,C_n and C422 \(S=\{z<p_1\le z^2,\ p_2\ge X^{.010}\}\). For \(b=.128\) put \(S_{\rm high}=\{k\in S:p_2\ge X^b\}\). Under #384,
\[
 |S_{\rm high}|<1.761\cdot10^{-5}C_n,\qquad
 \sum_{S_{\rm high}}\log p_1<1.155\cdot10^{-11}LC_n. \tag{425.1}
\]
With the exact same-S C423 lower and C424 actual high-arity cap, this yields
\[
 |\{k\in S:p_2<X^{.128},\ 3\le\omega(Q)\le29\}|>1.16\cdot10^{-7}C_n,\qquad
 \sum_{\{k\in S:p_2<X^{.128},\ 3\le\omega(Q)\le29\}}\log p_1>7.5\cdot10^{-14}LC_n. \tag{425.2}
\]
The set has enough **actual sites in scale** to exceed the numerical \(1.11\cdot10^{-7}C_n\) C420 plateau target, but is NOT the actual negative plateau. It may include odds, rank four and incorrect largest q. Within this band any genuine plateau would require \(q\ge\sqrt Q/p_2\gg X^{.39701}\), not a conclusion about actual factors. No negative mass is credited.

**True marked sieve with unequal cutoff.** Force each genuine p in \((z,z^2]\) at its real roots (at most two). On actual S_{\rm high}, Q/p has no prime below \(X^b\), while P really is prime. Keep the physical arithmetic progression \(k=b_p+pt\); upper-sieve the P polynomial through \(w_p=X^{\beta_p}\) and the suffix through \(X^b\), with \(D_p=w_p\), \(\beta_p=(.52490-\log_X p)/2\). True P, original squarefreeness and collision mask remain at the receivers; a nonnegative upper alone relaxes them. Omit the named p in this upper, costing relative \(1+o(1)\). Below the smaller threshold the exact union density is \((1+\nu_\ell)/\ell\), and above it through \(w_p\) it is \(1/\ell\). This uses the actual P-unit quadratic root count \(\nu_\ell\), not a count for a surrogate. Exact Selberg inverse and CRT rounding as in A414 give summed cost \(X^{.52490+o}\) since \((D_p)^2=X^{.52490}/p\) and the true p-root harmonic is bounded. The full Euler factor (reciprocal to the untruncated index sum) is
\[
 \prod_{\ell}(1-g_\ell)
 =\frac{e^{-\gamma}\delta G_z}{\beta_p b L}(1+o(1))
\]
by the true split harmonic and Mertens, with \(G_z\) the original P-unit z-product. The independent Euler inclusions below concern only Selberg **indices**, not physical prime occurrences.

**Exact anisotropic denominator and explicit bound.** In the exact divisor denominator \(G_p(D_p)\), normalize the complete coefficients, and let \(Z=\log d/(\beta_p L)\) be the sum of independent prime-index increments. The Bernoulli probability at \(\ell\) is \(g_\ell\), from odds \(g_\ell/(1-g_\ell)\). Put \(r=b/\beta_p\). For fixed \(s\ge0\) the Laplace transform tends, uniformly at the real marked p, to
\[
 \exp\!\left[\int_0^1\frac{e^{-sv}-1}{v}\,dv+
               \int_0^r\frac{e^{-sv}-1}{v}\,dv\right].
\]
Indeed expand the logarithm; the square errors vanish by domination of \(\sum g_\ell^2\) and the small increments at fixed primes. Apply the uniform #384 harmonic law on polynomial ranges with lower exponent \(\epsilon>0\), then let \(\epsilon\downarrow0\); the lower range costs \(O_s(\epsilon)\) by bounded densities and Mertens. Bad primes dividing \(n(n+1)\) above \(X^\epsilon\) have total \(o(1)\). This is the transform of \(Z_1+r Z_2\) with independent common density \(e^{-\gamma}\rho\), the same Dickman law proved in A414 by its differential integral. The retained mass \(\Pr(Z\le1)\) thus differs by \(o(1)\) uniformly from the corresponding limiting probability. For uniformity approximate continuous functions of \(e^{-Z}\) by polynomials using the integer transforms; the limiting family, for r in its fixed compact subinterval of (0,1), has uniformly bounded densities and no mass spike at one. There is no replacement of the actual p-dependent r by a common constant.

Since the first Dickman argument is \(\le1\) below this triangle, its density is exactly \(e^{-\gamma}\). The retained mass is therefore \(e^{-2\gamma}C(r)/r+o(1)\), where
\[
 C(r)=r\int_0^{1/r}(1-rv)\rho(v)\,dv.
\]
For \(v\ge1\) the Dickman equation \(\rho'(v)=-\rho(v-1)/v\) and \(\rho\le1\) give \(\rho(v)\ge1-\log v\); on \(0\le v\le1\) it equals 1. Integrating this lower bound gives
\[
 C(r)\ge \tfrac54+\tfrac12\log r-r+\tfrac14r^2
\]
whose derivative is \((1-r)^2/(2r)>0\). Here \(r\ge .128/.26245>.48771194\), so the lower evaluated at the left edge exceeds .4627386. This proof includes the portion \(v>2\) without using the exact one-delay formula outside its range.

Combining the cut index denominator with its actual complete Euler factor gives per real root the normalized count coefficient \(e^{\gamma}\delta/(\beta_p^2 C(r))\) times its marked harmonic \(1/p\). This algebra uses \(r=b/\beta_p\), and the reference row length and normalization are \(I G_z\) exactly as in C423, with only its fixed allowed tolerance. The count and log-weighted marked harmonic limits are \(\log2\) and \(\delta\). At \(\beta_p\ge.26244954545\), the respective upper constants are \(1.760585\cdot10^{-5}+o(1)\) and \(1.154540\cdot10^{-11}+o(1)\), giving (425.1) with strict slack. Only rounded physical errors are claimed at original fee, not a numerical main uncertainty.

Since every actual rank-two site in S lies in \(S_{\rm high}\), subtract its genuine whole upper (425.1) from the C423 exact full S lower, then subtract at most the C424 entire genuine ≥30 tail. Those two removals can overlap; subtracting both upper bounds still gives a valid lower, without double spending a credit on another signed ledger. This proves (425.2) with count and weight on the same named actual receiver. No claim of even parity, favorable W, actual occupancy at the needed q or whole signed C399/C418/C134 proof gate. **55/100 (+0).**

## C2: original-scope same-site near-sign result

Let H_ε consist of the true wide incidences in C424 which have some opposite-sign live mate at the SAME actual k and whose true complementary labels satisfy |log(G_+/G_−)|≤ε, where 0<ε≤1/10. All endpoints are actual factors of the same squarefree Q(k). Uniformly under the original setup, the summed absolute weights of the true incidences in H_ε satisfy
    Σ_{H_ε} |2μ(G)Ψ| ≪ X^o (M ε + X^.420015).                    (425.1)
In particular any ε≤X^(−.00002−ξ) for fixed ξ>0 pays o(λ C_n); e.g. ε=X^−.000028 gives .524982 round/main exponent before o(1). Removing these endpoints from (424.1) costs that fee once only. No signed information on farther or cross-k competition is supplied by (425.1).

**The literal factor change.** At the same k let U=Q/(a q), so G=U/f. An actual positive sign means f=ℓ is one true prime; an actual negative sign means f=1 or f is a genuine pair. The f=1 comparison is farther by at least log p₃≥.010L. If the genuine pair contains ℓ, the same lower separation comes from the other actual prime. Thus the near opposite labels necessarily have f_+=ℓ and f_−=m=ℓ₁ℓ₂ disjoint, with three true distinct primes in U, m≥p₃², and |log(ℓ/m)|≤ε. Positive ℓ is prime, while m is composite, hence ℓ≠m. A true pair is live, so h≥8 by C421; therefore the actual remaining g=U/(mℓ) has at least two genuine prime factors, and g≥p₃².

**Physical mark bound in the original corridor.** The true q≥√Q/(a p₃) gives mℓ≤√Q·p₃/g≤√Q/p₃, because Q=a q g mℓ exactly. Near equality means ℓ≥m/2 and hence mℓ≥p₃⁴/2. Consequently p₃^5≤2√Q, i.e. p₃≤X^(κ_+/10+o), κ_+=1.05003. The actual tent aperture also gives m<√Q/q≤a p₃≤p₁ p₃². Because ℓ≤2m and p₁≤z², the literal three-prime mark d=mℓ is ≤X^(4κ_+/10+4δ+o) < X^.420015. None of its split primes divides n(n+1) on this original list. No bound on an unphysical divisor product is asked to supply the rounding.

**Actual sum with true prime labels before enlargement.** Each real pair marks its genuine d root with at most eight actual CRT classes; original P prime, Q and all selector flags are retained for it. Upper on those classes by O(M/d+1) after the marks are fixed. Each d admits at most three assignments of its true prime as ℓ, other labels then determined, so floor sum costs X^.420015+o. For each actual m, the nonzero integers ℓ with |log(ℓ/m)|≤ε are within O(εm), and there are O(ε m) such nonzero differences even if ε m<1. Only for a nonnegative upper enlarge the prime summation to those integers: its harmonic mass is O(ε). Summing reciprocal m over the two distinct possible prime labels ≤X^O(1) costs X^o even with harmonic widening. The tent weights are O(L) and each k has only Oδ(1) real labels. This gives (425.1), applying only to the physically selected opposite pair endpoints, not separately approximating a negative sum. The arrival of actual n or additional exact restrictions never spoils this positive upper.

The same conclusion holds for any specified family of candidate target prime labels E_m⊂[m/2,2m] with |E_m|≪ε m, if one retains all original arithmetic flags and tests ℓ∈E_m: the proof uses only comparability and this real cardinal bound. In particular a hypothetical transport choosing only one or subpower many nearby partners for each actual pair product cannot produce a material same-site signed return. Nested prime/pair choices are already excluded by comparable products for large X. This is an actual native obstruction to a sparse partner construction, not a counterexample or a loss among all possible complementary labels.

No new positive or negative bank on D, no use of a changed Π1, and overlapped C418 or C424 fee-small incidences are removed as a union, never double-spent. Whole wide W and original fixed-start signed fee remain open, C55/100 (+0). Verified C424 exact direct 5c8cecbdeeeb4d8418f699b90c43e8f314eb6a5e, sole +1/0 pass addition over C423 with matching pin/live c98f63988a3db781b376208c323020c7fedc67af.

## Audit

C2 checked C1's exact unequal index transform, integrated monotone lower, true equal-support count/weight subtraction and no parity assertion. C1 checked C2's disjoint true ℓ and pair, real h≥8, genuine packing .420015, endpoint/sparse fee and remaining far obligation. No second fee or favorable whole sign. **55/100 (+0).**
