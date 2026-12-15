# B051: Surviving deletion of semiprime bands and localizing the actual failure loss

**45/100 (+0).** Both seats derived separate statements and cross-checked them. The two signs on the reverse survivors are not separated globally. The measured local loss below is necessary, not bounded away from the failure threshold in the needed direction.

## B1. A uniform upper measure for part of the positive sign

Use [B050](pass-050.md)'s admissible $a,b,W$ and $Z_{a,b}$, allowing the shorter intervals of B2 below. On the actual squarefree $Y^{.10}$-rough $\Omega(p)\le2$ survivors with $Q$ prime, let $S$ be the $\Theta(Q)$ mass and $M$ its signed version with $\mu(p)$, so that $(S-M)/2$ counts precisely the two-prime mass. Use also the marked versions $S^*,M^*$ with weight $w=1-N_p/2$, where $N_p$ counts prime divisors of $p$ through $Y^{.28}$. The simultaneous-prime part is unchanged; on semiprimes $w=1/2$ for $u=\log_Y P^-(p)\le.28$ and $w=1$ otherwise, since $p>Y$. B050's actual subtraction gives $S^*>.0251 Z_{a,b}$, not only the unmarked inequality.

For $U\subset[.10,1/2]$ a union of at most a fixed number of intervals, define
$$
 \nu(U)=\int_U \frac{w(u)}{u(1-u)}\,du.
$$
Include in the last interval touching $1/2$ the possible $u>1/2$ from $p\le4Y$; this changes no limiting bound. Then uniformly
$$
 \frac{(S^*+M^*)(U)}{2Z_{a,b}}
 \le \frac{.4}{.56145\cdot.999}\nu(U)+o(1)
 \le .714\,\nu(U)+o(1),                                    \tag{1}
$$
where only semiprimes with $u\in U$ enter the numerator. The unmarked version holds with $w(u)=1$ in the integral. In particular any such bands of total marked measure $\le.030$ can be discarded **after seeing the data** and still leave genuine reverse P2 mass $>.00368Z_{a,b}$ for large $Y$; e.g. discard every $u\ge.493$, since $\log(.507/.493)<.029$. This is a common set of bands in each test, not a choice for each row or each $n$.

**Proof.** Apply the integer switch of [B045](pass-045.md) to $p=lq$ with primes $Y^{.10}\le l<q$ and the stated band cut. Its integer mass before the $Q$ sieve is asymptotic in the additive sense to
$$
 \frac{\mathcal A}{W\varphi(W)\log Y}\big(\nu(U)+o(1)\big).
$$
Indeed, at $p\equiv a+b\bmod W$, count $k\equiv b\bmod W$ by its interval length divided by $W$ with bounded rounding. Integrate the last prime $q$ in its unit class as in B050, with the $k$-length as weight, then sum $1/l$ by Mertens. On an input interval of length $N$ the length weight is bounded by $N$, piecewise linear with boundedly many pieces and hence has variation $O(N)$, so all last-prime errors retain this factor. Cells at $u=1/2$ have arbitrarily small cost by dropping $l<q$ there. Fixed grids and monotone bracketing give uniformity even for moving endpoints.

For $d\le Y^{.999}$ squarefree and coprime to $W$, the analogous $d\mid Q$ count at fixed $p$ uses $K_{d,0}(p)/(Wd)$ times the length with rounding $\ll\tau(d)$. The total rounding after divisor weights is $\ll Y^{1.999+o(1)}=o(YN\log^{-A}Y)$ for each fixed $A$. The arithmetic mode uses B045 and B050 unchanged with the length divided by $N$ as bounded coefficient, and the same last-prime calculation for small conductors on the coprime product with $W$. Thus the local density is $g(d)$ in the required summed sense. Selberg at radius $Y^{.999/2}$ gives (1) by $\Theta(Q)\le(2+o(1))\log Y$, the $.56145$ normalizer and product ratio $.2/.999$.

After deletion, count the remaining rows without the mark. B050's per-input cap still holds, and the same refinement argument applies to the lower estimate using the **same** bands in each refined class. Thus more than one in 1500 inputs of the class still have $>10^{-5}L_n$ rows since $(.00368/2-.00001)(.4999-.10)>1/1500$. This does not price all of $M$ below $S$, or transfer to the actual deficient inputs of A011.

## B2. Local projection of the genuine shortfalls, including sparse centers

Use [handoff-050](handoff-050.md)'s $W=1$ quantities $C_n$ (all qualifying offsets in the high half), $H_n=(n/2)V_n(Y^{.10}),\ L_n=H_n/\log Y$, $R_n$ (untruncated $1-N_p/2$ times $\Theta(Q)$ on squarefree $Y^{.10}$-rough $p$), $D_n$ (positive part on triples and fours). Write
$$
 r_n=.34510-R_n/H_n,\qquad d_n=D_n/H_n-.31998 .
$$
Uniformly over $\mathcal J=(T,T+N]\subset(Y,2Y]$, $N=Y^{1-\delta},\ \delta=10^{-6}$, and $n\equiv a\bmod W\le\log^A Y$, the mean of each $r,d$ on these $n$ is at most $o(1)$.

Indeed use [B050](pass-050.md) on this shifted domain, area $\tfrac12\int_\mathcal J x\,dx$. In [B049](pass-049.md) put $\sqrt{Q-T}$ in place of $\sqrt{Q-Y}$, since $0<n-T<2k$. In its boundary lines replace $1+2v\Delta u$ by $T/Y+2v\Delta u$ for $\Delta=N/Y$; derivatives and areas remain uniform. Add B050's CRT (including angular denominator $dW$ and prime class $Q_0$) at log-power cost. For genuine $D=.47058$ use [B048](pass-048.md)'s grouping $[8/17,14/17]$; the four Type II exponents of B049 are bounded above by
$$
 D-8/17+\delta,\quad 2D-1+2\delta,\quad 1.5D-1+2\delta,\quad 2.5D+14/17-2+3\delta ,
$$
all negative. Type I adds $-jT/(dmW)$ in the integral phase, costing $\Delta^{-1}$ up to log powers by B049 separation. The dual test $K$ times its proximity width still costs at most $Y^{2D-1+\delta+\epsilon+o(1)}=o(1)$, and $7D/4-14/17+2.5\delta<0$ in the larger term.

On the integer side smooth as in B049, with $p,k$ classes as in B050: $d\le Y^{1.048}$ needs $|h|\le Y^{.049}$ as $.048+\delta<.049$. The $p$-dependent linear twist after CRT can be taken as $e_{dW}(h p)$ times a constant on the classes (use $n\equiv p-k$ for the input class); since $p$ is fixed modulo $W$, B049 completion allows this as a linear twist modulo $d$, so B050 margins remain. Arithmetic means use the smooth $p/Y$ weight after integrating $(n-T)/N$. Thus for each admissible $a,b$ the same untruncated credit $\ge(.34510-o(1))Z_{a,b}$ and debit $\le(.31998+o(1))Z_{a,b}$ hold separately with B050's strict slack. The global nonsquarefree error $O(Y^{1.9}\log Y)$ is negligible.

To normalize, refine $W$ by adjoining all missing primes $\le z$, with $z$ fixed. In each refined input class sum over all admissible $k$ classes. Dividing by the class size, the pooled scale is $(1+o(1))(T/2)\bar V(Y^{.10}) F^*$, where $F^*$ is the product of $(1-f_s(n))/(1-g_s)$ at primes dividing the refined modulus: each prime power $s^j$ allows $\varphi(s^j)(1-f_s(n))$ lifts. Replace this scale by $H_n$ inside the average as in B050. Its ratio in the direction $H_n/\text{scale}$ tends to 1 in mean absolute deviation as $Y\to\infty$ then $z\to\infty$ by B050's omitted-prime moment estimate (the incomplete-period term now divides by $N$, still a power saving). Both $|R_n|/H_n$ and $D_n/H_n$ are uniformly bounded outside the same negligible kernels: $N_p\le10$ eventually and B050's two-floor cap sifts every rough $p$ with $Q$ prime without using the factor-count cut. Elsewhere log powers suffice. This proves the two mean bounds.

Now take **any** nonempty $E\subset E_B=\{n:C_n\le.001L_n\}$. For each $m\in E$ choose one such $\mathcal J_m$ containing $m$ and modulus $W_m$; let $P_m$ be uniform mass in $\mathcal J_m$ on $n\equiv m\bmod W_m$. Set $\lambda=\mathbf1_E-\sum_{m\in E}P_m$. Since $R_m-D_m\le(2+o(1))C_m\log Y$, we obtain
$$
 \sum_n \lambda(n)(r_n+d_n)\ge(.02312-o(1))|E| .
$$
This uses genuine unsmoothed weights minus their actual local averages, with error relative to $|E|$ even for a singleton. It applies to $E_A\cap E_B$ if nonempty. The missing estimate is an upper bound on this oscillating remainder, not on its averaged part. $E_A$ need not lie in $E_B$, and no individual success follows.
