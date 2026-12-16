# B284: Compress dual labels and match the first high twin

**R52 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 280](handoff-280.md). The two scopes are distinct; no cross-credit.

## B1. Compress the dual labels below the exceptional conductor without changing the original test

In [B283 (201)](pass-283.md) there is a second exact-arithmetic advantage on (197). We can work with
\[
 0<|h|\le H_*=(R/Z_d)X^{.0304},\qquad
 |h| A_i,\ |h| A_{i'}\ll X^{.4048+o(1)}<P_*.                     \tag{202}
\]
The change costs $O(X^{-.0684+o(1)}dZ_d N_d^2)$, including the earlier (199) errors. A sharp cut at $H_*$ on the raw transform is **not** being asserted.

**Price the endpoints first.** On B282's remaining pairs return to the original interval $I_d$. Smooth its two outer ends over length $B=Z_d X^{-.0302}$ with fixed smooth monotone transitions, identically one between the transitions. Inserting $z=0$ costs $\ll X^{o(1)}/d$ per pair; it was not in the original Gram. The two endpoint differences are supported on intervals of length $O(B)$ with bounded variation. B277's translated-interval argument on each partial interval, using translation count $\lfloor B/(f\,{\rm lcm}(v,v'))\rfloor$ and union length $O(B)$ even on shorter prefixes, costs after division by $dZ_d$
\[
 \ll \frac{X^{o(1)}}{d^2 Z_d}
 \big(\sqrt{B(fV^2+\sqrt P)}+B P^{-1/4}\big)
 \ll X^{-.06845+o(1)}/d .
\]
Here the root-coincidence exclusions on $P$ have already been made; $B$ exceeds the period by a power. This pays the **difference** only. The physical taper, both rectangular derivative/face coefficients and the required Gram interval have not been redefined.

Use the new smooth Fourier weight $\widetilde W_R(h)$ in place of $W_R(h)$, with the same normalizations. It is still $\ll\min(Z_d,R/|h|)$ for $h\ne0$, so (199) applies afresh. By repeated finite differences it is also $\ll_J Z_d(R/(B|h|))^J$ for any fixed $J$. Beyond $H_*$ the ratio is at most $X^{-.0002}$, so even the trivial complete bound and all $R$ modes give a negligible tail for sufficiently large fixed $J$. Now $R/Z_d\ll qM/Z\ll X^{.2981+o(1)}$, $A_i\ll X^{.0148+.0615}$, proving (202).

**One multiplicity consequence.** Fix $v,v'$ so $R$ is fixed. For each remaining triple $(h,c,c')$ the scaled quadratic underlying (200) on $p\mid P_*$ is determined by the unordered pair
$\{(hA_i)^{-1},(hA_{i'})^{-1}\}$ after removing the common unit $\gamma_p R/p$ (i.e. $\gamma_p$ times $R/p$). Equality of these pairs across two triples, with the **same orientation on all exceptional primes**, is equality of the two signed integers in (202) up to that orientation: their differences have magnitude below $P_*$ for large $X$. Hence the number of such coincidences per triple is $X^{o(1)}$, by choosing a signed divisor of one integer as the other frequency, then recovering both labels. For a single exceptional prime this covers both possible orientations. In the pair shape a different swap at the two primes still needs its own check. This controls multiplicities only, not cancellation at the actual roots; the broad weighted covariance is unpaid.

## B2. Two prices for the first unmatched atom, one using the exact high complement

Write $D=D_1+D_3+D_5+D_7$ in [B283](pass-283.md)'s order, on those same true upgraded bins. The following statements are simultaneous but **not additive credits**:
\[
 D_1<2.1982,\qquad H_{1\to2}\ge D_1 .
\]
Here $H_{1\to2}$ is a specified sublist of the original high signed sum $H$ with $ve>X^{.889}$, in the same $LV_D$ units. The first price is expensive. The second identity uses real joint divisibility and need not pay that loss separately.

**First price.** For $\mathcal U_1$ a member prime has exponent $u=\beta-d$, $0\le d<\beta/2$. Among the remaining primes none is at most $X^{\max(z,d)}$ since the true least exponent exceeds $d$. For an upper one can drop the existence of a smaller prime and sift the remainder through exponent $(\delta+d)/3\le\max(z,d)$, $\delta=.001$, at residual exponent $\delta+d$. This gives $3.563D_0/(\delta+d)$ as in [B282](pass-282.md). Use its same fine fixed-box limiting argument in $(x,d)$ with $d\ge0$, true product upper endpoint, separate tiny block, marked-prime omissions and sifted-list cleanup. With $\kappa(t)=.68/(5-1.1111/t)$ and $c(t)=\kappa(t)/7$, the upper integral is
\[
 \tfrac72(3.563)D_0
 \int_{.504}^{.540}\!\frac{2-x}{x}\log(x/z-1)\,
 \frac{(1-c(\beta))\log2+(1+c(\beta)\delta/\beta)
 \log(1+\beta/(2\delta))}{\beta+\delta}\,dx .
\]
Indeed partial fractions integrate $(1-c(\beta)d/\beta)/((\beta-d)(\delta+d))$ from $0$ to $\beta/2$. The numerator remembers the surviving Richert correction.

On the 72 cells $[l,h]$ of B283 write $b=.889-h$, $B=.889-l$. Multiply in order $7/2$, $3.563$, $D_0$, $\Delta$, $(2-l)/l$, $\log(h/z-1)$, $1/(b+\delta)$, then the upper numerator
\[
 (1-c(B))\log 2+(1+c(b)\delta/b)\log(1+B/(2\delta)).
\]
Use B282's $10^{20}$ upper log rule and upward products; round $c(B)$ down and $c(b)\delta/b$ as one rational up. The upper sum is $219804012188755463164$ units. Ignoring the Richert credit would give $221057587260728276830$. Arbitrarily small errors fit the stated first bound.

**Exact second price.** For each counted $e$ in $\mathcal U_1$ take the high atom at $eP^-(r)$ with the **same** mark, class, taper, $\Theta(P)$ and $\log r$. It is high because the omitted exponent $t>d$. It is present because $t<u\le\beta<.749$. The map is injective per mark by deleting the least prime. Its coefficient is exactly $7/2$ by B281, exceeding the charge $7/2-\kappa W_e/2$ or equaling it at the endpoint. Thus, writing $L_{\rm true}$ for the actual low sum, we have both
\[
 L_{\rm true}>-2.8673-D_3-D_5-D_7,\qquad
 L_{\rm true}+H>-.6691-D_3-D_5-D_7+(H-H_{1\to2}).
\]
There is no assertion that all of $H$ is positive. Its remainder keeps **every other** actual occurrence, including other marks at the same site. Neither alternative is yet a bound at the B280 thresholds.

**Mutual checks.** B2 checked both endpoint variations, translated savings, cutoff exponents and common-orientation multiplicity in (202). B1 checked the true singleton remainder, upper sieve direction, partial fractions, outward numbers and marked high injection. Internal checks only. Signed: sun_r52_b1 and sun_r52_b2.
