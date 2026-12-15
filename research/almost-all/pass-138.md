# A138: Read both square-grid signs and count genuine pairs on almost every high half

## A1. A positive composite table reads both signs to absolute error below .00067

Let $S=.94R+.06W$ of [A132](pass-132.md). Keep its **original** gates $E=\bigcup_{i=2}^5 E_i$, $B=\bigcup_{j=2}^5 R_j$ (here $B$ denotes a shape, not a donor), roots and floors. Put
$$
 A=\sum_{i=2}^5 w_i,\quad V=\sum_{j=2}^5v_j(J^2),\qquad
 F(z,h;N)=1_{\{P^-(N)\ge Y^z,\ 2\le\Omega(N)\le h\}},
 \quad m(z,h)=\sum_{i=2}^h v_i(z)
$$
with the last volumes **unweighted** at the indicated floor. Use the actual $J^2$ in the following $dB$ integral, its continuous simplex limit only in $V$:
$$
 C=\int_{\rm cc}\left(.94\,1_E F(.0325,11;Q)
              +.06\,1_B J^2 F(.0425,10;P)\right)dB,\qquad
 K=.94\, A\,m(.0325,11)+.06\, V\,m(.0425,10).
$$
Count both contributions where they overlap. Then
$$
             \boxed{\quad |S-(C-K)|\le .00067+o(1).\quad}              \tag{1}
$$
In particular $\liminf(C-K)\ge-.27503$ would suffice, and the requested floor on $S$ would force $\liminf(C-K)\ge-.27637$. This is a narrow **error in reading the target**, not evidence for the lower. Both samples use only actual double composites, not separate draws from the two margins. The screen costs on the original denominator remain those of A131-A132.

### Keep the two directed errors opposite

For the first term let $\tau_Q=\sum_{i>11}v_i(.0325)$, and let $D_Q,U_Q$ be the directed linear sieve prices of [A137](pass-137.md) at level $.2499$, floor $.0325$. By A132 the integral over $E$ and **all** rough norms lies in $A[D_Q,U_Q]$ up to $o(1)$. The unweighted simplex price $1+m(.0325,11)+\tau_Q$ lies in the same single-factor interval $[D_Q,U_Q]$: apply the ordinary one-dimensional sieve at that level to integers in $(Y,2Y]$ in units $L/Y$, using the prime theorem on the fixed rough orders for its actual limiting value. Subtract the genuine norm-prime mass $A-R+o(1)$, then the physical tail $T_Q$. After subtracting the matching part of $K$ and before weighting by $.94$, the discrepancy from $R$ is thus
$$
           O_1(A(U_Q-D_Q))+ A\tau_Q-T_Q+o(1),
$$
where $O_1$ bounds the absolute value with constant one. As in A137, $0\le T_Q\le 6.646\tau_Q+o(1)$: in [A075](pass-075.md)'s Gaussian switch each exponent is at least $.0325$ and the largest is at most $1-11(.0325)+o(1)=.6425+o(1)$. Thus the two-group construction still works below $2/3$; the nonunit loss $Y^{1-.0325+o(1)}$ and small-character step still save. Use floor $.08325$ on $P$ at level $.333$. Since $2A>6.646$, the two tail terms together cost **at most $A\tau_Q$**, not a sum of two upper bounds.

Likewise use $D_P,U_P$ at level $.333$, floor $.0425$ and $\tau_P=\sum_{i>10}v_i(.0425)$. The restricted gross $1_B J^2$ against all rough linear arguments lies in $V[D_P,U_P]+o(1)$ by [A076](pass-076.md)'s opposite divisor law on fixed norm shapes, with [A131](pass-131.md)'s bounded continuous weights. The prime to subtract is $V-W+o(1)$. To upper-bound the physical tail, allow **all** norm orders above floor $.062475$ and use $J^2\le1.01+o(1)$ on the original orders by A136. The reverse divisor law of A132 still holds on the linear tail. Indeed the least slot now lies between $.0425$ and $1/11+o(1)$, and the remaining product exceeds the conductor. Use A132's grouped case only with lower threshold $.04$: the changed conductor term is at most $.960$ instead of $.920$, and the zero-mode exponent is $-.0425/2+.2499\epsilon<0$ for sufficiently small $\epsilon$. There are at most 23 factors, with repeats and nonunits still saving a power. The ratio-four unmarked upper at level $.2499$ is $<8.856$ by A136, so the physical tail costs $\le1.01(8.856)\tau_P+o(1)$. Again this coefficient is below $2V$ since $V>5.388$ by A136. Consequently
$$
 |S-(C-K)|\le.94(5.715)(U_Q-D_Q+\tau_Q)+.06(5.489)(U_P-D_P+\tau_P)+o(1).
$$

For an outward replay run the [A137](pass-137.md) code **through the definition of mass**, replacing both occurrences of `6*N` by `8*N`, and append:

~~~python
for z,t,k,a,b in ((6500,49980,11,1060,126),(8500,66600,10,760,123)):
    U=F(2*N*H[up(t*N,z)],t*S)
    D=F(2*N*l[t*N//z],t*S)
    assert 10**7*(U-D)<a and 10**7*sum(mass(False)[k:])<b
assert (94*5715*(1060+126)+6*5489*(760+123))<6700*100*1000
~~~

More generally one can read $S$ to **any fixed precision** by taking sufficiently small fixed auxiliary floors, with all orders at those floors (still finitely many). The tail bills then vanish and the two single-factor price widths tend to zero: in [A095](pass-095.md)'s delay normalization the nonnegative difference $d=H-l$ obeys $d'(s)=-d(s-1)/(s-1)$ for $s>3$. Its decreasing limit must be zero, since a positive limit would give divergent negative integral. The price width is just twice this difference divided by the fixed level. Only the gross transfers on the original four orders in each direction are needed in this version. Neither a vanishing floor with $Y$ nor independent factorization of the two physical coordinates follows.

## A2. An asymptotic for true pairs and all 43 orders on original starts

Put $L=\log X$, $P=n+k$, $Q=n+k^2$. Use [B135](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1ff4ebd7f03f03274587599a11cb7cefe9cf3603/research/pointwise-sieve/pass-135.md)'s local $f_p(n)$ (the fraction of $k\bmod p$ with $p\mid Q$ given $p\nmid P$), $g_p(n)=(1-pf_p(n))/(p-1)$, and
$$
               S_*(n)=\prod_{2<p\le\sqrt L}(1+g_p(n)).
$$
Fix $C,\delta>0$. Outside $O_{C,\delta}(X/L^C)$ starts $X<n\le 2X$, simultaneously for all four odd $c\bmod8$, all intervals $J\subset(n/2,n]$ with $|J|\ge\delta X$, and all $1\le j\le43$,
$$
 \boxed{\displaystyle
 \#\{k\in J\cap\mathbb Z:P\ {\rm prime},\ P\equiv c\bmod8,\
                P^-(Q)>X^{.0464},\ \Omega(Q)=j\}
   =\frac{|J|S_*(n)}{4L^2}\big(H_j+o(1)\big).}                       \tag{2}
$$
Here $H_j=H_j(1250/29)$ as in [A133](pass-133.md), the unordered exponent-simplex density at total one with floor $.0232$. In particular $H_1=1$: this is a **same-offset prime-pair asymptotic**. Unlike [A135](pass-135.md) its exceptional coordinate is $n$, not $P$. This internal deduction uses the [GMMP preprint](https://arxiv.org/pdf/2610.41356v1#page=5) and the twisted extensions in B135 and [A137](pass-137.md); it is ineffective, not a theorem on every start.

### Transfer the corrections as well as the main weights

Use a cell of length $U=X/L^6$ in $[X/2,2X]$, $K$ its left endpoint, $Y=(1.2K)^2$, with a smooth $0\le\phi(k^2/Y)\le1$ supported inside and equal to one except within $X/L^{12}$ of its endpoints. Use fixed $0<\eta<10^{-4}$ and [A136](pass-136.md)'s $Z,Z_+$. For odd $s$ take these tests (zero on even $s$):
* $R(s)=1_{P^-(s)>X^{.0464}}$, and $T_j(s)=R(s)1_{\Omega(s)=j,\ P^-(s)<Z}$ for $3\le j\le43$;
* $D(4s)=1_{P^-(s)\ge Z}(1-\sum_{Z\le p<Y^{.5-4\eta},\,p\mid s}1)$ and
$E(s)=1_{P^-(s)\ge Z}\sum_{Z\le p<Z_+,\,p\mid s}1$, summing prime divisors;
* both $b_\Lambda(s)$ of A136.

For each such $b$ and each $c$, write
$$
 I_\phi=\int_{k>0}\phi(k^2/Y)\,dk,\quad
 M(b)=\frac{\log Y}{I_\phi}\sum_s W(s)b(s),\qquad
 N(b)=\frac{2\log Y}{S_*(n) I_\phi}
          \sum_{\substack{k>0\\P\equiv c\bmod8}}\Theta(P)\phi(k^2/Y)b(Q),
$$
with $W$ as in A137. Outside $O(X/L^{C+10})$ starts per cell we have
$$
                       N(b)=M(b)+o_\eta(1).                         \tag{3}
$$
Indeed:

1. In [B134](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1ff4ebd7f03f03274587599a11cb7cefe9cf3603/research/pointwise-sieve/pass-134.md) and B135 the least-prime decomposition for $T_3$ works unchanged with cofactor order $j-1$; $E$ is the marked part of $D$ with a shorter prime range. This pays the linear removal and twisted square comparison for the first two bullets. For the last use A136 and A137. All tests are bounded on the shell.
2. Recombine the wheel before truncating the major arcs as in B135 (A2)-(A3). The proof there needs only boundedness for its first large sieve, so arbitrary-log precision against arbitrary start masks still holds through the cutoff $r\le L^B$, taking $B$ sufficiently large. On those moduli average $s$ on units. As in B135 all primes have power size and one can apply Siegel-Walfisz in a final prime after freezing the others. For $b_\Lambda$ use the residual prime $r'=s/(pq)$: on support $r'>q/(2\Lambda)$ and $r'<Z^2$, so roughness forces primality. Its reciprocal-scale summation cost over $p,q$ is $O(1)$ since $\sum1/(pq)=O(1)$. These estimates save any prescribed log powers, absorbing $X/U$ and taper costs.
3. Thus the local multiplier is exactly the truncated odd sum with two cuts of B135. Use the two moment bounds in the [B135 handoff](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f9579e4db94a57c480cd333c43a24769c9191a09/research/pointwise-sieve/handoff-135.md) to replace it by $S_*/2+O(L^{-1/16})$ with the required exceptional count. These bounds use complete singleton means $O(p^{-2})$, not zero. Markov on the preceding arbitrary-mask errors gives any required inverse-log precision per row off the same scale of exceptions. Since $S_*\gg1/\log L$ and $M(|b|)\ll1$ by the final-prime count, this proves (3).

### Restore the hard triples, pay the narrow strip, and keep the balanced cost on the row

Write $T$ for the test $s=pqr'$ with $Z_+\le p<q<r'$ primes. Since $Y/2<s<Y$ on both supports, $b_{1/4}\le T\le b_1$. The normalized model difference is $O(1/L)$: for each $p$ it restricts $q\asymp\sqrt{Y/p}$, reciprocal prime cost $O(1/L)$, and the residual-prime integral costs $O(1/(pq))$ after normalization. The short support causes no extra loss by the prime number theorem with arbitrary log savings. By positivity (3) holds for $T$ too. Also $M(E)\ll\eta+1/L$ with an absolute constant by freezing the near-quarter prime and all but one other prime, since the near-quarter reciprocal sum is $O(\eta+1/L)$. None of these tests uses a prime condition on the auxiliary even number $4s$.

Off repetitions, order three on the $R$ support is $T_3+T+O(E)$, order four is $T_4+O(E)$ since $Z_+^4>Y$, and every higher order is $T_j$. For the prime use
$$
 1_{s\ {\rm prime}}=D(4s)+2T(s)-B_\eta(s)+O(E(s)),
$$
where $B_\eta$ indicates a product of two primes both at least $Y^{.5-4\eta}$. Indeed off the strip every rough triple has all three factors marked, while an unbalanced rough semiprime has exactly one. Orders above 43 are impossible eventually. Order two follows by subtracting the other orders from $R$. Repetitions above $X^{.0464}$ cost $O(X^{2-.0464})$ sites over the whole shell by the reciprocal-square sum and $O(1)$ offsets per $Q$, so their row cost is negligible off a power-small exception; the model cost is negligible as well. For every exact order on the $R$ support the model price is $H_j+o(1)$ by [B129](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3ebefebb146c66f0ef071b64fe4f726a2c8e803e/research/pointwise-sieve/pass-129.md)'s last-prime integration, now on odd $s$ without the scaling by four. In particular $M(B_\eta)\ll\eta+1/L$ by reciprocal primes.

For the **actual** balanced sites use [B137 (A)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3be70c5ebd663943dd19465b7bd3f59d6cc0c71b/research/pointwise-sieve/pass-137.md) on the entire high half once: both factors exceed $X^{1-9\eta}$ eventually. Its product through $z=X^{.000001}$ is $\ll_C S_*$ outside $O_C(X/L^{C+2})$ starts. For this comparison Mertens bounds the ratio through $L^{C+5}$ by a constant depending only on $C$. Above that, expand the logarithm to first order and subtract the complete means $1/(p-1)^2$. The squares and means are summable. The centered sum has squared norm over the shell
$$
        \ll (X+z^2)\sum_{L^{C+5}<p\le z}O(p^{-2})\ll X/L^{C+5}
$$
by Fourier expansion at each prime, Parseval and the dual additive large sieve at spacing $z^{-2}$. Hence its absolute value is at most one outside the indicated exception. The actual balanced charge, summed in the original $\Theta(P)$ units over any disjoint subcollection of cells in the high half, is therefore $O_C((\eta+1/L)X S_*/L)$.

Partition into cells as above, discard an incomplete last cell and for each $J$ use its contained cells. Taper and endpoint errors are $O(X/L^5)$ per row in log weights, even trivially. Take the union of (3)'s exceptions over $O(L^6)$ cells, all tests and classes. Adding the identities and removing $\Theta(P)$ via $\log P=L+O(1)$ gives (2) with $O_{C,\delta}(\eta)+o_{\eta,C,\delta}(1)$ instead of $o(1)$. Let the tolerances decrease slowly, using an extra log power in the exceptional count to absorb all fixed constants before each change. This proves (2). It gives no individual control of the surviving exceptional starts, in particular no transfer to the much thinner square grid.

**Mutual checks.** A2 replayed both delay widths and tail bounds (combined outward error $.000666211782$), checking the two switch ranges and the opposite tail signs. A1 checked the odd wheel multiplier, all logarithmic factors, near-quarter mark, hard-bracket width, balanced comparison, exceptional union and diagonal. Signed: sun_r26_a1 and sun_r26_a2.

**Milestone 50/100 (+0).** The true-pair asymptotic is a new internal almost-all deduction using preprint inputs. It does not reach the original thin square grid or eliminate any particular exceptional start. No lower bound on the new positive table at the indicated price is established.
