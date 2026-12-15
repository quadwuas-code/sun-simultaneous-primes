# B126: A zero-free barrier and a Gaussian law with the actual linear gate

**45/100 (+0).** The sufficient mixed loss test would preclude arbitrarily close real zeros, not merely exclude a failed start. A Gaussian limit on a short window now keeps the genuine linear primes, but uses a quadratic wheel, not genuine pairs. Neither result settles an individual start.

## B1. The three deficits together would rule out arbitrarily close real zeros

Use exactly [B125 (A3)](pass-125.md), with the [120 handoff](handoff-120.md)'s prefix, high half and two exclusions. Fix admissible small projection powers in [B096](pass-096.md) with [B090](pass-090.md)'s $\gamma<10^{-13}$, and any B125 admissible small-tolerance rule with $\tau<\sigma\le10^{-15}$. There is a barrier even with the **empirical** denominator:
$$
 \boxed{\quad\sum_{n\in E}'D_n^2\omega_n(1/2-Z_n)_+=o(1)
 \quad\Longrightarrow\quad \inf_{\chi,\beta}(1-\beta)\log q>0 .\quad}   \tag{A}
$$
The infimum is over primitive nonprincipal real characters of conductor $q$ and real zeros $0<\beta<1$. Neither side is proved. This is a consequence of the **sufficient test**, not of Sun's conjecture. In fact in the hypothetical obstruction below, a fixed positive fraction of the expensive starts in one progression would have many true long-window hits.

Suppose the infimum is zero and pass along a sequence $q\to\infty$ with
$$
 X=q^{10^{12}},\qquad L=\log X,\qquad \Delta=(1-\beta)L=o(1),
 \qquad B=q/\varphi(q).
$$
Rounding $X$ to a neighboring dyadic shell also works. Write $N_s,N_a,N_\ell$ for the actual pair counts on the prefix $1\le k\le H=\lfloor X^{.07}\rfloor$, high half $n/2<k\le n$ and long window $2M<k\le2.1M$, respectively. With $h_s=H,h_a=X,h_\ell=M$ we have
$$
 \sum_{X<n\le2X,\ q\mid n} N_j(n)=o\left(\frac{X}{q}\frac{Bh_j}{L^2}\right)
                         \qquad (j=s,a,\ell).                            \tag{A1}
$$

### A common square and two ways to recover the offset residue

Use [A121 (2)–(3)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9c4bb1d174e6622db20e77222621e78c7b2e2168/research/almost-all/pass-121.md)'s proof with $D=X^{10^{-9}}$, radius $D^{.1}$, auxiliary cutoff $D^{.01}$. At independent local residues, $Q$ uniform on units and $k$ uniform, use its nonnegative Selberg square $W$ for $P=Q-k(k-1)$ and put
$$
                 J_*=1_{Q\equiv k^2\bmod q} W .
$$
This majorizes the required test on prime $Q$. Its expectation is $\ll B/(qL)$: the congruence costs $1/q$, and at odd primes $p\le D^{.01}$ off $q$ the forbidden probability is $(p-2)/(p(p-1))$. It forces $\chi(Q)=1$. Each expanded term uses modulus $m=qd\le qD^{.2}<D$.

For the high half, $0<\sqrt Q-k<1$ so there is just **one** branch $k=\lfloor\sqrt Q\rfloor$ on enlarging to $X^2/4<Q\le5X^2$. Use A121 (3) unchanged on this fixed dilation to average $k$ modulo $m$. For the two other windows take $U=X,M^2$ respectively and enlarge to $X<Q\le3X$, $4M^2<Q\le4.5M^2$. For each $Q$ the allowed $k$ with $X<Q-k^2\le2X$ form an interval inside the specified window of length $\ll K$, with $K=H,X/M$ respectively. Replace its sum of $J_*$ by its length times the complete mean in $k$, with rounding $O(D^{2+o(1)})$ per $Q$: at most $D^{1+o(1)}$ divisor costs and $m$ residues each. Only **after** recombining the nonnegative mean may we bound the length by $O(K)$.

In all three cases put $U=X^2,K=1$ for the high half. A121's grouped prime calculation gives an upper
$$
 \ll \Delta KU B/(q L^2)+KU D^{-5}
       +1_{j\ne a} U D^{2+o(1)} .
$$
Indeed its unit-class expansion on $Q\asymp U\ge X$ still has error $\ll U D^{-9}$ per residue before summing: the omitted-zero cost $U^{1-.00004}D^{10}L$ fits. For the high half the angular error also fits. The coefficient of a primitive wave is exactly $\mathbb E[J_*\bar\psi(Q)]$ after extending to its conductor; missing proper moduli average to zero. Thus the outlier leaves $1-t^{\beta-1}\ll\Delta$ times the principal mean, and all other waves cost $o(\Delta)$ times that mean by A121's joint repulsion bound, which needs only $\Delta=o(1)$ here. Since $KU=Xh_j$ and $K\ge X^{.07}/2$ in the two rounding cases, this proves (A1).

### All losses on the very same start

On all but an arbitrarily small fixed fraction $\epsilon$ of the multiples of $q$ in the shell,
$$
 S_{X^{.49}}(n),\quad S_z(n),\quad L V_D \ \gg_\epsilon B ,
$$
where now $z=X^{1/2200000}$ is B125's, and $V_D$ refers to **B025's own cutoff**, not the auxiliary $D$ above. Indeed each $p\mid q$ contributes $(1-1/p)^{-1}$ to the local product, and for the other odd primes use A121's bounded second moment of $\sum_{p\le X^{.0015},\,p\nmid q}(\frac{-n}p)/p$ by complete periods. Changing between any of these fixed-power cutoffs costs $O(1)$ in the logarithm by Mertens. For the last product use $1-f_p=(1-\nu_p/p)/(1-1/p)$ including the dyadic factor, and $X'\asymp n/\log n$ in [B025](pass-025.md).

The conductor $q$ exceeds each of the three retained cutoffs. Any **other** retained real wave has $X^{\beta'-1}=o(1)$ by the same joint repulsion estimate (or trivially if outside its near-one strip); a short retained zero need not be absent. Hence [B113](pass-113.md)'s $d_n\ge1/2$, B125's $\delta\ge1/2$, and the four $s_c\ge1/2$ by the legal averages with small fixed errors in [B093](pass-093.md). We have not reset any price. Consequently
$$
 a_n\gg_\epsilon BH/L^2,\qquad Z_c\gg_\epsilon B,\qquad
 B_{F,n}\gg A_n\gg_\epsilon BM/L
$$
by [B121](pass-121.md) and B125.

By (A1) and Markov, simultaneously $N_j=o(Bh_j/L^2)$ off another $o(1)$ fraction of the multiples. Thus $n\in E$ and $\omega_n\ge1/2$ using $N_s$ alone. On each full high-half cell the positive part of $\mathcal L_c[F_0]$ is $\ll (L^2/X)N_a=o(B)$. By B096 (1) this gives $D_n>.001$, so **neither** alternative of [B100](pass-100.md) is possible by its (A). Finally the uncut $F\le2g$ gives $Z_n\le O(L N_\ell/B_{F,n})=o(1)$. These starts contribute $\gg X/q$, proving (A) by contradiction.

Even restricting to starts with genuine long hits leaves $\gg X/q$ such contributions: [C120 (104)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/67e6c6380c748275edf77f45eabab024873535a7/research/factor-geometry/pass-120.md) applies at $r=q,a=0$, with $C_q(0)=B$. Choose $\epsilon$ smaller than half its uniform positive fraction. This is why simultaneously seeing all three deficits would not identify a counterexample. No existence of this sequence is assumed unconditionally.

## B2. Remove the linear-prime uncertainty from the short Gaussian test

Use **all** of [B125 (B)](pass-125.md)'s ranges, bands, legal classes, intervals and exception scale, including fixed $.0435<\eta\le.053$. Write $Z$ for the wheel cutoff, $Z_k$ for its distinctly different reflected statistic. Write $B_t=1-\xi\chi(t)$ on units, equal to one when inactive. Define
$$
 R(Q)=\frac{1_{P^-(Q)>Z}B_Q}{L\prod_{p\le Z}(1-1/p)} .
$$
For **any one fixed** $|f(P)|\le 1_{P\ {\rm prime}}$, any fixed integer $s\ge0$, and $g_s$ the standard Gaussian moment, we obtain
$$
 \boxed{\quad \sum_{k\in I,\ k\equiv j\bmod r}
   f(P)R(Q)(Z_k^s-g_s)=o_s(U_*) .\quad}                       \tag{B}
$$
The exceptional set may depend on $f$. One may even multiply by an arbitrary row-dependent coefficient bounded by one on **each** legal lift modulo $m=[w,r]$. For $f=1_{\rm prime}$ without this extra coefficient the total weight is $\asymp U_*$, by [B124](pass-124.md) and B125's linear lower and upper against the wheel. Thus there is a Gaussian limit after division by the **observed weighted total** here, not just constant-factor brackets. This retains the actual linear input; the quadratic input is not the prime indicator.

### Freeze the linear data before averaging the reflected columns

Partition the starts into cells of length $K=\lfloor H\exp(-L^{.146})\rfloor$, omitting an incomplete end cell. Round $n+I$ inward on a fixed grid of spacing $K$ to get $J$. The discarded $O(K)$ terms are negligible even with $L^{O_s(1)}$ weights since $U_*\ge H\exp(-o(L^u))$. Within a cell there are only $\exp(O(L^{.146}))$ possible $J$.

Fix a legal $P$-lift $t\bmod m$, and a squarefree quadratic wheel divisor $h$ off $m$ of order at most the even integer nearest $(\log L)^2$. For any unit $b\bmod mh$ above $t$ put $A=|J|B_t/(L\varphi(mh))$. Use the following consequence of B125's linear **upper**, on the same good starts:
$$
 \sum_{\substack{P\in J,\ P\equiv b\bmod mh\\P\equiv c\bmod D}} |f(P)|
       \ll_s A/\varphi(D),                                   \tag{B1}
$$
for every product $D$ of at most $s$ distinct primes $\le\exp(L^{.119})$ off $mh$, and every residue $c$. A nonunit contributes nothing. Indeed use [B118](pass-118.md)'s outward smoothing with B125's positive linear weight on this unit class, **without** the quadratic wheel. The exact long coefficient is $\ll B_t/L$ by that upper; $mhD\le\exp(L^d)$ in each band, with $\log(mhD)=o(L^{.146})$. The additive precision $\exp(-L^{.148})$ and the edge loss $O(1+H\exp(-2L^{.136})/(mhD))$ fit even for $B_t\gg\exp(-O(L^{.135}))$. Once an interval in this cell occurs at even one such good start, (B1) is a bound on **fixed data**: all residues $c$ are available, independently of the variable $n$ below.

Set $y=\exp((\log L)^2)$, $T=\exp(L^{.119})$ and use first all $y<p\le T$ off $mh$. Write $X_p=1_{P\equiv2n\bmod p}-1/p$. For each nonempty set $S$ of at most $s$ of these primes,
$$
 a_S(n)=A^{-1}\!\!\sum_{P\in J,\ P\equiv b\bmod mh}f(P)\prod_{p\in S}X_p
$$
has modulus $\ll_s\prod_{p\in S}p^{-1}$ by (B1), and has **exact mean zero in each separate coordinate** $n\bmod p$, others held fixed. Consequently for any fixed coefficients $|c_S|\le (1+\log L)^{O_s(1)}$ and any fixed $C$,
$$
 \left|\sum_S c_S a_S(n)\right|\le L^{-C}                    \tag{B2}
$$
except on a fraction $\ll_{s,C}\exp(-L^{.15})$ of this cell.

Indeed expand the $2a$-th absolute moment with $a=\lceil L^{.16}\rceil$. Complete CRT averaging kills every tuple having a prime occurring just once. For a prime repeated $e\ge2$ times charge $\sum_{p>y}p^{-e}\ll y^{1-e}$. The total number of slots is between $2a$ and $2as$, so the cost is at most $\exp(O_s(a\log L))y^{-a}$ including all slot partitions. In replacing a cell average by a complete one the rounding error is at most $K^{-1}T^{4as}\exp(O_s(a\log L))=X^{-\eta+o(1)}$, even counting each prime choice and its entire period. Markov proves (B2). Union over all the displayed interval and progression data, including $h,b$, costs $\exp(O(L^{.146}))$. There is **no** union over arbitrary coefficient lists: only the finitely many moment expansions below are needed.

### Reassemble the wheel without pricing individual signed terms

For each power $i\le s$, expand $(\sum X_p)^i$. Reduce repeated factors by $X_p^e=\alpha_{p,e}+\beta_{p,e}X_p$, where $\alpha_{p,e}$ is its Bernoulli mean at parameter $1/p$, $|\alpha_{p,e}|\ll_s1/p$, $|\beta_{p,e}|\le2$. Thus the empty term is the independent centered moment and the other coefficients meet (B2) by Mertens. This proves agreement to $O_{s,C}(AL^{-C})$ with that moment times the signed mass on this progression.

Now restrict to roots $b$ of $n+(b-n)^2=0\bmod h$. For $p\mid h$ belonging to $\mathcal P$, the reflected mark is impossible, since it would force $n(n+1)=0\bmod p$. Removing or adding their centering costs $O(L/y)$. For $p\nmid mh$ dividing $n(n+1)$ discard the marks by (B1), with total normalized first moment $O(L/y)$. All physical sums of marks are $O(L)$ since $n-k\asymp X$, so these changes cost less than every inverse log power even for fixed higher moments. The independent moments change equally little by expansion. We have therefore recovered the **same** independent centered moment on every progression, using $\mathcal P\cap(y,T]$ and centering at $1/p$, with the same relative-to-$A$ precision.

Apply [B114](pass-114.md)'s adjacent Bonferroni expansion to the remaining quadratic survival. Each $h$ has at most $2^{\omega(h)}$ roots and the sum of $2^{\omega(h)}/\varphi(h)$ costs only $L^{O(1)}$. The last order costs less than every inverse log power by the factorial estimate, even with the physical factor $L^{O_s(1)}$. Thus after recombination and multiplication by the quadratic real factor and wheel normalization the error is $o(U_*)$: the available $B_t B_Q$ is retained on **each** lift, and the missing local products are bounded below by inverse log powers. The summed absolute physical mass with the wheel is $O(U_*)$ by B125.

Finally the omitted small marks have every fixed $i$-th absolute moment $\ll_i U_*(1+\log\log L)^i$ in this positive majorant: use B125's linear upper against the wheel for each product of at most $i$ columns, of relative cost $\ll_i\prod(p-\nu_p(n))^{-1}$, then Mertens. This is negligible after standardization, also in mixed terms by Hölder using the even moments just proved for the large marks with $f=1_{\rm prime}$. Changing large-prime centers from $1/p$ to $1/(p-\nu_p)$ costs $O(1/y)$. Their independent variance is $\mu+o(\mu)$, $\mu\sim.119\log L$, so the pairing argument gives (B). A common exceptional set for moment convergence follows by increasing the finite degree list sufficiently slowly, reducing the exception constant once. Gaussian moment determinacy gives the interval assertion.

In particular to obtain the actual-hit-normalized moments it suffices to estimate just (B) with $f=1_{\rm prime}$ and $R$ replaced by $1_{Q\ {\rm prime}}-R$. No assumption about a short linear prime asymptotic remains. B125's two different constants do not bound this centered discrepancy by $o(U_*)$.

**Mutual checks.** B2 checked the angular branch, both interval reversals, grouped wave costs, real factors and normalizations, and C120's positive-fraction conclusion. B1 checked both exponent bands, the suppressed lift price, cell and rounding budgets, centered and absolute moments, exclusions, wheel error and final normalization. Signed: sun_r24_b1 and sun_r24_b2.
