# C081: The fixed-kernel principal term and an exact squarefree reduction

**55/100 (+0).** These are two different windows. In the medium window we evaluate the signed principal part with the actual linear-prime selector, on any chosen rows that pass a specified AP test. In the longer window every sufficiently large row retains many candidates even after discarding repeated factors and local collisions. Neither result forces a genuine pair. We keep $P=n+k,\ Q=n+k^2,\ X<n\le2X,\ H=\lfloor\sqrt X\rfloor,\ L=\log X,\ \Theta(x)=1_{\rm prime}(x)\log x$. The short failure mask $F_s^0$ tests **all** $0\le k\le H$; a prime start already succeeds at zero.

## C1. The principal all-numerator sum on marked square-kernel rows

Fix squarefree $m>0$ and $n=ms^2$. Take [C076](pass-076.md)'s medium bump $W_2$ on $\sqrt{2X}<k\le\sqrt{5X/2}$ and $I_2=\int W_2(t)\,dt\asymp H$ on positive offsets. Use the **raw** selector $W_2(k)\Theta(P)$, not a rough substitute. For $Z=X^{10^{-8}}\le T\le X^{.000002}$ put
$$
 V_T(x)=\sum_{r\le T}\frac{\mu(r)c_r(x)}{\varphi(r)},\qquad
 A_T(n)=\sum_k W_2(k)\Theta(P)V_T(Q).
$$
Here $c_r$ is the Ramanujan sum. By [C073](pass-073.md)'s complete-numerator inversion, this is the contribution of the constant wave in the tapered prime calculation at scale $T$, up to $O_{A}(HL^{-A})$ for every fixed $A>0$. Indeed the real-line smoothing kernel $J_T$ there has integral one and Schwartz tails at scale $X/T$; the cutoff $v_2$ is one on the bump's output range, with a fixed scaled margin by compact support. The pointwise cost of $V_T$ is $X^{o(1)}$. This statement isolates the principal part; it is not a bound for the other waves.

On a residue space in which $P$ is a uniform unit at each needed prime power independently, let $g_n(p)=\Pr(p\mid Q)$, and write $\mathcal E_n$ for the further conditioning on $Q$ being a unit at the primes being tested. Define
$$
 \lambda_p=\frac{1-pg_n(p)}{p-1},\qquad
 \mathfrak S(n)=\frac1{L(1,\chi_m)}
        \prod_p\frac{1+\lambda_p}{1-\chi_m(p)/p},
 \quad \chi_m=\text{primitive quadratic character of }\mathbb Q(\sqrt{-m}).
$$
Here $L(1,\chi_m)$ is a Dirichlet $L$-value, not the shell logarithm. Use [C079](pass-079.md)'s medium prefix AP estimate to twice its threshold, with the same linear zero list. Uniformly on **every** row passing that test and for every fixed $A>0$,
$$
 A_T(n)=\mathfrak S(n)\int W_2(t)\left(1-
    \sum_{\chi,\rho}^{\rm lin}\mathcal E_n[\bar\chi(P)](n+t)^{\rho-1}\right)dt
       +O_{m,A}(HL^{-A}).                                                    \tag{18}
$$
The average is in the residue variable, not in $t$. In particular $A_T(n)=(1+o_m(1))I_2\mathfrak S(n)$, $\mathfrak S(n)\gg_m1$. **Any two such scales have signed difference $O_{m,A}(HL^{-A})$**, even if the surviving linear waves are not individually that small. By the radius argument in the [C080 handoff](handoff-080.md), at most $O(X^{.499976})$ rows of this entire kernel fail the AP requirement. Thus the identity can be summed on any AP-good subset of $F_s^0$ including singletons, but the absolute AP loss might contain every marked row.

### Uniform signed cutoff, including exceptional primes

At $p\mid n$ there are no legal roots of $Q=0$ among $P$-units; at $p\mid n+1$ odd there is one (the other root makes $P=0$). At 2 there are none. Otherwise there are $1+\chi_m(p)$ roots. In particular $1+\lambda_p>0$ (at 3 at most one legal root), and
$$
 \lambda_p=-\chi_m(p)/p+O(p^{-2})\qquad (p\nmid 2n(n+1)).
$$
The product defining $\mathfrak S(n)$ is absolutely convergent after the displayed normalization. For $p\ge5$ not dividing $m$, replacing the generic root count by that at $p\mid n(n+1)$ can only increase $1+\lambda_p$; the finitely many other primes have a positive minimum. This proves the stated lower bound.

Let $\lambda(r)$ be multiplicative on squarefree indices with these prime values, zero on nonsquarefree indices. For any integer $1\le b\le X$ and $X^c\le R\le X$ with fixed $c>0$ we claim
$$
 \sum_{\substack{r\le R\\(r,b)=1}}\lambda(r)
   =\mathfrak S(n)\prod_{p\mid b}(1+\lambda_p)^{-1}
    +O_{m,c,A}(L^{-A}).                                                       \tag{19}
$$
To see the uniformity, set $\lambda'_p=\lambda_p1_{p\nmid b}$. Factor the coefficients on the left as the convolution of $\mu(r)\chi_m(r)/r$ with $a$, whose Euler factor at a formal variable $u$ is
$$
 \sum_{j\ge0}a(p^j)u^j=(1+\lambda'_p u)/(1-\chi_m(p)u/p).
$$
For $j\ge1$, $|a(p^j)|\ll p^{-j-1}$ off $2n(n+1)b$, and $\ll p^{-j}$ there. Thus $\sum|a(d)|\ll L^{O(1)}$ and $\sum |a(d)|d^{1/4}\le\exp(O(L^{1/4}))$: the exceptional primes number $O(L)$ and the sum of their $p^{-3/4}$ is bounded by summing over the first $O(L)$ positive integers. [Davenport's estimate](https://doi.org/10.1093/qmath/os-8.1.313), as stated in [Green–Tao (1.1)](https://arxiv.org/pdf/0807.1736#page=2), applied to the finite Fourier expansion of the **fixed** $\chi_m$, then partial summation, gives
$$
 \sum_{r\le y}\frac{\mu(r)\chi_m(r)}r
   =1/L(1,\chi_m)+O_{m,B}((\log y)^{-B})
$$
for each fixed $B>0$, $y\ge2$; identify the limit from the Dirichlet series at $1^+$. For $d\le\sqrt R$ take $B$ large; for larger $d$ the weighted bound gives $R^{-1/8}\exp(O(L^{1/4}))$ times at most a logarithm. This proves (19), and also $\mathfrak S(n)\ll_m L^{O(1)}$. No uniformity in a moving kernel is required.

### Linear waves and genuine linear primes

For squarefree $r$, set $a_r(Q)=\mu(r)c_r(Q)/\varphi(r)$, whose local factor is $(1-p1_{p\mid Q})/(p-1)$. Summing its absolute value over offsets modulo $r$ costs at most $4^{\omega(r)}$ since each prime has at most two roots. Apply the prefix AP estimate at fixed **prime** residues and partial summation against $W_2$; the total error is
$$
 \ll H X^{-.000003}\sum_{r\le T}4^{\omega(r)}
 \ll H X^{-.000003}T^{1+o(1)}.
$$
A primitive linear character of conductor $j$ has zero mean against $a_r$ on $P$-units unless $j\mid r$, by unit lifts. For squarefree $j\mid r$, at every $p\mid j$ its nontrivial local component has mean zero against 1, so averaging against $a_p$ equals averaging against $1+a_p=p1_{p\nmid Q}/(p-1)$. Its total coefficient is therefore
$$
 \mathcal E_n[\bar\chi(P)]\prod_{p\mid j}(1+\lambda_p)
       \sum_{\substack{r'\le T/j\\(r',j)=1}}\lambda(r').
$$
This includes the constant and zeta characters at $j=1$. If $j$ is not squarefree both the actual coefficient and the legal average vanish. For $j\le L^B$ use (19) with $c=5\cdot10^{-9}$, absorbing the product's at-most-polylog cost into its arbitrary accuracy. For larger $j$, the absolute value of each forced local factor before the remaining sum is at most $2p/(p-1)^2$ by deleting at most two residues from a balanced sum. The legal average itself is likewise $O_\epsilon(j^{-1+\epsilon})$ by the same deletion and the legal denominators. Since $\sum_{r\le T}|\lambda(r)|\ll L^{O(1)}$ by the prime reciprocal bound, both the actual coefficient and its proposed replacement are $\ll_\epsilon L^{O(1)}j^{-1+\epsilon}$. Take $B$ large in terms of $A$ and apply C079's $O(L^8)$ joint wave budget. This proves (18). For the asymptotic, use that budget beyond $L^{100}$ with the legal average bound; below it C079 gives $o(1)$ weighted mass except possibly one conductor $>L$, which is negligible after legal averaging. No claim that the full tapered projection is principal has been used.


## C2. The longer window: discard square factors and root collisions without losing a pair

For **either** choice of $M,z$ in [C080](pass-080.md) (16), denote that longer window's candidates by $\mathcal C(n)$: $2M<k\le2.1M$, $P$ prime and $Q$ free of prime divisors $\le z$. Let $\delta=\log z/L$ and restrict to $\mathcal C^*(n)$ by requiring $Q$ squarefree and $(Q,n+1)=1$. On every sufficiently large row
$$
 \#(\mathcal C(n)\setminus\mathcal C^*(n))
       \ll_\delta M/z+M^{2/3+o(1)},\qquad
 \#\mathcal C^*(n)\gg M G_z(n)/L.                                            \tag{20}
$$
All genuine pairs in this window remain, since $Q>n+1$. Also $(k,n)=1$ by primality of $P$, so $(Q,n)=1$, and $P\nmid Q$ since $Q\equiv n(n+1)\pmod P$ and $P>n+1$.

* If $z<q\le M^{2/3}$ is prime and $q^2\mid Q$, then $q\nmid 2n$ and the two simple roots modulo $q$ have unique lifts. The cost is at most $2(M/q^2+1)$ for each $q$.
* For $q>M^{2/3}$ put $d=Q/q^2<5M^{2/3}$ and group by $d$ and $k/q\bmod n$, a unit square root of $d$. There are at most $4\cdot2^{\omega(n)}=M^{o(1)}$ classes per $d$ by CRT. Within one class two distinct $q_i$ give
$$
 1\le\frac{|k_1q_2-k_2q_1|}{n}
   =\frac{|q_1^2-q_2^2|}{k_1q_2+k_2q_1}\le\frac{|q_1-q_2|}{2M}.
$$
Indeed the determinant is a multiple of $n$ and the middle identity rules out zero. Since $q<3M$ there are $O(1)$ such $q$ per class, and $d,q$ fix positive $k$.
* For a prime $q\mid(n+1,Q)$, $k\equiv-1\bmod q$ because $+1$ would force $q\mid P$ with $q<P$. There are $O_\delta(1)$ possible primes $q>z$ dividing $n+1$, costing $O_\delta(M/z+1)$ terms.

This proves (20) by C080, using $G_z(n)\gg L^{-2}$. At each prime dividing any remaining $Q$ there are two distinct roots and **both** are linear units.

**Signed effect of the actual deletion.** Put $X'=M^2,\ B=z,\ D_0=z^{1/3000}$ as in C080. Denote by $R,R^*$ the $\Theta(P)$ deposits on $\mathcal C,\mathcal C^*$ in a row, by $g=v_2(\cdot/X')\Theta$ the true target, and by $\Pi_z$ the [C079](pass-079.md) taper at scale $X'$. Then
$$
 0\le\langle R^*-R,(1-\Pi_z)g\rangle
    =\langle R-R^*,\Pi_z g\rangle
    \ll_\delta (M/z+M^{2/3+o(1)})L^2
    =o(MG_z(n)/D_0).
$$
Indeed $\Theta(Q)=0$ on every removed term, and the projected values are positive and $O(L)$ by C077–C080 on these rough outputs. The same upper and little-oh bounds apply to the change of the signed difference in C079. Thus the signed band floor survives while the exterior on the remaining squarefree composites is still unpaid. In contrast, erasing a true quadratic hit on a fixed row changes the full pairing by $\Theta(P)\log Q$, but the tapered contribution by at most $O(\|R^*\|_1Lz^3/X')$ from the arc measure. The projection is not a detector of that hit.

**Only under the hypothetical aligned conditions of the C080 handoff:** also discard split $P$ and split prime divisors $q\mid Q$ up to $3M$. That handoff charges $o(M/L^3)$, so $\gg MG_z(n)/L$ candidates remain. Every remaining composite has at least two **distinct** inert factors: a least factor below $3M$ must be inert, and the character at $Q$ is $+1$ with no ramified factors. This *additional* discard need not preserve actual hits or be negligible relative to the suppressed signed difference. No existence of such a zero, or of a prime pair, is claimed.

**Mutual checks.** C1 checked the two square-divisor ranges, determinant spacing, forced unit classes, deletion identity and the conditional distinction. C2 checked the fixed-character convolution at exceptional primes, all induced linear conductors, AP cost and signed principal scope. The two arguments concern distinct offsets and are not added.
