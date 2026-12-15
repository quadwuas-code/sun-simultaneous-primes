# B067: Genuine pointwise power arcs away from ramification; a localized conditional debit

**45/100 (+0).** Both parts address actual prime counts, with different scopes. The first is unconditional at each large input but evaluates only part of the circle integral. The second is conditional and pooled. Neither controls the remaining count for a prescribed failure.

## B1. A positive weighted projection at power denominators with actual primes on both sides

Keep [B066](pass-066.md)'s high half, $U=n/2,\ Y<n\le2Y,\ L=\log Y$, with its prime kernel $\mathcal I_n$ and short weight $V_D$ at $D=Y^{.49}$. Set $R=Y^{.01}$. Write $A^*_R$ for the [B063](pass-063.md) weight $\lambda_R(q)$ with cutoff $R$ on reduced arcs of radius $R/U^2$ at $q\le R$ with $(q,2n)=1$, zero elsewhere. The arcs include **all powers** of permitted primes lying in range. For each fixed $A>0$ and every input,
$$
 \frac{\int A^*_R\mathcal I_n[F]}{U\int W}
 =\sum_{\substack{q\le R\\(q,2n)=1}}\lambda_R(q)a_n(q)+O_A(L^{-A}),
 \qquad F=\Theta\ \text{or}\ V_D.                                      \tag{1}
$$
The sum is comparable to $\prod_{s\le R,\ s\nmid 2n}(1+a_n(s))\gg1/L$ over primes, by B063's positive convolution and small-prime restriction with the excluded coefficients set to zero. Hence the genuine sum on this particular part is positive, while the discrepancy $\Theta-V_D$ contributes negligibly there. The omitted terms include frequencies at the ramified primes; no exclusion of complete cancellation follows.

For $V_D$ use the arc projection in B066 (before subtraction from the full circle). The separation and tail estimates there still apply with $R$ instead of $K$. The replacement of $\bar h_q$ by 1 also persists: $D/(qY^{.1})\ge Y^{.38}$, $\prod_{s\mid q}(1-s^{-.9})^{-1}=Y^{o(1)}$ by the elementary divisor bound, and $\sum_{q\le R}|a_n(q)|\ll L^{O(1)}$.

### Keep the slow zero waves rather than assume power-modulus Siegel–Walfisz

For $T=Y^{.09}$ list all nontrivial zeros $\rho$ with $\Re\rho\ge.8$, $|\Im\rho|\le T$, by primitive character $\chi$ of conductor $d\le R$, with multiplicity, including zeta. If $\xi_\rho=1-\Re\rho$, then
$$
 \sum_\rho Y^{-\xi_\rho}\ll1,\qquad
 \sum_{\rho:\ d\le L^J}Y^{-\xi_\rho}\ll_{J,A}L^{-A}                 \tag{2}
$$
for every fixed $J,A>0$. Indeed [Jutila, Theorem 1 (1.8)](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2) counts $\xi_\rho\le a$ by $\ll(R^2T)^{2.1a}=Y^{.231a}$ up to $a=.2$. Sum in $1/L$ bins (cap the final upper endpoint at $.2$). For the second estimate [Khale, Theorem 1.1 and (2.3)](https://arxiv.org/pdf/2210.06457#page=2) for large and bounded heights respectively, together with [Siegel's bound as recalled in Thorner–Zaman (1.2)](https://arxiv.org/pdf/2108.10878#page=2) for a possible real exception, give $\xi_\rho\gg_J L^{-3/4}$ there. For zeta use fixed modulus 3 or Khale (1.1).

For either scale $Z=Y,Y^2$, on any subinterval of a fixed compact positive multiple of $Z$, replace the log primes of unit class $u\bmod q$ by the continuous density
$$
 \frac{1-\sum_{\rho:\ d\mid q}\bar\chi(u)x^{\rho-1}}{\varphi(q)}\,dx.
$$
The cumulative error is $O(ZY^{-.08})$ per class: difference [Thorner–Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) with common height $T$, retaining the possible real zero in the sum. The constants cancel and imprimitive characters share the same open-strip zeros with their inducing primitive ones. The omitted lower zeros cost $\ll Z^{.8}TL$ by the standard $O(T\log(qT))$ count per character, and the endpoint error is $\ll Z L^3/T+\sqrt Z L^2$. Modulus 1 follows from modulus 2.

Apply this to $p=n+k$ and $m$ in the kernel. The modulation by an arc shift $\theta$ costs $O(R)$ by partial summation. Summing classes costs at most $R$ for each replacement; the unaltered sums and the modeled sums are $\ll Z L$ by (2) and trivial estimation. Integration over measure $O(R^3/U^2)$ therefore costs $\ll U Y^{-.08}R^5 L^2=o(UL^{-A})$.

### Summation over rational centers

For a fixed pair of waves (either may be the constant), with characters $\chi,\psi$ on the linear and quadratic side respectively, write $f(u)=(u-n)^2+n$. The complete multiplier at $q$ is
$$
 T_q=\mathbb E^*_{u,v\bmod q}\bar\chi(u)\bar\psi(v)c_q(f(u)-v)
$$
over independent units, with both conductors dividing $q$. When both terms are constants this equals $a_n(q)$. The remaining continuous integral on $|\theta|\le R/U^2$ is bounded by
$$
 O\big(UY^{-\xi_\rho}Y^{-2\xi_{\rho'}}\big)
$$
with exponent 0 for a constant. Indeed use Cauchy and Plancherel in $\theta$: changing $x$ to $n+x^2$ on $U<x<2U$ makes the first transform's $L^2$ norm $\ll Y^{-\xi_\rho}$ by its Jacobian, and the other norm is $\ll UY^{-2\xi_{\rho'}}$. No zero-height loss occurs. For two constants extend to the entire real line using rapid decay from $V$, as in [B062](pass-062.md), then invert to get $U\int W$.

Let $h$ be the lcm of the two primitive conductors, using 1 for a constant. We have, uniformly for $(q,2n)=1$,
$$
 \sum_{\substack{q\le R,\ h\mid q\\(q,2n)=1}}|T_q|\ll L^{O(1)}h^{-1/7}.     \tag{3}
$$
By CRT a prime $s\nmid h$ contributes $a_n(s)=O(1/s)$ at exponent one and zero above. At exponent one with $s\mid h$, a nonprincipal linear character alone gives $O(1/s)$ by deleting at most two forbidden $u$ from a balanced sum. When the quadratic-side character is nonprincipal, summing $v$ first leaves the average of $\bar\chi(u)\bar\psi(f(u))$ times $s/(s-1)$, with characters extended by zero off the units. This is $O(s^{-1/2})$ by [the multiplicative Weil bound, Theorem 4](https://arxiv.org/pdf/1505.02983#page=10): using a generator, the polynomial $u^i f(u)^j$ has $1\le j<s-1$, and since $s\nmid2n$, at least one of the two distinct roots of $f$ is nonzero and has multiplicity $j$, even if the other is zero. Deleting $u=0$ if necessary costs one term.

At $s^e$ with $e\ge2$, summation in $v$ gives zero unless $\psi$ is primitive locally at $s^e$, by lifting its last digit against the primitive additive frequencies. If primitive, the Ramanujan sum formula leaves $s/(s-1)$ times the same character average at $s^e$. Put $t=\lfloor e/2\rfloor$. On units $1+s^{e-t}z$ the two conjugate characters act as $e((A z)/s^t)$ and $e((B z)/s^t)$ respectively by the additive group law, with $s\nmid B$. Translating $u$ by $s^{e-t}z$ and averaging kills all terms except at
$$
 A f(u)+B u f'(u)\equiv0\pmod {s^t}.
$$
If the leading coefficient $A+2B$ is nonunit the linear coefficient $-2n(A+B)$ is a unit, so there is at most one root by lifting. Otherwise completing the square gives at most $2s^{t/2}$ roots, including at zero discriminant. The normalized bound is $O(s^{-t/2})=O(s^{-e/6})$ or better. These higher powers therefore require exactly the local exponent in $h$, and the product of the local constants costs $h^{o(1)}$ up to an absolute factor. This proves (3).

Every nonconstant wave pair now costs arbitrarily little in total: for $h\le L^J$ at least one zero belongs to (2)'s small-conductor sum, and above $L^J$ use (3) and take $J$ sufficiently large depending on the desired saving. This proves (1). Neither the nonnegative convolution on the selected arcs nor matching the short divisor projection controls the complement on actual short-failure starts.

## B2. Sieve the decoded linear value in the angular debit

In [B066](pass-066.md)'s **conditional** mixed-sign theorem, replace $\Delta\le L^{-4}$ by $\Delta\le c_0$ for a sufficiently small **absolute constant** $c_0>0$, decreasing $\delta>0$ if necessary. Keep $w\le\exp(L^{.30})$, the negative linear and positive quadratic signs, and $Y^{1-\delta}\le J\le Y/100$. The gain is a full logarithm in the composite debit, not an unconditional result.

**Uniformity of the parent.** First allow $\Delta\le c_1$ with $c_1>0$ a fixed small constant. In [B063](pass-063.md)'s three-character argument choose its small $c$ first. At $\sigma_0=1+c/L$ the exceptional term is at least $L/(c+c_1)$ since $(1-\beta)L\le\Delta$ for small $\Delta$. Thus the other zero terms still sum to $O(L)$ with the same absolute allowance plus $L$ if $c_1<c^2$. Choose $c$ small enough for the original distance argument, then $c_1$. The integrated singular ratio remains comparable to $\Delta$. The [Page estimate](https://arxiv.org/pdf/2003.02201#page=2) still applies from $Y^\alpha$ to $4Y^2$ because throughout that range $w\le\exp(\sqrt{\log u})$ and $1-\beta=O(1/L)<b_{\rm DF}/(2\sqrt{\log u})$ for large $Y$ in their Theorem 1.2, and $1-u^{\beta-1}\ll\Delta$ at these scales. B066's parent lower and per-start cap therefore retain fixed implicit constants. The final $c_0$ will be chosen **after** these constants and $\alpha$.

**Use the prime condition before paying for split composites.** Write $E=Y/J$. On B066's squarefree split composites form the following overcount: $Q=ml\in[Y^2/4,4Y^2]$, $Q\equiv a+b^2\bmod w$, $m\le2Y$ prime and $l$ a nonempty ordered product of primes, all individual primes split and $\ge Y^\alpha$. Repetitions are allowed. The multiplicity $A(Q)$ is bounded in terms of $\alpha$, dominates the positive composite weight up to an $\alpha$-constant, and
$$
 N_0=\sum_Q A(Q)\ll_\alpha \Delta^2Y^2/(\varphi(w)L)
$$
by [B065](pass-065.md)'s last-factor count. The nonsquarefree cost is still $O_\alpha(Y^{2-\alpha})$ separately.

In each disjoint radial bin of width $J$ enlarge the permitted $t=\{\sqrt Q\}$ to an interval **of the same length** $10/E$ in $[0,1)$; this is possible since $t=n/(2\sqrt Q)+O(1/Y)$ and the two variables vary by at most $J$. Keep $k=\lfloor\sqrt Q\rfloor\equiv b\bmod w$. For odd squarefree $d\le Y^\kappa$ coprime to $w$, put $T_d$ equal to the count with these restrictions weighted by $A(Q)$ and with $d\mid p=Q-k(k-1)$. Take $\kappa<\alpha/20$ fixed and $\delta<\kappa/4$. We obtain
$$
 T_d=\frac{10}{Ewd}\sum_Q A(Q)\sum_{e\mid d}\left(\frac{1+4Q}{e}\right)+r_d,
 \qquad \sum_d\tau(d)^C |r_d|\ll_C Y^{2-\kappa+o(1)}.             \tag{B}
$$
In particular the constant mode combines all bins **before** distribution of the symbols is needed.

Indeed for fixed $Q\bmod d$, each root $k(k-1)\equiv Q\bmod d$ gives one CRT class modulo $wd$ and an arc of length $10/(Ewd)$ for $\{\sqrt Q/(wd)\}$. There are exactly the indicated number of roots by CRT. Sandwich each indicator by expanding or contracting the arc by $Y^{-2\kappa}$ on each end and convolving with a nonnegative smooth probability bump of that radius. The constant error summed over $d$ costs $O(Y^{2-\kappa+o(1)})$ by the root bound, with no bin multiplicity. The nonzero coefficients have total absolute sum $O(L)$ and the tail past $Y^{3\kappa}$ is smaller than every required negative power by smoothness.

For those harmonics split into the $O(wd^2)$ unit class pairs of $m,l\bmod wd$ (the product class modulo $w$ alone is fixed; $m,l$ are units since $\kappa<\alpha$). Use the separated coefficients as in B066 with the radial and total product restrictions retained. Split $m$ into $O(Y^{3\kappa})$ pieces to keep the derivative below $1/2$. B066's bound on each dyadic rectangle, summed over those pieces, is
$$
 \ll Y^2\sqrt{Y^{3\kappa}(Y^{-\alpha}+wdL/Y)}
 \ll Y^{2-\alpha/2+3\kappa/2+o(1)}.
$$
Summing over all $d$, class pairs, roots, bins and harmonics costs at most another $Y^{3\kappa+\delta+o(1)}$. This fits (B).

**Arithmetic constant.** The Jacobi symbol at $e$ can now be replaced by $\mu(e)/\varphi(e)$ with errors summed as in (B) of size
$$
 \ll_C \frac{Y^2}{Ew}\exp(-cL^{.34})
$$
for an absolute $c>0$. For $e\le\exp(L^{.34})$ freeze every prime except the last in $l$, the frozen product being $m'$. In its permitted interval the last prime is $\le4Y^2/m'$ and in one split class modulo $w$. Apply the Page estimate modulo $we$: the correction is constant on that fiber, while the unit mean of the Jacobi symbol modulo $e$ is $\mu(e)/\varphi(e)$. The endpoint errors after summing earlier factors cost $\ll_\alpha Y^2\exp(-c_\alpha\sqrt L)$ even after these class sums, using bounded reciprocal masses. Above this cutoff, for $e\asymp F$ use the primitive character large sieve on coefficients $A(Q)$ placed at $1+4Q$, of squared norm $O_\alpha(Y^2)$. As in [B056](pass-056.md), summing $1/d$ over multiples first and applying Cauchy costs $O_{\alpha,C}(Y^2 L^{O_C(1)}/\sqrt F)$ before the factor $10/(Ew)$, since $F^2<Y^2$. The proposed means cost even less.

Consequently the sieve densities are $g(s)=(s-2)/(s(s-1))$ for primes $s\nmid2w$, at mass $10N_0/(Ew)$. Use the upper Bonferroni blocks of B063 with fixed orders and a sufficiently small fixed sifting exponent so all tests are within $Y^\kappa$. The survival product is $\ll w/(\varphi(w)L)$ by Mertens. Each original prime $p\asymp Y$ passes. Both error totals are negligible against B066 (B), since $\Delta^{-1}\le\exp(O(L^{.30}))$ by B056. Hence the composite debit with actual prime $p$ is
$$
 \ll_\alpha \frac{\Delta^2 JY}{\varphi(w)^2L^2}
      +o\left(\frac{\Delta JY}{\varphi(w)^2L^2}\right).
$$
Choosing $c_0\le c_1$ small compared to the fixed lower and upper constants leaves genuine pairs. B066's same second moment transfers them to a positive fraction of starts per cell. No such exceptional zero is asserted, and no individual failure has been excluded.

**Mutual checks.** B2 checked the two source formulas and their common-height and zero-density losses, the Cauchy transfer, the nonzero-root test and the odd prime-power lifting argument. B1 checked B2's Page constants, angular localization, $wd^2$ class cost, Jacobi-symbol errors and upper-sieve normalization. Both approve the stated scopes: no lower bound for the full circle per start and no unconditional Page premise.
