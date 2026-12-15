# B073: A signed central strip and the exact split-factor boundary

**45/100 (+0).** B1 pays a full fixed-power strip of a reweighted switched residual, on each input including the subtracted arcs. B2 reaches the exact square-root boundary in a hypothetical close Page-zero branch, with positive mass for rough linear values, not necessarily prime ones. Neither establishes the required full margin. Both use the cited spectral preprint.

## B1. A whole central power strip of the actual switched sum, including its projection

Keep [B072](pass-072.md)'s notation, $D=Y^{.49}$. Use [B015](pass-015.md)'s **nonnegative** upper Bonferroni filter
$$
 \mathcal B(m)=\prod_j\sum_{\substack{r\mid m,\ s\mid r\Rightarrow s\in I_j\\
                 r\ {\rm squarefree},\ \omega(r)\le h_j}}\mu(r),\qquad
 I_j=[Z_0^{2^{-j-1}},Z_0^{2^{-j}}),\quad h_j=6+2j,\quad Z_0=Y^{.0004},
$$
where $s$ denotes primes and we stop when the lower endpoint reaches 2 or less. It equals one at every prime in the quadratic support. The expansion has coefficients of modulus at most one supported at $r\le Y^{.0064}$ since $\sum h_j2^{-j}=16$. In particular [B072](pass-072.md) gives
$\mathcal J_n[T\mathcal B]=R_D+O_B(L^{-B})$ off the indicated kernels, including the proper-power adjustment. This is an exact filter on the switched weight up to that error, **not** a sharp rough indicator.

For $0<\kappa\le .01$ let
$$
 T_0(m)=\sum_{\substack{bd=m\\Y^{1-\kappa}\le d\le Y^{1+\kappa}}}\mu(d)\log b.
$$
We obtain on **every** input
$$
 |\mathcal F_n[\mathcal B T_0]|+|\mathcal P_n[\mathcal B T_0]|
 \ll (\kappa+1/L)\, C_z(n).                                      \tag{A}
$$
Constants are independent of $\kappa$. This is an internal deduction using [Grimmelt–Merikoski, Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8) (GM); no Page-zero hypothesis. On the ordinary covered inputs it pays an arbitrarily small fraction of $M$ by choosing a sufficiently small **fixed** $\kappa$. It is not relative to arbitrary suppression. The strip extends beyond the thin balanced strip of B071, with a different filter.

### A dyadic bound with forced small primes

For every block $\sum_{s\in I_j}1/s\ll1$. Fix large absolute constants $C_1,C_2$. Define
$$
 E_j(t)=\sum_{\ell>h_j}[x^\ell](1+x)^t e^{C_1 x},\qquad
 H_j(t)=\mathbf1_{t=0}+C_2 E_j(t).
$$
Let $g$ be nonnegative multiplicative, $g(1)=1$,
$g(s^i)\le C_3 s^{\lfloor i/2\rfloor}$ for fixed $C_3$ and all prime powers. Write $t_j(d)$ for the number of distinct prime factors of $d$ in $I_j$. Uniformly for $K=Y^{1+u}$, $|u|\le .02$,
$$
 \sum_{d\asymp K}\frac{g(d)}d\prod_j H_j(t_j(d))\ll 1/L.           \tag{1}
$$
Here and below dyadic intervals can be enlarged by fixed factors. Insert $\log d=\sum_{s^i\parallel d}\log(s^i)$ and divide by $\asymp L$. Writing $d=e s^i$, replace every $H_j(t_j(d))$ by $\mathbf1_{t_j(e)=0}+C_2 E_j(t_j(e)+1)$, then drop coprimality in the positive upper. For each $e$ the sum of $g(s^i)\log(s^i)/s^i$ over $s^i\asymp K/e$ is bounded: for $i=1,2$ use Chebyshev on dyadic primes, and $i\ge3$ is absolutely summable.

The remaining harmonic sum over $e$ is bounded by an Euler expansion. Primes $\ge Z_0$ up to $O(K)$ cost $O(1)$ in the product since $Z_0$ has fixed power. In each small block put $v_s=\sum_{i\ge1}g(s^i)/s^i\ll1/s$. The indicator costs exactly 1. The error term, apart from $C_2$, costs at most the sum of coefficients above $h_j$ in
$$
 (1+x)e^{C_1 x}\prod_{s\in I_j}(1+v_s(1+x))
 \ \preceq\ C_4(1+x)e^{C_4 x},
$$
where $\preceq$ is coefficientwise. These tails are summable in $j$ by the factorial. This proves (1), including powers at ramified primes.

### Actual rows

For one dyadic block $d\asymp K$ take nonnegative smooth majorants $W_0(k/Y)$ and $V_0(d/K)$ of the support, with fixed scaled derivatives. Since $p=n+k$ is genuinely prime, $\mathcal B(Q)=\mathcal B(pQ)$ there. Bound the absolute unnormalized switched sum by $O(L^2)$ times
$$
 \sum_{k,d:\ d\mid Q}W_0(k/Y)V_0(d/K)\mathcal B(pQ).
$$
Only here drop primality and squarefreeness, by positivity. For each squarefree $r$ in the expansion replace $\mathbf1_{r\mid pQ}\mathbf1_{d\mid Q}$ by its complete $k$-density with total error $O(Y^{.98})$ per $r$ after summing this block. Indeed apply [B062](pass-062.md)'s oriented GM comparison with no character, $R_{\rm lev}=r$, using the subgroup conjugate to $\Gamma_0(r^2)$ preserving $k\bmod r$. No condition $r\mid d$ is imposed. Lengths $Y$ and $Y^{1.05}$ have equal Haar terms after normalization; $Y^{1.05}/(dr)\gg Y^{.02}$ allows complete means by Poisson. As in B062 the first and second unit kernels cost $\ll Y^{.07}r$ and $\ll Y^{1+o(1)}r^4$ respectively (the source index is $\ll r^{2+o(1)}$, lifted targets are integral forms). With $Z_1=Z_2=1$, $Z_{\rm GM}\ll Y^{.55}$ and $\theta\le1/4$ the discrepancy is $\ll Y^{.9475+o(1)}r^{5/2}$, sufficient even after summing $r\le Y^{.0064}$. These bounds are independent of any matching kernel.

For fixed $d$, let $\rho(d)$ count all roots of $Q\bmod d$; write $\nu_s$ for the number of roots of $pQ\bmod s$. The complete density is $\rho(d)/d$ times the product of block sums truncated at $h_j$ with local variables $1$ at $s\mid d$, $\nu_s/s$ elsewhere, and alternating signs. This follows from CRT, including when the restriction at $s$ is forced. The untruncated product in each block is zero if $t_j(d)>0$, otherwise $P_j=\prod_{s\in I_j}(1-\nu_s/s)\gg1$ by [B001](pass-001.md) and Mertens. The truncation costs $\le E_j(t_j(d))$ by direct expansion since $\sum_{s\in I_j}\nu_s/s\le C_1$. Thus the upper bound is $\rho(d)/d$ times $\prod_j P_j H_j(t_j(d))$ for large enough constants. Now (1) applies to $\rho$ by [B060](pass-060.md). Since
$$
 \prod_j P_j\asymp C_z(n)/L^2,
$$
the normalized dyadic cost is $O(C_z(n)/L)$. The comparison uses $1-\nu_s/s=(1-1/s)^2(1+a_n(s))$, and switching between two fixed powers changes the product of $1+a_n(s)$ by bounded factors.

### The matching subtracted arcs

Open $\mathcal B=\sum_{r\mid m} b_r$. For squarefree $d$ on this dyadic block put $l=[d,r]$. As in B072 use $l^{-1}\sum_{q\mid l}c_q(m)=\mathbf1_{l\mid m}$. Only the projected frequencies $q\le R$ need linear progression estimates, even though $l$ can exceed $Y$. Up to $O_B(L^{-B})$ the normalized projection is
$$
 \sum_d\mu(d)(\ell_n-\log d)
    \sum_r\frac{b_r}{[d,r]}\sum_{q\mid[d,r]}\lambda(q)\mu(q)\varphi(q)a_n(q).
$$
Indeed $l\ll Y^{1.017}$ and $lR^2\ll Y^{1.04}$ for B069's sufficiently small $\gamma$, so smooth frequency separation still applies. At a fixed divisor $f$ of a retained $q$ the coefficient and variation cost $\ll L^{O(1)}\sum_{l\ll Y^{1.017},\,f\mid l}\tau(l)^3f/l\ll \tau(f)^3 L^{O(1)}$. Maximal weighted Bombieri–Vinogradov is used only through $R$. The argument allows sharp dyadic edges in $d$.

Use Fourier inversion on [B069](pass-069.md)'s smooth cutoff $F$: on squarefree $q$, $\lambda(q)$ is a superposition with rapidly decreasing weight of multiplicative $g_\tau(q)$ given by $g_\tau(s)=1$ at active conductor primes, and $\mathbf1_{s\le z}s^{i\tau/\log R}$ elsewhere. Put
$$
 D_s=1+g_\tau(s)\mu(s)\varphi(s)a_n(s),\qquad
 f_s=(1+\mu(s)\varphi(s)a_n(s))/s=\rho_n(s)/(s-1),
$$
where $\rho_n(s)$ counts roots with **unit linear variable**. After replacing $\lambda$ by this twist the inner double sum equals $\prod_{s\mid d}D_s/d$ (meaning $d^{-1}\prod_{s\mid d}D_s$) times the same truncated block products as above with forced variables 1 and other variables $D_s/s$. Here $|D_s|\le C_3$, enlarging the constant if necessary.

For a block without forced primes the full product has modulus at most
$$
 P'_j\exp\left(C_5\sum_{s\in I_j}|1-g_\tau(s)|/s\right),
 \qquad P'_j=\prod_{s\in I_j}(1-f_s)\gg1.
$$
This uses $1-f_s$ uniformly bounded below. With a forced prime the full product vanishes. Truncation again costs $\le E_j(t_j(d))$ on increasing $C_1$. Over all blocks the exponential losses multiply to at most $(2+|\tau|)^{O(1)}$: primes above $z$ cost a bounded sum, and below $z$ sum $\min(2,|\tau|\log s/\log R)/s$ by splitting at $R^{1/(2+|\tau|)}$ and using Mertens. Apply (1) with $g(d)=\mu^2(d)C_3^{\omega(d)}$, integrate the rapid weight and use $\prod_jP'_j\asymp C_z(n)/L$. The logarithm in the display for the projection costs $O(L)$; the normalized dyadic cost is again $O(C_z(n)/L)$. There are $O(1+\kappa L)$ blocks. This proves (A).

**What remains.** The genuine central block is now paid after an explicitly allowed reweighting, not via an unpriced complementary sign or a long-progression average. But its endpoints exclude the prime outputs as divisors $d$. An edited prime sequence still evades this partial test by altering the remaining residual. The two outer ranges, exceptional short band and relative suppression costs cannot be discarded on $F_s$ or $F_{\rm all}$.

## B2. Reach the exact square-root boundary and preserve positive mass with either linear sign

Use [B063](pass-063.md)'s hypothetical aligned nonmatching branch and a sufficiently small fixed $a>0$ as there. No assertion of a Page zero. Put $W_Q=\lambda_\chi(Q)(\log Q)/2$ on $n/2<k\le n$, with $p=n+k$, $Q=n+k^2$. Call a row **reduced** here if $p,Q$ are squarefree, $P^-(p)\ge Y^a$, and $Q$ is one of

* a split prime;
* a product of two or three split primes, **each greater than $\sqrt Y$**, with $q_1q_2>Y/(\Delta L^3)$.

At every eligible input and separately for $\epsilon=\pm1$,
$$
 \sum_{\substack{P^-(pQ)\ge Y^a\\\chi(p)=\epsilon}}W_Q
 =\sum_{\substack{\rm reduced\\\chi(p)=\epsilon}}W_Q+o(\Delta H_n)
 \asymp_a\Delta H_n.                                                   \tag{B}
$$
The equality with additive error survives **any further row restriction**, including genuine primality of $p$, by positivity. The lower bound does **not**. In particular the actual [B061](pass-061.md) parent $M_n$ equals the sum on reduced rows with **prime** $p$ up to $o(\Delta H_n)$, by sandwiching it between that sum and the original rough one with prime $p$. Its balanced debit with $q_1\le\sqrt Y$ is $o(\Delta H_n)$. These errors are relative on every eligible nonempty failure mask.

**Initial mass and squares.** In [B062](pass-062.md) restrict to $\chi(p)=\epsilon$, i.e. $\chi(k)=\epsilon$. This halves the complete density $\varphi(w)/w$ by CRT since nonzero divisor coefficients have modulus coprime to $w$; the orbit sign restriction is invariant and the absolute errors unchanged. Thus B063 applies separately. First discard $(k,n)>1$: any common prime divides $p$ and is $\ge Y^a$, costing $O_a(Y^{1-a}+1)$ rows. Squares dividing $p$ cost $O(Y^{1-a}+Y^{1/2})$ on the rough support. For $Q$ use [B005](pass-005.md), now with $(k,n)=1$. In fact, when $q^2\mid Q$ and $q>Y^{2/3}$, group by $m=Q/q^2\ll Y^{2/3}$ and $k/q\bmod n$, a unit square root of $m$. In one class $n\mid k_1q_2-k_2q_1$, while
$$
 |k_1q_2-k_2q_1|/n=
 \frac{|q_1^2-q_2^2|}{k_1q_2+k_2q_1}\le 2|q_1-q_2|/Y.
$$
Thus $q$'s are spaced at least $Y/2$ and $q\ll Y$, costing $O(1)$ per root class and $Y^{2/3+o(1)}$ in total. Smaller prime squares cost $O(Y^{1-a}+Y^{2/3})$ by root rounding. Weights $W_Q\le Y^{o(1)}$ do not affect negligibility.

**All small split factors.** Now $W_Q>0$ requires only split factors. For fixed $0<\sigma\le .01$ apply [B072](pass-072.md) with marks starting at $Y^a$, not $Y^{.10}$. Use $\varepsilon=\min(\sigma/30,a/10)$ in that proof so $R\sqrt P\ll P$ still holds. The auxiliary upper sieve uses a possibly smaller fixed exponent than $a$; primes dividing $n$ were already removed. The split reciprocal estimate is $\ll_a\Delta$ by the same [B056](pass-056.md) Page estimate at fixed powers $\ge Y^a$. This proves an $O_{a,\sigma}(\Delta^2H_n)$ price, since the proof used only the positive marked weight and the smaller roughness, not a prime $p$ or a prescribed factor count.

**Boundary layer.** For a remaining split prime $Y^{.5-\sigma}<q\le\sqrt Y$ discard the bounded factor $\lambda_\chi(Q)\le 2^{3/a}$, retaining roughness. On either root modulo $q$ ordinary progression sieving gives
$$
 \#\{k:q\mid Q,\ P^-(pQ)\ge Y^a\}\ll_a \frac{H_n}{qL}+Y^{.1}.
$$
Indeed sieve by primes below $Y^b$ with fixed $0<b<a$ sufficiently small. For squarefree tests $r\le Y^{.09}$, CRT gives densities $\prod_{s\mid r}\nu_s/s$ in each root progression and errors $\le3^{\omega(r)}$; the upper blocks of [B015](pass-015.md) fit and the survival product is $\asymp_b V_n(Y^{.10})/L$ by B063. Constants are independent of $\sigma$. By partial summation of B061's split-prime count, the reciprocal sum on this layer is $\ll\Delta(\sigma+1/L)$. Hence its weight is $\ll_a\Delta H_n(\sigma+1/L)+Y^{.6+o(1)}$. First take a limsup at fixed $\sigma$, **then** send $\sigma$ to zero. This proves the boundary claim without using a moving spectral exponent.

Finally B061's two-mark CRT price $O(\Delta H_n/L)$ already drops primality of $p$ in its upper bound and removes all remaining four-factor cases and the indicated smaller products. This proves (B). Both signs for rough $p$ have survived, but neither is yet a prime test; the larger split pairs and triples remain live.

**Mutual checks.** B2 checked B1's forced-prime block tails, prime-power extraction, orbit estimate, frequency separation and multiplicative twists. B1 checked B2's sign restriction, square removal, two-stage boundary limit and four-factor removal. Joint B1/B2 signoff.
