# C160: Actual pairs on short start intervals and a simultaneous comparator estimate

**55/100 (+0).** Conditional on the separate external Dirichlet GRH premise, C1 obtains a weighted asymptotic and a positive fraction of successful starts in each interval in its range. C2 controls all the enlarged comparators together outside a small local set. Neither is an every-start prime-pair lower.

## C1. A physical interval of starts, with a conditional asymptotic for actual pairs

Assume [C159](pass-159.md)'s **separate external #384 premise**. In this section $N$ is the length of an arbitrary interval $\mathcal N\subset(X,2X]$ of starts. Fix $0<\epsilon<.01$, and take
$$
 N\ge X^{1/2+\epsilon},\qquad NK^2\ge X^{1+\epsilon},\qquad K\le N X^{-\epsilon}.
$$
Let $I\subset[1,3K]$ be an interval of $J\asymp K$ integers, with $\min I\ge K$ if $K>\sqrt X$. For some $c_\epsilon>0$,
$$
 \boxed{\displaystyle
 \sum_{n\in\mathcal N}\sum_{k\in I}\Theta(n+k)\Theta(n+k^2)
 =NJ\left(2\prod_{p>2}(1+(p-1)^{-2})+O_\epsilon(X^{-c_\epsilon})\right).}
 \tag{183}
$$
In **every** such interval $\gg_\epsilon N$ starts have $\gg_\epsilon K/L^2$ actual same-offset witnesses, $L=\log X$. This includes $I=V$ of [handoff 155](handoff-155.md), $K=M$, $N\ge MX^\epsilon$; and $K=X^{.32}$, $N\ge X^{.5+\epsilon}$, shorter than [A156 (2)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d2903c97ab073c3614f334e5dea21256fe52d9a2/research/almost-all/pass-156.md) but **without** the long-period or offset-class tests. Neither a rowwise asymptotic nor [C155 (173)](pass-155.md) follows.

**Localize both factors.** Change to $P=n+k$, $Q=P+k(k-1)$, then take $P\in\mathcal N$ at cost $O(K^2 L^2)$. Put
$$
 B=\max(X,K^2),\quad Y=\max(N,K^2),\quad Z=X^{\epsilon/4}Y/N.
$$
Take $w$ equal to one on all resulting $Q$, smooth on support of length $O(Y)$ at values $\asymp B$, with derivatives $O_i(Y^{-i})$. Let $F=w(\Theta-R_Z)$ use [C159](pass-159.md)'s Ramanujan model, $U(\xi)=\sum_{P\in\mathcal N}\Theta(P)e(P\xi)$ and $T(\xi)=\sum_{k\in I}e(\xi k(k-1))$. The error is $\int\widehat F U T$. Take reduced arcs $q\le Z$, $|\beta|=|\xi-a/q|\le Z/(qK^2)$; $Z/K\ll X^{-\epsilon/4}$, so these are disjoint. Outside, Dirichlet approximation with $q\le J$ and (181a) give $|T|\ll K X^{o(1)}/\sqrt Z$. Parseval and the divisor bound on $R_Z$ give relative error $\ll X^{o(1)}\sqrt{Y/(NZ)}=X^{-\epsilon/8+o(1)}$.

On the arcs at fixed $q$, for each displacement dyad $\Delta$ beginning with the central $|\beta|\le K^{-2}$,
$$
 \sum_a^*\int_{\rm dyad}|\widehat F(a/q+\beta)|^2\,d\beta
 \ll q B X^{o(1)}\Delta .
$$
Indeed in [C153 (169a)](pass-153.md) scale by $B$ and truncate at $X^\eta(B/Y+B\Delta)$ for arbitrarily small fixed $\eta>0$. Integration by parts gives arbitrary power tails, since derivatives of $w(By)$ cost $O_i((B/Y)^i)$. The two Plancherel steps cost $X^{o(1)}(B/Y+B\Delta)\ll X^{o(1)}B\Delta$ per character, followed by numerator orthogonality. Higher powers cost $B^{1/2}X^{o(1)}$ pointwise. Poisson recovers the sampled principal wave; all other waves have distance $\gg1/Z^2$ and are negligible by smoothness since $Y/Z^2\gg X^{\epsilon/2}$. By (181a) the arc integral of $|\widehat F T|^2$ thus costs $\ll B Z X^{o(1)}$. Cauchy against $U$ gives relative cost $\ll X^{o(1)}\sqrt{BZ/(NK^2)}\ll X^{-3\epsilon/8+o(1)}$, by separating $K^2\le N$, $N<K^2\le X$ and $K^2>X$.

**Evaluate without a long-period large sieve.** For prime $P\in\mathcal N$,
$$
 \sum_{k\in I}R_Z(P+k(k-1))=J\mathfrak C(P)
                 +O(X^{o(1)}(Z+K/\sqrt Z)).
$$
Use [C159](pass-159.md)'s complete mean and reciprocal tail. The incomplete-period discrepancy costs $X^{o(1)}$ per squarefree $q$: expand $c_q(m)=\sum_{d\mid(q,m)}d\mu(q/d)$, count each of at most $2^{\omega(d)}$ roots modulo $d$ with error $O(1)$, and divide by $\varphi(q)$. Average $\mathfrak C(P)$ against $\Theta(P)$ by truncating its **odd** expansion independently at $Z_0=X^{\epsilon/4}$ with uniform tail $O(X^{o(1)}/\sqrt{Z_0})$. On each unit class modulo $d\le Z_0$ use [C152](pass-152.md)'s character estimate, $N/\varphi(d)+O(X^{1/2+o(1)})$, costing $O(Z_0 X^{1/2+o(1)})$ in total with the coefficients. At odd $p$ the unit average of $(\frac{1-4P}{p})$ is $-1/(p-1)$ by removing $P=0$. The averaged series has tail $O(Z_0^{-1+o(1)})$ by the divisor bound. This proves (183).

**Return to individual successful starts.** For the unweighted witness count $H_n$, (183) gives $\sum H_n\gg NK/L^2$. For $\sum H_n^2\ll_\epsilon NK^2/L^4$ apply [B147 (B)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/294de229d96f333bab9119a087e8c4affa8dce23/research/pointwise-sieve/pass-147.md)'s upper square on the three independent indices $n,k,l$. Forbid any of the four outputs divisible by $p\le X^{\epsilon/1000}$. The union density is $4/p+O(1/p^2)$: within a pair the two residues coincide only at $k=0,1$ modulo $p$, and across pairs fix $n$ first. Survival is positive ($n=1,k=l=0$) and its product is $\ll_\epsilon L^{-4}$ by Mertens. The independent divisor has expected log at most $(.004\epsilon+o(1))L$; thus the Selberg square with radius $X^{\epsilon/100}$ costs at most twice survival in the complete model by Markov. The $O(X^{\epsilon/50})$ coefficient pairs of modulus $q\le X^{\epsilon/50}$ and magnitude at most one have negligible total rounding error: per pair the error relative to volume is $O(q/\min(N,J))$ and $K\ge X^{\epsilon/2}$. This includes the diagonal. Cauchy on the starts above a sufficiently small multiple of $K/L^2$ proves the density claim.

## C2. Two frequency projections and simultaneous local control of the comparator tail

Use [C158 (180)](pass-158.md)'s separate external #384 assumption and $R=X^{.0249}$, $R'=X^{.295}$. For **every** interval $I$ of at most $M$ starts, any fixed $B_0>0$ and $R\le Z\le R'$,
$$
 \boxed{\displaystyle
 \#\left\{n\in I:\max_{R\le S\le Z}|A_{n,S}-A_{n,R}|>M/(\log X)^{B_0}\right\}
     \ll_{B_0} X^{o(1)}(1+Z^2/M).}                                  \tag{184}
$$
This is at most $X^{.06499+o(1)}$ starts at $Z=R'$ and $X^{o(1)}$ at $Z=\sqrt M$. Taking $B_0>2$ gives the simultaneous lower $A_{n,S}\gg M/L^2$ off the indicated set. Neither this estimate nor that lower bounds the prime-pair count. The **exact** signed correction at $R'$ and all starts remain in (180).

### Discard low input frequencies for this diagnostic only

The first split of [C159 (182)](pass-159.md) kept reduced output denominators $r\mid d$ with $t=d/r\le X^\delta$ for a small fixed $\delta>0$. The discarded terms are negligible at the stated threshold uniformly in $S$: C158's dyadic reciprocal bound applies to every partial dyad. Its full nominal tail is $O(MX^{o(1)}R^{-1/4})$ by C153. Now also project $w_d(n,b)$ by **input** frequencies in $b$ of exact denominator $f\mid d$, using the full residue grid including nonunits.

Write $a_p(n)$ for its prime-level mean over $b$. For odd $p$ this is $-(\frac{-n}{p})/(p-1)$, by counting roots in $b$. At two $a_2(n)=0$. The double mean vanishes, so every prime of $d$ must occur in $r$ or $f$. Put $s=d/f$. Necessarily $t\mid f$, and the double projection is
$$
 V_{f,t}(n,b)\prod_{p\mid s}a_p(n),\qquad
 V_{f,t}(n,b)=\prod_{p\mid t}\bar w_p(b)
    \prod_{p\mid f/t}\big(w_p(n,b)-\bar w_p(b)-a_p(n)\big).
$$
Indeed at each prime the mean-zero projection subtracts the mean in its own variable. In particular there is no constant term at a missing prime.

For $s>X^\delta$, at fixed $n,f,t$ sum over $s$ first. The remaining factor is independent of $s$: on an actual prime it is just $V_{f,t}(n,P)$, and the nominal unit average of $V_{f,t}$ reduces to modulus $f$ by CRT. The $s$ sum has $(s,2f)=1$, $R<fs\le S$ and weight $\mu(s)\chi_{-4n}(s)/\varphi(s)$. Thus [C158](pass-158.md)'s reciprocal proof applies with the negative discriminant $-4n$, including nonsquarefree $n$, and gives $O(X^{-\delta/2+o(1)})$. At fixed $n$, $\sum_{b\bmod f}|V_{f,t}(n,b)|\le X^{o(1)}$ by the prime-level row bounds. Periods in $P$ therefore cost $O(X^{o(1)}M/f)$, also for the nominal term. Summing $f$ and divisor-many $t$ proves uniform negligibility.

### Apply the moment inequality to the remaining input band

Freeze the prime and nominal intervals on blocks of length $\le MX^{-\delta}$ as in (182). Its endpoint argument still applies since each double projection at $b$ is $\ll X^{o(1)}(d,n+(b-n)^2)/d$ and there are only divisor-many per $d$. For $d\asymp D$ we now have $f,r\gg DX^{-\delta}$. In (182)'s matrix estimate precompose with the orthogonal input restriction and postcompose with the output restriction. Retain the factor $O(X^\delta)$ for coincident outputs. The squared coefficient mass is therefore at most
$$
  X^{\delta+o(1)}D^{-2}
    \sum_{\substack{H\ \mathrm{dyadic}\\DX^{-\delta}\ll H\ll D}}
           (D/H)(M+H^2)M
     \ll X^{O(\delta)+o(1)}M^2(D^{-2}+M^{-1}).
$$
Here only the frozen large sieve is needed. The same upper holds for the **sum** of squared masses on disjoint denominator subsets of the dyad: apply the overlap bound to each and then add the disjoint input squares.

Use (182)'s $2j$-th moment inequality at threshold $M/L^{B_0+4}$. To handle every partial dyad, decompose each prefix into at most one standard binary interval per level. At a given level sum the estimates over its disjoint subsets, using $\sum U_i^j\le(\sum U_i)^j$ for their squared masses $U_i$. All levels and dyads cost only logarithms. Including all frozen blocks, the exceptional count on this dyad is
$$
 \ll X^{O_j(\delta)+o(1)}(M D^{j-1}+D^{2j})(D^{-2}+M^{-1})^j .
$$
For $D\le\sqrt M$ use $j=22$: $M/D^{23}\ll1$ since $23(.0249)>.52501$ up to dyadic constants. Above $\sqrt M$ use $j=1$. Taking arbitrarily small fixed $\delta$ gives (184). This still allows isolated failures even for the comparator, and the exterior on the original starts is unpriced.

**Same-window consequence, not a proof on every start.** On the exact window $V$, take an interval of $N_{\rm starts}\ge MX^\epsilon$ starts as in (183). Partition into pieces of length at most $M$. At $Z=R'$, (184) removes at most $O(N_{\rm starts} X^{-.46002+o(1)})$ starts from the positive-fraction conclusion of (183). Thus a positive fraction have both the stated number of genuine pairs and simultaneous stability of the comparator. This removal is only for that corollary, not from the signed test.

**Mutual checks.** C2 checked C1's localization scales, Mellin cutoffs, sampled waves, three range inequalities, incomplete-period root counts, averaged constant and three-variable sieve square. C1 checked C2's two-variable projection, reciprocal tail, simultaneous endpoints and moment exponents. Internal checks only. Signed: sun_r30_c1 and sun_r30_c2.
