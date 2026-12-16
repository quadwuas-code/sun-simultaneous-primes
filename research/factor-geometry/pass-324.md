# C324: A signed quadratic-mark estimate and simultaneous packet tests

**R56 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [C323](pass-323.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. A signed payment on the actual rough list, resolved by the low quadratic prime

On [C320 (478)](pass-320.md)'s exact $\mathcal I$, put $\mathcal L=(X^\alpha,X^{.004}]$ restricted to primes. Then uniformly eventually
\[
 \sum_{q}\sum_{\ell\in\mathcal L}
 \left|\sum_{k:\,(q,k)\in\mathcal I,\,\ell\mid y} -J T_\psi\right|
 <.000004B .                                                        \tag{486}
\]
This is total variation **after** summing in the actual offset, not an absolute site bound. On the residual $\mathcal I\setminus\mathcal W$ its signed vector therefore equals the negative of the nonnegative [C321](pass-321.md) wedge vector up to this error. A site can occur more than once.

**Reprove the mask with the mark present.** Test arbitrary real signs $b_{q,\ell}$, using $\ell\mid Q,\ell\nmid P$ before restricting the row. Expand survival through $X^\alpha$ by [C313](pass-313.md) to $Y=X^{.0089}$. The finished weights are [C311](pass-311.md)'s up to product $X^{.0129}$, with a unique medium prime. At $\ell$ replace the complete mark density $v_\ell$ by $(1-1/\ell)a_\ell\le v_\ell$; divisibility of $N$ there remains forced, the same Euler factor $1-\ell^{-s}$ applies, and the CRT root count does not grow. Thus all finished terms cost $o(B)$ uniformly. Genuine prime sites have no such $\ell$.

In the crossing bound of [C314](pass-314.md) keep the extra Fourier factor $\le2$, omitting $\ell$ from both auxiliary lists. This adds a factor at most $6\log(.004/\alpha)+o(1)<25$ in the limsup including the small-product omission. Rounding has exponent $.011+.0089+\alpha+.004+.452+.04<.517$. For fixed frequency $t$, $T_0=1+|t|$, sharpen two constants:
* In the tilt, $v_p$ has limiting harmonic measure $2\,dx/x$ for $x=\log_X p$ on every fixed positive interval by [C316](pass-316.md) under #384. The missing origin costs $O_t(\epsilon)$ below $x=\epsilon$ by $v_p\le3/p$ and $g_p\le2\pi T_0x$; the $O(p^{-2})$ corrections vanish as in C314. The base exponent is thus $\le4\pi+4\log T_0$, the convexity increment $\le4(e^\lambda-1)$. Set $U=.0089/\alpha$, $\lambda=\log(U/4)$.
* Likewise the compression product is at most $(452T_0)^6$ in limsup since the lower endpoint is $.001/T_0$ at fixed frequency.

The prefactor before tilt is bounded by
$25\cdot10^5\cdot452^6\cdot2e^{.06}\cdot1000\cdot2\cdot10^8 e^{4\pi} T_0^{13}<e^{91}T_0^{13}$.
The C314 Fourier integral with this power costs $<16\cdot2^{13}(10^4)^{14}<e^{141}$, with the original rapid-decay majorant times a fixed factor still valid. Since $U\log(U/(4e))>255$, the crossing limsup is $<e^{-23}B$ in scale.

**Restore the exact filter.** In [C316 (470)](pass-316.md) replace $11.25$ by $10.8$: twice the integral from $u=32\alpha$ to infinity of $e^{-v}/v$ is below $10.8$. Through one use $\log(1/u)-1+1/4-1/18+1/96+u$ as upper. On $[1,16]$ the convex trapezoid upper at step $1/8$ is $<.221$ even replacing $e^v$ in the denominator by its degree-20 partial sum; beyond 16 use $e^{-16}/16$. Now $g(400)<-41.10$, $g'(400)<-.394$, and $g$ remains concave. Even charging $h$ marks, the relative tail is at most
$2\cdot10^9\cdot400e^{-41.10}/(1-e^{-.394+1/400})<.0000036$
in limsup. [C310](pass-310.md)'s squarefree and exceptional returns stay $o(B)$ since $h$ is bounded at fixed $\alpha$; the high least-prime endpoint has no medium mark. Choosing the signs of the resulting sums proves (486). Turning this into an unweighted residual bound requires resolving the repeated occurrences; neither $.21140B$ nor the separate $.72B$ is proved.

## C2. Simultaneous survival against a whole space of packet tests

Keep [C323](pass-323.md)'s prime-length average and original $\mathcal A_*$. Put $L_0=\lfloor H/(16S^2)\rfloor=X^{.44974+o(1)}$. For each $\alpha,h$ separately permit **any** complex vector on the centered residues $k\bmod h$ with
\[
 \|b\|_2\le1,\qquad |b_0|\ge X^{-.000002},\qquad
 \sum_{|k|>L_0}|b_k|^2\le 100/L_0 .
\]
Write $T_b(v)=\sum_k b_k W_\alpha(k/h+v/H)$, $L_b=\int\eta(v)|T_b(v)|^2dv$. Mark a length if there exists any such vector for which $|T_b(0)|^2\le X^{.00001}L_b$. Let $\mathcal B$ be the actual labels marked on at least an $X^{-.000006}$ fraction of the lengths. Then
\[
  \sum_{\alpha\in\mathcal B}w_p|W_\alpha(0)|^2
                      \ll X^{.03477+o(1)} .                           \tag{487}
\]
Thus at this exponent the same whole-center test can be restricted to labels passing **every** allowed test on almost every prime length. These quantifiers are label first, length second; a common exceptional list of lengths is not asserted.

**Proof without a net over vectors.** Let $D(v)$ for each label and length be the sum of the squares of $W_\alpha(k/h+v/H)$ over $0<|k|\le L_0$, plus $100/L_0$ times the sum over larger $|k|$. The proof of (485) gives uniformly
\[
 \mathbb E_h\sum_\alpha w_p D(v)\ll X^{.03475+o(1)}:
\]
the small arcs have radius $\le 1/(8S^2)$ so are still disjoint, and $.09475-.44974<.03475$ for the tail. For $k=0$ the corresponding integrated square summed with weights costs $.03475$ by [C313](pass-313.md)'s centered mollification. For every admissible vector at once,
\[
 |T_b(v)-b_0W_\alpha(v/H)|^2\le2D(v),\qquad
 L_b\le\int\eta(v)(2|W_\alpha(v/H)|^2+4D(v))\,dv.
\]
A single failing choice therefore bounds the center square by $2X^{.000004}(2D(0)+X^{.00001}L_b)$. Use the uniform majorant before summing over labels and averaging lengths. Division by the fraction in the definition of $\mathcal B$ gives $.03475+.00001+.000004+.000006=.03477$.

This includes the exact Fourier vectors of $e(w h t/X)$ for the [C311](pass-311.md) waves: Parseval gives norm one, the mean tends to one uniformly, and cyclic differences give the tail criterion. Hence outside $\mathcal B$ on unmarked lengths **all** the original moving masks equal one, with no frozen replacement on the other lengths. This is a necessary concentration condition for a power failure, not a bound on the surviving center. Fixed-length, named and marked-coprime tests receive no additional estimate.

**Mutual checks.** C2 checked the forced medium-prime density, compression tilt, Fourier integral and marked high-arity tail in (486). C1 checked the common-angle spacing, uniform vector inequalities, fraction and exact moving-wave inclusion in (487). No shared credit. Signed: sun_r56_c1 and sun_r56_c2.
