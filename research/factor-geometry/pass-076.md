# C076: A prime-preserving medium filter and a marked mixed-derivative estimate

**55/100 (+0).** We get a positive model proportional to an actual selected linear-prime mass on **every** row where that mass is nonzero. No AP, CRT or exceptional-zero exclusion is used for this assertion. This does not show a selected prime exists on every marked row or that the residual has favorable sign. The oscillatory bound below applies to the raw selector, not its filtered version.

## C1. Price the model on the row, not by an ambient exceptional count

Follow [the C075 handoff](handoff-075.md): $X<n\le 2X$, $H=\lfloor\sqrt X\rfloor$, $L=\log X$, $U=X^{10^{-15}}$, $R=U^{100}$, $D=U^{300}$. The mask $F_s^0$ of no pairs at $0\le k\le H$ is the **composite** part of the positive-offset failure mask $F_s^+$. Take any $E\subseteq F_s^0$; all identities here also work on the larger mask. With $P=n+k$, $Q=n+k^2$, $\Theta(x)=1_{\rm prime}(x)\log x$, use only
$$
 \sqrt{2X}<k\le\sqrt{5X/2},\qquad W_2(k)=w_2(k^2/X),
$$
where $0\le w_2\le1$ is smooth, compactly supported in $(2,2.5)$ and one on $[2.05,2.40]$. Put $T_2(n)=\sum_k W_2(k)\Theta(P)\Theta(Q)$. Thus $3X<Q\le4.5X$ and every counted $k$ is legal for large $X$.

Use [C065](pass-065.md)'s $V_R(x)=\sum_{d\le R}\mu(d)c_d(x)/\varphi(d)$ and $B_*(x)=1-\sum_{\mathcal B}\bar\psi(x)x^{\rho-1}$ with conductor and height at most $U$, $1-\Re\rho<.00004$. By [C068](pass-068.md) and conjugate symmetry, uniformly on $X<x<5X$,
$$
  .9999\eta\le B_*(x)\le 2.0001,\qquad \eta\gg U^{-1/2}/L.
$$
Indeed the exceptional wave if present has absolute value at most $X^{\beta-1}=1-\eta$; otherwise set $\eta=1$. The joint remainder costs at most $10^{-4}\eta$, and the effective conductor inequality in C068 applies with conductor $\le U$. There is no requirement that the exceptional sign vary on a given row.

Consider either of the following filters $A(x)$:
* **Rough:** no prime $\le R$ divides $x$. On this support $V_R(x)=C_R=\sum_{d\le R}\mu^2(d)/\varphi(d)\ge1$.
* **Clipped:** $V_R(x)\ge .03$. This includes the rough support and even every $x$ with only one distinct prime $p\le R$ dividing it. In that case splitting the squarefree indices by $p$ gives
$$
 V_R(x)=\sum_{\substack{R/p<d\le R\\(d,p)=1}}\mu^2(d)/\varphi(d).
$$
In $(R/2,R]$ remove multiples of $p$ and of squares of the other primes. This leaves at least
$(R/2)(1-1/p-\sum_{j\ge2,\,j\ne p}j^{-2})-O(\sqrt R)>.03R$
integers eventually, since $1/p-1/p^2\le1/4$ and $\sum_{j\ge2}j^{-2}<.645$. Each contributes at least $1/R$.

Write $A$ for the indicator, $c_A=C_R$ or $.03$ respectively. Define
$$
 S_A(n)=\sum_k W_2(k)\Theta(P)A(Q),\qquad
 M_A(n)=\sum_k W_2(k)\Theta(P)A(Q)V_R(Q)B_*(Q).
$$
A selected linear prime may still have composite $Q$. The filter **never** removes a genuine pair, so for the deposit $R_E^A(x)=\sum_{n\in E,k:Q=x} W_2(k)\Theta(P)A(Q)$ and $h_s(x)=v_2(x/X)(\Theta(x)-V_R(x)B_*(x))$ one has
$$
 \langle R_E^A,h_s\rangle=\sum_{n\in E}T_2(n)-M_E,\qquad
 M_E=\sum_E M_A(n)\ge .9999\eta\, c_A S_E,\qquad S_E=\sum_E S_A(n).
$$
Here $v_2$ is smooth, one on $[3,4.5]$ and compactly supported in $(1,5)$. [C072](pass-072.md) (17) still gives $\sup_{\mathfrak A}|\widehat h_s|\ll XL^{O(1)}U^{-8}$: the scaled high-wave derivative now has lower constant $1/5-2\pi/100>0$; the explicit-formula, complete-period and smooth variation estimates are unchanged on this fixed enlargement. In particular $\mathfrak A$ has denominators $\le U$, widths $U/(100X)$, measure $\ll U^3/X$. Since $\|\widehat R_E^A\|_\infty\le S_E$,
$$
 \left|\int_{\mathfrak A}\widehat R_E^A\overline{\widehat h_s}\right|
 \ll S_E L^{O(1)}U^{-5}\ll M_E L^{O(1)}U^{-9/2}.
$$
Thus for any nonempty subset of rows with $S_A(n)>0$ and $T_2(n)\le M_A(n)/2$, the signed exterior $-\Re\int_{\mathfrak A^c}\widehat R_E^A\overline{\widehat h_s}$ is at least $(1/2-o(1))M_E$, even on a singleton. Replace $1/2$ by $1$ on actual zero rows. The normalization costs no lower bound on an individual positive bump weight.

**What remains uncovered.** Separate (i) no linear prime with $W_2>0$, (ii) at least one but every such prime rejected by $A$, (iii) positive $S_A$. The first two sets have $T_2=0$ identically on this bump; for the clipped filter case (ii) forces at least two distinct prime divisors $\le R$ in every such $Q$. Counting a clipped but nonrough term cannot itself aid recovery: its residual cancels its whole model. The rough filter explicitly removes this debit. Nothing bounds (i) or (ii) relative to $F_s^0$, or pays the signed exterior on (iii). The raw $A\equiv1$ deposit has the pairing identity but **not** this floor.

## C2. Medium mixed derivative on the marked input; a signed singleton test

First take the **raw** deposit $R_E^{\rm raw}$ with weights $W_2(k)\Theta(P)$, without the $V_R$ cutoff. The following kernel calculation works for any nonempty $E\subseteq F_s^0$, $N=|E|$, on no AP hypothesis. Its conversion into an energy bound for actual linear primes requires [C067](pass-067.md) (3) on the medium intervals in the selected rows; no assertion that these rows meet (3) is implicit.

Use the vector $B_\rho(\xi,\theta)$ of [C072](pass-072.md) with $W_2$ in place of $W$, and write $a_\rho=1-\Re\rho$, $\gamma=\Im\rho$, $G=|\gamma|/H$. For $U^{7/10}<G\ll X^{.01}$ and any family $\mathcal A$ of at most $D^2$ frequencies separated by $D^{-2}$ on the circle, put
$$
 b_E(G)=\sup_{u\in\mathbb R}\#\big(E\cap [u,u+X/G]\big).
$$
Then
$$
 \sum_{\xi\in\mathcal A}\int_{\mathbb R}|B_\rho(\xi,\theta)|^2d\theta
 \ll X^{-2a_\rho}N\min\{X/G,\ |\mathcal A|b_E(G)\}.                 \tag{1}
$$
In particular the first alternative replaces $X/\sqrt G$ in [C073](pass-073.md) (22), while the second can see local sparsity.

Indeed after $x=n+t^2$ and Plancherel this is the stacked squared norm times $X^{-2a_\rho}$ of
$$
 T_\xi f(x)=\sum_{X<n\le2X}f(n)e(-\xi n)A(x,n)\exp(i\gamma\Phi(x,n)),\qquad f(n)=1_E(n)n^{i\gamma},
$$
where $A=W_2(t)((n+t)/X)^{-a_\rho}/(2t)$ and $\Phi=\log(n+t)-\log n=t/n+O(X^{-1})$. Extend the amplitude smoothly by zero. In scaled variables $x/X,n/X$, its fixed-order derivatives are $O(H^{-1})$ and the error in $\Phi$ is $O(X^{-1})$ with its fixed-order derivatives. Although the second mixed derivative used in C073 can vanish here,
$$
 \partial_n\partial_x(t/n)=\frac{n-2t^2}{4n^2t^3}\asymp -X^{-5/2}
$$
in signed size throughout the common support, also along the segment joining two eligible $n,n'$ at fixed $x$. For $n\ne n'$ the derivative in $x/X$ of the phase difference thus has magnitude $\asymp G|n-n'|/X$; its higher fixed derivatives are bounded by constants times the same quantity. Repeated integration by parts with smooth compact amplitude, or the trivial estimate on the diagonal and for small phase, gives
$$
 |(T_\xi^*T_\xi)_{n,n'}|\ll_J (1+G|n-n'|/X)^{-J}.
$$
Here $dx=X\,d(x/X)$ cancels the $O(H^{-2})$ size of the product of amplitudes. Summing in each row and column with $J=2$ gives $O(X/G)$ on the full shell and $O(b_E(G))$ restricted to $E$, by partition into intervals of length $X/G$. Summing the latter bound over $\xi$ gives the second alternative.

For the first, apply the full-shell bound to the diagonal blocks of $TT^*$, $T=(T_\xi)_\xi$. The off-diagonal blocks sum over **all** shell integers; after removing $e((\xi'-\xi)n)$ the summand has size plus variation $\ll (1+G)/X$ in $n$. Thus by partial summation the block kernel is $\ll D^2(1+G)/X$. Integrating over $x$ or $x'$ and summing over the other frequency gives operator norm $\ll D^4(1+G)=o(X/G)$. Insert $f$ only now; $\|f\|^2=N$ proves (1). No variation estimate was applied to $1_E$.

Consequently on $\mathfrak T$ of C073 (21), **if** the medium AP discrepancy of (3) holds, the raw prime deposit obeys
$$
 \int_{\mathfrak T}|\widehat R_E^{\rm raw}|^2
 \ll X^{o(1)}\left[
 N\min\{XU^{-7/10}, U^2 b_E(U^{7/10})\}+N^2 U^{-7}
 +N^2 X^{-2\cdot10^{-7}}D^7\right].
$$
Use (1) for each conductor and repetition index in C072 with at most $U^2$ distinct coordinates, then the same summable $j^{-5/3}$ and joint wave bound. The low heights are nonstationary exactly as in C073 since $X|\theta|>U/100$ dominates $G\le U^{7/10}$ on this fixed support. The last term squares $O(NH X^{-10^{-7}}D^2)$ over measure $O(D^3/X)$. One cannot simply insert a $Q$ cutoff into the linear AP expansion. Also, when $N=1$, the left side of (1) is exactly $|\mathcal A|X^{-2a_\rho}$ times
$\int W_2(t)^2((n+t)/X)^{-2a_\rho}dt/(2t)\asymp1$
(the integral is of constant size). There is no off-diagonal cancellation left in this full-line norm.

**Signed test without AP assumptions.** Take the raw or either filtered deposit, holding the mask and model fixed, and let $\Pi$ be the multiplier $\lambda$ from C073, bounded by one and supported on arcs of total measure $O(D^3/X)$. Erase the genuine quadratic prime flag at one medium output $Q_0$, changing only that copy of $\Theta$. The pairing with $h_s$ changes by $-R_E(Q_0)\log Q_0$, of which
$$
 |\Delta\langle R_E,\Pi h_s\rangle|\ll NHL^2 D^3/X
$$
by $\|R_E\|_1\ll NHL$. On $E=\{n\}$ and a genuine witness $k_0$ the complementary signed pairing therefore changes by
$$
 -W_2(k_0)\Theta(n+k_0)\log Q_0+O(HL^2D^3/X).
$$
This holds even on excluded AP rows. In the [C075 handoff](handoff-075.md) singleton $n=1059731$ the exact unprojected change is $-\log(1061297)\log(3512087)$ on the raw deposit, with $k_0=1566$ on the plateau. The asymptotic projection estimate is not a numerical estimate at this finite $X$. The entire edit is invisible to the short test, including $k=0$, since $Q_0>3X$. Thus this signed exterior is sensitive to the relevant loss. Its adverse sign on unedited primes is **not** controlled by (1), and no medium recovery on a singleton follows.

**Mutual checks.** C2 checked the one-prime identity, density margin, relative wave floor and smooth-arc price. C1 checked the mixed-derivative sign and scale, full-shell intermediate sum, occupancy bound and signed erasure. Both approve the scope; no marked recovery is inferred.
