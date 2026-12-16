# A281: Exact five-factor signs and a weighted native progression discrepancy

**R52 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A280](pass-280.md) and [Council 280](handoff-280.md). The short row and [A271](pass-271.md)'s native graph have separate cutoffs, selectors and notation. Both comparisons are classical. No designated unresolved start is certified.

## A1. The exact adverse five-factor list on guarded short deficiencies

Use [Council 280](handoff-280.md)'s A1 population throughout: $X<n\le2X$, actual [A011](pass-011.md) deficiency (the same true count test at $2X$), no independently certified hit, [A264](pass-264.md)'s kernel strip, [A277](pass-277.md)'s two linear tests and **both** measured [A280](pass-280.md) tests (280.1). Put
$$
 H_s=\lfloor\sqrt X\rfloor,\quad V_s=(H_s/2,H_s],\quad L=\log X,\quad
 U=(\log L)^4,\quad Z=H_s e^{-2U},\quad R=H_s e^{-U},\quad w=e^{(\log L)^2}.
$$
Keep $x=Q=n+k^2$, $a_k=W(k)\Theta(n+k)$, $I=\int_{V_s}W(t)\,dt$, $\mathcal R$ the squarefree $x$ with $P^-(x)>w$, and $p=P^+(x),m=x/p$. Use $M_n=.00005 I G(X^{.24995})$ and $J_n$ exactly the mass of [(278.1)](pass-278.md) with $p>Z,\ 1<m\le Z$. Assume $J_n\le M_n/4$ only for this test.

For $x$ composite on $\mathcal R$ the two terms of [(279.1)](pass-279.md), counting zero for $p>Z,m\le Z$, have the single coefficient
$$
 b(x)=-A_Z(x)=-A_{\sqrt x}(x)+\sum_{d\mid x,\ Z<d<\sqrt x}\mu(d).
 \tag{281.1}
$$
There is no square-root tie. The target $B_n\ge-M_n$ uses the **whole** sum $\sum_{k\in\mathcal R,\ \Omega(x)\ge5}a_k b(x)$. For even arity the center vanishes by complement; it also vanishes for any composite with $p>\sqrt x$, by summing on the proper cofactor. Neither fact cancels the second term of (281.1).

Write a five-factor site as $q_1<\cdots<q_5=p$ and let $j$ count pairs with product $>\sqrt x$. For $p<\sqrt x$ the center contains the unit, five singletons, $10-j$ pairs and $j$ complementary triples; it contains no quadruple. Hence $-A_{\sqrt x}=2j-6$. The center is adverse exactly for
$$
 q_2 q_5\le\sqrt x,\qquad q_3 q_4\le\sqrt x.
$$
Each violation gives at least three exceeding pairs by order; if both tests hold only $(3,5),(4,5)$ can exceed.

**At the actual cutoff the list changes.** If $p\le Z$ let $h$ count pairs $>Z$ and $g$ count pairs $\ge x/Z$. Then
$$
 b(x)=h+g-6,\qquad b(x)<0\iff h+g\le5.                                  \tag{281.2}
$$
Indeed $10-h$ pairs and precisely $g$ triples survive. The correction $h-j$ credits pairs crossing below the center; $j-g$ debits their counterpart list of crossing triples. If $p>Z$ and $m>Z$, instead put $t=m/Z$. Then $b(x)=A_{<t}(m)$, with the **strict** cutoff. As $t\le4X/Z^2\ll e^{4U}$ while $q_4\ge m^{1/4}>Z^{1/4}$, this is
$$
 1-\#\{i\le3:q_i<t\}+\#\{i<j\le3:q_iq_j<t\}-1_{q_1q_2q_3<t}.
$$
It is at least $-2$ (the last indicator forces all three pairs). If $p>Z,\ m\le Z$ the coefficient is exactly zero. This includes all five-factor placements; no center-to-$Z$ displacement is treated as relatively small.

The remaining $(278.1)$ mass after primes, the low-arity edge and $J_n$ is at least $(3/4-o(1))M_n$ by A280. It consists of triples with $p\le Z$, each giving $+2$. The other off-edge terms of arity at most four are nonnegative and the edge costs $o(M_n)$ by (280.1); A011 makes the left side of (279.1) negligible. Hence a surviving row would require $B_n\le-(1.5-o(1))M_n$. Neither the signed five-factor list nor the entire $\Omega\ge6$ remainder has yet been bounded from below at the required scale. The separate high-$J_n$ branch is open; the new measured guards are not automatic. Nothing here prices [A270](pass-270.md)'s original full $\Pi_+$ exterior or removes its output-wave guards.

## A2. The actual mixed rectangle: one weighted center and the exact discrepancy

Use [Council 280](handoff-280.md)'s native $E,N,K,H,\lambda,M,z,V$. In particular $E$ consists of the actual unresolved [A011](pass-011.md) deficiencies with $G_n\le2\lambda C_n$ (upper endpoint only by that test), not the full shell. On each ordered edge $l=k+h$, $k,l\in V$, $\sqrt H<|h|<H$, take [A279](pass-279.md)'s common $Z=B\lfloor\min(k,l)/B\rfloor$, $B=\lfloor M/L^{10}\rfloor$. In the **full** pair sum return every edge flagged at either end by a divisor in $(Z,Z+2B]$ with its actual product. Its triggering factor is composite so that product is at most $K^2\lambda^2$; A279's uniform $O(BL^2)$ triggering offsets thus cost at most $O(K^2H\lambda^2 M/L^8)$ per row in the upper direction. This does **not** bound the absolute value of isolated mixed expansions on flagged edges. We expand only unflagged edges.

Fix such offsets and sum over squarefree $r=pd\in(X^{.526},X^{.540}]$ with $p=P^-(r)>z$, $d>1$. Use $n=ru-k^2$, $x=ru=Q_k$, $y=ru+\Delta=Q_l$, $\Delta=l^2-k^2$. Write
$$
 W(u)=2(1-|h|/H)(\mu(d)+\mu(u))\log x
$$
on $n\in E$, $d<u\le Z$, $P^-(u)>p$, both $n+k,n+l$ genuinely prime, both outputs squarefree, $z$-rough and coprime to $n+1$, $(P_k x,P_l y)=1$, both unflagged; zero otherwise. Thus the two orientations and both cofactor signs are retained. Since $p>r^2/x$, actually $p\gg X^{.00198}$ in this band.

For $Y=X^{.104}$ let $\mathcal S$ consist of squarefree $s\le Y$ free of primes through $z$ with
$$
 (s,r\Delta(l^2-k)(l^2-l)(l^2-1))=1.
$$
This loses no divisor of $y$ on the support: use $(x,y)=1$, both primes $>Y$, and $(y,n+1)=1$. For each $s$ put $b_s=-\Delta\bar r\bmod s$. The progression is $u=b_s+sj$, $n=rb_s-k^2+rsj$. Let $\mathcal U_s$ be the residues with $(uP_kP_l(n+1),s)=1$ in these variables; $b_s\in\mathcal U_s$, and $D_s=\#\mathcal U_s$ is the product over $q\mid s$ of $q$ minus the number of distinct roots of these four linear factors modulo $q$. Use the one residue convention for $s=1$. Define
$$
 J(u)=\sum_{s\in\mathcal S}\frac{\mu(s)1_{u\in\mathcal U_s}}{D_s},\qquad
 R_s(u)=1_{u\equiv b_s\bmod s}-1_{u\in\mathcal U_s}/D_s.
$$
Writing $\sum_*$ for the actual $k,h,r,u$ summation, the exact sought left side is
$$
 \underbrace{\sum_* W(u)(K\lambda-\log y\, J(u))}_{\mathcal P}
 -\underbrace{\sum_* W(u)\log y\sum_{s\in\mathcal S}\mu(s)R_s(u)}_{\mathcal D}. \tag{281.A2}
$$
Only the **bare** sum of $R_s$ over a period vanishes. Even the first nontrivial $s=q$ prime needs the actual difference between the $b_q$ progression and the eligible mean of $W(u)\log y$; the $u$ sign, least factor, two primes, flags and $E$ need not be constant on either. The required aggregate lower is $\mathcal D\ge\mathcal P-.01 K^2 H\lambda^2\sum_{n\in E} C_n^2/N$, not an estimate for unweighted progressions. Neither it nor the stronger absolute singleton-scale goal on the mixed expression follows here. [XR021](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-021.md)–[XR022](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md)'s separate native projections are not this selected edge comparison.

**Mutual checks.** A2 checked the five-factor center, both cutoff conventions, edge sign and deficiency margin. A1 checked the flagged return, least-factor bound, progression coprimalities, eligible centering and discrepancy orientation. Internal checks only. Signed: sun_r52_a1 and sun_r52_a2.
