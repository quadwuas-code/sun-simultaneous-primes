# B214: Arbitrary sparse masks, genuine prime pairs and the remaining intersection

**R41 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B213](pass-213.md). Where indicated we use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Arbitrary completed-frequency masks, not just low Fourier mass

In [B213 (101)](pass-213.md) one may remove **any** $\le J$ completed frequencies separately at each $r,d$, with these two adjustments:

* require $|h-h'|>X^{.145}$ instead of $X^{.141}$;
* take [B212](pass-212.md)'s tests $|uh-u'h'|>X^{.073}$ only for a list of at most $X^{.0002}$ primitive pairs in its range, chosen per $r,d$, independent of $k$.

Keep all other cuts, in particular **all** the tests (100), and the $O(X^{-.001})$ error in (99). No small Fourier mass, intervals or common choices in the dual masks are required. This permits deleting the largest $J$ complete off-diagonal contributions per modulus after all indicated cuts. It does not bound their complement.

### Pay the sparse masks after separating the two frequency labels

First do the indicated $h,h'$ deletions as in B211–212 on the unmasked sum. The diagonal neighborhood costs $X^{-.0026+o(1)}$ by the new degree. Distinct primitive lines up to common sign have disjoint bad strips on the retained region: a nonzero integer determinant would force both $|h|,|h'|\le 2X^{.144}$ by Cramer's rule. Deduplicate signs. Hence the allowed ratio mask there is one minus a **sum** of indicators.

Before opening the roots remove the chosen completed frequencies. To justify this order, represent the remaining $h,h'$ masks as follows. Each interval condition on $h-h'$ or $uh-u'h'$ has a separated expansion of mass $O(\log X)$, by the discrete Fourier series on a period longer than twice the full range. The gcd condition is a sum of $1_{j\mid h}1_{j\mid h'}$, $j\le H$, with coefficients bounded by $\tau(j)$ by divisor inversion. For each $j$, each separated term still has two unit-bounded factors in $h$ and $h'$. Apply Cauchy on the complete inverse variable in B213 to the two **different** sums. Each squared sum costs at most $O(D)$ times the subpower-weighted count of collisions $ha=h'b\bmod d$ with both frequencies divisible by $j$. Summed over $r,d$ this count is
$$
 \ll X^{o(1)}(TsH/j+Rs^2H^2/j^2)\ll X^{o(1)}TsH/j.
$$
The estimate is independent of the two phases, the selected $k$ and the lists. Thus B213's deletion now costs
$$
 \ll X^{.0002+o(1)}\frac{JH}{sR^2}\sum_{j\le H}\frac{\tau(j)}j
 \ll X^{-.0014+o(1)}.
$$
No absolute values were inserted between frequencies **inside** each squared sum.

### Recover the later cuts by a local CRT gain

The removed set may have large Fourier mass, so one cannot simply translate the physical weight as before. Instead, for $g=(w,d)$ and $q=d/g$, squarefreeness gives
$$
 |S(k,w;d)|\ll X^{o(1)}(k,g)\sqrt q.
$$
Indeed the component mod $g$ is Ramanujan and the component mod $q$ has a unit second entry, so [Weil (5.1)](https://arxiv.org/pdf/1609.06740#page=14) applies. Also $\sum_{1\le k\le A}(k,g)\le A\tau(g)$. Therefore, by decay of $\widehat V$, even the sum of **absolute** completed terms with prefactor $M/d$ costs $\ll X^{o(1)}(M/q+\sqrt q)$, handling zero separately and using dyads past $d/M$. This recovers B211's reduced-modulus kernel bound for arbitrary masks. Its equal-start and large-gcd deletions now apply unchanged. Finish with B212's absolute zero and dagger estimates. The useful step is keeping the Ramanujan factor instead of bounding the whole modulus by the generic gcd form of Weil.

## B2. Two actual pair asymptotics, one unresolved shared term

On #003 take [B213](pass-213.md)'s $H=\lfloor X^{.30}\rfloor$, $R=\lfloor X^{10^{-8}}\rfloor$, $F=\Lambda-C_R$. Write $N_\pm$ for the two counts on a test $k\in I\subseteq[H]$, $k\equiv b\bmod r$, requiring $n\pm k,Q=n+k^2$ prime, and $N_3$ for the count requiring all three. For $a=+,-,3$ use $\nu_{a,p}$ for the root count of the corresponding product mod $p$; set $j_\pm=2$, $j_3=3$ and
$$
 S_a(n;r)=\prod_p\frac{1-\nu_{a,p}/p}{(1-1/p)^{j_a}}
                    \prod_{p\mid r}(1-\nu_{a,p}/p)^{-1}.
$$
For some $\xi>0$, outside $O(X^{1-\xi})$ starts $X<n\le2X$, **simultaneously** for every such interval and class with $r\le X^\xi$, each line when its own product at $b$ is coprime to $r$,
$$
 \boxed{\begin{aligned}
 N_\pm&=\frac{|I|S_\pm(n;r)}{r(\log n)^2}+O(HX^{-3\xi}),\\
 N_3&=\frac{|I|S_3(n;r)}{r(\log n)^3}
       +\frac{\mathcal B(n;I,b,r)}{(\log n)^3}+O(HX^{-3\xi}),\\
 \mathcal B(n;I,b,r)&=\sum_{k\in I,\ k\equiv b\ (r)}
                    F(n-k)F(n+k)\Lambda(n+k^2).
 \end{aligned}} \tag{B}
$$
In particular the **actual Sun pair** in the first line with sign $+$ has $\gg |I|/(r\log^2 X\log\log X)$ hits for $|I|\ge HX^{-\xi/2}$. Neither the intersection nor the size of its error follows by combining the two pair counts.

### Why there are no individual linear errors left

Apply B213 to $G=1$ (cut at $4X$) or $G=C_R$ by [B201](pass-201.md)'s divisor expansion, with $v=\Lambda/(2\log X)$ on the output hull and zero elsewhere. Both companions are Type I. For either pair this removes its linear discrepancy. For the triple expand
$$
 \Lambda(M)\Lambda(P)
 =C_R(M)C_R(P)+F(M)C_R(P)+C_R(M)F(P)+F(M)F(P).
$$
Both middle terms against the genuine $\Lambda(Q)$ are paid, not the last. Replace the quadratic only in the first term by [B211](pass-211.md), also valid with just one model since that reduces Fourier mass. Thus for some $\kappa'>0$ the remaining errors before simultaneous selection have summed absolute size $O(X^{1-\kappa'}H)$ per test and per line. No estimate on $\mathcal B$ was used.

Complete each model by [B205](pass-205.md) with $D=\lfloor X^{.01}\rfloor$. In the two-slot version just omit the absent linear choices: the other linear singleton still vanishes at $p\nmid r$, the same quadratic singleton remains, and the packet bound uses the same exceptional primes dividing $2rn(n+1)$. The pair product converges and $S_\pm(n;r)\gg1/\log\log X$ by [B198](pass-198.md)'s tail proof: $\nu_{\pm,p}=2+\chi(p)$ away from $2n(n+1)$, and for $p\ge5$ use $(1-3/p)/(1-1/p)^2=(1-1/p)(1+O(p^{-2}))$. Positivity at $2,3$ follows already from the triple.

Choose $0<\xi<\min(\kappa'/30,10^{-11})$. Use [B208](pass-208.md)'s grid with spacing $\lfloor HX^{-4\xi}\rfloor$ including both ends, costing $O(X^{10\xi})$ tests. Markov at $HX^{-3\xi}$ and the pointwise subpower bound between grid points give the simultaneous errors. Remove all starts with a proper power in any slot, $O(H\sqrt X\log X)$ of them. The weights converting the indicators of the actual pairs and triples are $(\log n)^{j_a}(1+O(X^{-.40}))$. The signed term is kept as written and never interpreted as a prime count. This proves (B); in particular the requested stronger triple would follow from $\mathcal B\ll HX^{-2\xi}$ on the same tests off a power exception.

### The scale of the missing intersection

In a triple-legal class and $|I|\ge HX^{-\xi/2}$ the ratio of the proposed triple main term to either pair main term is
$$
 \frac{S_3(n;r)}{S_\pm(n;r)\log n}
 \asymp\frac1{\log n}
       \prod_{p\mid 2rn(n+1)}(1-1/p)^{-1}.
$$
Indeed for $p\nmid 2rn(n+1)$ one extra distinct root changes the ratio by a factor $1+O(p^{-2})$. At $p\mid r$ the root counts cancel; at $p\mid 2n(n+1)$ the omitted linear root was already forbidden. Thus a completely missing intersection would force $\mathcal B=-(1+o(1))|I|S_3(n;r)/r$, even though both pair counts have their predicted sizes. A power-saving bound for this signed term is not proved here.

### Stop a rough indicator while one factor remains short

Fix $z=X^{.298}$ and $D_0=X^{.0001}$. Write $\mathcal C(m)$ for the indicator that $m$ is a product of **two or three distinct primes**, all $>z$. For either ordering $(J,K)$ of $(M,P)$, on the same triple-legal tests after shrinking $\xi$ if needed,
$$
 \mathcal B(n;I,b,r)
 =-\sum_{k\in I,\ k\equiv b\ (r)}
        F(J)\Lambda(Q)(\log K)\mathcal C(K)+O(HX^{-3\xi}). \tag{B1}
$$

Indeed $G(m)=(\log m)1_{P^-(m)>z}$ fits B213 as a combination of total coefficient mass $X^{o(1)}$. Expand inclusion-exclusion over squarefree divisors supported on primes $\le z$. Those $<D_0$ give Type I. In every other divisor take the ascending prime prefix $d$ first reaching $D_0$; then $d\le D_0 z\le X^{.299}$. Apart from the prefix restriction its coefficient is $\mu(d)$. The remaining divisor $e$ in $m=dj$ satisfies $e\mid j$ and uses primes $\le z$ strictly larger than $P^+(d)$. Separate this last inequality by Fourier expansion of $1_{P^-(e)-P^+(d)>0}$ on a cyclic group of order $\lceil 40X\rceil$, giving coefficient mass $O(\log X)$; use sentinel $\lceil5X\rceil$ for $e=1$. Each resulting $j$-coefficient is a divisor sum bounded by $X^{o(1)}$, so these are Type II. In both cases split $\log m=\log d+\log j$. B213 therefore pays $F(J)G(K)\Lambda(Q)$, as well as the $C_R(K)$ term. Since $z^4>4X$, after the previous prime-power deletion the only further issue is a square factor $p^2\mid K$ for $p>z$. There are $O(XH/z)$ such pairs by summing $O(X/p^2)$ possibilities per offset, so Markov gives the required error on all tests. This proves (B1), shifting the problem to a signed error on actual composite offsets, not proving its smallness.

**Mutual checks.** B2 checked the frequency-set mask, primitive line disjointness, gcd and interval expansions, unitary cost and CRT splitting. B1 checked signed replacements, sieve stopping and separation, class and power budgets. Internal review only. Signed: sun_r41_b1 and sun_r41_b2.
