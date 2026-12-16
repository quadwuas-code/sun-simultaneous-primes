# A290: A stronger guarded short floor and a limit on the native variance bound

**R52 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A289](pass-289.md), [Council 280](handoff-280.md). Final numbered pass of 281–290, **not a council**. Both classical tests retain their own physical support and notation. The guarded short rows do not replace the selected native rows. Neither comparison certifies a new prescribed start.

## A1. Stronger uniform short floor and the genuinely unpaid signed interval

Keep all [A281](pass-281.md) short guards including both (280.1) tests, the original actual deficiency and $J_n\le M_n/4$. There is a stronger uniform estimate on this very strip:
$$
 G(z)^{-1}\le L^{3/2+o(1)},\qquad M_n\gg H_s L^{-3/2-o(1)}.
 \tag{290.1}
$$
Indeed set $T=L/\ell^2,\ \Delta=T^{-1/2},\ \eta=1/\log T$. The analytic logarithm of $L(s,\chi)$ from [A264](pass-264.md) is bounded by $T^{1/3+o(1)}$ on $|s-(1+\Delta/8)|\le\Delta/4$. Recenter at $1+\eta\Delta$. Radius $\Delta/16$ fits the old disk, and on radius $\eta\Delta/2$ the Euler series gives $O(\log T)$. Hadamard three circles at radius $2\eta\Delta$ has outer interpolation weight $\log4/\log(1/(8\eta))=o(1)$, hence the logarithm there is $T^{o(1)}$ in magnitude. Cauchy gives $|L'/L(1+u,\chi)|\le T^{1/2+o(1)}$ for $0\le u\le\eta\Delta$. Integrate up to $u=T^{-1/2-\epsilon}$ for any fixed $\epsilon>0$ and majorize by $\zeta(1+u)$ there. Thus $L(1,\chi)\le T^{1/2+o(1)}$. Apply [A280](pass-280.md)'s local product comparison to get (290.1). No change of the zero-free guard or output-wave premise is made.

**Two disjoint choices of row, not two credits.** In [A289](pass-289.md)'s (289.1) now use $c=.49$ on every guarded row: take $b_0=1.5+o(1)$ since $G(4X)^{-1}\ll G(z)^{-1}$, $\kappa=2.02$, $c\kappa=.9898$. The first omitted term is $O(H_s L^{-1.52+o(1)})=o(M_n)$. On rows passing the $(5,2)$ nonexception test use $c=.98$ **instead**, with $F_c=o(M_n)$. For the other rows retain the exact $F_c$. Neither profile is inferred from a genuine deficiency.

**Replay the signed return.** Write $q=P^-(x),r=\Omega(x)$, with $x=Q$ and $b(x)=-A_Z(x)$ on the true rough squarefree composites. Let $\mathcal I_n$ contain precisely the sites of $\mathcal R$ with
$$
 t_c<q\le X^{.1999},\qquad r\ge5,\qquad
        r<80\ \text{or}\ T_n(x)>.08r,
$$
where the last alternative is one parenthesized condition and $T_n(x)$ is [A285](pass-285.md)'s local prime tail. This list has $r<19\ell$ eventually, or $r<13\ell$ on the $.98$ profile, since $T_n(x)\le-\log G(4X)$. Put
$$
 D_n^*=F_c-\sum_{k\in\mathcal I_n} a_k b(x).
$$
Then
$$
 -(.0651+o(1))M_n\le B_n+D_n^*
                     \le (.0041+o(1))M_n .                            \tag{290.2}
$$
Indeed remove $q\le t_c$ by (289.1). On $q>X^{.1999}$ the debit is between $-.061M_n$ and zero by [A284](pass-284.md). On the intervening interval alone use (285.1) for the complementary large arities at absolute cost below $.0041M_n$. This avoids charging any part twice. The narrower individual signs in [A288](pass-288.md) are not added back as a gain.

Thus $D_n^*\le .9348M_n$ would suffice for the original $B_n\ge-M_n$, whereas a surviving tested deficiency would force $D_n^*\ge(1.4349-o(1))M_n$ by A281. The first unpaid five-factor term on $\mathcal I_n$ is $6-h-g$ when $p\le Z$, or $-A_{<m/Z}(m)$ when $p,m>Z$, zero for the other dominant placements. In the edge case a positive debit requires at least two cofactor primes strictly below $m/Z$, by A281. The higher terms are the exact signed band sums of (284.2) with orientation reversed. No estimate of their joint upper, no exclusion of a large-$J_n$ row and no lower on [A270](pass-270.md)'s original full exterior follows. **A 50/100 (+0):** the paid sublists do not establish the target on a designated unresolved start.

## A2. A lower bound on how much the variance upper can cost

Keep the actual [A289](pass-289.md) pieces and selectors. Put
$$
 \mathcal N_n=\sum_{i}w_h\,\#\{k\text{ in }i:V_p(k)\ne0\}.
$$
This counts **real active edges** with their triangular weights. They each occur on exactly one least-prime progression. On every row meeting the local profile below,
$$
 \boxed{\quad P_n^*+R_n^*\ \ge\ .006 L^2\mathcal N_n.\quad}            \tag{290.A2}
$$
This lower is on the **upper envelope**, not the true mixed sum. In particular even a rowwise use of this envelope at the requested budget would need
$\mathcal N_n\le(.0025/.006+o(1))K^2 H\lambda^2 C_n^2/(N L^2)$.
No incidence lower is presumed. If the [A283](pass-283.md) occupancy $t_n\ge5N/\sqrt H$ occurs, sliding there gives $\mathcal N_n\gg Ht_n^2/N$, too large for that use since $H\lambda^2\to0$.

**Profile, with an explicit exception scope.** At every permitted nonobstructed lag require
$$
 |J_{n,h}|\le 10^{-4},\qquad
 \sum_{Y/z<q\le Y,\ q\ {\rm prime}}\Pr(U_q)\pi_q(1-\pi_q)\ge 2\cdot10^{-6}.
$$
Here $U_q,\pi_q$ are [A286](pass-286.md)'s legal set and probability; $\Pr$ is complete uniform measure modulo $q^2$. These two inequalities hold outside $O(1)$ squarefree kernels per shell, **not** automatically on $E$. In fact with $n=ma^2$ and primitive negative-kernel character $\chi_m$,
$\pi_q=(1+\chi_m(q))/q+O(q^{-2})$
apart from primes dividing
$2n(n+1)(4n+h^2)(n+(n-h)^2)$.
Indeed for roots of $F_1$, the two linear exclusions and $F_0$ collision are exactly covered by this list. There are $O(1)$ such primes above $z$ uniformly per lag. Also $\Pr(U_q)=1+O(1/q)$.

By [B038 §B1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/52e5cb53d7a3f0df33273f1119b2cbcb6175694e/research/pointwise-sieve/pass-038.md) with base $X$ and exponent bound $2$, any fixed finite mesh in $\log q/\log z\in[1,A]$, $A=228800$, gives the ordinary $dt/t$ law for these masses to any fixed tolerance outside $O(1)$ kernels depending on mesh and tolerance. Use [A282](pass-282.md)'s finite simplex bracketing including the negligible ties: $J_{n,h}$ is thereby as close as required at **fixed precision** to $\rho(A)\le1/A!$ by its delay integral and monotonicity. The terminal sum is as close as required to $\log(A/(A-1))>4\cdot10^{-6}$. These fixed margins suffice; no sieve-law error at $\lambda^2$ precision is asserted.

**Why the radius cannot be small on many active edges.** For each piece $m_i\gg X^{.25496}$ by $p<X^{.27}$ and the balanced lengths. With [A288](pass-288.md)'s local product $V_h\gg L^{-6}$ at nonobstructed lags, its rounding gives
$D_i\ge(.99)m_i V_h$
since $2(.0234)<.25496$. Let $b_i$ count the active positions. They also have both genuine linear primes. In a separate upper square extend just the two **linear** exclusions from $T=X^{.00197}$ through $X^{.02}$, omitting the progression prime $p$, at radius $X^{.12}$. The complete mean log divisor is at most
$[6(.00197)+2(.02-.00197)]L+O(1)$,
leaving more than $.60$ in the normalizer. Extra primes have two distinct roots since $|h|<T$; their survival costs $(1+o(1))(.00197/.02)^2$ by Mertens, including the possible single omission. The rounding $O(X^{.24+o(1)})$ fits on **each** piece, so $b_i\le .017m_i V_h$.

Thus $S_i^2\le b_i\sum_{k\in i}V_p(k)^2$ implies $\sigma_i^2\ge .98\sum_{k\in i}V_p(k)^2$. The terminal primes exceed $T$, so the conditional probabilities there are unchanged by the original upper square. Dropping $p$ costs $o(1)$ on this fixed profile scale. A288 gives $G_i\ge10^{-6}V_h$, whence
$$
 \sigma_i\sqrt{m_iG_i}\ge
 \sqrt{.98\cdot10^{-6}/.017}\sum_{k\in i}|V_p(k)|.
$$
The center coefficient has magnitude $\le .0001+o(1)$ and every active $|V_p|\ge L^2$ by the integer $c(k)$, proving (290.A2).

**Exact stop.** On *all* $n\in E$, including every possible exceptional name, the variance estimate leaves the following signed comparison open. With the exact A286 definitions and [A288](pass-288.md)'s $Z_p$, the required lower is
$$
 \sum_{n\in E}\sum_{h,p,k} w_h V_p(k) Z_p(k)
 \ \ge\
 \sum_{n\in E}\sum_{h,p,k} w_h V_p(k)(K\lambda/\log y-J_x)
 -.0025 K^2 H\lambda^2\sum_{n\in E} C_n^2/N .
$$
The factor four in (283.A2) restores the $.01$ budget exactly. [A287](pass-287.md)'s low-product deletion leaves the true high prime products and cofactor deviation, not a sign for this sum. The stronger pooled singleton price, the other native edge blocks including the first-band discrepancy, and C134 itself remain unpaid. The exact flagged return is unchanged. No literal start was replaced or inferred from a kernel count.

**Mutual checks.** A2 independently checked A1’s nested analytic disks, Cauchy range, truncation exponents, disjoint arity prices and both signed margins. A1 independently checked A2’s legal root exceptions, finite-band transfer, separate linear extension, active-count bound and exact factor-four return. Both approve the findings and zero score change, not either open inequality. Stop for a separate Council 290 gate; no 291. Internal checks only. Signed: sun_r52_a1 and sun_r52_a2.
