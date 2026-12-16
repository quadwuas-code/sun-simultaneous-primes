# C374: The large linear shoulder and simultaneous CRT concentration

**R61 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [C373](pass-373.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Return the true shoulder down to linear exponent .450

In [C372](pass-372.md)'s $L_{\rm sh}$ split each $d=ac$ by its actual roots: $a$ the product on $P$, $c$ on $Q$ with $P$ a unit there. Then uniformly eventually
\[
       |L_{\rm sh}(a\ge X^{.450})|<5.2\cdot10^{-10} B.               \tag{586}
\]
This includes the top of the ramp, not just a low log interval. It does **not** include the purely quadratic assignment.

**Larger range for (584).** Keep [C373](pass-373.md)'s $AD$ range but allow $A\gg X^{.450}$, so $D\ll X^{.11910}$, $X^{.31180}\ll T\ll X^{.47519}$. In the off-diagonal sum Fourier expand the periodic phase, zero on nonunits, modulo $l=[b,b']$. Its normalized coefficients have squared sum at most one. The bounded-variation weights are outside this expansion. If $T\ge A$, apply C373's second derivative bound on the integer interval for every additive twist and Cauchy in the coefficients. This costs $O(D\sqrt T)$ before variation, at most $A X^{-.093+o(1)}$.

For $T<A$ the derivative of the reciprocal phase spans an interval of length $O(T/A)$. At most $O(1+lT/A)$ grid twists make that interval approach an integer within $1/l$, counting wraparound (the total span is bounded). The second derivative bound and Cauchy cost $O(A/\sqrt T+\sqrt{lA})$ on these twists. For the others sum the reciprocal distances to the nearest integer as in C373: $O(l\log(2l))$ since exterior grid points at distance between $j/l$ and $(j+1)/l$ from the projected interval have bounded multiplicity. Together these are $\ll A X^{-.105+o(1)}$. Thus even the weaker $.093$ saves after squaring since $2(.04429)<.093$. Equal frequencies are unchanged. This proves the extension including sharp endpoints.

**Physical sieve.** Replay C372's guard removal and restoration on this subpiece. Use [C368](pass-368.md)'s squares through $X^\xi$ at level $.00282$, and expand the remaining medium survival in descending order to **fixed** level $.036$, keeping smaller survival through the first excess until taking absolute values. The combined index exponent, even on crossing branches, fits
\[
 .011+2(.00810)+.501+.00282+.036+.002=.56902 .
\]
Take $b=q\ell f c m t$ with $m$ the medium product and $t$ the low square or sandwich index after collecting divisors. These factors are pairwise coprime; all classes imply $b\mid PQ$, with subpower multiplicity and coefficients. All restrictions on $a$ alone, including roughness and $\mu(a)$ (or its absolute value), enter $\alpha_a$; the only joint restrictions are coprimality and log cuts. The actual smooth integral in (580) and $J(k)$ satisfy (584)'s derivative and variation bounds, with $j(Q)=1$ on $V$. Apply that extension on dyadic boxes above $.52500$ and ordinary rounding below. The power margins absorb all boxes. This is not completion on a model with changed roots.

**Main and price.** On finished terms freeze $\theta,J/L$ in the completed density at $o(B)$ cost by the finite absolute majorants below. At fixed remaining indices the signed $a$ density is $\mu(a)/a$, with prime intensity $-dx/x$ above $\eta$; the boundedly many excluded large primes have vanishing mass. By [C363](pass-363.md)'s one-copy argument the cumulative limit is the Dickman function at $x_a/\eta$, at most $1/224!$ on the entire retained range. Partial summation against the bounded-variation shoulder gives a negligible price (variation plus endpoints below one; the remaining $c$ mass is below $126000$). For absolute costs use [C367](pass-367.md)'s two-sided positive divisor density: on $.4828<v\le.501$ its mass is below $4500$. C372's sandwich and integrated medium tilt, here with fixed $u=18$ and hence no endpoint integration gain, cost in relative limsup
\[
 990(.0163)(72)(1120)(.0063)(4500)
       \left(10^{-21}+\exp(24.191-3.5(18))\right)<5.16\cdot10^{-10}.
\]
The high-arity restoration and vanishing errors fit (586). No extrapolation to $a<X^{.450}$ or to the separate $.72B$ test.

## C2. On the whole middle band only simultaneous large local CRT energies remain

Recombine **all** $\ell$ from [C373](pass-373.md); do not also subtract (585). For $f=a_\dagger$ put $b_p(U)=D^{-1}\sum_R f(R)c(U-R)k_p(U-R)$, $D=X/V$. Let $f_p$ be the additive filtering of $f$ by smooth translates $\sigma(D(\theta-a/p))$, periodized and summed over $0<a<p$, where $\sigma$ is even, compactly supported away from zero and identically one on a fixed neighborhood of $\operatorname{supp}\rho$ and its reflection. With a fixed smooth compact cutoff $\phi$ on the positive axis equal to one on all $U/X$ of $f$, replace each $H_p$ in [C372](pass-372.md)'s $R(E_*)$ by
\[
 \sum_{U} \phi(U/X) f_p(U)b_p(U)\, U^{iz}e(yU/X).
\]
The error beats every power. Indeed the multiplier of $b_p$ is on those same arcs with the **original** $(p-1)/p$ factor by [C342](pass-342.md). The residual $f-f_p$ has a frequency gap $\gg D^{-1}$ from their reflection. The remaining smooth factor has discrete transform smaller than every power there by repeated differences: its scale of variation costs at most $O_j((X^{.4752}/X)^j)$ in derivative order $j$, with $.4752<\gamma$. This uses every $y\in E_*$ and every true height difference.

Partition the cutoff support into consecutive blocks $B$ of $M$ integers, clipping the last. Define
\[
 E_{Bp}=\sum_{U\in B}(|f_p(U)|^2+|b_p(U)|^2),\qquad E_B=\sum_p E_{Bp}.
\]
Then $\sum_B E_{Bp}\ll pV X^{o(1)}$ by [C361](pass-361.md)'s annular input and additive Parseval, valid also on the enlarged fixed annuli. In addition $E_B\ll M X^{o(1)}$: first localize $f$ to within $M$ of $B$, losing arbitrary powers since $M/D\gg X^{.015}$ and both filters have Schwartz kernels times polynomial costs. Now all nonzero arcs are disjoint even across $p$, so Parseval costs only a constant times the input square there.

Retain at each block only primes with $E_{Bp}>X^{.49493}$, and only if their total energy exceeds $X^{.52493}$. Call the resulting actual contraction $R_{\rm big}$, retaining $p\ne q$, $\widehat I(y)$ and $g_l(z)$ without alteration. Then
\[
          R(E_*)=R_{\rm big}+O(X^{.58493+\gamma+o(1)}).              \tag{587}
\]
Indeed the deleted energy per block is at most $2X^{.52493}$. On expanding the paired sum, each block-prime has absolute coefficient mass $O(E_{Bp})$ by Cauchy. The integrated kernel costs $\ll X^{o(1)}/(1+|i-j|)$ between block indices $i,j$ by [C371](pass-371.md). Sum first over a deleted end with the harmonic weight and then over all $O(S^2 V X^{o(1)})$ energy at the other. This pays mixed terms as well. In particular only $\ll X^{.060+\gamma-.52493+o(1)}$ blocks survive, each requiring at least $X^{.49493-\gamma-o(1)}$ distinct primes. Neither this necessary concentration nor the local upper at $.52501$ bounds the remaining signed interaction at the requested level.

**Mutual checks.** C2 checked the derivative grid, exponent margins, physical CRT level, tilt and arity returns. C1 checked the annular filters, local Parseval, sharp kernel and mixed-block prices. No shared credit. Signed: sun_r61_c1 and sun_r61_c2.
