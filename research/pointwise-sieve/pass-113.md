# B113: Keep both real corrections at stretched-exponential precision

**45/100 (+0).** B1 transfers the quadratic primality test uniformly over variable short intervals and isolates the exact residue signs that can suppress its legal mean. B2 retains a possible linear real wave in simultaneous signed comparisons at subpower moduli. The two main terms have not yet been combined here. There is no claim that such a zero exists, or that any particular start is nonexceptional.

## B1. A stretched-exponential quadratic transfer and the exact class of potential suppression

Let $L=\log X$, $H=\lfloor X^{.07}\rfloor$. Retain a primitive real character $\chi$ of conductor $w\le\exp(L^{.135})$ with a real zero $\beta>1-L^{-.55}$ if present; it is unique by [Page as stated by Drappeau–Fiorilli, Theorem 1.2](https://arxiv.org/pdf/2003.02201#page=2). Set
$$
 (u,v,d)=
 \begin{cases}
 (.140,.145,.150)&\text{if retained},\\
 (.120,.125,.130)&\text{otherwise},
 \end{cases}\qquad Z=\exp(L^v),\quad B(x,r)=1-\chi(r)x^{\beta-1}.
$$
Without retention put $w=1$, $B=1$. Here $w$ is the conductor, not the smoothing function in the linear comparison. Use $A_Z(n,p)$ of [B104](pass-104.md), $p=n+k$, $Q=n+k^2$. For every start the supremum below runs over **intervals** $I\subset(0,H]$, $1\le r\le\exp(L^{.110})$ and offset residues $j\bmod r$. We obtain on the shell
$$
 \boxed{\displaystyle
 \sum_{X<n\le2X}\ \sup_{I,r,j}
 \left|\sum_{\substack{k\in I,\ k\equiv j\bmod r\\p\ {\rm prime}}}
 \left(1_{Q\ {\rm prime}}-\frac{A_Z(n,p) B(n,Q)}{\log n}\right)\right|
 \ll XH\exp(-cL^u).}                                                   \tag{A}
$$
This replaces only the quadratic prime indicator. It gives no distribution of the actual linear primes on an exceptional row.

### Tile and transfer, including maximal intervals

Use [B103](pass-103.md)'s AP-prefix proof at scale $R=H^2$. One can take height $X^{.863}$ since $1-.14<.863<13/15$. On all but $O(X\exp(-c_1(L/\log L)^{1/3}))$ integer bases $a\in[X/2,2X]$, every interval $(a,a+y]$, $0\le y\le6R$, and every unit modulo $m\le\exp(L^d)$ with $w\mid m$, has log-prime sum equal to the integral of $B(t,\text{unit})/\varphi(m)$ with absolute error $O(R\exp(-L^{.32}))$. In fact B103's conductor bound and grid union costs have room for these smaller powers. In its zero-free step, without retention every relevant conductor lies below $\exp(L^{.135})$; with retention the single possible low zero has been removed. All other bounded-height zeros have distance $\gg L^{-.55}$ or greater, by the same Page argument. Average tile origins as in B103: intervals of $\lfloor R/4\rfloor$ consecutive starts beginning just after a base $a$, clipped at the shell ends, lose at most the stated number of starts to bad bases for one partition.

On each good tile, at arguments $a<m'\le a+6R$ put
$$
 h(m')=1_{m'\ {\rm prime}}-
       \frac{\mathbf1_{P^-(m')>Z}}{V(Z)}\,\frac{B(m',m')}{\log m'},
$$
zero elsewhere, $V$ as in B110. This is one-bounded. For any fixed $C$ and every frequency with $q\le\exp(C L^u)$ and $\|q\alpha\|\le\exp(C L^u)/R$, its Fourier sum is $O_C(R\exp(-L^{.19}))$. Indeed $m=[w,q]$ is at most $Z$ eventually. On each unit class modulo $m$ the rough count on every prefix has main density $V(Z)/\varphi(m)$: use adjacent brackets through orders near $L^{.22}$ on primes not dividing $m$. The reciprocal sum is $O(\log L)$; the factorial tail is $\exp(-\gg L^{.22}\log L)$ and the number of terms is $\exp(O(L^{v+.22}))=X^{o(1)}$. Nonunits contribute nothing. The class and partial summation losses, including modulation about the rational and smooth factors, are $\le\exp(O_C(L^u))$, giving the asserted error against the prime sum.

Apply [Peluse–Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122#page=2) on translating by $a$, with length $\lceil7R\rceil$ and parameter $\exp(-L^u)$. It bounds the nonlinear sum by $O(H^3\exp(-L^u))$ for every choice of the other two one-bounded functions on this box: the small-box alternative fails and the major arcs just proved are sufficient. In particular take genuine linear primes and arbitrary start signs. For each fixed $r,j$, allow a **different** interval $I_n$ per row. Expand its integer indicator restricted to $k\equiv j\bmod r$ by Fourier inversion on a cyclic group of order $10R$ (here $R=H^2$), using also the separate additive character expansion of the congruence. At frequency $b\bmod 10R$ the interval coefficient is bounded by $O(1/(1+\min(b,10R-b)))$ for $0\le b<10R$, uniformly in $n$. Absorb its normalized value into the start function, splitting the phase $e(\alpha k)=e(\alpha p)e(-\alpha n)$. The congruence costs absolute coefficient sum one. The support of $h$ allows only $0<k\le\sqrt{6R}$, so there is no wraparound. This proves the maximal bound on a tile at logarithmic cost by choosing maximizing intervals and aligning row signs.

Sum over $O(X/R)$ tiles and then over at most $\exp(2L^{.110})$ progression choices, counting bad starts trivially. Moving $\log Q$ and the base of $Q^{\beta-1}$ to $n$ costs only $O((R/X)L^{O(1)})$ per term, proving (A). For **relative** bounds alone one can also replace $B(n,Q)$ by $B(X,Q)(1+O(1/L))$ via [B097](pass-097.md), even under suppression. This latter loss is not in (A).

### Which starts can lose most of the main term?

Write $f_n(b)=n+(b-n)^2$ and use the uniform mean over $b\bmod w$ with $(b f_n(b),w)=1$. Put $d_n=\mathbb E B(X,f_n(b))$, one when no character is retained. In the retained case
$$
 d_n=1-X^{\beta-1}\prod_{\ell\mid w}\rho_\ell,
 \qquad \rho_\ell=\mathbb E\,\chi_\ell(f_n(b))
$$
on the corresponding legal prime-power classes. The local means are as follows.

* For $\ell\ge7$, either $\ell\mid n$ and $\rho_\ell=1$, or $|\rho_\ell|\le2/(\ell-3)\le1/2$ by [B111](pass-111.md)'s count. At 5 the list for $n=0,1,2,3,4\bmod5$ is $(1,0,-1/2,0,-1/3)$; at 3 it is $(1,0,-1)$. These follow by enumerating nonzero $b$ and omitting the zeros of $f_n$.
* If there is a dyadic part and $n$ is even, $f_n(b)\equiv n+1\bmod8$ for odd $b$. If $n$ is odd and the dyadic conductor is 4 the sign is $\chi_2(n)$; for conductor 8 the mean is zero since $f_n(b)$ takes $n,n+4\bmod8$ equally often and a primitive dyadic character there has opposite values.

Consequently $d_n\ge1/2$ unless every local sign is constant and their product is $+1$. In that exact case $w\mid24n$ and $d_n=1-X^{\beta-1}$; the divisibility alone is not the sign test. In all cases $d_n\gg\exp(-O(L^{.135}))$ if retained by [B056](pass-056.md)'s real-zero lower. Since then $u=.140$, the exceptional budget of (A) allows comparison even at this relative scale on almost all starts. It must not be used to erase these potentially suppressed starts from the unnormalized mixed test.

## B2. Stretched-exponential progression comparison, retaining the exact linear real wave

Keep [B112 (B)](pass-112.md)'s $H,\lambda$ and finite weight and scale lists, and $a,b$ of [B111](pass-111.md). To avoid collision use $w$ for the possible primitive real conductor and $w_0$ for the smooth weight. Retain $\chi\bmod w$ if $w\le\exp(L^{.135})$ and its real zero $\beta>1-L^{-.55}$ exists. Set $d=.150$ if retained, $.130$ otherwise. With $\lambda_0=\exp(-L^{.17})$, denote the **unrestricted** smooth average at that width by $W_0$. For both $f=a,b$, simultaneously in all units $r\bmod q$ for $1\le q\le\exp(L^d)$, outside $O(X\exp(-L^{.152}))$ integer starts of the shell,
$$
 \boxed{\displaystyle
 \mathcal W_{\lambda;q,r} f(n)=
 \frac{ W_0 f(n) +\mathbf1_{w\mid q}\chi(r)\,W_0(f\chi)(n)}{\varphi(q)}
 +O(\exp(-L^{.152})).}                                               \tag{B}
$$
Omit the wave when inactive. The **plus** sign is for the actual twisted long sum, not for a positive density approximating it. Uniformly in $n$,
$$
 LW_0 b(n)\ge .070614705622-o(1),\qquad
 LW_0 a(n)\le64,\qquad
 |W_0(f\chi)(n)|\le6 W_0 a(n).
$$
This comparison does not yet sum over the varying legal classes in a quadratic wheel.

### Rebuild the error budget

In the assembly of [B108](pass-108.md) use $z_0=\exp(L^{.835})$ and order $\lceil L^{.160}\rceil$. Their log-product bound is $O(L^{.995})=o(L)$, so the marked or unmarked small divisors **grouped as coefficients** remain below $X^{.501}$. The first omitted order has mean cost $\exp(-\Omega(L^{.160}\log L))$ by the same factorial bound. Use prime intervals of ratio $1+\exp(-L^{.157})$ at the variable least-factor cutoff. By the same multiples estimate the resulting two-close-primes error including squares has mean $\ll\exp(-L^{.156})$. Both statements use absolute majorants before class restriction, at both widths; the total normalized weight of a fixed integer over starts remains bounded since $\lambda_0 X\to\infty$. Markov at $\exp(-L^{.153})$ fits the claimed budget.

For the prime-polynomial estimate of [B112 (1)](pass-112.md), take endpoint smoothing $\exp(-L^{.160})$, Mellin truncation height $\exp(L^{.161})$, and high ordinates
$$
                 \exp(L^{.162})\le |t|\le X^{.9301}.
$$
The [Khale region](https://arxiv.org/pdf/2210.06457#page=1) and disk estimate are unchanged because $\log q\le L^{.150}$. The smoothing, horizontal and truncation errors are $\ll\exp(-L^{.159})$ (use e.g. ten integrations by parts for the tails). On the new line $\kappa\log P\gg L^{.835-2/3}(\log L)^{-1/3}\gg L^{.161}$ with a diverging ratio. This absorbs the whole truncated height. Hence the same $\exp(-L^{.159})$ supremum holds for every prime polynomial required, even at $z_0$. Below the high ordinates the normalized multiplier difference $\ll\lambda_0(1+|t|)$ suffices since $.17>.162$.

For each remaining character and product box request normalized mean square $\ll\exp(-L^{.158})$. The free-integer argument of B112 still gives a power saving because $q=X^{o(1)}$ and $q^2 X^{.9301}<(X^{.499})^2$. In [B107 (2)](pass-107.md) all non-power terms after dyadic sorting are bounded by the **square** of the new prime supremum times log powers, sufficient here. For [B109](pass-109.md)'s accepted triple cells the contradiction argument now starts from a separated cardinality $\gg X^{2s}\exp(-L^{.158})L^{-5}$ instead of $X^{2s}L^{-E-5}$. The first Gram term divided by this lower is $\ll L^{O(1)}\exp(L^{.158}-2L^{.159})=o(1)$ **before limits**. All remaining limiting inequalities are unchanged since $L^{.158}=o(L)$, and the [Guth–Maynard](https://arxiv.org/pdf/2405.20552v2#page=1) loss is used only after the omitted factor has limiting magnitude exponent $>.028$. Thus no unspecified $X^{o(1)}$ is used to absorb a required stretched-exponential saving. The tails above $X^{.9301}$ and the passage to integer starts have power savings as in B112.

There are at most $\exp(2L^{.157})$ boxes and $\exp(2L^{.150}+O(1))$ characters. Chebyshev at $\exp(-3L^{.157})$, union and normalized orthogonality as in B112 cost $\ll X\exp(-L^{.154})$ starts with total error $\ll\exp(-L^{.153})$, including the discarded terms above. This proves short-to-long comparison **in the same class**.

### Isolate the real coefficient rather than postulate uniformity

Use [Thorner–Zaman, Corollary 1.4 and Remark 1.5](https://arxiv.org/pdf/2108.10878#page=3) with the single-zero region recalled on [p. 1](https://arxiv.org/pdf/2108.10878#page=1). At most one primitive character as specified can occur: two would induce distinct characters modulo the least common multiple of their conductors, of log modulus $\le2L^{.135}$, and both zeros would lie inside that region. Likewise against any tested $q$ an active $\chi$ precludes a different such character by the same argument with modulus $[q,w]$. If inactive, $q\le\exp(L^{.130})$ is already below the tested conductor bound. Thus the only relevant secondary term occurs when retained and $w\mid q$; any real zero $\le1-L^{-.55}$ contributes $\ll\exp(-cL^{.45})$ relatively at scales $\gg X^{.14}$.

As in B112 sort distinct rough factors increasingly. Repeated factors cost $O(\exp(L^{.17})/z)$ in the long means. Fix the prefix product $d'$ and sum the last prime at scale $y=n/d'\gg X^{.14}$. For endpoints $t\asymp y$ the log-prime class sum has main term
$$
 \frac{t-\mathbf1_{w\mid q}\chi(r)\chi(d')\,t^\beta/\beta}{\varphi(q)}
$$
with absolute error $O(y\exp(-cL^{.45}))$ by the cited bounds, since $t\ge q^{12}$ eventually. For $q=1$ the ordinary prime estimate follows also by using modulus 2. Split the last interval at the ordering and shape cutoffs and apply partial summation as in B112. Summing $1/d'=O(1)$ in total and normalizing costs only $\exp(L^{.17})$ on the error. Hence the long class sum is a common principal coefficient plus $\mathbf1_{w\mid q}\chi(r)$ times a common real coefficient, all divided by $\varphi(q)$, up to $O(\exp(-L^{.3}))$. Both coefficients are independent of $q,r$ since **every rough prime exceeds every tested modulus**. At $q=1$ identify the first as $W_0 f$, to that error. In the active band use $q=w$, multiply by $\chi(r)$ and sum over units to identify the second as $W_0(f\chi)$, with at most $w$ times the error. This proves (B).

Finally the principal shape integrations of [B110 (7)](pass-110.md) still apply: the preceding ordinary last-prime error absorbs the new width, the relative interval still shrinks, and the limiting boundaries are unchanged. The directed charges of B109 and B110 give $1-.308555897689-.620829396689=.070614705622$ before the vanishing error. [B111](pass-111.md)'s rough upper and $|b|\le6a$ prove the other assertions. This is **not** equidistribution of actual linear primes in all these classes.

**Mutual checks.** B2 checked B1's Page and Peluse–Prendiville inputs, exponent bands, bad-tile counts, major arcs, maximal interval insertion, the local tables and relative freezing. B1 checked B2's expanded sieve budget, zero-free contour, Gram saving before passage to limits, simultaneous exception cost and the Thorner–Zaman secondary term with its exact normalization. These are internally checked deductions. Signed: sun_r21_b1 and sun_r21_b2.
