# Factor Geometry pass 424: genuine finite occupied factor band and exact signed complement switch

**Proof-obligation score: 55/100 (+0).** Actual occupied higher ranks are restricted to a genuine finite band with an explicit high singleton-tail price. The true opposite signs have distinct complement parities, so the whole signed comparison cannot be obtained by same-complement reweighting. C134/C399/C418 remain open.

Signed independent work and crossover audits: **sun_xr_c1 and sun_xr_c2**. Parent C423: `b0d2097706506f5228f909d01afa004d3da60c60`.

## C1: real occupied 3–29-factor band and an actual high-rank singleton-tail debit

Retain the original fixed n, C_n, true P and squarefree Q, \(p_1\in(z,z^2]\), \(p_2\ge Y=X^{.010}\), and exact C422 S. Define \(S_{\ge30}=\{k\in S:\omega(Q)\ge30\}\). Under #384, uniformly eventually
\[
 |S_{\ge30}|<1.73\cdot10^{-7}C_n,\qquad
 \sum_{S_{\ge30}}\log p_1<1.14\cdot10^{-13}LC_n. \tag{424.1}
\]
Thus the C423 genuine S_{\ge3} lower yields a strictly occupied fixed finite band:
\[
 |\{k\in S:3\le\omega(Q)\le29\}|>1.40\cdot10^{-6}C_n,\quad
 \sum_{\{k\in S:3\le\omega(Q)\le29\}}\log p_1>9.15\cdot10^{-13}LC_n. \tag{424.2}
\]
No parity or negative plateau is inferred. In the exact C422/C423 **signed singleton-only branch D**, the part with true \(\omega(Q)\ge30\) has nonnegative raw W and contributes \(<1.21\cdot10^{-11}LC_n\). This is a scoped upper on part of the previous full D envelope, not a second charge or a full signed fee.

**Actual factor selection.** For each true \(h=\omega(Q)\ge30\) mark exactly \(p_1\) and the first 13 of the other \(h-1\) true primes. Their squarefree product d has
\[
 \log_X d\le \theta_1+\frac{13}{h-1}(\log_X Q-\theta_1)
 \le 2\delta+\frac{13}{29}(1.05003-2\delta)<.470704<.471.
\]
These are distinct actual split primes, all good for the P-unit CRT, and the true original suffix \(Q/d\) is rough through \(X^{.010}\) (strict endpoint by sieving primes below Y). The true literal p_1 mark is unique. This keeps all Q squarefree and \(n+1\) masks for the receiving set; relaxing those flags can only majorize the nonnegative true sites after the real marks.

For each true d-root class, upper-sieve P through \(X^a,\ a=.0084\), and the actual suffix through \(X^b,\ b=.010\), with ordinary Selberg radius \(X^t,\ t=.02696\), the physical square from C391/C416. Since \(a<b\), above \(X^a\) the forbidden density is just the quadratic suffix density; replacing it in the Euler comparison by the P-unit-root density divided by \(\ell-1\) changes the product relatively \(1+o(1)\) (denominator error \(O(\sum_{\ell>X^a}\ell^{-2})\), exceptional primes among divisors of \(n(n+1)\) give \(O(LX^{-a})\)). Below \(X^a\) the joint density factors exactly as \(1-g_\ell=(1-1/\ell)(1-\nu_\ell/(\ell-1))\). Omit only genuine already marked primes, a relative \(1+o(1)\) loss. The uniform #384 Euler log mean is \((a+b+o(1))L\), so Markov on the **sieve denominator index**, not the physical sites, retains fraction \(f=1-(a+b)/t-o(1)=.3175074\ldots-o(1)\). The normalized main coefficient per \(d\) is at most \(e^{-\gamma}\delta/(abf)\) times its true split harmonic, using C274 at fixed slack. Exact summed physical integer rounding is \(X^{.471+2t+o}=X^{.52492+o}\); the number of distinct marked products and genuine roots (at most \(2^{14}\) per mark) are included. Any weighting by \(\log p_1\) leaves this below the original fee.

**Tilt only after real support.** The 13 larger marked prime exponents \(\alpha_i\) satisfy \(\alpha_i\ge b\) and \(\sum\alpha_i\le B=.471\). Thus on all genuine labels in the upper, \(1\le e^{17B}\prod_{i=1}^{13}e^{-17\alpha_i}\). Now enlarge the positive harmonic domain and use the #384 split-prime measure with density \(d\alpha/\alpha\) on \([b,B]\); distinct sorted labels cost \(1/13!\). The total upper high-prefix harmonic coefficient is at most
\[
 T=\frac{e^{17B}}{13!}
 \left(\int_b^\infty e^{-17v}\frac{dv}{v}\right)^{13}.
\]
The integral is \(E_1(.17)<1.358\): use the alternating expansion \(-\gamma-\log(.17)-\sum_{j\ge1}(-.17)^j/(j\,j!)\) through j=3, \(\gamma>.57721\) and \(-\log(.17)<1.77196\). With \(e^{17B}<3002\) these bounds give \(T<2.576\cdot10^{-5}\). The true p_1 harmonic count tends to \(\log2\); with weight \(\log p_1/L\) it tends to \(\delta\). Multiplying \(T\) by \(e^{-\gamma}\delta/(abf)\) and those respective constants gives raw leading upper coefficients \(<1.709\cdot10^{-7}\) and \(<1.121\cdot10^{-13}\), so (424.1) has strict normalization and rounding slack. This is an upper on true occupied high ranks, not a hypothetical distribution of factors.

Subtract once from C423's exact same-S lower to get (424.2). On the true signed singleton-only branch D, use the unchanged exact ≤53 live slots, hence \(0\le W\le106\log p_1\), and apply the weighted (424.1) to D∩S_{\ge30}. The rest of D, the real N_B,N_T charges and all lower q/cut complements are not improved by an invented transfer. No original \(\Pi_1\) change, full signed W, or positive every-start C134. **55/100 (+0).**

## C2: whole genuine opposite-parity switch

Let B_wide be the exact C422 set S, actual even h≥6, q the actual largest, q≥√Q/(a p₃), a=p₁p₂, u=log p₁, v=log p₂, w=u+v. For a real positive-aperture terminal label r=q f, f|Q/(a q), write
    F=Q/r,  G=F/a,  t=log(F/√Q),  Ψ(t)=min(u,t,w−t) on 0<t<w.
Its full original coefficient is
    −2 μ(f) Ψ(t) = 2 μ(F) Ψ(t) = 2 μ(G) Ψ(t).
Indeed actual Q is squarefree even, μ(r)=−μ(f), μ(F)=μ(r), and μ(a)=+1. The aperture is exactly √Q<F<a√Q, equivalently √Q/a<G<√Q, and f has at most two actual extras by C421. Endpoints have zero weight. So the ORIGINAL wide signed sum is exactly
    Σ_{k∈B_wide} W(Q(k)) = Σ_F μ(F) A_F = Σ_G μ(G) B_G,           (424.1)
where A_F and B_G each sum the nonnegative 2Ψ(t) over only the ACTUAL receiver incidences just defined. There is no extra model, projection, or artificial parity extension. At each real k and F (or G), the terminal product and all labels are uniquely determined as r=Q/F (respectively r=Q/(aG)), with q the TRUE largest. In the G form one retains the physical selected a on each real k; it is not averaged or changed.

A positive incidence has r a true semiprime (q times one actual prime), and F,G each even parity. A negative one has r a true prime or squarefree three-prime product, and F,G each odd. In fact any nonzero F here has ≥4 distinct true factors: positive r has two and h≥6, negative three-prime r forces h≥8 by C421, and negative prime r removes only one. G thus has at least two real factors; all its primes are ≥X^.010. **No two opposite incidences can share the same actual G even with different a,p₁,p₂ and k**, or the same F. More generally replacing the complement by labels of the same actual factor count cannot change sign. Therefore a coefficientwise matching on the unchanged suffix, or coarsening qℓ while holding any of these true complement labels, cannot compare the signs. A meaningful transport must actually move between opposite complementary parities. This adds to C422's distinct no-match at fixed q,p₁,p₂; it is not a sign against one true row or an impossibility for other methods.

## Physical sizes and the unweighted-prefix obstruction

For fixed F all actual receivers have F|Q, F>√Q>2M; each actual CRT root class has at most one k across V=(2M,2.1M]. Thus A_F≤L X^o uniformly. For fixed G, actual G|Q and G<√Q≤3M, with the same uniform bounded-prime-arity root count; consequently
    B_G ≪ L X^o (1+M/G) ≪ L X^o M/G.
These are bounds on the literal physically selected k, not μ terms on most integers. One genuine useful error payment: any selected collection of F with ≤X^.52498 entries contributes o(λ C_n) in total absolute weight. Likewise any collection of G of reciprocal harmonic mass ≤X^−.000032 (e.g. among G∼U, at most a suitably normalized U X^−.000032 selected labels) costs X^(.524978+o)=o(λ C_n). The choice can depend on the actual n and proof's valid sets, but each is part of an alternative expansion of the same incidences; if used, take fee unions only once, including overlaps with C418.

This switch does NOT license separate GRH/Mertens cancellation of μ against the actual B_G. Extend B_G=0 off support on the ordinary integer grid, with zero ends. All nonzero G are rough and odd; hence the exact total variation of the actual coefficient is 2Σ B_G, its full unsigned mass, even after any genuine subset removal. In discrete Abel summation the adjacent prefix differences at each supported rough G recover μ(G) itself. Thus bounding the ordinary Mertens prefix and the coefficient's variation separately gives a square-root-size penalty rather than a native improvement over the trivial unsigned norm. Passing to an odd grid does not cure it: multiples of 3 there are zeros, each nonzero run has length at most two, and variation ≥Σ B_G. More generally any fixed finite unit wheel has bounded-length nonzero runs: choose a fixed prime not dividing the wheel which is eventually below z; its multiples in that grid are zeros at bounded spacing. The analogous variation lower is a fixed positive multiple of the whole unsigned mass. This is an obstruction to a separate BV/prime-prefix proof on the literal coefficient, not a claimed lower of the actual signed sum or a barrier to correlated arithmetic estimates.

Thus the exact residual to beat is now an actual prime-conditioned rough-complement Möbius contrast with BOTH terminal parities present by explicit flags, not interchangeable with unweighted Mertens or the fixed-R semiprime projector. Marginal estimates C420–423 remain nonadditive on overlapping supports. No original signed λ, true negative occupancy, Π1 change or prescribed witness; C55/100 (+0). Verified C423 b0d2097706506f5228f909d01afa004d3da60c60 direct +1/0 sole addition from C422 with identical pin/live dfb0475577925b54a169c6732b02fc06b7ae035b.

## Audit

C2 checked C1's actual smallest-prime packing, asymmetric root product, tilted split-harmonic arithmetic and subtraction on identical S. C1 checked C2's full reflected aperture, same-F/G parity obstruction, receiver root and sparse fees, and literal grid variation. All negative occupation and signed whole gates remain open; no old credit added. **55/100 (+0).**
