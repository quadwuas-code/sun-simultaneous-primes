# B063: Positive denominator smoothing and a log-sharp aligned parent scale

**45/100 (+0).** B1 prices a signed part of the genuine Fourier integral on every start. B2 obtains a pointwise two-sided estimate on a conditional rough parent, not a lower bound on prime rows. Both arguments were mutually checked.

## B1. A positive denominator average using every rational through the cutoff

Use [B062](pass-062.md)'s genuine prime integral $\mathcal I_n$, at either the near-linear or the **high-half** scale $U$. Write $K=\exp(L^{.35})$. Let $I_q$ be its signed integral over the arcs of radius $K/U^2$ at **all** reduced fractions of denominator $q$; these arcs for $q\le K$ are disjoint. We give one common decreasing weight $\lambda(q)$, independent of the start and of any exceptional character, such that for **every** $Y<n\le2Y$
$$
 \sum_{q\le K}\lambda(q) I_q\gg U\,C_K(n)/\log K
 \gg U/(\log K)^2.                                                \tag{1}
$$
Here $C_K$ is B060's Euler product with cutoff $K$. Every $q\le\sqrt K$ has weight bounded below by an absolute constant, every $q\le K$ has weight $\gg1/\log K$, and $\lambda(1)=1$. If the common Page character does not occur at conductor $\le K$, or has both signs negative on at least $1/8$ of its legal offsets, the first lower bound improves to $\gg U C_K(n)$.

Put $\sigma=1/\log K$. Define a completely multiplicative $b$ by $b(s)=1/s$ for primes $s=2,3$, $b(s)=(s+1)/(s-1)^2$ for primes $s\ge5$, and write
$$
 B(x)=\sum_{m\le x}b(m),\qquad
 \lambda(q)=q^{-\sigma} B(K/q)/B(K).
$$
For $x\ge1$, $B(x)\asymp\log(2x)$ by harmonic comparison below and the Euler product above, since $b(s)=1/s+O(s^{-2})<1$. This proves the weight properties.

**Principal contribution.** Repeat the actual-prime evaluation through (3) of B062 with **all** $q\le K$, keeping the common Page correction whenever $w\mid q$ (including $w$ above B062's earlier active threshold). The cumulative prime errors still absorb every fixed power of $K$, and extension costs $O(UK^{-5})$. The principal unit means are multiplicative squarefree coefficients $a(q)$, zero at higher powers, with
$$
 a(s)=\frac{1-s\rho_n(s)/(s-1)}{s-1},\qquad -b(s)\le a(s)\le1/(s-1).
$$
The lower inequality uses $\rho_n(2)=0$, $\rho_n(3)\le1$ and $\rho_n(s)\le2$ otherwise. Put $a_\sigma(q)=q^{-\sigma}a(q)$ and
$$
 A_v(x)=\sum_{\substack{q\le x\\(q,v)=1}}a_\sigma(q)B(x/q).
$$
These sums are **nonnegative and increasing**: their coefficients after convolution with $b$ are multiplicative, equal at $s^j$, $j\ge1$, to
$b(s)^{j-1}(b(s)+\mathbf1_{s\nmid v}a_\sigma(s))$.

In fact $A_1(K)\asymp B(K) C_K(n)$. The unrestricted coefficient mass on integers supported on primes $s\le K$ is
$$
 \prod_{s\le K}\frac{1+a_\sigma(s)}{1-b(s)}\asymp(\log K) C_K(n),
$$
since $\sum_{s\le K}|a(s)|(1-s^{-\sigma})\ll \sigma\sum_{s\le K}(\log s)/s\ll1$. It gives the upper bound. Restrict the product instead to $s\le K^\delta$ for a small fixed $\delta>0$: it is still comparable by Mertens, with constants depending on $\delta$. Under the normalized nonnegative coefficients there, the expected log of the integer is $\ll\sum_{s\le K^\delta}(\log s)/s\ll\delta\log K$ by the displayed geometric local coefficients. Choosing $\delta$ small leaves at least half the mass at integers $\le K$. This proves the lower bound.

**Why even a nearly complete local suppression cannot erase the weighted integral.** Suppose there is a common character with $w\le K$. In B062's continuous integral at $x$ put
$$
 D_w=\prod_{s\mid w}(1+a(s)),\qquad
 G_w=\mathbb E_{k\bmod w\ {\rm legal}}
 (1-\chi(n+k)(n+x)^{\beta-1})(1-\chi(n+k^2)(n+x^2)^{\beta-1}).
$$
The exact multiplier, before division by $B(K)$, is
$$
 A_1(K)+w^{-\sigma}D_w(G_w-1)A_w(K/w).                              \tag{2}
$$
Indeed the character contribution is supported on multiples of $w$. Any extra prime power beyond the conductor at a conductor prime vanishes by averaging the quadratic output unit variable over its last digit at primitive additive frequency. Away from $w$ the independent principal local means remain. At $w$ itself the correction is $D_w(G_w-1)$ by summing over divisors of $w$ as in B062: no proper divisor has a correction by primitivity. This proves (2), including nonsquarefree conductors.

For $s\nmid v$, monotonicity gives
$$
 A_v(x)=A_{vs}(x)+a_\sigma(s) A_{vs}(x/s)
 \ge(1+a_\sigma(s))A_{vs}(x/s).
$$
Apply successively at the primes of $w$, and decrease $K/\operatorname{rad}(w)$ to $K/w$. Since $1+a(s)\le2$,
$$
 w^{-\sigma}D_w A_w(K/w)
 \le A_1(K)(w/\operatorname{rad}(w))^{-\sigma}\prod_{s\mid w}
 \frac{s^{-\sigma}(1+a(s))}{1+s^{-\sigma}a(s)}
 \le w^{-\sigma/2}A_1(K).
$$
For the last inequality each displayed factor is at most $2/(1+s^\sigma)\le s^{-\sigma/2}$, and the omitted extra prime-power damping only helps. Now $G_w\ge0$ always, and $1-w^{-\sigma/2}\gg1/\log K$ since $w\ge2$. This proves (1); if $G_w\ge1/8$ the same argument gives the stronger bound.

The price is explicit: the remaining integral includes **both** the exterior of the arcs and the unassigned fractions $1-\lambda(q)$ within them. It must be negative on a failed input. The damping may move a real exceptional bias into that remainder; (1) is not a lower bound on the full integral, nor on every sharp cutoff.

## B2. The correct small scale on a joint-rough parent, pointwise

Assume [B062](pass-062.md)'s aligned branch, including the nonmatching-kernel condition and $\Delta\le L^{-4}$. This is conditional on a sufficiently close Page zero; we make no claim it exists. There is an absolute fixed $a\in(0,.001)$ such that at **each** such input
$$
 \sum_{\substack{n/2<k\le n\\P^-(pQ)\ge Y^a}}
 \lambda_\chi(Q)(\log Q)/2 \asymp \Delta H_n.                       \tag{B}
$$
In particular [B061](pass-061.md)'s **actual prime** weight $0\le T_n\le M_n\ll\Delta H_n$ pointwise, without any extra power of $\log Y$. The lower bound in (B) is **not** on prime $p$, and uses a smaller roughness threshold than $.10$. It gives no lower for $M_n$.

**The character tail costs exactly one small factor up to constants.** Put $\xi(d)=(\frac{-n}{d})$ on odd integers and zero on even integers, so $\psi=\chi\xi$. All three are nonprincipal real characters with moduli at most $Y^2$ eventually. For $z=Y^a$ write
$$
 P_\omega(z)=\prod_{s<z}(1-\omega(s)/s)^{-1}
$$
over primes. Uniformly in the indicated inputs,
$$
 L(1,\chi)/P_\chi(z)\asymp_a\Delta,\qquad
 L(1,\psi)/P_\psi(z)\asymp_a1.                                   \tag{C}
$$
Here are details to avoid an uncontrolled relative error near the zero. For $\omega=\chi,\xi,\psi$, use [Zaman, Lemma 2.2](https://arxiv.org/pdf/1502.05679#page=7) for the inducing primitive character and take real parts. On $1\le\sigma\le2$,
$$
 L'/L(\sigma,\omega)=\sum_{\rho_\omega}\Re(\sigma-\rho_\omega)^{-1}+O(L),
$$
with nontrivial zeros of the primitive function. The omitted Euler factors cost $\ll\sum_{s\mid 4nw}(\log s)/(s-1)\ll L$. At $\sigma_0=1+c/L$ for a small absolute $c>0$, the sum over all three zero lists is $\le L/c+O(L)$, with the implied constant independent of $c$: the Euler coefficients in the negative log derivative of $\zeta L_\chi L_\xi L_\psi$ are $\Lambda(j)(1+\chi(j))(1+\xi(j))\ge0$. The single $\beta$ term is $L/c+o(L)$ for fixed $c$. Every remaining zero must have $|1-\rho|>2c/L$ for small enough $c$, since otherwise its term would be at least $L/(9c)$. Their nonnegative terms at every $1\le\sigma\le\sigma_0$ are at most nine times those at $\sigma_0$ by distance comparison. Thus after subtracting the single pole $1/(\sigma-\beta)$ from $L'/L(\sigma,\chi)$, both log derivatives for (C) cost $O(L)$. Integration leaves the ratio $(1-\beta)/(\sigma_0-\beta)\asymp_c\Delta$ for $\chi$ and no such factor for $\psi$. Finally $L(\sigma_0,\omega)\asymp_{a,c}P_\omega(z)$ by the Euler product: $\sum_{s<z}(1-s^{-c/L})/s\ll1$ and $\sum_{s\ge z}s^{-1-c/L}\ll_{a,c}1$ by partial summation and the prime counting upper bound. This proves (C).

**Sieve at a fixed power.** By B062's definitions and (C),
$$
 \frac{\varphi(w)}w\,\mathcal A\prod_{\substack{s<z\\s\nmid w}}(1-g_s)
 \asymp_a \Delta\prod_{s<z}(1-\nu_s/s)
 \asymp_a \frac{\Delta}{L} V_n(Y^{.10}).
$$
Indeed $w<z$ eventually, $\nu_s=1$ on primes of $w$, and the correction product for $s\ge z$ is $1+o(1)$ by the $1+O(s^{-2})$ good factors and $1+O(1/s)$ at the $O(L)$ bad primes. For the second comparison use $1-\nu_s/s=(1-1/s)(1-f_s(n))$, Mertens and the dimension-two product comparison of [B001](pass-001.md).

For fixed nonnegative smooth majorant and minorant of the $k/Y$ interval with integrals bounded above and below, apply [B015](pass-015.md)'s Bonferroni blocks $[z^{2^{-j-1}},z^{2^{-j}})$, omitting primes of $w$, at even orders $h+2j$. One can use finitely many fixed minorants by compactness as $n/Y$ varies in $[1,2]$. The block sums $\sum g_s$ and inverse survival products are bounded by absolute constants by B062 and Mertens (the finitely many small primes have uniform positive survival). Choose $h$ large and fixed so the summed factorial relative errors, including lower corrections, are below $1/4$; then choose $0<a<.004/(2h+5)$. All tests have modulus at most $Y^{.004}$, with each coefficient bounded by $O(1+\log L)$ since each squarefree divisor determines its block subsets. The total additive error from B062 is $\ll Y^{.994}(1+\log L)$, negligible by [B056](pass-056.md)'s lower $\Delta\ge Y^{-o(1)}$. Multiplying by the comparable log weight proves (B), including its actual-prime upper consequence. No claimed constant here is small enough to pay the council's $.005$ debit.

Joint B1/B2 signoff.
