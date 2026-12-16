# C323: All low-tail arities and an averaged nonconstant harmonic bound

**R56 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [C322](pass-322.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Pay the adverse low quadratic tail at every remaining arity

Let $\mathcal H$ be the disjoint union of **all** [C322](pass-322.md) families $\mathcal H_m(.010)$, $m\ge3$. Keep $d=.010$ and $\alpha=.000080625$. Then uniformly eventually
\[
 \sum_{\mathcal H}J(-T_\psi)_+ < .2024 B .                            \tag{484}
\]
This is a real arithmetic upper, not a predicted factor density. It is disjoint from $\mathcal W$.

Only **even** subsets can raise (482)'s charge. Thus use $C_m=\max_{j\ {\rm even}}\binom{m-2}j=\binom{m-2}{2\lfloor m/4\rfloor}$ in that antichain argument, giving $(-T_\psi)_+\le2x_1 C_m$. At most 124 small primes occur. On nonzero support both $P$ primes exceed $X^{.489}$, and the last $y$ prime exceeds $X^{1.029}$. Keep the original $q$ and all $m$ distinct ordered small quadratic marks with $P$ a unit. The upper square off these marks at $R=.25199$ in [C321](pass-321.md) still applies: boundedly many omissions above $X^\alpha$ cost $1+o(1)$, and their ordered list apart from $q$ is determined by one integer $\le X^d$. Total rounding has exponent $.52498$ as before. By the same #384 rectangle limit the limsup in $B$ units is bounded above by
\[
 6.11\sum_{m=3}^{124}\frac{C_m}{m!}
 \int_{\substack{x_i>\alpha\\\sum x_i\le d}}\min_i x_i\,\prod_i\frac{dx_i}{x_i}.
\]
Here $6.11$ bounds the full prefactor of (480); the integral is now **unordered in coordinates** with the factorial outside. For $m\ge41$ use $C_m\le2^{m-2}$, $\log(d/\alpha)<4.83$ and $\min x_i\le d$. The resulting geometric tail is below $6.11d(9.66)^{41}/(4\cdot41!(1-9.66/42))<1.5\cdot10^{-11}$.

**Reproducible integer upper, orders 3 through 40.** In units $x_i/d$ use bins $[k/512,(k+1)/512)$ clipped below at $129/16000$. Endpoints are null. Keep every assignment with index sum $\le512$ and bound the minimum by its bin top. For clipped endpoints $a,b$ and $z=(b-a)/(b+a)$, the positive series for $\log(b/a)$ gives the upper $v/10^8$ below. Use exact integers and rational ceilings:
```
D[0,0] = 1; all other D and A entries start at zero
for k = 511 down to 4:
    a = max(129/16000,k/512); b = (k+1)/512; z = (b-a)/(b+a)
    v = ceil(2*10^8*(z+z^3/3+z^5/(5*(1-z^2))))
    for m = 40 down to 1:
        for s = k*m to 512:
            u = sum(binomial(m,c)*v^c*D[m-c,s-k*c] for c = 1 to m)
            D[m,s] += u
            A[m] += (k+1)*u
sum(ceil(10^9*611*C_m*A[m]/(10000*512*m!*10^(8*m))) for m = 3 to 40)
    = 202382390
```

Indeed $D[m,s]$ counts **labeled** bin assignments weighted by integer masses. The $c$ new positions at the lowest occupied bin identify each increment uniquely; descending $m$ prevents reuse. Thus $A$ charges each minimum once. This proves (484), including positive-part truncation.

**Signed remainder.** With $\mathcal R=\mathcal I\setminus(\mathcal W\cup\mathcal H)$ and $F_{\mathcal H}=\sum_{\mathcal H}J(T_\psi)_+$, the sufficient residual is now $D_{527}(\mathcal R)-F_{\mathcal H}\le.00900B$. Use (478)'s absolute Taylor and restoration errors on this route just once. The test is unproved: no positive lower for the favorable lobes or upper for the remaining signed profiles is claimed. Neither the separate $.72B$ complement nor an unresolved start is paid.

## C2. Pay every nonconstant harmonic in an actual average of packet lengths

This is an **alternative** whole comparison, not a claim about the fixed $h$ in [C322](pass-322.md). Average uniformly over prime $H/2<h\le H=X^{.50974}$; there are $H X^{o(1)}$ by the prime theorem. Keep the same $\mathcal A_*$, rational weights, $H$-mollifier, prime tuples and centered return. Recompute each centered array with length $h$ and its own actual masks. Write $F_{\alpha,h}$ as in [C321](pass-321.md), and let $F_{\alpha,h}^{\ne0}$ consist of all $k\ne0$ in its exact [C322](pass-322.md) transform. Then uniformly in real $v$,
\[
 \mathbb E_h\sum_{\alpha\in\mathcal A_*}w_p
    |F_{\alpha,h}^{\ne0}(hv/X)|^2\ll X^{.03023+o(1)}.                \tag{485}
\]
In fact the proof applies with arbitrary label- and $h$-dependent coefficients bounded by $O(X^{-.00226r})$ at each order $r$, with the supremum **inside** the square sum. It also works for a single wave $e(w h t/X)$, simultaneously for all $|w|\le224X^{.488}$: directly take cyclic differences as in C322, getting the bound $O(X^{-.00226}/|k|)$ for every nonzero Fourier coefficient. The same bound holds for the full polynomial.

For $0<|k|\le X^{.44}$ the fractions $k/h$ are reduced and mutually separated by at least $H^{-2}$. After translating by $a/p$ or zero, the different base arcs remain disjoint at that spacing since $X^{.44}/H=o(S^{-2})$. The additional displacement $v/X$ is common; using a common packet angle instead would not give this argument. The [C311](pass-311.md) frame on the entire frequency list, including the centered zero of weight $O(1/S)$, gives
\[
 \mathbb E_h\sum_{\alpha}w_p
  \sum_{0<|k|\le X^{.44}} |W_\alpha(k/h+v/X)|^2
  \ll \frac{M(X+H^2)}{XH}X^{o(1)}=X^{.03475+o(1)} .
\]
Here $M=X^{.52501+o(1)}$ and the $S$ from the $y^2$ trace cancels the rational weight. For the rest of the nonzero modes in the centered residue interval, use the same spacing **separately** at each base frequency and sum, losing at most $S^2$. Cauchy with the squared coefficient sums now costs $.03475-.00452=.03023$ in the first range and $.09475-.00452-.44$ in the second. This proves (485).

After $\theta=hv/X$ the absolute plateau measure has density $\ll_A(1+|v|)^{-A}$ uniformly for $N\asymp X/H$ chosen to cover all lengths. Thus (485) pays these true modes in integrated square as well. For the signed test use center reproduction and norm triangle as in C322. The resulting unpriced center is
$\mathbb E_h\sum_{\alpha}w_p|\sum_r\lambda_{\alpha,r}(h)b_{r,h}(0)|^2 |W_\alpha(0)|^2$
on the same label set. It is equivalent at $.03477$ to (459): the original interpolation, centered exchange and deletion error bounds hold uniformly in this family, and the unmasked center is independent of $h$. This does not establish the zero-mode upper or change either independent named or marked test.

**Mutual checks.** C2 checked the even-subset bound, actual off-mark square and integer enclosure of (484). C1 checked the common physical displacement, prime-denominator spacing, centered zero weight, and center-only norm comparison of (485). No shared credit. Signed: sun_r56_c1 and sun_r56_c2.
