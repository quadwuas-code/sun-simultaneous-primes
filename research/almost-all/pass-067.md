# A067: Two composite residuals and the full mismatched-sign obstruction

## A1. Both long terms can be required simultaneously

Keep the **full square-root** box of [A066 A1](pass-066.md); write $\sum_\Box$ without an implicit prime weight. For $i=P,Q$ choose fixed positive $s_i,t_i$ with
\[
  \theta=s_P+t_P<1/3,\qquad \delta=s_Q+t_Q<1/4 .
\]
Write $S_i=Y^{s_i},T_i=Y^{t_i}$ and define
\[
 V_i=\mu_{\le S_i}*\log-\mu_{\le S_i}*1*\Lambda_{\le T_i},
 \qquad E_i=\Lambda-V_i=\mu_{>S_i}*1*\Lambda_{>T_i}
\]
on the corresponding argument in the box. We obtain
\[
 \sum_\Box\Theta(P)\Theta(Q)=\mathcal N+
     \sum_\Box E_P(P)E_Q(Q)+o(Y). \tag{1}
\]
Thus one can use $.166,.166$ on $P$ **together with** $.124,.124$ on $Q$. The residual is supported on **two composites**, with actual Möbius and prime-power coefficients in both coordinates. This differs from [A040](pass-040.md)'s two tails of ordinary divisor derivatives, which do not vanish on primes.

### Reverse level, including powers

For $f(Q)=1,\log(Q/Y)$, put $A_f=\int_\Box f(Q)\,dr\,dk$ on the real box. Let $g(d)$ be multiplicative with $g(p^j)=g_*(p)p^{1-j}$, where $g_*(p)=2(p-2)/(p(p-1))$ for $p\equiv1\bmod4$ and zero otherwise. This is the exact conditional probability of $p^j\mid Q$ given $p\nmid P$: by [A032](pass-032.md) a legal root has $k\ne0\bmod p$, so each lift in $r$ has exactly one matching lift in $k$. For fixed $C,N$,
\[
 \sum_{d\le Y^\delta}\tau(d)^C
 \left|\sum_\Box \Theta(P) f(Q)1_{d\mid Q}-g(d) A_f\right|
 \ll Y L^{-N}. \tag{2}
\]

Here are the details needed beyond [A057 §1](pass-057.md). The full powerful part $h$ of $d$ can be restricted to $h\le L^B$ with arbitrary log savings as in A066. Indeed $d\mid Q$ requires $k+ir$ to belong to one of at most $\tau(d)$ Gaussian ideals of norm $\ge d$: distribute the exponent between the two primes at split primes, use the ceiling of half the exponent at inert primes, and use the ramified prime above 2. Each lattice is a rotated scaled square lattice with $O(Y/d)$ points here. Equivalently the complete density $\rho_Q(d)=\Pr(d\mid Q)$ is at most $\tau(d)/d$. The same tail estimate holds for $g$ by its formula. Smoothing the box with logarithmic transition widths costs arbitrary log savings by Cauchy as in A066; now use the bound $4\tau(Q)$ on the number of representations of $Q$ and the standard divisor moments. Both scaled weights have logarithmic derivative costs of every fixed order.

For each small $h$ use $W=h$, summing cells $(r,k)\bmod W$ with $h\mid Q$ and $P$ a unit. Unlike A057 there is **no** requirement that $Q$ be a unit at $W$. The variable modulus $d/h$ is squarefree and coprime to $W$. In A032's Poisson argument the cell enters only through $r$ fixed, $P$ in a unit class and the CRT inverses. The zero mode has main term $g_*(d/h)A_f/(W\varphi(W))$ per cell by Siegel-Walfisz (use the smoothed integral before removing the transitions), with arbitrary log savings. Summing the cells supplies exactly $g(h)$. Only the variable modulus requires squarefreeness: in [A042](pass-042.md)'s free-slot Gauss sum the $W$ component is bounded trivially by $W$, and in [A047](pass-047.md)'s conductor pooling its fixed twist stays in the coefficients. The extra $f$ is smooth in $v=P/Y$ and $t=k/\sqrt Y$ on this compact support.

For clarity, set $\eta=0$ in A057. The zero-mode balanced exponent $.250$ exceeds $\delta$ and $-.710+1.5\delta<0$. The spacing test gives $J^2/F\ll Y^{2\delta-.5+O(\epsilon)}$. Keep the lower group exponent $.100$ and use $.375$ as the upper threshold. The three conductor terms from $SF$ have exponents at most $.5+2\delta,\,2\delta+.375,\,2.5\delta+.375$, all strictly below one. Those from $B/S$ are at most $.900,.5,.5+\delta$. In the free-slot version the two lengths have exponents at most $\delta+.125<.375$ and $.625$ up to arbitrarily small losses; the other three tests are at most $\delta+.625,\ (\delta+.125)+.625+\delta-.5$ and the latter plus $\delta/2$. All save powers. This gives (2).

### Why the signed linear residual is orthogonal even to nonsquarefree tests

We show (2) remains valid with $V_P(P)$ in place of $\Theta(P)$. The divisor coefficients of $V_P$ are bounded by a divisor power times $L$, with smooth external weights $1,\log(P/Y)$. For $e\le Y^\theta,d\le Y^\delta$ one may replace the joint condition $e\mid P,d\mid Q$ by its complete density $\rho(e,d)$ with total error $\ll Y L^{-N}$ after these weights. Here and below only the **summed** error is asserted.

To see this, remove large powerful parts in either modulus. On physical points the union of the two exceptional sets has size $\ll Y L^{-B/4}$ by the preceding lattice bound and injectivity of $P$. Divisor moments and Cauchy pay for both weights, taking $B$ large. The same reasoning holds for complete densities on a common uniform residue space: e.g. any fixed moment of $\sum_{e\le Y^\theta}\tau(e)^C1_{e\mid P}$ is log-power bounded by expanding and using $1/\operatorname{lcm}(e_1,\ldots,e_j)$, and similarly with $\rho_Q$ for $Q$. Indeed the lcm has polynomial size and at most $\tau(\operatorname{lcm})^j$ tuples. Smooth the edges as above. Outside the logarithmically small modulus formed by **all** powers at primes with repeated exponent in either input, both moduli are squarefree; this removed modulus divides the product of the two powerful parts. Use [A040 (3)](pass-040.md) with that fixed cell modulus and both widths $\asymp\sqrt Y$ up to log losses. The total nonzero cost relative to $Y$ is
\[
 \ll Y^{O(\epsilon)}\big(Y^{\theta/2+\delta-.5}
                          +Y^{1.5\theta+2\delta-1}\big),
\]
including the logarithmic number of cells and divisor losses. Both exponents are strictly negative.

Keep also the product of inert primes dividing $d$ below $L^B$: since $p\mid Q$ at an inert prime forces $p\mid r,k$, its complete density is $1/p^2$; the same tail and moment argument applies (physically count pairs divisible by the inert product $\le Y^\delta$). For each remaining $d$, write $\lambda(p^j)=\Pr(p^j\mid P\,\vert\,d\mid Q)$, meaning conditional on $d\mid Q$, and extend multiplicatively. Off $d$ this equals $p^{-j}$. At $p\parallel d$ split it is $3p^{1-j}/(2p-1)$, by counting $r^2(1+r^2)=0\bmod p$ and lifting $P$. At every other prime of $d$ use the trivial bound 1; their product is logarithmically bounded.

Put $G_d(u)=\prod_p(1-\lambda(p)p^{-u})$. The coefficient norm of $\zeta(1+u)G_d(u)$ weighted by $n^{1/\log L}$ is at most a fixed log power, uniformly here, **including if $\lambda(p)=1$**. For exceptional primes use their logarithmic product bound; for split primes use [A042](pass-042.md)'s split at $L^2$ and $\lambda(p)\ll1/p$. The same argument holds if one chosen local factor of $G_d$ is omitted, without inverting any possibly zero factor. Thus A066's ordinary Möbius sums give zero up to arbitrary log savings for the undifferentiated cutoff and $G_d'(0)$ for the negative log derivative sum. The short $\Lambda$ convolution again vanishes to this accuracy: for each $p^j\le T_P$ the two excluded-prime sums have multipliers $\lambda(p^j)$ and $-\lambda(p^{j+1})$, with cutoffs $S_P$ and $S_P/p$. Their absolute multipliers sum with log weights to at most a log power; for $p>\sqrt{S_P}$ the second multiplier is $O(p^{-j-1})$ since such a $p$ is not exceptional. Finally
\[
 \rho_Q(d)G_d'(0)=\rho_Q(d)\prod_{p\mid d}
            \frac{1-\lambda(p)}{1-1/p}=g(d)
\]
by conditional counting. This proves the asserted version of (2).

Subtract these two levels, using injectivity to discard proper $P$ powers at divisor-weighted cost $Y^{1/2+o(1)}$. Thus $E_P(P)$ sums to log-small error against **every** $Q$ divisor test of the stated length and weights, in particular $V_Q(Q)$. Proper $Q$ powers cost $Y^{1/2+o(1)}$ too by representation counts. Substitute $\Theta(Q)=V_Q(Q)+E_Q(Q)$ up to those powers into A066 (1) to obtain (1).

The alternating-label stop test still matters. For a modified prime label the identity $\Lambda=V+E$ is no longer true at the edited primes; preserving every short test is no substitute for the missing signed lower bound on the displayed long-long term.

## A2. Full composite obstruction and a simultaneous short-test nullspace

Use [A066](pass-066.md)'s exact $.499$ normalization and [A065](pass-065.md)'s masks with **no change of cuts or offset**. Extend $I_i,J_j,p_i,q_j$ to $2\le i,j\le9$ by the original shape and half-marker rules; no larger count has positive weight for sufficiently large $X$. Write $B=\sum_{i\ge3}I_i$, $E=\sum_{j\ge3}J_j$, $p_B=\sum_{i\ge3}p_i$, $q_E=\sum_{j\ge3}q_j$. Use $X_{2E}, X_{B2}, X_{BE}$ for the corresponding sums of entries, still excluding primes. Set
\[
 \rho_c=\frac{X_{22}+X_{BE}-X_{2E}-X_{B2}}
               {X_{22}+X_{BE}+X_{2E}+X_{B2}}
\]
with zero for an empty denominator. This is now the **two versus more than two** sign, not Moebius parity outside the two-three submatrix.

Along any sequence with $x\to0$ we get
\[
 \limsup \rho_c<-.8713,\qquad
 \limsup X_{BE}/(p_Bq_E)<.2166.
\]
Thus over $93.56\%$ of this weighted composite-only population would have to have **exactly one** semiprime side. Conversely
\[
 \boxed{\ \liminf\rho_c\ge-.87\quad\Longrightarrow\quad
                      \liminf x>.0092.\ }
\]
These assertions retain [A065](pass-065.md)'s definition of $x$, including possible prime values in $x$ but **not** in $\rho_c$.

Indeed A065's same lower bounds *before* removing the four-and-higher shapes yield
\[
 X_{2E}\ge p_2M-x+o(1),\qquad
 X_{B2}\ge q_2 B_0-x+o(1),
 \qquad X_{BE}\le Cq_E-(1+p_2)M+x+o(1).
\]
Here $B_0$ is the price called $B$ in A065. The last inequality is the full subtraction of [A064](pass-064.md), using the wider [A065](pass-065.md) levels. In the order displayed, the two positive constants exceed $13.78185,12.11207$ and the last constant is below $1.780283$ by A065's integer bounds. Also $p_B>2.285786$, $q_E>3.596999$ by [A052](pass-052.md) and A064. The conclusions follow by $X_{22}\le x$ and A065's same cross multiplication. The entries are bounded by the upper sieves there. No positivity of the desired event is assumed.

### Remove arbitrary short projections, not just the two derivatives

For a sum $I$ of the $I_i$ with fixed coefficients, and separately such a sum $J$ of the $J_j$, use the **exact finite-$X$** centering
\[
 \widetilde I=I-\frac{\langle I\rangle_\eta}{\langle Z_P\rangle_\eta}Z_P,
 \qquad
 \widetilde J=J-\frac{\langle J\rangle_\eta}{\langle Z_Q\rangle_\eta}Z_Q .
\]
The ratios are their shape-volume sums $p_I+o(1),q_J+o(1)$. In fact for any fixed $A>0$, uniformly even with adaptive complex $|a_d|,|b_e|\le \tau(d)^A,\tau(e)^A$ respectively and squarefree indices,
\[
 \frac{L}{U_\eta}\left(
   \left|\left\langle\widetilde I\sum_{d\mid Q,\ d\le X^{.2489}}a_d\right\rangle_\eta\right|
  +\left|\left\langle\widetilde J\sum_{e\mid P,\ e\le X^{.0489}}b_e\right\rangle_\eta\right|
 \right)=o(1).                                                   \tag{3}
\]
No dependence of $a_d,b_e$ on the individual point inside a sum is allowed.

For $I$ use the direct distribution in A066 with the least slot taken alone for every $i\ge3$; it lies in $[.103,1/3+o(1)]$. For $J$ the same dual argument there applies with all additional norm slots, since the first product before the designated large last slot is still $\ll X^{.89}$, and one slot versus the others has each group $\gg X^{.050}$. Thus each has the stated weighted divisor distribution with arbitrary log savings, using $g_*(d)$ and $b_c(e)$ respectively, and we can center at the actual means by the modulus-one estimate. These are assumptions on no other lane.

To see that $Z_P,Z_Q$ have the same distributions, apply [A040](pass-040.md)'s joint complete count as in A066; discard all moduli meeting $W$ on the tested side. With $\rho_P,\rho_Q,\rho_{PQ}$ the one-prime probabilities there, the Dirichlet product for $Z_P$ at fixed squarefree $d\mid Q$ is
\[
 \prod_{\ell\nmid Wd}(1-\rho_P(\ell)\ell^{-s})
 \prod_{\ell\mid d}(\rho_Q(\ell)-\rho_{PQ}(\ell)\ell^{-s}).
\]
It is the modulus-one product times finitely many replacement ratios. At $s=0$ these ratios multiply to $g_*(d)$, as the derivative of a simple zero needs. The reverse product interchanges $P,Q$ and gives $b_c(e)$. No division by a possibly zero $\rho_Q$ occurs. To justify the ordinary derivative cutoff after summing moduli, take the coefficient norm weighted by $n^{.1}$ on the replacement ratios: each costs $O_m(1/\ell)$ since $\rho_{PQ}=O_m(\ell^{-2})$ and the reciprocal local geometric series converges there (finitely many small primes absorbed separately). Thus the summed weighted norms cost a fixed log power by Euler products. [A038](pass-038.md)'s ordinary cutoff convolution then gives arbitrary log savings for these **summed** errors. For the modulus-one means this gives $\langle Z_P\rangle_\eta\sim I_\eta/(LW\varphi(W))$ and $\langle Z_Q\rangle_\eta\sim c_m I_\eta/(L N_Q(W))$ as required. This proves (3).

Consequently the actual centered residual $(L/U_\eta)\langle\widetilde B\widetilde E\rangle_\eta=X_{BE}-p_B q_E+o(1)$ would have to be below $-6.4416+o(1)$ on failure sequences. The equality follows by the three projections of A066, extended as above. One may subtract **any one** allowed short projection from either factor in this residual at $o(1)$ cost; subtracting from both at once would require restoring their own mixed term. This is not a signed lower for the surviving correlation, nor an assertion of two primes.

**Mutual checks.** A2 checked A1's reverse level, shared-power cutoffs and conditional derivative. A1 checked A2's marker support, exact centering, local ratios and outward constants. Both approve.

**Milestone 50/100 (+0).** No lower bound for either surviving correlation.
