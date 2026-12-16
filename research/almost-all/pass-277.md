# A277: Absolute squarefree distribution and a common cutoff on true neighboring sites

**R51 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A276](pass-276.md). A1 controls arbitrary divisor-bounded weights on a measured subset of short rows. A2 freezes the parity-switch endpoint on the distinct native fee, with error below that fee even after summing all rows. The signed arithmetic beyond these reductions remains open.

## A1. Absolute squarefree distribution on the true short samples through $X^{.49996}$

For the **same** $Q=n+k^2$, $P=n+k$, $W$, $I$, define
$$
 A_d(n)=\sum_{k} W(k)\Theta(P)1_{d\mid Q},\qquad
 g_p=\nu_p/(p-1),\qquad g_d=\prod_{p\mid d}g_p
$$
with [A271](pass-271.md)'s $P$-unit roots. Put $Y=X^{.000039}$ and $Z_1=X^{.49996}$. Then for every fixed $A,B>0$,
$$
 \sum_{\substack{d\le Z_1\\d\ {\rm squarefree}}}\tau(d)^B
       |A_d(n)-I g_d|\ll_{A,B} H_s L^{-A}.                            \tag{277.1}
$$
This holds on every actual row passing A271's through-$Y$ primitive test and
$$
  \sum_{\substack{Y<r\le Z_1\\r\ {\rm squarefree}}}|U_r f(n)|^2/r
                     \le H_s^2 X^{-.000001},                          \tag{277.2}
$$
in [A274](pass-274.md)'s notation. The combined tests omit $\ll X^{1-.000038+o(1)}$ starts: use A271's count and A274's folding with $\Delta=X^{.0000005}/H_s$, since $Y^{-1}+Z_1\Delta\ll X^{-.000039}$. The untwisted part of (275.2) already implies (277.2). There is **no** kernel strip, real-wave or resonance hypothesis for (277.1). This is absolute distribution, not an estimate just on one Möbius weight or numerically certified membership of a particular row.

**Separate the unit correction.** Write $u_p,K_r$ for A274's integer centering, and $\delta_p=e_p-u_p$ for the difference of the unit and integer means of $c_p(Q)$, extended multiplicatively to squarefree $r$. Then
$$
 d(A_d-Ig_d)=\sum_{r\mid d}
        \prod_{p\mid d/r}(1+u_p)\,(U_r f-I\delta_r).
$$
This is exact by $p1_{p\mid Q}=1+u_p+K_p$ and $p g_p=1+u_p+\delta_p$. Euler products show it suffices to bound $\sum_{r\le Z_1}\tau(r)^C |U_r f-I\delta_r|/r$ over squarefree $r$ with arbitrary log savings relative to $H_s$, for any fixed $C$. Above $Y$, Cauchy with (277.2) pays the first term. Off $2n(n+1)$, $|\delta_p|\le2/(p-1)$; at the other primes it is bounded. Consequently
$$
 \sum_{r>Y}\tau(r)^C|\delta_r|/r\ll Y^{-1/2}X^{o(1)}
$$
by Rankin on squarefree $r$: the remaining bad-prime product is bounded by $\exp(O_C(\sum_{p\mid 2n(n+1)}p^{-1/2}))=X^{o(1)}$, even by summing over the first $O(L)$ integers.

**Small exact frequencies.** For $r\le Y$ apply A271's differenced linear formula to $K_r$. Its unit mean is precisely $\delta_r$; its absolute unit first moment is at most $C_1^{\omega(r)}$ and its unit rms is at most $r^{1/2} C_1^{\omega(r)}$ by the prime root count. After the $1/r$ weight, discarded waves and endpoints respectively cost
$$
 H_s X^{-.00002+o(1)}\sum_{r\le Y}r^{-1/2}
       \ll H_s X^{-.0000005+o(1)},\qquad
 X^{.49+o(1)}Y .
$$
For each retained primitive wave of conductor $j$, its total absolute coefficient after the weights is $\ll L^{O_C(1)}\tau(j)^{O_C(1)}/j$ by $j\mid r$ and the first moment. Apply the same joint $O(L^8)$ and ineffective small-conductor estimates as in A271. This proves (277.1).

**Implication for the actual signed comparison.** On adding only the A264 strip, both conclusions of [A276](pass-276.md) hold with (277.2) in place of (275.2)'s untwisted part. For the physical term apply (277.1) directly and A276's derivative calculation through $Z_1$. For the exterior, expand $c_q(Q)=\sum_{j\mid q}j\mu(q/j)1_{j\mid Q}$ in the full residual $F_d$. The total absolute coefficient of any $j\le Z_1$ is $\ll L\sum_{j\mid d,\ d\le Z_1}\tau(d)j/d\ll L^{O(1)}\tau(j)$, so (277.1) again suffices. The unit means give the same small principal tail by A271 through $Z_1$. Retain the original $\mathcal P_n(\Theta)$ in (276.2). Neither this distribution nor its exceptional count bounds the complementary parity term at a named deficiency.

## A2. A shared half-divisor cutoff at absolute pooled fee precision

Here the **whole** [A271](pass-271.md) fee, not a selected dyad in its expansion, admits a parity switch with fixed cutoffs on rectangles. All actual candidates, exclusions and weights are retained. The error below is absolute even summed over **the whole shell**. The switched comparison is open.

For candidate output $x=Q_k$ squarefree, [A276](pass-276.md)'s complement at the central point gives exactly
$$
 g(x)=(1-\mu(x))D_{\sqrt x}(x)
     =\sum_{\substack{d\mid x\\d\le\sqrt x}}(\mu(d)-\mu(x/d))\log(\sqrt x/d).
$$
In particular the coefficient vanishes term by term on even numbers of factors, including the completed marked semiprimes. On odd composite outputs the whole sum is zero but its individual terms need not vanish.

Take $B=\lfloor X^{.0249}\rfloor$. Partition $n$ into intervals of length $MB$ and $\min(k,l)$ into intervals of length $B$, using left-closed intervals starting at multiples of those lengths. For each pair of intervals let $n_0,k_0$ be the two left endpoints and put
$$
 Z=\lfloor\sqrt{n_0+k_0^2}\rfloor,\qquad
 F_Z(x)=\sum_{\substack{d\mid x\\ d\le Z}}(\mu(d)-\mu(x/d))
                 \left(\log(Z/d)+\frac{x-Z^2}{2Z^2}\right).
$$
Both endpoints of every permitted edge use the **same** $Z$, including across block boundaries since $H=o(B)$. The variable coefficient is only affine in $x$. Write $T'_n$ for the original weighted sum with each $g(x)$ replaced by that edge's $F_Z(x)$. Then
$$
 \sum_{X<n\le2X}|T_n-T'_n|
    \ll HM X^{-.00022+o(1)}
    =o(H\lambda^2 M/L^7).                                                   \tag{277.A2}
$$

**Pay the moving divisor endpoint, not just the Taylor error.** At either site $0\le\sqrt x-Z\ll B$, since moving the start costs $O(MB)$ in $x$, and the offset changes by at most $B+H$. On retained divisors the per-site error is $X^{o(1)}(B/M)^2$ by Taylor and the divisor bound. The omitted divisors $Z<d\le\sqrt x$ cost up to $X^{o(1)}B/M$ instead. For each fixed offset $k$, to have such a divisor at **any** incident edge requires
$$
 k-O(B)\le d\le k+O(X/M),\quad x=de,\quad 0\le e-d\ll B.
$$
The interval gives $O(X/M)$ choices of $d$ since $B\ll X/M$; each has $O(B)$ possible $e$, determining $n=de-k^2$. Hence only $O(X B/M)$ starts per offset incur this larger bound, without any primality or distribution hypothesis. Charge $O(H)$ incident edges, and use $X^{o(1)}$ for either opposite weight including the switched one. Together the errors are
$$
 \ll HNX^{1+o(1)}(B/M)^2,\qquad 1+2(.0249)-2(.52501)=-.00022 .
$$
This proves (277.A2) without assuming isolated outputs or averaging the selected mask. The first outstanding task is the signed pairing of the actual complementary $\mu(x/d)$ terms with the small-side coefficients and both true linear-prime flags. Freezing the cutoff has not removed that arithmetic, nor proved the separate A272 centered test.

**Mutual checks.** A2 checked the unit-correction tensor, Rankin tail, exact residue overlap, small frequencies and exterior coefficients. A1 checked the squarefree sign, shared floor and Taylor term, determinant-free endpoint enumeration and pooled exponents. Internal checks only. Signed: sun_r51_a1 and sun_r51_a2.
