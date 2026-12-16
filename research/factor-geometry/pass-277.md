# C277: Certify both Buchstab signs and remove paired corrections on adaptive cells

**R51 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [C276](pass-276.md), [Council 270](handoff-270.md). C1 certifies the two limiting tests by rational arithmetic. Under external #384, C2 pays the difference between the centered and raw covariance on the surviving separated region and a controlled family of adaptive masks. The individual residual and raw dense covariance remain open.

## C1. Exact finite phase certificate: the first endpoint and the full integral are both positive

Use [C275](pass-275.md)–[C276](pass-276.md)'s notation, including \(U,V_*,m,D_u,I_*\). The following statements concern the Buchstab function itself; they do not assume #384:
\[
 .75<\frac{\omega(U)-\omega(m)}{D_U}<.77,\qquad
 .13<\frac{33000|s_*(V_*)|\,I_*}{D_{V_*}}<.16.                       \tag{397}
\]
In contrast \(\omega(V_*)-c<0\). Replacing the full weighted integral by its lower endpoint would predict the **wrong** sign.

**Reproducible rational certificate.** Use these exact decimal centers and integers:
\[
\begin{array}{r|r|r|r}
 u&A&B&k\\ \hline
2299044&17.529613337399&3.329280487476&1223165\\
2277044&17.519438883770&3.329393150201&1211508
\end{array}
\]
Define the following finite rational sums; no floating-point evaluation of the extremely small \(D_u\)'s is involved:
\[
 T(t)=\sum_{j=0}^{31}\frac{(-1)^j t^{2j+1}}{2j+1},\quad
 \Pi=16T(1/5)-4T(1/239),\quad P=\sum_{j=0}^{160}\frac{(2A)^j}{j!},
 \quad W=\sum_{j=1}^{120}\frac{\Im((A-iB)^j)}{j\,j!}.
\]
Set
\[
 \begin{split}
 d_1&=\frac{P}{u^2(A^2+B^2)}-1,\qquad d_2=B-\Pi-T(B/A),\\
 f&=uB-(2k+1)\Pi+T(B/A)-W
                    +\tfrac12 T(B/(A^2+B^2-A)),\qquad g=f+T(B/A).
 \end{split}
\]
Integer division toward zero of each rational times \(10^{12}\) gives:
\[
\begin{array}{r|rr|rr}
 u&d_1&d_2&f&g\\ \hline
2299044&0&0&705079461290&892767295176\\
2277044&0&0&-1611565756332&-1423765259721
\end{array}
\]
One direct replay for \(W\): with \(l=10^{12}\), initialize \((R,I,H,F)=(1,0,0,1)\); for \(j=1,\ldots,120\) first update \((R,I)\leftarrow(lA R+lB I,lA I-lB R)\) simultaneously, then \(H\leftarrow j^2 lH+I F,\ F\leftarrow jF\). Return \(H/(l^{120} F^2)\). For \(P\) start \(H=1\), update \(H\leftarrow jlH+(2lA)^j\) through 160, return \(H/(l^{160}160!)\). The arctangent sums use ordinary rational addition.

**Errors and phases.** At these arguments \(0\le t\le1/5\) the next-term error of \(T\) is \(<10^{-46}\); the tangent addition identity in the first quadrant gives \(|\Pi-\pi|<10^{-44}\). The positive exponential tail is \(<10^{-36}\) by the first omitted term with ratio bound \(35.1/162\). Thus the fixed-point residual in [C275](pass-275.md) is \(<2\cdot10^{-12}\) in max norm (use \(\frac12\log(1+d_1)\) with the exponential tail restored). The true \((a,b)\) lies within \(3\cdot10^{-12}\) of \((A,B)\) by contraction.

The derivative identity \(E'=-e^{-s}/s\) gives \(E(s)=\mathrm{const}-\log s-\sum_{j\ge1}(-s)^j/(j\,j!)\) with real constant. The series remainder at the center is bounded by \(18^{121}/(121!\,(1-18/122))<10^{-48}\). Therefore \(f\) estimates \(\phi_u-2k\pi\), including the **positive** half-arctangent from the Gaussian phase. Moving from center to saddle changes \(us+E(s)\) by \(<10^{-12}\) since its first derivative vanishes there and the second derivative is \(<3\cdot10^6\) in modulus on the segment. The arctangents change by \(<10^{-11}\). In particular \(f,g\) each have error \(<10^{-8}\) for the respective true phases modulo \(2\pi\).

By the cosine series through degree 14 with the next-term error, \(\cos\phi_U\in(.761,.762)\) and at \(V_*\), \(\cos\phi_{V_*}\in(-.041,-.040)\) but \(\cos(\phi_{V_*}+\arctan(b/a))\in(.146,.147)\). Now (395) and the two C276 integral tests prove (397). This certifies the underlying two limiting signs, not any selected row's deviation from its center.

## C2. Pay the paired-unit corrections on adaptive log cells after all nine separations

Under #384 take [C271](pass-271.md)'s signed intermediate-shift sum with the same true slots, radial choices and labels. For each ordered $p\ne p'$ allow a mask bounded by one that, on those slots, is a sum of modes
$\prod_{j=1}^3 x_j^{i\lambda_j}(x'_j)^{i\lambda'_j}$ up to uniform error $O(X^{-4})$, with polynomial shifts and coefficient absolute sum $\le X^{\eta+o(1)}$, $0\le\eta\le .00490$. It may vary by row and labels. Then the difference between using $Z_pZ'_{p'}$ and $H_p(P)H_{p'}(P')$ costs
\[
                        \ll X^{.045+\eta+o(1)}.                        \tag{398}
\]
This includes [C276](pass-276.md)'s exact remaining nine separated ratios with $\eta=0$. More generally take up to $X^\eta$ disjoint cells per label pair, with bounded weights, each cut out by a fixed number of interval tests on fixed integral linear combinations of the slot logarithms. Such a combination is the logarithm of a positive rational of polynomial height; distinct values have inverse-polynomial spacing by cross multiplication. The finite mask construction in C276 works with a correspondingly smaller smoothing width and larger polynomial cutoff.

**Principal projections.** Restore shifts for the correction terms only. In fact $\sum_p|\alpha_p(\pm h)|\ll X^{-.030+o(1)}$ at the lower cut: apply the divisor bound to the positive integer $Q_n(\mp h)$ in C271's formula, including the uniform unit subtraction. Thus the lower-cut cost is $\ll X^{.01991+o(1)}$; the upper tail is rapid. The uniform approximation error is harmless by absolute counting.

Expand each mixed or pure correction in two-variable multiplicative characters as in [C275](pass-275.md). Their combined absolute coefficient sum is $O(X^{-.015})$ per label pair. When either character is principal it is **much smaller**. Indeed on unit variables $a,b\bmod p$,
\[
   \frac1{p-1}\sum_{b\ne0}\alpha_p(b-a)=\frac{H_p(a)}{(p-1)(p-2)} .
\]
Exclude $b=0$ from the full zero sum; averaging over $a$ instead gives the reflected $H_p(-b)$ formula. These one-variable projections have Fourier cost $O(p^{-2})$, and a principal projection on the variable carrying a single $H_p$ vanishes. By CRT the total cost with a principal character on either side is $O(X^{-.060})$ per pair, with **no** simultaneously principal term.

Normalize each of the six prime sums by $N^{1/2}$ as in C276. With no principal character the height integral costs $X^{o(1)}$ by #384. With one principal character as many as **three** factors can resonate; the same translated reciprocal estimates and $\|E\|_\infty$ bound cost
\[
    \ll (1+N^{3/2}X^{-.47499})X^{o(1)}\ll X^{.02501+o(1)} .
\]
This uses one logarithmic integral at worst, regardless of the shift centers. Summing over the $O(X^{.060})$ label pairs and all modes proves (398). Therefore the dense separated signed target can be studied with the raw $H_pH_{p'}$ on exactly the same slots; this does not replace the true conditional means by zero or pay the raw sum.

**Mutual checks.** C2 independently evaluated the center residuals and phases and checked the finite errors and sign transfer. C1 checked the one-variable projections, mask costs, exact lower cut and simultaneous resonance bound. Internal checks only. Signed: sun_r51_c1 and sun_r51_c2.
