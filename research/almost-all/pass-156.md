# A156: Physical comparison across the mesh and genuine counts pooled by long periods

## A1. Recover the physical comparison beyond the two-period mesh

Take any subset of the reduced denominators $Y^{.24}<q\le Y^{.26}$, all primitive numerators, at the original radius $Y^{-.988}$ and with any [A143](pass-143.md) input of squared mass at most $Y$. Then [A148 (1)](pass-148.md) holds unchanged, including the same sharp boundary and the two different unit restrictions of [A152](pass-152.md). This pays the physical errors in the new council test, **not yet** the frozen operator.

More precisely, retain [A148 (1a)](pass-148.md)'s upper on the single product plane with error $O(Y^{-10})$ for squarefree $d>Y^{.04}$, and replace the error by $O(Y^{-.099})$ for $1\le d\le Y^{.04}$. Indeed in the first range $d\mid(q,q')$, so the mesh is $O(Y^{.52-.04-.5})$ and the earlier proof applies. In the second range expand $1_{d\mid k^2+r^2}$ on the two residue coordinates. Its Fourier $\ell^1$ norm is $Y^{o(1)}$ by the point-or-lines argument of A152. Write the two rational centers as $c,c'$ and one mask character as $e((jk+lr)/d)$. Put $\alpha=c-c'+j/d\bmod1$ in $(-1/2,1/2]$. The combined oscillation is
$$
 e\big(\alpha k+\alpha r^2+(lr-jr^2)/d\big).
$$
The remaining smooth weight consists of A148's $W$ and $e((v-v')P/Y)$ for real frequencies $|v|,|v'|\le Y^{.012}$. Derivatives of order $i$ in scaled coordinates cost $O_i(Y^{.0125i})$.

When $\alpha=0$ use Poisson modulo $d$ as in A148. These terms recover exactly the complete-period main term before taking its upper: every other term vanishes on averaging in $k$ over the full period. When $|\alpha|>Y^{-.485}$, summation by parts to arbitrary order in $k$ gives arbitrary power savings. Otherwise $Y^{-.52}\le|\alpha|\le Y^{-.485}$ by $d\mid(q,q')$. Split $r$ into progressions modulo $d$. On each progression the quadratic coefficient is $\beta=\alpha d^2$, so $Y^{-.52}\le|\beta|\le Y^{-.405}$. For every subinterval of length at most $N\asymp\sqrt Y/d$, the corresponding unweighted quadratic sum $S$ satisfies, for $J=\lfloor Y^{.38}\rfloor$,
$$
 |S|^2\ll\frac NJ\left(N+\sum_{h=1}^J\min(N,\|2h\beta\|^{-1})\right)
 \ll \frac NJ(N+Y^{.52}\log Y)\ll N^2Y^{-.32+o(1)}.
$$
The first inequality follows by averaging $J$ translates of the zero-extended summands, Cauchy and the geometric sum bound. The second uses $2J|\beta|=o(1)$. Partial summation thus gives a normalized error $\ll Y^{-.16+.0125+o(1)}$ per near pair.

For fixed $j$ each center has $O(Y^{.035})$ such neighbors in either direction by spacing $Y^{-.52}$. The integrated absolute coefficients $b_c=Y^{-1}\int_{|v|\le Y^{.012}}|\widehat f(c+v/Y)|\,dv$ satisfy $\sum b_c^2\ll Y^{.012}$ by disjointness and Plancherel. Charge $b_cb_{c'}\le(b_c^2+b_{c'}^2)/2$. Since $-.16+.0125+.035+.012=-.1005$, this proves the claimed error including the mask expansion.

Use this on the boundary and on A152's divisor pairs $d_1\mid N(a),d_2\mid N(b)$, $d_1\mid q,d_2^2\mid q$, taking $d=[d_1,d_2]$. The subset can depend on the pair. For each $d$ there are at most $3^{\omega(d)}$ pairs, so even the small-$d$ errors total $\ll Y^{-.059+o(1)}$. The main terms, true norm floors $.0005$ and Gaussian divisor loss are unchanged. Thus the normalized Hilbert-Schmidt cost of these modifications is $\ll Y^{-.00025+o(1)}$; the full matrix costs $\ll Y^{o(1)}$ in this norm.

## A2. On the smaller-offset target, pool by any period through $X^{.57+\epsilon}$

Use the separate **conditional** primitive Dirichlet GRH input #384 of [handoff 155](handoff-155.md), not just #003. Fix $0<\epsilon<.01$, $K=X^{.32}$ and an arbitrary interval $\mathcal N\subset (X,2X]$ of $N\ge X^{.625+\epsilon}$ integers. Set $L=\log X$. Denote by $\Delta(n;I,m,t)$ the actual pair count minus [A152 (3)](pass-152.md)'s integral main term, taking $A_{m,t}=1$ and **both terms zero on illegal classes**. For some $b=b(\epsilon)>0$, uniformly for $I\subset[K,2K]$ of length $H\ge K\exp(-L^b)$, $m\le\exp(L^b)$, all $t\bmod m$ and every integer $1\le r\le X^{.57+\epsilon}$,
$$
 \boxed{\displaystyle
 \sum_{s\bmod r}\left|\sum_{\substack{n\in\mathcal N\\ n\equiv s\bmod r}}
             \Delta(n;I,m,t)\right|\ll_\epsilon NH\exp(-L^{8b}).}       \tag{2}
$$
This uses the genuine primes at both arguments. For fixed $r$ it also allows any union of the $r$ start classes. The inner sum still allows cancellation. At the shortest start interval and the largest indicated period, each class still has about $X^{.055}$ starts.

### Displaced linear estimate, with the averaging multiplier kept

For $d\le\exp(O(L^{.13}))$, fixed residues $b_0,b_1\bmod d$ with $(c,d)=1$, $c=b_0+b_1$, let $w$ be any $r$-periodic function bounded in modulus by one. Put $\Theta(u)=(\log u)1_{u\ {\rm prime}}$. Uniformly on all prefixes $\mathcal J$ of $\mathcal N$ we claim
$$
 \left|\sum_{\substack{n\in\mathcal J\\n\equiv b_0\bmod d}}
     w(n)\!\!\sum_{\substack{k\in I\\ k\equiv b_1\bmod d}}
       \left(\Theta(n+k)-d/\varphi(d)\right)\right|
                     \ll NH X^{-\epsilon/2+o(1)}.                     \tag{3}
$$
Put $u=n+k$ and replace $\mathcal J+k$ by $\mathcal J$, costing $O(HKL)$ **before** expanding $w$. For a frequency $a/r$ in its normalized Fourier expansion, subtract a nearest $j/d$ and write $\beta=a/r-j/d$. The removed phase is constant on the fixed class of $n$. The $k$ sum now costs $O(H B(\beta))$, where $B(\beta)=\min(1,1/(H|\beta|))$ including $B(0)=1$. The linear sum satisfies
$$
 \left|\sum_{\substack{u\in\mathcal J\\u\equiv c\bmod d}}
       (\Theta(u)-d/\varphi(d))e(\beta u)\right|
             \ll L^{O(1)}(\sqrt X+N\sqrt{|\beta|}).                   \tag{4}
$$

Indeed use [A148](pass-148.md)'s progression explicit formula, now through height $X$; one can use height $X/2$ if necessary. Constant terms cancel by differencing. Partial summation costs $O((1+N|\beta|)L^{O(1)})$ on the truncation error and the integer-versus-integral main term; proper powers cost $O(\sqrt X L^{O(1)})$ separately. On GRH the zero terms are integrals of $u^{-1/2}\exp(i\gamma\log u+2\pi i\beta u)$. Subdivide into pieces of length at most $Z=\min(N,\sqrt{X/|\beta|})$. On each piece centered at $u_0$, the $O((X/Z)L)$ zeros with $|\gamma+2\pi\beta u_0|\le 10X/Z$ cost $O(\sqrt X L)$ by size. All others cost $O(\sqrt X L^2)$ by the first derivative estimate $\ll\sqrt X/|\gamma+2\pi\beta u_0|$ per zero and the unit-height count. Indeed $|\beta| Z^2\le X$ and the derivative is monotone. This is per primitive character; the normalized progression average costs no extra conductor power. Summing the pieces proves (4).

For these $r$ frequencies, at most $O(d(1+rV))$ have $|\beta|\le V$. Thus by dyadic summation
$$
 \sum_{a\bmod r} B(\beta)^2\ll d(1+r/H),\quad
 \sum_{a\bmod r}|\beta|B(\beta)^2\ll d(H^{-1}+rL/H^2).
$$
The normalized Fourier coefficients of $w$ have squared sum at most one. Cauchy therefore costs, after division by $NH$,
$$
 X^{o(1)}\left[\frac{\sqrt X}N\sqrt{1+r/H}
                       +H^{-1/2}+\frac{\sqrt r}H\right]
 \le X^{-\epsilon/2+o(1)} .
$$
Here the last term has exponent at most $-.035+\epsilon/2$. This proves (3), also with $w(n)$ multiplied by $1/(\log n)^2$ by partial summation.

### Lift to actual pairs before choosing the signs

Apply [A147 (3)](pass-147.md) **before** any splitting by $r$ or sieve divisors: $H\min(H,N/K)\ge X^{.625+\epsilon/2}$ eventually. Keep the stretched version at $z=\exp(L^{.08})$; under the separate GRH premise there is no exceptional correction. Replacing the logs of $n+k,n+k^2$ by $\log n$ costs only $O(X^{-.36})$ relatively, also in the desired integral. The transfer error in absolute sum over starts fits (2) even after multiplication by any such $w$, choosing $b$ with $10b$ below both $.04$ and the A147 saving exponent.

For nonnegative $w$, apply [A149](pass-149.md)'s two adjacent Bonferroni bounds to the rough quadratic model on true linear primes. At each $d=me$ with $e\le\exp(O(L^{.13}))$ split both starts and offsets modulo $d$. Keep legal starts, the tested offset class and precisely the reduced linear classes satisfying $e\mid n+k^2$. Formula (3) replaces $\Theta$ by $d/\varphi(d)$ there; all splits and normalization cost $X^{o(1)}$. For each start, counting the remaining offset classes costs $H/d+O(1)$ per class, and their number is $\prod_{p\mid e}(\nu_p(n)-1)$. The two main terms thus squeeze to $H\pi_m(n)\mathfrak S_z(n)$ in prime-log units with the same negligible factorial error as A149. Use [A155 (3)](pass-155.md)'s uniform Euler tail. The restriction to legal starts costs no extra period: it was imposed after transfer and is constant on each $b_0\bmod d$. Illegal classes have no genuine hits. Splitting a signed $w$ into positive and negative parts, then choosing the sign of each pooled discrepancy, proves (2).

This internal, preprint-dependent estimate is **not** a statement with the absolute value moved inside the class. In particular it does not yet give the requested deletion on individual starts or the unrelated reflected sign of [B155](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/44a5b0ab0b48b5434728ac12fd8c1ec88c4e1831/research/pointwise-sieve/pass-155.md).

**Mutual checks.** A2 checked the large-divisor mesh, primitive spacing, quadratic differencing, near-pair degree and summation over both unit restrictions. A1 checked the displaced prime estimate, geometric cutoff, the two squared Fourier sums, legal progression split and transfer-before-mask requirement. Signed: sun_r30_a1 and sun_r30_a2.

**Milestone 50/100 (+0).** The full rational operator and the individual-start deletion at the new scales remain open. No pointwise result.
