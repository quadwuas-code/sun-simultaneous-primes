# A181: A classical small-conductor band and sampling actual inverse twists

## A1. A classical small-conductor band, including low real zeros

Use [Council 180](handoff-180.md)'s exact A1 test: $L=\log Y$, the signed [A155](pass-155.md) input, all reduced numerators in
$$
   Y^{.325}<q\le Y^{1/3}\exp(-L^{.01}),\qquad |\xi-a/q|\le Y^{-.988},
$$
the sharp box, [A140](pass-140.md)'s dyads and both $.0005$ norm floors. For every fixed $J>0$ there is $\kappa_J>0$ such that on the projection to **any list** of primitive ordinary characters of conductors
$$
  1\le c\le\exp(\kappa_J L/\log L)
   \qquad\text{we have}\qquad
  \boxed{\sup_D\mathcal T_D\ll_J L^{-J}.} \tag{1}
$$
Thus $c\le\exp(L/(\log L)^2)$ works to every logarithmic order. No #003 or #384. We also pay low Mellin heights of the other $c<Y^{.063}$, not all their high waves.

### Put the absolute height integral inside the ordinary-character sum

Apply [A164](pass-164.md)'s sparse reduction and bad lift deletion to the original input. Smooth the remaining projected inputs as in [A174](pass-174.md), now at relative width $L^{-M}$, with fixed $M>100(J+1)$. Orthogonality, sharp-box injectivity and [A165](pass-165.md)'s bounded Gaussian multiplicity pay normalized Hilbert-Schmidt error $O(L^{-M/2})$ plus a power saving. Apply [A161](pass-161.md) once to impose both unit cuts, before any further splitting. The actual entries then use A174 (1a) with the unit masks. In the common-height representation of [A177](pass-177.md), write
$$
 C_{e,\chi}(s)=\int_{|t|\le Y^{.0124}} U_{e,\chi}(t)
           (K_V*g_t)(s)\,dt+O(Y^{-10}),\qquad
 g_t(v)=v\psi(v)v^{it},\quad V=Y^{.012},
$$
allowing the opposite sign convention for $t$. Here $\psi$ is the smoothed product cutoff; $U$ includes the harmonic slot products, bounded coefficients and scale phases. In particular with $U_\chi(t)=\sup_{e\le Y^{1/3}}|U_{e,\chi}(t)|$,
$$
      \sum_{\chi,\ c<Y^{.063}}\int U_\chi(t)\,dt
          \ll_M L^{-1}(\log L)^{24}.                               \tag{1a}
$$
Indeed take the sum over the bounded lists of boxes with lower exponent sum $b>.654$ before integrating, exactly as in A177. The extra zeta pole is included as in [A180](pass-180.md); [A176](pass-176.md)'s second kernel exponent $210$ can be replaced by $2M+20$, still costing only $O_M(\log L)$ in kernel integral. The Mellin tail bound is unchanged since every fixed power of $L$ is below the height margin.

The contribution of any deleted height set of total weight $W=\sum_\chi\int_{\rm deleted}U_\chi(t)\,dt$ is pointwise
$$
 \ll L^C W \,\tau(P)^C + O(Y^{-8})
$$
on the box. Here and below $\tau$ is the integer divisor function. Indeed $\|K_V*g_t\|_\infty\ll L$ there by absolute integration, $c/\varphi(c)\ll L$, and
$\sum_{r\le Y^{1/3}}\tau(r)(r,P)/\varphi(r)\ll L^C\tau(P)^C$
by opening the gcd and A165's divisor moments. Thus the normalized Hilbert-Schmidt price is $\ll L^C W+O(Y^{-7})$ by the same moments, injectivity and bounded multiplicity. This also gives a polylogarithmic bound for any retained part.

### Delete large heights only at the small conductors

At $c\le \exp(\kappa L/\log L)$ and $10\le|\gamma|\le Y^{.0125}$, [Khale, Theorem 1.1 and (1.1)](https://arxiv.org/pdf/2210.06457#page=1) give $L(1-\beta)\ge (\log L)/(12\kappa)$ for large $Y$, including zeta. There is no primitive character of conductor two. In A176 at $u=.063$, $H=.1385$, take $m_i=b/a_i$ as in A177. With $j=\lfloor L(1-\beta)\rfloor$ we have $m_i a_i-2.5H>.30$. Thus on these large ordinates each slot's $m_i$-moment saves an extra $O_M(L^{-.20/(12\kappa)})$ by its geometric bin sum, including polynomial factors in $j$ (the loss $L^{13}$ arises only at $j\gg L$). Repeated slots and the size errors already save powers of $Y$.

Do **not** discard low zeros, real or otherwise. For $|t|>L^B$ with fixed $B>2M+30$ their kernels, and the pole's, have an extra factor $\ll L^{2M+20-B}$ against $(1+|L(\gamma+t)|)^{-1}$; using the square-decay kernel on this tail gives this saving also in its integral and in its short-interval sum. Hence by choosing $\kappa$ small and $B$ large in terms of $J,M$, Holder as in (1a) gives any prescribed fixed log saving in $W$ on $|t|>L^B$ at these conductors. This pays the deletion just described.

### Retain the conductor saving while tracking logarithms

More generally take **any** $c<Y^{.063}$ and retain $|t|\le L^B c^{.18}$. This is $\le Y^{.0114}$ for large $Y$, so $K_V*g_t$ may be replaced by $g_t$ at negligible cost by the nonstationary Fourier tail, as in A165. Taper the physical box at width $L^{-N}$ for fixed sufficiently large $N$. Its normalized squared boundary cost is $\ll L^{C-N/2}$ by (1a), the pointwise divisor estimate, Cauchy and A165's boundary count. In the separated Fourier series of A165 (1d), the radial derivative scale after removing $e^{2it\lambda}$ is now $O(L^{M+N})$ (the phase correction costs $O(|t|/\sqrt Y)$); the angular scale is $O(L^{M+N}(1+|t|))$. The coefficient sum is $\ll L^{M+N}(1+|t|)^{1/2}$.

In a clipped dyad $q=cr\asymp Q$, the normalized wave scalar at fixed $t$ is bounded by $L^C\tau(r)U_\chi(t)/\sqrt r$ by A174 (1a) and [A160](pass-160.md)'s unit normalization. Use the **first** price of [A179 (1b)](pass-179.md), hence $B_{\rm short}\ll Y^{.0315}(1/Q+1/S)\ll Y^{-.088}$, and
$$
 Z\ll Y^{-1/12}+c^{-1/5}\exp(-3 L^{.01}/2).
$$
The resulting normalized operator price before the Fourier series is
$$
 \ll L^C\tau(c)^C U_\chi(t)
        \left(Y^{-.04}+c^{-1/10}\exp(-3 L^{.01}/4)\right).
$$
Indeed all local factors, counts of restriction groups, inactive $d_1$ choices and divisors in [A163](pass-163.md)'s line count cost at most fixed powers of $\tau(c)\tau(r)$; keep the latter inside the squared scalar sum. The short second moment has absolute constant. Shortest-length dyads cost $O(L)$; sum over $d_2$ by Cauchy with $\sum d_2^{-1}\ll L$ and at most $\tau(r)$ occurrences. A165's reciprocal divisor moments now suffice. No short fourth moment or unspecified $Y^{o(1)}$ loss is used in this estimate.

Finally $\tau(c)^C\ll c^{.005}$ and the angular cost contributes at most $L^{O(1)}c^{.09}$. Thus both terms save every log power after summing (1a) and the $O(L)$ dyads. Interpolate with the polylogarithmic Hilbert-Schmidt bound, restore errors and the $L^2$ normalization. This proves (1) and the stated low-height reduction. It leaves possible large ordinates of the intermediate conductors.

## A2. Sample short shift windows in the actual twist

Classically, for every [A169](pass-169.md) packet at the **same** $x$ and carrier, [A174](pass-174.md)'s full divisor class satisfies
$$
 \boxed{\displaystyle Q_G(C_T)\ll X^{-.0004}/M,\qquad T=X^{.262+.50\epsilon}.} \tag{2}
$$
This meets the assigned deletion test. It does not bound the remaining signed square. The saving beyond the paired-tuple limit in [handoff 180](handoff-180.md) comes from the actual inverse residues, not an improved absolute grid count.

By [A180](pass-180.md) it suffices to treat divisor blocks $X^{.515}\le P=N_1N_2\le X^{.524+\epsilon}$, allowing $0<h\le DX^{.00001}$. Indeed the lower ranges at $P\ge X^{.462}$ use [A177](pass-177.md) through A180 by product size, and below this [A172](pass-172.md)'s smaller-divisor term costs at most $X^{.00001+o(1)}T\sqrt{KM}/B$. Put $d=gc$, $d'=gb$, $(c,b)=1$, $d\mid n$, $d'\mid n+h$, $g\mid h$. Use [A177 (2a)](pass-177.md)'s $R'=P/g$, $s=\ell/R'$, $\ell=[d,d']$, $r=h/D$, $F=KJ'$, $N=FR'/B$ and denote its sum by $S(s,r,\alpha)$, renaming its detector ratio to avoid $b$. Crucially
$$
             \alpha_h=\pm(h/g)\bar c/b\pmod1,
$$
where $\bar c$ is inverse modulo $b$; this follows by solving the two congruences in $n$. The stationary errors of A177 remain negligible: $N\le X^{.219}$ and the largest per-term phase correction is $O(X^{.062}/F)$ besides the extracted prefactors. We have $R'\ge X^{.4599}$ and $F/N^{5/3}\ge X^{.01-\epsilon}$, a power margin for each fixed $0<\epsilon<.01$.

### Exceptional inverse residues

Take $H_0=X^{.024}$. For $g\le X^{.022}$ exclude pairs with $\|v\bar c/b\|\le 2/N$ for some $1\le v\le 2H_0/g$. At fixed $b,v$ there are $O(b/N)$ such reduced classes of $c$: the nonzero grid multiples of $(v,b)/b$ have multiplicity at most $(v,b)$, and $v<b$ since $N_2\gg X^{.248}$. Thus among the $O(P/g^2)$ pairs the excluded count is
$$
 \ll (P/g^2)(1+N_2/N_1)H_0/N\ll (P/g^2) X^{-.09},
$$
since $N_i\ll X^{.267}$, $N_i\gg X^{.248}$ and $N\ge X^{.133}$. Even before Poisson these pairs cost $\ll X^{-.089+o(1)}$ in total: per shift count $O(B/\ell)$ terms trivially with detector bounded by one, divide by $BD$, and sum $O(D X^{.00001}/g)$ shifts and the convergent $g^{-2}$ weights. One can do this per detector block, whose absolute coefficient sum is also bounded.

### Rectangles before taking the fourth moment

For each remaining pair the rectangles centered at $(h/D,\alpha_h)$ of half-widths $H_0/(2D),1/(2N)$ are disjoint up to boundaries. Hence
$$
 \frac gD\sum_h |S(s,h/D,\alpha_h)|^4
 \ll \frac{gN}{H_0}\sum_{i,j=0}^1\iint
 \left|((H_0/D)\partial_r)^i(N^{-1}\partial_\alpha)^j
 S(s,r,\alpha)\right|^4\,dr\,d\alpha .
$$
Use the fundamental theorem and Holder on each rescaled interval in turn, then sum the rectangles in $\mathbb R\times(\mathbb R/\mathbb Z)$. The differentiated amplitudes have the same bounds as A177: $H_0/D\ll1$, $H_0\xi/B=o(1)$, $k/N\asymp1$. The phase is unchanged. Thus the supremum price $N$ has become $gN/H_0$ in fourth powers, with **continuous** $r$ still available.

Average over $\ell$ using its divisor multiplicity and Holder as in A177 (the enlarged shifts cost at most $X^{.00001}$). Poisson only in $\ell$ now suffices, since $F=o(R')$ with power margin. Substitute $r=r'\sqrt{s}$ before integration by parts, exactly as there. The $\alpha$ integral keeps the additive equality, and [A180 (2a)](pass-180.md) therefore gives the price
$$
 \ll \frac{X^{.00001+o(1)}J'}{g M\sqrt F}
       (g/H_0)^{1/4} N^{3/4}\big(N^{-1/8}+(J')^{-1/2}\big).
$$
For $g>X^{.022}$ instead fix $h$ as in A180, since $F/N^{5/3}\ge X^{.036}$ beats the carrier derivative $O(X^{.031})$. Per $g\mid h$ use the old price without $1/g$ or $(g/H_0)^{1/4}$, gaining at least $g^{-5/8}\le X^{-.01375}$ from $N$ compared with the $g=1$ scales. Sum divisors of $h$ before averaging in this case.

Summing the small-gcd costs and detector dyads gives, including the enlarged range,
$$
 \ll X^{.00001+o(1)} H_0^{-1/4}
   \big((KM)^{1/8}(P/B)^{5/8}+(KM)^{1/4}(P/B)^{3/4} M^{-1/2}\big).
$$
The two exponents are at most $-.056615+.50\epsilon$ and $-.05674+\epsilon$ before $o(1)$. This proves (2) since the lower blocks were already paid and $B/T^2\ge X^{.146}$ suffices for A174's constant square. By [A176](pass-176.md)'s rough replacement this permits $X^{.2615+.50\epsilon}$ in the actual signed unmarked convolution with error $o(\delta e^{-9\lambda})$ in $Q_G$. No #384 premise or LPZ estimate was used.

**Mutual checks.** A2 checked the low real zeros, harmonic slot tail, unit comparison, divisor losses and separated heights. A1 checked the exceptional inverse residues, disjoint sampling rectangles, stationary margins, fourth-power normalization and cutoff exponents. Signed: sun_r35_a1 and sun_r35_a2.

**Milestone 50/100 (+0).** A1 narrows the conductor and height gap; A2 meets the assigned deletion diagnostic, not the remaining signed square. Neither result proves a pair at every start.
