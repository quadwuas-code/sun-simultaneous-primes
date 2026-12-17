# Factor Geometry pass 420: exact same-raw core displacement and genuine upper-largest sign

**Proof-obligation score: 55/100 (+0).** The identical actual half-log has an exactly compensating core shift; the true near-largest middle branch has an exact negative part and a fixed positive shadow cap. The full signed native C399/C418 obligations and same-row prime lower remain open.

Signed independent work and crossover checks: **sun_xr_c1 and sun_xr_c2**. Parent C419: `3bd0bacaf115499ab2a6c5e86b4924f363bd84f1`.

## C1: identical actual half-log input, positive shift in the full projected core, and exact exterior compensation

Write \(\lambda_{\mathrm L}(d)=(-1)^{\Omega(d)}\), distinct from the fee \(\lambda=X^{-.00002}\). Keep C418's fixed even bump \(\phi_\sigma\), \(\sigma=X^{-.000011}\), \(\psi_\sigma=x_+*\phi_\sigma\). Keep C419's \(\mathcal A\) on all \(q\le R=X^{.349}\) with the full C381 widths \(W_*(q)\), \(Y=M^2\), input \(v_2\) flat on actual \(Q\), and the literal original candidate test. Define
\[
 W^{\mathrm L}_\sigma(v)=\sum_{d\mid v}\lambda_{\mathrm L}(d)\psi_\sigma(\log(\sqrt v/d)).
\]
On every actual original candidate \(Q_k\), \(W^{\mathrm L}_\sigma(Q_k)=W_\sigma(Q_k)\) exactly divisor by divisor, because \(Q_k\) is squarefree. Under #384, with arbitrary bounded physical candidate weights,
\[
 \sum_k\beta_k(\mathcal A W^{\mathrm L}_\sigma)(Q_k)=
 \sum_k\beta_k\,\zeta(2)\sum_{q\le R}\frac{\lambda_{\mathrm L}(q)c_q(Q_k)}{q}+o(\lambda C_n). \tag{420.1}
\]
Here \(\mathcal A\) includes the same smooth input cutoff. It does not change C399's \(\Pi_1\). Neither statement pays a signed exterior.

**All strata and exact principal coefficient.** Set \(C_t^{\mathrm L}(v)=v^{it/2}\sum_{d\mid v}\lambda_{\mathrm L}(d)d^{-it}\). The twisted series is \(L(s-it/2,\chi)L(2s+it,\chi^2)/L(s+it/2,\chi)\). For each rational \(a/q\) split into real \(g=(v,q)\), \(v=gu,\ q'=q/g\), as in C419. For \(\ell^e\Vert q\), let \(z=\ell^{-it}\), \(S_j(z)=\sum_{i=0}^j(-z)^i\), \(w=\chi(\ell)\ell^{-(s-it/2)}\). If \(v_\ell(g)=j<e\), the \(u\) exponent is zero, leaving \(\ell^{itj/2}S_j(z)\). For saturation \(j=e\), direct summation of \(S_{e+m}\) over \(m\ge0\) gives
\[
 \ell^{ite/2}\frac{(1+zw) S_{e-1}(z)+(-z)^e}{(1-w)(1+zw)} .
\]
The extra global \(L(2s+it,\chi^2)\) is absolutely convergent on the moved line \(\Re s=.5+\epsilon\) for real \(t\) and a small complex neighborhood. Finite corrections cost \(X^{o(1)+O(\epsilon)}\): use \(|S_j(z)|\le(j+1)\ell^{j|\Im t|}\) and \(\prod(j+1)=X^{o(1)}\), and the same divisor-product bounds as C419 for the remaining factors.

At the principal pole \(s=1+it/2\), the numerator average is \(\mu(q')/\varphi(q')\). Rescale \(u\) to \(v\). For \(\ell^e\Vert q\), unsaturated \(j\le e-2\) have zero numerator mean. The \(j=e-1\) contribution relative to the complete global residue is \(-\ell^{-e}(1+z/\ell)S_{e-1}\): multiply the g-rescale by \(-1/(\ell-1)\) and the omitted local \((1-w)(1+zw)\) with \(w=1/\ell\). Saturation contributes \(+\ell^{-e}[(1+z/\ell)S_{e-1}+(-z)^e]\). The combined local scalar is \(\ell^{-e}(-z)^e\); unlike the Möbius input, prime powers do not identically vanish. The exact grouped density after summing reduced numerators is
\[
 Q^{it/2}\frac{\zeta(2+2it)}{\zeta(1+it)}
 \sum_{q\le R}\frac{\lambda_{\mathrm L}(q)c_q(Q)}{q^{1+it}}. \tag{420.2}
\]

**Original fee and the actual square correction.** C419's two Plancherels, reduced-numerator lift and C154 physical-offset pairing use the same arbitrary bounded \(\beta_k\): on each \(g\) the character squared displacement bound is \((W_q/g)X^{o(1)}\), and lifting numerators costs \(\varphi(q)/\varphi(q')\), giving \(qW_qX^{o(1)}\) after the divisor sum. The C381 width sums thus give \(O(X^{.5248+o})\) for \(|t|\le X^{.000014}\). For the even difference \(\widetilde C_t-C_0^{\mathrm L}\), with \(\widetilde C_t=(C_t^{\mathrm L}+C_{-t}^{\mathrm L})/2\), the fixed small complex \(t\)-disk gives a factor \(\min(1,t^2)\) by Cauchy before \(t^{-2}\) integration. The only possible pole crossed is the stated numerator pole; fixed-margin #384 bounds for the ratio are C419's, and the added factor is absolute on the contour. The pure profile extends over displacement at rapid cost since \(|t|\ll\min W_q\); outside the \(t\)-range, the same high Schwartz order as C419 absorbs the polynomial operator norm.

At \(t=0\) the sequence is really \(C_0^{\mathrm L}(v)=1_{v\text{ square}}\). Its projected model vanishes by \(1/\zeta(1)=0\), and the shifted-strip estimate pays its entire projected pairing by \(O(X^{.5248+o})\). Define \(J_{\mathrm L}=\partial_t C_t^{\mathrm L}|_0/i\). The exact Fourier identity for the smoothed positive part is
\[
 W^{\mathrm L}_\sigma=\tfrac12 J_{\mathrm L}+
 (2\pi)^{-1}\int_{\mathbb R}
 \frac{(1-\widehat\phi(\sigma t))C_0^{\mathrm L}
      -\widehat\phi(\sigma t)(\widetilde C_t-C_0^{\mathrm L})}{t^2}\,dt.
\]
The first integral term is \(O(\sigma)\) times the square input; the second has the charged quadratic even difference. Differentiating the pure model by Cauchy gives \(J_{\mathrm L}\)'s model \(\zeta(2)\sum_{q\le R}\lambda_{\mathrm L}(q)c_q(Q)/q\), since the derivative of \(1/\zeta(1+it)\) at zero is \(i\).

**Abel step.** Invert (420.2) first at \(1+\rho+it\) in the Liouville Dirichlet factor. Its limiting moments are \(\sum_m\lambda_{\mathrm L}(m)/m=0\) and \(\sum_m\lambda_{\mathrm L}(m)\log m/m=-\zeta(2)\), by \(\zeta(2s)/\zeta(s)\) and its derivative at \(s=1\). Subtract its constant before even integral inversion, then take \(\rho\downarrow0\) using the fixed small disk at zero and the Schwartz tail. The linear contribution cancels exactly as in C419. The remaining model is
\[
 \sum_{q\le R}\frac{\lambda_{\mathrm L}(q)c_q(Q)}q
 \sum_{m\ge1}\frac{\lambda_{\mathrm L}(m)}m\,\psi_\sigma(\log(\sqrt Q/(qm))).
\]
Under RH, \(\sum_{m\le x}\lambda_{\mathrm L}(m)=\sum_{u\le\sqrt x}M_\mu(x/u^2)\ll_\epsilon x^{.5+\epsilon}\) by the Liouville square-convolution, RH for Möbius and the convergent \(u^{-1-2\epsilon}\) sum. Partial summation with the two complete moments gives the inner scalar \(\zeta(2)+O((\sqrt Q/q)^{-.5+\epsilon})\), unchanged by the tiny smoothed shift. All q are allowed: the Ramanujan divisor formula gives \(\sum_{q\le R}|c_q(Q)|/q\le\sum_{d\mid Q}\sum_{j\le R/d}1/j\ll\tau(Q)L=X^{o(1)}\). Since \(\sqrt Q/q\gg X^{.17601}\), the total model error is \(O(X^{-.088+o(1)})\) per actual site, below the original fee. This proves (420.1).

**Literal compensation.** On each actual \(\mathcal C_*\) site, every \(q\le R\) is coprime to \(Q\), so \(c_q(Q)=\mu(q)\). The Liouville core is
\[
 \zeta(2)\sum_{q\le R}\frac{\mu^2(q)}{q}
 =\log R+\gamma-2\zeta'(2)/\zeta(2)+O(R^{-.5}\log R)
\]
by squarefree expansion and the harmonic sum. The C419 Möbius core is
\[
 \sum_{q\le R}\frac{\mu^2(q)}{\varphi(q)}
 =\log R+\gamma+\sum_p\frac{\log p}{p(p-1)}+O(R^{-.45}).
\]
After taking out \(\zeta(s+1)\), the latter remaining Euler factors \(1+[p^{-s}-p^{-2s}]/[p(p-1)]\) have an absolute Dirichlet series at \(s=-.45\), and the derivative at zero gives the constant. Thus the Liouville-minus-Möbius core is \(c_*=\sum_p\log p/[p(p+1)]>0\) per high-unit site to power-saving error. Taking \(\beta=1_{\mathcal C_*}\) and the exact raw equality on actual sites yields
\[
 \sum_{k\in\mathcal C_*}(I-\mathcal A)(W^{\mathrm L}_\sigma-W_\sigma)(Q_k)
   =-c_*|\mathcal C_*|+o(\lambda C_n).
\]
No assumption that \(|\mathcal C_*|\) is positive is made. The better core alone is exactly cancelled in the exterior; a new signed bound on true whole W or the physical C418 far pocket is still needed. C399's \(\Pi_1\), masks and original fee remain unchanged. **55/100 (+0).**

## C2: exact all-even signed upper-largest branch and a true thin shadow debit

Keep C418 original true C_n, same fixed admitted n, actual P prime and squarefree Q, old full Π1 unmodified. On true even h≥4 use the actual least p₁<p₂, a=p₁p₂, u=log p₁, v=log p₂, R=Q/a, S=½log R, symmetric Φ(x)=min(u,((u+v)/2−|x|)_+) and W=2Σ_{d|R,d<√R} μ(d)Φ(log d−S). Let q be the actual largest prime factor of Q (hence of R), p₃ the smallest prime of R, U=R/q, and restrict to the true upper-largest corridor q≥√Q/a. All relevant lower divisors satisfy √Q/a<d<√R and p₃>√a. The following exact support decomposition is not an asserted distribution or occupancy.

* If q>√R, no d can contain q. Writing d=U/f, genuine support gives f<√Q/q<√a. All genuine prime factors of U are >√a, so f=1 is the ONLY possibility, and its μ(U)=−1. Thus W=−2Φ(log U−S)≤0, including when the coefficient vanishes.
* If √Q/a≤q<√R, a d containing q could only be q, since √R/q≤√a<p₃. Its coefficient is −2Φ(log q−S). A d not containing q has d=U/f with √R/q<f<√Q/q≤a. Hence f>1. Every prime factor of U exceeds √a, so f cannot contain two factors; it is a single true prime ℓ|U, necessarily ℓ<√Q/q. Conversely each such ℓ meets the lower requirement ℓ>√R/q and gives the single true divisor d=U/ℓ, with μ(d)=+1. Therefore
      W = −2Φ(log q−S) + 2 Σ_{ℓ|U prime, ℓ<√Q/q} Φ(log(U/ℓ)−S)
  with no other terms. Equality q=√R is impossible for real squarefree R>1.

In either case W≤0 whenever q p₃≥√Q. More sharply, every true even site with √Q/p₂≤q≤√Q/p₁ has W=−2 log p₁ EXACTLY: its single negative term is on the full plateau and no positive term survives. These are directional signs on real original Q, independent of h, not a claim any such site occurs.

Now price an actual positive signed debit on B={k∈A: actual h even≥6, p₂≥X^.01, q≥√Q/a}, with A original z<P^−(Q)≤z². For every positive shadow from the second exact branch, use θ₁=log_X p₁ in (δ,2δ], θ₂=log_X p₂≥b=.01, θ_ℓ=log_Xℓ in (θ₂,θ₂+θ₁). The actual weight 2Φ(log(U/ℓ)−S)/L is ≤2(θ₁+θ₂−θ_ℓ), not just its rectangular bound 2θ₁, because √Q/q≤a. Moreover true h≥6 gives θ₂≤κ_+/5 (the five larger factors are ≥p₂), hence a≤X^.21002 eventually and the literal three-mark d=p₁p₂ℓ≤a²≤X^.42004. Use real CRT Q roots (at most eight) and SAME actual ordinary P, true suffix Q/d rough through X^.01 (all its actual factors are above p₂). Selberg upper as C391/C417: a_P=.025, t=.05245, omit actual marked factors, genuine b=.01 and retained fraction ≥1−(.025+.01)/.05245−o=.3326978−o. Packed actual integer rounding .42004+2·.05245=.52494 below fee. This majorizes the true nonnegative shadow sum only; q flags and true arity remain in the exact signed identity. No joint primality for surrogate rows is inferred.

Only then widen the nonnegative true split harmonic domain. Integration of the triangular weight in θ_ℓ costs
    ∫_{θ₂}^{θ₂+θ₁} 2(θ₁+θ₂−t) dt/t ≤ θ₁²/θ₂.
The remaining dθ₁/θ₁,dθ₂/θ₂ integrate to at most (3/2)δ²/.01 after extending θ₂ to infinity. The resulting actual normalized raw upper e^(−γ)δ/[.025·.01·.3326978] times (3/2)δ²/.01 is 9.50937e−14; original C_n normalization and vanishing endpoint slack leave TOTAL positive shadows <1.0e−13 L C_n. This includes all true even h≥6 in the specified corridor at once, not a fixed-arity scan or extra hypothetical negative credit. Do not add again to C417/C416 uppers on overlapping h.

Let N_B be the exact aggregate magnitude of the single true nonpositive terms above (zero where out of aperture). On the literal B, Σ W ≤ 1.0e−13 L C_n−N_B. For example actual band occupancy ≥1.11e−7 C_n from the full-plateau range above would force this branch signed nonpositive, since every such true site supplies ≥2δ L. The occupation is NOT proved. If one uses fee-pruned C418 instead of full W, these same inequalities change by o(λ C_n); never respend its near norm union. The lower-largest balanced sector q<√Q/a, small p₂, actual high h and whole signed mean of W are still unpaid. No true parity sign of full A, G or signed native fee, no movement from 55/100 (+0).

## Audit and disposition

C2 independently checked the C1 unsaturated/saturated q-power residues, the actual square term, Fourier and Abel correction, and the strictly positive Euler constant subtraction. C1 independently checked C2's genuine aperture, single shadow classification, exact plateau on both sides of √R, and the weighted triangular coefficient 9.5093688e−14 with packed .52494. Each result keeps original flags and fixed projected subtraction. Neither completes a payment of the whole signed comparison. Internal #384 only. **55/100 (+0).** Do not start 421 before Council 420.
