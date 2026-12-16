# A327: A separated-prime price and recovery from two genuine fourth primes

**R56 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [A326](pass-326.md). Separate classical comparisons; no new prescribed start.

## A1. A true absolute price on separated large triples, with its row dependence

In [A325](pass-325.md)'s original first-band list fix any integer $K\ge0$. Keep
$$
 a\le \exp(\ell^3 J^{1.1}),\qquad b\ge\exp(U/J^{.1}),
 \qquad f=f_0 f_1 ,
$$
where at most $K$ primes of $f$ form $f_0$, all at most $\exp(UJ^{10})$, and every prime of $f_1$ exceeds $X^{1/\sqrt J}$. The ranges are disjoint eventually; as always $P^-(f)>E=abc$. Let $T$ be the **absolute** sum of these actual terms, taking magnitudes before summing $f$. With [A286](pass-286.md)'s $D_n$,
$$
 T\ll_K I G(z)\,\frac{e^{D_n}}{\ell}\,
    J^{1.8}(1+\log J)^{K+2}+o(M_n).
 \tag{327.1}
$$
Hence $T=o(M_n)$ on the tested $(5,2)$ profile by [A289](pass-289.md)'s $e^{D_n}\ll\ell/J^2$. This is not asserted for arbitrary kernels. The estimate is on a different triple range from (325.1) and permits deletion of any sublist here.

**Keep the aperture and the narrowest prime.** Mark the full $Epf\mid x$. Sift through $y=\exp(.05U/J^{.1})$ omitting primes of $E$, using A286's upper square of radius $\exp(.35U)$. This is an upper since the actual screen forbids all other primes below $E>y$. The mean log divisor is at most $2\log y+O(1)$ and every tested modulus fits $D_0 Z e^{.7U}<R$. The omitted marks change the upper by $1+o(1)$. Thus [A280](pass-280.md) with divisor-power multiplicities gives an upper $O(I G(y))$ times the sum of $g_Eg_fg_p$ at nonzero coefficients, plus $o(M_n)$. Mertens below $e^{.2U}$ and A286 above give
$$
 G(y)/G(z)\ll J^{.2} e^{D_n} L/U .
$$

For fixed $E,f$ pair the divisors of $E$ differing by $a$. Nonzero $A_{Z/(pf)}(E)$ allows only four prime bands, each of log width $\log a$, hence $p$ mass $\ll(\log a)/L$ within $\mathcal B$. The $a$ mass weighted by $\log a$ costs $O(\ell^3 J^{1.1})$; $b,c$ each cost $O(1+\log J)$. The bounded $f_0$ slots cost $O_K((1+\log J)^K)$ since their primes exceed $b$. For $f_1$ the whole Euler product $\prod_{X^{1/\sqrt J}<q\le X^{.011}}(1+g_q)$ is $O(\sqrt J)$ by [A278](pass-278.md)'s dimension law. Multiplication proves (327.1). No bound follows for the remaining signed population.

## A2. Two fourth primes determine the actual start and both terminal signs

Take any two genuine [A298](pass-298.md) terminal hits at the same $n\in E$, with **distinct** terminal primes, $0<|s|=|l'-l|\le X^{.025}$. They need not have the same $q,r$, root, or lag $h$. Write
$$
 n+l^2=m v,\quad m=qrt,\qquad
 n+l'^2=m'v',\quad m'=q'r't'.
$$
For fixed shell the ordered pair $(v,v')$ alone determines $n,l,l',m,m'$ and hence all six small prime labels and both signs. It does not determine the first-neighbor lags.

**Recovery.** Put $g=(m,m')$ and $(a,b)=(m/g,m'/g)$. Here $g$ is squarefree and $g\le z^4$ since $t\ne t'$. As $Yz<m,m'\le Yz^4$,
$$
 \left|\frac{v}{v'}-\frac ba\right|
 \ll z^3 |s|/M \ll X^{-.5}.
$$
Thus $b/a$ is the unique reduced rational within this error with denominator at most $Yz^4$: distinct ones are separated by $(Yz^4)^{-2}$. Now $A=bv'-av=s(2l+s)/g$ and
$$
 \left|\frac{A^2}{4av}-\frac{s^2}{g}\right|
 \ll s^2\left(X/M^2+|s|/M\right)\ll X^{-.000020}.
$$
This recovers the second rational uniquely among reduced denominators at most $z^4$, whose separation is at least $z^{-8}$. The primes of **odd** valuation in this rational, even negative valuation, are precisely the primes of $g$. Recover $s$ with the sign of $A$, then $l=(gA/s-s)/2$ and $n=gav-l^2$. This includes [A326](pass-326.md)'s common-root case, where the second rational is simply the integer $qr d^2$. No distribution hypothesis is used.

**Actual sparse payment.** On the surviving A326 sum select any graph of ordered fourth-prime pairs with outdegree $\le X^{.0000005}$, even after viewing the whole shell. There are $O(\#E\,M)$ available vertices by uniqueness of the terminal factorization at a given $n,l$. Each pair fixes everything except the common $h$, leaving at most $2H$ choices. Its absolute cost summed over the selected graph is therefore $\ll\#E\,HM X^{.0000005+o(1)}=o(U)$. The signed upper on the rest remains open. Reconstruction is conditional on the two actual sites and does not produce a Sun witness.

**Mutual checks.** A2 checked A1's actual screen, sieve aperture, narrow prime intervals, comparison of products and profile loss. A1 checked A2's two rational separations, odd valuations, displacement sign and sparse payment. Internal checks only. Signed: sun_r56_a1 and sun_r56_a2.
