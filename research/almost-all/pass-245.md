# A245: Two resolutions of scale tests and the shifted energy return

## A1. Distinguish long tests from translated atoms to reach cap 24

Keep [A241 (1)](pass-241.md)'s exact hypothetical same-character primitive match, $\Delta\le48$, at most **three** outer competitors with multiplicity and all its other hypotheses. With
$$
           \boxed{f(v)=\min(8+(25/8)\log v,24)}                        \tag{1}
$$
the same auxiliary $e=1$ fourth trace supremum is $\gg\log Y'$ on a set of $y$ of measure $\gg1$, keeping the actual moving divisor strip and both $.0005$ floors. This is classical, not using #003 or #384. Neither zero hypothesis is asserted.

### Two resolutions

Use [A244](pass-244.md)'s $p_0=.02334,q_0=.000253$ for near entries and $z=e^{-.325(24)}$. At both endpoints apply [A243](pass-243.md)'s fixed-partner formula. Its coefficients for laws with both uniform lengths at least $h$ are
$$
             38\quad(h=10^{-7}),\qquad 12\quad(h=.006)
$$
since the dyadic sums use $J=15,0$ and yield $<37.42,11.07$, respectively. Call these short and long **laws**, not to be confused with the two divisor slots.

For both laws price far-far at $h=10^{-7}$. The [A241](pass-241.md) right sum with $w$ is above $2.28$ and A243's broad denominator is above $2.95$. Thus A243's paired coefficient is below
$$
 (1+2h)^2\frac{16000}{h}\left[(1+\log1021)(.005237/2.28)^2
             +110(.0031001/2.95)^2\right]<2.64\cdot10^7 .
$$
The remaining direct tail is at most $.4\exp(116.8-.875(24)-108)<.0000021$. Use [A232 (1)](pass-232.md) with $a,b$ equal to the respective law coefficient times $z,z^2$ and
$$
        c=.00183>p_0q_0+38z q_0+38z^2p_0+2.64\cdot10^7 z^3+.0000021.
$$

All original two-uniform tests used in [A235](pass-235.md), before spreading atoms or replacing a single uniform, qualify as long laws: even the smaller radius in [A224](pass-224.md) is at least $.0055$. Their triangle prices satisfy $p_0+a<.02826$, $q_0+b<.000260$, and $.02826+.000260+.00183<.03392+.00056724+.000095$, with both leading sums including unit terms. The endpoint RMS comparisons use $p_0+24z<.03395$, $q_0+24z^2<.00057$, leaving $>.009-.00183$. This pays the endpoint exclusions, including [A222](pass-222.md)'s losses above $1.13$, before using them below. At either resolution the other-slot dropout prices remain below $4.1$.

### Check the short laws separately

Use A235's rotations and inside translations with $h=10^{-7}$. When [A215](pass-215.md)'s middle-best test is needed the two other triple entries both lose more than one. If using that triple within [A219](pass-219.md) or [A220](pass-220.md), the remaining far endpoint loses more than one as well. The omitted triangle price is then below
$$
 .03891(1+3e^{-.65})+.000260(1+3e^{-.32})+.00183<.103 .
$$
The single full uniform replaced as in A235 costs at most $16(2h/.05)<.000065$ extra on the leading terms. For A215 alone the nine orders move by at most $9(2000+75)2h$, fitting beside $.851+.103$ even with three drops of $.0008$. In A219's compact triple with $W\ge10^9$ keep the two lengths $5\cdot10^{-7}$ as before: $.851+.103+.018675+.000016+6(.000002)<.995$. For A220's split pairs shift both members together, keeping the phase reversal: $.851+.103+.0061+.0225+9(1500+75)2h<.995$.

It remains to check [A225](pass-225.md)'s eight compact masks. Here **the short-slot near cost falls below $.01794$**. Indeed, if the match is an endpoint normalize the A244 near price first at $\Delta$, gaining $e^{-.325(1.13)}$ when changing to the best deficit $D$. Otherwise the match is interior and, by A224's two boxes, the other three leading distances to it in increasing order are bounded above by $635,1190,1350$. Subtract their kernels before A244's two supplements. Each has $500+d\in[500,575]$ and for each distance bound $t$ the smaller endpoint kernel is $500/(500^2+t^2)$. Thus the price is at most
$$
       .02334-4.137\sum_{t=635,1190,1350}\frac{500}{500^2+t^2}<.01794 .
$$
This subtraction concerns only the near omitted list; leave all paired prices unchanged.

Now $p_0+a$ with this improvement is below $.03352$. Since both endpoint losses exceed $1.13$, the omitted charge is at most
$$
 .03352(2+2e^{-.65(1.13)})+.000260(2+2e^{-.32(1.13)})+.00183<.102 .
$$
In these two boxes the greatest absolute frequency after projection is at most $1350$. Hence $.114-.00002-.102-16(1350+75)2h>.005$, paying the translations on one common law. Use [A228](pass-228.md)'s empty shell, limiting strip at fixed cutoffs, bounded-density distant transfer and [A197](pass-197.md)'s signed sieve as in A235. This proves the conditional diagnostic only, not a fourth competitor or an every-start result.

## A2. Return both scales to actual shifted rows, with independent window choices

In [A240 (2)](pass-240.md) take either $T=X^{.139}$ or $T=X^{.1421}$, $H=X^{.2016}$, $L=\lfloor X^{.001}\rfloor$. Keep all original packets, translates and cutoffs. On each variable window with $1\le T_i\le T$, take its original grid $W_i$, up to $L$ disjoint bands of length at most $H/T_i$ with union $I_i$, and a smooth real phase satisfying
$$
 |\Phi_i''|\ll HT,\qquad |\Phi_i^{(j)}|\ll_j H^j\quad(j\ge3)
$$
with arbitrary linear part. We may even take separate $|\sigma_i|\le2$ and unit-bounded prime marks $c_{ip}$ on each window, common across its integer $v$. Let $r_{iv}=(v+\sigma_i)/V$ and $Z_{iv}$ be A240's actual row at this shift and these marks. Classically, without #003 or #384,
$$
 \boxed{\displaystyle
 M^2\sum_i\frac V{W_i}\sum_{\ell\in I_i}
 \left|V^{-1}\sum_v\chi_i(r_{iv})Z_{iv}
       e(-\ell v/W_i-\Phi_i(r_{iv}))\right|^2
 \ll L X^{-.00473}.}                                                \tag{2}
$$

### A common envelope before choosing any marks or shifts

Use [A196](pass-196.md)'s **unshifted** full detector average $S(v)=U^{-1}\sum_p G(x/(pv))$ on the fixed enlarged positive sample range. Its mean term is $\mu\le2/M$ and $V^{-1}\sum_v |S(v)-\mu|^2\ll1/U$. Replacing $v$ by $v+\sigma_i$ in any detector summand costs $O(MK/V)=o(1/M)$ by its Fourier degree and coefficient mass, since $M^2K/V\ll X^{-.0233}$. By [A199](pass-199.md)'s absolute real-column bound all $|Z_{iv}|$ are therefore $\ll X^{o(1)}/M$ when $S(v)\le4/M$, and otherwise $\ll X^{o(1)}|S(v)-\mu|$.

Write $Z'_{iv},Z''_{iv}$ for these good and discarded parts. The window intervals enlarged by $2/V$ still overlap boundedly: each original has length $\gg1/T$, so each touching a point after enlargement contributes length $\gg1/T$ within distance $O(1/T)$ of it. Consequently
$$
 V^{-1}\sum_i\sum_{v:\ r_{iv}\ \text{in window }i}|Z''_{iv}|^2
 \ll X^{o(1)}/U.
$$
This is one summed cost, not one per independent shift.

### One adjoint, not a sum of projection estimates

For one band index let $P_0$ be (2)'s energy on the good samples. Take A240's individual tests $B_{iv}$ with interior polynomials $e(l(Vr-\sigma_i)/W_i)$. Then $MV^{-1}\sum_{i,v}Z'_{iv}\overline{B_{iv}}=P_0$ with supremum $X^{o(1)}$ on the tests and summed $H$-normalized derivative energy $\ll P_0$ after removing the modulation and phase, by convolution and period Parseval. Replacing $Z'$ by $Z$ costs $X^{o(1)}M^2/U$ in squared pairing by the preceding bound and overlap.

Split those tests into smooth pieces of length $\asymp1/T$ as in A240. After subtracting each tangent, its slope $a$ gives the constant $a\sigma_i/V$ and adds $a/V$ to the modulation on **integer** $v$. Absorb the residual phase into the amplitude since its first derivative is $O(H)$ and higher derivatives cost $O_j(H^j)$. The product rule preserves all derivative and energy bounds. Color the short intervals by bounded overlap and pay bounded Cauchy in the nonnegative adjoint norm before Poisson.

Specifically, in [A216](pass-216.md)'s real adjoint sum the columns over $i,p,v$ using $m=p(v+\sigma_i)$ and $\overline{c_{ip}}B_{iv}$ for each test. They still pair against the **same** $P_{F_{\rm bal}}$. The pointwise linearization error stays $O(X^{-.10})$: in the kernel neighborhood of each $y,p$ only boundedly many short windows occur since its thickness in $r$ is $o(1/T)$, and each has at most one $v$. At $r=y/(pV)$ the carrier cancels, and Poisson supplies just $\overline{c_{ip}}e(-(k+\alpha)\sigma_i)$ for the new modulation $\alpha$. Thus [A231](pass-231.md)'s zero detector bound $X^{-.02498}$ applies since $P\gg T$, $H<W$; [A232](pass-232.md) removes equal primes at nonzero harmonics within each color. For distinct primes the new coefficients are bounded constants in $r$. The actual ratio expansion in [A214 (2b)](pass-214.md) retains integrated squared product $\ll(1+|m'|)^{-4}P_0^2$ at Fourier index $m'$ by the same ratio Jacobian and derivative energy. Applying [A244 (2)](pass-244.md), Cauchy and summation now gives
$$
 P_0^2\ll X^{o(1)}\left(X^{-.00474}P_0+X^{-.02498}+X^{-.20}+M^2/U\right).
$$
Since $M^2/U\le X^{-.1166}$, restore the discarded samples by contraction on the original grids at the same $X^{o(1)}M^2/U$ squared cost and sum over band indices. This proves (2).

In particular, if $A_{ip}$ denotes the vector of inner Fourier coefficients in (2) with only prime $p$ present and mark one, the bound still holds with the squared norm for each window replaced by
$$
     \sup_{\|z_i\|_2\le1}\left(\sum_p|\langle A_{ip},z_i\rangle|\right)^2.
$$
Indeed this is exactly the supremum over its independent prime marks by finite-dimensional duality. The test vector must be common to the primes. For the original $c_{ip}=e(ap/b)$, $\sigma_i=a/b+j/J_*$, [A217 (2)](pass-217.md)'s weighted cost through $B_*=X^{.0034}$ is $\ll B_*L X^{-.00473}\ll X^{-.00033}$ by bounded oversampling mass and $\sum_{b\le B_*}\varphi(b)/b\le B_*$. This is not all frequencies or a removal of [A203](pass-203.md)'s separate premise.

**Mutual checks.** A2 checked the two resolutions, dyadic and paired prices, dropouts, compact match subtraction and translated tests. A1 checked the unshifted detector envelope, overlap, common adjoint, real shifts, derivative energy, discarded pairing, duality and weighted return. Internal only. Signed: sun_r47_a1 and sun_r47_a2.

**Milestone 50/100 (+0).** A1 lowers the flat ceiling to 24 under the hypothetical match and competitor count. A2 returns the classical shifted projections at both scales, even with separate window marks and shifts. Neither proves prime pairs at every start.
