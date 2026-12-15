# B134: Transfer the high-half linear prime and control a growing slice of the short spectrum

**45/100 (+0).** B1 replaces the genuine linear prime by a small-prime wheel in the three high-half tests with arbitrary masks on starts. B2 controls all reflected centered traces of a growing squarefree part of the actual quadratic spectrum. The wheel-side estimates and the omitted spectrum are separate obligations. Neither conclusion settles an individual start.

## B1. Remove the genuine linear prime in the high-half comparison, with arbitrary start mask

Use $P=n+k$, $Q=n+k^2$, $X<n\le2X$, $L=\log X$. Put $N=\lfloor5X\rfloor$, $z=\exp((\log N)^{1/10})$ and
$$
       C_z(P)=\prod_{\ell<z,\ \ell\ {\rm prime}}
                           \frac{1_{\ell\nmid P}}{1-1/\ell}.
$$
For any fixed odd $c\bmod8$, $\Theta(P)$ the actual log-prime gate, and any one-bounded $f$ supported on those starts, we get for every fixed $J>0$
$$
 \boxed{\displaystyle
 \left|\sum_{n,k} f(n)1_{P\equiv c\bmod8}
                   (\Theta(P)-C_z(P))\,b(Q)\right|\ll_J X^2 L^{-J}.}   \tag{A}
$$
Here $k$ ranges over any interval inside $[X/3,3X]$. For **each fixed** $0<\eta<10^{-4}$, the tests are [B129](pass-129.md)'s $R(Q),T_3(Q),D(4Q)$, with $Y\asymp X^2$ and its two thresholds $Z=Y^{.25-4\eta}$ and $Y^{.5-4\eta}$. Constants can depend on $\eta$. The same estimate holds for the full moving high half by a logarithmic mesh in $n$ (all three tests are bounded on the physical support; take mesh $X/L^{J+4}$ and increase the saving first). The signed lower still needs the **wheel** side evaluated against the same arbitrary mask, not just the total over all starts.

### From single spectra to the full Type II estimate

First let $b(Q)=\sum_{d\sim D,\ d\mid Q}\beta_d\alpha_{Q/d}$ with fixed divisor-power bounds and $X^\epsilon\le D\le X^{1/2-\epsilon}$ for fixed $\epsilon>0$. Suppose (A) fails along a sequence. Normalize $g(P)=1_{P\equiv c\bmod8}(\Theta(P)-C_z(P))$ on $[1,N]$ by $O(L)$ to make it one-bounded. By [B132 (A1)](pass-132.md) the eight-direction box power averaged over indices $(p,q,h,r)$ as in [B133](pass-133.md) is large, i.e. at least $L^{-O(1)}$. We average over **all** pairs by nonnegativity. Realize any rational law on these indices as the uniform law on a multiset by replication.

Apply [Kravitz-Kuca-Leng, Proposition 6.2](https://arxiv.org/pdf/2407.08636v3#page=43), ambient set the entire cyclic group of B132, doubling parameter one. The normalized box powers agree after dividing by the group size. The proposition retains a large averaged box at a larger fixed order; each direction is the difference of two copies of one original direction from **distinct independent** index slots. Repeat $t$ times for a sufficiently large but fixed $t=t(\epsilon)$. By induction each final multiset is a signed sum of $2^t$ copies of a single original direction at mutually independent indices: at each iteration the two tuples for this direction are independent. Different final directions need not be independent of each other. The number $d_*$ of final directions, though extremely large, is fixed.

For the difference law of any such multiset, Fourier inversion bounds its maximum density relative to uniform by the sum of the squared absolute Fourier coefficients of the uniform multiset measure. Its **expectation** is thus bounded by
$$
                    \sum_{\xi} A_S(\xi)^{2^t}\ll L^{O(1)}
$$
over the group dual. Indeed use [B133 (A)](pass-133.md) on dyadic levels above $X^{-c_*}$, where $c_*$ denotes that lemma's exponent, and the group size below. Take $2^t>2C_0+2/c_*+2$ in its notation. By Markov and a union bound, keeping a large box value, one may fix a tuple where **every** difference density is $\le L^{O(1)}$. For this fixed tuple the shifts are sampled independently. Take the absolute value of the base-point average at each shift tuple and dominate the laws by uniform ones. Cauchy in the uniform shifts then shows
$$
              \|g\|_{U^{d_*+1}}^{2^{d_*+1}}\ge L^{-O(1)}
$$
since opening the squared base average adds one independent shift.

This contradicts the prime Gowers bound. Specifically [Leng v5, Theorem 7](https://arxiv.org/pdf/2312.10772v5#page=32) and [Tao-Teravainen, Theorem 2.5 (2.9)](https://arxiv.org/pdf/2107.02158#page=9) give arbitrary log savings in each fixed interval norm of order $\ge2$ for $\Lambda-C_z$, using the conductor-power estimate and Siegel's ineffective lower as in [A001](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e1b37e0ac39bab36780513987b4b84adaee443df/research/almost-all/pass-001.md). Prime powers cost a power by their support and the trivial log weights in the cube expansion. The interval norm gives the same savings after zero extension: any contributing cube lifts to integers because each two-face parallelogram has all vertices in $[1,N]$ and the group size exceeds $2N$. Thus filtering by $c$ costs at most a constant by expansion in eight linear phases, each canceling on lifted cubes. This proves (A) for the Type II test, without any squarefree requirement on its short index.

### Type I and the actual three weights

For squarefree odd $d\le X^{1-\epsilon}$ and $d\mid Q$, [B131](pass-131.md) gives for $\Theta(P)$ the main term per unit root $|J_k|/(4\varphi(d))$ with summed errors of arbitrary log accuracy, even with any fixed divisor powers. Here $J_k$ denotes the offset interval. For $C_z(P)$, sieve the progression $P\equiv c\bmod8$, $P\equiv n+u\bmod d$ for each root $u^2\equiv-n\bmod d$. Incompatible classes at primes below $z$ give zero. Otherwise the main term is
$$
     \frac{|J_k|}{4d}\prod_{\ell\mid d,\ \ell<z}(1-1/\ell)^{-1}.
$$
Indeed consecutive Bonferroni orders near $L^{.2}$ on the remaining primes give error per root $\ll (X/d)L^{-B}+X^{o(1)}$ for arbitrary fixed $B$: the omitted symmetric sum of order $j$ is at most $(O(\log L))^j/j!$ and the number of progression roundings is $\le z^{O(L^{.2})}$. For unit roots the two main terms agree to a factor $1+O(L/z)$. Any extra root requires a prime $\ell\ge z$ dividing $d$ and $n(n+1)$, since $\ell\mid n+u$ and $\ell\mid n+u^2$. For each $n$ these moduli have divisor-weighted reciprocal mass $\ll L^{O(1)}\sum_{\ell\mid n(n+1),\ \ell\ge z}1/\ell\ll L^{O(1)}/z$ by the ordinary divisor sums. There are at most $\tau(d)$ roots, and the total rounding loss saves a power. This proves the paired Type I assertion.

As $P$ is odd, $Q$ is odd. Expand $D(4Q)$ as the odd roughness inclusion with either no mark or one marked prime in $[Z,Y^{.5-4\eta})$, with negative sign. When the inclusion divisor is $\le Y^{2\eta}$ the combined modulus is squarefree and $\le Y^{.5-2\eta}$; use Type I. Otherwise take the first descending prefix $d>Y^{2\eta}$, so $d\le Y^{.25-2\eta}$. As in [A127](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/275c441ad0dce6cfa3699bf6375d44517be36f28/research/almost-all/pass-127.md), the remaining alternating sum tests that the cofactor after the mark has no prime below $P^-(d)$; separate this comparison by cyclic Fourier expansion at logarithmic cost. The mark is read entirely on $Q/d$. Apply Type II on dyadic pieces, taking $\epsilon$ sufficiently small. For $R$ use the same inclusion without a mark, descending through $X^{.0464}$. For $T_3$ take the true least prime $X^{.0464}<d<Z$ and impose $\Omega(Q/d)=2,\ P^-(Q/d)\ge d$ with the same separation. These costs are all absorbed by increasing $J$. This proves (A).

## B2. Pay a growing-degree piece of the actual quadratic spectrum at the full rate

Keep [B129](pass-129.md)'s **actual** output polynomial $G=G_c$ and the entire frozen $F=\mathcal F$. Let $G^\flat$ retain exactly the frequencies whose reduced denominators $q$ satisfy
$$
                \mu^2(q)=1,\quad(q,2m)=1,\quad
                  \omega(q)\le d=\lfloor .4\log L\rfloor .
$$
It retains the constant as well. With $\mathcal S,y,\mathcal B$ of [B131](pass-131.md)–[B133](pass-133.md), for each fixed $C'>0$, on B131's **full simultaneous** scope and exception scale,
$$
 \boxed{\displaystyle
 \sum_{\substack{p\in\mathcal S\\p\nmid n}}\left|
    \mathbb E_j F(z+j)G^\flat(z+2bj+mj^2)
                     (1_{k\equiv n\bmod p}-1/p)\right|
                  \ll_{C'} L^{-C'}\mathcal B .}                      \tag{B}
$$
Thus in the absolute trace goal only $G-G^\flat$ remains. This is a split of the genuine coefficients, **not** a claim that counts or variances on the missing denominators are small. We do not use a positive comparison for the signed projection $G^\flat$.

### A uniform restricted energy on the output coordinate

We have $\|G^\flat\|_2\ll L^{O(1)}B_c$ by B129. The same holds after fixing $c+mx=s_0\bmod p$ for any $p\in\mathcal S$, $s_0\bmod p$, in the remaining CRT variables. To check the latter, separate the frequencies with and without $p$. The latter need no change. For the former write the frequency as $\alpha+u/p$ with $\alpha$ of exact order $q'$ coprime to $p$, $1\le u<p$. Admissibility depends only on $q'$ since the denominator is $pq'$. Include $u=0$ and subtract it back, with this subtraction controlled by B129. At fixed $x=x_0\bmod p$, summing over **all** $u$ in B129 (B1) inserts $p\,1_{l=x_0\bmod p}$ in the coefficient integral. Test against a norm-one polynomial on the allowed $\alpha$; on that progression its complete squared norm is one since its orders are prime to $p$. B129's positive bump and B125 upper on this sign bound the forms against one and the squared polynomial by $L^{O(1)}B_c$: the extra normalized restriction costs no $p$, the denominator budget is at most $mpR^2$, and all coefficient and variation costs are $W^{O(C+A)}$. Nonunits have no actual mass. Cauchy and duality prove the assertion. All lifts use the same sign since $w\mid m$.

### High moments with the inner norm taken first

Let $s=\lceil L^{.16}\rceil$. For $G^\flat$ or any of the restrictions just described, write its remaining exact-order components as $V_q$. In the latter case omit the $p$-coordinate from both $j$ and $z$. For each fixed $z$,
$$
 U_q(z):j\mapsto V_q(z+2bj+mj^2),\qquad
              \|U_q(z)\|_{2,j}\le 2^{\omega(q)/2}\|V_q\|_2 .
$$
Indeed the density on each prime dividing $q$ is at most two, since the leading coefficient $m$ is invertible there. Moreover $U_q$ has mean zero in **each** $z_\ell$ with $\ell\mid q$, holding $j$ fixed. This uses exact order and squarefreeness.

Expand the $s$-th power of the squared Hilbert norm of $\sum U_q$. Every tuple with a prime occurring only once vanishes by that coordinate average. The rest give
$$
 \left\|\left\|\sum_q U_q\right\|_{2,j}\right\|_{2s,z}
 \le (d+1)(2sd+1)^d\,2^{d/2}\left(\sum_q\|V_q\|_2^2\right)^{1/2}
                \ll y^{.07} B_c.                                     \tag{B1}
$$
For detail, list the primes in each of the $2s$ orders increasingly. Choose the list sizes and partition the at most $2sd$ slots into equal-prime groups, each occurring in at least two lists, giving at most $(d+1)^{2s}(2sd+1)^{2sd}$ choices. For a fixed pattern bound the inner products by the displayed norms. The sum of the resulting products of $\|V_q\|_2$ over assignments is bounded by the product of their counting-measure $\ell^2$ norms on the ordered lists. Indeed drop distinctness **between** groups but retain increasing order inside each list by setting its array to zero otherwise. Sum one group variable at a time: if it occurs in $r\ge2$ arrays, apply Holder with exponent $r$ then $\ell^r\le\ell^2$ to those arrays. Their new arrays are their partial square norms, so the argument iterates. The constant component uses an empty list. Finally $.4(.16)=.064<.07$.

Apply (B1) in particular to $G^\flat$ and the conditional functions in B132 (B) **before** the $F-F_p$ pairing. The latter have the same remaining polynomial on fixing $c+mx=s_0\bmod p$, even when $s_0$ varies with $z_p$. In fact, since there are no $p^2$ terms here, taking a particular offset residue $v$ also gives this restriction when $v=0$. Cauchy with $\|F-F_p\|_2\ll L^{O(1)} B_t$ therefore gives $\|H_p\|_{4s,z}\ll y^{.07} \mathcal B$ at the target and for each baseline residue, using (B1) with $2s$ and its same strict exponent slack. Thus B133's $y^{1/4}$ criterion holds for **both** signed tests of this projected model. Its physical completion and Markov give both tests with error $\le y^{-1/8}\mathcal B^e$. Also, simultaneously off $O(X/W)$ further starts, the unconditional and all restricted inner norms in (B1) are at most $y^{.08}B_c$: use the same physical moment completion as B133, Markov, and even a union over all $p,s_0$ (at most $T^2$ choices).

### Restore the variance without assuming positivity of the projection

The unconditional mean is now $|M|\ll y^{.08}\mathcal B$ with the polylogarithms absorbed, by using (B1) and Markov directly on its pairing with $F$. To leave ample slack in the product $M$ times the signed error, B133 actually gives each signed error $\le y^{-.20}\mathcal B^e$: the norm is at most $L^{O(1)} y^{-1/4}$ and $s$ beats the same union. The constant-test error is unchanged.

For a norm-one test $V=\sum V_p'$ in disjoint nonconstant single-prime frequencies of $j$, we have
$$
                    \|F(z+j)V(j)\|_{2,j}\ll L^{O(1)} B_t .
$$
In fact $\sum_p\|FV_p'\|_2^2\ll L^{O(1)} B_t^2$ by B128's restricted linear energies. In each product remove its mean on the $p$-coordinate alone; each remaining frequency can then occur in at most $O(\log(DT))$ products, as its order is $\le DT$ and must contain $p$. Use Cauchy at each frequency. The removed components have total norm bounded by $\sum_p\|F_p\|_2\|V_p'\|_2\ll L^{O(1)}B_t$, by conditional Cauchy and B129's energy count. This proves the claim.

Pair now against $G^\flat$ composed with the quadratic, using (B1)'s physical $y^{.08}$ bound. B132 (B3)'s variance is thus $\ll L^{O(1)}y^{.16}\mathcal B^2$. The analogous summed contribution from $F_p$ follows directly by Cauchy at each residue against the **restricted** quadratic bound $y^{.08}B_c$, then summing the squared linear norms using B129. Hence (B4) there costs the same enlarged bound but still gains $1/y$ on inserting the weights $1/p$. The signed-square expansion is sufficient since $y^{.08-.20}$ beats all log powers. The unconditioned $F_p$ correction costs $\ll L^{O(1)}y^{.08-1/2}\mathcal B$. For its pinned term use [B131](pass-131.md)'s simultaneous $\sum A_p(z)/p\ll L^{O(1)}y^{-1/4}B_t$ with the restricted quadratic norm. This proves (B), with both real factors. No limit interchange in the large-degree part has been made.

**Mutual checks.** B2 checked concatenation and its independent slots, the difference-density bound, Gowers inputs and cube lifting, the nonunit-root cost and all three decompositions. B1 checked normalized restriction, the ordered-list moment count, exponent slack, weighted projection and both signed moment transfers. Signed: sun_r25_b1 and sun_r25_b2.
