# A173: Classical projected endpoint and squared shift sampling

## A1. The requested principal plus large-conductor projection, without a strip hypothesis

On [Council 170](handoff-170.md)'s exact A1 strip let $\Pi$ take the principal numerator wave and all waves of primitive squarefree conductor $c\ge Y^{.04}$. For $L=\log Y$ we get **classically**, using neither #003 nor #384,
$$
 \boxed{\displaystyle
 \sum_D\mathcal T_D\big((\Pi\widehat f)^\vee\big)^4
         \ll L^{.96+o(1)}=o(L).}                                  \tag{1}
$$
This uses the actual [A155](pass-155.md) signed input, full sharp radii $Y^{-.988}$, original sharp box and both $.0005$ norm floors. The nonprincipal subset is covered by [A172](pass-172.md): its proof bounds any sublist fixed by primitive character, not by contraction of the final trace. We prove the principal estimate even with the larger upper endpoint of [A170](pass-170.md), at its own $L^{.998+o(1)}$ cost. This does not bound the remaining numerator projection or the complementary frequencies.

### A log-uniform tail for the single principal wave

Start on the principal projection **alone**, so there are no nonprincipal characters to discard. [A157](pass-157.md)'s rough-support argument pays all nonsquarefree $q$ unchanged. For squarefree $q$ we justify [A167](pass-167.md)'s polylogarithmic real-frequency replacement with only classical input.

In the first quantitative bullet of [A165](pass-165.md), take $R=L^J$, output transition $L^{-10J}$ and prime transitions $Y^{-.005}$ as there. In [A159](pass-159.md)'s slot argument now $X=Y/w\ge Y^{.66}$ even at the larger endpoint. For a singleton slot with scale $M_i$ and $p_i=2/a_i$, its normalized explicit formula has a pole kernel $O((1+|t|)^{-1})$ and the terms of A159 (1b) with at most **fixed log powers** lost. Indeed the weights have uniformly bounded variation, the shifted-line error there fits the size term, and higher derivatives are used only for the fixed-power height truncation. $2\le p_i\ll1$ uniformly, by the prime floors. The sum of kernel weights for $|\gamma|\le Y^{.015}$ is $O(L^2)$ by the unit-height zero count. Weighted Holder and integration over $R<|t|\le Y^{.014}$ therefore cost at most
$$
 L^C\left(R^{-1}+Y^{.014}/X+
            \sum_{\rho:\ |\gamma|\le Y^{.015}} X^{-2(1-\beta)}\right)
$$
in the $p_i$-th moment, since $M_i^{1/a_i}\asymp X$. Here $C$ is independent of $J$. A repeated slot just uses the size term.

The zero sum is smaller than every inverse log power. By [Mossinghoff, Trudgian and Yang, Theorem 1.1](https://arxiv.org/pdf/2212.06867#page=2) and compactness at bounded height, $1-\beta\gg L^{-2/3}(\log L)^{-1/3}$. For $\beta\le 1/2$ the trivial count suffices. In a bin $j\le L(1-\beta)<j+1$ with $\beta>1/2$, [Chourasiya and Simonic, Corollary 1 and Table 1](https://arxiv.org/pdf/2507.15184#page=2) give at most
$$
 O(L^3\exp(.045(j+2)))
$$
zeros: use $\sigma=1-(j+2)/L$ and $3/(2-\sigma)\le3$, or the total count if $\sigma<1/2$. Count both signs. Each weight is $\le\exp(-1.32j)$, and $j\gg (L/\log L)^{1/3}$. This argument avoids a fixed extra density exponent in a shrinking bin.

Thus the same product Holder, two Plancherel steps and induced divisor moments of A165 give normalized squared tail $O(L^C/R)$, with the initial smoothing errors also allowed. Taking $J$ large, apply A167's real-frequency replacement with $M=20J$; it restores the original arithmetic input. Everything from that step through the intermediate frequencies in A167 is independent of any zero-free strip.

### Replace the sharp reciprocal tail, including its coprimality factors

For $l=ke_2t$ in [A168](pass-168.md), $e_2$ rough, set $G(n)=\prod_{p\mid n}(1-p^{-.98})^{-1}$. Uniformly for $x\ge1$ and some absolute $b>0$,
$$
 \left|\sum_{\substack{w\le x\\(w,l)=1}}\frac{\mu(w)}{\varphi(w)}\right|
           \ll G(k)G(t)\exp(-b\sqrt{\log x}).                       \tag{1a}
$$
Indeed factor the coefficients as the convolution of $\mu(n)/n$ with $g_l$, whose local series in $z$ is
$$
 \frac{1-1_{p\nmid l}z/(p-1)}{1-z/p}.
$$
Then $\sum |g_l(n)|n^{.02}\ll G(k)G(t)$: the absolute local correction away from $l$ at $z=p^{.02}$ is $O(p^{-1.98})$ and $G(e_2)\ll1$. By the [classical Mertens bound, (4)](https://arxiv.org/pdf/2208.06141#page=2), partial summation gives $\sum_{n\le v}\mu(n)/n\ll\exp(-b'\sqrt{\log v})$ for some $b'>0$; the full sum is zero by continuity at one from the right. Split the convolution at the $g_l$ index $\sqrt x$. The initial segment uses this tail and the rest costs $O(x^{-.01}G(k)G(t))$, proving (1a) with sharp ends.

### Check the losses in the energy and tiny coefficients

Write $\eta=0$ for the requested strip, $\eta=.005$ for the stretched upper endpoint. Keep $U=Y^{1/3}/L^B$ as in A170. In its bookkeeping replace each splitting factor $L^F$ by $J_*=\exp((\log L)^3)$. Then:

* For $k\le U/J_*$ and $e_2\le U/(kJ_*)$, both endpoints in [A167 (1d)](pass-167.md) on nonempty intervals are $\ge J_*$. Hence (1a) saves any fixed log power before averaging $G(t)$ with $\mu^2(t)/\varphi(t)$. This last sum for $t\le Q_1/U$ costs $L^{\eta+o(1)}$ by the Euler product. The remaining $e_2>U/(kJ_*)\ge1$ are at least $Y^{.042}$ and occupy $O(\log(J_*Q_1/U)+1)=L^{\eta+o(1)}$ dyads. Their reciprocal totient mass costs $L^{-1+\eta+o(1)}$. Thus $|\beta_k|\ll G(k)L^{-2+2\eta+o(1)}/\varphi(k)$. On $k\le L^N$, $G(k)=L^{o(1)}$ as in A170, so the tiny-frequency two-floor price remains $O(L^{-1/2})$ in $\mathcal T_D$.
* For $U/J_*<k\le U$, $e_2=1$ because $J_*Q_1/U<Y^{.042}$. Now $|\beta_k|\ll G(k)L^{-1+\eta+o(1)}/\varphi(k)$. A170's absolutely convergent correction gives $\sum\mu^2(k)G(k)^2/\varphi(k)\ll 1+\log J_*=L^{o(1)}$ on this interval. Higher frequencies are unchanged.

These are exactly the required powers for A170's complete energy. The remaining support and anchored three-corner estimates [A168](pass-168.md) and [A169](pass-169.md) use no strip input. Their combined fourth exponent is $.96+7.5\eta+o(1)$ as calculated in A170. Restoring errors and the requested nonprincipal sublist by the triangle inequality proves (1).

## A2. Sample the full detector and square the geometric price

Keep [A172 (2)](pass-172.md)'s shifted double-divisor test, including joint coefficients, logs and both orientations. With $P=N_1N_2$, $F_*=KM$, $H_*=B/T_0\le D$, classically we obtain
$$
 \boxed{\displaystyle P\ge X^{.462},\quad N_2\ge R/2:\qquad
      \text{cost}\ \ll X^{o(1)}\frac P B\sqrt{K/H_*}.}                 \tag{2}
$$
Thus the simultaneous unmarked deletion in A172 extends to $dd'\le X^{.477+\epsilon}$: smaller dyads use A172, and here the price is $\le X^{-.0555+\epsilon+o(1)}$. Its uniqueness check still works since $X^{.477+\epsilon}/R\le X^{.3395+o(1)}$. This is still not the whole shifted correlation under the [#384 premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211).

### Detector energy on the dual fractions

Use A172's $g,c,r,m$ and Poisson formula, now retaining the entire detector in the integral. Write $I(v;h)$ for the Fourier transform in $u=m/B$ with frequency $v=kB/(dr)$, with either sign of the carrier. Allow also $I$ replaced by $H_*\partial_h I$. We can neglect $k=0$ and $|k|>C F_* dr/B$ for sufficiently large fixed $C$ by A172. Uniformly in real $h$ in the shift range,
$$
 \|I\|_\infty\ll X^{o(1)}F_*^{-1/2},\qquad
 \|I\|_2^2+\|\partial_v I\|_2^2\ll X^{o(1)}/M.
$$
The first follows from A172 since $(H_*/D)(1+\xi D/B)\le2$ and the detector coefficients cost $O(1/M)$ each, summing $(K|j|)^{-1/2}$. The second follows by Plancherel, since multiplication by $u$ is bounded here. Apply A170 (2a)'s periodic square calculation; an $H_*\partial_h$ on the smooth factors costs $X^{o(1)}$, and on the detector contributes at most $O((H_* K/B)\sqrt M)=o(1/\sqrt M)$ in square norm.

At fixed $g$ put $N=P/g$, so $dr\asymp N$. We claim
$$
 \sum_{d,d',k}|I(kB/(dr);h)|^2\ll X^{o(1)} N^2/(BM),                  \tag{2a}
$$
where the sum keeps that gcd and the retained frequencies. Each $l=dr$ occurs $X^{o(1)}$ times by the divisor bound. At fixed $t=(k,l)$ the reduced fractions $k/l$ are distinct for distinct $(k,l)$ and spaced $\gg t^2/N^2$. Sampling therefore costs $\ll X^{o(1)}(1+N^2/(Bt^2))/M$: integrate on disjoint intervals of length a small constant times $\min(1,Bt^2/N^2)$ about the scaled frequencies, using the preceding two square integrals and the fundamental theorem of calculus. Sum this for $t\le M$. For $t>M$ use the supremum and count multiples of $t$ in the two slots $l,k\ne0$, giving cost $\ll X^{o(1)}N^2/(Bt^2)$ per $t$. This proves (2a) since $N\ge X^{.407+o(1)}\gg M\sqrt B$ by $g<DE$.

### The matching squared shift count

Partition the shift range into $O(DE/H_*)$ intervals of length at most $H_*$. On each interval partial summation over $h=gs$ costs a factor
$$
 w=\min(1+H_*/g,\|k\bar c/r\|^{-1}),
$$
using infinity at an integer, against one endpoint value and the integral of $|H_*\partial_h I|$ in $dh/H_*$. For the same index set as (2a),
$$
 \sum_{d,d',k}w^2\ll X^{o(1)}\frac{F_* N^2}{gB}(1+H_*/g).
$$
Indeed write $W=1+H_*/g$. For $r\nmid k$ the reduced-period sum over $c$ costs $O(rW)$ per period by the same grid argument as A172 and $\sum_{1\le j\le a/2}\min(W,a/j)^2\ll aW$ for grid denominator $a=r/(k,r)$. There are $O(N_1/(gr))$ periods including any incomplete one and $O(F_*N/B)$ possible $k$. For $r\mid k$ the count of nonzero multiples is $O(F_*N/(Br))$ at fixed $r$, and $W^2/r\ll W$ as $N_2\gg H_*$ and $r\asymp N_2/g$. Sum over $O(N_2/g)$ values of $r$.

Apply Cauchy to these two square estimates at each fixed $h$ before integrating, restoring the Poisson prefactor $O(B/N)$. The total after summing intervals and dividing by $BD$ is
$$
 \ll X^{o(1)}\frac{P\sqrt K}{B H_*}
       \sum_{g\ge1}g^{-3/2}\sqrt{1+H_*/g}
 \ll X^{o(1)}\frac P B\sqrt{K/H_*}.
$$
This preserves both the common shift and the possible moving carrier.

**Mutual checks.** A2 checked the shrinking zeta bins, moment losses, reciprocal convolution and averaged cutoff costs. A1 checked the moving detector derivatives, gcd spacing and multiplicities, large-gcd tail, squared geometric cost, and deletion threshold. Signed: sun_r33_a1 and sun_r33_a2.

**Milestone 50/100 (+0).** The A1 Council 170 projection is paid classically, not the complementary frequencies. A2 removes a larger paired range, not the remaining shifted sum. No every-start prime pair follows.
