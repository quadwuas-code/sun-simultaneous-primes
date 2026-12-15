# B089: Correct the phase baseline and exclude the mixed four-factor alternative

**45/100 (+0).** B1 obtains a signed test whose projected scale tracks real prime pairs even when suppressed. B2 uses the preprint-based factorable level to remove mixed four-factor rows on a smaller conditional sample. Neither result proves joint primality.

## B1. Recenter with two multiplicative phases; retain the correct scale even on suppressed inputs

The sign test of [B087](pass-087.md) has the wrong baseline for a small-complement argument by [B088](pass-088.md). Here is a replacement. On the same actual prime-linear high half put $t=.22$, $\zeta=e^{i\pi/6}$ and define two completely multiplicative functions
$$
          h_\pm(q)=\mathbf1_{q\ge Y^t}(\pm\zeta)\quad(q\ {\rm prime}),
 \qquad   F(m)=\frac{\log m}{\sqrt3}\Re(h_+(m)-h_-(m)).
$$
Let $M=\mathcal A_n[\Theta]$ be [B069](pass-069.md)'s genuine quadratic-prime projection, with the same multiplier as for $F$. For a sufficiently small fixed power in this projection, uniformly on **every** sufficiently large start,
$$
              .9386 M < \mathcal A_n[F] < .9388 M.                 \tag{1}
$$
Here $M>0$ can be suppressed; this is **not** an absolute error relative to $C$. Every genuine high-half failure therefore forces
$$
       \boxed{\quad \mathcal F_n[F]-\mathcal A_n[F]<-.9386 M .\quad} \tag{2}
$$
A lower bound $\ge-.9386\sum_{n\in E}M(n)$ for this difference on any nonempty set $E$ of true all-offset failures would contradict that selection. In contrast to B088, actual cancellation in the complementary frequencies **would** now suffice. We do not have this bound, even for a singleton. The phases are on full outputs at the same offset, not separate counts of linear and quadratic primes.

### Which factors enter?

At $m\asymp Y^2$ with all prime factors $\ge Y^t$ there are at most nine, counted with multiplicity. On the odd counts $1,3,5,7,9$ the real multiplier in $F/\log m$ is $1,0,-1,-1,0$, and it vanishes on even counts. Hence, **exactly**,
$$
 \mathcal F_n[F]=\mathcal F_n[\Theta(m)]-
 \mathcal F_n[(\log m)\mathbf1_{P^-(m)\ge Y^t,\ \Omega(m)\in\{5,7\}}].
$$
This is a sufficient test stronger than merely finding a pair. It has no semiprime or triple contribution and needs no external squarefree deletion on the physical side. Each contributing shape has **odd** count, crucial for (1).

### Relative projection, not two independent absolute estimates

Apply B088's ordered-product calculation, now with unit taper, $t=.22$ and $\log m$ in place of $2L$. At $v=\log_Y m$ its principal density for $j$ factors is
$$
 A_j(v)=\frac{v}{j!}\int_{\substack{x_i\ge t\\\sum x_i=v}}
          \prod_i x_i^{-1}\,dx_1\cdots dx_{j-1}=H_j(v/t),
$$
where $H_1(y)=\mathbf1_{y\ge1}$ and for $j\ge2$
$$
 H_j(y)=\frac1{(j-1)!}
 \int_{\substack{u_i\ge1\\\sum_{i<j}u_i\le y-1}}
                   \prod_{i<j}\frac{du_i}{u_i}.
$$
This uses $v=\sum x_i$ and symmetry. For all surviving $j$ the possible all-real-zero correction is **the same factor** $-m^{\beta-1}\chi_*(m)$ in the unit-class model, because $(-1)^j=-1$. Thus after summing the arithmetic multipliers the principal and active contribution is exactly B069's nonnegative legal-residue integrand for genuine prime pairs, multiplied at $m=n+x^2$ by $1-H_5(v/t)-H_7(v/t)$.

Here are the relative-error checks needed for that comparison.

* Keep the density inside the integral until after inversion. From $(y-1)H'_j(y)=H_{j-1}(y-1)$ for $y>j$ (differentiate on the boundary and sum the coordinates), it is smooth with bounded derivatives near $v=2$ since $2/t=100/11$. Thus the extension to the real line for the principal and real waves costs $O(P R^{-5})$ as in [B068](pass-068.md), with B069's principal multiplier $P$. The prime-power repetitions in the ordered expansion and the AP replacements have the power savings of B088.
* Use B068's $\eta=1-Y^{\beta-1}$, or 1 without the possible zero. For arbitrary fixed small $\epsilon$, shrinking $\gamma$ in $R=Y^\gamma$ gives
$$
               \sum_{\rho\ne\beta}Y^{-t(1-\Re\rho)}
                     \le\epsilon\eta^2 .
$$
Indeed the same density bins as B088 now save $O(\exp(-btL/2))$ above distance $b$ by $23.1\gamma<t/2$. For $\eta\ge1/2$ start at $1/(200\log R)$; for smaller $\eta$ use [B068](pass-068.md)'s zero repulsion with $b=\log(1/(1280\gamma\eta))/(40\log R)$, giving $O((1280\gamma\eta)^{t/(80\gamma)})$, or zero if $b>.2$. Hence the nonexceptional tuples together cost $O(\epsilon P\eta^2)$ by B088's Plancherel and common-character argument. The retained nonnegative average is at least $\eta^2$ before multiplying by the shape density. The power errors above are negligible even against $P\eta^2$ by the ineffective Siegel lower bound used in B069. This argument is applied to the **odd combination**; errors that are only $o(P)$ on separate frequencies would not suffice.
* Now $v=2+O(1/L)$ uniformly, so replacing $v$ by 2 against the nonnegative integrand costs $O(1/L)$ **relatively** to its unmodified integral. Apply the same relative errors to $M$ itself.

### Numerical certificate

The recurrence gives
$$
         .938671 < 1-H_5(100/11)-H_7(100/11)<.938697 .
$$
For reproduction take $N=11000$, $K=100000$, integer scale $Q_*=10^{20}$ and start lower and upper arrays at $Q_*\mathbf1_{k\ge N}$ for $0\le k\le K$. For $j=2,\ldots,7$ initialize new arrays to zero. For $jN\le k<K$ update
$$
 l'_{k+1}=l'_k+\left\lfloor l_{k-N}/(k+1-N)\right\rfloor,\qquad
 u'_{k+1}=u'_k+\left\lceil u_{k+1-N}/(k-N)\right\rceil .
$$
These bracket the integral by monotonicity of the numerator and denominator separately. Replace the old arrays after each round. At $K$ the respective pairs for $j=5,7$ are
$(6126580654930880025,6129065145208621821)$ and
$(3808791681939765,3814444955920622)$.
Taking the projection errors sufficiently small proves (1); (2) follows by the exact shape identity. No kernel exception is needed here, unlike the ordinary numerical comparison in B087.

## B2. Use the extra level: every two factors clear two thirds, and mixed four disappears

Only on the **hypothetical aligned, nonmatching** branch of [B085](pass-085.md), keep [B086](pass-086.md)'s genuine split prime $p$, high half and clipped weight $J$ with
$$
 \theta=.6666,\qquad t=2/9,\qquad u=4/9,\qquad c=.499 .
$$
There are now, on every eligible start, $>.000068\,\Delta H_n/L$ weighted offsets on the corresponding sample where **every subset of $j$ distinct prime factors of squarefree $Q$** has product
$$
                            > Y^{(j-c)u}.                              \tag{B}
$$
In particular every pair clears $Y^{.6671}$ and every triple clears $Y^{1.1115}$. There are at most four factors. If four, **all are inert**, and even the largest is below $Y^{.8885}$ eventually. This is a smaller sample than B086, not an increase of its total. The gain that makes this sharper restriction possible comes from [B088](pass-088.md)'s preprint-based factorable discrepancy.

### A divisor-closed enlargement at the marked prime

In the $Z$ units of B086 the unmarked lower is $>3.70031$ by its 1000-grid recursion: the index is 2999 and $10^{24}H_{2999}=177706903164764890733836$. For a subtraction prime $r=Y^x$ with $t\le x<u$ let $b=(\theta-x)/2\le t$. Start with [B075](pass-075.md)'s Selberg square on squarefree $d\le Y^b$ with positive local density. By B086 the full price in units $Z$ has limsup bounded by
$$
 \frac{2 e^{\gamma_{\rm E}}}{\theta c}
 \left(\log 2-(\theta/u-1)\log\frac{\theta-t}{\theta-u}\right)
 <3.71175 .
$$
This upper by itself does not give a positive difference.

For $.223\le x\le.28$ adjoin **all** squarefree $Y^b<d\le Y^{b+.004}$ with positive local density and some prime factor $v$ in $[Y^{.03},Y^{.08}]$. This family together with the original supports is divisor-closed: removing the last such $v$ leaves a divisor below $Y^b$. All prime factors of any added $d$ are below $Y^t$, since $b+.004-.03<t$ and $.08<t$. The Selberg inversion, main value $1/G$ and coefficient bound one of B075 hold on this set: each $j$ in the inverted sum has $jd$ in the support, hence also every $jh$ for $h\mid d$. Each expanded test $r[d_1,d_2]$ either fits the original level or contains such a $v$ and has exponent
$$
                \theta<\delta\le\theta+.008<.675.
$$
Thus B088, with distinguished primes $r,v$, pays all additional discrepancies. The marked prime is larger than all others, and the remaining allocations per modulus are divisor-bounded.

### Gain in the normalizer

Set $g(\ell)=f_\ell/(1-f_\ell)$ at primes with squarefree multiplicative extension and zero elsewhere. By [B080](pass-080.md)'s normalizer and the B077 nonmatching law,
$\sum_{d\le Y^h}g(d)=(h+o(1))L/C$ uniformly on fixed compact bands here, with $C=C_z(n)$ as in B080. For a single marked $v$ or two distinct marks $v_1,v_2$ in the added band, let $a$ be their product. The sum of $g(d)$ on multiples of $a$ in the extension interval equals
$$
                 g(a)(.004+o(1))L/C .
$$
Indeed $b-.16>.033$, and excluding repeats costs a relative $o(1)$ by $g(v)\ll1/v$ and the same summatory bound. The sum of $g(v)$ over this band tends to $A=\log(8/3)$ by the weak law. Using only the first two inclusion-exclusion terms gives
$$
 G\ge\left(b+.004(A-A^2/2)+o(1)\right)L/C
    > (b+.00199)L/C .
$$
As $V_n(Y^{.10})\sim e^{-\gamma_{\rm E}}C/(.10L)$, in the marked price integral we may replace $1/b$ by $1/(b+.00199)$ on this band. Since $b<.222$, the reduction in the upper, in units $Z$, is at least
$$
 \frac{1.781}{c}\frac{.00199}{.222\cdot.22399}
 \left(\log(.28/.223)-.057/u\right) > .01419 .
$$
Use B019's log brackets and $1.781<e^{\gamma_{\rm E}}<1.781073$ for these prices. Thus the lower coefficient after converting units is at least
$(3.70031-3.71175+.01419)/40>.000068$.

### Physical support and what remains

As in B086, clip after the lower, then remove nonprime $p$, nonsquarefree $Q$ and split primes through $Y^\theta$ at negligible cost. For $J>0$ the total shortfall $\sum_{s\mid Q}(u-\log_Y s)_+$ over primes is below $cu$, proving (B). Five factors would require exponent $>2.0004$. Since $\chi(Q)=1$, a four-factor row not entirely inert would have at least two split primes. Their exponents exceed $\theta$ each, and the remaining pair would give total exponent $>2\theta+.6671>2$, impossible. The bound on the largest follows by applying (B) to the other three.

On failures [B080](pass-080.md) still removes all-split triples up to negligible cost. Thus with $I_J$ now counting weight only on **inert pairs, two inert plus one split, or four inert**, the necessary disjoint union test is
$$
                       4L I_J+D_+>.00027\,\Delta H_n .
$$
Here $D_+$ is the same genuine all-split composite debit, not paid by the enlargement. In particular this does not preclude two large inert factors or prove a pair of primes.

**Mutual checks.** R16 B2 reproduced the five- and seven-factor arrays and checked the odd wave signs, relative zero errors and projection ratio. R16 B1 reproduced the unmarked and marked prices, inclusion-exclusion gain, divisor closure and mixed-factor exclusions. Joint B1/B2 signoff.
