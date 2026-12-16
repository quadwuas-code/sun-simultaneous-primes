# C314: A calibrated signed cutoff and a sparse first coherence annulus

**R55 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [C313](pass-313.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. For named use take only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified.

## C1. Numerical signed cutoff with a specified smoother

Choose $\psi$ as the convolution of twenty uniform probability densities on $[-1/30000,1/30000]$ and any fixed smooth even probability bump supported in $(-.0002,.0002)$. This fits [C311](pass-311.md). With $\alpha=.000080625$, $U=.0129/\alpha=160$, we now obtain, uniformly eventually,
\[
 \left|N_++\sum_{\mathcal F:\ P^-(N)>X^\alpha}J(k)T_\psi(k)\right|
                           <10^{-20}B .                             \tag{466}
\]
This is a **signed cutoff** at fixed relative precision. No practical threshold for $X$ or upper on the surviving sum is supplied.

**Fixed-frequency constants.** Start from the positive crossing upper in [C313 (464)](pass-313.md) with all primes through $X^\alpha$. For fixed $t$ first take limsups as $X\to\infty$, uniformly in $n$. In its tilted sum replace $v_\ell/(1-v_\ell)$ by $v_\ell$ with additive $o(1)$ in the exponent: the difference is $O(\ell^{-2})$, $e^{\lambda x_\ell/\alpha}\le e^\lambda$, and $g_\ell$ tends to zero at each fixed prime. Use $v_\ell\le3/\ell$. By Mertens below and above $X^{1/T_0}$ the unshifted sum costs at most $6\pi+6\log T_0+o(1)$. The increment is at most $6(e^\lambda-1)+o(1)$ by convexity and $\sum x_\ell/\ell=\alpha+o(1)$ on the full band. Thus $\lambda=\log(160/6)$ gives an upper
$e^{6\pi}T_0^6(6e/160)^{160}$ in the limsup.

For clarity the other positive multipliers, after normalizing by $B$, can be bounded as follows.
* The compression cost is below $10^5$. For $b=\lfloor s/5\rfloor$, $\binom{5b}b\ge(5^5/4^4)^b/(5b+1)$ by the mode of the binomial law. Thus $2^s/(\binom sb3^b)\le16(5b+1)(.88)^b$; even summing this over $b$ and dividing by $1-.42/.452$ fits. The $d$-product costs at most $(452T_0)^9$ in the limsup.
* The upper square costs a factor at most two above the complete survival product by [C309](pass-309.md)'s dual mean bound $.003+o(1)$ at radius $.02$. Thinning costs at most $\exp(18\pi\cdot.001)<e^{.06}$ in the limsup by $v_\ell/(1-v_\ell)\le9/\ell$. Omitting the $m$-indices was already included in the tilt. For $Z=X^{.001/T_0}$ the complete survival product costs at most $1000T_0^3G_z/L$ in limsup ratio: use $(1-v_\ell)=(1-1/\ell)(1-a_\ell)$, and for $Z<z$ the additional inverse product is at most $(\log z/\log Z)^2(1+o(1))$ by $a_\ell\le2/(\ell-1)$.
* Here $\sum_q a_q<1$, $J(k)\le2L$, $|V|\le M$ and $B\ge10^{-8}MG_z$ eventually by [C274 (391)](pass-274.md) and [C291](pass-291.md)'s normalization.

The product including $e^{6\pi}$ is below $e^{120}T_0^{18}$ before the tilt gain. For the Fourier envelope extend $w_\theta$ by convolving $\psi$ with $1_{v\ge-1}(\theta-v)_+/\theta$, of norm at most four, which agrees on the required half-line after convolution. Its transform is bounded by $4\min(1,(10^4/|t|)^{20})$. The integral of this bound times $T_0^{18}$ is below $16\cdot 2^{18}(10^4)^{19}<e^{195}$. Taking limsups under the integral is justified by the **separate** rapid decay from the fixed smooth bump against C313's uniform $T_0^{30}$ majorant. Rounding and the finished sum are $o(B)$. Finally $160\log(160/(6e))>365$, giving (466).

Since $q>X^{.01003}$ gives $N<X^{2.04}$ eventually, this leaves at most $25,302$ factors with multiplicity per marked site. It is not a cutoff on starts. Keep the full $.25090B$ profile comparison and $.72B$ complementary test open.

## C2. The first signed annulus now needs only doubly exceptional packets

On [C313 (465)](pass-313.md)'s **recentered** retained integrals $Y^c_{\alpha,j}$ keep the actual selected masks, true products and packet centers. Write
\[
 F_j=S^{-1}\sum_{q,c}^* |f_{q,c}(u_j)|^2,\qquad
 \mathcal J=\{j:D_j>X^{-.00016},\ F_j>X^{-.02541}\}.
\]
Let $\mathcal D$ be $X^{.00002}<|j-k|\le X^{.00010}$. Then
\[
 \sum_{\alpha\in\mathcal A_*}w_p
  \sum_{\substack{(j,k)\in\mathcal D\\ j\notin\mathcal J\ {\rm or}\ k\notin\mathcal J}}
 |Y^c_{\alpha,j} Y^c_{\alpha,k}|
              \ll X^{.03477+o(1)},\qquad
 |\mathcal J|\ll X^{.04068+o(1)} .                                  \tag{467}
\]
The **entire** nearer range $|j-k|\le X^{.00002}$ also fits $.03477$ by degree times the $.03475$ diagonal. These are charges once on this annulus and range only.

**Packet variation.** In [C291](pass-291.md)'s continuous sample, Plancherel in $\log u$ gives $\int_{u\asymp X}|f|^2du\ll M y_{q,c}^2$ and $\int|f'|^2du\ll X^{-2(.5248)}M y_{q,c}^2$ there since $|t|\le X^{.4752}$. On each full packet use
$\sup_{u\in I_j}|f(u)-f(u_j)|^2\le H\int_{I_j}|f'|^2$
and compare centers to packet averages. Thus $\sum_j F_j\ll (M/H)X^{o(1)}=X^{.01527+o(1)}$. In the retained integrals replace $f(U)e(w_\ell(U-u_j)/X)$ by $f(u_j)$, **not changing any masks**. For every fixed $\ell,x$ the summed squared coefficient error over $U$ is $\ll M y_{q,c}^2 X^{o(1)}(X^{-.03012}+X^{-.00452})$ by the derivative estimate and $w_\ell H/X\ll X^{-.00226}$. Apply [C311](pass-311.md)'s packet frame including C313's zero, then Cauchy in $\ell,x$. The total squared packet error with $w_p$ costs $.03475-.00452=.03023$.

The resulting squared diagonal at $j$ is at most $X^{o(1)}(H^2/X)D_j F_j$: each mask integral costs at most the fixed binomial absolute sum, then enlarge the nonnegative squares by summing all original $p,a$ including $p=q$ in this upper only. By (465), on the complement of $\mathcal J$ the diagonal sum therefore costs at most
\[
 X^{.01948+o(1)}
 (X^{-.00016+.01527}+X^{-.02541+.04052})+X^{.03023+o(1)}
 \ll X^{.03459+o(1)} .
\]
Cauchy on the annulus in both directions now costs $.00010+(.03459+.03475)/2=.03477$. This proves (467) for actual arrays, without any independence of the two tests.

On $\mathcal J\times\mathcal J$ the direct bound is still $.03485$, missing $.00008$. The signed upper there is not proved. No other distances, named list or marked coprime transfer are priced by (467).

**Mutual checks.** C2 checked the fixed-frequency constants, uniform integrable envelope, tilt and marked factor cap in (466). C1 checked the packet variation, retained-mask diagonal, simultaneous thresholds and degree cost in (467). The cutoffs are not additive credits. Signed: sun_r55_c1 and sun_r55_c2.
