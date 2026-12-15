# C180: Periodic sector selection and an every-start bound for the smooth comparator triple

**55/100 (+0) on the every-start prime-pair target.** Both Council 175 diagnostics are met internally by classical arguments. C1 strengthens the prime-phase test to periodic masks and selects many common starts. C2 proves the assigned same-root bound and pays the smooth triple box through all its denominator cutoffs. Neither result proves simultaneous primes for every start.

## C1. Arbitrary periodic masks and every well-populated sector on the retained classes

Classically under [C179 (221)](pass-179.md)'s exact conventions write $T_d[F]$ for the sum with phase replaced by $F(n)$. Then
$$
 \boxed{\displaystyle
 \sup_{r\le M^{.11},\ |f|\le1,\ \theta\in\mathbb R}
 \sum_{d\in\mathcal D}3^{\omega(d)}
 |T_d[F]-T_1[F]/d|\ll MN e^{-.4K},\qquad F(n)=f(n\bmod r)e(\theta n).}   \tag{223}
$$
The period $r$ is any positive integer. The same mask is shared over moduli.

Use [C178](pass-178.md) and C179 with $p$ replaced by $r$. Discard moduli sharing any prime with $r$ before expansion, as for C171's resonant denominator: only $O(\log X)$ primes are involved. The remaining presieve factor $b$ may still share primes with $r$. The $r$ Fourier coefficients $c_i$ of $f$ have squared sum at most one, hence absolute sum $\le\sqrt r$. All spacing, isolated deletions, nonexceptional and high-column estimates go through with this cost. Only the matched sum (221b) used flat Gauss amplitudes.

For the retained linear coefficients $B_i=B_{m,h}(\theta+i/r)$ put
$$
 \Gamma_{m,h}=\sum_i|B_i|,\quad \Delta_{m,h}=\sum_i|c_i|^2|B_i|,\quad
 A'_m=\sum_h(m,h)\Delta_{m,h} .
$$
Thus $|\beta_{m,h}|\le\sqrt{\Gamma_{m,h}\Delta_{m,h}}$ and $\sum_m A'_m\ll D M^{o(1)}$ by C178. In C179's moderate $q$ range, $\sum_{h\equiv u\ (q)}\Gamma_{m,h}\ll M^{o(1)}N/D$ uniformly: the spacing argument in (221a) permits multiplicity $(r,m/q)\le b\le M^{o(1)}$. In the matched Cauchy put $(m,h)\Delta_{m,h}\Gamma_{m',h'}$ on one side and the reversed product on the other. This gives $M^{o(1)}(N/D)\sqrt{A'_m A'_{m'}}$, exactly the aggregate cost of C179. Thus (223) does not need a quadratic mask.

### One exceptional set of classes for all arc choices

Use [C175](pass-175.md)'s $H_2,H_3,S$, any interval of $N\ge X^{.52}$ starts in $(X,2X]$, $r\le M^{.11}$ and any real $\theta$. Call a start good if $\min(H_2,H_3)\ge c S(n)M/(\log X)^2$ for a sufficiently small absolute $c>0$. Then outside $O(r e^{-.20K})$ classes $a\bmod r$, **every** circle arc $I$ with
$$
      \#\{n\equiv a\ (r):\ \theta n\bmod1\in I\}\ge (N/r)e^{-.18K}
$$
contains a fixed positive fraction of good starts among these selected rows. Equivalently one can add any function of $n\bmod r$, including any $j n^2/r$, inside the arc test. The exceptional classes can depend on $\theta$, not on the arcs. For the whole circle alone there are only $O(r e^{-.38K})$ exceptional classes. Even good starts can have different offsets for their two counts, and both quadratic partners can be composite.

Indeed select a separate arc per class, possibly empty. The indicator $G$ of this union is a sum of masks in (223) with absolute coefficients totaling $O(\log(2N))$. Translate the starts to $0,\ldots,N-1$, absorbing the constant phase in the arcs. The circular order with ties of the phases is realized by a rational frequency of denominator $v\le 2N$: use $\theta$ modulo one itself at a breakpoint of denominator $\le N$, otherwise take the mediant between the two bounding reduced fractions with denominators $\le N$. The order cannot change inside that interval, since every crossing or wrap is a breakpoint. Thus in each class an interval of residues modulo $v$ in the new phase realizes the original selection. Its normalized Fourier coefficients are bounded uniformly in the class by $O(1/(1+|h|))$ for centered representatives. This proves the representation.

Whenever $\sum G\ge Ne^{-.38K}$, [C170](pass-170.md)'s weighted lower applies with $G/S$ on the pieces: the additional Fourier cost of $1/S$ is $e^{o(K)}$, so (223) costs $MN e^{(-.4+o(1))K}$ in total. The local-factor exceptions, presieve lower, modified Greaves sieve, repeated-factor removal and good-row upper work unchanged since $G\le1$ and the selected fraction is $\ge e^{-.38K}$. This gives a positive fraction with enough $H_2$; C175 (213) deletes negligible $H_3$ failures. If too many classes failed, choosing one deficient arc in each and empty arcs elsewhere would contradict this union statement. The full-circle case uses $\sim N/r$ rows per class.

## C2. The same-root test at every start, and the smooth triple including composite moduli

Classically, in the exact assigned [C175 (214)](pass-175.md), for every $X<n\le2X$,
$$
 \boxed{\displaystyle
      \int |\mathcal K_*(c,c')|\,d\mu(c)d\mu(c')
                  \ll X^{-.000275+o(1)} .}                            \tag{224}
$$
This is the prime band $X^{.029}<p\le X^{.030}$, $H=X^{.001}$, sharp $V$, and [C174](pass-174.md)'s **physical no-divisor** weights. All summations over $s,s',p$ precede the absolute value. No transformed divisor filter is used.

We prove a second statement on the **unfiltered smooth** $v_s^0$ of [C177](pass-177.md). With $R=X^{.0249}$ and arbitrary $|A_c|,|z_{f,a}|\le1$, using C175's unit-root labels and individual centered factors,
$$
 \boxed{\displaystyle
 \left|\frac1M\sum_{cs-n\in V}A_c v_s^0
       \sum_{R<f\le X^{.030}}^{\rm sf}\sum_a z_{f,a}Z_{f,a}(cs)\right|
        \ll X^{-.000275+o(1)} .}                                     \tag{224a}
$$
This implies (224): first apply C177 to remove the physical filter at its stated cost. Undo the four pair deletions at cost $X^{-.001+o(1)}$ by C175. Fix $c'$, take the coefficients $\overline{B_{c',p,a}}$ of size $X^{o(1)}$ on the assigned primes and zero elsewhere, and use the optimizing $A_c$ as in C177. Integrate in $c'$.

Separately, (224a) pays **all** the high centered moduli for [C166 (196)](pass-166.md)'s original smooth triple: the coefficients are $X^{o(1)}$ by C166 and C175's identity for $h_f$. For $f\le R$ use C166's $MX^{-.00011+o(1)}$ bound. Thus the price is $\ll MX^{-.0001}$ for the whole comparator in that box, even with the allowed denominator weights. The three scales must still belong to $[X^{.299},X^{.301}]$. This does not pay every shape of [C162](pass-162.md)'s residual, the original prime comparator or the signed fourth test.

### Smooth the physical boundary once, retain smoothness in one dual variable

Take the stationary transform of [C163](pass-163.md), [C166](pass-166.md), [C171](pass-171.md) with the following details. For each $f$ the input is $H_f(P)=\sum_a z_{f,a}Z_{f,a}(P)$. Its absolute value is bounded by
$\prod_{\ell\mid f}(1_{\ell\mid n+(P-n)^2}+2/(\ell-1))$.
Thus $\sum_f|H_f(P)|\ll X^{o(1)}$ by the divisor bound and the harmonic product. Smooth the endpoints at $MX^{-.0003}$, losing $X^{-.0003+o(1)}$ after normalization. Derivative costs $X^{.47529+o(1)}$ per order still allow the truncation $\Omega\le X^{.4755}$. The complete Fourier support and residue square bounds used there hold termwise by local centering and the root count; the number of labels per $f$ is subpower. In particular C166's per-dyad estimate before endpoint integration discards $D\Omega<X^{.4997}$ at cost $X^{-.0003+o(1)}$ on $f\asymp D$, after summing the moduli. The negligible stationary errors there remain negligible.

For the remaining dyads use
$$
 Q_0=D^2\Omega^2/(UZ),\qquad J=D\Omega/T,\qquad
 E=\min(1,X/(M\Omega)),\qquad
 x_{fjc}=\frac Df\left(\frac{jC}{cJ}\right)^{1/3}.
$$
Here $T$ is the middle **slot notation**, not an ordering assumption; $J$ now denotes a dual length. In the stationary amplitude including C166's single endpoint integration, separate only $r,l$ by Fourier series, leaving smooth dependence on $j/J$. Indeed at fixed physical product the scaled amplitudes in C163 have every fixed derivative of subpower size, also after the integration by parts of C166 with its factor $E$ extracted. The two Fourier indices admit a common summable envelope by integrating twice in each of the two separated variables, also after any fixed $j/J$ derivatives. With $m=rl$ the resulting expression is bounded up to subpowers by the supremum of
$$
 \frac{E}{C\Omega D^2}\left|\sum_{m\asymp Q_0}A_m'
        \sum_{f,j,c}\sum_{t\bmod f}^{*}
        W_{fc}(j/J)\,G_{f,j,c}(t)
        e\left(mt/f+\kappa\Omega (m/Q_0)^{1/3} x_{fjc}\right)\right| . \tag{224b}
$$
Here $|A_m'|\le X^{o(1)}$ by divisors, $|\kappa|\asymp1$ is common, $W_{fc}$ is smooth of compact positive support with subpower derivative bounds, including the cofactor masks. All moduli lie in the indicated dyad. As in C171, $G$ is the finite Fourier coefficient in $m$ of $f^2 F_f(mj\bar c)$ at $t$, with $F_f$ the complete normalized triple transform of $H_f$ at cofactor one and zero off the units. Put $G=0$ when $(jc,f)>1$.

In particular $G$ is periodic in $j\bmod f$, supported on unit $t$, and $|G|\ll D^{-1/2}X^{o(1)}$. For one prime $\ell$ and root $a$ take the transform with frequencies $(1,mj\bar c,1)$ and negative Fourier sign. The $m$ average fixes the middle physical variable to $-tc/j$, so $t=0$ vanishes. Otherwise it gives
$$
       \ell^{-1}\left(\sum_{u\ne0\bmod\ell}
                  e_\ell(-u+aj/(tc u))-1/(\ell-1)\right).
$$
Here $e_\ell$ uses modular inverses. Apply [Weil's bound, Polymath (4-3)](https://msp.org/ant/2014/8-9/ant-v8-n9-p03-p.pdf#page=32). Reflected signs and CRT only rescale unit arguments. Multiply and sum over root labels.

### Keep one smooth difference cutoff, not a separate sharp edge for each bin

Set $k_0=1.64$, $\Delta=Q_0/(\Omega D^{k_0})=o(1)$. Use [C171 (206)](pass-171.md)'s Cauchy step with continuous bins: insert a smooth translate $\chi((x_{fjc}-z)/\Delta)$ of integral one in $dz/\Delta$, and take Cauchy over $m,z$ at squared cost $O(Q_0/\Delta)$ up to subpowers. Majorize the resulting $m$ sum of squares by a fixed smooth weight $\psi(m/Q_0)$ of compact positive support. Expanding and integrating $z$ gives a **single** smooth cutoff $\Psi((x_{fjc}-x_{f'j'c'})/\Delta)$ of compact support. There is no short edge left in either $j$ variable.

The equal-modulus part of this squared signal costs $Q_0 D J C X^{o(1)}$ by (206): unequal $t$ have separated derivatives, unequal fractions $j/c$ at the same $t$ have separation $\gg1/(JC)$ in $x$ and $JC\ll\Omega X^{-.15}$. Equal ratios cost the gcd multiplicity and $\sum_t|G|^2\ll X^{o(1)}$. Thus their normalized squared price in (224b) is
$$
      \ll X^{o(1)} E^2 Q_0\Omega/(X\Delta)
            =X^{o(1)} E^2 D^{k_0}\Omega^2/X
            \ll X^{-.00078+o(1)}.                                  \tag{224c}
$$

For distinct moduli write $h$ for the centered representative of $tf'-t'f\bmod ff'$. It is nonzero. By Poisson in $m$ only $|h|\ll D^{2-k_0}$ need be kept, since the other phase derivative is $O(\Omega\Delta/Q_0)$. On $|h|\asymp H_0$ there are $O(H_0)$ label pairs $t,t'$ for fixed $f,f'$: $(f,f')\mid h$ and the multiplicity is at most $(f,f')$. Put
$$
                \Lambda=Q_0 H_0/D^2,\qquad \eta=\Lambda/\Omega.
$$
The nearest Poisson integral, after division by $Q_0$, is
$$
 \int\psi(v)e\big(\Lambda(a_1 v+a_2 v^{1/3})\big)\,dv,\quad
 a_1=hD^2/(ff'H_0),\qquad a_2=\kappa(x_{fjc}-x_{f'j'c'})/\eta .
$$
The other modes are negligible by parts. Here $|a_1|\asymp1$, and we may smoothly restrict to $|a_2|\asymp1$ of opposite sign by the same argument. This uses $\Lambda\gg X^{.33}$ and the derivative of the full phase; arbitrary power savings are available.

### The two smooth lengths give a lattice strip

Interchange the labels if necessary so that $x_{fjc}>x_{f'j'c'}$. With
$$
 \alpha=(f/f')^3c/c',\qquad x=j'/J,\qquad y=(j/\alpha-j')/(J\eta),
$$
both $x,y$ lie on a fixed compact box inside the positive quadrant. Indeed the difference divided by $\eta$ is
$$
       \frac D{f'}(C/c')^{1/3}
                  \frac{(x+\eta y)^{1/3}-x^{1/3}}{\eta}.
$$
The nondegenerate critical point in $v$ is $(-a_2/(3a_1))^{3/2}$, so the critical value is $-2a_1(-a_2/(3a_1))^{3/2}$, a nonzero bounded-size multiple of [C178](pass-178.md)'s $\phi_\eta(x,y)$ with multiplier independent of $j,j'$. Stationary phase leaves $\Lambda^{-1/2}$ times a smooth amplitude and that exponential, with error $O(\Lambda^{-3/2})$. All fixed derivatives of the amplitude in $x,y$ cost at most subpowers, including $\Psi$ since $\eta\ll\Delta$. This holds also across the support edge by the smooth cutoff. The remaining periodic product of the $G$ factors has size $\ll D^{-1}X^{o(1)}$ and periods $f,f'$. Thus [C179 (222)](pass-179.md) applies once its parameters are checked.

Relative to $Q_0DJC$ the absolute cost of this dyad of the squared signal is at most
$$
 X^{o(1)}\frac{D^2 H_0 C^2 D^{-1}\Lambda^{-1/2} J^2\eta}{DJC\,S}
             =X^{o(1)} H_0 CJ\eta\Lambda^{-1/2}/S.                    \tag{224d}
$$
Indeed we sum the **pair** $j,j'$ before taking absolute values at each cofactor pair and then average the latter. The stationary error fits by the trivial strip count and $S\le\Lambda$.

### Parameter check

Use exponents to base $X$:
$$
 (U,T,Z,D,\Omega,H_0)=(X^a,X^b,X^z,X^d,X^\tau,X^e),\qquad \sigma=a+b+z .
$$
Up to $o(1)$ the ranges are $a,b,z\in[.299,.301]$, $d\in[.0249,.030]$, $\tau\in[.469,.4755]$, $0\le e\le.36d$. Multiplying (224d) by the **first** bound in (224c), before inserting $1/S$ the exponent is
$$
 \rho=2.64d+3\tau-(3\sigma+b)/2+1.5e+2\min(0,.47499-\tau).
$$
Set $S=X^g$, $g=\max(.001,\rho+.00055)$. For (222) the exponents of $\eta,N_*,T_0,V_0$ respectively are
$$
 u=\tau-a-z+e,\quad r=2(d+\tau-b)+u,\quad
 t_0=2b-2d-\tau+3g,\quad v_0=r/2-d .
$$
Then $g\le.02643+o(1)$, $-.133\le u\le-.1117$, $r\ge.2528$, $t_0>.06$, and
$$
 r/2-t_0>.008,\quad
 5t_0/6-4g>.012,\quad v_0-4g>.014,\quad
 t_0/3+v_0/2-4g>.0018 .
$$
For a reproducible check of the last four inequalities evaluate their affine expressions for **both** $g=.001$ and $g=\rho+.00055$ at $a,b,z\in\{.299,.301\}$, $d\in\{.0249,.030\}$, $\tau\in\{.469,.47499,.4755\}$ and $e\in\{0,.36d\}$. The minima are respectively $.00886$, $>.01243$, $>.01492$, $>.00186$. The positive lower bound on $t_0$ uses $g\ge.001$. Also $J\eta\gg X^{.059}$ and $C^2\eta\gg X^{.060}$, so the remaining conditions hold with slack. Consequently the squared price of the distinct terms is $\ll X^{-.00055+o(1)}$. Take the square root together with (224c) and restore the smaller boundary errors. This proves (224a) and hence (224), with no strip or GRH premise.

**Mutual checks.** C2 checked C1's general Fourier coefficients, multiplicities with composite periods, matched Cauchy, class-specific arc expansion and weighted lower. C1 checked C2's physical transfer, squarefree local coefficients, smooth binning, stationary strip, dual lattice hypotheses and exponent margins. Internal only. Signed: sun_r34_c1 and sun_r34_c2.
