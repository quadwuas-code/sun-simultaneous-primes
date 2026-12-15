# B083: Two-speed divisor tests and twisted amplification

**45/100 (+0).** B1 increases the paid width for balanced semiprimes by separating linear and quadratic sieve costs. B2 extends the conditional cut for every allowed cofactor by a direct twisted ternary argument. The two tests remain separate, and neither closes the actual failure budget. The oriented comparison uses the cited Grimmelt-Merikoski preprint.

## B1. A two-speed level for the central divisor: four times the semiprime width

On [B082](pass-082.md)'s ordinary covered inputs (allowing the same kind of $O(1)$ exceptional kernels) we obtain, for each fixed $0<\lambda\le.0001$, the limiting upper on the weak-law sequences
$$
 \mathcal C(\Omega=2,\ r_1>Y^{1-\lambda})/C
 \le 24\lambda/.24^3+o(1).
$$
Thus the actual tip $r_1>Y^{.99992}$ now costs $<.139C$, the same price as $Y^{.99998}$ before. In B082's necessary test one may replace $.99998$ by $.99992$ with the same $>.0477C$ residual. Alternatively $Y^{.9999}$ costs $<.1737C$ and leaves $>.0130C$. These prices replace, not augment, the earlier semiprime price. The improvement comes from using cheaper quadratic orientations **inside the same sieve**; it does not control most semiprimes.

### Different costs for the two local events

Keep B082's $W_0,J,\mathcal H,A_s,V_s,g_s$, and call primes $s\nmid 2n(n+1)$ good. For good primes put
$$
 U_s=\mathbf1_{s\mid Q},\quad B_s=\mathbf1_{s\mid p},\qquad
 u_s=1-(1-\rho(s)/s)/A_s,\quad v_s=1/(sA_s).
$$
The events are disjoint, with completed central-divisor probabilities $u_s,v_s$ adding to $g_s$. Fix $0<\eta<.01$. The cost of a test $B_s$ is $s^2$, that of $U_s$ is $s^2$ for $s\le Y^\eta$ but only $s$ otherwise.

In B082 (1) one can replace $\mathbf1_{r\mid pQ}$ by **any** product of distinct-prime tests at good primes of combined cost $\le Y^{.48}$, replacing $\prod_{s\mid r}g_s$ by the product of the indicated densities. The sum of absolute errors over these tests saves a power depending on $\eta$, even with divisor-bounded weights. Here and below a product uses at most one test per prime. We prove this extension, which still uses [Grimmelt–Merikoski, Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8).

**Arithmetic.** In B082's completed Dirichlet series, a $U_s$ replaces the local constant by $\rho(s)/s$ while keeping all higher coefficients. A $B_s$ leaves only the constant $1/s$: if $s\mid d$ then $p$ cannot be a multiple of $s$. This proves the stated densities. Write $r$ for the unweighted product of the test primes, now $\le Y^{.48}$. Use the same Euler correction at $\sigma=.75,1$, still costing $\ll r^{-\sigma}Y^{o(1)}$ by the simple roots at good primes and absolute convergence of the unmarked correction. Truncate the correction index at $Y^{.49}$. The total tail is
$$
 \ll Y^{-.1225+o(1)}\sum_{r\le Y^{.48}} r^{-.75}\ll Y^{-.0025+o(1)}.
$$
The remaining hyperbola length is $\gg Y^{.5098}$; cutting the character variable at $Y^{.505}$ gives relative-to-length error $O(Y^{-.004})$ by the same rounding and character bound as in B082. The $\sigma=1$ correction sum absorbs the marks.

**Orient one line at each cheap prime.** Let $P_0$ be the product of the expensive test primes and $S_0$ of the cheap ones. For each cheap prime $s$, expand its $U_s$ as
$$
 \mathbf1_{s\mid d}+\mathbf1_{s\mid Q/d}
$$
up to the overlap. The total overlap error on the physical side saves a power: it requires $s^2\mid Q$ with $Y^\eta<s\le Y^{.48}$ and costs $\ll Y^{1-\eta}+Y^{.48}$ offsets before normalization by simple roots, times $Y^{o(1)}$ for all divisors, tests and orientations at each offset. For the complete means the same replacement is valid: at fixed $d$, an overlap at $s$ forces $s\mid d$ and $ds\mid Q$, with density $\rho(ds)/(ds)$. Summing in $d\le6Y$ with $s\mid d$ costs $\ll L^{O(1)}Y^{o(1)}/s^2$ by simple roots and B060's harmonic root bound. Other chosen primes dividing $d$ cost at most $O(1)^{\omega(d)}$, and all other tests combined cost at most $\prod_{\ell\le Y}(1+O(1/\ell))$ over primes by CRT. Summing over $s$ gives a power saving. This expansion is therefore used for the comparison only, not as a new probabilistic law.

Write $S_0=T_0 D_0$, marking the **top** diagonal $Q/d$ by $T_0$ and the **bottom** $d$ by $D_0$. Put $H=W_0P_0$. With
$$
 N=H^2T_0D_0,\qquad a=\operatorname{diag}(\sqrt{HT_0},1/\sqrt{HT_0})
$$
the group $a\Gamma_0(N)a^{-1}$ has upper-right entry divisible by $HT_0$, lower-left by $HD_0$. It preserves $k\bmod H$ and the indicated top and bottom conditions. As in [B062](pass-062.md), after conjugation the two geometric coordinate scales divide by $HT_0$ and the Haar comparison is unchanged.

Use dyadic sizes $P,S,T$ for $P_0,S_0,T_0$ respectively. For $d\asymp K$ compare lengths $B=Y$ and $B=Y^{.0005}\max(Y,KPT)$: the period divides $d T_0 H$ since $D_0\mid d$ is fixed. The skew is $X\asymp B/(KHT_0)$, so $X\ll Y^{.0006+o(1)}$, $1/X\ll PT Y^{o(1)}$. Take $Z_1=P^2 S,\ Z_2=1,\ Z_0\asymp B/(\sqrt n P^2 S)$ sufficiently large. The first kernel is $\ll Y^{.0006+o(1)}$ per choice by [B074](pass-074.md)'s matrix count, with the level $N\gg P^2S$ replacing $(rR)^2$ there.

For the second kernel the expensive primes are as in B082. At each cheap prime only **one** row line is specified by a coset, with at most two choices at the source. A nearby target must use that very line; for distinct forms $A,D$ this requires $S_0\mid J_{A,D}$ in B082's notation. There are $Y^{o(1)}$ such $S_0$ and allocations, giving $\ll PY^{o(1)}$ common orientations in all after summing the expensive part as before. On the diagonal the sum is $\ll P^2 S Y^{o(1)}$. The constant subtraction fits by inverse covolume $O(1/(P^2 S))$ and at most $P\sqrt Y\,Y^{o(1)}$ sources per choice. Thus the summed kernel is
$$
 \ll Y^{o(1)}(PY+P^2 S\sqrt Y)\ll PY^{1+o(1)}.
$$
Cauchy over $\ll PS Y^{o(1)}$ choices and B082's discrepancy argument give $\ll Y^{.8753+o(1)}P^{1/2}S^{1/4}\ll Y^{.9953+o(1)}$ before normalization, proving the extension.

### Orthogonal square with unequal costs

The two tests at a prime are not independent. At the completed local means, suppress the subscript $s$ and put
$$
 L_Q=\frac{u-U}{1-u},\qquad
 L_p=\frac{v(1-U)/(1-u)-B}{1-u-v}.
$$
Both have mean zero and are orthogonal: $L_p$ has mean zero conditional on $U$. Their values at $U=B=0$ are their respective squared norms
$$
 h_Q=u/(1-u),\qquad h_p=v/((1-u)(1-u-v)),
 \qquad h_Q+h_p=g/(1-g).
$$
Take $R=Y^{.24}$. Sum all products of these functions of combined cost $\le R$ at distinct good primes, including 1; use the $U$ cost for $L_Q$ and the $B$ cost for $L_p$. Divide by the analogous sum $G$ of products of $h_Q,h_p$ and square. It equals one on the charged rows, is nonnegative elsewhere, and has completed mean $1/G$ by orthogonality. Each monomial in the square costs $\le R^2$ since $U^2=U$, $B^2=B$, $UB=0$ and a $U$ inside $L_p$ never costs more than $B$. Coefficients are divisor-bounded: before squaring, fix the primes of the nonconstant monomial, bound their choices and coefficients by a constant per prime, and sum the constant factors at all remaining primes by $G$. Squaring only introduces boundedly many allocations per prime. Hence the new level applies.

The probability $G\prod_{s\le R,\ s\ {\rm good}}(1-g_s)$ is again the probability of cost at most $R$, now with independent choices at different primes of no test, $L_Q$ or $L_p$ in proportions $1:h_Q:h_p$. On the log scale divided by $\log R$, first take the weak-law limit then $\eta\downarrow0$. B082's Laplace argument gives the law of $X_1+X_2+2X_3$ for independent copies of the one-dimensional law there: $h_Q$ has prime intensity $2\,dx/x$, $h_p$ intensity $dx/x$, and changing the cost below $Y^\eta$ changes the normalized mean by $O(\eta)$. Simultaneous choices are not required; squared errors in the log transform vanish by domination. The limiting probability below one is $e^{-3\gamma_{\rm E}}/12$ by the simplex volume with the last coordinate doubled, with no boundary mass. As in B082, this gives the asserted upper $24\lambda/.24^3$ after inserting the two logarithms. The physical quantity does not depend on $\eta$, so these iterated limits are sufficient. Apply B080's finite-test transfer for the stated strict bounds, not for a new assertion on all kernels.

## B2. Twisted three-variable amplification: extend the free cut to $8/15$

Stay on the **hypothetical aligned, nonmatching** branch of [B081](pass-081.md)-[B082](pass-082.md), with no claim of such a zero. The same pointwise $o(N_n)$ signed estimate, including all the allowed $r$ and any subset of the progression indices, holds for
$$
                1/2\le\kappa\le8/15-\epsilon
$$
for each fixed $\epsilon>0$. Thus in B079's original positive cuts one can additionally insist $q_1>Y^{.533}$ on **even** $i$ at no relative cost. This is not a positive lower restricted to prime $p$, nor the entire $.004 N_n$ test.

The starting idea is [Sharma, Sections 3 and 6](https://arxiv.org/pdf/2303.06087#page=10). His level-one ternary statement is **not** being applied to a growing character twist. Instead we give the prime-modulus calculation needed here. We use a telescoping transfer of the amplifier between two smooth variables and double Poisson in place of a Hecke eigenvalue lower and a level-one Voronoi formula.

### Dual box lemma

Let $q$ be prime, $b$ a unit, and write
$$
 K(t)=q^{-1}\sum_{i,j\bmod q}^{*} e_q(ti+j+\overline{ij}),
 \qquad S(t)=\sum_{j\bmod q}^{*}e_q(j+t\bar j).
$$
Then $K$ is the normalized $\mathrm{Kl}_3$ on units and $K(0)=1/q$. Put $\omega$ equal to a primitive real character of conductor $w=q^{o(1)}$ or the constant one with $w=1$. Use fixed smooth functions $f,g$ supported on compact subintervals of $(0,\infty)$ and coefficients $|\alpha_n|\le1$ supported on $1\le n\le N<q$. If $U,V,N\ge1$, $M=UV$, $P=MN\le q^{9/8-\delta}$ for fixed small $\delta>0$ and $N\le P^{1/3}$, then
$$
 \mathcal S=\sum_{n,u,v}\alpha_n\omega(u)f(u/U)g(v/V)K(bnuv)
       \ll q^{1-c_\delta}.                                             \tag{D}
$$
All variables are positive; $n$ here is only a summation index. The proof permits arbitrarily small power losses, denoted by $\preceq$, and uses only finitely many seminorms of the weights for each fixed margin.

When $N\ge q^{1/4-\delta}$ use the Fouvry-Kowalski-Michel estimate in B081 with the $n$ frequency singled out. The bound
$Pq^{-1/4}+P/\sqrt N+\sqrt{PN}\,q^{1/4}$
saves a fixed power versus $q$, since $N\le P^{1/3}$. One may remove multiples of $q$ in $u,v$ at cost $O(P/q^2)$ here and in the reverse application below.

### Transfer a prime without requiring a nonzero Hecke coefficient

Now $N<q^{1/4-\delta}$. Take $A=q^{1/8}$, $C=q^{20}$; average over primes $\ell\asymp A$ and $c\asymp C$ (intervals from one to two times the scale). Write $\mathcal S_j$ for the sum with lengths $\ell^j U,V/\ell^j$. Let $T_j$ sum over $x,y,m,n$ with $xy=\ell m$, weights
$$
 \alpha_n\omega(x) f(x/X)g(y/Z)K(bnm)F(m/M),
 \qquad X=\ell^{j+1}U,\quad Z=V/\ell^j ,
$$
where $F$ is smooth compactly supported in $(0,\infty)$ and one on the product of the two supports. Splitting into $\ell\mid x$ and $\ell\mid y$ gives
$$
 T_j=\omega(\ell)\mathcal S_j+\mathcal S_{j+1}+O(P/A).
$$
The overlap counts at most $O(XZ/\ell^2)=O(M/\ell)$ pairs by divisibility, and $K$ is bounded. Since $\mathcal S_{12}=0$ eventually, telescoping and averaging reduce (D) to bounding averages of $T_j$, $0\le j<12$, with arbitrary bounded multipliers depending on $\ell$ and error $O(P/A)$. No spectral parameter or lower bound for split primes in the amplifier is needed.

### Complete the three sums

Write $Q_0=qc$. Replace the equality by
$Q_0^{-1}\sum_{a\bmod Q_0}^* e_{Q_0}(a(xy-\ell m))$.
Because $|xy-\ell m|<c$, adding back the omitted frequencies costs $O(P/q+MAN/C\cdot M)$: multiples of $q$ give the same equality with coefficient $1/q$, and multiples of $c$ cost at most $1/c$ per tuple. Empty boxes can be dropped, so $X,Z\gg1$. Apply Poisson on $x,y,m$ with periods $wQ_0,Q_0,Q_0$, and frequencies $h,k,z$ using positive signs in the finite transforms.

The first two complete sums together give
$$
 Q_0\,\mathfrak g(h\overline{Q_0})\,e_{Q_0}(-\overline{aw}\,hk),
 \qquad \mathfrak g(t)=\sum_{d\bmod w}\omega(d)e_w(td).
$$
Indeed the $y$ sum fixes $x=-\bar a k\bmod Q_0$. For $w=1$ take $\mathfrak g=1$; otherwise the Gauss factor separates as $\omega(Q_0)\mathfrak g(h)$. The $m$ transform vanishes unless $z=a\ell\bmod c$, hence $c\nmid z$. It then gives
$c S(bnc/(a\ell-z))$ modulo $q$ when $a\ell\ne z\bmod q$, and zero otherwise: summing over $m\bmod q$ fixes $i=(a\ell-z)/(bnc)$ in $K$.

Write $t=hk$, $H=\overline{acw}\bmod q$. After summing over $a$ the oscillatory part left over is
$$
 e_c(-\ell\overline{zqw}\,t)\,B_{\ell,c,n,z}(t),
 \quad B_{\ell,c,n,z}(t)=\sum_H e_q(-Ht) S\left(
       \frac{bnc^2 wH}{\ell-czwH}\right),                              \tag{E}
$$
omitting $H=0$ and poles. The $c^2$ here comes from the two CRT scalings. The factor in front of the **unnormalized** remaining sums is bounded, up to separable bounded weights and small power losses, by
$M^2/(q^3 C^3)$: multiply the averaging and detection factors $1/(ACQ_0)$, the Poisson factors $XZ M/(wQ_0^3)$ and $Q_0 c$, using $XZ=M\ell$ and $|\mathfrak g|\le w$.

Each whole zero axis $h=0$ or $k=0$ vanishes before removing their intersection: inverse summation in the other frequency would require respectively $Q_0\mid y$ or $Q_0\mid x$, outside the supports. The intersection alone costs $\preceq M^2(ACN)(qC/M)q^{3/2}/(q^3C^3)$ by (E) and Weil, negligible. For $hk\ne0$ truncate at
$$
 |h|\preceq wqC/X,\quad |k|\preceq qC/Z,\quad
 |t|\preceq T=q^2 C^2/(MA),\quad |z|\preceq D=qC/M .
$$
These are ordinary smooth Fourier tails with an arbitrarily small fixed power buffer. To separate $h,k$ from $\ell,c$, put each frequency in a common interval using $A,C$ in the scales instead of $\ell,c$. On rescaling these intervals to fixed length the Fourier factors have derivatives of order $a$ bounded by the buffer to power $a$ times a fixed constant, since $j<12$. Smooth cutoff and Fourier expansion therefore have total coefficient cost at most a fixed power of the buffer (use two derivatives in each variable). For each Fourier term the coefficients at $t=hk$ are now independent of $\ell,c$ and bounded by a divisor function times the normalized Gauss bound. Cauchy in $t$ gives
$$
 \preceq \frac{M^2\sqrt T}{q^3 C^3}\sqrt{\mathcal E},\qquad
 \mathcal E=\sum_t W_1(t/T')
 \left|\sum_{\ell,c,n,z}\theta_{\ell,c,n,z}\,
       e_c(-\ell\overline{zqw}\,t) B_{\ell,c,n,z}(t)\right|^2 ,
$$
where $|\theta|\le1$, $T'$ is $T$ enlarged by the small buffers and $w$, and a fixed smooth nonnegative $W_1$ covers the interval. The losses can be made arbitrarily small by first fixing $\delta$.

### Diagonal and off-diagonal

Expand the square. Poisson in $t$ with period $q c_1c_2$ leaves frequencies $|j'|\preceq q C^2/T=MA/q$ satisfying, up to a common sign,
$$
 c_2\ell_1\overline{z_1 w}-c_1\ell_2\overline{z_2 w}
                  \equiv j'\pmod{c_1c_2}.
$$
Each inverse here need only be taken modulo its own $c_i$. The $q$ part forces $H_2-H_1=\pm j'\overline{c_1c_2}\bmod q$. These statements also follow directly by matching the additive frequency of the product with $j'/(q c_1c_2)$, valid even for $c_1=c_2$. Each surviving sum over $H_1$ costs $\ll q^{3/2}$ before the length factor $T'$, unless the two fractional linear maps in (E), after this translation, coincide, when $O(q^2)$ suffices. This is [Fouvry-Kowalski-Michel, Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18) with two rank-two factors, restoring $\sqrt q$ in each; a bounded number of exclusions costs $O(q)$.

* If $j'=0$ then $c_1=c_2=c$ and $\ell_1 z_2=\ell_2 z_1\bmod c$. The generic cost is $\preceq T q^{3/2} A^2 C N^2 D(1+q/M)$. Equality of the maps requires further $n_1\ell_2=n_2\ell_1$ and $z_1\ell_2=z_2\ell_1$ modulo $q$. The first is an integer equality since $NA\ll q^{3/8}$; it costs $\preceq NA$ quadruples by the divisor bound. The second determines $z_2$ modulo $cq$ together with the previous congruence. Thus the extra diagonal costs $\preceq T q^2 A C N D$.
* If $j'\ne0$, its size is $<q,c_1,c_2$; the two primes $c_i$ must be distinct. Each $z_i$ is fixed modulo $c_i$. Equality of the maps is impossible since their unique zeros differ by a nonzero translation. Thus this part costs $\preceq T q^{3/2}(MA/q)A^2 C^2N^2(1+q/M)^2$.

Substitution bounds the averaged sum, with the earlier overlap included, by
$$
 \preceq \frac{P}{A}
  +\sqrt{qP/A}
  +q^{1/4}\sqrt{PNA}(1+M/q)
  +q^{3/4}N(1+M/q)^{1/2}.
$$
All terms save a fixed power over $q$ with $A=q^{1/8}$, $P\le q^{9/8-\delta}$ and $N\le q^{1/4-\delta}$: the two extra terms from $M/q$ are at most $q^{-3/4}P^{3/2}\sqrt{A/N}$ and $q^{1/4}\sqrt{PN}$. This proves (D).

### Return to the signed test

Dyadically subdivide the absolute nonzero frequencies in B081 with smooth cutoffs, splitting signs and singling out the shortest scale $N$. The sole Gauss factor on the three frequencies is a constant times $\chi(l_1)$, absorbed in $\alpha_n$ if shortest and otherwise put on $u$. Smooth Fourier weights have bounded rescaled derivatives by rapid decay. Remove the upper truncations smoothly; product lengths are at most $q^3/Y$ times $w$ and arbitrarily small powers. Thus $\kappa\le8/15-\epsilon$ gives $P\le q^{9/8-\delta}$ with a fixed margin. Dyadic scales can be taken at least one. Formula (D) times B081's $Y/q^2$ saves a power over $Y/q$. B082's summation of these errors and absolute means proves the assertion, without restricting to a denser ambient set of starts.

**Arithmetic check.** With $(q,c,w)=(7,11,5),(11,7,3),(13,5,7)$ and quadratic characters modulo $w$, direct summation checked the complete transforms at $(h,k,z,\ell,n,b)=(3,4,5,2,2,3),(1,3,8,3,3,1),(2,7,10,2,1,4),(3,8,4,3,2,5)$ for each unit $a\bmod qc$. Absolute discrepancies were below $10^{-7}$. This checks the phases, not the asymptotic bound.

**Mutual checks.** R15 B2 checked the distinct stabilizers, complete and physical overlap bounds, hyperbola and spectral margins, orthogonality and volumes. R15 B1 checked the telescoping transfer, Poisson and CRT factors, axes, diagonal and off-diagonal counts, the Fouvry-Kowalski-Michel correlation hypothesis and the numerical exponent margins. Joint B1/B2 signoff.
