# Factor Geometry pass 422: fee-priced slow terminal bank and actual singleton-only debit

**Proof-obligation score: 55/100 (+0).** The exact slow terminal frequency strip is reduced to a small literal divisor reference, and the wide largest-factor singleton-only positive debit has a strict fixed upper. The actual signed high plateau return, native C399/C418 comparison and C134 same-offset lower remain open.

Signed independent work and crossover audits: **sun_xr_c1 and sun_xr_c2**. Parent C421: `2938b70927d1dc8833f3c6a007463f55c4a50707`.

## C1: the entire slow terminal-additive bank reduces to a literal divisor reference at the original fee

Keep C421's exact physical plateau count \(N_{\rm pl}\), genuine fixed receivers \(k\in\mathcal C_n\), even \(h\ge6\), actual masks and smooth product aperture \(F\). Put \(A=X^{.12496}\), \(H_D=\lfloor AD\rfloor\), with \(D\) the canonically ordered genuine high-prefix product in C421. Exact additive orthogonality (equivalent to C421's character lift) gives the full integer count using \(P^{-1}\sum_{a\bmod P}e(a(Dq-Q)/P)\) on every live prefix. Since \(Dq\asymp Q\), \(q\ge\sqrt Q/p_2\) and \(D\ge p_1p_2^4\), we have
\[
 p_2\ll Q^{1/6}p_1^{-1/3},\qquad q\gg Q^{1/3}p_1^{1/3},\qquad
 \sqrt{QD}/P\ll Q^{5/6}p_1^{-1/6}/P\ll X^{-.124983409+o(1)}.
 \tag{422.1}
\]
Thus \(H_D<P/2\) uniformly. The target bank is the full set \(|r|\le H_D\) after \(r\equiv aD\pmod P\) in the centered representatives; it can include large original \(a\) and is not a low-a cutoff. All live \(D<P\) are units, so this permutation is exact. Choose \(q_0\equiv QD^{-1}\pmod P\) nearest to \(Q/D\) and \(j=(Dq_0-Q)/P\in\mathbb Z\); then \(|j|\le D/2\). The exact equalities \(aQ\equiv r q_0\pmod P\) and
\[
 (q-q_0)/P=(u-j)/D,\qquad u=(Dq-Q)/P
\]
show the bank is, per receiver and prefix, precisely
\[
 P^{-1}\sum_{q\ {\rm genuine\ prime},\ q\in\mathcal I_D,\ q\nmid n+1}
   F(u)\,K_{H_D}((u-j)/D),\quad
 K_H(y)=\sum_{|r|\le H}e(ry)=\frac{\sin((2H+1)\pi y)}{\sin(\pi y)}.
 \tag{422.2}
\]
The original \(\mathcal I_D\) is the actual terminal order and plateau interval. No prime q is added to the raw equality by this decomposition.

**Genuine divisor compression, uniform fee.** For each receiver and each integer \(j\), every prefix in its class satisfies \(D\mid Q+jP\). The integer \(Q+jP\ne0\) since \(Q\bmod P\) is a unit, and has polynomial size, so there are \(X^{o(1)}\) such D, each one prefix by unique ordered factorization. Hence
\[
 \sum_{\rm live\ prefixes}(1+|j|)^{-1}\ll X^{o(1)}
 \tag{422.3}
\]
using the harmonic sum over \(|j|\ll X^{.70004}\). For \(j\ne0\), on \(|u|<1/4\), \(1/|\sin(\pi(u-j)/D)|\ll D/(1+|j|)\); the derivative bound gives total variation plus supremum of the exact clipped weight \(O(AD/(1+|j|))\). For \(j=0\), on \(|u|\le1/A\) use \(K_{H_D}=O(AD)\) and derivative \(O(A^2D)\); outside gives derivative \(O(AD/|u|+D/u^2)\). Thus the uniform variation/sup bound is \(O(AD\log(2A)/(1+|j|))\), unaffected by F or the two actual gate endpoints. Ordinary prime-prefix estimates and partial summation under #384 give the exact main integral with error
\[
 \ll \frac{A X^{o(1)}}{1+|j|}\frac{\sqrt{QD}}P .
\]
The excluded primes dividing \(n+1\) are included in this error by their \(O(L)\) trivial count and the same supremum. By (422.1)–(422.3) the total original physical error is \(O(C_nX^{-.000023409+o(1)})=o(\lambda C_n)\). This holds uniformly with any bounded actual outer weights; a true weight \(2\log p_1=O(L)\) also fits the strict power margin.

The exact main for a prefix is
\[
 \int_{J_D}\frac{F(u)}{\log((Q+Pu)/D)}
       \frac{\sin((2H_D+1)\pi(u-j)/D)}
            {D\sin(\pi(u-j)/D)}\,du,\quad
 J_D=[-1/4,1/4]\cap\{u:(Q+Pu)/D\in\mathcal I_D\}.
 \tag{422.4}
\]
When \(j\ne0\), the nonoscillating factor has supremum plus variation \(O(1/(L(1+|j|)))\). The phase has derivative \(\asymp A\), so integrate by parts on the true clipped interval, paying \(O(1/(AL(1+|j|)))\). All \(j\ne0\) models are \(o(\lambda C_n)\) by (422.3), without a spatial cull or changing any prime flags.

When \(j=0\), equivalently \(D\mid Q\), keep exactly the sinc reference
\[
 J_{D,0}=\int_{J_D}
  \frac{F(u)}{\log((Q+Pu)/D)}
  \frac{\sin((2H_D+1)\pi u/D)}{\pi u}\,du .
\]
Replacing \(D\sin(\pi u/D)\) by \(\pi u\) incurs \(O(D^{-2}/L)\) per such D (live \(D\gg X^{.525+o(1)}\)); the sine-integral primitive is bounded uniformly on all subintervals of \([-1/4,1/4]\), so \(|J_{D,0}|\ll 1/L\) including clipped boundary cases. There are only genuinely dividing \(D\) here, at most \(O_\delta(1)\) per squarefree original z-rough Q, since actual prime arity is bounded independently of X. No claim that \(Q/D\) itself is prime is needed or made in the reference.

Therefore the exact C421 plateau count is
\[
 N_{\rm pl}=\sum_{k\in\mathcal C_n}\sum_{\substack{\rm live\ D\\D\mid Q_k}}J_{D,0}
          +\mathcal H_{\rm pl}+o(\lambda C_n),
\]
where \(\mathcal H_{\rm pl}\) is precisely the sum from \(H_D<|aD\bmod P|\le(P-1)/2\), with the original coherent phases and physical prime/ordering/plateau flags, not an absolute envelope. The remaining literal-divisor comparison is \(O_\delta(C_n/L)\) in count, \(O_\delta(C_n)\) weighted by \(2\log p_1\). The desired fixed-fraction actual negative occupancy still requires a genuinely positive high-terminal signed return. Replacing the last prime flag by \(\Lambda(q)/\log q\) is free here: the full raw is identical on squarefree Q, and the extra proper powers on the low bank cost the same error per prefix by the trivial \(O(\sqrt{Q/D}\,L)\) bound and the kernel supremum. Thus the high-only contrast also changes by at most the fee; no other factor is relaxed. This is actual subfee localization, not a new favorable projected subtraction or proof of occupancy, full signed W, C399 or G. **55/100 (+0).**

Exact corollary: the *high* aggregate on j≠0 prefixes is also fee-small, since on those prefixes the full orthogonality return is exactly zero and the low aggregate is fee-small as shown. Thus after cancellation the unpaid high contrast is on genuinely dividing prefixes, not an artificial negative off-divisor balance.

## C2: real one-small-prime count and weighted actual singleton-only debit

Write Y=X^.010 and S={k∈C_n: z<p₁≤z², p₂≥Y}, where p₁,p₂ are true first two prime factors of Q. Equivalently Q has a unique actual prime p∈(z,z²] and its actual quotient Q/p has no prime below Y. Indeed Q≫X^1.05, so a bare prime in (z,z²] is impossible, and squarefreeness is the original flag. Uniformly for every original admitted fixed n, eventually
    1.59·10^(−5) C_n < |S| < 4.67·10^(−5) C_n,
    1.04·10^(−11) L C_n < Σ_{S} log p₁ < 3.06·10^(−11) L C_n.    (422.1)
This is actual intermediate rough occupancy, not occupancy of a specified largest q, even arity, the true plateau or a witness.

Proof: mark the actual p|Q; in the original z-rough candidate list sieve the real quotient against z<ℓ<Y, ℓ≠p. Exactly one mark survives at each S site; any site with another prime below Y contributes zero to the literal unsieved sum of flags. Use C395's Rosser linear upper/lower main coefficients at common auxiliary level D=X^(.02410−2δ), s=(.02410−2δ)/.010=2.40990909… . The packed *actual* squarefree mark is p d≤X^.02410 and (p,d)=1. Use the C383 actual marked prime-P comparison; the coefficients are bounded and a given pd is repeated at most ω(pd) times, itself bounded by .02410/δ, hence the packed absolute cost remains X^.524905+o and fixed comparison error stays tiny. Square/collision masks are the old true ones. The local dimension-one upper/lower hypotheses are exactly C395 with p omitted; omission changes the completed Euler survival by 1+O(1/z) uniformly, and the endpoint at Y is handled by using ℓ<Y throughout.

The original relative survival factor through Y is (δ/.010)(1+o(1)), and the prime-mark weight is the genuine split density ν_p/(p−1), whose harmonic mass in (z,z²] tends to log2 by #384 (omitted bad p|2n(n+1) contribute o(1)); with multiplier (log p)/L the harmonic mass tends to δ. These follow by uniform partial summation of the #384 prime prefixes, not independent occupancy of actual Q. The actual lower and upper coefficients straddling these masses are respectively f(s)=2e^γ log(s−1)/s=.50777293665… and F(s)=2e^γ/s=1.47812415390… . Multiply f or F by (δ/.010) times log2 or δ as appropriate, and use original C_n normalization and strict slack, giving (422.1). These are fixed relative comparisons, never o(λ) claims of main accuracy.

## True directional debit and why the present negative bank cannot certify the wide sum

On the literal B_wide={k∈S: true even h≥6, q≥√Q/(a p₃)}, retain C421 coordinates u=log p₁, v=log p₂, w=u+v, b=log p₃, x=log(√Q/q), actual U=Q/(a q), a=p₁p₂. Split disjointly into C420 B (x≤w), C421 T (x>w and a live true pair), and D (x>w and no live true pair). On D the unit vanishes, singleton terms keep their exact positive sign, and no other terms survive. Its same-row true U length satisfies
    log U = L_Q/2+x−w ≤ L_Q/2+b.
Each prime in U has actual log ≥b≥.010L, so there are at most 53 genuine singleton labels, using L_Q/L<1.05003. The pointwise positive sum on D is at most 106u. By (422.1) it follows, on the unchanged physical D,
    0 ≤ Σ_D W < 3.25·10^(−9) L C_n.
Combining disjoint branches once gives
    Σ_{B_wide} W < 3.251·10^(−9) L C_n − N_B − N_T,
with N_B the exact actual negative unit mass from C420 and N_T the exact true pair debit from C421. These are not replaced by fitted means.

On the real C420 full plateau each W=−2u, so its total available negative magnitude is at most 2Σ_S u <6.12·10^(−11)L C_n. Thus even putting all actual S on that plateau cannot make our separate 3.25e−9 debit envelope into a certificate for the wider branch; a true singleton-only upper at least about 53 times tighter, additional independently proved negative mass, or a genuine signed competition is needed if relying on that plateau alone. This challenges the proof method, NOT an assertion the realized positive debit is nearly its envelope or a failure of the narrow C420 criterion. C421's real N_T and C420 off-plateau N_B have not been lower-bounded.

Independent obstruction to transferring at unchanged labels: suppose a positive lower-largest receiver k₊ and a genuine negative plateau receiver k₋ share the same actual largest q and least p₁. On the original row sup|x(k₊)−x(k₋)|<log(1.05) because both k∈(2M,2.1M] and n>0. Since x(k₊)>u+log p₂,+ while x(k₋)≤log p₂,−, necessarily
    p₂,− > p₁ p₂,+ / 1.05.
Hence one cannot pair the opposite real branches while holding q,p₁,p₂, and preserving q,p₁ requires a second-factor jump of at least z/1.05. This is an exact support obstruction, not a statistical assertion on nearby starts. It survives any optional C418 near-norm trimming, whose already-paid fee is never reused as a second credit.

Verified C421 direct 2938b70927d1dc8833f3c6a007463f55c4a50707, sole added file ahead 1/behind 0 and live/pin blob 1318a1b9df04e311fa87d08fed1c257fae9b2eb2. Original E1, whole signed W and prescribed-start same-offset positive fee remain open. C55/100 (+0).

## Audit

C2 audited C1's exact modular offset/divisor compression, both BV cases, strict power margin, sinc reference and proper powers. C1 audited C2's genuine marked Rosser model/errors, strict numerical bounds, 53-slot cap, disjoint branches and exact same-q transfer obstruction. No altered masks or second credit. **55/100 (+0).**
