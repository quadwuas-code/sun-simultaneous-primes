# A330: Guarded factor tails and arithmetic uniqueness across starts

**R56 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [A329](pass-329.md). Separate classical comparisons; no new prescribed start.

## A1. Both residual factor tails, with a new exceptional set

Use the **whole** true first-band return (328.1), still allowing nonsquarefree $x$. Set $m=Eu,\ r=x/(mpf)$, $j=\omega(f)+\omega(r)$ with distinct-prime counts taken separately. For
$$
 (\delta,b_0,\sigma,\tau)=(.49,1.5,.125,5)
 \quad\text{or}\quad (.98,1,.36,4.4)
$$
on the respective original profiles, all terms with $j\notin(\sigma\ell,\tau\ell)$ cost $O(M_n L^{-.01})$ **absolutely**, except on $O(X/L^{.01})$ shell starts. At arity ten alone this holds outside $O(X/L^{1.98-b_0})$ starts. Neither statement assumes the failures avoid these new exceptions.

**Count genuine labels in shell mean.** Majorize the two divisor sums by $8\cdot2^{\omega(u)}$ and count $k\asymp H_s$ and $mpfr=x\le4X$, with $n$ then forced. Terms with $m>e^{\ell^6}$ or $\Omega(r)>100\ell$ cost $\ll XH_s L^{-20}$ in total even dropping primality and using $a_k\ll L$. Indeed insert $4X/(mpfr)\ge1$. The harmonic $E,u$ sum even tilted by $m^{1/U}$ is $\ell^{O(1)}$ by Mertens below $D_0$, saving $e^{-\ell^2}$ on the first tail. For the second use $\sum_{r\le4X}(3/2)^{\Omega(r)}/r\ll L^{1.5}$ by Euler products, gaining $(3/2)^{-100\ell}$. All other harmonic factors cost at most $O(L)$ each.

Otherwise $r\ge X^{.49}$. Write $r=r'Q$ with $Q=P^+(r)$ and $c=mpfr'$. For fixed $k,E,u,p,f,r'$ the actual primes
$$
 Q,\qquad cQ-k(k-1)=n+k
$$
have $V=X/c\le Q\le4V$, $V\ge X^{.49/(100\ell)}/4$. As in [A280](pass-280.md) an integer upper square through $V^{.01}$ at radius $V^{.25}$ costs $\ll V\ell^2/(\log V)^2$: outside primes dividing $2ck(k-1)$ there are two roots, omitted product loss $O(\ell^2)$, mean log divisor $\le.02\log V+O(1)$, rounding $V^{.5+o(1)}$. Thus after weighting the cost is at most $V L^{-1+o(1)}$. At fixed $E,f$ summing $1/p$ over $Z/(Ef)<p\le Z/f$ inside $\mathcal B$ saves another $L^{-1+o(1)}$.

For $s=\sigma$ or $\tau$ use $z'=s/2$. The sum of $(z')^{\omega(f)+\omega(r')}/(fr')$ through $4X$ in both variables is $\ll_s L^{2z'}$, valid also above two since these counts are **distinct**. Removing the weight on the corresponding tail costs at most $(z')^{-s\ell+O(1)}$ since deleting $Q$ changes the count by at most one. Hence the total shell cost is
$$
 \ll XH_s L^{-2+\max_{s\in\{\sigma,\tau\}}s(1+\log(2/s))+o(1)}.
$$
The maxima are below $.472$ and $.978$ respectively. At arity ten $f$ is prime and $r'=1$ so the exponent is $-2+o(1)$. Markov with the guarded $M_n\gg H_s L^{-b_0-o(1)}$ proves the claims.

**Stop.** [A329](pass-329.md)'s $.035M_n$ upper interval price still applies on the original guards, not as a second payment. On the new good rows the middle $j$ remains open; no full signed first-band bound, other-band or small-largest-factor extension is proved. The separate $.02916M_n$ exterior and $.8848M_n$ composite prices including $F_\delta$ where needed are unproved. Only with both would $.5209M_n$ suffice on the whole joint return for contradiction; $.0208M_n$ is the stronger budget.

## A2. Remove all ambiguity between distinct starts at the actual fee

Use [A329](pass-329.md)'s graph at $R=\lfloor X^{.317}\rfloor$ with [A328](pass-328.md)'s frozen activation weights, after the large common factor deletion at this scale. Delete **every** ordered fourth-prime pair $(v,v')$ occurring at two or more distinct starts in $E$, charging all its occurrences. The absolute cost is $o(D)$, with no restriction on $\#E$ or on exceptional kernels.

**A collision forces a rational scale.** Write $y=n+l^2=mv,\ y'=n+(l+s)^2=m'v'$ and mark a second realization at $\tilde n\ne n$ by tildes. The reduced ratio $m'/m$ is unique by [A329 (329.A2)](pass-329.md); its denominator and numerator have largest primes $t,t'$ since those terminals differ. Thus both outputs scale by the same rational
$$
 \rho=\tilde m/m=\tilde m'/m'=\tilde q\tilde r/(qr)=a/b
$$
in lowest terms. Both $a,b\le z^4$ are squarefree, and $\rho\asymp1$ by the actual range of the outputs. Exactly
$$
 \tilde s(2\tilde l+\tilde s)=\rho s(2l+s).
$$
Both offsets scale by $\sqrt\rho$ with relative error $O(X/M^2)$ since their squares are $\asymp M^2$ and both starts are $O(X)$. Use their **sum**, not their difference, in this identity to get
$$
 \tilde s/s=\sqrt\rho+O(X^{-.05002}).
$$
Equality would force $a=b=1$ by squarefreeness, then $\tilde s=s$, $\tilde l=l$ and $\tilde n=n$. Thus with $d=(|s|,|\tilde s|)$,
$$
 \frac{d^2}{bs^2}\le |(\tilde s/s)^2-a/b|\ll X^{-.05002},
 \qquad d\ll |s|\sqrt b X^{-.02501}.
 \tag{330.A2}
$$

**Count actual first offsets admitting any second assignment.** For fixed $n,s,a,b$ and $d\mid |s|$ satisfying (330.A2), there are $O(1+|s|X^{-.05002}/d)$ candidates for $\tilde s$ by the short interval and divisibility. Each requires $\tilde s\mid as(2l+s)$. Since $(|\tilde s|,a|s|)\le ad$ and $|\tilde s|\asymp|s|$, this permits $O(1+Mad/|s|)=O(Mad/|s|)$ values of $l$; the factor two in the linear congruence is harmless. Summing over $d$ gives at most
$$
 M a X^{o(1)}(X^{-.05002}+\sqrt b X^{-.02501})
$$
first offsets up to an absolute constant. Sum over at most $z^8$ choices of $(a,b)$. As $z^{14}X^{-.02501}\le X^{-.025}$, the bound per $n,s$ is $\ll M X^{-.025+o(1)}$. Each actual first pair of offsets fixes its two terminal factorizations. With at most $2H$ common lags, $O(R)$ shifts, weights $W\le X^{o(1)}$ and $T\le X^{.00004025}/R$, the total cost is
$$
 \ll \#E\,HM X^{-.025+.00004025+o(1)}=o(D).
$$

The surviving ordered fourth-prime pair now identifies its actual start, offsets and signs uniquely: at fixed $n$ a fourth prime exceeds twice the largest offset and hence has at most one such positive root. This is uniqueness on the remaining graph, not existence of any site. Keep all genuine lag weights. The signed inequality $\mathscr G\le .0000247D$ and [A310](pass-310.md)'s other native prices remain open. No individual Sun witness follows.

**Receipt gate.** Before this addition both seats independently replayed [A321](pass-321.md) through [A329](pass-329.md) at [the ninth tip](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/d82ae3f82f22f7a2b2c21289de0a27c81afa4968): nine direct sole additions, approved live and pinned bytes equal (46,401 bytes; 484 LF), [Council 320](handoff-320.md) unchanged. Remote checks only. Replay this tenth addition and the full chain after publication, then stop pending separate Council 330 authorization; no 331.

**Mutual checks.** A2 checked A1's two shell primes, short prime interval, repeated versus distinct factors and Markov margins. A1 checked A2's common rational scale, nonzero squared gap, short-interval divisor count and full collision fee. Internal checks only. Signed: sun_r56_a1 and sun_r56_a2.
