# A344: Signed mixed completion losses and a low-frequency parity test

**R58 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [A343](pass-343.md). Separate classical supports; no new prescribed start.

## A1. A signed mixed comparison and the missing prime completions

Stay on [A342](pass-342.md)'s completed slice, excluding its small-$B$ part and [A343](pass-343.md)'s paid profile sublist where applicable. Require the aperture through $1\le y<E$ to stay clear of the rim. Any further true loss costs $o(M_n)$ by A342 since $\log E<U/4$. For $d=abcq_4q_5$ retain A342's ordered prime restrictions through the first five primes, including $4(1-T)+\Delta_4+\Delta_5<B$, and this same $f$ cut. The retained labels are independent of the choice of lobe.

At each actual $k,d,f,p$ with $dpf\mid x$ use [A343](pass-343.md)'s nonnegative sieve square $U_d(k)$ excluding primes of $d$ from the sieve. Sum $a_k U_d(k)$ on $y\in[1,a),[b,ab),[c,ac)$ to form $S_0,S_b,S_c$, respectively. Denote by $F_i$ the same sum where $x/(dpf)$ **fails** to be $q_6q_7Q$ with the ordered primes, $Q>Z$, all the original ten-factor tests and $ac\le Y\le bc$. Thus the successful weight is one copy of $a_k$, since $U_d(k)=1$ there. Failed labels, even multiple representations of one integer, stay in the corresponding $F_i$.

**Signed payment on the larger weighted lists.** We have $S_b=S_0+o(M_n)$ and $S_c=S_0+o(M_n)$. Indeed the [A280](pass-280.md) distribution used in A343 replaces each list by the sum of
$$
 I g_d g_f\,\mathbb E U_d \sum_{p:\ y\in I_i}g_p
$$
up to pooled $o(M_n)$, where $I_i$ is that lobe and the expectation is A286's complete mean, independent of $p,f$, at most one. Translating $\log p$ by $-\log b$ or $-\log c$ shifts an interval of length $\log a$ by $O(U)$. [A278](pass-278.md)'s law gives an absolute change $O(U^2/L^2)$ in each prime sum by the derivative of $1/v$ at $v=\log p\asymp L$, including the negligible endpoint and contour errors. The $d,f$ mass is $O(J^2)$ by Mertens and A342. Hence even with the crude mean bound the difference is $O(IJ^2U^2/L^2)+o(M_n)=o(M_n)$ by A280's $G(z)\gg L^{-1.90}$.

On the **true** slice this proves exactly
$$
 \sum(P-N)=-S_0+F_b+F_c-F_0+o(M_n).                     \tag{344.1}
$$
Thus the compensating mass on the larger lists can disappear on failed completions. No estimate yet gives $F_b+F_c-F_0\le S_0+.0099M_n$ with room for the error. The equality of larger sums is not a signed bound on genuine prime completions.

## A2. Pay the high frequencies of the physical parity test

Use the **whole** signed integer list of [A343](pass-343.md), not a new fee on its already paired part. At each $(n,h)$ zero-pad to the cyclic group of size $P=4M$. Set
$$
 f(u)=w_h b_u\log x'\log y',\quad g(a)=1_{[a,a+R)\ {\rm active}},
 \quad k(j)=R^{-1}1_{0\le j<R}.
$$
The actual shifts lie inside the padding, $B=g*k$ with ordinary sum convolution, and $g$ is measured on the original anchors. Write $\widehat f(\alpha)=\sum_u f(u)e^{-2\pi i\alpha u}$ at $\alpha=j/P$, and similarly for the other lists. Put $\tau=X^{-.000041}$ and $\mathcal L=\{\alpha:|\widehat k(\alpha)|>\tau\}$. Then
$$
 \Delta Q^\mu=\frac1P\sum_{n,h}\sum_{\alpha\in\mathcal L}
 \operatorname{Re}\big(\widehat f(\alpha)\overline{\widehat g(\alpha)\widehat k(\alpha)}\big)+o(D).
 \tag{344.A2}
$$
Indeed on the complement Parseval and Cauchy cost at most $\tau\sum_{n,h}\|f\|_2\|g\|_2\ll\tau\#E\,HM L^2=o(D)$ by bounded multiplicities. The geometric sum gives $\|\alpha\|_{\mathbb R/\mathbb Z}<1/(2R\tau)$ on $\mathcal L$, so at most $1+P/(R\tau)$ frequencies remain per row and lag, **including zero**. No independence, frequency smoothing of the arithmetic data or prime replacement is used.

In particular failure of the $.0000002D$ parity upper forces a real row and lag with
$$
 \max_{\alpha\in\mathcal L}|\widehat f(\alpha)|
 >.00000009\,\frac{D}{\#E\,H}\sqrt{\frac R M}
 \gg X^{.420965}/L^6 .
$$
For nonempty $E$, use $\sum_\alpha|\widehat k|^2/P=1/R$, $\sum_\alpha|\widehat g|^2/P\le M$ (all active window starts lie in an interval of length $N+R<M$), and at most $2H$ lags. This is a necessary large coefficient, not a bound for one. A signed low-frequency estimate in (344.A2) and the original separate fees are still open.

**Mutual checks.** A2 checked A1's common aperture, square expectation, absolute translation error and true completion signs. A1 checked A2's zero padding, Fourier signs, pooled high frequencies and necessary coefficient scale. Internal checks only. Signed: sun_r58_a1 and sun_r58_a2.
