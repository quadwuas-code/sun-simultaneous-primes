# C182: Untapered levels in every class and Fourier averaging on the sheared lattice

**55/100 (+0) on the every-start prime-pair target.** Both results are classical. C1 raises the distribution level in each progression for linear phases. C2 exploits the actual periodic coefficients of the smooth triple to reach a higher cutoff at the shortest slots. Neither proves an individual-start prime pair.

## C1. No taper below a large-prime cutoff, in every class

Use [C181 (225)](pass-181.md)'s pieces, deletion of columns, progression, $J$ and exact presieve. Then classically for $A(n)=e(\theta n)$ with arbitrary real $\theta$, and any shared one-bounded column mask $B$,
$$
 \boxed{\displaystyle\sum_{\substack{d\le M^{1.072},\ P^+(d)\le M^{.977}\\ \mu^2(d)=1,\ (d,rW)=1}}
  3^{\omega(d)}|T_d[A,B]-T_1[A,B]/d|\ll MJ e^{-.4K}.}                 \tag{227}
$$
Set $P^+(1)=1$. The two exponents are independent, not a tapered product. Below $d\le\max(M^{.99015},J\exp(-3K^2/\log K))$ use C181 or [C172](pass-172.md) directly: the latter proof works on $j$ by the same permutation as C181 and uses no taper. Thus in what remains $J/d\le M^{o(1)}$.

Detach $\rho_d(P)/d$ as in [C169](pass-169.md): the character estimate there still costs $\ll M e^{-.45K}$ for arbitrary one-bounded column weights, since [C167](pass-167.md)'s second range allows all dyads here ($M^{1.072}<X$). Take the weights to be $B$ times the exact twisted presieve row sum divided by $J$. For the remaining centered kernel first replace the presieve by either Bonferroni polynomial of C181 or its gap. As in C169, for $m=bd\asymp D$ the modes are $d\nmid h$ with coefficients
$$
 B_{m,h}=m^{-1}\sum_{n=a+rj}e((\theta+h/m)n).
$$
The shear on the columns is unchanged. On $j$ the frequency is $r\theta+rh/m$, with the same gcd $(m,rh)=(m,h)$.

For each reduced denominator dyad $s\asymp R$ of $rh/m$, delete at most one reduced fraction within $1/(16R^2)$ of $-r\theta$ modulo one. Its total cost by trivial root bounds over all occurrences is
$$
 \ll MJ\sum_{m:\ s\mid m}\frac{6^{\omega(m)}}m
 \ll MJ L^6\,6^{\omega(s)}/s\le MJ e^{(-1+o(1))K},
$$
where the sum is over multiples $m$ of this fixed $s$ on the support; each has one numerator, and $s\ge w$ since $d\nmid h$. This handles even small resonances without a separate distribution theorem. For the remainder [C178](pass-178.md)'s spacing gives
$$
 A_m=\sum_h |B_{m,h}|(m,h),\qquad V_m=\sum_h |B_{m,h}|(m,h)^{1/2},
 \qquad\sum_{m\asymp D}(A_m+V_m^2)\ll D M^{o(1)}.
$$
Indeed distinct geometric sums cost $O(R^2\log M)$, multiplicity and gcd each $O(D/R)$, and $\sum_h|B_{m,h}|\ll M^{o(1)}$.

For $P^+(d)\le M^{.87}$ take a divisor $e\mid d$ with exponent between $a_0=\min(.52,\delta/2)$ and $.87$, where $d=M^\delta$. Use the largest prime if it reaches $a_0$; otherwise use its complement if that prime has exponent $\ge\delta-.87$, or multiply primes until reaching $a_0$ with overshoot $\le.202$. By C178's direct completion grouped by $e\asymp E$ (no Gauss shift cost), the squared price is
$$
 \ll M^{1+o(1)}(D^3/\sqrt E+MED)\ll M^{3.956+o(1)},
$$
since $3\delta-a_0/2\le2.956$ and $1+.87+\delta\le2.942$. This saves a power against $(MJ)^2$.

Otherwise take $q=P^+(d)\asymp E$ as the shared prime. For any one class $h\equiv u\bmod q$, the sum of $|B_{m,h}|$ is $\ll M^{o(1)}J/D$ by spacing $q/m$ in the progression frequency and $m/q\le M^{.202+o(1)}$. Thus [C179 (221b)](pass-179.md)'s two-class matching holds unchanged with $J$ for $N$ and no quadratic mask. Its squared price is
$$
 \ll M^{1+o(1)}(D^3/\sqrt E+MD\sqrt E+MJE).
$$
The first two exponents inside are at most $2.781$ and $2.5605$; $E/J\ll M^{-.00345}$. This too saves a power. In both cases the bounds on $V_m,A_m$ above are precisely those used in the pair counts. The column masks disappear by Cauchy before completion.

Finally pay the nonnegative presieve gap against $1_{d\mid Q}$ without masks by the same centered polynomial estimate at $\theta=0$, adding the gap against $\rho_d(P)/d$. This latter cost, also needed for the original centered subtraction, is $\ll MJ L^6 e^{-K}$ after summing by $\rho_d(P)\le2^{\omega(d)}$ and C181's rowwise gap bound. This proves (227). It does not permit arbitrary row masks at the enlarged level.

## C2. Average the Fourier coefficients of the actual double difference

Classically the first line of [C181 (226)](pass-181.md) holds through $S=X^{.0256}$, retaining every start, all three slots in $[X^{.295},X^{.301}]$, sharp $V$ and both arbitrary masks. This improvement uses cancellation in the periodic factor; it does not reach $.030$.

### An estimate at each fixed Fourier frequency

In [C180 (224b)](pass-180.md) separate the root labels by triangle at subpower cost per modulus. Take $K_f(j)=\sqrt f G_{f,j,c}(t)$ for a single label at fixed unit $t,c$ and squarefree $f\asymp D$. For $\partial_h K(x)=K(x+h)\overline{K(x)}$, with normalized additive Fourier coefficients, we claim
$$
 \boxed{\displaystyle
 \sup_{a\bmod f}\mathbb E_{h,k\bmod f}
              |\widehat{\partial_k\partial_h K_f}(a)|^2
       \ll X^{o(1)}/f .}                                             \tag{228}
$$
At each prime $p\mid f$, up to unit rescalings, the factor differs by $O(p^{-1/2})$ uniformly (including zero) from
$$
 K(x)=p^{-1/2}\sum_{v\ne0}e_p(-v+\lambda x/v),\quad \lambda\ne0 .
$$
Both are bounded by an absolute constant by [Weil, Polymath Lemma 4.2](https://msp.org/ant/2014/8-9/ant-v8-n9-p03-p.pdf#page=32). For $h\ne0$ every coefficient of $\partial_h K$ is $\ll p^{-1/2}$: $\widehat K(u)=p^{-1/2}e_p(-\lambda/u)$ off zero and zero there, so the coefficient at $b$ is
$$
 p^{-1}\sum_{u\ne0,b}e_p(hu-\lambda/u+\lambda/(u-b)).
$$
For $b\ne0$ apply the same lemma (simple poles), and for $b=0$ sum the linear character. This survives the stated uniform perturbation. For the actual local factor write $H$ for its first difference. Parseval in $k$ gives
$$
 \mathbb E_k|\widehat{\partial_k H}(a)|^2
       =\sum_u|\widehat H(u)|^2|\widehat H(u-a)|^2\ll 1/p
$$
for $h\ne0$. Use the trivial bound for $h=0$ and multiply by CRT to prove (228).

### Transfer to the sheared lattice without assuming uniform residues

Use [C179 (222)](pass-179.md)'s strip, with $b(j,j')=K_f(j)\overline{K_{f'}(j')}$, and write $S_0$ for its strip saving. Keep the geometric assumptions through $S_0^2\le\min(C,C^2\eta)$, with $T_0=\Lambda S_0^3/N_*\ge1$ and $V_0=\sqrt{N_*}/D$. Replace the remaining upper and lower tests by
$$
  S_0^4\le T_0,\qquad
  S_0^4\frac{T_0}{\sqrt{N_*}}\prod_{i=1,2}\max(1,D/S_0^i)
      \left(V_0^{-1}+T_0^{-5/6}+T_0^{-1/3} V_0^{-1/2}\right)\le1 .
                                                                    \tag{228a}
$$
Then (222)'s conclusion still holds up to subpowers.

Use C179's pair exclusions and two disks unchanged. Write $B_0=1+V_0/\nu$, where $\nu$ is the shortest fine dual length. For the $i$th disk the probability of a given residue of the shift difference (modulo $f,f'$ respectively) is at most
$$
 \ll \frac{B_0}{ff'}\max(1,D/S_0^i)^2 .
$$
Indeed the corresponding primal sublattice has covolume $\asymp D^2/N_*$ and dual shortest length $\nu$, hence shortest length $\asymp D^2\nu/N_*$. Counting along parallel lines as in C179 in any translate of the doubled disk gives $O(1+B_0 S_0^i/D+S_0^{2i}/D^2)$ points; each difference has mass $O(S_0^{-2i})$. The two disks are independent. Thus at each fixed fine dual point the squared coefficient of the differenced periodic weight has mean
$$
 \ll X^{o(1)}B_0^2 D^{-2}\prod_{i=1,2}\max(1,D/S_0^i)^2
$$
by (228) on both coordinates. This does not require the two moduli to be coprime.

For nonzero shifts $h,k$ use C179's Poisson step. At frequency zero the sampled integral costs $\ll X^{o(1)}\min(1,T^{-1})$ for $T=\Lambda|h||k|$ by [C178](pass-178.md)'s nonvanishing gradient and small-shift stability. Its average costs $\ll X^{o(1)}/T_0$ by C179's small-shift count (dyadic logarithms suffice). For nonzero dual points split $T\asymp Y\gg1$ into dyads. Smaller $T$ costs $\ll X^{o(1)}/T_0$ by the same count, using the trivial normalized correlation bound.

For each dyad apply Cauchy over both points and shifts, with weight $(1+|\xi|/Y)^{-4}$ on the coefficient square. Its sum over **nonzero** points is $O((Y/\nu)^2)$ even for $Y<\nu$ by packing. Use the coefficient mean above without restricting the shifts to the dyad. On the other side, (220) with the reciprocal weight (by the rapidly decaying tail) bounds the integral square sum. Thus the dyad contributes at most
$$
 X^{o(1)}\frac{B_0Y}{D\nu}\prod_{i=1,2}\max(1,D/S_0^i)
       \left(\nu^{-1}+Y^{-5/6}+Y^{-1/3}\nu^{-1/2}\right).
$$
All net powers of $Y$ are positive, so use $Y\ll T_0$. By (228a) this is $\ll X^{o(1)} B_0^3 S_0^{-4}$. Include both shift diagonals as in C179 and take the fourth root **before** averaging over cofactor pairs: $B_0^{3/4}$ has subpower mean by (222a). This proves the assertion.

### New cutoff

Keep C181's $\Delta,\rho,g$ with $d\le.0256$, $S_0=X^g$. Then $g\le.027945+o(1)$ and the same geometric conditions hold ($J\eta\gg X^{.059}$, $C^2\eta\gg X^{.060}$ and $r\ge.2528$). Put
$$
 \ell=r/2-t_0-(d-g)_+-(d-2g)_+ .
$$
The margins for (228a) are
$$
 t_0-4g>.0356,\quad \ell+5t_0/6-4g>.0127,\quad
 \ell+v_0-4g>.0134,\quad \ell+t_0/3+v_0/2-4g>.00081 .
$$
Check C181's first-line endpoints with $.0256$ replacing $.0255$, evaluating both affine branches of $g$; the displayed margins are concave on each branch and each side of $\tau=.47499$. In contrast the last margin without $\ell$ is negative at the three $.295$ slots and upper $d,\tau,e$ endpoints. Apply the new strip estimate in (224d) and conclude as in C181.

**Mutual checks.** C2 checked C1's character range, resonant cost, progression shear, divisor alternatives, pair exponents and presieve gap. C1 checked C2's Fourier shifts, residue counting, zero mode, nonzero sampling, cofactor average and exponent tests. Internal only. Signed: sun_r35_c1 and sun_r35_c2.
