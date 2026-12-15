# B093: Calibrate a zero-mean phase and distribute divisors in the pooled short box

**45/100 (+0).** B1 gives an exactly zero projected mean with one damped phase in each ordinary high-half cell. B2 obtains a three-quarter level including prime powers for a different, pooled square-root box under the hypothetical close zero. No pointwise witness follows.

## B1. A single multiplicative phase whose projected cell sum is exactly zero

The [B092](pass-092.md) obstruction came from a positive projected mean already sufficient to saturate the proposed square. We now change the observable. For fixed small $t>0$ put $N=\lfloor 2/t\rfloor$, $\theta=\pi/(N-1)$, choosing $2/t$ nonintegral. At primes set
$$
       g_r(q)=r e^{i\theta}\mathbf1_{q>Y^t},
 \qquad G_r(m)=-\frac{\log m}{r\sin(\theta/2)}
                         \Im(e^{-3i\theta/2}g_r(m)),
$$
extending $g_r$ completely multiplicatively. There is a choice of fixed powers, with $t<.01$, for which the following hold on **every** [B090](pass-090.md) cell at every sufficiently large input. For each cell one can use its projected polynomial alone to choose a unique radius $r_c\in(0,1/2)$ such that
$$
                \mathcal L_c[\Pi G_{r_c}]=0,\qquad r_c\gg\sigma_c .      \tag{1}
$$
Here $\Pi$ is B090's common projection for this new choice of powers; $\sigma_c$ refers to its [B092](pass-092.md) scale. Write
$$
       A_c=\mathcal L_c[(\log m)\mathbf1_{P^-(m)>Y^t}].
$$
On a failure at that cell,
$$
           \mathcal L_c[G_{r_c}]
                         \le -r_c^{N-1}A_c,\qquad r_c^{N-1}A_c\ge Y^{-o(1)}. \tag{2}
$$
The implied constants are not practical: $N$ may be enormous, though fixed. In contrast to [B087](pass-087.md) this is a single damped multiplicative test whose **raw** cancellation on the stated scale would suffice and does not conflict with its projection. The radius depends on the cell, not on whether it fails.

### Two scales, with no comparison of exceptional characters required

First fix the powers $\gamma_0,a_0$ of B092 for tolerance $10^{-5}$ and set $t=\gamma_0a_0$, decreased slightly via $a_0$ if necessary to make $2/t$ nonintegral. Use B092 at those powers **only to supply genuine rough rows**. Its clean outputs are rough above $Y^t$. They carry at least $(1-10^{-5})M_c^{(0)}$ of that projected prime mass; by [B091](pass-091.md) and B092 each clean value of the projected prime weight is $\ll L\sigma_c^{(0)}$ on a contributing offset. Since $M_c^{(0)}\asymp C_{Y^t}(n)\sigma_c^{(0)}$, it follows that
$$
                    A_c\gg C_{Y^t}(n).
$$
The first scale's suppression has canceled, not been equated to a second one. Now fix a much smaller $\gamma$ in $R=Y^\gamma$ and new $z=R^a$ for the projection in (1), retaining cells with $D\le R^{1/10}$ and $H\ge YR^{-1/10}$. These are a subset of the first family. By Mertens and [B001](pass-001.md), $C_{Y^t}(n)\asymp C_z(n)$ for these two fixed powers.

### The polynomial including both real signs

Let $B_j(m)=(\log m)\mathbf1_{P^-(m)>Y^t,\ \Omega(m)=j}$, $1\le j\le N$. In this range of outputs these exhaust the rough support, including repetitions; $B_1=\Theta$ there and on the quadratic integration support. Write $T_j=\mathcal L_c[\Pi B_j]$; then $T_1=M_c$. We have
$$
             0<T_j\ll_t C_z(n),\qquad T_3>8 M_c.                       \tag{3}
$$
Indeed use [B088](pass-088.md)-[B090](pass-090.md)'s ordered-prime calculation at this **fixed** $t$. For clarity, dividing by the common principal multiplier $P$, the main term is the average over the normalized smooth cell variable $x$ and legal conductor residues $v$ with
$p\equiv r_{\rm class}\bmod D$ of
$$
 H_j(\log_Y(n+x^2)/t)
 (1-\chi_*(v)(n+x)^{\beta-1})
 (1+(-1)^j\chi_*((v-n)^2+n)(n+x^2)^{\beta-1}),
$$
with the character terms absent unless active. Here $x$ denotes the offset, $v$ the linear residue. Both real factors are $\ge\eta$; for odd $j$ they are precisely the prime model. The finite family $H_j$ of B089 is smooth near $2/t$ and positive there by the nonintegrality choice. Also $H_3(2/t)\ge\frac12\log^2((2/t-1)/2)>10$ by restricting both coordinates to the corresponding square. The errors after division by $P$ are $\le\epsilon\eta^2$ with arbitrarily small fixed $\epsilon$ by choosing $\gamma$ after $t$: the ordered-product power error from repetitions is $O(Y^{-t+o(1)}R^{3.2})$, each prime replacement has $Y^{-.2t}R^9L\ll R^{-8}$ relative allowance, and the same density bins with $24\gamma<t/2$ apply. The finitely many constants for the tuples can depend on $t$; take $\epsilon$ smaller than the minimum positive limiting shape density times a sufficiently small constant. This proves (3), retaining the **opposite** real correction on even counts.

On the physical and integration supports,
$$
     G_r=B_1-\sum_{j=2}^N b_j r^{j-1} B_j,\qquad
     b_j=\frac{\sin((j-3/2)\theta)}{\sin(\theta/2)}\ge1.
$$
Thus the projected polynomial starts at $M_c>0$, decreases strictly and is negative by $r=1/2$ from the triple term alone. At its zero, (3) gives $M_c\ll_t r_c C_z(n)$, proving (1). On failure all contributing rough rows are composite, proving (2); the lower there uses the ineffective gap bound and fixed $N$.

### Different offsets

With B090's exterior factors, use **raw** $G_{r_c}$, not $G_{r_c}-\Pi G_{r_c}$, as the coefficient on each offset. The cell totals agree by (1). On failure the sum of products over ordered distinct offsets with $\gcd(p_k m_k,p_l m_l)=1$ is at least
$$
                    (1-o(1))r_c^{2N-2} A_c^2.
$$
Indeed each contributing output is rough above $Y^t$, and B091's divisor deletion at exponent $t/2$ costs a fixed power since the raw values are $O_t(L)$. This includes the diagonal in the deletion. Hence an upper of half this scale would suffice even pooled over any nonempty selection of genuine high-half failures. The coefficients are still one-signed on failures; an estimate for a varying radius is needed, and **no cancellation is proved**.

## B2. A three-quarter distribution level for every divisor in a separate square-root box

The high-half union is obstructed on ambient inputs by [B092](pass-092.md). Here we switch **windows and quantifiers**, not signs: retain genuine split prime $p$ and $\chi(Q)=+1$ at the same $k$, but pool starts. Only under the hypothetical Page zero $w\le\exp(L^{.30})$, $L=\log Y$, $\Delta=1-Y^{2(\beta-1)}\le L^{-4}$, fix any unit $b\bmod w$ with $\chi(b)=+1$. Put $K=\sqrt Y$ and take
$$
  p\in(1.4Y,1.5Y]\ {\rm prime},\quad K<k\le1.1K,\quad p\equiv k\equiv b\bmod w .
$$
Thus $n=p-k\in(Y,2Y]$, $w\mid n$, $Q=p+k(k-1)\asymp Y$, $Q\equiv b^2\bmod w$. No assertion such a zero exists. No matching-kernel exclusion is needed here. For arbitrary subintervals $I,J$ of the displayed ranges write $N(I,J)$ for the number of these rows, $N_0$ for the full count, $N_d(I,J)$ for the count with $d\mid Q$. Define multiplicative $g$ on prime powers by
$$
 g(s^j)=\frac{s-2}{(s-1)s^j}\quad(s\nmid2w,\ j\ge1),\qquad
 g(s^j)=0\quad(s\mid 2w).
$$
For fixed $\delta>0$, arbitrary fixed $A,C>0$,
$$
 \sum_{d\le Y^{3/4-\delta}}\tau(d)^C
       \sup_{I,J}|N_d(I,J)-g(d)N(I,J)|\ll_{A,C,\delta} N_0 L^{-A}.        \tag{B}
$$
In fact the proof gives $N_0\exp(-L^{.32})$ in place of $N_0 L^{-A}$, useful for absorbing a second $\Delta^{-1}$. This includes repeated prime powers, not only squarefree moduli. By [B056](pass-056.md)'s Page estimate,
$N_0\sim .01\,Y K\Delta/(2w\varphi(w)L)$:
in this class the linear density is $(1-p^{\beta-1})/(\varphi(w)\log p)\sim\Delta/(2\varphi(w)L)$. Thus the saving in (B) is **relative even after the first rare sign**.

### Reduced additive frequencies

Only $(d,2w)=1$ matters. Write $P_I(\alpha)=\sum_p e(\alpha p)$, $U_J(\alpha)=\sum_k e(\alpha k(k-1))$, on the specified classes and intervals, $e(x)=\exp(2\pi i x)$. Then
$$
   N_d(I,J)=d^{-1}\sum_{e\mid d}\sum_{h\bmod e}^*
                     P_I(h/e) U_J(h/e).
$$
The letter $e$ as denominator here is an integer. The model for each inner sum is $\mu(e)N(I,J)/\varphi(e)$: for the linear primes the unit average is $\mu(e)/\varphi(e)$, and on squarefree odd $e$ the complete mean of $c_e(k(k-1))$ is one by CRT, since each prime has two roots. Summing this model gives $g(d)$. After summing multiples of $e$ the cost of an absolute error is at most $L^{O_C(1)}\tau(e)^C/e$ by the elementary divisor-moment bound.

For $e\le E_0=\exp(L^{.34})$ apply the [Page estimate](https://arxiv.org/pdf/2003.02201#page=2) modulo $ew$ as in B056. The prime density is identical on all unit lifts of $b$, including the same real correction. Thus replacing $P_I$ by its unit mean times $P_I(0)$ costs $\ll eY\exp(-c\sqrt L)$ uniformly by endpoint subtraction; the possible zero remains in range since $1-\beta\ll L^{-5}$. Replacing the $k$ sum by its complete mean costs $O(e)$ per frequency by CRT. The summed losses are negligible by [B056](pass-056.md)'s $\Delta^{-1}\le\exp(O(L^{.30}))$. Beyond $E_0$ the proposed models themselves have negligible total cost by the extra $1/\varphi(e)$.

### Collision energy of the square-root interval

For $E<e\le2E$ the [additive large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1) gives
$$
 \sum_{e,h}^*\sup_I |P_I(h/e)|^2\ll L^{O(1)}(Y+E^2)Y ,
$$
since distinct reduced fractions are separated on the circle by $\gg E^{-2}$. The maximum follows by binary interval decomposition, applying the estimate to disjoint pieces on each scale and Cauchy over the $O(L)$ pieces of each interval. On the other side,
$$
 \sum_{e,h}^*\sup_J |U_J(h/e)|^2
      \ll L^{O(1)}(E^2K+EK^2).
$$
Indeed use the same decomposition, complete all frequencies modulo $e$, and count collisions. For $h_0=k-k'\ne0$, $e\mid h_0(2k-h_0-1)$ permits $O(1+K(e,h_0)/e)$ choices of $k$. The count summed over shifts including the diagonal is $\ll K+K^2\tau(e)/e$, even discarding the progression. Pairs in disjoint pieces on one scale are bounded by this same full count. Orthogonality supplies a factor $e$, proving the estimate.

Cauchy, including the $1/e$ cost, now bounds the block divided by $YK$ by
$$
 \ll L^{O_C(1)} E^{o(1)}
     \sqrt{\left(1+\frac{E^2}Y\right)
              \left(\frac1K+\frac1E\right)} .
$$
The subpower here is in **$E$**, from the maximum divisor weight, so through $\sqrt Y$ it saves against $E^{-1/2}$ even at the lower cut. Above $\sqrt Y$ the comparison is $E/Y^{3/4}$, giving the required strict power margin. This proves (B).

The intended use is $q\mid Q$ a split prime, with a second test $d\mid Q/q$ through $\sqrt{Y/q}$ from a character-divisor switch. This needs $qd\ll\sqrt{Yq}$, hence reaches all $q\le Y^{1/2-\epsilon}$ at fixed margin. The last layer, small primes, and extraction of a genuine second prime are separate steps. There is no conclusion here at one prescribed start or in the high half.

**Mutual checks.** R17 B2 checked B1’s two-scale rough supply, parity of real waves, angular coefficients, unique root and subpower floor. R17 B1 checked B2’s prime-power model, class normalization, collision energy and exponential savings on the reduced denominators. Joint B1/B2 signoff.
