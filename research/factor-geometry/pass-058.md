# C058: Genuine witnesses in every admissible pair of subpower residue classes

**55/100 (+0).** For all sufficiently large $Y$, uniformly in $r\le\exp((\log Y)^{.30})$ and $a,b\bmod r$ with $(r,(a+b)(a+b^2))=1$, the number of genuine pairs $(n,k)$ with
$$
 Y\le n<2Y,\quad H/2< k\le H=\lfloor\sqrt Y\rfloor,\quad
 n\equiv a,\ k\equiv b\pmod r,\quad n+k,\ n+k^2\ \mathrm{prime}
$$
is $\gg YH/(r\varphi(r)^2\log^2Y)$. In particular **every such cell** contains $\gg Y/(\varphi(r)^2\log^2 Y)$ distinct successful starts. This rules out the whole-class erasure in [C057](pass-057.md) for actual primes. It does not decide any prescribed start. This is an internal deduction, not a claim of novelty.

## C1. A genuine weighted count, including the major-arc correction

Put $I=(1.1Y,1.8Y], J=(Y,3Y], V=(H/2,H], f(k)=k^2-k$, with $L,H$ as in [C056](pass-056.md). Let $r\le\exp(L^{.30})$, and take any $a,b\bmod r$ with $A=a+b,B=a+b^2$ both units. Write $e(t)=\exp(2\pi i t)$. The integral over $\mathbb R/\mathbb Z$ of
$$
 F_{I,A}(\xi) F_{J,B}(-\xi) G_b(\xi),\qquad
 F_{I,A}(\xi)=\sum_{p\in I,\ p\equiv A\ (r)}(\log p)e(\xi p),\qquad
 G_b(\xi)=\sum_{k\in V,\ k\equiv b\ (r)}e(\xi f(k))
$$
counts prime $p\in I,q\in J$ and offsets $k\in V$ with $q=p+f(k)$ and these congruences, weighted by $\log p\log q$. Here $n=p-k$ lies in $[Y,2Y)$ for large $Y$ and is $a\bmod r$. Every counted triple is genuine.

Let $K=\exp(L^{.38})$. Use disjoint arcs $\xi=h/d+t$ at reduced fractions with $d\le K$, $|t|\le K/Y$. Outside them Dirichlet approximation at denominator limit $\lceil Y/K\rceil$ gives $K<d\le\lceil Y/K\rceil$, $|\xi-h/d|\le d^{-2}$. Inserting the congruence by additive characters, each resulting unfiltered quadratic sum, with any extra linear phase, has square bounded by
$$
 \ll H+\sum_{1\le u\le H}\min(H,\|2\xi u\|^{-1})
 \ll H+(1+H/d)(H+d\log(2d)).
$$
The first step differences the two copies and sums the remaining geometric progressions. In each block of length $\lfloor d/8\rfloor$ the fractional parts have spacing at least $1/(2d)$ by rational approximation, giving the second step. Hence $G_b\ll HL K^{-1/2}$. By Parseval and Cauchy on the prime sums the minor arcs cost $\ll YH L^3 K^{-1/2}$.

Use the possible Page zero $\beta$ for primitive real character $\chi$ of conductor $w$ in a sufficiently narrow strip $1-\beta<c_0/\log(10D)$ at $D=K\exp(L^{.30})$; use $w=1$ and only indices $i=j=0$ if absent. This need not be C056's choice. For every $l\le D$ and every unit $u\bmod l$, the log-weighted prime measure in that class has, on **every subinterval** of $[Y,3Y]$, integral differing from that of
$$
 \frac{1-1_{w\mid l}\chi(u)x^{\beta-1}}{\varphi(l)}\,dx
$$
by $O(Y\exp(-c\sqrt L))$ with the usual omission. Indeed difference [Thorner–Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) at common height $\exp(\sqrt L)$ as in [A012](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ad0df4a4bb43b4c63f7525936d1bc6a43d4751e3/research/almost-all/pass-012.md), using modulus 2 for 1. The classical zero-free region and Page uniqueness as there leave $1-\Re\rho\gg L^{-1/2}$ apart from the selected term. Each remaining difference integral costs $\ll Y\exp(-c'\sqrt L)/(1+|\Im\rho|)$ by direct integration below height 1 and endpoints above. The unit-height count costs only $O(L^2)$ after the harmonic sum per character; the explicit formula remainder is also acceptable.

With $m=[r,w]$ (brackets denote lcm), define
$$
 C_{A,i}(h/d)=\frac{\varphi(r)}{\varphi([m,d])}
  \sum_{\substack{x\bmod [m,d],\ x\equiv A\ (r)\\(x,[m,d])=1}}
  \chi(x)^i e(hx/d),\qquad
 K_b(h/d)=\frac{r}{[r,d]}\sum_{v\bmod [r,d],\ v\equiv b\ (r)} e(hf(v)/d).
$$
Use $\chi^0=1$. For $d\le K$, apply the prime estimate at $l=[r,d]\le D$, not $[m,d]$. The displayed extended coefficient is identical by projection: the average of $\chi$ over unit lifts is zero when $w\nmid l$ by primitivity and is constant otherwise. Thus on these arcs
$$
 F_{I,A}(\xi)=\frac1{\varphi(r)}\sum_{i=0,1}(-1)^i C_{A,i}(h/d)
 \int_I x^{i(\beta-1)}e(tx)\,dx+O(Y\exp(-c''\sqrt L)).
$$
Partial summation costs $O(1+K)$ and there are at most $D$ classes. Likewise for the second prime sum. Splitting the offset sum into classes and comparing with integrals gives
$$
 G_b(\xi)=r^{-1} K_b(h/d)\int_V e(tf(v))\,dv+O([r,d](1+K)).
$$
Since the total arc measure is $O(K^3/Y)$, these substitutions cost $o(YH/K)$ even bounding the other terms trivially.

For $i,j\in\{0,1\}$ let
$$
 S_{ij}=\sum_{d\ge1}\sum_{h\bmod d}^{*}
 C_{A,i}(h/d)C_{B,j}(-h/d)K_b(h/d).
$$
The absolute bounds below permit extending both the coefficient sum and the $t$-integral to infinity. Indeed each prime integral is $\ll Y/(1+Y|t|)$ by monotonicity and integration by parts; the remaining integral is at most $H$. The $t$ tail thus costs $O(YH/K)$ per coefficient. By Fourier inversion for the continuous convolution of the two interval weights, the weighted count equals
$$
 \frac1{r\varphi(r)^2}\int_V\int_I
 \sum_{i,j}(-1)^{i+j}x^{i(\beta-1)}
  (x+f(v))^{j(\beta-1)} S_{ij}\,dx\,dv
 +O(YH K^{-1/3}).
$$
Here $x+f(v)\in J$ throughout. In particular the exceptional powers are kept **inside** the integral, not frozen additively.

## C2. The singular series through an arbitrarily entangled Page modulus

Put $m=[r,w]$ (with $w=1$ when absent). For fixed $i,j$ write $S_{ij}$ for the full sum of the normalized arithmetic coefficients above, over every reduced $h/d\bmod1$ including $0/1$. Uniformly, its absolute sum is $O(rL^{O(1)})$; the absolute tail for $d>K$ is
$$
 \ll r^2 L^{O(1)}K^{-1/2}.
$$

Indeed the prime Fourier coefficient vanishes unless $d=l s$, $l\mid m$, $(s,m)=1$ and $s$ squarefree: average over the unit lifts of a fixed class modulo $m$, and use the Ramanujan sum off $m$. In this case decompose the reduced frequency as $u/l+v/s$ with each fraction reduced; the prime coefficient becomes $C_{A,i}(u/l)\mu(s)/\varphi(s)$, and likewise at the other sign. By Parseval
$$
 \sum_{l\mid m}\sum_{u\bmod l}^{*}|C_{A,i}(u/l)|^2
 =m\varphi(r)/\varphi(m)\ll rL^{O(1)}
$$
since these are all frequencies modulo $m$ and the probability on units in class $A$ has $\varphi(m)/\varphi(r)$ equal nonzero masses before twisting. By Cauchy this also bounds the absolute product sum for the two prime coefficients at $l$. The $s$-part sums to $1/\varphi(s)$ at fixed $s$. The quadratic factor has
$$
 |K_b(h/d)|\le\min(1,\sqrt{(2r^2,d)/d})\le\min(1,\sqrt{2}r/\sqrt d).
$$
In fact substitute $k=b+rt$ and average over $t\bmod d$; squaring leaves only differences $v$ with $d\mid 2r^2v$ by linear orthogonality. Sum $1/\varphi(s)$ up to $r^2$ and use $r/\sqrt{s}$ thereafter for the absolute sum. For the tail use $r/\sqrt{\max(K,s)}$ throughout. These bounds follow from $\sum_{s\le V}1/\varphi(s)\ll\log(2V)$ (expand $s/\varphi(s)=\sum_{d\mid s}\mu^2(d)/\varphi(d)$) and dyadic summation.

For real $p\in(1.1Y,1.8Y]$, $k\in(H/2,H]$, put $q=p+k^2-k$. Define $F_x(v)=1-\chi(v)x^{\beta-1}$ or 1 if absent. Summing all frequencies at $m$ by orthogonality and using CRT away from $m$ gives the combined integrand
$$
 \begin{aligned}
 &\sum_{i,j}(-1)^{i+j}p^{i(\beta-1)}q^{j(\beta-1)}S_{ij}\\
 &=\frac{r\varphi(r)^2}{\varphi(m)^2}
 \sum_{\substack{u,t\bmod m\\u\equiv A,\ t\equiv b\bmod r\\(u(u+t^2-t),m)=1}}
 F_p(u)F_q(u+t^2-t)
 \prod_{\ell\nmid m}\left(1+\frac1{(\ell-1)^2}\right).
 \end{aligned}
$$
Only the $i=j=0$ term is used if absent. Indeed the character sum over additive frequencies modulo $m$ gives $m$ when the two prime residues differ by $t^2-t$, zero otherwise. The other prime automatically lies in class $B\bmod r$. For any extra prime $\ell\nmid m$ the same orthogonality counts $(\ell-1)^2+1$ legal $(u,t)$ modulo $\ell$ since $t^2-t=0$ has two roots; the normalized local denominator is $(\ell-1)^2$. This also proves the formula by taking finite products and the absolutely convergent limit. With $F\equiv1$ the expression is $r\prod_{\ell\nmid r}(1+1/(\ell-1)^2)$: on prime powers supported by $r$ all imposed lifts are legal and on the other primes lifts merely repeat the prime counts.

If an odd $\ell\ge5$ divides $w$ but not $r$, the three local averages of the Legendre signs of $u,u+t^2-t$ and their product, on these legal residues, have absolute values
$$
 \frac{1,\ 1,\ \ell}{(\ell-1)^2+1}
$$
respectively. The first two sums remove just one forbidden value for $t^2-t\ne0$, using $\sum_t(\frac{t^2-t}{\ell})=-1$. For the product, the two zero shifts contribute $\ell-1$ each, all other shifts $-1$ each. The quadratic character identity follows by completing the square and counting solutions of $x^2-y^2=c\ne0$. CRT bounds every remaining local average in modulus by 1. Thus the signed expression divided by the unsigned is at least $1-(\ell+2)/((\ell-1)^2+1)\ge10/17$.

Otherwise $w\mid24r$ by primitivity of a real quadratic character. The effective class-number bound of [A009](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ad0df4a4bb43b4c63f7525936d1bc6a43d4751e3/research/almost-all/pass-009.md) applies also at the present Page level, yielding $F_x(v)\gg w^{-1/2}$ since $\log^2(2w)\ll L^{.6}$ in this branch. Nonnegativity now gives the combined integrand $\gg r/w\gg1$; the no-zero case is immediate. No sign factor was frozen at the cost of an absolute logarithmic error.

## Joint conclusion

The area in the integral is $.35YH$, and $K^{-1/3}$ is negligible even compared to $1/(r\varphi(r)^2)$. Divide by $O(L^2)$ per witness and use at most $2H/r$ possible offsets per start. This proves both lower bounds. Absent a selected character or when $w\nmid 24r$ we can drop the extra $r$ from the denominator of the pair count, by the stronger integrand floor. Every start class has some admissible offset class by local solvability and CRT as in A001. The method tests the genuine arithmetic beyond the coarser Gowers and short-AP controls of C057. No conclusion that every member of a class succeeds, or that the true failure set is finite, follows. Joint C1/C2 check.
