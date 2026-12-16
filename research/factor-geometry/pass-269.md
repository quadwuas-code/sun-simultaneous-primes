# C269: The full shell obstruction and nearly full-length divisibility tests

**R50 Persistent. 55/100 (+0) on genuine pairs at every start.** [C268](pass-268.md). Under external #384 the actual full prime shell has a nonzero inverse-log average. It persists outside a power-sparse set even after joint root tests approaching the full length of the physical interval. This defeats an unrestricted shell estimate, not the deficient-row test or the conjecture.

## C1. The full requested prime shell cannot be uniformly paid on all starts

Let \(A=11000,\ B_*=33000,\ m_1=m_0-A,\ m_2=m_0-B_*=2277044\). Keep the **full**, unsplit prime shell \([X^{.005},X^{.015}]\). Under external #384, for each of the two actual radial weights there exist \(d_2\in\mathbb Z_{\ge0}\) finite and \(c_2\in\mathbb R\setminus\{0\}\) with
\[
       \mathscr S=(c_2+o(1))\,XM/L^{2+d_2}.
\]
The difference from [C268](pass-268.md) is that this shell has fixed positive width in \(\log_z q\), not width \(\tau\log 2\). This conclusion concerns the **actual signed sum over all starts**. No individual deficient name has been classified.

**The full integral is not a sum of assumptions about separate subintervals.** In [C267 (382)](pass-267.md) put \(r=\tau c(x)\). For small positive \(\tau\), the inner integral is exactly
\[
 \begin{aligned}
 &\log(B_*/A)\,W_{m_0}(r)
    -\int_{m_2}^{m_1}\frac{\omega(u)}{m_0+r-u}\,du\\
 &\qquad-\int_0^r\frac{W_{m_1}(t)}{A+r-t}\,dt
        +\int_0^r\frac{W_{m_2}(t)}{B_*+r-t}\,dt .
 \end{aligned}
\]
Indeed change variables \(u=m_0+r-v\) and split at the old endpoints \(m_2,m_1\); the moving strips use the **right-hand** branches. This expression continues real analytically through zero to \(-1<r<0\) with the oriented integrals as written. The fixed integral is analytic even further since its denominators stay \(\ge A-1\); no derivatives across the internal physical Buchstab seams are being assumed.

Differentiate \(m_2\) times in \(\tau\) after multiplication by \(w_\tau(x)\). For \(\tau>\tau_*=-1/c(2.1)\) this is legitimate inside the compact \(x\)-integral. The first three terms stay bounded as \(\tau\downarrow\tau_*\) by [C268](pass-268.md)'s branch expansions and the larger branch indices. In the last term the first derivative in \(r\) includes \(W_{m_2}(r)/B_*\), with the other term an integral having denominator squared. Thus the only contribution containing \(W^{(m_2-1)}_{m_2}\) after all derivatives is
\[
 \frac{w_\tau(x)c(x)^{m_2}}{B_*}\,
          W_{m_2}^{(m_2-1)}(\tau c(x)).
\]
Everything else uses a lower derivative, hence is bounded after integration by the integrability of \(1+|\log(1+\tau c(x))|\) uniformly up to \(\tau_*\), or remains an integral of the bounded branch against smooth denominators. By C268 the displayed term has a strictly positive multiple of \(1/(1+\tau c(x))\) at \(x=2.1\), up to an integrable error. Its integral diverges logarithmically as \(\tau\downarrow\tau_*\). Hence the analytic germ of (382) is not identically zero; the first nonzero Taylor coefficient, of some finite order \(d_2\), proves the assertion via (381). No sign or lower bound for that particular coefficient is inferred from the direction of divergence.

**Meaning for the test.** The shell sum on a single start is \(O(M)\) by C261. Thus at least \(\gg X/L^{2+d_2}\) real starts have the sign of \(c_2\) and magnitude \(\gg M/L^{2+d_2}\): choose a sufficiently small fixed fraction of the asymptotic average and bound every larger term trivially. This contradicts \(O(MX^{-.00003+o(1)})\) **on every start**, even if one discards an arbitrary power-sparse subset. It does not contradict that bound **only on** an exceptional subset; that is the direction originally of interest for a proof. Tiny constants and unknown log order preclude a numerical prediction at accessible sizes. The original C134 sign and Sun's conjecture are not refuted.

## C2. Push the true absolute root tests almost to the physical length

A dyadic exact-denominator variant of [C160](pass-160.md), [C168](pass-168.md) and [C268 (385)](pass-268.md) gives this local counterpart. Under #384, for every interval $I$ of at most $M$ starts and $1\le Z\le X^{.5248}$, (385) holds with this $Z$ outside at most
\[
                   X^{.00008+o(1)}(1+Z^2/M)
\]
starts of $I$. At the upper endpoint the bound is $X^{.52467+o(1)}$, a power saving on the scale $M$, not a tiny absolute count. Unlike C268 it allows a **different** exceptional set on each block.

**Remove proper frequencies exactly.** At fixed $n$ write $u_{p^a}(P)$ for the indicator of a unit root of $n+(P-n)^2$ modulo $p^a$ and $\lambda_{p^a}=\nu_{p^a}/\varphi(p^a)$. Define
\[
 d_p=u_p-\lambda_p1_{p\nmid P},\qquad
 d_{p^a}=u_{p^a}-p^{-1}u_{p^{a-1}}\quad(a\ge2).
\]
Each unit root lifts uniquely, and the no-root primes have all terms zero. Thus $d_{p^a}$ has zero mean on units and zero sum on every fiber over $p^{a-1}$ (for $a=1$ use the whole period). The product $d_f$ over exact prime powers of $f$ consequently has additive Fourier support only at reduced fractions of denominator $f$ and absolute period mass $X^{o(1)}$. On actual primes $P>Z$,
\[
 u_{p^a}(P)=\lambda_{p^a}+\sum_{b=1}^{a}p^{b-a}d_{p^b}(P).
\]
On multiplying, the all-constant term is the mean subtracted in (385). Each coefficient for $1<f\mid\ell$ is $O(X^{o(1)}f/\ell)$. After aligning the original errors with any phases at each row and modulus, the coefficient $c_f(n)$ of $d_f$ remains $X^{o(1)}$ by harmonic summation. For $f\le X^{.0249}$ the true-prime unit-class prefix estimate under #384 gives total error $X^{.5249+o(1)}$ by absolute period mass and bounded physical variation.

**Combine the resultant with frequency spacing at the actual dyad.** For one remaining dyad $T<f\le2T$ clipped to the range, put $V_n(P)=\sum_f c_f(n)d_f(n,P)$. Its coefficient vector consists of the nonoverlapping reduced Fourier coefficients. On the diagonal its squared norm is $\ll X^{o(1)}\sum_{f\asymp T}1/f$ by normalized Parseval. For $n\ne n'$ let $D=(n'-n)^2(4n+(n'-n+1)^2)$. At $p$ the local absolute product mean is $O(p^{-2})$ off $D$, $O(p^{-1})$ on $D$. At $p^a$ for $a\ge2$ the product vanishes unless the lower root sets meet modulo $p^{a-1}$, forcing $p^{a-1}\mid D$ and hence $p^a\mid D^2$. In the possible intersection case its absolute mean is $O(1/p^a)$ by the period mass and bounded supremum. Thus the **absolute inner product** of the vectors is
\[
 \ll X^{o(1)}\sum_{f\asymp T}\frac{(f,D^2)}{f^2}
       \ll X^{o(1)}/T.
\]
Here we bound the magnitude of each $f$-block inner product by the physical product mean, not the sum of magnitudes of individual Fourier pairs.

For $s$ selected names and arbitrary phases of modulus at most one the summed coefficient vector therefore has squared norm $\ll X^{o(1)}(s+s^2/T)$. On the union of their physical windows, contained in an integer interval of length $O(M)$, the squared norm of the corresponding function of $P$ is
\[
            \ll X^{o(1)}(M+T^2)(s+s^2/T).
\]
Indeed the reduced frequencies are $\gg T^{-2}$ separated; the complete geometric-sum Gram row is $O(M+T^2\log X)$ by ordering the distances. To restore each row's different endpoints and $J_B$, use C266's common integrable envelope in $\log P$ after the same $M X^{-.00008}$ smoothing. For each common frequency the scalar changes the row phases by at most the envelope; $P^{it}$ multiplies the summed function by a unit phase. The union still has length $O(M)$. The error for a clipped dyad is negligible even separately: $\sum_{f\le Z}|d_f(n,P)|\ll X^{o(1)}$ on the physical supports, by the local majorant $\sum_{a\ge1}|d_{p^a}|\ll 1/p+O((1+v_p(Q))1_{p\mid Q})$ with a fixed implied constant and the divisor bound.

Select each bad row's largest dyad, allowing logarithmic losses. Cauchy against the true prime indicator of squared norm $O(M)$ now gives on that dyad
\[
       s^2 X^{-.00008}\ll X^{o(1)}(1+T^2/M)(s+s^2/T).
\]
The $s^2$ term is absorbed because $X^{.00008}(1/T+T/M)\ll X^{-.00013+o(1)}$ on the stated range. This proves the local count.

In particular let $Z=X^{.5248}$. In C268's same intersection argument one may now take $D_{\rm cut}=X^{.509}$ on the full shell or $X^{.519}$ on the first dyad: the largest joint modulus is at most $2X^{.5247+1/2200000}<Z$. Summing local exceptional counts over $O(X/M)$ blocks leaves $O(X^{.99966+o(1)})$ exceptions. The signed biases proved above and in C268 survive deleting even those starts since each original statistic is $O(M)$. Thus the remaining first-crossing interactions involve at least **1,119,801** distinct medium factors on the full shell and **1,141,801** on the first dyad. These are fixed asymptotic thresholds on *excluded composites*, not statements about candidate witnesses or feasible finite examples.

**Mutual checks.** C2 checked the moving-endpoint signs, right-hand continuation, lower-index singularity and all-start quantifier. C1 checked the exact prime-power fibers, coefficient normalization, collision resultant, spacing and local-to-global exception counts. Internal checks only. Signed: sun_r50_c1 and sun_r50_c2.
