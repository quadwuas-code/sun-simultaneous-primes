# A033: Uniform positive row density in each prescribed class, and a triple-only obstruction

Use [A031](pass-031.md)–[A032](pass-032.md)'s fixed positive squarefree $m$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $L=\log X$, $P=mr^2+k$, $Q=mr^2+k^2$. Take any of [A030](pass-030.md)'s intervals of lengths $R\ge\sqrt X/L^A$ in $r$, $H\ge X^{.49}/L^A$ in $k$, and any legal pair $(a,b)$ modulo squarefree $W\le L^A$. Throughout, $m,A$ are fixed. The normalization
\[
 C(W)=\frac{W^2}{N_{PQ}(W)}
 =\prod_{p\mid W}\frac{1}{(1-1/p)^2\bar f_p}
\]
uses the [A022](pass-022.md) joint local averages over **both** variables, not the density on a specific row.

## A1: Recovering rows without losing a factor depending on the modulus

Call a pair successful if it meets A032's final conditions: $Q$ prime, $P$ squarefree with $\Omega(P)\le3$, $P^-(P)\ge X^{.0808}$, at most one prime factor $\le X^{.210}$ and, if there are three, $X^{.347}<P^+(P)<X^{.700}$. Write $U_r$ for the number of successful $k\equiv b\bmod W$ in the window at $r\equiv a\bmod W$ and
\[
 B_{r,W}=\prod_{\substack{p\mid r(mr^2+1)\\p\nmid W}}(1+10/p),\qquad Y=H/W .
\]
We obtain, **uniformly**, at least $\gg_{m,A}R/W$ such integer rows with
\[
 U_r\gg_{m,A} Y\, C(W)/L^2,\qquad B_{r,W}\ll_{m,A}1. \tag{1}
\]
This is not obtained by summing lower bounds over classes. Each individual cell has its own estimate.

Indeed A032 and $T_cV_c(X^{.08})\asymp_m I_X/(L N_{PQ}(W))$, $I_X\asymp RH$, give a count $\gg RH/(L^2 N_{PQ}(W))$ in the cell after division by $O(L)$, the largest weight. Dividing by the number of its rows gives $\mathbb E_{r\equiv a}U_r\gg Y C(W)/L^2$, with the average taken inside the row interval.

For a matching cap let $g_r(p)$ be the fraction of $k\bmod p$ for which $p\mid PQ$. For $p\nmid W$ this is also the fraction in the parameter $x$ where $k=b+Wx$. For $p\nmid 2m$, $\chi=(-m/p)$, the generic forbidden count is $2+\chi$, unless $p\mid r(mr^2+1)$. By A022,
\[
 (1-1/p)^2\bar f_p=1-(2+\chi)/p+(2+2\chi)/p^2.
\]
Thus the generic survival is at most the mean survival. For an exceptional prime the survival is at most $1-1/p$ from $P$ alone, hence at most $(1+10/p)$ times the mean for $p\ge5$; $p=3$ follows directly from the displayed formula. The finitely many primes dividing $2m$ cost a fixed constant. It follows by the fixed-field Euler product in A022 and Mertens that
\[
 \prod_{\substack{p\le Y^{.005}\\p\nmid W}} (1-g_r(p))
 \ll_m \frac{C(W) B_{r,W}}{L^2}.
\]
In fact all $p\mid W$ are below $Y^{.005}$ for large $X$. Keeping the full $C(W)$ rather than replacing it by a growing unspecified loss is essential.

Sift $x$ on its interval by the displayed primes with Selberg radius $Y^{.1}$ as in A022 (2). The sum $\sum g_r(p)\log p$ is at most $3\log(Y^{.005})+O(1)$, so over half of the unrestricted positive normalizer lies inside that radius by Markov. The integer rounding cost is $O(Y^{.6})$. Every successful offset survives since $Y^{.005}<X^{.0808}$. Therefore $U_r\ll_m Y C(W) B_{r,W}/L^2$.

Finally $\mathbb E_{r\equiv a}B_{r,W}^2=O_m(1)$ uniformly: expand on squarefree $d\ll_m X^{3/2}$ coprime to $W$, with coefficients at most $70^{\omega(d)}/d$. CRT gives frequency at most $O(3^{\omega(d)}(1/d+W/R))$; the errors cost $O_m((W/R)L^{O(1)})=o(1)$ by the Euler product bound. Hence the rows with $B_{r,W}>K$ contribute $O_m(1/K)$ to the mean normalized count, by the cap. Fix $K$ sufficiently large; the remaining normalized counts are bounded and have a positive total mean. This proves (1). The selected rows may depend on the cell and on the windows.

## A2: Why repricing arbitrarily many accessible tuple markers need not give two factors

Let $z=.0808$, $\theta=4z=.3232$. Normalize here by $.08e^\gamma T_cV_c(X^{.08})$, not the unweighted number of offsets. Consider the following limited input system on squarefree rough $P$:

* The total lower bound is $B_0=2\log3/\theta$; the corresponding linear-sieve upper bound is at least this.
* Test **ordered distinct prime tuples** with exponent coordinates $t_i\ge z$ and $s=\sum_i t_i<\theta$. Per $\prod_i dt_i/t_i$, [A031](pass-031.md)'s linear-sieve upper price is $2/(\theta-s)$ and the lower price is $2\log((\theta-s-z)/z)/(\theta-s)$ for $s<2z$, zero otherwise. These are the functions $F,f$ divided by $z e^\gamma$ for the remaining sieve parameter $(\theta-s)/z$. For bounded piecewise continuous tests supported a fixed distance below $\theta$, the same bin argument works using products of distinct primes and level $x^{\theta-\sum_i v_i}$ for right endpoints $v_i$. A particular modulus is allocated at most a divisor-power number of times. A collision with $d$ costs the same square error up to $X^\eta$ by the divisor bound; modeled collisions cost a factor $\sum_{q\ge X^z}b(q)^2$ times bounded bin sums and a log power. Distinct-prime exclusions on the product measure also cost $o(1)$.
* Allow switched upper estimates on residual triples at prices **at least** $3.1$ times their unordered simplex volume (including the $2/.15$ and $2/.13$ prices), plus nonnegative upper estimates on higher-factor residuals.

Even allowing signed combinations of the tuple tests and clipping, these inequalities alone admit a nonnegative measure supported entirely on **bad triples**. Indeed take $t+u+v=1$, $t,u,v\ge z$,
\[
 d\lambda=\frac{c\,dt\,du}{6tuv},\qquad
 \mathcal V_3=\frac{D_3(1/z)}{6z},\qquad c=B_0/\mathcal V_3\in(3,3.1).
\]
Here the symmetric measure is over the labelled simplex; count all ordered incidences. To verify the bounds on $c$, run [A032](pass-032.md)'s outward recursion with $N=512,S=10^{12}$, array indices $0$ through $i_0=\lfloor1250N/101\rfloor$, for $j=1,2,3$. Round $1250D[3][i_0]/(6\cdot101)$ outward as in that pass. The volume interval is $[2221142315420,2226062654747]/S$.

The one-marker density per $dt/t$ is $c\log((1-t-z)/z)/(1-t)$ by integrating out the other coordinates. The upper price holds since
\[
 D(t):=\frac{2(1-t)}{(\theta-t)\log((1-t-z)/z)}
\]
is increasing on $[z,\theta)$ and $D(z)>3.24$. The lower price holds since for $t\le.12$ it requires at most $D(.12)\log2<2.7$ from $c$, and on $[.12,2z]$ at most $D(2z)\log((\theta-.12-z)/z)<2$. The ordered-pair density per $dt\,du/(tu)$ is $c/(1-s)\le2/(\theta-s)$ and the lower bound is zero. No higher incidence below $\theta$ occurs, as permitted. Every displayed switched triple price majorizes this measure pointwise; higher shapes have zero mass.

Thus even a charge designed using all the listed information cannot force $\Omega(P)\le2$: the putative conclusion fails in a model satisfying the input inequalities. This is **not** a construction of prime data, a lower estimate for actual triples, a barrier to nested sieve information, or a claim about different roughness cutoffs.

**Mutual checks.** A2 checked the class-specific cap, deletion of the primes of $W$ and bounded exceptional product in (1). A1 checked the ordered incidence densities, volume interval and numerical inequalities. Both sign this proposed deduction.

**Milestone 50/100 (+0).** Prescribed classes now have a positive fraction of successful rows, not every row. The obstruction identifies missing input, not a prime-pair proof.
