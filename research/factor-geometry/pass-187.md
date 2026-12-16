# C187: Split the Rosser supports and allow a joint sparse mask

**R36 Persistent. 55/100 (+0) on every-start prime pairs.** C1 raises the two-factor floor using the actual linear-sieve support. C2 handles nonseparable denominator and cofactor weights with a joint mass bound. Neither gives a prime pair at every start.

## C1. Use the support of the linear weights, not just their level

Classically in [C186 (235)](pass-186.md) take
$$
       \boxed{(b_2,b_3)=(.381,.49),\qquad r\le M^{.01}.}             \tag{237}
$$
Every class, all the stated phase intersections and their actual occupancy condition are unchanged. We do **not** claim distribution for every squarefree modulus through $M^{1.15}$.

Use C186 with $D=1.15$, $c=.381$, $U=.925$. Take the actual [Rosser supports (4.17)-(4.18)](https://arxiv.org/pdf/math/0412220#page=33) both below and above. Write a modulus in the error as $d=p_1\cdots p_j$, primes strictly decreasing, including the unique largest mark first when present. In both cases
$$
    p_1\le M^{.925},\qquad p_1\cdots p_{i-1}p_i^2\le M^D
                    \quad(2\le i\le j).
$$
Indeed, for the lower weight the cubic condition $p_1\cdots p_{i-1}p_i^3<M^D$ holds at even indices. For the upper weight with a mark it holds at the **same** indices, since it holds at odd indices before prepending the mark and the level without it is $M^D/p_1$. For odd $i>1$ the preceding cubic condition implies the displayed square condition by ordering.

Assign prime factors in order to two products with capacities $M^{.9795}$ and $M^{.1705}$, putting the largest first in the former. No prime can fail to fit in both: at the first failure the product so far times $p_i^2$ would exceed the product of capacities. Thus one selected $e\mid d$ satisfies, for $\delta=\log_M d$,
$$
  6\delta-2-4(.98045)+.0005\le \delta-.1705
      \le\log_M e\le .9795 <.98045-.0005 .
$$
For the first inequality use $5\delta\le5.75<5.7508$. This gives exactly the factor required in [C184 (231)](pass-184.md), **replacing** its existence argument. No further use of the original mark or prime ceilings is needed there. More explicitly, lower dyads still use C181 or C172; density detachment still fits since $M^{1.15}<X$. With $\lambda=.98045$, $s=\log_M e$, the three exponents inside C184's last squared-price bracket, apart from $o(1)$ and with $J=M^\lambda$ at worst, are
$$
 3\delta-s/2,\qquad 1+\delta+s/2,\qquad 1+\lambda+s.
$$
All are strictly below $1+2\lambda$, and larger $J$ only helps. The small additional presieve divisor costs a subpower as before. This proves the needed distribution bound on the union of the two supports, including the untwisted estimate used for the presieve gap.

Here $2<D/c<4$, and $2\le(D-t)/\min(c,(D-t)/2)<3$ for the marks. C186's logarithm bounds give a normalized lower constant in $(.000369,.000370)$. Its repeat estimate, transfer to a fixed fraction and three-factor deletion prove (237). This argument does not turn either partner into a prime, nor require equality of the two sets of offsets.

## C2. A two-dimensional mask on the denominator and cofactor

Still use [C186](pass-186.md)'s exact smooth box through $X^{.027}$, but replace the two masks $z_m A_c$ by an **arbitrary joint** coefficient $z_{m,c}$, $|z_{m,c}|\le1$. Classically the price is $\ll MX^{-.0001}$ if
$$
          \boxed{\displaystyle\sum_{m,c}|z_{m,c}|^2\le C X^{.02504}.} \tag{238}
$$
For example this allows every denominator through $X^{.027}$ together with arbitrary choices per denominator on $\ll C X^{-.00196}$ cofactors, up to an absolute constant. With a dense mask the general determinant obstruction of C186 remains open.

In [C161](pass-161.md)'s centered expansion put $w_{fc}=|\sum_e b_e z_{ef,c}|$, with the same squarefree restrictions. By $\sum_e |b_e|\ll X^{o(1)}$ over the relevant range, Cauchy and the divisor bound give on $f\asymp D=X^d$
$$
 \max w_{fc}\ll X^{o(1)},\qquad
 \sum_{f,c}w_{fc}^2\ll DC X^{-\xi+o(1)},\qquad \xi=(d-.02504)_+ .
$$
Indeed the squared sum costs at most a subpower times $\sum_{f,c,e}|b_e||z_{ef,c}|^2$, and $ef$ determines the pair up to divisor multiplicity. The endpoint and low-frequency estimates use only the pointwise bound: in [C166](pass-166.md) at each fixed $f$ the entire cofactor list is arbitrary.

Now take $k_*=.0498+\xi$ in C186. The equal-modulus term gains $X^{-\xi}$: on each $f,c$ the multiplicity after the ratio Cauchy costs $\sum_{j\asymp J}(j,c)\ll JX^{o(1)}$ by divisors. For distinct moduli we gain **one**, not two, copies of $X^{-\xi}$. In fact on the retained cofactor pairs the [C184](pass-184.md) strip bound before averaging is $\ll X^{o(1)}B_* N_*/S_0$, with second moment of $B_*$ bounded up to subpowers at every $f,f'$. This estimate is uniform in the allowed labels. The mean of $w_{fc}w_{f'c'}B_*$ over all four indices, with the retained-pair indicator, is $\ll X^{-\xi+o(1)}$ by Cauchy. Discarded cofactor pairs cost $O(X^{o(1)}N_*/S_0^2)$ in the mean by the original pointwise bound, sufficient if $S_0\ge X^\xi$.

Thus use C186's formula for $g$ with $.0498-\xi$ replaced by $.0498$ and minimum $.003$ instead of $.001$. The determinant exponent obeys $e\le 2d-.0498-\xi+o(1)\le.00224+o(1)$, so all three strip margins follow from C186's unrestricted case (at $g=.003$ they also hold by substitution). The equal-modulus and distinct squared prices are respectively $\ll X^{-.00022+o(1)}$ and $\ll X^{-.000205+o(1)}$. Summing after square roots proves (238), without a divisor filter or separability assumption.

**Mutual checks.** C2 checked the actual Rosser supports, parity after mark insertion, packing capacities, all three exponents and the normalized lower constant. C1 checked the centered cofactor expansion, the two moment costs, the discarded-pair price and the determinant range. Internal checks only. Signed: sun_r36_c1 and sun_r36_c2.
