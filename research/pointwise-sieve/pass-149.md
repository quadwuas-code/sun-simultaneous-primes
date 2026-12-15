# B149: All variable cutoffs in one model and pooled signed factorization

**R28. Team B 45/100 (+0).** The matched-list diagnostic is solved, but not the arithmetic far upper. A signed truncated law on pooled short hits reaches down to the primorial floor, not individual rows. The close-zero application would be vacuous with the extra nonvanishing input discussed below.

## B1. The same parent passes every mixed test at every cutoff

**Model result.** There are two probability laws with exactly [B144](pass-144.md)'s complete visible law, both satisfying **all** [B143](pass-143.md)'s upper constraints at all measurable residual floors $v\ge.06$ on their six-factor slices. Their limiting far bills with the original product tests lie on opposite sides of $.072$: one below $.052$, one above $.07280$. In particular neither signed tests of the full visible list nor these upper constraints together determine the threshold. This solves the diagnostic in [handoff 145](handoff-145.md), **not** the arithmetic inequality.

Use [B148](pass-148.md)'s new parent for the high bill. For the other law simply drop both overrides there. This deletes their six-lists, creating no new ones; its remaining six-lists are a submeasure of the original harmonic parent's six-lists, so [B144](pass-144.md) gives the low bill. Both laws preserve every visible coordinate. By monotonicity only the high parent needs checking.

### The mixed kernels

By B148 only a single hidden mark $x=.5+p$ with $r$ visible marks of sum $.5-d$ remains. Here $0<p<d\le.5$. Divide the harmonic projection density by its cap $.12/(v(d-p))$, calling the three-visible, four-visible and five-visible ratios $T_3,T_4,T_5$ respectively. A fully visible list cannot contribute. It is enough to bound the sum by one for every $v$ at almost every marked tuple. Write $F_i(v,u)$ for [B145](pass-145.md)'s visible convolutions at lower cutoff $v$, zero outside support. For $u\le2$,
$$
       v F_i(v,u)\le M_i,\qquad
       (M_1,\ldots,M_5)=(1,.2832,.1764,.0828,.0318).
$$
Indeed scale by $.06/v$ and enlarge the upper cutoff to $.5$; use B145's integer maxima times $.06$.

Repeat B145's projection by integrating over the excess $S$ of the hidden sum above its minimum. Before multiplying by $v(d-p)/.12$ the three bounds are
$$
 \begin{aligned}
 &.48 x\int_{120p/79}^{120p}
   F_{3-r}(v,d-S)\frac{dS}{S(1+1.02S)},\\
 &1.254 x\int_{p/.6}^{p/.4} F_{4-r}(v,.5+d-S)\frac{dS}{S},\\
 &.11 F_{5-r}(v,1+d-p).
 \end{aligned}                                                       \tag{5}
$$
Use zero for negative orders, the point mass at zero at order zero. The first line can always retain $S\le.29$ and (4) on every visible entry; for a restriction on unmarked entries implement it inside the convolution. The constants use $3(.104)/.65$ and $2(.1254)/.2$; the last is the cost of the forced singleton. Since $x(d-p)\le d/2$, for positive indices coarse bounds are
$$
 T_3\le 2d M_{3-r}\log79,\qquad
 T_4\le .509 d M_{4-r}/.24,\qquad
 T_5\le .11 d M_{5-r}/.12 .                                         \tag{6}
$$
Here $1.254\log(1.5)<.509$. These give a total below $.874$ for $r=0$. For $r\ge4$ no stratum contributes: four marked visible entries conflict with the required total $>.503$ for the four-visible override, and the last line needs remaining visible sum $>1$.

At $r=3$, $T_5=0$ for the same sum reason. If $T_3=0$ use (6) for $T_4$ with $d\le.32$. Otherwise $d\le.29$, $z=p/d$ and
$$
              T_3\le 4x(1-z)v/(1+1.02d).
$$
For $z<.4$, $T_4=0$ since its remaining visible coordinate would require $S\ge d$. Use $v\le .5+d/2$ on contributing triples and $x(1-z)\le.5$. For $z\ge.4$ it suffices to take $v\le.5$ when $T_4$ contributes (otherwise the preceding triple bound works). Then $T_3\le.6$ for $.4\le z<.5$, and $\le.5$ for $z\ge.5$ by monotonicity of $x(1-z)$. The $T_4$ bound in (5) with $vF_1\le1$ gives respectively
$$
  T_4\le \frac{1.254(.5+.4d)(.6)d}{.12}\log(1.25)<.252,
  \qquad T_4\le\frac{.509(.5+.5d)(.5)d}{.12}<.398 .
$$
In the first range integrate only above $S=d$.

### One or two other marks: directed enclosures

It remains to consider $T_3>0$, since otherwise (6) suffices. Grid both $d,v$ in intervals of length $.001$ with endpoints multiples of $.001$; denote a cell by $[l,u]\times[f,g]$. The following formulas specify the complete finite checks. In each logarithm reduce arguments $\ge1$ to $[1,2]$ by powers of two and use [B141](pass-141.md)'s 16-term lower or upper rules also on $\log2$, reversing signs for reciprocals. Skip empty intervals.

**One visible mark.** Here $.12\le d\le.44$, $.06\le v\le d/2$. The larger of two unmarked visible entries is at least $(d-S)/2$, so (4) requires $S\ge .65(l/2)^3$. Subdivide
$$
             [.65(l/2)^3,\min(.29,u-2f)]
$$
by multiplying successively by $1.1$ and clipping the final endpoint. On a subinterval $[s,h]$ put $A=l-h$, $B=u-s$, $Y=\lceil1000(h/.65)^{1/3}\rceil/1000-s$ (use integer cubing). Both unmarked entries are at most $Y$ by (4). The pair harmonic density is $1/t$ times the positive part of $\log\min((t-v)/v,Y/(t-Y))$ for total $t$, omitting the second ratio when $Y\ge t$. Thus
$$
       T_3\le 2u\sum_{[s,h]}\frac{g\log(h/s)}{A(1+1.02s)}
             \left[\log\min(B/f-1,Y/(A-Y))\right]_+<.650 ,
$$
again omitting the second ratio at $Y\ge A$. The other two terms total below $.199$ by (6).

**Two visible marks.** Here $.06\le d\le.368$, $.06\le v\le d$ since the visible pair exceeds $.132$. Take $[p_0,p_1]=[0,.03]$ or $[.03,.368]$. By (4) the only remaining visible entry $d-S$ requires $S\ge.65d^3$. Put
$$
   a=\max(.65 l^3,120p_0/79),\quad b=\min(.29,u-f).
$$
For $b>a$, integrate $1/[S(l-S)(1+S)]$ on $[a,b]$ to give
$$
 T_3\le\frac{2ug}{l}
  \left(\log\frac ba+\frac{\log((l-a)/(l-b))-l\log((1+b)/(1+a))}{1+l}\right).
$$
In (6) take $d=u$ and replace $M_2,M_3$ respectively by their minima with
$$
 \frac{g\log(.5/c)}{.5+c},\quad c=l-p_1/.4;
 \qquad
 \frac{g\log^2(.5/e)}{3(.5+e)},\quad e=l-p_1 ,
$$
only when $c,e$ respectively are positive. Indeed the pair has total at least $.5+c$ and entries at most $.5$. For the triple of total at least $1+e$, integrate one entry from $e$ to $.5$ and use this pair estimate with $c=e$ on the other two, dividing by three. The resulting maxima for the sum of the three bounds are below $.964,.940$ respectively. This closes the mixed tests, including cutoff choices depending on all marks.

The result allows changes of the hidden order conditional on a complete visible list. It imposes no lower estimates on competing rows and no nonflat split profiles. The actual signed cofactor problem [B146 (1)](pass-146.md) is still open.

## B2. Signed factorization down to a primorial floor on pooled genuine hits

Use [B148 (B)](pass-148.md)'s domain, additionally $\prod_{p\le z}p\mid r$ for $z=L^{.107}$. Fix any legal $a,j\bmod r$ and any one allowed $I$. Write $\langle\cdot\rangle$ for the uniform average over **all pairs** $(n,k)$ with $n\in\mathcal A_a$, $k$ counted by $N_{I,r,j}(n)$. This is weighted by actual row sizes, not an assertion for each row. Keep either sign on each output. For $T=\exp(L^{.119})$ and any complex $|s_p|\le1$ at primes $p\le T$, $p\nmid r$, uniformly,
$$
 \boxed{\displaystyle
 \left\langle\prod_{\substack{p\le T,\ p\nmid r\\p\mid n-k}}s_p\right\rangle
      =\prod_{p\le T,\ p\nmid r}\left(1+\frac{s_p-1}{p}\right)+o(1).}       \tag{B}
$$
In contrast to [B145](pass-145.md), even the **low** free primes are factored in this pooled signed test. The parameters $1/p$ are for the pooled comparison, not exact individual-row probabilities. We use the internal short estimates; no conjectural distribution of the actual prime indicators is imposed.

### 1. Bilinear reduction

Take $P=a+j+ri$, $k=j+rt$, $Q=a+j^2+r(i+f(t))$, $f(t)=rt^2+(2j-1)t$, and $M=n-k=b+r(i-2t)$, $b=a-j$. Choose representatives $0\le a,j<r$. Write $J$ for the $K\sim |I|/r$ consecutive allowed $t$, and $F(i),G(l)$ for the actual prime indicators at these $P,Q$ coordinates with each output restricted to $(X,2X]$. The replacement of the original start endpoints costs $O((1+H^2/r)K)$ pairs. Put
$$
  W=\exp(L^u),\quad N_0=X/r,\quad
  \delta_1=\frac r{\varphi(r)L}B(X,a+j),\quad
  \delta_2=\frac r{\varphi(r)L}B(X,a+j^2).
$$
The denominator is $\asymp N_0 K\delta_1\delta_2$ by B148's brackets and local-product moments; $\delta_i^{\pm1}=W^{o(1)}$.

In $\sum_i F(i)\mathbb E_{t\in J}G(i+f(t))$ insert the tested product minus its stated constant. Truncate both expansions before order $m=\lceil C\log L\rceil$, $C$ sufficiently large. For the physical product with $S$ marked primes present the error is at most $2^m\binom Sm$ by Taylor along $1+\lambda(s_p-1)$, $0\le\lambda\le1$. The order-$m$ average over all $M\equiv b\bmod r$ is
$$
 \ll (2\sum_{p\le T}1/p)^m/m!+X^{-1+o(1)}
$$
by CRT, since $T^m=W^{o(1)}$. To pass to hits use B148's transposed upper, costing at most $L^{O(1)}$ after normalization. On its exceptional set or at the shell edges use the trivial $K$ incidences and $\binom Sm\le L^{O(m)}=W^{o(1)}$. The constant product has the same factorial estimate. Thus the errors after normalization are $o(1)$.

Use $\widehat G(\theta)=\sum_lG(l)e(-l\theta)$. Expand each retained pin $d\mid b+r(i-2t)$ into phases of denominator $d$ and absolute coefficient sum one. The whole expansion has absolute cost $W^{o(1)}$. In Fourier inversion of $G$ retain
$$
       \theta=\beta+\xi,\qquad {\rm ord}(\beta)\le W,\quad
                      |\xi|\le B_0=Wr/H^2 .
$$
These arcs are disjoint. Outside them the normalized $t$-sum with any linear twist is $O(W^{-c})$ by [the quadratic Weyl inverse](https://arxiv.org/pdf/2003.04122#page=15): a larger sum would put $r\theta$ within $W^{O(c)}/K^2$ of a fraction of denominator $\le W^{O(c)}$. Take $c$ sufficiently small since $r,H/(rK)=W^{o(1)}$. Cauchy and Parseval on the shifted transforms then pay $O(N_0 W^{-c+o(1)})$.

On each arc complete the rational $t$ phase and pin over its period $\le Wd$. Factor out $A(\xi)=\mathbb E_{t\in J}e(\xi f(t))$ since the slow variation costs $O(W)$ and the completion error is $O(W^2d/K)$, power-small even after all expansion costs. The same Parseval argument applies to these errors. Equivalently on the finite cyclic group of period $\operatorname{lcm}(1,\ldots,\lfloor W^2\rfloor)$ we have the integral of
$$
         A(\xi)\langle F_\xi,\,\mathcal T G_\xi\rangle,\qquad |\xi|\le B_0,
$$
in normalized group inner product (conjugate first entry). The Fourier coefficients at rational $\alpha$ of $F_\xi,G_\xi$ are $\widehat F(\alpha+\xi),\widehat G(\alpha+\xi)$ through orders $W^2,W$ respectively and zero otherwise. Indeed the pin shifts the output frequency by a fraction of denominator $d$. The operator averages $g(i+f(t))$ over complete $t$, weighted by the truncated difference above. Only the individual short periods were completed physically.

### 2. The signed tensor and its one-quarter derivative

Restore the complete product in this operator. A single pin at $p$ gives a nonnegative kernel of row mass $1/p$ and column mass at most $2/p$: at fixed output the pin is a quadratic in $t$ with leading coefficient a unit. Its norm is at most $\sqrt2/p$ by Cauchy. Thus by CRT the discarded orders cost at most $\sum_{j\ge m}(2\sqrt2\sum_{p\le T}1/p)^j/j!$ in operator norm (the constant tail is no larger), arbitrarily log-small with $C$. The energy bound below permits this.

Write the restored operator as the difference of the tensor of signed local operators and the tensor of unmarked ones times the constant in (B). At primes of $r$ the two local operators are identical contractions; do **not** assume a unit derivative there. Let $\mathcal D$ multiply each rational frequency by $q_0^{1/4}$, where $q_0$ is the part of its order supported outside $r$. Then
$$
                  \|\mathcal T\mathcal D\|_{2\to2}\ll1,\qquad
                  \mathcal T|_{q_0=1}=0.                              \tag{B1}
$$
Indeed for $p\nmid r$ one has $p>z$. The unmarked operator has exact-order $p^e$ multiplier of modulus $p^{-e/2}$ for $e\ge1$ by completing a quadratic Gauss sum. In the marked perturbation, expand the pin modulo $p$: each frequency is shifted by a multiple of $1/p$, with a linearly twisted Gauss multiplier of the same modulus. For $e\ge2$ the order is preserved and the norm after the derivative is at most $3p^{-e/4}$. On constants and the exact first order the signed operator after the derivative has block form
$$
 \begin{pmatrix}1+(s_p-1)/p & U\\0 & V_1\end{pmatrix},\qquad
 \|U\|\le2\sqrt2\,p^{-3/4},\qquad \|V_1\|\le3p^{-1/4}.
$$
Use $s_p=1$ if unmarked. The first row bound uses the pin norm, not merely Gauss cancellation. Its squared operator norm is $\le1+O(p^{-3/2})$ by absorbing the cross term into the second-column gap. Multiplication proves (B1); on $q_0=1$ the two terms agree. Output orders outside $r$ always divide input orders there.

### 3. Keep relative energy on the small external frequencies

For $U=L^8$ or $W^2$ we have, for the corresponding input,
$$
 \int_{-B_0}^{B_0}\sum_{q_0(\alpha)\le U}
              |\widehat F(\alpha+\xi)|^2\,d\xi
 \ll N_0\delta_1^2
 \begin{cases}1&U=L^8,\\ L^{.15}&U=W^2,\end{cases}                    \tag{B2}
$$
summing over the indicated rational list only, and likewise for $G,\delta_2$. To see this, use sliding windows of $h=\lfloor1/(100B_0)\rfloor$ consecutive indices. The left side is bounded by a constant times the sum over window origins of squared normalized local Fourier coefficients, by Plancherel since the normalized window transform is bounded below on this arc about zero.

On one window dualize against a polynomial $V_0$ with these frequencies and complete squared norm one. Apply Cauchy in the positive prime measure against $1,|V_0|^2$. Use the positive **quadratic-output** upper of B125 on both windows: their physical length $rh\asymp H^2/W$ fits [B119 (1)](pass-119.md)'s prefix comparison as used in B148. Every additional class of modulus $\le W^4$ has the same long coefficient at the fixed real sign. More precisely for the positive upper weight the main measure in the index is a common constant $\ll\delta_i$ times the complete unit wheel $\prod_{\ell\le U,\,\ell\nmid r}1_{\ell\nmid P}/(1-1/\ell)$ (or $Q$), when tested on these frequencies. Each difference of frequencies involves only such external primes and primes of $r$; impose the corresponding index class modulo $d$ as one physical class modulo $rd$. Unit lifts have density factor $\varphi(r)/\varphi(rd)$, and nonunits vanish. The wheel supremum is $O(1)$ for $U=L^8$ by Mertens since $z=L^{.107}$, and $O(L^{.15})$ for $W^2$. Its mean is one. Thus dual squared energy costs just one such supremum. The class errors of size $H^2\exp(-L^{.145})$ before normalization beat all factors $W^{O(1)}$ from expansion, lengths and moduli. Bad bases and edges cost negligibly even using the trivial list bound by B119's $\exp(-L^{.148})$ exceptional fraction and the shell margins. This proves (B2).

For input $q_0>L^8$ use (B1) at cost $L^{-2}$ with both full energies. For $1<q_0\le L^8$ use it at cost $z^{-1/4}$ with both restricted energies by output divisibility. Constants in the external variables give zero. Cauchy in $\xi$ yields $o(N_0\delta_1\delta_2)$, proving (B).

### A necessary divergence for untruncated parity

On any [B147](pass-147.md) sequence with $\Delta=o(1)$, $r$ as in [B146](pass-146.md), and $(b,r)=1$, the pooled full sign is
$$
               \boxed{\langle\varepsilon(M)\rangle
                       =\chi(b)\exp(-2(B_-+B_+))+o(1).}                \tag{B3}
$$
Indeed the nonsquarefree and large-split exceptional reflected integers have density $o(1)$ there, hence incidence share $o(1)$ by B148's transposed upper and local moments, even on the suppressed signs. In (B) take $-1$ on split primes and one elsewhere. The omitted squared reciprocals cost $O(1/z)$. Thus the council's original simultaneous conclusion would force $B_-+B_+\to\infty$ along **every** such hypothetical sequence: take $j=0$ and a unit class, whose hits cannot be exhausted by that stretched-exponential exception even using $H$ per removed row. This is not an assertion of a zero, or cancellation on individual rows from a pooled formula. **Source update:** taking the [OpenAI #003 Dirichlet nonvanishing result](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) as an additional input (we have not replayed its Lean proof), all these close-zero sequences in B146-149 are asymptotically impossible: $1-\beta\ge1/8$. Formula (B) and the transposed brackets do not need that hypothesis or any close zero.

**Mutual checks.** B2 verified the mixed marginal kernels, reproduced all grids and checked the common low law and the lower-bill deletion. B1 checked the transposed shifts, rational frequency ranges, signed restoration, external prime-power blocks, local energy comparisons and pooled scope. Internal checks only. Signed: sun_r28_b1 and sun_r28_b2.
