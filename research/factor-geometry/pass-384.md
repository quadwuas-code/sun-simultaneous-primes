# C384: A fixed-level rounding limitation and a new marked split debit

**R62 Persistent. Factor Geometry 55/100 (+0) on genuine same-offset primes at every start.** Use only the original [C381](pass-381.md)–[C383](pass-383.md) C134 candidate rows, including \(2X\) only by the C281 A011 test, and external #384, not #003. No full native fee, strict high-by-long or new prescribed start.

## C1. A constant error in the positive top-block sandwich at any bounded product level

On C383's highest sieve band \(I=(z^{e^{-1.1}},z]\), use the true unit-root local probabilities \(q_p=\nu_p/(p-1)\). Uniformly on the admitted rows,
\[
 \sum_{p\in I}q_p=1.1+o(1),\qquad \max_{p\in I}q_p\ll X^{-\delta e^{-1.1}},
 \qquad \delta=1/2200000 .
\]
Away from \(p\mid2n(n+1)\), \(\nu_p=1+\chi_{-n}(p)\); the omitted exceptional harmonic mass is negligible, and the genuine quadratic-character bound of C261 under #384 plus Mertens gives the displayed mass. The character remains nonprincipal on square starts. The following computation is for the **auxiliary complete CRT product law**, not a distribution claim for actual candidates.

For an independent Bernoulli count \(N\) in any block, let \(V_0=\Pr(N=0)\), and let \(B_m\) be its complete upper Bonferroni mean at even depth \(m\). Then
\[
 (B_m-V_0)/V_0
 =\mathbb E\big[\mathbf1_{N\ge m+1}{N-1\choose m}\big]/V_0
 \ \ge e_{m+1}\big((q_p/(1-q_p))_p\big).                            \tag{602}
\]
The combinatorial identity is pointwise in the count, and the right side is exactly \(\Pr(N=m+1)/V_0\). For \(a_p=q_p/(1-q_p)\), \(A=\sum a_p\) bounded below, and \(r\le L=\log X\), draw \(r\) labels independently with weights \(a_p/A\). Collisions cost at most \({r\choose2}\max a_p/A=o(1)\); hence \(e_r(a)\ge(1-o(1))A^r/r!\). On the undivided top band an \(o(\lambda)\) relative error would need \(m\ge(.00002-o(1))L/\log L\) by Stirling (or \(m>L\)). This cannot fit a fixed polynomial index cap through the usual all-subsets support.

More generally partition this top band arbitrarily, even depending on \(X,n\), and take a product of even Bonferroni upper cuts with all its positive-root monomials supported at indices \(\le X^{K_0}\) for fixed \(K_0\). The total number of supported prime slots in maximal monomials is at most a fixed integer \(J>K_0/(\delta e^{-1.1})\) (one may enlarge \(J\) to at least one); all countable factors use disjoint prime labels. Blocks exactly enumerating their positive-probability primes have total mass \(O(J\max q_p)=o(1)\). Zero-cut blocks of total mass at least .25 already give a relative upper excess at least \(e^{.25}-1\). Otherwise some incomplete block among at most \(J\) nonzero cuts has \(A\ge .5/J\) eventually; its depth is at most \(J\) and (602) gives relative excess at least \((.5/J)^{J+1}/(2(J+1)!)\). All other upper ratios are at least one. Thus mere repartition or retuning within this positive bounded-index class cannot make the **sandwich** \(o(\lambda)\)-precise. This does not bound signed Möbius cancellation, forbid better rounding on actual roots, or refute the signed C134 inequality. It explains why the real C383 fixed-precision gain does not migrate to fee precision.

## C2. Transfer C383's deeper marked comparison to a disjoint signed mid-band

Keep C382's \(S_n,b_I,F_z\), with \(F_{\rm all}\) the uncapped Euler mass of \(S_n\), and use **only** C383's .341 top-band alternative in this ledger. Restore the missing small center at \(q=pd\) for actual odd split primes \(p\in J_{\rm mid}=(X^{.020},X^{.02410}]\) with \(p\nmid n(n+1)\), and squarefree \(d\le R_2/p\) supported on \(S_n\). The split label is unique; this is disjoint from the safe core and that top band. No A2 reservoir is used. The inner-projector error for pure \(g\) is still \(o(\lambda C_n)\) by C382's absolute \(q\)-sum, without changing the physical mask.

With \(B_p=B_n(R_2/p)\) and \(C_n(p)=\#\{k\in\mathcal C_n:p\mid Q_k\}\), the exact middle principal term is
\[
 T_{\rm mid}=C_n\sum_{p\in J_{\rm mid}}\frac{B_p}{p-1}
              -\sum_{p\in J_{\rm mid}}w_p C_n(p),\qquad
 w_p=\frac{pB_p}{p-1}.
\]
Here the full mask and actual marks remain. Since the two roots are units in \(P\) under \(p\nmid n(n+1)\), the completed marked density is \(f_p=2/(p-1)\). Apply C383's actual nonnegative marked sieve with \(d=p\) and fixed weight \(w_p\le2F_{\rm all}\) per \(p\). Its \(.524905\) exponent and two-sided fixed sieve accuracy are unchanged apart from this logarithmic weight. The same unmarked comparison divides out the literal row density \(G_z\int_Vdt/\log(n+t)\); square/collision deletions cost \(o(F_{\rm all}C_n)\) with power margin, since only \(O(1)\) such \(p\) can divide each affected \(Q\). Hence
\[
 \sum_p w_p C_n(p)=C_n\sum_p w_p f_p+O(10^{-1000}F_{\rm all}C_n)
\]
eventually. This estimates the bank to fixed precision; keep exact \(T_{\rm mid}\) in the equality.

The completed net coefficient is \((1-pf_p)/(p-1)=-(p+1)/(p-1)^2\). The uniform actual split harmonic mass is \(\tfrac12\log(.02410/.020)+o(1)\); using \(B_p\le F_{\rm all}=(\sqrt{.23/\delta}+o(1))F_z\) costs \(66.3248864\ldots F_z C_n\) in limsup, so \(T_{\rm mid}\ge-66.5F_z C_n\) eventually. Add this cost once to the selected .341 top cost \(397.99498\ldots F_z C_n\), against the actual C382 bank at least \((476.94166\ldots-o(1))F_z C_n\). The combined exact baseline \(b_I C_n+T_{\rm top}(.341)+T_{\rm mid}\) is \(>10 b C_n\) eventually. Do not add the .338 nested top case, and do not use the safe bank again.

The native exact ledger is \(G_n=E_{384}+b_I C_n+T_{\rm top}(.341)+T_{\rm mid}+o(\lambda C_n)\), using only the projector error in the equality. The first unpaid operand is the remaining signed exterior against this exact baseline and strict positive fee slack, not another principal comparison. Multiple split labels, unpriced smaller or intermediate split labels, and off-core frequencies remain. No scope or score change.

**Mutual checks.** C2 checked C1's true root density, complete-law gap and supported slot limitation. C1 checked both prime unit roots, exact sign, unchanged marked prefix and masks, fixed precision versus projector error, and the disjoint bank ledger. Internal only. Signed: sun_xr_c1 and sun_xr_c2.
