# B286: Remove singular translates and expose a signed high-block obstruction

**R52 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 280](handoff-280.md). The two scopes are distinct; no cross-credit.

## B1. Price the degenerate translates at the fixed root, not just in the mean

Use exactly [B285 (203)](pass-285.md)'s $D,\Psi,\mathcal F,E$ on [B282 (197)](pass-282.md). A **stronger sufficient** test for the remaining one-sided gate is $|\mathcal F|^2\ll X^{-.077+o(1)}$. Its exact expansion is
\[
 \sum_{\alpha,\delta} b_\alpha\overline{b_\delta}
 \prod_{p\mid E}\ \sum_{t\bmod p}\Psi_p(t)C_{p;\alpha,\delta}(t),
\quad C_{p;\alpha,\delta}(t)=\frac1p\sum_{y\bmod p}
   \chi_p(Q_\alpha(y+t)Q_\delta(y)).                              \tag{204}
\]
Here $\Psi_p$ is the **actual** nontrivial local factor. The following deletions together cost $O(X^{-.0771+o(1)})$ in (204), not in an untwisted proxy.

**Unequal radii first.** Each complete local $t$-sum is bounded by four: it is a product of two normalized Fourier transforms of the two quadratic characters at $\Psi_p$, each bounded by two by (200) and Weil. Delete all pairs where $u_\alpha u'_\alpha=u_\delta u'_\delta$ at any $p\mid E$. Indeed the product for the second triple is
$1/(h^2\gcd(v,v')^2cc')$. For fixed first triple and fixed second $v,v',c,c'$ this forces the second $h$ into two classes modulo $p$, hence $O(1+X^{.3285+o(1)}/p)$ possibilities. The individual weight bound of B285 and $p>X^{.2216}$ give total partner weight $\ll X^{-.1488+o(1)}$. Summing against the first weights pays the deletion, **before** opening incomplete $t$ ranges. No translated quadratics can now be identical, since translation preserves the discriminant.

**Shared roots and thin shifts.** At every local factor exclude the at most four $t$ for which the two quadratics share a root over the algebraic closure. There can be only one shared root and it is rational by Frobenius. Removing its square leaves two distinct linear factors, whose quadratic-character sum is $-1$ by the invertible ratio substitution; the removed point changes this by at most one. Thus each such $C_p$ costs at most $2/p$. Also remove any specified set of at most $X^{.0337}$ local translations per pair and prime, for instance all centered $|t|\le X^{.0337}/3$. B285's quartic Weil bound pays $O(X^{.0337}/\sqrt p)=O(X^{-.0771})$. Use a telescoping difference of local products: the other complete local sum costs at most four, or four plus the just-bounded error after deletion. This does **not** sum an absolute local bound over another full prime.

On the residual local products we can additionally remove any $X^{.1445}$ joint translations per pair by $O(E^{-1/2})$ each, since $E>X^{.4432}$. Thus the only unpaid terms of this sufficient test use distinct discriminants and **squarefree quartics at every exceptional prime** on a broad range of translates. The $X^{-.077}$ upper is not proved there. No estimate for one physical prime row follows from the mean over characters.

## B2. A genuine obstruction to asking the remaining high block to repay the low loss

On [B285](pass-285.md)'s actual bins keep the exact cut $ve\le X^{.889}$, coefficients and normalization. There is a **different** stop from the large numerical lower in that pass. It comes from the sign of the remaining high list after matching both sides. Write $D=d_v$ for the number of prime factors of $r$ through $X^{.749}$ (not the earlier price $D$). If $D>0$ let $p_0=P^-(r)$. In the original high sum put in $H_{<6}$ every atom with $\omega(e/(e,p_0))\le5$ and put the rest in $H_{\ge6}$. Use the identical reduced order on low atoms; always put the sole $D=0$ term on the lower-order list. Then
\[
 L_{\rm true}+H_{<6}>-.270702,\qquad
 H_{\ge6}<.0000016 .
\]
Thus if one discards the remaining positive information in the first bound, a sufficient independent lower on $H_{\ge6}$ would be $.238302$ (strict $.239982$). **That particular route is impossible.** This is not a refutation of the original comparison or an upper on the unrestricted $H$.

**Exact proof.** For $D>0$ pair every subset $A$ of the counted primes other than $p_0$ with $A\cup\{p_0\}$, allowing low–low, low–high and high–high pairs. On two-prime marks in units of $\log r$, orders $|A|=0,1$ give $-1/2+\kappa w_{p_0}/2$ and $\kappa W_A/2$ respectively by B281. Orders $2$ through $5$ give zero. This includes B284's actual high twin; no such atom is credited twice. On the exact $.129$ surviving prime mark only the empty pair gives a nonzero sum through order five, namely $+1/2$ in $\log Q$ units. For $D=0$ the respective coefficients are $3,-3$. If $W=\sum_{p\mid r}w_p$ with $w_p=(1-\log_Xp/\beta)_+$, the combined lower-order list therefore has coefficients
\[
 -1/2+\kappa W/2+(7/2)1_{D=0},\qquad
 +1/2-(7/2)1_{D=0}.
\]
It exceeds $-.0841-3(.0622)$ in total by B283's unit and singleton price and B272's $N_*$ upper. The residual low list $L_{\ge6}$ on prime marks is empty; on two-prime marks it has only orders $6,7,8$, where only seven is negative. Thus $L_{\ge6}\ge-D_7>-.0000016$, proving the first bound.

On each mark the full sum of three cosines is $-1/2+(7/2)1_{7\mid D}$. Subtracting the lower-order list yields
\[
 L_{\ge6}+H_{\ge6}=-\tfrac72(\mathcal A_2+\mathcal A_1),
\]
where the two true masses on $D>0$, $7\mid D$ carry respectively $(\kappa W-1)\log r$ on two-prime marks and $\log Q$ on surviving prime marks, in $LV_D$ units. They are nonnegative by [B279](pass-279.md). The second bound follows. Each high atom with reduced order at least six is retained, even for $D$ not divisible by seven; only the **joint** list cancels there.

The first retained high range still starts at $s=\log_X e>\beta$ with six other primes before adding the least. On $D=7$ with all seven factors counted and no unseen prime, those six alone have sum at least $(6/7)(1.459)$. Hence near the $\beta$ boundary a seven-count contribution would need a prime above $X^{.749}$ too. This separates two real arithmetic cases, not a claim that either occurs. The actual positive lower-order information and both weighted alias masses matter; neither a sieve-headroom argument nor an independent high sign can replace them.

**Mutual checks.** B2 checked the exact fixed-character product, equal-radius frequency count, shared-root prices and both translation thresholds in (204). B1 checked all order-five pairings across the true cutoff, the seventh-order loss, the alias sign and the precise limit of the high-block obstruction. Internal checks only. Signed: sun_r52_b1 and sun_r52_b2.
