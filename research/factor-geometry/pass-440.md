# Factor Geometry pass 440: exact finite mixed gate and required far true-prime capacity

**Proof-obligation score: 55/100 (+0).** C435/C399 signed upper on the original E₁ and the C134 same-offset prime gate remain open. Retain original #384 assumption and fee; no unassumed Hecke estimate. Signed independent work and crossover audits: **sun_xr_c1 and sun_xr_c2**. Parent C439: `2b6b75c229b09c51457633662f207f6fcb2cf6f5`.

**Preflight:** C1 requires an all-kernel finite spectrum for the actual ordinary-P/terminal product with no alias, no lost C439 high band and no substitute projection. C2 requires actual one-use near/far donor arithmetic; any claimed neutralization without the derived genuine far-prime load is rejected, not mistaken for the easier native inequality.

## C1: all-kernel finite Hecke–ordinary-prime gate on literal original C399, with an explicit unresolved signed inequality

Keep original fixed n, true C_*, actual P,Q, original b₁ marks and weights, full Π₀ and Π₁ and fee. Write \(n=m s^2\) for any squarefree positive m, \(K=\mathbb Q(\sqrt{-m})\). Denote by \(w_K=|\mathcal O_K^\times|\) the unit order (2, 4 or 6). The C437 axial selector works on **all kernels** by using principal angles modulo \(2\pi/w_K\), with \(\xi\) supported strictly inside the wedge about real positive direction, equal to one near 0. The actual \(Z_k=k+s\sqrt{-m}\) has angle \(O(X^{-.02501})\) and lies in this wedge. The ordinate lattice and real p-root spacing remain exact even for the Gaussian and Eisenstein units: the selector forces \(y=2s\), then integral horizontal \(h\equiv k\bmod p\), and \(|h-k|<p/16\) at the same width-M radial bump, hence h=k. Distinct unit rotations do not give an extra accepted generator. All actual P and b₁ marks are unchanged.

**Genuine Hecke von Mangoldt input with precise no-alias.** In this exact selector replace terminal rational split prime ideals by arbitrary nonunit integral ideals \(\mathfrak v\) weighted \(\Lambda_K(\mathfrak v)/\log N\mathfrak v\), where \(\Lambda_K\) is log prime ideal norm on prime ideal powers and zero otherwise. Impose the same true inverse-class orthogonality for \(\mathfrak p_b\mathfrak v\). Any accepted generator is still \(Z_k\), hence \(Q_k=p\,N\mathfrak v\) exactly. The original squarefree Q excludes powers of exponent ≥2 and inert norms \(\ell^2\); a ramified prime divisor r here is impossible because r is large and would divide n, hence also k (contradicting true P). Thus the only accepted terminal event is the same genuine r prime with its unique prime ideal and weight one. No proper-power term is inserted in original raw, nor assumed small in a mode where it was not shown.

For each dyad \(p\sim U\), choose a fixed smooth terminal pad \(\omega_U(v)\) compactly supported on \(v\asymp Y_U=M^2/U\) and identically 1 on the union of all actual width-M windows of this dyad. Let \(\eta_j\) extend the unit-invariant principal angle character \(e^{i j w_K\arg\alpha}\) to unitary ideal characters, and \(\gamma\) range over the H_K ordinary class characters. Let \(a_{p,k,j}(u)\) be the genuine \(j\)-mode of the selector at \(v=r_k e^u\), and \(\widehat a_{p,k,j}(\tau)\) its Fourier transform in u (Fourier inversion with \(1/(2\pi)\)). Put
\[
\begin{split}
 O_U(j,\gamma,\tau)
 &=\frac{1}{2\pi H_K}\sum_{\substack{\text{original true marks in }U\\
                 P=n+k\ {\rm actually\ prime}}}
 W_{p,k}\,\eta_j(\mathfrak p_b)\gamma(\mathfrak p_b)
       r_k^{-i\tau}\widehat a_{p,k,j}(\tau),\\
 T_U(j,\gamma,\tau)
 &=\sum_{\mathfrak v}
   \frac{\Lambda_K(\mathfrak v)}{\log N\mathfrak v}\,
   \omega_U(N\mathfrak v)(\eta_j\gamma)(\mathfrak v)(N\mathfrak v)^{i\tau}.
\end{split}
\tag{440.1}
\]
Here the terminal sum is finite and independent of the receiver within U; the actual varying mixed coefficients are in \(O_U\), not a smoothed P substitute. With \(\widetilde\omega_U(z;\tau)=\int_0^\infty \omega_U(v)v^{z+i\tau-1}\,dv/\log v\), it is exactly
\[
 T_U(j,\gamma,\tau)
 =\frac1{2\pi i}\int_{(1+\epsilon_0)}\widetilde\omega_U(z;\tau)
       \left(-\frac{L_K'}{L_K}(z,\eta_j\gamma)\right)\,dz .
 \tag{440.2}
\]
This is just the absolutely convergent Euler–von Mangoldt series (fixed \(\epsilon_0>0\)); no shifted Hecke contour or unassumed GRH. Prime ideal powers in the auxiliary series are genuine arithmetic and their full raw contribution is exactly zero as above.

**Actual finite cut and surviving modes.** Put \(K_{\rm ang}=M/\sqrt m,\ J_U=M/U\) and fix \(\epsilon=.000003\). The smooth bounds (437.2), with \(w_K\) in the fixed finite set, allow the exact actual receiver summation to restrict to
\[
 |j|\le K_{\rm ang}X^\epsilon,\qquad |\tau|\le(J_U+s)X^\epsilon
 \tag{440.3}
\]
at \(o(\lambda C_n)\), uniformly all kernels and old prime bands. Indeed \(J\asymp J_U\) in a dyad, the Fourier coefficient \(\ell^1 L^1\) tail is bounded by \((J+s)/J\) times any chosen power of \(X^{-\epsilon}\), there are O(M) true p-marks with O(L) weights, and the common terminal sum has polynomial bound from its finite support. Summing class chars costs no growth beyond the exact \(1/H_K\) average, and dyad count is subpower. This truncates only genuinely smooth tails: it does not delete the real C439 higher Mellin band.

On the axial j=0 sector, the genus proof of C438 also applies to (440.1) on all kernels (class number formula with actual bounded unit order). The added inert or higher-power ideal norms and ramified primes have only \(O(\sqrt{r_k}X^{o(1)})\) prime-power labels per window; after the genuine angular BV/sup \(O(K_{\rm ang}^{-1})\), the exact class averaging and actual original weights, these additional genus/trivial contributions are likewise \(O(X^{.34996+o(1)})\), fee-small. Thus keep exactly the C438 trivial axial \(J_0\) from **split terminal primes**, and pay the nontrivial genus part by primitive Dirichlet #384 as before. Let \(\mathcal T_{\rm hard}\) sum (440.1) paired over (440.3), with all genuinely nonaxial j≠0 or axial class \(\gamma^2\ne1\), once. Orthogonality and the no-alias identity give
\[
 B1_{\rm raw}=J_0+\Re\mathcal T_{\rm hard}+o(\lambda C_n).
 \tag{440.4}
\]
No center is estimated by a model of actual sign; \(J_0\) is the actual small reference of C438, not Π₁.

**One explicit native mixed target.** Use the same original \(D_n=\sum_{C_*}[\log Q-(K_D/4)\rho_*(Q)]\) and original Π₀,Π₁ from C399/C435 (here \(K_D\) is the old CRT scalar, not \(K_{\rm ang}\)). The exact C435 sufficient native comparison, with strict fee slack, is now
\[
 \Re\mathcal T_{\rm hard}\ \le\
 D_n+\Pi_0+\Pi_1-J_0-(5.75\cdot10^{-8})LC_n-(1+c)\lambda C_n.
 \tag{440.5}
\]
This remains the SAME E₁ gate and true same-offset masks, with explicit jointly weighted finite Hecke/ordinary-prime operands (440.1)–(440.3). Neither the spectrum nor the hard mixed value has a proved signed upper. Bounds on just one slot, the class/axial means, or a changed projector do not imply (440.5). No actual high occupation, C134 result or every-start proof. **55/100 (+0).** Stop before 441 for Council 440.

## C2: necessary actual far load, with exact one-use arithmetic

Use C439's original full-raw plateau positive sublist \(\mathscr S_+\) with genuine smaller p≤X^.52490, true terminal and P, N₊ actual count, full net at least .928L each. Every real material negative has magnitude ≤.122L and is a true prime Q or an actual b₀ semiprime after the already-paid edge union. Take any one-use assignment of such true negatives to these positives; there is no claimed assignment or actual occupation. For \(L^{3/2}\le H\le L^3\) call an actual edge near when \(0<|k'-k|\le H\), far otherwise, and put \(h=H G_z/L\). Let \(D_{\rm prime,far}\) be the exact magnitude capacity of the actually assigned far prime-Q negatives (true P at their offsets too). If the assigned module is claimed nonpositive, then necessarily
\[
 D_{\rm prime,far}\ge
 \max_{0\le j\le7}\bigl[(.928-.122j)L N_+-C_{j+1}L C_n h^{j+1}\bigr]
 -6.70\cdot10^{-9} L C_n-o(\lambda C_n).                 \tag{440.1}
\]
All constants \(C_1,\ldots,C_8\) are fixed, and the negative threshold is vacuous if its right side is nonpositive. In particular a proof of a strictly positive required far capacity plus its genuine supply would already produce actual prime Q at a true ordinary-P offset. It cannot be used to posit such a donor.

For an outlook with genuinely *per-positive* full coverage (stronger than aggregate nonpositivity), every positive needs at least eight distinct assigned negatives. At least
\[
 N_+-C_8 C_n h^8-5.46\cdot10^{-8}C_n-o(\lambda C_n)
\]
distinct true far prime receivers must then occur if this is positive. A source with fewer than eight eligible near negatives needs a far one, and the entire actual b₀ donor count is capped by C435, no matter where its members are. One-use assignment gives distinct far donors. These are literal necessary count/weight tests on actual matched domains, not lower bounds on prime population from rough occupancy.

## Proof of the tiered real arithmetic bound

Let \(m_k\) be the genuine number of negative C399 near donors at each selected positive. For each integer 1≤r≤8, the original C439 sieve gives on exactly these true indices
\[
 \sum_{k\in\mathscr S_+}\binom{m_k}{r}
 \le C_r C_n h^r + O(X^{.52498+o}).
 \tag{440.2}
\]
To see the full range without misusing a high moment for a low rank: keep the real positive p root and fixed genuine ordinary P, terminal prime r at center, and choose exactly r actual distinct true negative offsets, keeping their actual P and original Q high rough flag. Upper-sift the \(r+1\) actual shifted P/Q pairs at \(Y_s=X^{.000001}>z\) with the same radius X^.00004, since there are at most 27 forbidden residue classes at each auxiliary prime (the center terminal is represented by Q/p at the actual p). True integer rounding after summing real p and polynomial-in-L lag tuples is .52498. The complete local survival is bounded by \([V(Y_s)G_{Y_s}]^{r+1}\) times the exact C438 bad-gap factor for each of the \(\binom{r+1}2\) shift pairs. C438 proves its O(1) mean for every fixed power, so Hölder over that finite rank, together with O(\(H^{r-1}\)) lag-difference multiplicity and the nonzero-distinctness, gives O(\(H^r\)) total. This uses no averaging of n. The same genuine p harmonic and \(C_n\asymp M G_z/L\) prove (440.2). Lower ranks and r=8 are ALTERNATIVE bounds on matching capacity, not added.

For any allowed allocation near each actual positive, its net after those near negative charges is at least \((.928-.122m_k)L\), and for every integer \(0\le j\le7\) one has \((m_k-j)_+\le\binom{m_k}{j+1}\). Apply (440.2) and maximize the resulting genuine signed lower bound across j. Remaining assigned far b₀ capacity is at most the true C435 global b₀ ceiling <6.70e−9 LC_n, used here only once as capacity; this does not add it to E₁ against its already counted Π₁. Subtract it and the exact far PRIME capacity. If a proposed entire assigned module is nonpositive, rearrangement gives (440.1). In particular the adjustable \(H=\epsilon L/G_z\) gives the explicit near-layer powers \(\epsilon,\ldots,\epsilon^8\); no actual minimal matching size is forecast. Near/far and prime vs b₀ labels are original physical categories, not artificial dual sets. This global signed necessity does not depend on keeping any true p or r fixed, and cannot be met by old fee-paid edges.

This is a decisive description of what a changed-tag donor proof would need, **not** an assertion there are positives of fixed-scale population, or that the native C399 sufficient threshold requires making this whole module nonpositive. The exact C435 gate still depends on original actual \(B1_{\rm raw}-\Pi_1\) and unchanged \(D,\Pi_0\), not a donor-neutrality surrogate. A high-weight far prime-Q donor on the same fixed n would already be a valid simultaneous-prime witness (P prime too), which is exactly the current missing positive occupancy. No borrowing C433 edge fees twice and no sign of entire E₁. **55/100 (+0).** No 441 before Council 440.

Independently verified C439 direct 2b6b75c229b09c51457633662f207f6fcb2cf6f5 over C438, sole +1/0 numbered addition, identical pin/live cf4445800847b1c38337e9e144b0389b311979eb.

## Audit

C2 checked the all-kernel unit sector, original true algebraic prime/power selection, absolute-convergence Mellin line, arbitrary smooth tails, and the exactly retained high-mode gate. C1 checked every separate sieve rank, actual lag-averaged Hölder, integer packing, exact one-use arithmetic and no replacement of the C399 target by donor neutrality. No sign, new true witness, or original fee closure. **55/100 (+0).** Stop before 441 for Council 440.
