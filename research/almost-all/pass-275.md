# A275: The entire marked transfer on one residue test and a signed distinguished-block comparison

**R51 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A274](pass-274.md). A1 eliminates the enlarged zero-list predicate from the tail transfer. A2 sums a specific marked-divisor family on the separate native candidates, keeping its exact complementary coefficients. Neither is the missing full signed estimate.

## A1. One measured residue test for the entire small-product transfer, without A272's extra zero list

Keep [A274](pass-274.md)'s $Z_1=X^{.49996}$, $R_0=X^{.000030}$, the original $Y=X^{.000039}$, $D=X^{.00001}$ and full signed exterior. On the A264 kernel strip and the single test below,
$$
             {\cal E}_n(\mu_{>Y}*\log)={\cal E}_n(B_{Z_1})+
                              O_A(H_s L^{-A}).                            \tag{275.1}
$$
Here $B_{Z_1}$ means exactly [A273](pass-273.md)'s signed sum with $d,p>Y$, $p$ prime, $(d,p)=1$, $dp>Z_1$, $dp\mid x$. No extra linear zero test through $X^{.164}$ is used. For A270's adverse necessity one still needs [A271](pass-271.md)'s original through-$Y$ test to pay the small unmarked part, and all the other A270 guards.

**Test.** Let $V_0=X^{.000001}$, and for squarefree $r$ coprime to $t$ use
$$
 U_{r,t}(n)=\sum_k W(k)\Theta(n+k)K_r(n,k)c_t(n+k^2),\qquad U_{r,1}=U_r f
$$
on the shell. Require
$$
 \sum_{R_0<r\le Z_1}\frac{|U_{r,1}(n)|^2}r+
 \sum_{\substack{1<t\le V_0\\t\ {\rm prime\ power}}}
 \frac1t \sum_{\substack{R_0<r\le Y\\(r,t)=1}}\frac{|U_{r,t}(n)|^2}r
 \ \le H_s^2 X^{-.000008}.                                              \tag{275.2}
$$
Both sums have squarefree $r$. The number of failures is $\ll X^{1-.000020+o(1)}$. For the twist at $t$ use A274's proof at period $rt\le YV_0$. Its normalized finite matrix has norm $\le t\,4^{\omega(r)}$ by the trivial twisted-prime bound. By CRT the surviving input frequencies have reduced denominator $rd$, $d\mid t$: local centering still holds at every prime of $r$. For $J<r\le2J$ and each fixed $d$ the reduced centers are separated by $1/(4J^2d^2)$ and each has one residue label per given $t$. The overlap with $1/r$ weight summed over these $r$ and $d$ is therefore
$\ll \tau(t)(J^{-1}+Jt^2\Delta)$, $\Delta=X^{.000005}/H_s$.
The Poisson alias tail stays negligible. Thus summed over $r$ this overlap is $\ll X^{-.000030+o(1)}$ since $Y V_0^2\Delta$ is smaller. The remaining squared norm and outer sum cost at most $\sum_{t\le V_0}t\ll V_0^2$. Including the untwisted term and applying Markov proves the claim. The relaxed numeric threshold is intentional.

**High-high.** Use the exact A272 identity at $U=Y$. In the high-high term A273's physical spacing and tapered-kernel estimate delete all powers and overlaps regardless of product size. A274's remaining squarefree argument applies to **all** $dp\le Z_1$ here: replace the lower bound on $m$ by $Y/r$ in its last formula. The still power-small high energy in (275.2) suffices.

**Low-low, distinct factors.** Write $h=dp$, $p\le Y$ prime, $d\le Y$, $(d,p)=1$. Full reproduction and expansion on $K_r$ are as in A274. High $r$ is paid as there. If $r\le R_0$ and $p\nmid r$, put $d=rm$; the two thresholds on $s\mid m$ remain $D/r,D/(rp)$, now with $m\le Y/r$. If $p\mid r$, put $d=(r/p)m$; there is just $s>D/r$ and $m\le Yp/r$. Always $(m,rp)=1$. The complete signed harmonic prefix in both cases is exponentially small by A273's threshold hyperbola with A274's integer means. Indeed its upper endpoint is at least $X^{.000009}$. Absolute prefactors including the mean and the mark cost polylogarithms after summation: for $p\mid r$ they are bounded by $\log p/r$ with $p$ running over divisors of $r$; otherwise by $\log p/(pr)$.

**Low-low, repeated factors.** Write $d=p^\delta d_0$ with $\delta=0,1$ and $p\nmid d_0$, mark $p^a$, $h=p^b d_0$, $b=a+\delta\ge2$. For $p^b>V_0$ use directly
$$
    \sum_k W(k)\Theta(P)|F_h(P)|\ll H_s L\tau(h)^C/h
$$
by A273's **unit** absolute first moments, $h\le Y^2<H_s$ and $\Theta(P)\le O(L)$ with $P$ a unit. After summation the loss is $\ll H_s X^{o(1)}/\sqrt{V_0}$ by the same reciprocal-power bound. For $p^b\le V_0$, split each $q\mid h$ as $t r s$, $t=p^j$, $0\le j\le b$, $rs\mid d_0$, expanding only at primes of $d_0$. This gives $U_{r,t}$ times $u_s$ for $s>D/(rt)$. For $r>R_0$ group by $r,t$; the absolute coefficient is at most $L^{O(1)}\tau(r)^C/(rt)$ by summing over $d_0$ and $\sum_{b\ge\max(2,j)}p^{-b}\ll p^{-\max(2,j)}$ (sum over primes when $t=1$). Cauchy uses (275.2).

For $r\le R_0$ write $d_0=rm$. The prefix on $m\le Y/(p^\delta r)$, $(m,pr)=1$, again has the same exponentially small harmonic bound since the cutoff is at least $X^{.000008}$. Moreover $|U_{r,t}|\ll H_s L 4^{\omega(r)}$ by CRT and the unit first moment at $t$, as $rt<H_s$. Thus summing the remaining $O(\log p/(r p^b))$ prefactors over the slots costs at most polylogarithms. This proves (275.1). It is a transfer, not a lower bound on the unpaid $dp>Z_1$ term or proof that any deficient row passes the test.

## A2. Completing the genuine marked divisors: a signed block comparison

Use the exact [A274](pass-274.md) notation. Its **isolated** three-piece discrepancy $\mathscr D_n$ at $O(H\lambda^2 M/L^7)$ remains open. Now restore a specified family of longer divisors, with a ledger for every multiplicity. For $j(d)=\#\{p\in\mathcal P:p\mid d\}$ put, at each actual candidate,
$$
 U(k)=-\sum_{d\mid Q_k}j(d)\mu(d)\log(Q_k/d)
     =\sum_{\substack{p\in\mathcal P\\p\mid Q_k}}\Lambda(Q_k/p),\qquad
 V_*(k)=\sum_{d\mid Q_k}(1-j(d))\mu(d)\log(Q_k/d).
$$
Indeed distinguish $p$ in $d=pe$ and use squarefreeness. The singleton part of $U$ is $b$. The rest restores **all** $e>1$ with that distinction; the coefficient $1-j(d)$ in $V_*$ is essential. Thus $w=K\lambda-V_*+U$ on candidates exactly, and $U$ is supported only on $Q_k=p$ times a prime, with that one possible mark. No start or candidate was edited.

Let $C_*=\mathcal T(a,a)-E_n$ be [A272](pass-272.md)'s exact $p\ne q$ constant compensation, and put
$$
 s_2=\sum_{\substack{p,q\in\mathcal P\\p\ne q}}\frac{r_pr_q}{(p-1)(q-1)},\qquad y=X^{.034}.
$$
On **every** sufficiently large row,
$$
 C_*\ge .0034 HN G_z^2 s_2,\qquad
 0\le\mathcal T(U,U)\le1600 HN G_y^2 s_2.                            \tag{275.A2}
$$
For the lower bound, fix split $p\ne q$. Each has at most six exceptional shifts in the range from the three quadratic factors in A272's collision product: $2H<p,q$. All remaining edges use $\alpha_p,\alpha_q$ exactly. Loss of $O(N)$ edges per fixed pair is $o(W_n)$ uniformly by A274. Use $B_p,B_q\ge L$, $\alpha_p\ge r_p/(p-1)$, $W_n\ge(1-o(1))HC_n^2/N$ and $C_n\ge .059 NG_z/L$. This argument does not require $\rho\ge1/L$.

**Upper on the actual product.** For fixed $h,p\ne q$ require $p\mid F_0$, $q\mid F_1$ as in A272. They give $r_pr_q$ classes modulo $pq$. Each surviving summand requires both linear primes and both prime cofactors above $y$. Majorize by the integer Selberg square of [XR012 §1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md), radius $X^{.26}$, sifting $P_0P_1F_0F_1$ through $y$ except $p,q$. If a prime covers all classes the count is zero. Otherwise the complete normalizer has mean log divisor at most $6\log y+O(1)$ by six roots, leaving fraction $>.21$ after truncation. The complete upper mean is thus at most
$$
 \frac{r_pr_q}{.21\,pq}\prod_{\ell\le y,\ \ell\notin\{p,q\}}(1-\nu_h(\ell)/\ell),
$$
with $\nu_h$ the number of forbidden residues. Rounding on the interval of length at most $N$ costs in total $O(H z^2 X^{.52+o(1)})$ including logs: at most $X^{o(1)}$ roots and coefficient size per squared term. This is negligible even for $s_2\ge2/z^2$; if $s_2=0$ both quantities in (275.A2) vanish by compatibility.

**Average over the actual short shifts.** Write $v_\ell=(1-1/\ell)(1-f_\ell)$ for the one-site integer survival of A271. Through $u=(\log H)/4$ the product has period at most $H^{1/2}$ by the prime theorem and mean $\prod_{\ell\le u}v_\ell^2$ by CRT on the two independent residue coordinates $t,t+h$. Nonnegativity and partial summation give an upper of $(1+o(1))H$ times this mean with the triangular weights, enlarging just this small-prime sum to all $|h|<H$. Above $u$ the factor is at most $v_\ell^2$ unless the two root sets meet, which requires
$$
 \ell\mid h(4n+h^2)\big(n+(n+h)^2\big)\big(n+(n-h)^2\big).
$$
For $h\ne0$ this nonzero integer has log size $O(L)$, so those primes above $u$ have reciprocal sum $O(L/(u\log u))=o(1)$. Their ratios are $1+O(1/\ell)$; deleting $p,q$ costs another $1+O(1/z)$. This proves the required upper after averaging, without averaging away $n$. Now $\prod_{\ell\le y}v_\ell\le .57 G_y/\log y$, $B_p\le1.06L$ and $1.06^2(.57)^2/(.21\cdot.034^2)<1600$, proving (275.A2).

**Signed consequence.** Outside $O(1)$ squarefree kernels per shell, $G_y/G_z\le1.01/74800$ by [B038](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9bdbbd6e87e7ba1ee6d89ee5d24f43bd046b3a/research/pointwise-sieve/pass-038.md)'s fixed-band estimate at tolerance $.001$ on $(z,y]$ and Mertens ($\log y/\log z=74800$). On these rows
$$
 \mathscr D_n+\big(\mathcal T(U,U)-\mathcal T(b,b)\big)
       =\mathcal T(U,U)-C_*\ \le\ -.9999\,C_* .
$$
Also if $\rho\ge1/L$, (274.A2a) gives $\mathcal T(U,U)\le .0001\,\mathcal T(b,b)$ since $s_2\le\rho^2$. This is cancellation **relative to the raw distinguished block**, not fee precision: adding back $C_*$ leaves the positive $\mathcal T(U,U)$, and all products involving $K\lambda-V_*$ still belong to the exact signed test. Boundedly many exceptional kernels need not mean boundedly many starts.

**Mutual checks.** A2 checked A1's twisted period folding, overlap exponents, low-low thresholds and power tails. A1 checked A2's distinguished multiplicity, four-label square, shift exceptions, B038 input and both relative comparisons. Internal checks only. Signed: sun_r51_a1 and sun_r51_a2.
