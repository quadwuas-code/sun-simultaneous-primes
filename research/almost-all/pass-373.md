# A373: A sharper same-prime normalizer and blockwise signed rejection

**R61 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [A372](pass-372.md). Separate classical comparisons; no new prescribed start.

## A1. Sharpen the translated lists by a uniform square normalizer

In [A372](pass-372.md) keep the same $j,p,d$ but use the [A286](pass-286.md) square sieving through its **whole radius** $V=e^{dU/8}$. Both missing primes on a success exceed $V$ by [A342](pass-342.md), since $d\le B<1/2$. Its modulus budget is unchanged. Thus (372.A1) still applies to the new $S$ on all three lists, without adding the old sums.

For $z=X^{.24995}$ the new complete mean is uniformly
$$
 (e^\gamma+o(1))G(z)\frac{\log z}{\log V}
$$
with Euler's constant $\gamma$. Here is a direct check including ramification. Set $g_q=0$ temporarily on the six marks. The normalizer is $\sum_{s\le V} h(s)$ for squarefree-supported multiplicative $h$ with $h(q)=g_q/(1-g_q)$. Factor $h=h_0*b$ by Dirichlet convolution, $h_0(s)=s^{-1}\sum_{a\mid s}\chi(a)$ for $\chi=\chi_{-4}$. The local series of $b$ is
$$
 (1+h(q)t)(1-t/q)(1-\chi(q)t/q).
$$
By [A367](pass-367.md) all nonconstant coefficients are $O(q^{-2})$ except possibly the linear one at $q\mid 2jn(n+1)$, bounded absolutely by $(1+\chi(q))/q+O(q^{-2})$.

Consequently $\sum|b(s)|\ll\ell$, $\sum|b(s)|\log s\ll\ell^2$, and $K=\sum b(s)\gg1/\ell$: multiply the absolute or signed local factors, splitting exceptional primes at $L^2$. Below it use $\sum(1+\chi(q))/q\le\log\ell+O(1)$ and the log-weighted sum $O(\ell)$; above it use $\sum_{q\mid 2jn(n+1)}\log q=O(L)$. Finitely many small signed factors are uniformly positive. Now $\sum_{s\le v}h_0(s)=L_0\log v+O(1)$ by summing $\chi(a)/a$ first as in A367. Thus the normalizer is $L_0 K\log V+O(\ell^2)$, including the tail by the log moment. This is a relative asymptotic: $d\ge4(1-T)\ge16/(\log\ell)^3$ by [A331](pass-331.md).

The Euler product for $L_0$ converges by A367's prime tail and taking the limit from the right of one. Hence $L_0 K=(1+o(1))e^{-\gamma}/(G(z)\log z)$ by ordinary Mertens, restoring the marks at negligible relative cost; the $b$ factors above $z$ are $1+o(1)$ in product. Taking the reciprocal proves the mean. This reduces the reservoir used to test actual completions; it does not force the completions themselves.

## A2. A signed rejection identity inside the actual larger blocks

Keep [A372](pass-372.md)'s $d_J$ and signs. The at most two clipped blocks per $(n,h)$ cost $O(\#E\,H H_* L^2)=o(D)$ absolutely. In a full block fix $p',a_1,q',r'$, their joint root modulo $b=p'a_1q'r'$ and the layer as in [A363](pass-363.md), for each tuple represented by either genuine unused side. Denote the tuple including $J$ by $\rho$. Keep the **original** unused counts $C_{\rho,-},C_{\rho,+}$ (before the second injection). They sum with opposite signs to $d_J$.

Let $U=X^{.0000668}$. For diagnosis count slots $(u,t')$ in that class with $t'\in I_\pm$ prime distinct from the tags, $t'\mid y'$ and
$$
 P^-\!\left((n+u-h)(n+u)\,x'\,y'/(q'r')\right)>U.
$$
Write $N_{\rho,\pm}$ for these counts. Each true unused copy is one such slot, not conversely. The [A305](pass-305.md) two-sided truncation applies: at $q',r'$ the lift of $y'/(q'r')$ has unit slope since a true linear prime $n+u$ prevents ramification; the other factors there are fixed and admissible. The remaining sieve primes give at most six forbidden classes, $p',a_1,t'>U$, and the local product is $\gg L^{-6}$. Per terminal root the physical length is
$$
 H_*/(bt')\gg X^{.316959-.104805-.104804-4/2200000-.104}
       >X^{.003348},
$$
eventually, above the $U^{50}X^{o(1)}=X^{.00334+o(1)}$ rounding. Thus [A305](pass-305.md)'s $10^{-6}$ relative errors apply around the common root length $H_*/b$ times the local product and each respective bare terminal mass. Omitting $p',a_1$ costs $o(1)$ in those bare masses. On profile [A300](pass-300.md) gives $N_{\rho,+}\ge2.9999 N_{\rho,-}$.

For $F_{\rho,\pm}=N_{\rho,\pm}-C_{\rho,\pm}$ keep **every** failed slot, including duplicates with wrong tags or layer and any already consumed copy. Exactly
$$
 d_J=\sum_{\rho\ {\rm in}\ J}
 [F_{\rho,+}-F_{\rho,-}-(N_{\rho,+}-N_{\rho,-})].
$$
The positive part is taken only after this sum, including exact off-profile terms. The rough lead is not genuine favorable capacity and is not charged separately.

**Mutual checks.** A2 checked A1's convolution, exceptional-prime product, log moment and radius. A1 checked A2's lifted sieve at both small primes, tag exponent, uniform slot ratio and unused-copy identity. Internal checks only. Signed: sun_r61_a1 and sun_r61_a2.
