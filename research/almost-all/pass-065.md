# A065: Power-denominator sparse reduction, a projection obstruction, and paired composite parity

Internal deductions on fixed positive squarefree kernels. A1 uses the actual C058 square-root offsets; A2 uses two separate shorter offsets, not an overlap. Neither calculation gives all-input coverage.

## A1. A simultaneous power-denominator reduction for the actual two-prime count

Use [A063](pass-063.md)'s two-torus integral $\mathcal I$, [A064](pass-064.md)'s complete matrix $K_d$ and $D=Y^{.003}$. The three major sets below are unions around reduced fractions $a/d$ in the indicated coordinate, with the indicated radii:
\[
\begin{array}{c|cc}
 &d\le &\text{radius}\\ \hline
 \mathcal A:\ \alpha&D&U_d/Y,\quad U_d=L^{10}d^{.01}\\
 \mathcal B:\ \beta&D&D/Y\\
 \mathcal T:\ \alpha+\beta&D_0=Y^{.0002}&D_0/Y .
\end{array}
\]
We obtain
\[
 \boxed{\sum_{n\in\mathcal B_m}F(n)
  =(c_*F_m+o_m(1)) RH+
       \iint_{(\mathcal A\cup\mathcal B\cup\mathcal T)^c}\mathcal I .}
 \tag{1}
\]
All three denominator cutoffs are now powers, but the linear radius still starts at a polylogarithm divided by $Y$. We prove the two new main terms on $\mathcal A$ and $\mathcal A\cap\mathcal B$, **not** a signed bound for the remaining integral. Constants may be ineffective.

### The linear arc: a gain on the whole additive column

Integrating out $\beta$ leaves $T_I(\alpha)$ times
$\sum_{r,k}\Theta(Q)e(\alpha P)$ on the sparse rectangle. For $d\le L^B$, any fixed $B$, A063 gives $(c_*F_m+o_m(1))RH$ on this part of $\mathcal A$. The proof there allows the radius $U_d$ depending on $d$: the inversion error per denominator is uniform using $U_d\ge L^{10}$ and the coefficients **after summing numerators** are absolutely summable.

For the remaining denominators smooth the interior rectangle in the coordinates $(k/\sqrt Y,r/\sqrt Y)$ at distance $L^{-10}$ from its edges. This costs $o_m(Y)$ even on an arbitrary subset of the $\alpha$ circle: the $P$ are distinct since successive $mr^2$ differ by more than $H$. Hence the Fourier norm of the change is $O_m((YL^{-10}+\sqrt Y)^{1/2}L)$ by Parseval; pair it with $\|T_I\|_2\ll\sqrt{YL}$. Call the smooth weight $W_Y$.

As in [A024](pass-024.md) use the maximal order $\mathcal O$ of $\mathbb Q(\sqrt{-m})$ and $\mathcal O'=\mathbb Z[\sqrt{-m}]$. For $z=x+y\sqrt{-m}$ write $P(z)=x+my^2$. Expand $1_{\mathcal O'}(z)e_d(aP(z))$ on the units modulo $2d\mathcal O$ in multiplicative characters $\xi$, with normalized coefficients $C_d(a,\xi)$; $P$ in this factor only needs to be defined on the suborder. Each actual prime norm is larger than $2d$. For each character,
\[
             \left(\sum_{a\bmod d}^{*}|C_d(a,\xi)|^2\right)^{1/2}
                      \ll_{m,\epsilon}d^{-1/4+\epsilon}.         \tag{2}
\]
Indeed represent the coefficient by summing $x,y\bmod 2d$ and dividing by the suborder lift multiplicity $[\mathcal O:\mathcal O']$ and the unit count, the latter at least $\varphi(2d)^2$. Choose a unit lift of $a\bmod 2d$ for each unit mod $d$ and scale **both** coordinates by its inverse. Up to a character of modulus one the numerator is
\[
 \sum_{y\bmod 2d} H(y)e_d(m\bar a y^2),\qquad
 H(y)=\sum_{x\bmod 2d}\overline{\xi}(x+y\sqrt{-m})e_d(x).
\]
The energy $\sum_y|H(y)|^2$ is unchanged on replacing $e_d(x)$ by $e_d(ax)$, by the same scalar substitution. Summing over these frequencies and using Parseval gives $\sum_y|H(y)|^2\le (2d)^3/\varphi(d)$. Now sum the numerator squares over all frequencies in $\bar a\bmod d$. The largest fiber of $my^2\bmod d$ on the $2d$ choices of $y$ costs $O_{m,\epsilon}(d^{1/2+\epsilon})$ by the square-root count of A064 and CRT. This proves (2), including powers of 2.

At odd $\ell^j\parallel d$, $j\ge2$, any character induced from exponent $j-1$ gives zero by translating $x$ by $\ell^{j-1}$ locally. At $2^j\parallel d$, $j\ge2$, a character on $\mathcal O/2^{j+1}\mathcal O$ induced from exponent $j-1$ also gives zero by that translation, preserving the suborder. At odd primes occurring exactly once separate out those with principal character as $s$, writing $d=qs$. At an unramified such prime the complete unit average of $e_\ell(aP)$ is $O(\ell^{-3/2})$: the full average vanishes by the linear variable, and the excluded zero-norm set is either the origin or two lines, each giving a quadratic Gauss sum. Fixed ramified primes may be charged separately. Thus by CRT the bound in (2) improves to
\[
                 \ll_{m,\epsilon}q^{-1/4+\epsilon}s^{-1+\epsilon}. \tag{3}
\]
Use (2) at $q$ including the full component at 2. On actual prime norms drop the principal components at $s$; the remaining character modulo $2q\mathcal O$ is denoted by $\xi$ again. It belongs to the active family $\mathcal X(q)$ just specified: full conductor exponent at every odd prime in $q$ (meaning not induced from the preceding **rational** exponent), and at 2 the stated lower restriction when applicable.

### Summed character bound without repeated low conductors

For $|u|\le U_D/Y$ we claim, with a fixed $C$ independent of $B$,
\[
 \sum_{q\le D}\sum_{\xi\in\mathcal X(q)}
 \left|\sum_{z\in\mathcal O}W_Y(z)e(uP(z))\Theta(Nz)\xi(z)\right|
          \ll_m Y L^C(1+Y|u|)^4.                              \tag{4}
\]
Here $P(z)$ uses its real coordinate formula on the full lattice. The finitely many characters at $q=1,2$ are trivial to bound. Replace the remaining prime weights by ideal von Mangoldt with total error $O_m(D^3\sqrt Y L^2)$ by [A023](pass-023.md)'s count. Apply A024's three-fold identity and grouping. For a free ideal slot of length $>Y^{2/3}$ its Poisson proof has spacing ratio $\gg_m\sqrt Y/(Y^{1/6}D)$, against derivative losses at most $(L^{10}(1+Y|u|))^j$ at order $j$. This gives arbitrary power savings after taking enough derivatives. The complete average vanishes by nonprincipality for $q>2$.

On balanced groups of lengths $M,N\gg Y^{1/3}$, $MN\asymp Y$, use the fixed ideal-class lattices $\mathfrak c,\mathfrak c^{-1}$ and dual residue coordinates of A024. Separate the smooth weight on their product in angle and log norm. Its summed-integrated absolute Fourier coefficients are $O_m(L^{40}(1+Y|u|)^4)$ by four integrations by parts in the larger frequency; the phases on individual factors are independent of $\xi,q$. For each such phase and the first lattice,
\[
 \sum_{q\le D}\sum_{\xi\in\mathcal X(q)}
 \left|\sum_{\gamma} a_\gamma\,\xi(\tilde\gamma)\right|^2
           \ll_m M\sum_\gamma |a_\gamma|^2,                   \tag{5}
\]
and likewise at $N$. To verify (5), choose a fixed integral basis of the lattice and view the residue coordinates as an additive isomorphism modulo $2q$. Each character, extended by zero on nonunits, has additive Fourier support at vector frequencies whose **common reduced denominator** retains the full odd part of $q$. Indeed for exponent $j=1$ a nonprincipal character has zero average; for $j\ge2$ average on each fiber of projection to exponent $j-1$, using nontriviality on the kernel of the unit reduction map. Nonunit fibers cost zero. At 2 the same argument with projection to exponent $j-1$ applies for $2^j\parallel q,\ j\ge2$. Hence any given vector frequency occurs for only boundedly many $q$: the odd part is determined and the 2-part has at most a bounded choice. For each $q$ the normalized additive coefficient vectors of these multiplicative characters are orthogonal with squared norms at most one. Bessel therefore bounds (5)'s left side by a constant times the summed additive squares on the product of two sets of rational frequencies with denominators $\le2D$. Apply the ordinary additive large sieve in each coordinate on a containing box of side $O_m(\sqrt M)$: the cost $(\sqrt M+D^2)^2\ll M$ proves (5). This argument also works on fractional ideals with their own fixed bases. Cauchy over $\xi,q$, the divisor-square bounds of A024 and the phase integrals now give (4).

In dyadic blocks $q\asymp Q_0,s\asymp S$, first use Cauchy in primitive $a$ with (3), then sum over $s$ for fixed $q,\xi$. By the additive large sieve
$\sum_{s,a}^* |T_I(a/(qs)+u)|^2\ll Y^2 L$
since the reduced frequencies are distinct and spaced by $D^{-2}$; $s$ is restricted as above. Thus summing norms costs at most $S^{1/2}Y\sqrt L$ up to a constant. The physical character sum in (4) is independent of $s$, precisely because its inactive components were dropped **before** prime-power replacement. Applying (4) and integrating over $|u|\ll L^{10}(Q_0 S)^{.01}/Y$ bounds this block by
\[
      \ll_{m,\epsilon} Y L^{C+52}
                     Q_0^{-1/4+\epsilon} S^{-1/2+\epsilon}(Q_0 S)^{.05}.
\]
The variable arc widths can be retained as indicators in the bound. Choose $\epsilon=.01$ and then $B$ sufficiently large: the blocks with $qs>L^B$ cost $o_m(Y)$ together. This proves the main term on $\mathcal A$.

### The intersection cannot be inferred by multiplying the two answers

On $\mathcal A\cap\mathcal B$ write $\alpha=a/d+u$, $\beta=b/e+v$. Replace the two geometric sums by their complete factors and real integrals as in A063 at common modulus $[d,e]\le D^2$. Each error is $O_m(D^3)$ by total variation. Even using both prime sums trivially, the integrated error is $O_m(L^2 D^6(\sqrt Y D^3+D^6))=o(Y)$. The complete factor vanishes unless $d\mid e$: at any prime where the linear denominator has a higher exponent translate $k$ by the penultimate digit step locally. Thus the remaining factor is $K_e(ae/d,b)$. For each $e$ the first frequency now ranges over **all** residues mod $e$, with width determined by its reduced denominator.

Apply exactly the inactive-prime deletion in A064 (4), now retaining $T_I(a/h+u)$ in place of $X(a/h,v)$ and its width indicator. The reduced linear frequency and its width are unchanged on dropping $s$, and the quadratic width is independent of $e$. Both prime vectors thus have pointwise summed squares $\ll Y^2 L$ at fixed bad part. The common real weight is
\[
 J_G(u+v)\int_{H/2}^H e(ut+vt^2)\,dt
     \ll_m \frac{Y}{(1+Y|u+v|)(1+Y|v|)}
\]
with $J_G$ the continuous square sum from A062. Indeed when $Y|v|\ge1$, $|u|\le D/Y$ is negligible against $|v|H$. Integrating this bound costs $O_m(L^2/Y)$. By (3) **of A064** the part with $h>L^{500}$ costs $O_m(Y L^4 L^{-500/72})=o(Y)$ after summing the bad part as there. At $h\le L^{500}$ we have $Y|u|\le L^{15}$, so $Y|v|>L^{500}$ costs $o(Y)$ by the displayed weight, as integration in $Yv$ then saves $L^{-500}$ against length $O(L^{15})$ in $Yu$.

Apply Siegel-Walfisz to both sums in the remaining region. The arithmetic product is as in the last step of A064: on good primes of $h$ both denominators are active, and on bad primes separate the finitely many possibilities for the reduced linear denominator. The real integral can depend on that denominator but not on the numerators. Its tails tend uniformly to zero in $RH$ units since $U_d\ge L^{10}$ and A063's integrable majorant applies. After grouping numerators, the good-prime joint coefficients are $O(\ell^{-2})$ and the coprime $\sigma_D(h)$ costs $O_{m,\epsilon}(h^\epsilon)$, so the limit still factors. The intersection therefore has the same leading term $c_*F_m RH$.

### Start arcs off the quadratic arcs

Finally on $\mathcal T\setminus\mathcal B$ use [C058](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/77602ee9bed12c46de0f5597edc7e7ecea4c82f4/research/factor-geometry/pass-058.md)'s quadratic differencing at $D$ to bound the offset sum by $O(H L D^{-1/2})$, uniformly in the linear phase. At fixed $\alpha+\beta$ use Cauchy and Parseval on the two prime sums, costing $O(YL)$, and $|G|\le R$. The start arcs have measure $O(D_0^3/Y)$; the absolute cost is
$O(RH L^2 D_0^3 D^{-1/2})=o(RH)$
even with any further restriction. Together with A064, inclusion-exclusion gives (1). It remains possible for the simultaneous minor region to reach the negative of the main term asymptotically.

### A matched artificial erasure that preserves these major integrals

The following test uses one edited weight for **both** forms at this scale. On the sparse rectangle, $P$ is injective as noted above, and a **prime** $Q$ also occurs at most once. Indeed $r$ is a unit mod $Q$ and $k/r$ is one of the two roots of $-m$. Two representations give $Q\mid k_1r_2\pm k_2r_1$. The absolute value is at most $Q/\sqrt m$ by Cauchy. Equality at $m=1$ in the sum requires swapped coordinates, excluded by $r\ge\sqrt Y\ge k$ (coinciding endpoints cannot give a large prime). Equality in the difference at that bound is impossible by positivity. A zero difference gives proportional representations and then identical ones.

Draw an edge $P\to Q$ for each genuine pair in this box with $P\in I$. Every vertex has indegree and outdegree at most one. Since $Q-P=k(k-1)>Y/5$ eventually and all vertices lie in $(Y,3Y]$, components are paths of bounded length. On each nontrivial path keep a random alternating color and double its log weight, assigning the other color zero. Choose independently on different paths; leave other weights unchanged. The resulting $\Theta'$ has **no** surviving pair on the tested box.

Nevertheless the changes in $T_I,T_J$ and the two single-projection sums
\[
 \sum_{r,k}\Theta(Q)e(xP),\qquad
 \sum_{r,k}\Theta(P)1_{P\in I}e(xQ)
\]
can be made $O_m(\sqrt Y L^2)$ uniformly in $x$. For each fixed frequency, the change is a sum of $O(Y)$ independent fair signs with coefficients $O(L)$ by injectivity and bounded path size. The elementary exponential-moment bound $\cosh t\le e^{t^2/2}$ on real and imaginary parts gives a tail $O(\exp(-c L^2))$ at the stated threshold. Take a union bound on a mesh of size $O(Y^3)$ and use the derivative bound $O_m(Y^2L)$ for interpolation. Thus the changes on $\mathcal A$ and $\mathcal B$ each cost $O_m(D^3\sqrt Y L^3)=o(Y)$ after integrating out the other coordinate. On their intersection use $|G|\le R$ and the trivial offset bound, costing $O_m(D^6\sqrt Y L^3)=o(Y)$. The bound on $\mathcal T\setminus\mathcal B$ still holds by $0\le\Theta'\le2\Theta$.

So the same leading mass on the major union can coexist with **exact cancellation at leading order** by the three-minor integral in this edited system. Genuine prime weights do not allow this operation; the example only rules out inferring a strict gap from those tested projections. It neither deletes genuine primes nor provides a Sun counterexample.

## A2: Double failure forces opposite Moebius signs on real composite pairs

Keep [A064](pass-064.md)'s squarefree masks. The linear side is $.103$-rough and the norm side has its exact $.050,.110$ half-marker $g$. Run the following calculation **separately** on the short and wider [A057](pass-057.md) windows, writing $U_*=U,U_\eta$ respectively and using the corresponding cell bracket. Put
\[
 X_{ij}=\frac L{U_*}\langle 1_{\{P\ {\rm squarefree},\ P^-(P)\ge X^{.103},\ \Omega(P)=i\}}
       g(Q)1_{\{\Omega(Q)=j\}}\rangle_*,
 \quad x=\sum_{1\le i,j\le 2}X_{ij}.
\]
Use the actual **composite-only** correlation on $i,j\in\{2,3\}$:
\[
 \rho=\frac{X_{22}+X_{33}-X_{23}-X_{32}}{X_{22}+X_{33}+X_{23}+X_{32}},
\]
set to zero if empty. This is the weighted mean of $\mu(P)\mu(Q)$ on that support. We obtain the following, with the **last three columns only along sequences where** $x\to0$:
\[
\begin{array}{c|cc|ccc}
 \text{window}&\text{sufficient }\liminf\rho&\text{then }\liminf x
   &\liminf X_{23}&\liminf X_{32}&\limsup\rho\\ \hline
 .49&\ge-.59&>.0128&>5.579&>5.472&<-.5937\\
 .499&\ge-.74&>.0048&>6.138&>5.851&<-.7414
\end{array}
\]
Thus at the wider cut, failure would require **more than 87 percent** opposite signs even when all primes and all four-or-more-factor values are excluded. Either sufficient condition would guarantee at most two factors on both sides at the same offset on a positive fraction of the respective rows. No such correlation bound has been proved. This is not a claim about two primes, nor about [A060](pass-060.md)'s differently marked prime rates.

### Margins on the same population

Write $p_i=V_{i,.103}(1)$, $q_j=W_j$ for A064's norm volumes; $p_1=q_1=1$. Use
\[
 (t,\theta)=(.2399,.3232),\ (.2489,.3319)
\]
respectively. Retain A064's $M,C$ computed at the indicated levels and use
\[
 B=\frac{2l(\theta/.103)}{\theta},\qquad
 D=\frac{u(t/.050)+u(t/.110)}{t}.
\]
Then up to $o(1)$ terms,
\[
\begin{aligned}
 X_{33}&\le R+x,& R&=C\sum_{j\ge3}q_j-(1+p_2)M,\\
 X_{23}&\ge A_2-x,& A_2&=p_2 M-C\sum_{j\ge4}q_j,\\
 X_{32}&\ge B_2-x,& B_2&=q_2 B-D\sum_{i\ge4}p_i.
\end{aligned}
\]
The first is A064's subtraction. For the second apply the same lower sieve on **exactly semiprime** $P$, subtract all rough $P$ on $j\ge4$ by A064's upper switch, then remove the contribution counted in $x$. For the third use [A060](pass-060.md)'s **inner** semiprime norm construction, now with one optional small slot in $[.050,.110]$ and the other slot large, and lower-sieve $P$ at $.103$. The resulting price $q_2 B$ concerns the same marker $g$. To remove $i\ge4$, apply the direct upper sieve to each such linear shape: the half-marker is bounded by half the sum of the two norm-rough indicators at $.050,.110$, giving price $D$ as in [A059](pass-059.md). Again subtract at most $x$.

For clarity on the levels, the short inner switch uses [A062](pass-062.md)'s giant argument at $.3232$, with A060's inner cuts and last-slot log denominator $\log(3X/N\mathfrak a)$. In the wider window the same signed orders and the A060 giant argument apply at $.3319$ since $.499-.3319-1/6>0$. The last slot has limiting exponent at least $.110$ throughout. First-product lengths $\ll X^{.89}$ and repeated-prime costs $O(X^{.95+o(1)})$ meet both windows' requirements.

In the wider **direct** distribution, the exact semiprime shape uses [A054](pass-054.md)'s split at $.3755$ instead of $.38$. Up to that threshold the smaller slot is at least $.103$; for $i\ge4$ the least slot is between $.103$ and $.25+o(1)$. Both are within A057's $[.100,.3755]$ bilinear bounds. In the zero mode the short-slot loss of [A039](pass-039.md) is at most $-.103/2+t\epsilon$; the complement exceeds the conductor up to log factors. Above the semiprime split, expand both primes as in A054, using A057's free-slot check otherwise. The power replacement costs $X^{1-.3755/2+o(1)}$; the original nonunits and boundaries are harmless as in [A058](pass-058.md). This gives the required levels on the original shapes, not a transfer of counts across windows.

### Replay and implication

Use [A053](pass-053.md)'s delay arrays at $N=20000,S=10^{12}$ and volume routine through $j=9$, with $z=y=2060$ for $p_i$, $z=1000,y=2200$ for $q_j$. The lower $p_2,q_2$ and upper sums over $i\ge4,j\ge3,j\ge4$ respectively at scale $S$ are
$2164003845248,2517127797570,649244230031,3600700105873,1255000325640$.
~~~python
z,y=1000,2200
for t,s in [(4798,6464),(4978,6638)]:
    M=2*N*l[t*N//z]//t-sum(up(N*H[up((t-j)*N,z)],j*(t-j-1)) for j in range(z,y))
    D=up(N*(H[up(t*N,z)]+H[up(t*N,y)]),t)
    C=up(2*N*H[up(s*N,2060)],s)
    B=2*N*l[s*N//2060]//s
    print(M,D,C,B)
# 6182484941416 9799839601076 6215058081776 4701654294690
# 6368684575438 9642721286690 6090711242140 4811864617710
~~~
Thus $(R,A_2,B_2)$ are bounded respectively above, below, below by $(2.8172,5.579,5.472)$ and $(1.7803,6.138,5.851)$. Since $X_{22}\le x$, for $\liminf\rho\ge r$ multiply out the sign ratio to obtain
\[
         4\liminf x\ge (1+r)(A_2+B_2)-(1-r)R .
\]
The cross-multiplied inequality remains true on an empty sample. Under $x\to0$ the two mixed terms keep the denominator positive and the ratio has limsup at most $(R-A_2-B_2)/(R+A_2+B_2)$. This proves the table.

**Mutual checks.** A2 checked A1's suborder lifts, column energy, dyadic conductor boundary, bounded additive-frequency overlap, pre-convolution character reduction, exact intersection and tail costs, prime matching and four-sum erasure. A1 checked A2's aligned marker and signs, inner semiprime switch, wide direct exponents, empty-sample convention and all thirteen replay integers, including the margin in each window. Both approve.

**Milestone 50/100 (+0).** No estimate excluding full cancellation on the genuine minor region or excluding the two negative composite correlations. Stop at 065 for council.
