# A329: An explicit ten-factor upper and a longer fourth-prime inverse

**R56 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [A328](pass-328.md). Separate classical comparisons; no new prescribed start.

## A1. The full upper positive interval at arity ten costs less than $.035M_n$

Keep (328.1) on all the original guarded rows. Let $T_+$ be **only** its $\Omega(x)=10$, $bc\le y<E$ sublist, so the summands are $a_k$ with $x=EufpQ$, $f,p,Q$ prime and $Q>Z$. Then eventually
$$
 0\le T_+<.035M_n .
 \tag{329.1}
$$
This is below the $.5209M_n$ contradiction allowance for the whole joint return, but not even below its stronger $.0208M_n$ budget. Neither the other sign interval nor higher arities are charged here.

**Keep the genuine primes for the upper.** Mark $Euf$ and require $x/(Euf)$ free of primes through $X^{.48990}$, omitting marked primes from the sieve. Indeed $p,Q$ both exceed this cutoff. Apply [A294](pass-294.md)'s two-stage upper with second level and endpoint both $X^{.48990}$. Here $Euf\le X^{.010+o(1)}$; including the preliminary sieve the support fits $X^{.49996}$. The eight marked primes tend uniformly to infinity, and multiplicities are divisor bounded. Each survivor contributes at most once per mark since $Q>Z>p$. By [A278](pass-278.md)'s prime law on $X^{.009-o(1)}<f\le X^{.010+o(1)}$, this gives
$$
 T_+\le I G(z)\left(\frac{3.563\cdot .24995}{.48990}\log(10/9)+o(1)\right)
    \mathcal M+o(M_n),
$$
where $\mathcal M$ sums $g_{Eu}$ over the seven small marks with the necessary constraints below. The enlarged survivor list is not identified with genuine returns.

**Seven-prime volume.** Scale logs by $4/U$, using $A<B<C$ for $a,b,c$, $T=A+B+C\le1$ and $r_i<T$ for the four unordered primes of $u$. As $au>e^U$, the deficits $T-r_i$ have sum below $d=A-4(1-T)$, hence $0<d\le A\le1/3$. In particular
$$
 \prod_i r_i\ge T^3(T-d)\ge1-A.
$$
The first inequality follows by combining deficits. At fixed $A$, $T=1-(A-d)/4$ makes $T^3(T-d)$ decreasing in $d$.

Mertens with $g_q\le2/(q-1)$ majorizes each prime slot by $2\,dr/r$ in the limiting integral. Use a fixed mesh away from $A=0$, then refine. For $A\in[\alpha,2\alpha]$ near zero we have $A>16\epsilon$ by A328 and all $r_i\ge1-2\alpha$. Thus a dyadic block costs $O(\alpha^4(1+\log(1/\alpha))^2)$ uniformly, using $1/U=o(\epsilon)$ in Mertens. This justifies passage to the endpoint. The four deficits have volume $d^4/4!$ and ordering costs another $4!$, so
$$
 \limsup\mathcal M\le \frac29\int_{0<A<B<C,\ T\le1,\ d>0}
       \frac{d^4}{ABC(1-A)}\,dA\,dB\,dC.
$$
Put $v=4(1-T)$ and $s=B+C=1-A-v/4$. For $s>2A$ integration in $B$ gives $\log((s-A)/A)/s$, otherwise zero. Use $s\ge1-5A/4$, $s-A\le1-2A$ and $\int_0^A(A-v)^4\,dv=A^5/5$. The resulting bound is
$$
 \frac1{90}\int_0^{1/3}\frac{A^4\log((1-2A)/A)}{(1-A)(1-5A/4)}\,dA
 \le\frac{h_4/5+(33/7)h_5/6}{90}<9.09\cdot10^{-6}.
$$
Indeed bound the reciprocal denominator by its chord $1+33A/7$. Integration by parts gives $h_j=\int_0^{1/3}A^j/(1-2A)\,dA$, $h_0=(\log3)/2$, $h_j=(h_{j-1}-3^{-j}/j)/2$. With $M_n=.00005 I G(z)$ this yields (329.1), with limiting coefficient below $.03483$.

## A2. A divisor-sized inverse list through offsets $X^{.317}$

Use [A327](pass-327.md)'s true sites, distinct terminal primes, and its $m,m',v,v',a,b,g,s$. For a fixed ordered pair $v,v'$ and $0<|s|\le S\le M$, the number of possible tuples $(n,l,l',m,m')$ across the entire shell is
$$
 \ll X^{o(1)}(1+Y^2 z^{11}S/M).
 \tag{329.A2}
$$
In particular through $S=X^{.317}$ the **reduced ratio** $b/a$ is unique and the full list has size $X^{o(1)}$, not necessarily one. The smaller shift range of A327 retains its exact uniqueness.

Indeed $|v/v'-b/a|\ll z^3 S/M$ and the separation is $(Yz^4)^{-2}$. For each resulting ratio put $A=bv'-av\ne0$. Write
$$
 g_1=(g,|s|),\qquad g_2=g/g_1,\qquad
 d=s/g_1,\qquad e=(l+l')/g_2.
$$
Since $g$ is squarefree, $e$ is integral and $de=A$. For each positive divisor $e$ of $|A|$,
$$
 \frac{e^2}{(\sqrt{bv'}+\sqrt{av})^2}
   =\frac{g_1}{g_2}\big(1+O(X/M^2)\big)
$$
on a true assignment: approximate each $\sqrt{n+l^2}$ by $l$ with this relative error. The absolute error is $O(z^4 X/M^2)=o(z^{-8})$. Thus the reduced numerator and denominator $g_1,g_2\le z^4$ are forced. They give $m,m'$, $s=g_1 A/e$, $l+l'=g_2 e$ and $n$ exactly if the candidate passes all tests. Only $X^{o(1)}$ divisors occur. Finally $Y^2 z^{11}X^{.317}/M\ll X^{-.000005}$. This argument uses no prime-density input.

**Larger actual payment.** Rebuild [A328](pass-328.md)'s sliding test with $R=\lfloor X^{.317}\rfloor$, the same activation fraction, all actual rows and the same large common factor deletion. Remove $|s|\le X^{.316919}$ and any graph of fourth-prime pairs of outdegree at most $X^{.316919}$. The two costs are $\ll\#E\,HM X^{-.00004075+o(1)}=o(D)$: for the latter use (329.A2), at most $2H$ lags per assignment and the original cap $T\le X^{.00004025}/R$. Keep **all** actual assignments with their own signs and weights on the remaining graph. Positive $\Xi\gg D$ would require $\#E\,M X^{.31691975-o(1)}$ distinct ordered pairs supporting an adverse pair of sites. This is an alternative sufficient comparison, not a deduction that the dense signed return is small.

**Mutual checks.** A2 checked A1's eight-mark sieve, prime widths, seven-prime simplex and integrated numerical upper. A1 checked A2's rational count, gcd split, recovery from a divisor and larger displacement fee. Internal checks only. Signed: sun_r56_a1 and sun_r56_a2.
