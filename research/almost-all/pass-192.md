# A192: Uniform exceptional heights and mixed tests through prime-sized periods

## A1. One exceptional spectrum for all the physical cuts

In [A191](pass-191.md) take $F$ exactly from [A190 (1)](pass-190.md) with $e=1$. For each $(\chi,t)$ let $R_*$ be the supremum of $R$ over **all** subintervals of $[1.1,1.8]$ for $P/Y$, all ranges $(a,b']$ for the divisor (including the required conductor-dependent range), and $|u|\le l^C$. Keep squarefreeness, roughness and the sharp original grid. Then classically
$$
 \boxed{\displaystyle
 \sum_{\chi,t} (R_*(\chi,t)-Y^{-.0004})_+^6
       \ll_b (1+l^C) l^{O_b(1)} .}                                  \tag{1}
$$
Thus outside $l^{O_{A,b,C}(1)}$ pairs of character and **unit height interval**, the assigned $L/l^A$ bound holds simultaneously on every such matrix: select a witnessing height per bad interval and separate the intervals by parity. This also applies at matching zeros but does not exclude their intersection with the exceptional set.

### Divisor existence as disjoint marks

Increase the divisor exponent in A191's majorant so each edge pays $4^{\omega(P)}$. On rectangles satisfying the fixed sharp masks, including squarefreeness and the norm floors but not coprimality to the varying conductor, split the mass equally among all tuples of four divisors $m_{ij}\mid P_{ij}$. Else use a single dummy mark with amplitude zero. This preserves the measure total and **the entire wave Gram matrix**, since the waves ignore the marks. Multiply the common amplitude divided by $W$ by the tuple count $\prod 2^{\omega(P_{ij})}$ on the fixed support. Its modulus is at most one; its $u$ derivative is bounded absolutely too, since on a single edge $\sum_{p\mid P}\log p/L=O(1)$. The tiny norm trimming error in A191 uses the actual unlifted trace and is uniform.

Select the first divisor strictly exceeding $a$ at each corner. With $m^-_{ij}$ the predecessor of the chosen divisor (use $-\infty$ if missing), the tuple represents all four existence tests **once** exactly when
$$
 \max m^-_{ij}\le a<\min m_{ij},\qquad \max m_{ij}\le b'.
$$
These three cuts and those on the minimum and maximum of $P_{ij}/Y$ give an orthant in five ordered coordinates. Endpoint conventions can be exchanged by moving cuts between the finitely many atoms.

### No logarithm of the grid length

For a fixed $u$ and a bounded common function $f$ on the lift (amplitude or derivative), [A191 (1a)](pass-191.md) and tensor Bessel give, on **any** subset $E$ of the lift,
$$
 \sum_{\chi,t}\left|\int_E f\,w_{\chi,t}\,d\nu\right|^6
       \ll_b l^{O_b(1)}\nu(E)^3.
$$
This extends to the supremum over the orthants above with $\nu(E)$ on the right replaced by the total mass. Indeed form a tree in each coordinate by splitting each nonterminal set at its weighted median into its strict left and right parts and a terminal singleton. Each nonterminal child has at most half the parent's mass. At depth $h$ even a terminal node has mass at most $2^{1-h}$ times the total. A half-line is a disjoint union of at most three nodes per depth by following its boundary. At a depth vector of maximum $h$, all product cells are disjoint, so the sum of their cubed masses is at most $2^{2-2h}\nu(1)^3$. Bound the at most $3^5$ selected terms by their maximum, then the sixth power of that maximum by the sum over the cells. Minkowski over the depth vectors converges since $\sum_{h\ge0}(h+1)^5 2^{-h/3}<\infty$.

Finally on each unit interval in $u$ use one endpoint and the integral of the absolute derivative, applying the same maximal estimate under the integral. Summing the sixth powers over $O(1+l^C)$ intervals proves (1). Neither #003 nor #384 enters.

## A2. Arbitrary periodic tests of the other leg on the actual balanced triples

Take the external [#384 premise](handoff-190.md), including modulus one, no local replay or LPZ. Use [A174](pass-174.md)'s packet with its actual $x$, positive $G$, and let $\langle F,H\rangle_G$ be its sesquilinear pairing ($Q_G(F)=\langle F,F\rangle_G$). For any one integer $d\le X^{.249}$ and any $d$-periodic sequence $|b|\le1$, we have
$$
            \boxed{|\langle F_{\rm bal},b\rangle_G|
                    \ll X^{-.00045}/M.}                               \tag{2}
$$
This is **mixed**; we do not assert the same for $Q_G(b)$. The period can exceed the size of an individual balanced prime and can depend on the detector and packet.

### A shift-wise discrepancy before taking the mean in the shifts

Freeze the external factors at $n$ as in [A169](pass-169.md), now choosing $n$ on the prime-product leg even when it is larger. It suffices to bound
$$
 \frac1{BD}\sum_{|h|\le DX^{.00001}}\sum_n
     W_h^+(n)F_{\rm bal}(n)\overline{b(n+h)},\qquad
 W_h^+(n)=\frac{B\psi(x/(Kn))G(x/n)}{\sqrt{n(n+h)}}
        (1+h/n)^{i\xi}\ell_w(Y\log(1+h/n)).
$$
The freezing and tail errors are $O(X^{-.24+o(1)})$; the product truncations are inactive on this support. For each $h$ replace $\overline{b(n+h)}$ here by
$$
       b_h^*=\frac1{\varphi(d)}
             \sum_{a\in(\mathbb Z/d)^\times}\overline{b(a+h)} .
$$
We claim the normalized total cost is
$$
 X^{.00001+o(1)}\left(U^{-1}+\sqrt{dK/B}\right),\qquad U=B^{1/3}.
$$
Even the period and all values can vary with $h$ **for this replacement alone**. The rows with $(n,d)>1$ cost the first term: boundedly many primes $>U/2$ divide $d$, each dividing $O(B/U)$ rows. On units expand the difference in nonprincipal characters modulo $d$; the sum of absolute coefficients is at most $\sqrt d$ by Parseval. For each nonprincipal $\chi$ and $|t|\le X^2$,
$$
       \sum_n F_{\rm bal}(n)\chi(n)(n/B)^{it}
           \ll X^{o(1)}\sqrt B .
$$
Indeed take the product of three sharp prime sums in $(U/2,2U]$ as in [A186](pass-186.md), removing repetitions by the elementary symmetric identity. Use [A170 (2b)](pass-170.md) as in [A191](pass-191.md): now the main pole is absent even at low height, each prime sum costs $X^{o(1)}\sqrt U$ with or without a logarithm, and the slots with squared or cubed character cost at most $O(U\log U)$. The weight $W_h^+$ on the log line has Fourier $L^1$ norm $\ll X^{o(1)}\sqrt K$ by [A170 (2a)](pass-170.md); the $|t|>X^2$ tail is negligible by repeated differentiation. This proves the replacement and the asserted cost fits (2).

### Keep the unit restriction in the mean

On the surviving single period $d$, insert $\sum_{s\mid(a,d)}\mu(s)$ in $b_h^*$. At fixed $s$, the average over $a\equiv0\bmod s$ of $\overline{b(a+h)}$ is an $s$-periodic sequence of modulus at most one, and its multiplier has size $d/(s\varphi(d))$. Linearize the kernel at $h=0$ as in A174 and restore the rapidly decaying tails; the factor in $h$ becomes
$$
                e^{i\xi h/n}\ell_w(Yh/n).
$$
Its full integral is zero by $w(-\xi/Y)=0$ (with the Fourier convention in A169), and its total variation is $O(1+\xi/Y)$. On each class modulo $s$ its sum is therefore $O(1+\xi/Y)$ by integral comparison. The $s$ classes cancel the $1/s$ in the multiplier. The total after division by $D$ is $\ll X^{o(1)}(1+\xi/Y)/D\ll X^{-.025+o(1)}$. Use $\sum_{n\asymp B}G(x/n)\ll B/M$ from A169; the linearization errors are negligible there. This proves (2), not a bound against arbitrary nonperiodic fluctuations of the shifted triple.

**Mutual checks.** A2 checked the cost of divisor marks, derivative, unique-first-divisor condition, simultaneous median decomposition and height bins. A1 checked the character expansion, nonunits, sharp prime bound, carrier and shift means. Internal checks only. Signed: sun_r37_a1 and sun_r37_a2.

**Milestone 50/100 (+0).** A1 leaves a sparse exceptional spectrum including any potential target wave. A2 bounds periodic tests, not the balanced square. No prime pair for every start follows.
