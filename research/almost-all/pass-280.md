# A280: A forced short-row alternative and a smaller native pair modulus

**R51 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A279](pass-279.md). The two windows and their local notation, including $R$, are separate. The short tests leave actual alternatives open. The native switch retains the arithmetic of the cofactors; the full-shell estimate does not insert the actual labels.

## A1. A thin central band and a forced alternative on tested short deficiencies

Keep [A278](pass-278.md)'s short predicates, $a_k=W(k)\Theta(P)$, $H_0=H_s$, $z=X^{.24995}$. Set
$$
 \ell=\log L,\qquad U=\ell^4,\quad R=H_0 e^{-U},\quad
 Z=H_0 e^{-2U},\quad w=\exp(\ell^2).
$$
Use [A279](pass-279.md)'s $\mathcal R$, $p=P^+(Q)$ and $m=Q/p$ with these **new** $Z,w$. Add two explicit tests:
$$
 \sum_{Y<r\le R}^{\rm sf}|U_r f(n)|^2/r\le H_0^2 e^{-.1U},\qquad
 E_n:=\sum_{\substack{k\in\mathcal R:\ p,m>Z\\ \Omega(Q)\le4}}a_k
           \le H_0/L^{1.95}.                                          \tag{280.1}
$$
Here $U_r f$ is [A274](pass-274.md)'s actual linear flag transform, $Y=X^{.000039}$. The added tests omit respectively $\ll Xe^{-.6U}$ and $\ll X\ell^8/L^{.05}$ starts. The second count is only logarithmic; neither test is presumed on unknown deficiencies.

Let $B_n$ be the **signed** contribution to the two displayed sums of (279.1) from $\Omega(Q)\ge5$ with these new cutoffs. On any actual A011-deficient row passing the tests, at least one of the following holds:
* A mass $\gg H_0/L^{1.90}$ in (278.1) has $p>Z$ and $1<m\le Z$; in particular $p\ge X/Z$, a dominating prime with a composite **output**.
* $B_n\le-c H_0/L^{1.90}$ for some absolute $c>0$.

**Aperture proof.** First (279.1) still holds with arbitrary log savings. To see this, extend (277.1) through $R$ using the first test; its Cauchy loss for fixed divisor powers is only polylogarithmic. To count test failures repeat A274 with $\Delta=e^{U/4}/H_0$. For $\tau(r)\le e^{U/100}$ the folded norm costs at most $4^{\omega(r)}\le e^{.02U}$. The squared-norm overlap is $O(Y^{-1}+R\Delta)$ before that cost, and the smooth tails after four or more integrations are negligible (sum $1/r\ll L$). Thus the shell mean of this part is $\ll H_0^2 e^{-.71U+O(\ell)}$. For larger $\tau(r)$, use directly $|U_r f(n)|\ll H_0 L 4^{\omega(r)}$ for each row and
$$
 \sum_{\tau(r)>e^{U/100},\ r\le R}^{\rm sf}\frac{16^{\omega(r)}}r
 \le e^{-U}\sum_{r\le R}^{\rm sf}\frac{\tau(r)^{104}}r
 \le e^{-U+O(\ell)}.
$$
Markov gives the first count.

Now the inclusion-exclusion supports in A279 fit $Z\exp(O_B(\ell^3))\le R$. In squarefree restoration replace the crude rough divisor maximum by an absolute mean square. For any $x\le4X$, the product $d$ of its smallest $\lfloor\omega(x)/3\rfloor$ distinct primes is at most $(4X)^{1/3}$, and $4^{\omega(x)}\le16\cdot64^{\omega(d)}$. Thus
$$
 \sum_k a_k |A_Z(Q)|^2\le
 16\sum_{d\le (4X)^{1/3}}^{\rm sf}64^{\omega(d)} A_d(n)
 \ll H_0 L^{O(1)}
$$
by (277.1) and the Euler product. Cauchy with A279's $O(H_0/w+X^{.35}+X^{.30+o(1)})$ bad-offset count suffices. This proves the new version. Its edge has $Z<p,m\le4X/Z$, and the complementary arithmetic cutoff $m/Z$ is now only $\ll e^{4U}$.

**Price the low-factor edge in shell mean.** On this edge write $m=br$ with $r$ its largest prime factor. Since $\Omega(m)\le3$, $r\ge m^{1/3}>X^{.16}$ eventually. For fixed $k,p,b$ the integer $r$ lies in a range of length $O(V)$ with $V=X/(pb)\gg X^{.16}$. Both $r$ and $P=pbr-k(k-1)$ must be prime. An integer Selberg upper square as in [XR012 §1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md) bounds the count by $\ll V\ell^2/L^2$: sift these two linear forms through $X^{.001}$, omitting primes dividing $2pbk(k-1)$, at radius $V^{1/4}$. The two distinct forbidden roots give mean log divisor $\le .002L+O(1)$, so a fixed fraction of the full normalizer survives. The product loss from omitted primes is $O(\ell^2)$ by Mertens and polynomial size (split at $L^2$); rounding $V^{1/2+o(1)}$ is absorbed. Here $k\asymp H_0$, so the omitted integer is nonzero. Each $r$ fixes $n$.

Sum over $k$, charging $O(L)$ per true weight, and use
$\sum_{b\le4X,\ \Omega(b)\le2}1/b\ll\ell^2$ and
$\sum_{Z<p\le4X/Z}1/p\ll U/L$ over primes.
This gives $\sum_n E_n\ll H_0 X\ell^8/L^2$, as claimed after Markov. This argument does not give a uniform edge price.

**Deduce the alternative.** In fact $G(z)\gg L^{-1.90}$ on the tested kernel strip. Here $T=L/\ell^2$ and $\chi$ is the primitive kernel character of [A264](pass-264.md), independently of the new preliminary cutoff $w$. The Cauchy disk in A264 gives $|L'/L(1+u,\chi)|\le T^{5/6+o(1)}$ also for $0\le u\le T^{-.90}$: radius $T^{-1/2}/16$ still fits its interpolated disk. Integrating and using $\zeta(1+T^{-.90})$ gives $L(1,\chi)\ll T^{.90}$. By A278's log contour, $\prod_{p\le z}(1-\chi(p)/p)\asymp1/L(1,\chi)$, and A262's local corrections are bounded below in product. Multiply by the Mertens product, giving $G(z)\gg 1/(L T^{.90})$.

Consequently (278.1) has mass $\gg H_0/L^{1.90}$. True prime outputs on the deficient row and the $\le4$-factor edge are negligible at this scale. Unless the first alternative holds, a fixed positive fraction remains with $p\le Z$: these must be triples, contributing **twice** their mass positively to (279.1). All other $\le4$-factor terms there are nonnegative off the edge and cost $O(E_n)$ on it. The count on the left is negligible, forcing the stated negative $B_n$. Neither alternative has been excluded. In particular no bound here pays the target lower on the original signed exterior, or dispenses with its output-wave guards when using A270.

## A2. The native pair reduced to smaller congruences and balanced cofactors

Retain [A279](pass-279.md)'s **same** selected rows, true edge graph, shared $Z$ and one-sided return of flagged edges. At each remaining endpoint $i$ let $x=n+i^2$ and set
$$
 C_Z(x)=\sum_{\substack{x=pdu,\ p\ {\rm prime},\ 1<d<u\le Z\\
                              P^-(d)>p,\ P^-(u)>p}}
               \big(\mu(d)+\mu(u)\big).
$$
With A279's $A_Z$, on these actual endpoints
$$
 \boxed{\quad g(x)=\log x\,\big(A_Z(x)-C_Z(x)\big).\quad}                      \tag{280.A2}
$$
This keeps the low lcm piece of [A278](pass-278.md) and replaces the high piece. Indeed primes give $1-0$. For a composite, $p=P^-(x)\le Z$ since every divisor below $\sqrt x$ lies below or at $Z$. Pairing multiples and nonmultiples of $p$ gives
$$
 A_Z(x)=\sum_{\substack{d\mid x/p\\ Z/p<d\le Z}}\mu(d).
$$
For any such $d$, $pd>Z$ divides $x$, so $pd>\sqrt x$ by the no-crossing condition. Thus $u=x/(pd)\le Z$; also $pu=x/d>Z$, so $u>Z/p$. Conversely any pair in $C_Z$ meets both inequalities. Squarefreeness excludes ties, proving (280.A2). On even parity the two signs cancel. On odd composites a surviving pair requires
$\sqrt x/p<d<u<\sqrt x$.

In $C_Z$ one can first impose $pd\mid x$, with $p\le x^{1/3}$ and $pd\le\sqrt{xp}\le x^{2/3}$, and then test $u=x/(pd)$, including its Möbius sign and least factor. For $\Omega(x)\ge5$ the first modulus even satisfies $pd\le x^{3/5}$. Since $x\ll M^2$, all **initial** moduli on either side, including in $A_Z$, are $\le R=X^{.70002}$ eventually. This does not make the remaining cofactor flags periodic modulo $pd$. In the fee one may use the exact (280.A2) on unflagged edges, or replace only $\log x$ by $\log(i^2)$ here at $O(H M X^{-.05002+o(1)})$ absolute error per row. This latter approximation is not asserted equal to A279's $F_{i,Z}$.

**A simultaneous distribution test and its exact limitation.** For each $0<|h|<H$, let $\mathcal J$ be any interval of integers $k$ with $k,k+h\in V$. Define $N_{r,s}$ by counting $k\in\mathcal J$ and **all** integers $X<n\le2X$ satisfying
$r\mid n+k^2,\ s\mid n+(k+h)^2$. Then
$$
 \sum_{\substack{r,s\le R\\(r,s)=1,\ (rs,2h)=1}}
 \left|N_{r,s}-\frac{X\#\mathcal J}{rs}\right|\ll XM X^{-.0374}.             \tag{280.3}
$$
These coprimalities hold automatically for the two initial moduli on a genuine retained edge since all their primes exceed $z>2H$. The estimate is for the underlying integer congruences only, **before** inserting the actual labels or selected starts.

Swap endpoints if necessary so $r\ge s$. On a dyadic box $r\asymp U,s\asymp V_0$, let $\bar r$ be the inverse modulo $s$ (use zero at $s=1$). By CRT, $n$ has residue $-k^2-r\bar r(2hk+h^2)$ modulo $rs$. Counting those $n$ for each $k$ therefore gives $\lfloor X/(rs)\rfloor$ plus an interval test on the circle at
$$
          \frac{X+k^2}{rs}+\frac{\bar r(2hk+h^2)}s
$$
of length $\{X/(rs)\}$. Bracket that interval by expanding or contracting by $1/J$ at both ends and convolving with a smooth probability bump supported in $[-1/J,1/J]$, $J=X^{.4375}$ (use the full or empty circle when needed). This costs $O(M/J)$ per modulus pair in the constant term. Nonzero Fourier coefficients at $\pm j$, $j\ge1$, are bounded by $O(w_j)$ with $w_j=j^{-1}(1+j/J)^{-3}$ by integration by parts.

If $s\nmid j$, partial summation on the quadratic phase bounds the $k$-sum by
$$
 \ll (1+jM^2/(U V_0))\,\|2hj\bar r/s\|^{-1}.
$$
For fixed $s$, summing the last factor over admissible $r$ costs $O(U L)$. Each unit class occurs $O(U/s)$ times and after inversion and multiplication the nonzero multiples of $(j,s)$ occur at most $(j,s)$ times per complete system since $(2h,s)=1$; the harmonic sum gives $O(s L)$. If $s\mid j$, bound the entire $k$-sum instead by $O(M)$ and use $\sum_{s\mid j}w_j\ll L/s$ over positive $j$. Since $\sum w_j\ll L$ and $\sum j w_j\ll J$, summing boxes gives the total
$$
 \ll X^{o(1)}(R^2 M/J + R^2 + J M^2 + R M).
$$
The largest exponent is $1.48755$ versus $1.52501$ for $XM$, proving (280.3).

In particular the large-product congruences admit cancellation relative to a full shell, not a single selected row. The outstanding estimate is on the products of $K\lambda-\log x(A_Z-C_Z)$ at the **same** true prime-labeled edges, with both cofactor tests, roughness, squarefreeness, collision and start selectors restored. Even (280.3)'s full-shell saving with all those weights would be far above the absolute singleton fee. The separate first-band centered discrepancy is also not paid.

**Mutual checks.** A2 checked A1's extended overlap and divisor tail, weighted second moment, shell upper-square price, kernel floor and low-factor signs. A1 checked A2's least-factor involution and initial moduli, CRT phase, nonzero and zero linear frequencies, and aggregate exponents. Internal checks only. Signed: sun_r51_a1 and sun_r51_a2.
