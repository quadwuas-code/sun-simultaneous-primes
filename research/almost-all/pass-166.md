# A166: Paired output divisors and few exceptional cofactor lattices

## A1. Pair the output divisors, retaining the rough marks

Use [Council 165](handoff-165.md)'s exact top strip, $Q_1=Y^{1/3}$, $Q_0=Q_1/L^A$, $L=\log Y$, fixed $A>0$, and its $C_d(s)$ at $s=P/Y$ on the sharp box. Write $\mathcal R$ for the squarefree integers having no prime below $Y^{.042}$, including one. Define
$$
 H_l(x)=\sum_{t\le x,\ (t,l)=1}\frac{\mu^2(t)}{\varphi(t)},\qquad
 \Delta U=U(Q_1)-U(Q_0).
$$
The following reduction of the **squarefree principal part** is classical. On each output having a prime divisor $p<Y^{.042}$ take the least such $p$. Its entry becomes
$$
 \sum_{\substack{m\mid P,\ m\ {\rm squarefree}\\p\nmid m}}\frac m{\varphi(m)}
 \sum_{e\mid m,\ e\in\mathcal R}\mu(m/e)
 \sum_{\substack{h\in\mathcal R,\ (h,m)=1\\mh\le Q_1}}
 \frac{\mu(h)}{\varphi(h)}C_{eh}(s)\,\Delta\left[H_{pmh}\left(\frac{Q}{mh}\right)-H_{pmh}\left(\frac{Q}{pmh}\right)\right]. \tag{1}
$$
Here $Q$ is the variable in $\Delta$. **Delete all $pmh\le Q_0/L^{240}$ in (1) at cost $O(L^{-10})$ in $\mathcal T_D$, uniformly in the original dyads.** If $P$ has no such prime, instead sum over all squarefree $m\mid P$ with the bracket replaced by $H_{mh}(Q/(mh))$ and do not make this deletion.

Indeed the input at $q$ contributes $\sum_{d\mid q}\mu(q/d)C_d$ multiplying $c_q(P)/\varphi(q)$, and $d$ must lie in $\mathcal R$. Open the output using $m\mid(q,P)$, write $q=mht$ and $d=eh$ with $e=(m,d)$. The two signs multiply to $\mu(h)\mu(m/e)$, giving the unpaired expression just stated. Pair $m$ with $pm$. Neither $e$ nor $h$ can contain $p$. The second member contributes with multiplier $-p/(p-1)$; the first member with $p\mid t$ contributes $1/(p-1)$ at the very same shortened cutoff. This proves (1), even at the sharp endpoints.

For $x\ge1$ we have uniformly
$$
 H_l(x)=b_l\log x+c_l+O(2^{\omega(l)}x^{-1/4}).
$$
Convolve $1/n$ with the multiplicative $g$ having local polynomial $1+(z-z^2)/(r(r-1))$ for primes $r\nmid l$ and $1-z/r$ for $r\mid l$. Then $\sum|g(n)|n^{1/3}\ll2^{\omega(l)}$ by the Euler product. Insert the harmonic sum asymptotic and extend both coefficients to infinity using this moment; the discarded tail costs the displayed error. Thus in the deleted region the bracket has main term $b_{pmh}\log p$ independent of $Q$, gone after $\Delta$.

Trivially $|C_d|\ll L$ by summing $\min(Y^{.012},1/|s-dn/Y|)$ on the uniform mesh $d/Y$, as $d\le Q_1$. Both the number of rough divisors $e$ and $2^{\omega(h)}$ are bounded, and $\sum_{h\in\mathcal R,\ h\le Q_1}1/\varphi(h)\ll1$ by the prime reciprocal sum over the fixed exponent interval. Consequently with $d(P)$ the divisor count the deleted entry is $\ll L^{1-60}d(P)^3$, allowing one divisor factor each for $m/\varphi(m)$, the number of $m$, and $2^{\omega(pm)}$. By [A165](pass-165.md)'s true floors, bounded Gaussian multiplicity and injectivity, the normalized Hilbert-Schmidt price including $L^2$ is $\ll L^{-57}(Y^{-1}\sum_{P\le 3Y}d(P)^6)^{1/2}\ll L^{-25}$, using $1+64/p+O(p^{-2})$ in the Euler product for the harmonic sixth divisor moment.

Separately, under [#003 alone](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) [A164](pass-164.md)'s sparse reduction and [A157](pass-157.md)'s repeat estimate identify this remaining matrix with the **whole** top test up to the stated norm error. This removes a bulk region, not the terms near $pmh\asymp Q_1$ or the rough outputs. No #384 input enters A1.

## A2. Few separated exceptional translates, even maximizing the height at each cofactor

Use [Council 165](handoff-165.md)'s separate [#384 premise including modulus one](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), here just RH, not the LPZ conjecture. No local replay. Keep $L=\log X$, $K=X^{.32}$, $B=X^{.68}$, $J=\lceil X^{.625+\epsilon}\rceil$, $0<\epsilon<.01$, $\tau=J/X$, $\lambda=L^{.2}$, $T_0=X^{.655}\exp(3\lambda)$, and exactly [A165 (2)](pass-165.md)'s $F$. For **any fixed** $c>0$, among mutually $J$-separated $X\le x\le2X$, at most
$$
 \boxed{\displaystyle X^{.030-\epsilon+o(1)}\quad\text{can have}\quad
 \frac{1}{KB}\sum_{K\le a\le2K}\sup_{0\le T\le 2T_0} F(x/a,T,\tau)
                       \ \ge\ e^{-c\lambda}.}                         \tag{2}
$$
In particular $c=4$ covers the council's obstruction with the same $a$ at **every** specified height. This bounds the number of possible exceptions, not their absence. It also gives a **single** exceptional collection of [A165](pass-165.md) tiles for all [Council 160](handoff-160.md) short-average tests on that tiling: outside it the normalized squared mean on the tile is $\ll e^{-2\lambda}$, by A165 (2a), its preceding Cauchy bound and $c=4$. The freezing argument applies at every tile length from $J$ to $2J$; one may always allow an extra initial rounding tile.

### Majorize first, then separate the cofactor lattice

Write $Z(y,T)=\sum_{|\gamma|\le T}y^{i\gamma}$ with multiplicities. On the log line put
$$
 f(u)=1_{[-3,3]}(u) B^{-1}\sup_{0\le T\le2T_0}|Z(Be^u,T)|^2.
 \qquad
 \|f\|_\infty\ll L^4,\qquad \|f\|_1\ll (T_0/B)L^5 .                  \tag{2a}
$$
For the first bound use [the uniform Landau-Gonek estimate, Theorem 2](https://arxiv.org/pdf/2601.18025#page=1). At $y\asymp B$ the prime-power term and the possible near-prime-power error are both $O(TL)$, including at an integer argument. The other errors cost $O(BL^2)$ since $T\le2T_0=o(B)$. Divide by $\sqrt y$ by RH, add the negative ordinates by conjugation and handle $T\le 2$ trivially. For the second bound sort the ordinates through $2T_0$ by absolute value, padding the list by zero coefficients to a power of two. Each fixed sublist of $m$ terms has integrated square over $[-3,3]$ at most $O(mL^2)$ by the Gram row sum $\sum_{\gamma'}(1+|\gamma-\gamma'|)^{-1}\ll L^2$ from the unit-height zero count. Each prefix is the disjoint union of $O(L)$ dyadic sublists. Apply Cauchy, dominate by the sum of the squares over all dyadic sublists and add the $O(L)$ levels; the whole list has $O(T_0 L)$ terms. In particular $\|f\|_2^2\le X^{-.025+o(1)}$.

Choose a fixed nonnegative smooth $\phi$ supported in $(1/2,3)$ with $\phi\ge1$ on $[1,2]$. Put $w(v)=\tau^{-1}e^{-2|v|/\tau}$, $g=w*f$ and
$$
 P(s)=K^{-1}\sum_{a\ge1}\phi(a/K)g(s-\log(a/K)),\qquad
 P_0(s)=\int_0^\infty\phi(r)g(s-\log r)\,dr .
$$
At $s=\log(x/X)$, $P(s)$ dominates the left average in (2) up to a negligible error: the supremum moves **inside** the positive integral, and $|v|>1$ costs $O((T_0 L)^2 e^{-2/\tau}/B)$ by the zero count. Also $\|P_0\|_\infty\ll\|f\|_1$ by changing to log coordinates.

For Fourier convention $\widehat g(t)=\int g(s)e^{-its}ds$ and Mellin transform $\widetilde\phi(z)=\int_0^\infty\phi(r)r^{z-1}dr$, the lattice multiplier minus its continuous part is
$$
 \begin{aligned}
 D(t)&=K^{-1}\sum_{a\ge1}\phi(a/K)(a/K)^{-it}-\widetilde\phi(1-it)\\
 &=\frac{1}{2\pi i}\int_{\Re z=1/2}\widetilde\phi(z) K^{z+it-1}\zeta(z+it)\,dz
 \ll_\eta K^{-1/2}(1+|t|)^\eta
 \end{aligned}                                                       \tag{2b}
$$
for every fixed $\eta>0$. Shift from $\Re z=2$, crossing just the displayed continuous term, using rapid Mellin decay and [RH implying Lindelof](https://arxiv.org/pdf/1008.4970#page=1). Hence $\sup_t|D(t)\widehat w(t)|\ll K^{-1/2}X^{o(1)}$ since $\widehat w(t)=4/(4+\tau^2t^2)$. By Plancherel,
$$
            \|P-P_0\|_2^2\ll K^{-1}X^{-.025+o(1)}.
$$
Each exceptional $x$ gives $P\gg e^{-c\lambda}$ throughout $|s-\log(x/X)|\le\tau/5$ by positivity and $w(v+h)\ge e^{-2|h|/\tau}w(v)$. These intervals are disjoint by the log spacing $\ge\tau/2$, and $P_0$ is negligible at this threshold. Dividing the last display by $\tau e^{-2c\lambda}$ proves (2), since $.375-.32-.025=.030$. This argument uses the whole unweighted lattice as a **positive majorant**; it does not assume pointwise Lindelof bounds for arbitrary selected coefficients on $a$.

**Mutual checks.** A2 checked the two Ramanujan signs, pairing at the sharp endpoints, uniform harmonic tail, and normalized sixth divisor moment cost. A1 checked the uniform Landau-Gonek bound, dyadic prefix maxima, smooth Mellin subtraction, Plancherel and log spacing. Signed: sun_r32_a1 and sun_r32_a2.

**Milestone 50/100 (+0).** The top strip and the individual exceptional translates remain open. Neither result proves the all-start prime-pair assertion.
