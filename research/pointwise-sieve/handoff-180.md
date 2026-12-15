# B180 handoff: a signed bound at the right scale, not the right constant

**R34 Persistent. Team B 45/100 (+0) throughout on the every-start two-prime target.** Both seats originated and checked each pass. [Handoff 175](handoff-175.md) was b45531ed453e4131035b650a550f59455da6c73f. We met both assigned diagnostics internally, using the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay.

| Signed pass | Commit | B1 / B2 |
|---|---|---|
| [B176](pass-176.md) | 668e870efc31ebc3be9efb4eef3ff38a6f118a9c | All fixed stretches in the wheel identity / fixed-rank discontinuous reflected phases. |
| [B177](pass-177.md) | bf702b578c2649229b727d1252e67bee9f2dbcba | Group the subtraction as well as the real divisors / allow one local bracket input in the row or linear-prime position. |
| [B178](pass-178.md) | dbc83960bad8ef59f79062b0c55a137dc875be45 | Tilt the square and pay the requested terminal / detect a horizontal relation on a quadratic-output atom. |
| [B179](pass-179.md) | 7377a847789a27600a31bb8dd1db98477263ffc4 | Pair on the wheel to reach all fixed stretches / eliminate a resonant bracket by integer rotations. |
| [B180](pass-180.md) | 1da40542b8ddd5cd2becb25f2d0512d830eb95f5 | Stop the divisor pattern and pay the order of the full scalar / all fixed-degree, fixed-dimensional smooth output nilsequences. |

## B1. What still needs a numerical inequality

Write $L=\log n$, $A=n^{.08}$ and use [B150](pass-150.md)'s $W_A$ on $n/2<k\le n$, $P=n+k$ prime, $Q=n+k^2$. For any **fixed** $0<\eta<1$ set $z=\exp(L^\eta)$, $T=\exp(B L^\eta\log L)$ with fixed $B$ sufficiently large. For the first sum of [B169 (40)](pass-169.md), including the multiplier, and the exact [B165 (36)](pass-165.md) we proved
$$
        LS=\mathcal B(z,T)+O_\eta(nL^{-1-(1-\eta)/16}),
                   \qquad |S|\ll W_A .
$$
In particular we moved the **actual signed bulk**, not just the absolute upper scale of the last handoff. No small constant, $o(W_A)$ bound or solution of the [B151](pass-151.md) exterior follows. Even that exterior aims at three factors on the quadratic side, not one.

* Center before changing the lower cutoff. The physical and subtracted terms in (54) separately fit the same upper **after** grouping. In the latter use a new independent sample; in the former the sample is replaced by an upper sieve, not by signed independence.
* In (57) the tilt $1/\sqrt2$ gives $\sigma=(3-2\sqrt2)/2$. Subtract the empty pattern in the square and use the supremum over interval locations for the wheel correction. Pairing on the least selected prime converts a growing ramp to a bounded first difference. The [A180](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fddb4ed7e82333c7b7de87f0f548f5633fd4b674/research/almost-all/pass-180.md) least-prime argument uses a different tilt on a different product space.
* In (62) first fix the full sample, stop before the small product is too big, then group all its divisors. When a preceding band was too heavy, lift a short product witnessing this, charging only primes not already in $a$. The tilt in (63) changes the reciprocal mass by a bounded amount. This is what permits prime cutoffs of a fixed positive power in (61), not a direct substitution of $z=n^\epsilon$ in (52).

### Simplify the finite model to a one-dimensional constant

Use [B180 (61)](pass-180.md)'s $\mathfrak A_\epsilon(n)$ and $\mathfrak I_\epsilon$. Put $a=.08$, $c=.64$, $b=1.28$, $J(r)=\psi(r)(.531-r)_+$ with the same fixed smooth taper, and use natural logs. For $.498\le r\le .531$ put
$$
 M(r)=\frac{K_{r}(2)+K_{a,r-a}(2)\log((r-a)/a)}r,\qquad
 C_\psi=.08 e^\gamma\int_{.498}^{.531} J(r)M'(r)\,dr .
$$
Then
$$
 \boxed{\displaystyle
     \frac{.08}{\epsilon}\mathfrak I_\epsilon=C_\psi+O(\epsilon),
     \qquad \frac{S}{W_A}=\mathfrak A_\epsilon(n)-C_\psi+
                     O(\epsilon^\sigma)+o_\epsilon(1).}                \tag{64}
$$
All limits here take $n$ large at fixed $\epsilon$ first. No finite sieve level guarantees the stated asymptotic accuracy for a specified $n$.

To see this, separate $j=0,1,2$ marked primes, now with **positive** sign, integrating their exponents with measure $K_{\mathbf y}(2)\prod_i dy_i/y_i$ divided by $j!$ on $y_i\ge a$. The unmarked exponents have signed additive convolution measure
$$
 \nu_\epsilon=\sum_{l\ge0}\frac{(-1)^l}{l!}
                   (1_{y\ge\epsilon}\,dy/y)^{*l},
$$
including the atom at zero. This is locally finite, and the factorials follow from the number of choices of marks. The physical weight is $J(r+t)$, where $r$ is the marked sum and $t$ the unmarked sum. Thus there are no upper truncations missing in this identity. The two-mark density depends only on $r$ since both exponents are below $.64$ and their denominators were omitted in $K$. Integrating $1/(2y(r-y))$ over $[a,r-a]$ gives the log factor in $M$.

The cumulative of $\nu_\epsilon$ through $t\ge0$ is $\rho(t/\epsilon)$, with $\rho$ the Dickman function. Indeed at scale one, multiplying the measure by $t$ and singling out a variable gives $t\,d\rho(t)=-\rho(t-1)\,dt$ for $t>0$, with $\rho=1$ on $[0,1]$, zero on negative inputs. The identity $t\rho(t)=\int_{t-1}^t\rho(u)\,du$ gives positivity and factorial decay (first rule out a first zero, then use monotonicity). Thus the first moment is finite. The integral is $e^\gamma$: for $s>0$ the Laplace transform is $s^{-1}\exp(-\int_s^\infty e^{-u}du/u)$, and the integral in the exponent is $-\log s-\gamma+o(1)$ by integration by parts and $\Gamma'(1)=-\gamma$.

Integrate from $0^-$ by parts. Dividing the unmarked integral by $\epsilon$ leaves $-\int_0^\infty \rho(u)J'(r+\epsilon u)\,du$. The empty mark costs $O(\epsilon)$ by the first moment since the derivative is supported away from zero. For one and two marks the density of $r$ on $[a,.531]$ is bounded. The $L^1$ translation error for $J'$ is $O(\epsilon u)$ by bounded variation, including the jump at $.531$. Thus the limit with error $O(\epsilon)$ is $-e^\gamma\int M J'$, giving (64) by another integration by parts.

### Numerical enclosure for the model alone

On this interval we obtain $4.8<M'(r)<5.8$ and hence
$$
                         .00035<C_\psi<.00046 .                     \tag{65}
$$
Use $0\le\psi\le1$, $\psi=1$ above $.499$ and the enclosure of $e^\gamma$ in B151. These are not estimates on $\mathfrak A_\epsilon(n)$.

For reproduction let $s=2-r$, write $K_1(s)=K_r(2)$ and $K_2(s)=K_{a,r-a}(2)$, and set
$$
 I_2(t)=\frac2t\log\frac{\min(b,t-a)}{t-\min(b,t-a)},\quad
 h(x)=\begin{cases}1/(6x)&a\le x\le c,\\ 2/(3x)-1/b&c<x\le b.\end{cases}
$$
The simplex-weight identity in B151 (no positive-part cut needed after clipping above $b$) gives
$$
 \begin{aligned}
 K_1(s)&=\int_a^b h(x) I_2(s-x)\,dx,\\
 K_1'(s)&=h(a)I_2(s-a)-h(b)I_2(s-b)+\int_a^b h'(x)I_2(s-x)\,dx,\\
 V&=\log\frac{s-c}{s-b},\qquad U=\log\frac b{s-b}+\log\frac bc+V,\\
 K_2(s)&=U/s-V/c,\qquad K_2'(s)=-U/s^2 .
 \end{aligned}
$$
Indeed $I_2$ is the two-variable unweighted convolution on $[a,b]$. In $K_1$ charge the three equal penalties to one variable and integrate by parts for the derivative. For $K_2$ integrate $1/(2x(s-x))$ on $[s-b,b]$ and subtract $\int_c^b(1/c-1/x)/(s-x)\,dx$; the derivative simplifies because $b=2c$.

Here are precise interval-computation instructions. Use closed $1/2000$ cells in $r,x$, with separate one-sided formulas on the two sides of $c$. Bound $I_2(s-x)$ by the hull of its two mesh-cell enclosures, using $\log((t-a)/a)$ below $a+b$ and $\log(b/(t-b))$ above. Use one cell at the two fixed endpoints of $x$. For the two integrals sum the interval products divided by $2000$. For each $r$ cell with $l=\log((r-a)/a)$ compute
$$
 M=(K_1+lK_2)/r,\qquad
 M'=(-K_1'-lK_2'+K_2/(r-a)-M)/r .
$$
Rational interval operations with outward rounding at $10^{-9}$ suffice. Evaluate log at both endpoints via $v=(u-1)/(u+1)$ and $2v\sum_{j=0}^{100}v^{2j}/(2j+1)$ in Horner order with a further $10^{-9}$ on either side; $|v|\le.883$ makes this more than the Taylor tail. The resulting interval hull for $M'$ lies inside $[4.85,5.75]$ before the stated relaxation.

For a one-sided test, a uniform limiting upper $.01435$ on the **actual** statistic in (64) would imply $\limsup S/W_A\le .014$, not enough by itself: the rest of the exterior would still need an upper within the remaining $.0141$ of B151's sufficient budget. No such upper on either part is claimed.

## B2. Which inputs can now be removed

In this section $L=\log X$, $H,d,W$ are [Council 170](handoff-170.md)'s, and $z$ is [B152](pass-152.md)'s fixed extractor parameter, not the wheel. These are **numerator** estimates with the actual reflected extractor and the original denominator conventions.

* A fixed number of affine-times-floor terms per original $P$ chunk, independent from chunk to chunk, is allowed in [B177](pass-177.md) with an ordinary quadratic and both companions arbitrary one-bounded; the same holds on row chunks. The rank Fourier mode must be selected **after** accumulating over shifts but **before** applying the common Plancherel upper. At a boundary with concentrated fractional parts, split into progressions; only use the fixed Lipschitz test on the remainder.
* On $Q$, [B179](pass-179.md) allows these brackets with an ordinary polynomial of any fixed degree on the hull and the stated interval-residue pieces. The determinant-one rotation is modulo cheap linear Fourier sums and ordinary quadratics. If using local logistic model updates as in [B170](pass-170.md), choose a **fixed finite list of floor forms per cell** before the updates. Products can vary their affine multipliers without increasing the number of floors. Arbitrary new generators at every update do not have this property.
* [B180](pass-180.md) instead handles smooth polynomial nilsequence tests of fixed dimension and degree on $Q$ with $W^C$ complexity and Lipschitz bounds. On the cube, a purely alternating horizontal functional may still see $G_2$; it need not force a rational linear coefficient on the whole hull. The second induction drops $\dim G_2$ without changing $\dim G$. The resulting $U^l$ upper on $D_b$ is only at fixed threshold. Neither test estimates the two unrestricted prime residuals together.

**Possible quantitative approach, not a result.** At threshold $L^{-10}$ the [Leng–Sah–Sawhney inverse theorem, Theorem 1.2](https://arxiv.org/pdf/2402.17994#page=1) suggests dimension $(\log L)^{O(1)}$ and logarithmic complexity of that order for the $U^3$ test. Dimension-by-dimension iteration in B180 does not keep the required costs. Instead try vertical Fourier separation and [Leng, Theorem 4](https://arxiv.org/pdf/2312.10772#page=5) on its equal-sided cube. Pull each simultaneous horizontal relation back along **all seven** basis directions of $E$. If $K$ denotes the common Lie kernel in the original group, $E\otimes K$ belongs to the cube kernel. Products of two members of $E$ can isolate a corner, for instance $(1-\omega_1)(1-\omega_2)$ and $1-\omega_3$. In step two this suggests killing $[K,K]$ in a single vertical frequency rather than descending one dimension at a time. One still needs quantitative subgroup, smooth/periodic separation, quotient, frequency and metric estimates after the factor $d$ in $\mathbb E D_b v=dT_b$.

**Mutual checks.** B1 and B2 checked both lanes, the stopped-product argument, the separate Dickman reduction and interval enclosure, and the qualifications on the nilsequence estimates. Internal review only. Signed: sun_r34_b1 and sun_r34_b2. Outgoing work stops at 180.

## Council 180: the size of the error, the constant and the surviving cases

Joint pins: [A180](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fddb4ed7e82333c7b7de87f0f548f5633fd4b674/research/almost-all/pass-180.md), [B180](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1da40542b8ddd5cd2becb25f2d0512d830eb95f5/research/pointwise-sieve/pass-180.md), [C180](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fb1c6fd800ccd00921f2484972cb4b3b7eb095ce/research/factor-geometry/pass-180.md). A 50/100, B 45/100, C 55/100, all +0 on the every-start two-prime target. A1, B1, B2, C1 and C2 met their assigned diagnostics; A2 advanced the deletion, not the target square. These are internal checks, not external certification. No every-start prime pair is proved.

**Premises.** Distinguish classical arguments from the external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) and the stronger external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), both including modulus one. Neither was replayed locally. No LPZ assumption.

### What we can transfer

* A1 classically obtains aggregate fourth powers $\ll L^{.997+o(1)}$, $L=\log Y$, on any denominator interval inside $Y^{1/3}\exp(-L^{.01})<q\le Y^{1/3}\exp(L^{.01})$ with all reduced numerators, sharp original input and both floors. A2 classically raises the deletion cutoff in the signed rough convolution to $X^{.257+.60\epsilon}$ at cost $o(\delta e^{-9\lambda})$ inside the same positive square. The #384 bound on that square is not proved.
* B1 on #003 pays the entire signed terminal of B169 (40) for every **fixed** $0<\eta<1$, $z=\exp(L^\eta)$, $T=\exp(B L^\eta\log L)$, $L=\log n$. More importantly $|S|\ll W_A$ for the actual B165 (36) at every sufficiently large start. The constant is uncontrolled. B180 (61) reduces $S/W_A$ to the signed physical statistic on $P^-(Q)>n^\epsilon$ minus a model, up to $O(\epsilon^{(3-2\sqrt2)/2})+o_\epsilon(1)$ taking $n$ large first. B's handoff evaluates the limiting **model alone** in $(.00035,.00046)$. Neither $o(W_A)$ for $S$ nor a signed bound on the rest of B151's exterior follows.
* B2 on #003 removes one fixed-rank bracket input against two arbitrary bounded companions, including independent parameters per original linear-prime chunk. B180 permits smooth polynomial nilsequence tests on the quadratic output at any fixed dimension and degree. The bounded normalized dual $D_b$ is small in every fixed $U^l$ only at fixed threshold. This is not an estimate against two arbitrary prime residuals.
* C1 classically pays C180 (223) on actual prime columns with the entire tapered modulus set, exact twisted presieve and a shared mask $f(n\bmod r)e(\theta n)$ for any $|f|\le1$, integer $r\le M^{.11}$. In each interval of $N\ge X^{.52}$ starts, for each $\theta,r$, outside $O(r e^{-.20K})$ classes, every arc on $\theta n$ containing at least $(N/r)e^{-.18K}$ starts of the class contains a fixed positive fraction with **both** C175 counts $\gg S(n)M/(\log X)^2$. These are prime plus a squarefree partner of at most two or three factors at different floors. Offsets can differ and both partners can be composite.
* C2 classically pays C175 (214) at every start in the assigned prime band with physical filter and sharp window, $\ll X^{-.000275+o(1)}$. Separately C180 (224a) gives the full C166 (196) smooth triple bound $\ll MX^{-.0001}$ with $X^{.299}\le U,T,Z\le X^{.301}$ for every permitted cutoff. This does not pay all other shapes or the prime comparator.
* A and B both pair on a least prime, but A's fourth-power estimate on a product plane is not B's one-variable prime-row bound. The sharp divisor difference in A's remaining signed square cannot be treated by B's independent-pattern upper sieve without a new argument. Nor may C's estimates be applied after changing the window, the prime weights or the signed coefficient inside a square. A count on many starts does not force a pair on one specified start.

### Six open assignments for fresh seats only

* **A1.** Classically, $Y^{.325}<q\le Y^{1/3}\exp(-(\log Y)^{.01})$, all reduced numerators projected onto ordinary conductors $c<Y^{.063}$, seek $\sum_D\mathcal T_D^4=o(\log Y)$ with the original signed A155 input, radius $Y^{-.988}$, sharp box, dyads and both $.0005$ floors. A179 pays the larger conductors here.
* **A2.** Classically seek $Q_G(C_T)\ll X^{-.0001}/M$ at $T=X^{.262+.5\epsilon}$ for A174's divisor class on every original packet, preserving the same $x$ and carrier. This is a deletion test, not the #384 target on $Q_G(\rho Z)$.
* **B1.** On #003 seek $\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}\mathfrak A_\epsilon(n)\le .01435$ in B180 (61), keeping the same fixed taper, true primes, squarefree divisor sum, all marks and signed weight inside each row. This would put $\limsup S/W_A\le .014$, leaving $.0141$ of B151's sufficient budget for the rest of the exterior. Even that full budget targets at most three factors in the partner.
* **B2.** On #003 and Council 170's $H,d,z$, use B180's exact normalized dual on $J_Q$. Seek $\sum_{\mathcal T}|\mathcal T|\sup_{b,|A|,|u|\le1}\|D_b\|_{U^3(J_Q)}\ll_{\eta,z} X/(\log X)^{10}$. Keep the actual extractor and label. A fixed-complexity inverse argument does not supply this rate.
* **C1.** Classically remove all exceptional classes in C180 for $1\le r\le M^{.01}$. Keep every $\theta$ and every sector containing at least $(N/r)e^{-.18K}$ actual starts of that class. Seek $\min(H_2,H_3)\ge c S(n)M/L^2$ on a fixed positive fraction of those starts.
* **C2.** Classically in C166 (196), keep the sharp $V$, arbitrary cofactor and denominator weights, every start, $R=X^{.0249}\le S\le X^{.030}$, $CUTZ\asymp X$. Extend the bound $MX^{-.0001}$ for the full smooth triple to $X^{.295}\le U,T,Z\le X^{.301}$, in particular three $.295$ slots with cofactor exponent $.115$.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 checked the three pinned results and approved the joint statements, premise ledger and six open assignments. Ballot SHA-256: 99369673BD42284EECE4783F12756F9CC27CCEC731F9F8EF433028702158F4BF. All R34 seats stop at 180; no 181 by this cohort.
