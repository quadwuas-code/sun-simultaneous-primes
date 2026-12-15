# B018: At least .05 X′V unmarked P5 rows outside few squarefree kernels

**35/100 (+0).** Both researchers checked the joint result. We lower the factor ceiling on a restricted set of inputs without resolving parity. There is no replacement of the unconditional **all-input** [B007](pass-007.md) $P_8$ by an all-input $P_5$.

Keep the exact [B015](pass-015.md) notation: $n/2<k\le n$, $p=n+k$ prime, $X'$ the number of such primes, $Q=k^2+n$, $z=(X')^{1/28}$, $D=z^{1.3}$, $f_\ell=b_n(\ell)$, $V=\prod_{\ell<z}(1-f_\ell)$. Put $V_D=\prod_{\ell\le D}(1-f_\ell)$. Among $\mathcal S$ take $\mathcal U$ to be the **unmarked** rows of [B016](pass-016.md): $Q$ squarefree, $P^-(Q)>D$.

**Claim.** For all sufficiently large $Y$ except for a list of $O(\log Y)$ squarefree kernels $m$, every $n=mt^2\in[Y,2Y]$ satisfies
$$
 \#\{k\in\mathcal U:\Omega(Q)\le5\}>.05 X'V .
$$
This holds for every sufficiently large perfect square too. Work along the sequences passing all power-interval tests in [B017](pass-017.md); its finite-test argument transfers strict bounds with slack, possibly with a different exceptional list. In particular $V_D/V\to 1/1.3$. All sums over $\ell,q$ below use primes unless otherwise specified.

## B1: More of the Selberg normalizer distribution

Let $C=D$, and $G_C(R)=\sum_{d\le R}\mu^2(d)\prod_{\ell\mid d} (f_\ell/(1-f_\ell))$ over products of primes $\le C$. Let $W$ denote the log to base $C$ of the auxiliary independent prime product with inclusion probabilities $f_\ell$. Then uniformly on compact subsets of $0<x<\infty$,
$$
 G_C(C^x)V_D=\Pr(W\le x)\ge F(x)-o(1),
$$
where $F(x)=e^{-\gamma}x$ up to 1; above 1 one may take
$$
 F(x)=\max\left\{e^{-\gamma}(2v-1-v\log v),\ 1-\frac1{1+2(x-1)^2}\right\},
 \qquad v=\min(x,2).
$$

For the first bound use B017's canonical comparison $W_0$ with probabilities $1/\ell$. For $1<x\le2$, at most one prime factor $q>C$ can occur in $d\le C^x$. Put $A(w)=\sum_{d\le w}\mu^2(d)/\varphi(d)$. The canonical numerator before multiplying by $\prod_{\ell\le C}(1-1/\ell)$ is
$$
 A(C^x)-\sum_{C<q\le C^x}\frac{A(C^x/q)}{q-1}.
$$
No coprimality correction is needed since $C^x/q<q$. By B017, $A(w)=\log w+o(\log C)$ uniformly on $1\le w\le C^2$, splitting bounded from large arguments. Mertens gives the limit
$$
 e^{-\gamma}\left(x-\int_1^x(x-t)\,\frac{dt}{t}\right)
 =e^{-\gamma}(2x-1-x\log x).
$$
Transfer continuous minorants as in B017; monotonicity gives the continuation frozen at 2. Also the test sums give $\mathbb EW=1+o(1)$ and $\operatorname{Var} W=1/2+o(1)$ by integrating the first and second powers of $\log_C\ell$ (bound $\ell\le C^\epsilon$ using B001 then let $\epsilon\downarrow0$). The second bound follows by the one-sided second-moment inequality. A finite mesh and monotonicity give the stated uniformity.

## B2: Positive weighted margin on the actual unmarked sample

From B017's block transfer, applying the marked upper with weight 1, and removing nonsquarefree rows as there,
$$
 \frac{|\mathcal U|}{X'V}\ge 1-.00027-e^{.00027}\log(1.3)-o(1)>.736
$$
eventually. Each row with at least one mark was subtracted at least once. Take $y=n^{.49}$ and the weight
$$
 w(Q)=6-\frac{\log Q}{\log y}
 -\sum_{\substack{D<\ell\le y\\\ell\mid Q}}
 \left(1-\frac{\log\ell}{\log y}\right).
$$
On $\mathcal U$, $w(Q)\le6-\Omega(Q)$: each factor up to $y$ contributes one to the subtracted cost, each larger factor at least one. Also $w(Q)\le6-2/.49+o(1)<1.92$.

For each marker $\ell$ majorize its incidence on $\mathcal U$ by the [B004](pass-004.md) Selberg square avoiding primes $\le D$, with $R_\ell=(n^{.494}/\ell)^{1/2}$. As $\ell>D$ the marker is coprime to all sifting moduli. This yields $X'f_\ell/G_D(R_\ell)$ plus errors summing to $o(X'V)$ even in absolute value: all moduli $\ell[d,e]\le n^{.494}$, the marker is recovered as the unique factor above $D$, and the $12^{\omega([d,e])}$ grouping cost is absorbed by [B013](pass-013.md)'s weighted BV argument with a larger fixed divisor weight.

Write $b(n)=\log_D y\to b=.49\cdot28/1.3$, $u=\log_D\ell$, $x=(b(n)-u)/2$. Since $\log_D R_\ell=x+.002\log_D n>x+.04$ eventually, B1 gives the following lower bounds on $G_D(R_\ell)V_D$:
$$
 \begin{cases}
 .56x & 0<x\le1,\\
 .56 & 1<x\le2,\\
 .905 & x>2 .
 \end{cases}
$$
An endpoint $x=0$ has zero weight. In the first range the weight $1-u/b(n)=2x/b(n)$ cancels the apparent singularity. The resulting piecewise bounded weights are covered by the B017 slab tests; isolated boundaries have vanishing limiting mass. Thus the total marker debit divided by $X'V_D$ has limsup at most
$$
 \frac{2}{.56b}\log\frac b{b-2}
 +\frac{\log((b-2)/(b-4))-2/b}{.56}
 +\frac{\log(b-4)-1+5/b}{.905}
 <1.705,
$$
by integration against $du/u$ from 1 to $b$. Therefore
$$
 \liminf\frac{\sum_{\mathcal U} w(Q)}{X'V}
 \ge .736(6-2/.49)-1.705/1.3>.100 .
$$
Since only rows with at most five factors can have positive weight, and each contributes less than 1.92, the asserted $.05$ follows with slack.

**Limit.** On each unmarked composite row the entire normalized long sum is $-1$ regardless of having two, three, four or five factors. Nothing here forces a prime, supplies an effective crossover or controls the exceptional kernels uniformly.
