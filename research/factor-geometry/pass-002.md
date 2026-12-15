# C002 — Pay a genuinely wider near-balance band

Keep C001's exact high-half active window and canonical $(a,b,s,t)$. Let $B=\lfloor n^{9/10}\rfloor$ (or any $B\le n$ in the bound). The identity forces
$$t^2\equiv s^2-4n\pmod{4s},\qquad 0\le t\le\sqrt{5ns}.$$
For $m=4s$, write $G=\gcd(m,s^2-4n)$. At a prime power $\ell^e\mid m$, if $\ell^e\mid s^2-4n$ there are $\ell^{\lfloor e/2\rfloor}$ roots. Otherwise an odd valuation gives zero; for valuation $2h<e$, unit roots contribute at most two for odd $\ell$ and four for $\ell=2$, multiplied by $\ell^h$ lifts. CRT gives at most $2^{\omega(4s)+1}\sqrt G$ roots. Since $G\le4\gcd(s,4n)$, and each root class contains $O(1+\sqrt{n/s})$ integers in the allowed interval, the total count is bounded by
$$\sum_{1\le s\le B}O(2^{\omega(s)}\sqrt{\gcd(s,4n)}(1+\sqrt{n/s})).$$
Majorize $\sqrt{\gcd(s,4n)}$ by $\sum_{d\mid s,\,d\mid4n}\sqrt d$. Uniformly for $s\le n$, $2^{\omega(s)}\ll_\epsilon n^\epsilon$; for a fixed $d$, the two inner sums, after writing $s=du$, are at most $B/\sqrt d$ and $2\sqrt{nB}/\sqrt d$ respectively. The sum over divisors is $n^{o(1)}$. Consequently
$$\#\{s\le B\}\ll n^{o(1)}(B+\sqrt{nB}).$$
Uniqueness of $k$ from $(s,t)$ justifies the overcount and avoids assuming anything about distribution of the prime gate. For $B=n^{9/10}$ the power saving $n^{19/20+o(1)}$ pays the disjoint wider band $\lfloor n^{1/4}\rfloor<s\le B$ against any compatible lower of order $n/\log^3n$.

## A compatible unconditional denominator, but not a prime-pair count

For $n>13$ write $p=n+k\in(3n/2,2n]$. It is a unit modulo $M=30030$. In the reduced classes of $p$ modulo a prime $\ell\mid M$ the number of quadratic root exclusions is $\rho_\ell=\nu_n(\ell)-1$ because the linear root corresponds to $p=0$. Thus $\rho_2=0$, $\rho_3\le1$, and $\rho_\ell\le2$ at the other primes. At least $(1/2)(1/2)(2/3)(4/5)(5/6)=1/9$ of the unit classes modulo $M$ survive. PNT in fixed progressions (uniform over this finite set of classes, even while $n\bmod M$ varies) gives at least $(1/9+o(1))n/(2\log n)$ high-half active offsets. Compare only these actual linear primes, not all integers or all offsets. The union of the two paid bands has zero relative density among these active offsets; the remaining offsets can still *all* have wide composite $Q$. The Y=13 denominator is deliberately weaker than a growing roughness denominator.

**35/100 (+15).** Paid a distinct wider subband on an independently justified common denominator. No uniform pressure yet on the substantial wider remainder.
