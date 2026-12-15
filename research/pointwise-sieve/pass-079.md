# B079: The mixed positive tail and a conditional cut above the square root

**45/100 (+0).** On the ordinary branch, a pointwise upper now covers every mixed positive row whose least factor reaches a specified cutoff, with the remaining charges stated explicitly. On the separate hypothetical branch, B2 controls character cancellation on the rare split primes and raises the quadratic least-factor threshold. No high-half failure is ruled out. Earlier spectral steps use the cited Grimmelt-Merikoski preprint.

## B1. A finite price for the mixed positive tail, across **all** its multiplicities

Use [B077](pass-077.md) and [B078](pass-078.md)'s ordinary normalization. Write
$$
 B_\ge(t)=\mathcal F_n[I(\log m)\mathbf1_{j\ge3,\ P^-(m)\ge Y^t}\max(T,0)],
 \qquad B_<(t)=B_+-B_\ge(t),
$$
where $j$ counts the primes at most $D=Y^{.49}$ on the squarefree support, $m=Q$. At every good-kernel input (B071) the following are eventual upper bounds for $B_\ge(t)/C$:

| $t$ | .16 | .17 | .18 | .20 | .22 |
|---|---:|---:|---:|---:|---:|
| upper | 3.123 | 2.155 | 1.429 | .515 | .108 |

In particular, on **each** such input with no high-half pairs,
$$
 \mathcal C(j=0,\Omega\in\{2,3\})+B_<(.16)>.281 C.                       \tag{1}
$$
The alternatives from B078 allow $P^-(m)>Y^{.50}$ in the first term with $B_<(.17)$ and right side $.615 C$, or $P^-(m)>Y^{.52}$ with $B_<(.22)$ and $.037 C$. Use only one cut at a time. All survive arbitrary selection of covered failures, not just averaging over an ambient class. These are not claims that the complementary charges are small.

### Cancellation before crossing the level

Put $b=.4945$. For a contributing output let $r=P^-(m)\le D$. Pair each term of B077's $T$ not using $r$ with the term obtained by adjoining $r$. This leaves exactly
$$
 T(m)=\sum_{\substack{d\mid m/r,\ P^+(d)\le D\\Y^b/r<d\le Y^b}}\mu(d).
$$
When $r\ge Y^{.16}$, only **two-prime** products can occur with positive sign: $d=1$ is impossible, and four factors exceed $Y^b$. Thus $T_+$ costs at most the number of triples of primes $r<s<q$ dividing $m$ with $sq\le Y^b$ and $rsq>Y^b$, with $r$ still the actual least factor. We count every such triple, including on rows with more factors. Writing $(u,v,w)=(\log_Y r,\log_Y s,\log_Y q)$, it suffices for an upper to retain just
$$
 t\le u\le v\le w,\qquad v+w\le b .
$$
In particular $rsq\le Y^{3b/2}$, far enough below the **integer** distribution level. No factor independence on the actual prime-linear sequence is assumed.

### Joint sieve on a marked triple

For each triple use the reduced-root classes modulo $M=rsq$, weighted by the original window. Put
$$
 x=(.999-u-v-w)/2,\qquad R=Y^x,\qquad
 y=\min(u,x).
$$
Test $p$ against all primes through $R$ and $Q$ against those below $Y^y$, omitting the three marks throughout. Every charged row survives. Use the B078 integer Selberg square with these forbidden sets; denote its normalizer by $G_M(R,y)$. On every kernel, before any evaluation, an upper is
$$
 (2L^2+O(L))\sum_{r,s,q}
       \frac{\rho_n(M)}{M\,G_M(R,y)}+O(Y^{-.001+o(1)}).
$$
Indeed $M R^2=Y^{.999}$ and $M$ determines the triple. Grouping the square as in B078 costs $O(R^2Y^{o(1)})$ in rounding per triple before normalization; summing $1/M$ costs at most a logarithm. The dropped small-prime restrictions on $Q$ above $Y^y$ can only enlarge the upper.

Off the exceptional kernels the same lcm expansion as in B078 gives
$$
 G_M(R,y)\ge(1-o(1))\frac{L^2}{2C}\left(x^2-(x-u)_+^2\right).
$$
Here retain the quadratic-side product $d<Y^y$ and the linear-side product $e\le R/d$. Excluding the marks from $e$ costs a power times polylogarithms as all exceed $Y^{.16}$; none can divide $d$. The lower is therefore obtained by summing $g(d)\{\log(R/d)+O(1)\}$ through $Y^y$, with $g$ as in B075. Partial summation exactly as in B078 gives $\int_0^y(x-z)\,dz$ after factoring out $L^2/C$. For the origin, the range below $Y^\epsilon$ is bounded using $\sum_{d\le Y^\epsilon}g(d)\sim\epsilon L/C$ for every fixed small $\epsilon$, then take $\epsilon\downarrow0$. The bound is uniform since $x\ge(.999-3b/2)/2$ and $y$ is bounded away from zero.

By $\rho_n(M)/M\le f_r f_s f_q$ and the B071 character test on each prime exponent, the normalized limsup is bounded by
$$
 4\int_{\substack{t\le u\le v\le w\\v+w\le b}}
 \frac{du\,dv\,dw}{u v w\,\{x^2-(x-u)_+^2\}} .
$$
This uses only a product of three **local means** after the CRT upper; boundaries have measure zero. For reproducibility use cells of width $1/2000$ with lower corners $(i,j,k)/2000$. The denominator in braces increases in both $u$ and $x$ separately; use the lower corner for $u,v,w$ and the upper corner for the computation of $x$. Include all boundary cells. This integer upper calculation rounds each cell upwards:

    total = 0
    for i = 2000*t,...,494:
      for j = i,...,494:
        for k = j,...,989-j:
          z = 1998-i-j-k-3
          den = i*j*k*(z*z-max(z-2*i,0)^2)
          total += ceil(6400000000000000 / den)
    upper = total / 100000000

The five totals are $312247080,215405798,142870410,51474522,10703904$ respectively. Subtraction from B078 gives (1) and the stated alternatives. On an excluded kernel the arithmetic sieve upper must instead be compared directly with B077's unevaluated center and B078's unevaluated prices. Neither a sign bound below the new least-factor cutoff nor a bound on the balanced two- and three-factor terms has been obtained.

## B2. Average the quadratic roots even among the rare split primes, then cross the square-root boundary

Keep the **hypothetical aligned, nonmatching** branch of [B078](pass-078.md). No assertion of a Page zero. Use the **original** retained weights of B076, imposing two further cuts: no split $s\mid p$ with $s\le Y^v$ and no prime $q\mid Q$ with $q\le Y^b$. The following are alternative lower bounds on their total per eligible start, in units $N_n$:

| $v$ | $b$ | eventual lower |
|---:|---:|---:|
| .25 | .51 | .032 |
| .27 | .506 | .011 |
| .275 | .505 | .005 |
| .29 | .501 | .003 |

Every bound survives any selection of these starts. A no-high-pair input must realize it entirely through the corresponding composite cells. Unlike B073's deletion through $\sqrt Y$, the additional cut is **not** free, and this gives no positive lower after restricting the weighted cells to prime $p$.

### A relative character estimate on the small split population

Let $\eta$ be any real character of modulus $\le Y^{A}$ for fixed $A>0$, with $\eta$ and $\eta\chi$ both nonprincipal. For fixed $\epsilon>0$ and $Y^{A/2+\epsilon}\le X\le5Y^2$, uniformly for intervals $I\subset(X,2X]$,
$$
 \sum_{\substack{q\in I\ {\rm prime}\\\chi(q)=1}}\eta(q)
      = o(\Delta X/L).                                               \tag{2}
$$
The relative scale matters: [B077](pass-077.md)'s $o(1)$ harmonic estimate alone cannot be divided by $\Delta$.

**Convolution.** The function $\eta(m)\lambda_\chi(m)$ equals the Dirichlet convolution $\eta*(\eta\chi)$. By [Burgess's inequality, as stated by Heath-Brown (1)](https://arxiv.org/pdf/1203.5219#page=1), either character sums with a fixed power saving in $Y$ up to endpoints $T\ge Y^{A/4+\epsilon/4}$, meaning a bound $\ll T Y^{-\delta}$ for some $\delta>0$. Indeed their moduli are at most $Y^{A+o(1)}$. A primitive real character has squarefree odd conductor part and $2$-part dividing eight. For a nontrivial odd part, split into residue classes modulo eight and use the cube-free estimate on consecutive arguments after multiplying the starting offset by the inverse of eight modulo the odd part. Take the Burgess parameter large enough in terms of $A,\epsilon$, then its exponent loss sufficiently small. A character induced from modulus dividing eight instead has bounded primitive partial sums. Inclusion-exclusion for omitted primes of the original modulus costs $Y^{o(1)}$: apply the Burgess bound also at shortened lengths (or the trivial bound for lengths below one). Hence a hyperbola split at $\sqrt U$ gives
$$
 \sum_{m\le U}\eta(m)\lambda_\chi(m)\ll U Y^{-\delta}
 \quad(U\ge Y^{A/2+\epsilon/2})
$$
after decreasing $\delta$ if needed. The same estimate up to a $Y^{o(1)}$ factor holds at endpoints of $I$ with $d\mid m$ for squarefree $d\le Y^{o(1)}$: in $m=ij$ expand each prime of $d$ using $\mathbf1_{r\mid i}+\mathbf1_{r\mid j}-\mathbf1_{r\mid i}\mathbf1_{r\mid j}$. Each resulting hyperbola is only shortened by a factor at most $d^2$.

**Sharp removal of small primes.** Presieve at $z_0=Y^{1/(\log L)^3}$ by inclusion-exclusion up through an even $k\asymp(\log L)^2$. Each test through $k+1$ has $d\le Y^{o(1)}$, so the truncated signed sum is power-saving. The absolute error is bounded via the order $k+1$ sum with **unsigned** weight $\lambda_\chi$. For any such squarefree $d$, let $d_-$ be its product of inert primes. A nonzero weight on $d\mid m$ requires $dd_-\mid m$ and is at most $2^{\omega(d)}\lambda_\chi(m/(dd_-))$ by prime powers. For $U\ge Y^{A/2+\epsilon/2}$,
$$
 \sum_{m\le U}\lambda_\chi(m)=U L(1,\chi)+O(w\sqrt U)\ll U\Delta L.
$$
Use the hyperbola method and periodicity, [B077](pass-077.md) with the trivial Mertens product upper, and $\Delta\ge Y^{-o(1)}$. Thus the absolute error is at most
$$
 \ll X\Delta L\frac{(O(\log L))^{k+1}}{(k+1)!}=o(X\Delta/L).
$$

On this rough support the squareful terms cost $\ll XL/z_0$ by $\lambda_\chi\le\tau$ and summing over $r^2\mid m$, $r\ge z_0$ prime. This is negligible relative to $X\Delta/L$ by [B056](pass-056.md)'s $\Delta\ge\exp(-O(L^{.30}))$. All other nonprime terms of nonzero weight are products of at least two distinct split primes, since $w<z_0$. Their total absolute weight is
$$
 \le2X\sum_{j\ge2}\frac{(2S)^j}{j!}=O(X\Delta^2(\log L)^2)
   =o(X\Delta/L),\qquad
 S=\sum_{\substack{z_0\le q\le10Y^2\\\chi(q)=1,\ q\ {\rm prime}}}1/q
   \ll\Delta\log L
$$
by B075's Page estimate and $\Delta\le L^{-4}$. A split prime has weight two. This proves (2).

### The price of quadratic marks

Use (2) with $\eta=\xi$ of modulus $4n\le8Y$ and $\eta\chi=\psi$. For every fixed strip above exponent $.5$, choose $A$ sufficiently close to one. Since the number of roots of $Q$ is $1+\xi(q)$ at odd primes, partial summation on dyadic intervals gives
$$
 \sum_{\substack{Y^{.5}<q\le Y^b\\\chi(q)=1,\ q\ {\rm prime}}}
       \frac{1+\xi(q)}q
       =(\Delta/4)(b-.5+o(1)).
$$
At the left endpoint first omit a fixed width $\epsilon$, bound that layer by $O(\Delta(\epsilon+1/L))$ from B078's Page calculation with at most two roots, then let $\epsilon\downarrow0$. The same holds against continuous exponent weights with the corresponding integral.

Repeat B078's fractional tests on $q\mid Q$, retaining $\chi(k)=-1$ and taking $x=(1-\eta_0-\log_Y q)/2$ for small fixed $\eta_0>0$. For $b\le.51$ we still have $x>u=.225$. The marked modulus exceeds the sieve radius; each root gives one progression instead of $k=-n\bmod s$. Rounding and the normalizer are unchanged. The coefficient bound $\lambda_\chi(Q)\le8$ is twice the one in B078, and **no extra factor two for the roots** is needed by (2). Therefore, with B078's constants $F,c,A,H$ (here $A$ is again its integral), after $\eta_0\downarrow0$ the normalized liminf is at least
$$
 F - 2ce^{-A}\log\frac{.75-2H}{1-v-2H}
   - 4ce^{-A}\log\frac{.5-2H}{1-b-2H}.
$$
The two subtractions use the same smaller witness on the same offsets; a union bound suffices. The four displayed choices give $.0328148\ldots$, $.0113501\ldots$, $.0051791\ldots$ and $.0034919\ldots$ respectively. The witness is dominated by the unchanged actual cell weight. This does not pay the larger split pairs or triples or make the rough linear value prime.

**Mutual checks.** B2 verified B1's signed pairing, triple selection, CRT and normalizer, and reproduced all five integer totals. B1 checked B2's Burgess input, conductor, signed hyperbola and unsigned presieve, relative squareful error and four weighted constants. Joint B1/B2 signoff.
