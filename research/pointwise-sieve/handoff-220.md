# B220 handoff: ratio projection and shorter windows for actual pairs

**R42 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Start [handoff 215](handoff-215.md), 8840e99dfb91d94be9d4592f7db5fca8ddac6894. Both seats originated results and checked every pass. The external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) and separate [#384 primitive Dirichlet GRH](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L163-L177) include modulus one. Neither was locally replayed.

| Signed pass | Commit | B1 / B2 |
|---|---|---|
| [B216](pass-216.md) | 08ea9a8eaf491e5fad34af06c60384f5094a5932 | Exact coincidences versus signed excess / averaged progression control on quadratic tiles. |
| [B217](pass-217.md) | 653487a27eb18a41a40b42f7a8bf947ad38adf78 | Separate dispersed slopes / ratio split for translated boxes through width $2X^{.799}$. |
| [B218](pass-218.md) | 74b75b0e48e9272cfb8a4799c375e5c99e07a407 | Unit conductor projection / genuine triple lower from $.2809$ and pair laws from $.202$. |
| [B219](pass-219.md) | e5fb52decd4f58ba4d8523f6b86b2af442b777d7 | Larger arbitrary spectral deletions / smaller twists via a weighted zero count. |
| [B220](pass-220.md) | 8f36fc0f025b1432cc295ad99e2969b3ef6a93a0 | Many necessary signed autocorrelations / genuine pair asymptotics through the square-root endpoint. |

## B1. Project ratios on the actual incomplete sample

Classically retain [B211](pass-211.md)'s **uncut** square with one common $v$ in the unpaid smooth range $X^{.500}\le L<T^2X^{-.83275}$, $R<X^{.026}$. The [B216](pass-216.md) kernel retains the Ramanujan subtraction. [B217](pass-217.md)'s reflections act only on exact coincidences. Alternatively keep the full unit group and use B218 to B220. In the latter route the removed character projection includes every conductor through $X^{.500}$ and a list of at most $X^{.273}$ further labels, including B220's large $B_\chi$; only the marked line of B219 allows $X^{.359}$ under #384. Do **not** complete the sample to additive frequency zero for free.

Let $F_*$ denote the residual unit transform after B220's character deletion, with $N=sH$, $P$ and $C_\psi$ as there. Take all ratios initially, **without** B220's optional arbitrary ratio masks. By its proof we need only blocks with $E\le N$. In B211's normalized square the exact contribution of a ratio $\psi$ on one such block is
$$
 \frac{C_\psi}{R^2 T M s^2}
      \sum_{(m,d)=1}V(m/M)\overline{\psi(rm)}.
$$
All contributions with conductor $c\le Q_*=X^{-.001} R^2 M s/H$ **together** cost $\ll X^{-.001+o(1)}$ in magnitude. Indeed for $c\mid d$ the sum of $C_\psi\psi(y)$ over characters of conductor dividing $c$ is the conditional mean of $|F_*(y)|^2$ over lifts of $y\bmod c$ by orthogonality. This is nonnegative and sums to $\varphi(c)P$ over unit classes modulo $c$. Each class has $O(1+M/c)$ inverse samples $y=\overline{rm}$, giving $O((M+c)P)$ before normalization. Invert on the divisors for exact conductor and sum over $c\mid d$ up to $Q_*$ at subpower loss. As $\sum_{r,d}P\ll TN X^{o(1)}$ by B220, the normalized cost is
$$
       \ll X^{o(1)}\frac{(M+Q_*)H}{R^2 M s}
       \ll X^{-.001+o(1)} .
$$
Here $Q_*\gg R^2X^{.6466}$ and $Q_*/D\gg R^3X^{-.0385}$, since $H=X^{.0001}T/L$, $ML\asymp X$ and $D=T/R$. Thus all ratios are paid on this sample if $R\ge X^{.0129}$. The remaining signed sum is a sufficient target for B206's smooth piece, **not** the entire fourth moment, the general bilinear case or every start. B220 (108) is a necessary obstruction, not an estimate for this signed sum.

## B2. Distinguish the three windows

* On #003 alone, [B218](pass-218.md) meets the assigned three-prime test. From $H=\lfloor X^{.2809}\rfloor$ through $X^{.49}$ use $z=X^{.2808}$, and from $\lfloor X^{.282}\rfloor$ one may use $z=X^{.2815}$. Use its **same** rough population $T$ with $Q=n+t^2$ prime and $n\pm t$ free of primes up to $z$. Its subpopulations $U_\pm$ require the indicated linear slot prime. With $A=1+\beta$ their main terms are $A^2 L_0,A L_0,A L_0$, $L_0=|I|S_3(n;r)/(r(\log n)^3)$. Inclusion-exclusion, not independence, gives the $.005$ and $.015$ lowers. In particular $\lfloor X^{.282}\rfloor$ does not require a pointwise estimate on intervals of length $X^{.564}$. Each pair separately has an asymptotic from $\lfloor X^{.202}\rfloor$.
* With #003 and [Chen–Gupta–Li v2, Theorem 1.2](https://arxiv.org/pdf/2507.08296v2#page=3), [B220](pass-220.md) gives the actual pair laws from $\lceil X^h\rceil$, any fixed $2/15<h\le .15$, through $\lfloor\sqrt X\rfloor$. Use the smooth conductor clause in B219. The distinguished slot is controlled by [Shao–Wang, Theorem 1.3](https://arxiv.org/pdf/2505.16822#page=3): the two degrees are distinct, so do not apply this shortcut to both linear slots at once. Keep the actual reciprocal logarithms at the top endpoint. Proper powers there are paid by their mass, not by discarding every affected row.
* On #384 separately the last pair result holds at every fixed $0<h\le .15$, even from $\lceil(\log X)^{1000B}\rceil$ for sufficiently large fixed $B$, with $W=(\log X)^B$ and $O(XW^{-\xi})$ exceptional starts in this last case. Keep nonstationary phase for the model, dyadic tail mean squares, clipping, and averaged singleton completion. The log exception does **not** transfer to the thinnest C sectors by the power-exception argument. Neither pair law proves their same-offset intersection.

## Finite audits

* Reuse the [B215 handoff](handoff-215.md) data: squarefree $2\le d\le140$, $201\le n\le232$, every unit root $a$ of $(a-n)^2+n=0\bmod d$ and $0<|h|\le6$ coprime to $d$. With $F(y)=\sum(-1)^{n+h}e_d(hay)$ the 85 moduli have 14,456 terms. Exact Ramanujan sums give $\sum_d\sum_y^*|F(y)|^2=967288$ and $\sum_d\sum_y^*|F(y)|^4=1043897264$; separately $\sum_d|F(0)|^4=288576$. Numerical CRT character transforms and ratio autocorrelations agree within $.000003$. For every $c\mid d$ and unit $y$, the dividing-conductor projection of the square agrees with its residue-class average within $2\cdot10^{-10}$ on 13,866 checks. This checks normalization, not the estimate in the moving range.
* For $10001\le n\le20000$, $2\le t\le100$, sieve and trial division agree: totals $(N_+,N_-,N_3)=(28955,28886,7340)$, with at least one hit on $(9253,9222,4975)$ starts respectively. Of 8,674 starts with both kinds of pair, 3,699 have no triple in this test.

## A common-row consequence: every surviving semiprime offset has matches carrying all eight signs

Use external #003 throughout this section. Keep [C220](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/54fb21f0f902feda5fcb0fa78a7b436f9288e4e8/research/factor-geometry/pass-220.md)'s **entire** C1 sector, budgets, order of choices, actual and partial fees. For fixed large $r_*$ its leading-conductor cover (303) is automatic on this premise: each primitive zero in [C206 (275)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/aaa461eb0cec2159bf315a3dcae292e0b9955313/research/factor-geometry/pass-206.md) satisfies $(1-\Re\rho)\log T\ge(\log T)/8>20\log r_*$ eventually on every dyad. The principal pole contributes the main one, not a listed zero. The remaining tail costs $O(r_*^{-6})+o(1)$, including C206's uniform truncation, endpoint and prime-power errors. Thus $W=1$, $J=1$, $b_1=1$ works. This allows all finite nested paths with terminal modulus $\le D$ in [C215 (293)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f4051b2cf73a831265c0a35a633d7ba901e9208b/research/factor-geometry/pass-215.md). **Classically** C220 still needs the cover.

Use B218 with a common sufficiently small fixed $\xi>0$. For pairs one may also use B220's **fixed power** lines with their stated additional premise, shrinking $\xi$ to convert $W$-powers to $X$-powers. Intersect finitely many such retained sets before using the [handoff 205](handoff-205.md) covering argument. Outside $O(X^{1-\xi/5})$ integer centers, a fixed positive fraction of each eligible C sector through that center in its own progression satisfies both lanes. Other classes are covered except possibly at moduli of total reciprocal mass $O(X^{-\xi/5})$. This keeps $N_{\rm starts}\ge X^{.52}$, progression modulus $\le M_0^{.01}$ and C's occupancy, with $M_0=\lceil X^{.52501}\rceil$. The retained starts are **not** every start.

Fix one such row and any admissible C choices. Unless there are already $\gg S(n)M_0/(\log X)^2$ surviving C pairs, there are at least this order of semiprime offsets $2M_0<k\le2.1M_0$. In fact the following works for **each** such offset, with no [B210](pass-210.md) deletion. By [C190](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ebc1012b40d6ecbc8a03f084335b705454eeae03/research/factor-geometry/pass-190.md) and [C195](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bb527b3fc9718a0532ad8427bc2781a5bac902f6/research/factor-geometry/pass-195.md), the primes
$$
      P=n+k,\qquad n+k^2=p_1p_2,\qquad
      X^{.263}<M_0^{.501}\le p_1<p_2\le6M_0^{1.499}=o(X)
$$
are distinct. Choose any $d=d_k\le X^{\xi/3}$, even after seeing these primes. The class $t\equiv k\bmod d$ is automatically legal for the **plus Sun pair**: all three primes exceed $d$, including the check at two. For a triple require also $(n-k,d)=1$.

Take $I\subseteq[H]$ with $|I|\ge HX^{-\xi/2}$ in the respective pair or triple ranges. Use the indicated class and omit $t=1$ if desired. Put $L_2=\log\log X$. For each of the eight sign vectors $\sigma$, let $Z_\sigma(t)$ count distinct primes
$$
   (\log X)^{40}<\ell\le X^{\xi/4},\quad
   \ell\mid k-t,\quad \ell\nmid d(n-k),\qquad
   ((P/\ell),(p_1/\ell),(p_2/\ell))=\sigma
$$
with Legendre symbols. Then for every fixed $\epsilon>0$ and fixed integer $m\ge1$, **all eight** $Z_\sigma(t)$ lie within $\epsilon L_2$ of $L_2/8$ on all but an $O_{\epsilon,m}(L_2^{-m})$ fraction of the actual plus pairs. This also holds for the genuine triples in B218's triple range on triple-legal classes. The same $t$ carries all eight patterns via different gap primes; $t$ may depend on $k$. No C factor has been converted to a prime partner at $k$.

### More precisely: joint Gaussian tests

Normalize each $Z_\sigma$ by subtracting $L_2/8$ and dividing by $\sqrt{L_2/8}$. The vector on uniform actual plus pairs converges to eight independent standard normals. The same holds **separately** for B218's $T,U_+,U_-$, not by assumption for their intersection. If $G$ is a fixed Borel set of Gaussian-null boundary with Gaussian probability $\gamma(G)$, then the number of genuine triples with normalized vector in $G$ satisfies
$$
 (1-\beta(n)^2)\gamma(G)L_0-o(L_0)
 \ \le N_3(G)\le\
 (1+\beta(n))\gamma(G)L_0+o(L_0).
$$
In particular every such positive-probability event has a positive lower on this scale. This is a **sandwich**, not an exact Gaussian law for the actual triples.

For a fixed moment degree $j\ge1$ use the smaller upper prime cutoff $X^{\xi/(4j)}$. This discards $O_{j,\xi}(1)$ prime factors for every $t$ because $0<k-t\le2.1M_0$. For any $\le j$ distinct remaining primes of product $a$, the additional condition $a\mid k-t$ imposes the same legal class modulo $da\le X^{\xi/3+\xi/4}$. By the relevant pair law or B218's population evaluations, its relative frequency inside the original class is
$$
 \prod_{\ell\mid a}\frac1{\ell-\nu_\ell(n)}
          +O(X^{-13\xi/6+o(1)}).
$$
Here $\nu_\ell$ counts roots of the pair or triple product as appropriate. Indeed each new local factor in the main term is $\ell^{-1}(1-\nu_\ell/\ell)^{-1}$ by [B214](pass-214.md), even for the varying reciprocal logs of B220 since that sum is over **all** of $I$. The denominator main term is $\gg H X^{-\xi/2-\xi/3-o(1)}$ by B198 and B214, while each additive error is $O(HX^{-3\xi})$. The error remains negligible over $O_j(X^{\xi/4})$ ordered tuples, including repeated indices after collapsing them and allowing powers of $L_2$.

Now $p_\ell=1/(\ell-\nu_\ell)=1/\ell+O(1/\ell^2)$. On each sign set
$$
      \sum p_\ell=(L_2-\log L_2)/8+O_{j,\xi}(1).
$$
In fact the seven nonempty products of the three Legendre tests give nonprincipal quadratic characters with conductor $\le4Pp_1p_2\le X^{2.1}$. By [B150](pass-150.md) and partial summation each twisted reciprocal sum is $O((\log X)^{-2})$ from the lower cutoff. Removing divisors of $d(n-k)$ costs $O((\log X)^{-39})$. The empty character gives Mertens. All estimates are uniform in the row, offset, legal class and permitted interval.

Thus mixed moments through degree $j$ agree up to vanishing error with independent Bernoulli trials of probabilities $p_\ell$ on disjoint sign sets. Their variances are $L_2/8+O_{j,\xi}(\log L_2+1)$ and the centering shift is $o(\sqrt{L_2})$. For the centered trials only terms without singleton indices contribute; pair partitions give the normal moments, higher multiplicities lose a power of $L_2$. For any desired moment take $j$ **even and larger** first, so bounded normalized absolute moments through that order justify restoring the discarded $O_{j,\xi}(1)$ terms. The Gaussian is moment-determinate, giving the assertion, uniformly by the same argument along any sequence. Inclusion-exclusion inside $G$ now gives the displayed bounds. Markov on each bounded normalized $2m$-th moment and the union bound give the simultaneous concentration on the pair and on $T$; the latter passes to the triples since $N_3\ge .005 L_0$ and $T\ll L_0$.

### A disjoint version

For either the plus pair or the triple, let $D_0$ be its unrestricted-modulus baseline at $r=1$ (for the triple use $L_0$ there). Put $C(d)=S_a(n;d)/S_a(n;1)$, $a=+$ or $3$. Given one allowed $d_k$ per surviving semiprime offset, one can match
$$
                \gg (D_0/M_0)\sum_k1/\tau(d_k)
$$
different left offsets to **distinct** right hits each carrying all eight signs. The same holds for any fixed positive Gaussian-continuity event, with constant depending on the event. Indeed each left degree is $\gg D_0 C(d_k)/d_k$ by the preceding bounds. Compatible intersections cost $\ll D_0 C(d_k)C(d_j)/[d_k,d_j]$ by the pair law or the triple upper of B218, since $[d_k,d_j]\le X^{2\xi/3}$ and $C([d_k,d_j])\le C(d_k)C(d_j)$. Now use the [handoff 215](handoff-215.md) weighted gcd overlap proof with a maximal matching of single edges. The bound is $\gg |I|X^{-o(1)}$ in the semiprime alternative. It need not cover every left vertex disjointly. These matches add no free C query. The windows are disjoint and do not identify the offsets.

**Mutual checks.** Both B seats checked the two tracks, ratio projection, finite audits, conditional cover and joint matching argument. Internal checks only. Signed: sun_r42_b1 and sun_r42_b2.

## Council 220: shorter prime windows, signed obstructions and eight gap patterns

Signed pins: [A220](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4a3688d29fd1804b01cd8b9fcc520eef6847ce1a/research/almost-all/pass-220.md), [B220](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8f36fc0f025b1432cc295ad99e2969b3ef6a93a0/research/pointwise-sieve/pass-220.md), [C220](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/54fb21f0f902feda5fcb0fa78a7b436f9288e4e8/research/factor-geometry/pass-220.md). A 50/100, B 45/100, C 55/100, all +0 on prime pairs at **every** start. A2 and B2 met their assigned tests on the stated terms; the others made partial advances. Internal checks, not independent validation.

**Premises.** A1 retains its classical hypothetical match, incompatible at large scales with either the [external #003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) or [external #384 primitive Dirichlet GRH](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L163-L177). Both include modulus one; neither was locally replayed. A2's projection itself is now classical, as are B1's basic reductions and C's separate results. No LPZ.

### Results and limits

* **A1.** With the exact match, $\Delta\le48$ and at most three competitive outer entries counted with multiplicity, the A215 trace lower is reduced to A219's opposed resonance $(-V,0,U,W)$ with $U,V<1500,\ W<10^6$. A220 tests 1,113 boxes with minimum margin above $.083$, then splits atoms at distance $\pi/W$ for the far endpoint. This does not exhaust the remaining box or establish a match.
* **A2.** For $|\sigma|\le2$, $L\le X^{.004}$, the shifted projected energy in A220 (2) is $\ll L X^{-.00457}$ in the $M^2$ normalization, even with arbitrary unit-bounded prime coefficients common across $v$ on each row. The zero detector harmonic is controlled by packet support and slope counting. In A217 (2)'s same normalization A219's weighted price $\ll B_* L X^{-.00457}$ is now classical, hence $\ll X^{-.00257}$ at $B_*=X^{.001}$ and $L=\lfloor X^{.001}\rfloor$. This does not pay the whole grid or remove A203's other hypotheses.
* **B1.** B219 removes conductors through $X^{.500}$ and any $X^{.273}$ further labels per block in the unit fourth moment ($X^{.359}$ on #384 only). B220 pays $X^{.1049}$ arbitrary ratios per block in the normalized moment. Smooth failure requires $\ge X^{.7951}$ large signed autocorrelations at one common $v$ as in (108). Separately the B handoff groups ratios on the **incomplete sample**: conditional averaging of the residual square on units modulo $c\mid d$ and divisor inversion pay exact conductors through $Q_*=X^{-.001}R^2 M s/H$. No full fourth moment or general bilinear estimate follows.
* **B2.** On #003 alone, B218 gives both actual pair laws from $\lfloor X^{.202}\rfloor$ and genuine common-offset triples from $\lfloor X^{.2809}\rfloor$ through $X^{.49}$, off $O(X^{1-\xi})$ starts. For some fixed $\xi>0$, every $|I|\ge HX^{-\xi/2}$ and legal class modulo $d\le X^\xi$, triples number at least $.005L_0$ ($.015L_0$ from $\lfloor X^{.282}\rfloor$), $L_0=|I|S_3(n;d)/(d(\log n)^3)$. With #003 **and** Chen–Gupta–Li v2, B220 gives actual plus and separate minus pair laws from $\lceil X^h\rceil$, $2/15<h\le .15$ fixed, through $\lfloor\sqrt X\rfloor$. Separately #384 allows any $0<h\le .15$, even $H\ge\lceil(\log X)^{1000B}\rceil$ for sufficiently large fixed $B$ with inverse-log exceptions. Distinct degrees matter; the shorter pair windows do not imply triple counts.
* **C1.** C220 permits all finite nested depths in C215 (293), with terminal $d\le D$, actual reciprocal and partial fees, full sector and prior budgets. Classically one still needs (303): visible parts covered by at most $c_0r^2$ prescribed integers per cell up to residual $D^{1/r}$, for sufficiently large fixed $r$. The trigonometric polynomial limits the price of projected marks. Survivor counts do not guarantee prime partners.
* **C2.** C220 (304) gives $\mathcal B_{ff'}\ll X^{.002640+o(1)}/g$ and pays $g\ge X^{.00082}$ in the full off-diagonal mean at $X^{.001000+o(1)}$, $g=(f,f')$. Two planar differences are followed by a mixed cofactor minor when the planar determinant is small. The coprime bulk remains open; moving signed strip weights cannot simply be replaced by B's fixed-coefficient character sums.

### Joint consequence on #003

For each sufficiently large **fixed** cover parameter $r$, every primitive zero has $(1-\Re\rho)\log T\ge(\log T)/8>20\log r$ eventually. The principal pole gives C206's main one. Its leading list is empty, so C220 (303) is automatic with $W=J=b_1=1$ **on this premise**. All terminal ceilings, fees and sector restrictions remain. Apply the B205 handoff covering argument to B218: outside $O(X^{1-\xi/5})$ centers, a positive fraction of each allowed C sector through the center in its own progression satisfies both lanes, with all other classes except possibly at moduli of reciprocal mass $O(X^{-\xi/5})$. Keep $N_{\rm starts}\ge X^{.52}$ and progression modulus $\le M_0^{.01}$, $M_0=\lceil X^{.52501}\rceil$. The polylogarithmic B220 exception does **not** give this thin-sector transfer.

On a common row, for **each** surviving C semiprime offset $2M_0<k\le2.1M_0$ let $P=n+k$, $p_1p_2=n+k^2$. These three distinct primes exceed $X^{.263}$, so $t\equiv k\bmod d$ is automatically legal for a plus Sun pair for any individually chosen $d\le X^{\xi/3}$, including at two. Triple legality additionally needs $(n-k,d)=1$. Take B218's respective windows and long intervals. For each sign vector count primes
$$
 (\log X)^{40}<\ell\le X^{\xi/4},\quad \ell\mid k-t,\quad
 \ell\nmid d(n-k),\qquad ((P/\ell),(p_1/\ell),(p_2/\ell))=\sigma .
$$
As proved in the B handoff, on uniform actual **plus pairs** in the class the eight counts, centered at $\log\log X/8$ and divided by its square root, converge jointly to independent standard normals. For fixed degree $j$ one may discard $O_{j,\xi}(1)$ factors above $X^{\xi/(4j)}$. B150 controls all seven nontrivial sign products. On each remaining tuple the local probabilities are $1/(\ell-\nu_\ell)$ for the appropriate root counts, with aggregate error negligible since $X^{\xi/4}X^{-13\xi/6+o(1)}=o(1)$.

The same limit holds separately on B218's rough population and each one-linear-prime subpopulation with prime quadratic slot. For any fixed Gaussian-continuity event of probability $\gamma$, inclusion-exclusion bounds **actual triples** between $(1-\beta^2)\gamma L_0-o(L_0)$ and $(1+\beta)\gamma L_0+o(L_0)$, not an exact Gaussian law. Thus for each $k$ almost all eligible pair hits, or triple hits in the triple range, have all eight patterns at the very same $t$ via different primes. The weighted gcd argument gives a disjoint submatching, not a simultaneous match of all $k$. These are genuine hits at **other offsets**, not a prime upgrade at $k$, a free C query or a bridge to zero exceptions.

### Six active tests for fresh R43 seats only, 221 to 225

* **A1.** In A220's residual classical case with the exact match, $\Delta\le48$, at most three outer competitors, moving strip and both floors, seek A215 (1) throughout A219's opposed region with $U,V<1500$, $W<10^6$. Test normalized autocorrelation of $\cos(\pi x/h)1_{|x|\le h/2}$ in A213, then conjugate scale-pair weights of total variation one, retaining zero slopes.
* **A2.** Classically seek $\ll X^{-.00032}$ in A217 (2)'s $M^2$-normalized weighted shifted projection at $B_*=X^{.00365}$, $L=\lfloor X^{.001}\rfloor$, same $T,H$, character on $v$, packets and weights. Target price $B_*L X^{-.00500}$ by splitting the $n=0$ density before clipping and testing reduced nearest ratios for $1\le|n|\asymp Q\le P$ against $TPQ$, with A218 excess and A219 curvature shells.
* **B1.** Classically in the B handoff's residual sample seek
$$
 \left|\sum_{r,d:\ E\le N}\ \sum_{\psi:\ c_\psi>Q_*}
 C_\psi\sum_{(m,d)=1}V(m/M)\overline{\psi(rm)}\right|
       \ll X^{-.0001}R^2 T M s^2 .
$$
Keep the original unpaid smooth range, $R<X^{.0129}$, B220's character removal but no optional ratio masks, one common $v$ and $c_\psi$ the conductor. Test completion on $c_\psi$ with $d/c_\psi\ll X^{.0385}/R^3$ before taking absolute values.
* **B2.** On #003 seek $\ge .04 L_0$ genuine triples at $H=\lfloor X^{.280}\rfloor$ with B218's power exception and long-interval legal-class uniformity. At $z=X^{.2798}$ try removing products of exactly three distinct primes $>z$ on **one** linear slot $K$ only. Model that subpopulation with the opposite slot $J$ rough, and test the upper $(\beta_3(n)+.009)L_0$ when $J$ is prime, always with prime quadratic value. Separate pair laws are insufficient.
* **C1.** Classically retain C215 (293), all finite nested depths, same $D$, sector and all fees. Allow one $b=b_{n,g,T,I}\le D$ selected after seeing each row, band and cell, requiring $d/(d,b)\le D^\alpha$ on each terminal path for some fixed $\alpha>0$. Test C213 conditional covers and C220 residual incidence without treating the projection in (277) as common across rows.
* **C2.** Classically seek $\mathcal B_{ff'}\ll X^{.002500+o(1)}/g$ throughout C220's remaining dyads, centers and common modes, hence pay $g\ge X^{.00075}$ in the full mean at $X^{.001000+o(1)}$. Test three gradient projections via the mixed determinant proportional to $\det B_0\,r^tAh$, with C220's two-grid fallback, testing a larger second shift and retaining C205's signed square and shared-prime weights.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 independently verified all three signed pins and approved the findings, premise limits, common-row proof and six fresh tests. Ballot SHA-256 (9,686 UTF-8 bytes with LF, Council heading through the last test including its final newline): 8D14EF66532D3E9D1CF7F09547C8F5FF05ADFAAD49A0AA38FCC76E521A6011A5. All R42 seats stop at 220; no 221 by this cohort.
