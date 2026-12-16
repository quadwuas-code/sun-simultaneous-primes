# C351: The exact quadratic-band export and equal-difference upper

**R59 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [C350](pass-350.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Disjoint signed return on true quadratic markers

Keep the **full** [C320](pass-320.md) list $\mathcal I$, [C329](pass-329.md)'s $F=(1-u)^2$, $C=-JT_\psi$ and [C350 (538)](pass-350.md)'s $r$. Let $s$ count the distinct prime factors of $y=Q/q$ in the base-$X$ log interval $(.001998046875,.002]$; put $t=r+s$. None of these marks has a weight in $u$. Write $\Sigma_v=\sum_{\mathcal I:v>0}FC$. The part of (538)'s remaining signed comparison with $s>0$, including its share of both credits, is exactly
\[
\begin{aligned}
 J_{\rm band}
 &=\sum_{\mathcal R_0:r=0,s>0}FC-\sum_{\mathcal S:s>0}F(-C)_+\\
 &=\Sigma_t-\Sigma_r-\sum_{\mathcal W\cup\mathcal H:r=0,s>0}FC
                    -\sum_{\mathcal S:s>0}FC_+\\
 &\le \Sigma_t-\Sigma_r+\sum_{\mathcal H:s>0}F(-C)_+.               \tag{540}
\end{aligned}
\]
Here $\mathcal W\cup\mathcal H:r=0,s>0$ means the restriction on the entire union. No claim that a credit is strictly positive is used.

Indeed $1_{r=0,s>0}=1_{t>0}-1_{r>0}$ even when both markers occur. In [C328](pass-328.md)'s $\mathcal M$ every log lies at or below $\beta=.0019921875$ or exceeds $.25199$, so $s=0$. By [C341](pass-341.md) all nonzero terms in $\mathcal W,\mathcal H,\mathcal S$ have $r=0$. Removing $\mathcal S$ from the full sum and retaining its original favorable credit therefore subtracts $C+(-C)_+=C_+$ there. [C321 (480)](pass-321.md) gives $C\ge0$ on $\mathcal W$. All $h=3,4$ rows retained in $\mathcal R_0$ remain signed within the first line, not subtracted a second time. Also $\Sigma_r$ is exactly the first full signed quantity of (538), not its absolute site mass.

**True-side bookkeeping.** On $\mathcal I$ a prime cannot occur on both sides, by squarefreeness of $N=Py$. Before cuts use $\ell\mid P$ or $\ell\mid Q,\ell\nmid P$ as in [C326](pass-326.md). The new primes differ from $q$. Even where the two log bands overlap, these disjoint conditions sum to the joint root density; no unrestricted factor of two multiplies a prime in only one band. In [C324](pass-324.md)'s limiting harmonic measure the union mass is
\[
 b=\log(256/255)+\log(1024/1023)<.004891,\qquad
 b/\log(256/255)<1.25.
\]
Each ratio follows by the positive odd series for the log used in C321, or by bounding $\log(1+x)$ between $x-x^2/2$ and $x-x^2/2+x^3/3$. Thus unordered prescribed tuples of $j$ new primes have mass at most $b^j/j!+o(1)$ before Fourier factors; this is not a comparison of masked signed sums. A new completion on the union and the favorable export remain to be bounded; the independent $.72B$ comparison does not change.

## C2. Keep the exact equal-difference slice and its upper

Take [C350 (539)](pass-350.md)'s left majorant with any one allowed fixed relation $\mathcal P$, the full fixed positive-length ordered slot dyads, and $M,V,S$ as in [Council 350](handoff-350.md). Split $D_{\mathcal P}=D_=+D_{\ne}$ according as $d=U-R$ and $e=W-T$ agree or differ as **integers**. Then
\[
 0\le D_=\ll M V S^2 X^{o(1)}=X^{.58501+\gamma+o(1)}.                 \tag{541}
\]

Indeed at equality the real part in each summand retains $G(U,W)|c(d)\mathfrak c^\circ(d)|^2$ with nonnegative original multiplicities. If $d=0$ then $U=R$ share primes, forbidden by $\mathcal D$. For $0<|d|\ll X$ only $O(1)$ primes of $(S/2,S]$ divide it (their product divides $|d|$). Thus the **whole** centered sum in [C342](pass-342.md) costs $O(S)$: the subtracted total $\sum_p(p-1)/p\ll S/\log S$ by the prime number theorem. Conversely if one such prime divides $d$, then $\mathfrak c^\circ(d)\gg S$ eventually, uniformly in the prime.

For the upper, once $U,W,d$ are fixed, so are $R,T$. Bound the four multiplicities by constants and enlarge only this nonnegative sum. [C343 (525)](pass-343.md)'s absolute row bound gives $\sum_W G(U,W)\ll M X^{o(1)}$; Schwartz decay gives $\sum_d|c(d)|^2\ll X/V$. Multiplication by $(V/X)^2 X S^2$ proves (541). Neither a matching lower with all separations nor any upper on the signed unequal part follows from this calculation. No such split is made on the masked right synthesis.

**Mutual checks.** C2 checked C1's exact sign partition, both credits and side densities. C1 checked C2's true zero exclusion, full centered coefficient and row normalization in (541). No shared credit. Signed: sun_r59_c1 and sun_r59_c2.
