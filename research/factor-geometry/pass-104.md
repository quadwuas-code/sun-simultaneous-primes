# C104: A determinant-one inverse test and local character balance

**55/100 (+0).** Near squares the largest remaining block products force a tightly constrained rational matrix. On the longer window a Gram estimate limits character imbalance on the actual candidates to $O((\log X)^2)$ exceptions per short conductor interval. Those exceptions still count, and neither signed target is proved.

## C1. Remove every near-maximal block product by a rational determinant-one inverse theorem

Keep [C101 (65)](pass-101.md)'s $P_h,S,Q$, $N=H/h$, and [C102 (67)](pass-102.md)'s $U,f_0$. Remove from $f_0$ the arcs
$$
 \mathfrak Z=\bigcup_{q\le X^{.281}}\bigcup_{a\bmod q}^*
       \{\xi:\|q\xi\|\le X^{.041}/H,\quad |\xi-a/q|\le X^{.041}/(Hq)\}
$$
with distances modulo one, putting $f_1=1_{\mathfrak Z^c} f_0$. Then $U(f_0-f_1)\ll X^{1.463+o(1)}$. On the remaining middle frequencies with $|\delta|=|\xi-\eta|\le1/(4h)$ and outside (65), the pairs with
$$
                     |Q(\xi,\eta)|\ge X^{.480}                            \tag{71}
$$
have measure at most $X^{-.580+o(1)}$ on **every row and column**. Thus (71) costs $X^{1.476+o(1)}$ in absolute integral as in C103. Instead of requiring two independent matches at short shifts beforehand, we **deduce** a rational matrix from a large block product. The new argument does not need the short-shift hypotheses of [C103 (69)](pass-103.md).

For the first assertion, apply [C096 (55a)](pass-096.md) with moving length $HD/(10X^{.041})$ on $q\asymp D$. The moving interval still meets $O(D)$ roots, so its rectangle and Gram bound are unchanged. The shortened length costs a factor $X^{.041}$. Thus for arbitrary coefficients of total squared mass one on the integer input tiles, their transforms satisfy
$$
 \sum_j\int_{\mathfrak Z}|A_j|^2\ll
 X^{.041+o(1)}(X^{1.5(.281)}+h X^{.281/2})/H\ll X^{-.0375+o(1)}.
$$
Dualize against these coefficients in $\sqrt{U}$ and apply Cauchy with $\sum|K_j|^2\ll HL^2$ on $\mathfrak M_*$ and $\|f_0\|_2^2\ll XL^2$. This gives the assertion. We prune the individual frequencies before using the positive majorant on $f_1$.

### From a large block product to many short differences of slopes

Write $k$ for the offset in the conjugated sum, $k+\ell$ for the other, $-h\le\ell<h$. The multiplier $e(\delta(u_j-k))$ times the same-block condition is periodic in $k\bmod h,\ell\bmod 2h$ on this rectangle. Its discrete Fourier coefficients have absolute sum $O(L^2)$. Indeed use $x=k-u_j$ and $y=x+\ell$, both in $[1,h]$ on the support. At frequencies $a/h,b/(2h)$ the coefficient factors, up to fixed phases, into two geometric sums with slopes $-\delta-a/h+b/(2h)$ and $-b/(2h)$ divided by $2h^2$. Sum the first over $a$ then the second over $b$.

Consequently one rectangular sum with quadratic part $\xi(k+\ell)^2-\eta k^2$ and arbitrary linear phases has magnitude $\gg X^{.480}/L^2$. Square it and difference in $k,\ell$, writing $t,r$ for twice the shifts of $k,k+\ell$ respectively. The resulting linear coefficients are $\xi r-\eta t,\xi r$. By the geometric bound the square is
$$
 \ll \sum_{|r|\ll H,\ |r-t|\ll h}
        \min(H,\|\xi r-\eta t\|^{-1})\min(h,\|\xi r\|^{-1}).
$$
For each pair take integers $a,b$ so that $e=\xi r-a$ and $e-f=\xi r-\eta t-a+b$ are centered residues, $f=\eta t-b$. Group $1+H|e-f|,1+h|e|$ dyadically at $D_1,D_2$. In some group there are at least $N X^{-.040-o(1)}D_1D_2$ points. Subdivide $(r/H,(r-t)/h,he,H(e-f))$ into boxes of a sufficiently small fixed side $c$; there are $O_c(D_1D_2)$ of them. Take differences from one point in a fullest box. This gives $K\ge N/P$ distinct integer vectors $(r,a,t,b)$, including zero, with
$$
 P=X^{.040+o(1)},\qquad |r|\le cH,\quad |r-t|\le ch,\quad
 |e|\le c/h,\qquad |e-f|\le c/H.
$$

### The two integer determinants agree exactly

Projection to $(r,a)$ is injective. Otherwise a difference would give $0<|t|\le2ch$, $\|\eta t\|\le2c/H$, excluded by $\mathfrak Z$; at $t=0$ the other coordinates agree too. These projected points cannot be collinear. If they were, they would be multiples of a primitive vector $(r_0,a_0)$ with $0<|r_0|\ll H/K\ll hP$ and $|\xi r_0-a_0|\ll1/(hK)\ll P/H$, also excluded by $\mathfrak Z$.

For any two points compare the determinants of their $(r,a)$ and $(t,b)$ projections. Replacing $a$ by $-e$, $b$ by $-f$ preserves the respective determinants. Since $|r-t|\le ch$ and $|e-f|\le c/H$, they differ by $O(c^2)<1$. They are integers and hence equal. Any independent pair therefore fixes one rational determinant-one matrix
$$
       (t,b)^{\mathsf T}=q^{-1}
             \begin{pmatrix} A&B\\ C&D\end{pmatrix}(r,a)^{\mathsf T}
$$
on the entire set, with minimal positive common denominator $q$. By inverting any independent pair, $q$ divides every nonzero projected determinant.

In normalized coordinates $(r/H,he)$ all points lie in a bounded box and the determinant scale is $1/N$. Triangulate their convex hull using all $K$ points: there are at least $K-2$ triangles (insert interior or boundary points successively), each of area at least $q/(2N)$ by divisibility applied to differences. Hence $q\ll P$, and some two vectors have normalized determinant $\gg q/P$: a pair maximizing absolute determinant spans a parallelogram whose double in both directions covers the set by Cramer's rule. The normalized linear map $(r/H,he)\mapsto(t/H,hf)$ differs from the identity by $O(1/N)$ on each vector, so by inverting this pair its matrix differs from the identity by $O(P/(qN))$. In unscaled entries this gives
$$
 |A+B\xi-q|\ll Ph/H,\qquad |B|\ll Ph^2,\qquad
 |C+D\xi-\eta(A+B\xi)|\ll P/H^2.                                         \tag{71a}
$$

### Count the possible rational matrices at fixed frequency

Lift $\eta$ within $1/(4h)$ of $\xi$. If $B=0$, then $A=D=q$ and (71a) forces $C=0$ since $q\ll P=o(h)$. This puts $\delta$ in (65). Otherwise $\|B\xi\|\ll Ph/H$. As in (65a), a denominator $X^{.317}<q_0\le H$ approximating $\xi$ at length $H$ gives at most
$$
 \ll (1+Ph^2/q_0)(1+q_0 Ph/H)\ll (Ph^2+H)Ph/H
$$
choices of $B$. For each $q,B$, the integer $A$ is fixed by (71a). Now $AD\equiv q^2\bmod |B|$ and $\gcd(A,B)\mid q^2$. Also
$$
   \eta=D/B-q^2/(B(A+B\xi))+O(P/(qH^2)).
$$
Thus $D$ lies in an interval of length $O(|B|)$, giving $O(q^2)$ choices, each determining $C$ and allowing length $O(P/(qH^2))$ in $\eta$. Summing $q\ll P$ gives row measure
$$
 \ll (Ph^2+H)(Ph/H) P^3/H^2\ll X^{-.580+o(1)}.
$$
The reverse bound is identical by symmetry. This proves (71). The remaining product can still be as large as $X^{.480}$ rather than the crude $X^{.500+o(1)}$ ceiling, and no sufficient signed upper over the remaining pairs, or genuine pair at a square, is claimed.

## C2. Only logarithmically many sign imbalances per short conductor interval on the actual candidates

Use [C103 (70)](pass-103.md)'s $T=D^{2500}$, $M=\lceil X^{.52501}\rceil$, $L=\log X$, $h=M/10$, $z=X^{1/2200000}$. Take **any** real primitive nonprincipal character $\psi$ of conductor $w\le T$. Write $\mathcal C(n)=\mathcal C_z^*$, the exact uncut support of [C096 (56)](pass-096.md). In every interval of $1\le H\le M$ consecutive starts in $(X,2X]$, for each fixed $\epsilon>0$,
$$
 \boxed{\displaystyle
 \#\left\{n:\ \left|\sum_{k\in\mathcal C(n)}\psi(n+k^2)\right|>
             .01\#\mathcal C(n)\right\}
 \ll_\epsilon L^2+ H w^{-1/2+\epsilon}(\log L)^8 .}                         \tag{72}
$$
In particular there are $O(L^2)$ exceptional rows in **any** interval of length at most $w^{.49}$. This is useful when $w$ is large; if $H\ll L^2$ it gives no saving. It needs no hypothesis about a zero and no prime-distribution exception on the linear slot.

If the C103 outlier is present with $w\le T$, both signs each have at least $.495$ of the actual candidates off these rows. In particular
$$
 C_n>.883\sum_{\mathcal C(n)}(\Pi_Tg)(Q)\gg (\#\mathcal C(n))\log T .
$$
Indeed on negative signs $B_T(Q)\ge C(T)$; on all candidates $B_D(Q)\le2C(D)$. Thus $\sum B_D/\sum B_T\le(2+o(1))/(.495\cdot2500)$, and (70)'s estimate with $.8836<f\le1+o(1)$ proves the display. This is a lower for the charge in **the original selected expression** (70a), not an estimate of its signed exterior. We keep the $.799$ floor even on the exceptional rows; none can be thrown out of the fourth moment.

### Transfer the genuine sum to a Gram matrix over the linear input

Write $p=P$, $q_n(p)=(p-n)^2+n$, $I_n=(n+2M,n+2.1M]$, $G_n=G_z(n)$ from [C085](pass-085.md), so $\#\mathcal C(n)\ge.059\,hG_n/L$ and $G_n\gg L^{-2}$. At primes $\ell\le z$ take events $\ell\mid q_n(p),\ \ell\nmid p$. Let $U_n$ be the product of even Bonferroni uppers at degrees $m_i=110(i+1)$ on blocks $z^{\exp(-(i+1)^2)}<\ell\le z^{\exp(-i^2)}$ as in [C080 (17)](pass-080.md), **now used only for integer upper bounds**, not a linear minorant transfer at this level. Let $V$ similarly upper-sieve $\ell\mid p$, enforcing units exactly at $\ell\le7$ and $\ell\mid w$, with the remaining primes in the stated blocks.

In a complete mean the primes are independent by CRT. Even after fixing the two full event patterns for $n,m$, the divisibility probabilities of $p$ at $\ell>7$ are zero or $1/(\ell-b)$ with $b\le4$, hence $\le3/\ell$ and $\le1/2$. Thus the conditional mean of the block part of $V$ costs at most twice its exact survival by C080's block calculation. This statement is used only for nonnegative weights outside $w$. The exact small-unit conditions may simply be imposed first.

All products $V U_n U_m$ with an extra character factor modulo $w$, or the corresponding single-row block expressions and adjacent lower corrections, may be summed on any subinterval of length $O(M)$ by length times complete mean with error $O(X^{.001})$. Indeed each polynomial has index support $\le z^{210}$ by C080; the extra exact period divides $210w$. A crude count of index triples times maximum period is $\ll z^{1260}w X^{o(1)}$. In particular $V$ gives $O(M/L)$ primes on the union of these $I_n$ by Mertens.

Replacing the genuine character sum in (72) by
$$
 A_n=\sum_{p\in I_n,\ p\ {\rm prime}} U_n(p)\psi(q_n(p))
$$
costs $<10^{-5} hG_n/L$ eventually. Indeed the square and $n+1$ exclusions cost $O(M/z+M^{2/3+o(1)})$ by [C081 (20)](pass-081.md). Bound the nonnegative upper excess on primes by its upper-minus-lower times $V$ on integers. Conditional on linear units, the event probabilities are precisely $f_{n,\ell}$ of C085, so the C080 complete gap is at most $10^{-35}G_n$. The conditional estimate on $V$ and $\prod_{\ell\le z}(1-1/\ell)\le1/\log z$ suffice.

### Pair the two upper polynomials without losing the two survival factors

Consider the Gram matrix
$$
 K_{nm}=\frac1{G_nG_m}\sum_{p\in I_n\cap I_m,\ p\ {\rm integer}}
        V(p)U_n(p)U_m(p)\psi(q_n(p)q_m(p)).
$$
At primes dividing $w$ all upper-sieve events in $U_n,U_m$ are false whenever the character is nonzero. Remove those primes from the blocks and evaluate their signed CRT factor **separately**, imposing $p$ a unit. Elsewhere insert the conditional estimate on $V$. After paying the linear unit density, the two quadratic survival factors through a block multiply up to a possible shared root.

Here are details for the polynomial excess. If $r$ events occur in one block, its upper equals $1_{r=0}+E$, $0\le E\le\binom r{m_i}\le4^r/3^{m_i}$. Under linear units the event mass is $\le b_i=12(i+1)$ as in C080. Thus
$$
 \mathbb E E\le e^{3b_i}/3^{m_i},\qquad
 \mathbb E E^2\le e^{15b_i}/3^{2m_i}.
$$
In a product of two uppers the first bound pays each mixed error, the second pays the double error by Cauchy. Dividing by the two single survivals costs at most $e^{4b_i}$. The resulting relative errors are summable in $i$ since $19(12)-220\log3<0$ and $7(12)-110\log3<0$. On the diagonal the same argument needs just one survival. Thus the diagonal complete quadratic mean after including the character square at $w$ costs $O(G_n)$.

For $n\ne m$, common roots away from $2w$ require
$$
 \ell\mid (n-m)((n-m)^2+2(n+m)+1)
$$
by subtracting the two quadratics. Without a common root, joint survival is at most the product. With one, the ratio is at most $(1-2/(\ell-1))^{-1}\le1+8/\ell$ for $\ell\ge5$; small primes cost a constant. These factors cost $\ll(\log L)^8$ by Mertens through $L^2$ and the size of the nonzero integer beyond. Missing single survivals at $\ell\mid w$ cost $O_\epsilon(w^\epsilon)$.

At odd $\ell\mid w$ the local component is quadratic. For $n\not\equiv m\bmod\ell$, $q_n q_m$ is not a square over the algebraic closure: the distinct monic quadratics cannot share both simple roots, and at most one is a square. The [multiplicative Weil bound, Lemma 3.1](https://arxiv.org/pdf/1404.1677#page=12) gives $O(\ell^{-1/2})$ in the unit mean, deleting $p=0$ trivially. Use one otherwise and on the bounded 2-part. Thus, allowing an arbitrarily small power for divisor factors, we have
$$
 |K_{nn}|\ll (M/L)L^2,\qquad
 |K_{nm}|\ll_\epsilon (M/L)(\log L)^8 w^\epsilon
                   \sqrt{(n-m,w)/w}\quad(n\ne m).
$$
The rounding error after normalizing fits either bound. Off the diagonal $\sum_m\sqrt{(n-m,w)}\le2H\sum_{d\mid w}d^{-1/2}$ by counting nonzero multiples. Hence the absolute row sum is at most $O_\epsilon(M/L)$ times the right side of (72), after renaming $\epsilon$.

Finally, test $A_n/G_n$ against arbitrary coefficients. Cauchy on the $O(M/L)$ primes, then majorizing the **square** by its weighted integer sum using $V$, gives
$$
 \sum_n |A_n/G_n|^2\ll (M/L)\max_n\sum_m|K_{nm}|.
$$
This is the Gram row bound by duality. Every row counted in (72) has $|A_n/G_n|\gg M/L$ by the original lower and error estimate. This proves (72), not a statement about the signs on a prescribed singleton or a lower bound for simultaneous primes.

**Mutual checks.** C2 checked the enlarged rational arcs, rectangular differencing, determinant divisibility, normalized matrix and fiber count in (71). C1 checked the block error moments, conductor factors, common-root resultant, Weil hypotheses and Gram bound in (72), including the stronger C103 charge only on the stated rows.
