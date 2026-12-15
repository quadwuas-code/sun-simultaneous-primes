# B119: Transfer the genuine and signed quadratic outputs at power scale

**45/100 (+0).** B1 transfers both the actual quadratic log-prime weight and C093's signed physical phase at the original longer offsets to a common small-modulus model, with some power saving after averaging over starts. This does not yet evaluate that model on the genuine linear primes or pay the actual projected charge. B2 proves a genuine-pair lower on every allowed progression and subinterval through $X^\eta$ for $.06<\eta\le1/15$, outside a sparse exceptional set of starts. These are internal deductions, not a pointwise guarantee.

## B1. A power-saving replacement with the same arbitrary start and linear tests

Write $Y_0=M^2$, $Y=4.5Y_0$, $z=X^{1/2200000}$ and $L=\log X$. Let $h$ be either $g=v_2(m/Y_0)\Theta(m)$ or the signed $F$ of [C093 (50)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7451db75db27236db26c2a5fdbbe975124e9b2d0/research/factor-geometry/pass-093.md), with **all** its fixed orders, coefficients $b_j$ and lower prime cutoff. Use the full norm $\|\cdot\|_*$ of [B118](pass-118.md). Define the auxiliary levels
$$
 \sigma=10^{-15},\quad U=X^\sigma,\quad R=U^{100},
 \quad V_R(m)=\sum_{d\le R}\frac{\mu(d)c_d(m)}{\varphi(d)} ,
$$
where $c_d$ is the Ramanujan sum. For each primitive character $\psi$ of conductor $\le U$, including conductor one, write
$$
 Z_\psi(x)=1_{\psi=1}-\sum_{\rho}x^{\rho-1}
$$
with all its nontrivial zeros counted with multiplicity at height $\le U$ in absolute value and $a_\rho=1-\Re\rho<.00004$. Set $H_\psi^g(x)=Z_\psi(x)$. With $s=\log_Y x$ and $s_0=\log_Y z$, put
$$
 H_\psi^F(x)=\sum_j\frac{b_j}{j!}
  \int_{\substack{u_i\ge s_0\\\sum_i u_i=s}}
   \prod_{i=1}^j\frac{Z_\psi(Y^{u_i})}{\sqrt{u_i}}\,du_1\cdots du_{j-1}.
$$
For $j=1$ use the integrand at $s$. We obtain, with some fixed $c>0$,
$$
 \boxed{\displaystyle
 \|h-P_h\|_*\ll X^{-c},\qquad
 P_h(m)=v_2(m/Y_0)V_R(m)\sum_\psi\bar\psi(m)H_\psi^h(m).}              \tag{A}
$$
The model is **not** C093's $\Pi_D h$ restricted to rough candidates. It is evaluated on all quadratic outputs in the sum. The saving applies to an arbitrary one-bounded mask and any linear partner, including the prime indicator. In particular summing the absolute row errors costs $O(X^{1-c}M)$ for either fixed linear partner. Compare the inverse-log result for the prime input in [C117 (98a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f5fced62430775580f1fa02b89f0374d0130dc2b/research/factor-geometry/pass-117.md). The argument here uses no short-interval Gowers theorem for the primes.

### Arithmetic at very small twists

Use [C066](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7b4dee2ef8fd44e6b9efdc19928d2c7ee7342fd8/research/factor-geometry/pass-066.md) and C093's repulsion and count at base $z$, now with both height and conductor $\le U$. With $\tau=\log U/\log z=2.2\cdot10^{-9}$ there is at most one outlier $a_\beta<1/(50\log U)$, necessarily real quadratic. Put $\eta_z=1-z^{\beta-1}$ or one in its absence. Then
$$
               \sum_{\psi,\rho}' z^{-a_\rho}\le10^{-12}\eta_z.          \tag{A1}
$$
Indeed [C077](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fe4182b1f418acf3c704b9923ee9a7acb7907ad8/research/factor-geometry/pass-077.md)'s bounds are $10^{90}\exp(-1/(100\tau))$ for $\eta_z\ge1/2$ and $10^{90}(704\tau\eta_z)^{1/(44\tau)}$ otherwise, using the common induced modulus $400001[w_1,w_2]$ in [Benli-Goel-Twiss-Zaman, Corollary 1.1](https://arxiv.org/pdf/2410.06082v3#page=1). In particular the total absolute weight of all choices in a single prime slot, including constant and outlier, is bounded by 3 at $x\ge z$. For the $j$-fold product sum even $3^j$ is a fixed constant. After expansion in individual waves, the sum of sup norms on $Y_0\le x\le5Y_0$ is $O(1)$; the sum of total variations is $O(U)$, by fixing the first $j-1$ variables and differentiating only the last and the moving cutoff. More explicitly, at fixed preceding coordinates the lower endpoint on the last is one interval condition, each $u_i\ge s_0\gg1$, and the last power has variation $\ll (1+|\Im\rho_j|)z^{-a_{\rho_j}}$ on the support. The divisor formula gives $|V_R(m)|\ll X^{o(1)}$ as in [C067](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fd4e3a364382e059d8ae7f39838bcd2335b880ff/research/factor-geometry/pass-067.md). Thus $b=h-P_h$ is $X^{o(1)}$-bounded.

Set $\epsilon=\sigma/1000$. Uniformly for $q\le X^\epsilon$, all classes $a\bmod q$ and every interval $I$,
$$
          \sum_{m\in I,\ m\equiv a\bmod q} b(m)
                  \ll Y_0 U^{-1}X^{o(1)}.                              \tag{A2}
$$
Here are the details ensuring that no large vertical twist was used in this estimate.

* At scale $A\gg z$, on any unit class mod $q$, replace log-prime measure by
$\varphi(q)^{-1}\sum_{\mathrm{cond}(\psi)\mid q}\bar\psi(a)Z_\psi(x)\,dx$.
The differenced [Thorner-Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) at height $U$ and the unit-window bound of C066 give interval error
$O(AL^3/U+\sqrt A L^2+A^{1-.00004}UL)\ll AU^{-1}L^3$.
Use modulus two for one. For $F$ take ordered primes with $1/j!$, ignoring repetitions at cost $O(Y_0 X^{o(1)}/z)$ by the reciprocal-square tail. Replace their measures one at a time as in C093, dividing by the prime logarithm and retaining $\sqrt{\log_Y x}$. Each fixed choice of the other coordinates gives one class and an interval restriction on the remaining one. The smooth cutoff and logarithmic factors cost log powers by partial summation. The total absolute reciprocal mass over all other variables costs at most log powers, by (A1) after summing unit classes for replaced variables. Nonunits contribute nothing. Unit orthogonality under the product constraint forces the **same** primitive character on every slot. Changing the last variable to the product gives precisely $v_2(x/Y_0)\sum_{\mathrm{cond}(\psi)\mid q}\bar\psi(a)H_\psi^h(x)/\varphi(q)$ on units, zero otherwise.
* In $P_h$ the complete average including the class indicator and $\bar\psi(m)$, with $\ell=[q,\mathrm{cond}(\psi)]$, kills every squarefree $d$ not dividing $\ell$. All divisors of $\ell$ lie below $R$, and completing them inserts $\ell\,1_{(m,\ell)=1}/\varphi(\ell)$. By primitive unit lifts the residue coefficient is exactly the one above. Each incomplete period for one index costs at most $d\ell$ before variation, since $|c_d|\le\varphi(d)$. The total error $O(R^2 U^3)$ after variation is negligible. This proves (A2).

### Reproduce the much wider additive arcs without assuming prime asymptotics there

Let $\mathcal R$ be the distinct reduced frequencies mod one with denominator $\le X^\epsilon$. Put
$$
 T=X^{.401},\qquad B_\alpha(t)=\sum_m b(m)e(-\alpha m)m^{-1-it}.
$$
Choose smooth real $W$ supported in $(1/2,6)$ equal to one on $[1,5]$, and $\phi$ supported in $[-2,2]$ equal to one on $[-1,1]$. Define on positive integers
$$
 H(m)=W(m/Y_0)\sum_{\alpha\in\mathcal R} e(\alpha m)
       \frac1{2\pi}\int \phi(t/T) B_\alpha(t)m^{it}\,dt .
$$
Then
$$
     \|H\|_2\ll\|b\|_2,\qquad
     \sup_{\gamma\in\mathfrak M_\epsilon}|\widehat{b-H}(\gamma)|
                       \ll_N X^{-N}                                    \tag{A3}
$$
for every fixed $N$, using the negative sign in the Fourier sum.

For the norm, the analysis operator with rows
$Y_0^{-1/2} W(m/Y_0)e(-\alpha m)m^{-it}$, $|t|\le 2T$, has bounded norm into counting measure in $\alpha$ and Lebesgue measure in $t$. Indeed its row Gram kernel for equal centers is $\ll (1+|t-t'|)^{-2}+O_N(X^{-N})$ by Poisson summation and integration by parts. For different centers it is $O_N(X^{-N})$: their separation is at least $X^{-2\epsilon}$, and $Y_0 X^{-2\epsilon}\gg T$ by a power. In both estimates the nonstationary modes of integer index $l$ also decay summably as $|l|\to\infty$. The absolute row and column integrals are bounded. Apply this operator to $(Y_0/m)b(m)$, multiply by $\phi/(2\pi)$ and apply its adjoint to recover $H$.

For $\gamma=\alpha+\theta$ on the given arcs, Poisson summation of $W(m/Y_0)m^{it}e(-(\gamma-\alpha')m)$ over $m$ leaves only the mode at $\alpha'=\alpha$ with shift $\theta$ (using compatible lifts), by the same separation. Restore the full integral in $t$ there: $Y_0|\theta|\ll X^{.40016+\epsilon}$, strictly below $T$ by a power, so the removed tail has arbitrarily large savings by repeated integration by parts in $\log x$ in the continuous transform of $W(x/Y_0)e(-\theta x)$. Here $B_\alpha(t)\ll X^{o(1)}$ trivially. Mellin inversion now gives $\sum_m b(m)e(-\alpha m)W(m/Y_0)e(-\theta m)$ exactly. This proves (A3).

### The large Mellin frequencies have a mixed derivative

For $\alpha=a/q\in\mathcal R$, $1\le |t|\le2T$,
$$
       \| W(m/Y_0)e(\alpha m)m^{it}\|_*
                        \ll q\sqrt{L/|t|}.                             \tag{A4}
$$
On the relevant inputs $W=1$. Expand $e(\alpha k^2)$ into $q$ linear modes with coefficients bounded by one, absorbing them and $e(\alpha n)$ into the two free inputs. For the remaining matrix with rows $n$, columns $p=n+k$ and phase $t\log(n+(p-n)^2)$ take the row Gram matrix. At separation $0<|l|\ll M$ with overlapping columns, the phase difference has first derivative of magnitude $\asymp |tl|/M^2$ and fixed sign, and second derivative $O(|tl|/M^3)$. Indeed the mixed derivative of the logarithm is $2(k^2-k-n)/(n+k^2)^2$ and one further $p$ derivative is $O(M^{-3})$, uniformly between the two rows since $X=o(M^2)$. Consecutive phase increments are bounded away from multiples of $2\pi$ by $\gg |tl|/M^2$ since $T=o(M)$; their total variation is $O(|tl|/M^2)$. Telescoping with the inverse of the exponential increment minus one bounds the entry by $O(\min(M,M^2/|tl|))$. The diagonal costs $O(M)$, hence absolute row sums are $O(M^2 L/|t|)$. Taking the square root and using that both free vectors have norm $O(\sqrt X)$ proves (A4).

### Factorization makes the square-root gain strict

For $|t|\le U^{1/4}$, (A2) gives $B_\alpha(t)\ll q(1+|t|)U^{-1} X^{o(1)}$ by partial summation. Thus this part of $H$ has operator norm $O(X^{3\epsilon+o(1)}U^{-1/2})$. For $U^{1/4}\le A\le2T$ we claim
$$
       \int_{A\le|t|\le 2A}|B_\alpha(t)|\,dt
          \ll q^2 X^{o(1)}(1+\sqrt{A/z}).                            \tag{A5}
$$
Use separate estimates for $h$ and $P_h$.

1. For $h$, repeated rough factors can again be ignored. The coefficient error has squared sum $\ll Y_0 X^{o(1)}/z$; likewise replacing the one-prime term by von Mangoldt costs $\ll Y_0^{1/2} X^{o(1)}$ in squared sum. Its Mellin integral in (A5) is $\ll X^{o(1)}\sqrt{A/z}$ by Cauchy and the ordinary polynomial mean square. Explicitly, on $m\asymp K$ the integral of $|\sum c_m m^{-it}|^2$ is $\ll(A+K\log(2K))\sum|c_m|^2$, by expanding and summing the off-diagonal $O(K/|m-m'|)$ using $2|ab|\le|a|^2+|b|^2$; the interval can be translated.
2. Each product of at least two primes splits into two groups of sizes $K_1,K_2\gg z$, $K_1K_2\asymp Y_0$, with divisor-bounded coefficients up to log powers. Use dyadic groups, first factor versus the rest. For the single-prime term, the same alternative or a long free integer follows from the identity
$$
 \Lambda=\Lambda_{\le z}+\mu_{\le z}*\log
        -\mu_{\le z}*1*\Lambda_{\le z}+\mu_{>z}*1*\Lambda_{>z},
$$
where $*$ denotes Dirichlet convolution. The last term groups $\mu_{>z}*1$ against $\Lambda_{>z}$; the first vanishes here. In the two-group case separate the rational twist by fixing residues of both groups, and the smooth product cutoff by Mellin inversion (including $\sqrt{\log Y/\log m}$ in the single-prime $F$ term, uniformly smooth on this scale). The transform has bounded absolute integral. Cauchy and the preceding mean square yield
$$
    \ll q^2 X^{o(1)}\sqrt{(1+A/K_1)(1+A/K_2)}
                  \ll q^2 X^{o(1)}(1+\sqrt{A/z})
$$
since $\max K_i\gg M\gg T$. For the other two convolutions the free integer has size $K\gg Y_0/z^2$. On its sum with weight $m^{-1-it}$ (and possible log), integration on each residue class gives in all $O(X^{o(1)}(1/A+qA/K))$: the continuous term by parts in the logarithm, and the error by first variation. The remaining short coefficients have reciprocal mass $X^{o(1)}$. Since $qA^2/K\ll1$ this suffices.
3. For $P_h$, replace the rational multiplier times $V_R\bar\psi$ by its full-period mean, now with weight $v_2 H_\psi^h(m)m^{-1-it}$. The total pointwise error is $\ll R^2 U^2(U+A)/Y_0$ as in (A2), negligible even after integration over $t$. The complete mean including $e(-\alpha m)$ has modulus at most one by the same unit completion. Expand each continuous wave product and fix all coordinates except the last. In $dx/x$ the last power gives a phase of frequency $\Im\rho_j-t$ (take $\Im\rho_j=0$ for a constant term). The remaining real weight has bounded variation, including its interval cutoff, at cost $O(\prod_i z^{-a_{\rho_i}})$ with constants counted as weight one. Thus its transform is bounded by this cost times $O(1/(1+|t-\Im\rho_j|))$. Integrate, sum by (A1) and integrate the other bounded coordinates, costing at most log powers. This completes (A5).

Combining (A4) and (A5) over the dyadic ranges and centers costs
$$
       \ll X^{5\epsilon+o(1)}(U^{-1/8}+z^{-1/2}),
$$
a fixed power saving. Thus $\|H\|_*$ is power small even though no such pointwise assertion was made about $H$. Apply B118 (A) to $b$ with $r=b-H$ using (A3), dividing both by a common $X^{o(1)}$ sup bound for $b$ alone. This proves (A). In particular, no power loss from a bound on the sup norm of a truncated frequency projection has entered the inverse argument. The remaining task is to evaluate the signed model against actual linear primes **before** comparing with C096's artificial positive charge.

## B2. Below $1/15$ by minorizing the quadratic coordinate before transfer

For **each fixed $.06<\eta\le1/15$**, put $H=\lfloor X^\eta\rfloor$. Keep all other notation and quantifiers of [B118 (B)](pass-118.md), including both bands, the **joint** real multiplier in $U_*$, all the simultaneous legal progressions and intervals, and exceptions of size $O_\eta(X\exp(-c_\eta L^u))$. We obtain
$$
                   \boxed{\displaystyle N_{I,r,j}(n)\ge .22\, U_* .}       \tag{B}
$$
This includes the old strict endpoint $1/15$, **not** $.06$. At these lengths $R=H^2$ can fall below the [B103](pass-103.md) AP asymptotic range. Instead of needing such an asymptotic for primes, we construct a signed lower weight whose exact long coefficient can be used on every prefix of a good tile. We never multiply two signed minorants to minorize a product.

### Shorter linear window

For the linear argument use height exponent $\theta=.940$, $h=.060$, rough cutoff $X^{.137}$. For the comparison [B107 (2)](pass-107.md) with prime power $j$ in place of seven has final exponent before losses
$$
 \theta-2+2a+(2j-3)(a-h)+2(\theta-ja)_+ .
$$
Take $j=8$ through $a=.122$: on $[h,.122]$ the two endpoints are $-.02,-.01$. For $.122\le a\le.125$ take $j=8$, and for $.125\le a\le.137$ take $j=7$. As in B118, an unpaid bin requires
$$
 u'\le (a-h)/2,\quad v'\le (j-1)u'+(\theta-ja)_+/2,\quad
 4v'\ge2y-\theta+2u',\qquad y=1-a.
$$
These imply $u'>.024,\ v'\le .231,\ 1-v'/y>.732$. Indeed $(4j-6)u'\ge2y-\theta-2(\theta-ja)_+$, and the upper for $v'$ after substitution is convex on each piece. The [Guth-Maynard Proposition 12.1](https://arxiv.org/pdf/2405.20552v2#page=47) choice $k=7$ applies to the complement. Beyond the diagonal subtract $2(u'+v')$ from
$$
 \theta/2-y+4v',\qquad
 \tfrac78(\theta-2y+6v'),\qquad (28(-y+6v')+2\theta)/31 .
$$
Substitute the upper bounds in the same order as B118. By convexity check $.122,.125,.137$; the maxima are $-.008,-.014,$ and $<-.00596$. All parts of [B113 (B)](pass-113.md)'s comparison retain slack: in particular $\lambda X^{.94}=X^{\eta-.06+o(1)}$ and the free polynomial still has $q^2 X^{.94}<X^{.998}$ with a power margin.

Rerun [B109](pass-109.md)'s integer test at $(940000,60000,530000)$ starting at 137 with `possible(196666,410001)`. These enclose the necessary range $1-\theta/2-1/3\le s\le(1-3h)/2$; $7(.137)>\theta$ and $s/7>.028$. There are 11877 omitted pairs. [B115](pass-115.md)'s microcell charge with $K=8$ and $G=8000$ is $.568318756140814045$ on 743610 microcells. [B116](pass-116.md)'s four-factor test starting at 137 gives 119538 cells with debit $.041871504818067$. The B115 rough recurrence from 13700 through 86300 yields upper numerators at orders five through seven of $12461659654797846,102849625360505,1088224103$ on scale $10^{18}$. Use $R_5\le .012462,\ R_6\le .000103,\ R_7\le .000000002$.

Keep B118's lower test switching at $\delta=1-\xi=.44$. Order seven is now possible: all subsets of size at most three have product below the square root since $4(.137)>.5$. The truncated Möbius sum there is $1-7+21-35=-20$. So the same split-mark minorant works, with negative bracket charge $32A_+$ in [B117](pass-117.md): on this sign there is a split prime and all singles are small, each having at most six companions. Thus the two lower coefficients relative to the linear prime multiplier are at least
$$
 \begin{aligned}
 1-.568319-4R_5-6R_7-(2/.44-1)(.041872+5R_6)&>.2315,\\
 1-.568319-.22(6\cdot.041872/2+10R_6)-10R_5-32R_7&>.2791 .
 \end{aligned}
$$
Consequently **before** replacing the quadratic indicator, [B114](pass-114.md)'s wheel argument on the actual linear primes, with B118's inward mesh, gives
$$
 \sum_{\substack{k\in I,\ k\equiv j\bmod r\\n+k\ {\rm prime}}}
          \frac{\mathbf1_{P^-(n+k^2)> Z}}{V(Z)}
          \frac{B(X,n+k^2)}{L}
       \ \ge\ .231\, U_* .
$$
Here one uses B114's $S_Z^{(r)}$ to $S_{X^{.49}}^{(r)}$ tail at vanishing relative tolerance. No prime AP theorem at length $R$ was used for this statement.

### A different signed weight on the **quadratic** output

On squarefree $X^{.216}$-rough integers use $b_Q(m)=\sum_{l\mid m,\ l\le\sqrt m}\mu(l)$, except set it to zero on accepted triples at the cutoff and height below. Set it zero off that support. There are at most four factors. As in B117 the weight equals one at primes, vanishes on all even orders, and is $-2$ or zero on the remaining triples. Thus $b_Q\le 1_{\rm prime}$ everywhere on the range; in particular it has **only odd shapes**.

Use $\theta=.881$, $h=.119$, $j=5$ in the distinguished-prime test through $.216$. The above convex exponent at $h,.216$ is $1-11h=-.309$ and $-1-8h+9(.216)=-.008$. Use B109's triple test at $(881000,119000,559500)$ starting at 216 and `possible(226166,321501)`. Its 391 omitted cells cost at most $.021316023026$ by the original coarse formula. The actual debit is no greater since triples with largest prime above the square root cost zero. The same B117 moving-divisor comparison applies; no four-factor restoration is needed here.

At a tile base $A$ write $W_0$ for the unrestricted normalized long mean centered there with [B113](pass-113.md)'s $\lambda_0$ and a **single** smooth weight chosen below. For each sign $\sigma=\pm1$ let
$$
       c_\sigma(A)=L\{W_0 b_Q(A)+\sigma W_0(b_Q\chi)(A)\}.
$$
Use just $c_0=L W_0 b_Q$ when inactive, with $\sigma=0$ throughout. B117's relative long integration gives, uniformly,
$$
              .978(1-\sigma\xi)\le c_\sigma(A)\le 2(1-\sigma\xi).
$$
Indeed after replacing the prime measures each odd shape carries $1-\sigma m^{\beta-1}=(1+O(1/L))(1-\sigma\xi)$; the absolute replacement error is negligible even relative to $\delta$. The **exact** $c_\sigma(A)$, not its limiting approximation, is used for Fourier control.

### One AP comparison for every prefix of a good tile

Discard starts within $10X\lambda_0$ of the shell ends, inside the exception budget. Use integer bases $A$ within the shell covering the remaining tiles. On $(A,A+6R]$ put
$$
 h_A(m)=b_Q(m)-\frac{\mathbf1_{P^-(m)>Z}}{V(Z)}\frac{c_{\chi(m)}(A)}L,
$$
using either sign on nonunits of $w$ since the rough indicator is then zero. We claim that off $O(X\exp(-L^{.148}))$ bases, for every $0\le y\le6R$, modulus $q$ divisible by $w$ up to $\exp(L^d)$, and unit $t\bmod q$,
$$
 \sum_{\substack{A<m\le A+y\\m\equiv t\bmod q}}b_Q(m)
      =\frac{y}{\varphi(q)L}c_{\chi(t)}(A)+O(R\exp(-L^{.145})).             \tag{1}
$$

Take $\epsilon_0=\exp(-2L^{.146})$, and B115's smoothed probability density supported inside $(0,1)$ and equal to $1+O(\epsilon_0)$ off edge strips of width $2\epsilon_0$. This is the common weight in $W_0$. Vary only the **short width** $\lambda=cR/X$ for $c$ on a mesh $\epsilon_0$ from $\epsilon_0$ through 7. Here $\lambda X^{.881}\ge X^{.001-o(1)}$ since $2\eta>.12$, including all smoothing losses. B113 (B)'s progression comparison with B117's moving cutoff therefore applies simultaneously: the grid and fixed-order derivative losses $\exp(O(L^{.146}))$ fit the $\exp(-L^{.149})$ divisor-band scale and larger sieve and character margins. The approximating grid for the moving divisor does not require a new exceptional set of size $X\exp(-L^{.148})$ per prefix: its positive rough boundary band on a good base is controlled by its long mean plus the B113 additive error as in B117. No limiting shape error enters this comparison. For each $y$ round $y/A$ to the width mesh; for a shorter initial prefix use trivial counting. Since $|b_Q|\le2$, smoothing and rounding on the short sum cost $O(1+R\epsilon_0)$. This proves (1).

For Fourier control use (1) only at $q=[w,q']$ with $q'\le\exp(C L^u)$ for any fixed $C$, so $q\le Z$ eventually. The rough count on each unit has prefix density $V(Z)/\varphi(q)$ by the adjacent brackets of B113 (A). Thus $h_A$ has major-arc Fourier sums $\ll R\exp(-L^{.144})$ at denominators $q'$ with $\|q'\alpha\|\le\exp(C L^u)/R$, by residue summation and partial summation; all costs are $\exp(O_C(L^u+L^{.135}))$ in the retained case and $\exp(O_C(L^u))$ otherwise. Nonunits give zero. The bound on $c_\sigma$ and Mertens imply $|h_A|\le3$ eventually.

Average tile origins as in [B103](pass-103.md) and apply [Peluse-Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122#page=2) to $h_A/3$ with parameter $\exp(-L^u)$ exactly as in B113 (A), with **actual** linear primes and the same maximal intervals and progression union. This bounds the sum over starts of the maximal transferred error by $O(XH\exp(-cL^u))$. By Markov and $d-\xi e\ge\delta^2\gg\exp(-O(L^{.135}))$ in the retained case, this is $o(U_*)$ per test off the stated exceptional budget. At each contributing quadratic argument $c_{\chi(m)}(A)\ge .978\,B(X,m)$. Keeping the linear indicator nonnegative, first minorize only the quadratic prime, transfer, then use the preceding linear wheel lower. Since $.978(.231)>.22$, this proves (B). No specific start is certified.

**Mutual checks.** B2 checked C093's normalization, the primitive lifts and period costs, Mellin inversion with the $Y_0/m$ factor, the mixed derivative, rational twist, convolution grouping and high-frequency savings in (A). B1 checked both small-prime tests, independently replayed the two triple certificates, microcells, four-factor and rough sums, checked order seven, and verified the fixed long coefficient, prefix smoothing and transfer with the actual linear primes. Signed: sun_r22_b1 and sun_r22_b2.
