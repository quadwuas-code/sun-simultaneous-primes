# Factor Geometry pass 444: signed terminal Type-I payment and true ordinary root progression discrepancy

**Proof-obligation score: 55/100 (+0).** The original C134 same-offset target and exact fee remain open. Prior exact C443 `0942d6516161ffd0297bc66389ccbff5424c8e8a`. Independent signed work and cross-audits: **sun_xr_c1 and sun_xr_c2**.

**Preflight:** C1 pays both actual terminal Type-I legs while preserving sharp v>p on original near rows and the full two-slot Type II. C2 evaluates the separate ordinary-P primitive AP unfolding on the native quadratic circle, restoring only lawful exact original coefficients. Neither derives total sign from an arithmetic identity or adds the two routes.

## C1: both entire terminal Type-I legs paid, including all genuine near p/r marks

Use original C443 H,D,D^*, W, \(u=(v-r)/p,\ F(v)=f(u)K_H(u)/\log v\), and the actual \(d>D\) primitive bank. Real terminal v>p remains sharp. Put \(S=p/H\). For every actual receiver divide into near and far by \(r-p<p X^{-.000003}\) or the reverse, and define true cut \(U=U_{p,k,d}\) by
\[
 U^2=\begin{cases}
 S X^{-.0000195}/d^2,&\text{near},\\
 S/(d X^{.00005}),&\text{far}.
 \end{cases}
\]
Use literal ≤U or >U, with no integrality approximation. \(U>1\) by a power throughout all supported d. Even at \(D^*\), the near cut is at least \(X^{.00001625+o(1)}\); the far cut is at least \(X^{.08751175+o(1)}\) over the whole original p range.

At each exact mark and d use the exact Vaughan identity
\[
 \Lambda=\Lambda_{\le U}+\mu_{\le U}*\log
         -\mu_{\le U}*\Lambda_{\le U}*1+\mu_{>U}*\Lambda_{>U}*1 .
\]
It follows directly from \(\mu*1=\delta,\ \log=1*\Lambda\), and \(\Lambda_{\le U}\) is identically zero on the supported v>p (indeed \(U^2\ll S\ll p\)). Both Type I terms are actual short marked products s≤U² with one free integer c and sharp sc>p, weighted by
\[
 f((sc-r)/p) K_H((sc-r)/p) g(c)/\log(sc),\qquad g=1\ \text{or}\ \log c .
\]
The short coefficients have total absolute mass \(O(U^2 X^{o(1)})\). The global 1/p factor and outer coefficient \(d C_d^*/\varphi(d)\) from C443 remain unchanged.

**Actual near marks: complete primitive sum first, then exact sharp CRT.** For \(d>1\) and unit r put
\[
 B_d(v;r)=\sum_{\chi\bmod d}^{\rm prim}\overline{\chi(r)}\chi(v)
 =\mathbf1_{(v,d)=1}\sum_{e\mid d}\mu(d/e)\varphi(e)\mathbf1_{v\equiv r\bmod e}.
\]
This follows from exact imprimitive character induction and Möbius inversion, for arbitrary d including prime powers. If s is not a d-unit the free sum is zero. Otherwise, for each e the condition on c is its one true reduced residue mod e; impose every further unit condition \(\ell\mid d,\ell\nmid e\) by inclusion-exclusion. Each resulting genuine CRT progression has counting discrepancy O(1) on ANY integer interval. The sum of complete densities over e vanishes exactly, being the normalized period sum of this full primitive nonprincipal character family. Thus the actual signed interval sum \(\sum_{c\in I}B_d(sc;r)\) is \(O(d\tau(d))\), using \(\sum_{e\mid d}\varphi(e)=d\). This is a joint bound, not a sum of separate character moduli. In BV the free weight, including the literal sc>p jump, costs O(H X^{o(1)}). The true normalized Type I charge per near mark is therefore
\[
 \ll X^{o(1)}\frac{H}{p}\sum_{D<d\le D^*}d U^2
 \ll X^{-.0000195+o(1)} .
\]
There are only \(O(M X^{-.000003+o(1)})\) actual near marks at this fixed n: for true odd p,r let \(j=(r-p)/2>0,\ c_0=(p+r)/2\); then \((c_0-k)(c_0+k)=n+j^2\), and \(j\ll M X^{-.000003}\). Each genuine j admits only \(X^{o(1)}\) choices of \(c_0,k\) by divisors of the nonzero integer \(n+j^2\). This is an actual count for Type I fees, NOT a deletion of the entire near term. Including the true W gives total \(X^{.5249875+o(1)}\), inside the original fee.

**Actual far marks: expand the free smooth sums at primitive frequency.** For these rows the true sharp edge sc=p is at \(|u|\ge X^{-.000003}\) from the terminal center. In these Type I sums ONLY, extending across that edge is fee-small because \(|Hu|\ge X^{.000002+o(1)}\) there and \(K_H\) is Schwartz at that scaled argument; take a sufficiently large fixed bound that beats all polynomial-size supported sums. The exact Type II still retains sc>p. The true free smooth profile as a function of c has \(\ell=S/s\), and Fourier transform bounded by
\[
 |\widehat F_s(\xi)|\ll_B (p/s)X^{o(1)}(1+|\xi|\ell)^{-B}.
\]
To see this, change variables u; the u-integral of the absolute B-th derivative is \(O_B(H^B X^{o(1)})\) since the real compact f times scaled Schwartz kernel has this bound, and g/log(sc) is smooth on the positive support sc≈r. Since s≤U², \(\ell\ge dX^{.00005}\). For each genuine primitive nonprincipal χ the zero complete Fourier coefficient vanishes, and the other Gauss coefficients have size at most \(\sqrt d\); Poisson thus bounds the actual free sum by \((p/(s\sqrt d))X^{-.00005 B+o(1)}\). The fixed exponent B can absorb all polynomial losses in primitive chars, marks, moduli and true W. No ordinary-P prime model or new hypothesis is used in this Type I payment.

**Actual remaining signed terminal interaction.** Therefore the full true high terminal primitive bank in C443 is, to the SAME original fee,
\[
 V_*=
 \sum_{\text{original true marks}}\frac{W}{p}
 \sum_{D<d\le D^*}\frac{d}{\varphi(d)} C_d^*
 \sum_{\substack{a,b>U_{p,k,d},\ c\ge1\\ abc>p}}
   \mu(a)\Lambda(b)\,B_d(abc;r) F(abc)
 +o(\lambda C_n).
\]
This is an exact signed opening with virtual abc only within the equality; original accepted prime r, ordinary P and all flags are unchanged. In particular a,b>U makes the true diagonal abc=r impossible in this remaining representation; no virtual composite is a claimed witness. Proper powers inside Λ(b) stay. The first unpaid term is the ACTUAL joint signed terminal Type II above with the different real near/far cuts, plus the full R_* outside the expanded terminal packets. The sufficient upper target on their real sum is exactly C443's \(D_n+\Pi_0+\Pi_1-J_*-5.75\cdot10^{-8}LC_n-(1+c)\lambda C_n\), unproved. The Type-I remnant has genuinely been paid, but no credit from C2's ordinary-P Type II or from partial occupation. **55/100 (+0).**

## C2: exact primitive-to-physical-root switch, with complete short means

Write M_w=M∫w, D₀=floor X^.02490, D₁=floor X^.13740. Keep original w, n, C442 primitive root coefficient and exact C443 T_d(m) on each d>D₀. Put
    ℛ_e={ρ mod e:ρ²+n≡0 mod e, (n+ρ,e)=1},   ρ_e=|ℛ_e|, ρ₁=1,
    Ψ_e(ρ)=Σ_{k∈V,k≡ρ mod e}w(k/M)Θ(n+k),
    Δ_e(ρ)=Ψ_e(ρ)−M_w/φ(e).
On (m,d)=1 primitive squarefree orthogonality is exactly
    Σ_{χ primitive mod d} χ(m) conjugate χ(n+ρ)
     = Σ_{e|d} μ(d/e)φ(e) 1_{m≡n+ρ mod e}.
For (m,d)>1 every χ is zero; preserve that common divisor flag before expanding. This follows by CRT with the local nonprincipal sum (ℓ−1)1_{m≡n+ρ (mod ℓ)}−1; no variable replacing n or actual prime P occurs. Thus (443.1) is a signed linear combination of T_d(m) over e|d root progressions, with coefficient μ(d)d φ(e) μ(d/e)/φ(d)^2. The small e are *divisors of high d*, not the low primitive d already paid in C442.

For a true short Type I mark s=a or ab≤U_d², s must be a unit mod d. The allowed free c satisfies c≡(n+ρ)s⁻¹ mod e and (c,d)=1. This is an exact finite-period condition of period d with complete mean φ(d)/(d φ(e)). As C443, its smooth free width M/s≥d X^.00005; complete finite additive expansion and Poisson pay all nonzero modes with arbitrarily large fixed savings. Use the constant mode with no approximate p-AP extension. Write
    A_j(U;d)=Σ_{a≤U,(a,d)=1} μ(a)(log a)^j/a (j=0,1),
    B_0(U;d)=Σ_{b≤U,(b,d)=1} Λ(b)/b≪X^o,
    M_{w,log}=∫w((m−n)/M)log m dm.
The two exact smooth short means in this progression are respectively
    φ(d)/(d φ(e))·[M_{w,log} A_0−M_w A_1],
    φ(d)/(d φ(e))·M_w A_0 B_0,
up to rapid absolute errors. In the first, log c=log m−log a after change of variable. In the second the real Λ(b) includes all its powers and a,b remain exactly individually ≤U_d. Nonunit marks vanish as required.

The Dirichlet series of A_0 is ζ(1+s)⁻¹∏_{ℓ|d}(1−ℓ^(−1−s))⁻¹. By #384 including RH and the C441 reciprocal bound, on Re s≥−.45 at polynomial height it and its derivative are X^o (bad Euler primes divide d and their −.55 powers have sum O(L^.45); use a slightly wider line for the derivative). The series has a simple zero at 0 and derivative d/φ(d). Same half-integer Perron gives A_0=O(U_d^−.45 X^o), A_1=−d/φ(d)+O(U_d^−.45 X^o). Thus by the exact C443 Vaughan identity the actual progression Type II equals
    Σ_{m≡n+ρ mod e,(m,d)=1} w((m−n)/M)T_d(m)
      = Δ_e(ρ) + O(X^.02501+o) + O(M U_d^−.45 X^o/φ(e)).
This is an arithmetic evaluation of the literal progression difference: the Λ term preserves actual primes on the same n,k and differs from Θ only at proper powers in the true short m interval. Every such prime is >d, so the true prime phase loses no (m,d)=1 condition. The power error costs X^.16241+o after the entire actual coefficient envelope d ρ_d/φ(d)^2 Σ_{e|d}φ(e)≪X^o per d. The Möbius-tail error costs X^.437809+o in total: φ(e) cancels, ∑_{d≤D₁}ρ_d τ(d)/d≪X^o, U_d≥X^.19378+o. Both fit the old fee, not just a fixed relative tolerance.

## The remaining μ(e) sign and exact positive cofactor

Group d=e h with (e,h)=1. All full roots break by CRT into each e-root with ρ_h lifts, and μ(d)μ(d/e)=μ(e). For e≤D₀, #384 gives |Δ_e|≪X^.5+o per true root class; with the coefficient envelope ∑_{d:e|d}e X^o/d≪X^o per e, the whole low AP-divisor block is X^.52490+o. This is not an additional credit against earlier R_prim; it verifies that the low part vanishes in this distinct exact unfolding.

For e>D₀ all d=e h already exceed D₀, so restore the exact C442 cofactor Σ_{t≤D₁/(e h),(t,eh)=1}s_t(n)—its midrange approximation was itself below the original fee. After pulling out e/φ(e), the remaining coefficient at each u=h t is the squarefree multiplicative convolution of ℓ ρ_ℓ/φ(ℓ)^2 and s_ℓ. Locally
    ℓ ρ_ℓ/(ℓ−1)^2 + s_ℓ = 1/(ℓ−1)
by C441's actual s_ℓ formula, including primes with zero allowed roots. Thus the native reconstituted high AP value is exactly
    R_prim =
      Σ_{D₀<e≤D₁ squarefree} μ(e) e/φ(e) · C_e
          Σ_{ρ∈ℛ_e} Δ_e(ρ) + o(λ C_n L),
      C_e=Σ_{u≤D₁/e,(u,e)=1} μ²(u)/φ(u) ≥1.                          (444.1)
For an independent check, directly expand μ(q)c_q(Q(b)) in C441 U-error×Z-principal as Σ_{e|q,e|Q(b)} μ(e)e. The lift sum of actual P residue discrepancies from q to e is exactly Δ_e(ρ), since actual primes P>q are q-units and the admissible lift count is φ(q)/φ(e). This shortcut gives precisely the same C_e and no primitive P weight is counted twice.

Therefore the sign difficulty in the entire true rational complement is now a *single actual uniform signed root-progression discrepancy* (444.1), with every positive cofactor explicit and only the real μ(e) and deviations left. Its value, and the real outside-circle remainder, are not bounded with the needed one-sided sign. The original same fixed-n sufficient inequality of C443 remains exactly in force; no b₀ or Π₁ change, no other branch proof, and no actual witness is assumed. C55/100 (+0); signed C2.

## Audit

C2 checked arbitrary prime-power primitive completion, actual near divisor capacity and strict .5249875, far kernel decay with only Type I relaxed at fee, genuine Λ(b) and sharp Type II. C1 checked log derivative sign, real unit AP, cutoff-error exponents, positive exact cofactor and independent direct numerator expansion. No original signed closing comparison or prescribed witness. **55/100 (+0).**
