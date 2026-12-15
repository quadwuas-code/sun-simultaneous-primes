# B164: Half-level annuli and locally changing test menus

**R31 Persistent. Team B 45/100 (+0) on the all-start pair target.** With the weaker strip input the annular estimate crosses the half level, without pricing the new centers here. On the short-window side we can select different moduli, residues and intervals in very small cells while keeping actual hit denominators. The all-start target and the unrestricted row-wise maximum are open.

## B1. On the original strip, cross the half level on annuli

Use [B163](pass-163.md)'s external [#003](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not #384 or a local replay. On every sufficiently large start,
$$
 \boxed{\displaystyle\int_{\mathfrak L}F\overline{G^\dagger}\,d\alpha=o(W_A),\quad \mathfrak L:\ n^{.499}<q\le n^{.501},\ (a,q)=1,\quad n^{.002}<|v|\le n^{.0025}.} \tag{31}
$$
These arcs are disjoint by spacing. [B155](pass-155.md) section 3 subtracts continuous-singleton terms **at each row** using the two radii; the main terms cancel before any progression estimate. The coherent offset term is negligible even trivially by arbitrary-power decay in $v$ on this annulus. Thus only [B163 (29)](pass-163.md)'s discrepancy pairing is needed, with $B=n^{.0025}$.

[B161](pass-161.md)'s norm $\|E\|\ll n^{1.925+o(1)}\sqrt B$ still holds: save $\delta-.175\le.326$, so replace $.864$ by $.870$ and keep $x+t\le1.4$. Unmarked use the identical argument with that new threshold. Marks $x\ge.373$ suffice alone. Smaller marks with $x\ge.113$ give at least $.72+4x/3>.870$ in the first grouping condition (or use the tie bound). At $.08\le x<.113$ the longer group when needed costs $x+t\le1.393$, and with a tie include the singleton if present. B161's stratum argument is unchanged. At $f\ge n^{.365}$ the primitive large sieve now costs at most $n^{2.002+o(1)}$ in squares, so the pairing costs exponent $1.925+1.001+(.501-.365)/2+.0025-2=.9965$.

For $.216\le b\le.365$ improve [B162 (28)](pass-162.md)'s squared exponent to $1.75+.5b+.00075$. Retain the same $T=n^{.003}$ and two density estimates; the comparison $11/7+(2b+.0036)10/21\le1.75+.5b+.00075$ still holds. Eliminate the final $.003$ Cauchy cost as follows. Normalize each zero's Mellin factor by removing $n^\rho$. In $u=\log(P/n)$ it is
$$
    K(\beta,\gamma)=\int a_v(u)e^{\beta u+i\gamma u}\,du,
$$
with $a_v$ bounded on a fixed compact interval. The sum over integer $j$ of $\sup_{0\le\beta\le1,\ j\le\gamma\le j+1}|K|^2$ is bounded: apply the unit-interval Sobolev inequality successively in each variable, then Plancherel in $\gamma$. The mixed first derivatives cost only bounded factors $u,u^2$ on the support. Each character has $O(\log n)$ zeros per unit ordinate interval under the cutoff. Hence Cauchy against $K$ costs $n^{o(1)}$ rather than $T$, uniformly in $v$. The resulting pairing exponent is $.8+.501/2-.216/4+.000375+.0025=.999375$.

For $f\le n^{.216}$ retain (28)'s first bound. In B163's last large sieve square the factor multiplying $MN/e$: its square up to subpowers is
$$
 H^{-1}+kH(M^{-1}+N^{-1})+k^2H^3/(MN)\ll n^{.001+o(1)}
$$
since $kH\ll n^{.501}/d$. The separate tied estimate still fits ($1.75-.5625+1.5(.501)<2$). Total cost exponent $.994+.0005+1.5(.0025)=.99825$. This proves (31), not an evaluation of the inner cores there: [B153 (11)](pass-153.md)'s scalar must not be replaced by its mean beyond its established range.

## B2. Price the actual shifted support instead of a periodic prediction

Use [B155](pass-155.md)'s full $.0435<\eta\le.053$, $H=\lfloor X^\eta\rfloor$, $R=\exp(L^{.110})$, $W=\exp(L^{.120})$, $L=\log X$, $U=\lceil HR^4\rceil$, including the same #003 assumptions. Fix $A,K>0$. In each block $\mathcal B$ choose an integer period $q_0\le W^A$ and a partition into intervals of at least $H/W^A$ integers. For every **interval and start residue modulo $q_0$** assign a list $\mathcal L$ of at most $K$ tests
$$
       (I,r,j),\qquad I\subseteq(0,H],\quad |I|\ge H/R,
        \qquad r\le R,\quad j\bmod r .
$$
As before $I$ is an interval. On each row keep only legal entries ($((n+j)(n+j^2),r)=1$). All choices may depend on the observed block. Outside blocks totaling $O_{\eta,A,K}(XW^{-c_\eta})$ starts,
$$
 \boxed{\displaystyle
   \sup_{\text{these choices}}\ \mathbb E_{n\in\mathcal B}
        \max_{(I,r,j)\in\mathcal L(n)\ \text{legal}}E(n;I,r,j)=o(1).}  \tag{B}
$$
The empty maximum is zero. Each $E$ uses the full sign and true hit denominator with cost one if missing. The gain over [B163](pass-163.md) is both the much finer spatial variation and the choice of **all three** parameters, including the shortest windows. There is still only a bounded list per cell, not an unrestricted choice on every row.

### Normalize exactly at the small primes

It suffices to take one entry, with arbitrary cell omissions. Write
$$
 D=\prod_{p\le L^{.01}}p,\quad g_s=\varphi(s)/s,\qquad
 V_r(n)=\prod_{\substack{p\mid D\\p\nmid r}}
            \frac{1-\nu_p(n)/p}{(1-1/p)^2},
$$
where $\nu_p(n)$ is the forbidden-offset count. Thus $D=R^{o(1)}$ and $1/V_r\ll L^{O(1)}$ by positivity of every local factor and Mertens. For a row assigned a legal $(I,r,j)$ put
$$
 Y_r(n,k)=\frac{Hr}{|I|}\frac{(g_r/g_D)^2}{V_r(n)}
       1_{k\in I,\ k\equiv j\ (r),\ (PQ,D)=1},
       \qquad P=n+k,\quad Q=n+k^2,
$$
setting $Y_r=0$ off these rows (also outside the original block) and for other moduli. Then
$$
      0\le Y_r\ll R^2 L^{O(1)},\qquad
      \sum_{r\le R}\mathbb E_{n\in\mathcal B,k\in[H]} Y_r(n,k)
                     \le 1+o(1).                                       \tag{B1}
$$
Indeed the surviving proportion among offsets in the progression is $\prod_{p\mid D,p\nmid r}(1-\nu_p(n)/p)$ up to rounding by complete periods, costing $O(rD/|I|)$ before the local normalization. The normalized main term on that row is precisely $\prod_{p\mid r,p\nmid D}(1-1/p)^2$.

Use $\pi=\lambda Lg_D$ times the prime indicator, $\lambda>0$ fixed and small, and $\nu=\nu_{Z,D}$ of [B154](pass-154.md). On the outputs $\pi\le\nu$. Define
$$
 T_r=\mathbb E_{n\in\mathcal B,k\in[H]}
       Y_r(n,k) A_0(n)\pi(P)\pi(Q)h_r(n-k)
$$
with an arbitrary one-bounded row phase. The reflected sign omits the primes of $2r$, **not** those of $D$.

### Normalize Cauchy by both base coordinates

Put $J=\lfloor R^{7/2}\rfloor$. At fixed $Q$ shift the unrestricted $k$ by $1\le i\le J$; write $n_i=Q-(k+i)^2$, $P_i=n_i+k+i$, $M_i=n_i-k-i$, $y_i=Y_r(n_i,k+i)$. Use the base rectangle in $n=Q-k^2,k$ given by the block enlarged by $4HJ$ and $[H]$ enlarged by $J$ on either side. It contains every preimage of the support and has size $(1+o(1))UH$. On this rectangle let
$$
 z=z(Q,k)=\mathbb E_i y_i,\qquad \alpha_r=\mathbb E_{n,k}z.
$$
Then $\sum_r\alpha_r\le1+o(1)$ by (B1) and translation. Weighted Cauchy, with zero quotients set to zero, gives
$$
 |T_r|^2\ll(\mathbb E\nu(Q)z)
  \cdot \mathbb E\frac{\nu(Q)}{z}
   \left|\mathbb E_i y_i A_0(n_i)\pi(P_i)h_r(M_i)\right|^2.             \tag{B2}
$$
This uses the **actual shifted mass**, unlike B163's complete-period mean. The diagonal and $|i-i'|=1$ cost $O(R^2 L^{O(1)}/J)$ in the second factor, since $y_i y_{i'}\le(\sup Y_r)y_i$. The main advantage is
$$
                     \mathbb E_{i,i'}\frac{y_i y_{i'}}{z}=z.             \tag{B3}
$$

### Freeze the shift weights without freezing the signs

Set $F_0=2A+10$, $\Delta=\lfloor H/W^{F_0}\rfloor$, $\Delta'=\lfloor\Delta/(JW^2)\rfloor$. Tile the rectangle in $n,k$ by intervals of lengths between $\Delta,2\Delta$ and $\Delta',2\Delta'$ respectively. Discard tiles meeting any boundary of the start partition in $n_i$ or any possible interval endpoint in $k+i$, for any $i$. Include the outer endpoints. Their total fraction is $O(W^{-3})$: there are $O(R^4 W^A)$ start intervals, each with at most $2q_0$ offset endpoints, and $n_i=n-2ik-i^2$ varies by $O(\Delta)$ on each tile. A union bound costs
$$
         O\big(J R^4 W^A(\Delta/U+q_0\Delta'/H)\big).
$$
The cost in either factor in (B2) is $O(W^{-2})$ by (B3), $\nu,\pi\ll L$ and (B1).

On every remaining tile, $y_i$ for **all** shifts and hence $z$ are constant on each lift of $n,k$ modulo $q=\operatorname{lcm}(q_0,r,D)$. The outer factor of (B2) is $\ll\alpha_r+W^{-2}$: on each lift $\nu(Q)$ is bounded by a constant times $\nu_{Z,q}(Q)$ as in B163, whose average is bounded by fixing $k$ and using the one-form calculation. All side lengths even on lifted lattices exceed $X^{.04}$.

For each positive difference $h=i'-i\ge2$, lift further to
$$
       q_h=\operatorname{lcm}(q,\operatorname{rad}(2h(h^2-1)(4h^2-1))).
$$
After removing $y_i y_{i'}/z$, the absolute normalized correlation on each tile and lift is
$$
               \ll\epsilon_\lambda
                   :=\exp(-c/\sqrt\lambda)+o_{\lambda,A}(1).
$$
Here are the geometric and uniformity checks needed to apply B163:

* Return to the first row $n_i,k+i$. For the $n_i$ interval replace the shear $-2ik-i^2$ by its value at an integer center of the $k$ interval. Keep the exact row, offset and all functions in the summand. The symmetric difference costs $O((J\Delta'+q_h)L^3/\Delta)=o(1)$ in normalized average on the lift. The new residues are fixed by the old ones. Since the $k$ interval is shorter, passage to $M_i=n_i-(k+i)$ and the usual padding have bounded area cost.
* Use [B155](pass-155.md)'s six directions at $t=h$, with step $q_h$ and length $\lfloor\Delta'/(100q_h D_h)\rfloor$, $D_h=\operatorname{lcm}(2,2h-1,2h-2,2h)$. All lengths are $\ge H/W^{F_0+A+6}$ eventually. The row interval restriction goes into the first row phase and the offset restriction is the sixth factor. For lifts with positive weight the first row is in the original block before the negligible shear adjustment, so all needed anchors stay inside the $5H$ enlargement.
* In [B153 (B)](pass-153.md) use $C=F_0+A+10$ and diagonalize a threshold tending to zero with at most $XW^{-2C-6}$ bad anchors. Delete blocks with more than $UW^{-C-2}$ of them in the enlargement. This fits the allowed deletion and leaves a negligible bad fraction on every lifted anchor interval. All primes through $L^{.01}$ and all bad shift primes are omitted by $q_h\le W^{A+1}$ eventually. Their extra factors cost only bounded constants as in B163. The B154 comparison to cutoff two is therefore uniform at each $h$ and lift; the remaining local factors differ from one by a summable $O(p^{-2})$ tail beyond $L^{.01}$.

Reinsert the nonnegative constants, weighting each lift by its share of the original tile. Equation (B3) gives the second factor of (B2) at most
$$
         O\big(\epsilon_\lambda\alpha_r+R^2L^{O(1)}/J+W^{-2}\big).
$$
Summing by Cauchy over $r\le R$ costs $O(\sqrt{\epsilon_\lambda})+o(1)$ for $\sum_r|T_r|$, since $R^3 L^{O(1)}/J=o(1)$.

### Return to individual true-hit ratios

Align the row phases. The signed absolute count on an assigned row enters $\sum_r T_r$ with multiplier $\lambda^2 r(Lg_r)^2/(|I|V_r(n))$ before averaging over starts. On [B125](pass-125.md)-good rows the true denominator is at least a constant times
$$
       \frac{|I|V_r(n)}{r(Lg_r)^2}
       \prod_{L^{.01}<p\le X^{.49}}
           \frac{1-\nu_p(n)/p}{(1-1/p)^2}.
$$
Indeed extra divisors $p\mid r$ above $L^{.01}$ cost a bounded factor as in B163. The last product is independent of the assignment and its logarithm has bounded first absolute moment on the block by B155's proof. Restrict first to products above a fixed positive threshold. Divide by $\lambda^2$ and send $\lambda$ down, then send the threshold down. The B125 exceptional fraction, including any missing counts, is negligible. Summing the bounded list of entries proves (B). The proof does not allow the period to change from one small interval to another without control of their common multiple.

**Mutual checks.** B2 checked B1's rowwise annular subtraction, grouping bounds, zero sampling and all three exponent budgets. B1 checked B2's local normalization, actual shift weight, tile and shear costs, lifted correlation, anchor quantifiers and return to the true denominator. Internal checks only. Signed: sun_r31_b1 and sun_r31_b2.
