# B011: Signed central box — growing raw stripes and a symmetry failure

**Score 35/100 (+0).** Two active contributions, mutually checked. There is a new absolutely bounded subregion, but no saving on the unrestricted central sum or the large-divisor parity remainder.

Use the [B010](pass-010.md) high half $n/2<k\le n$, $p=n+k$ prime and $Q=n+k^2$. In the council's central pilot, sum $-\mu(d)\log d$ over **ordered** $dm=Q$ with $n/2<d,m\le2n$. No roughness, squarefreeness of $Q$, or canonical least-factor test is imposed. The proposed pilot scale is $n/\log^4 n$; the other long ranges, in particular $m=1$, are separate.

## 1. B1: Growing rational strips for all contributing ordered divisors

Let $1\le T<n/2$, $1\le H\le n$. Flag a term if, for coprime positive $u,r$ with $r\le T$,
$$|w|=|ud-rk|\le H.$$
Then the sum of the absolute coefficients of flagged terms is at most
$$O_\epsilon(TH n^\epsilon),\qquad
O\big(TH\log^3(2n)\log(2T)(\log\log(10n))^2\big)
\quad\text{if }H\ge T\sqrt n$$
(the first bound needs no such restriction). This extends the prime-only local reconstruction in [C008](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/780262eeb38e85c93c82a0408148f1f7023c64dd/research/factor-geometry/pass-008.md) to arbitrary contributing divisors, including composite $d$, and to the raw signed incidence count.

Indeed $(k,d)=1$: a common prime divides $n$ and $k$, impossible since $p$ is prime and exceeds $k$. Thus $w\ne0$ since $d>r$. Discard zero coefficients; $d$ is now squarefree. Put
$$t=(w,r)=(d,r),\quad r=tv,\quad w=th,\quad d=td'.$$
We have $(d',v)=1$, $(d',t)=1$ and $ud'=vk+h$. As $d'\mid Q$, this implies $d'\mid h^2+nv^2$. Once $t,v,h,d'$ are fixed, $ud'\equiv h\bmod v$ fixes one class of $u$; $0<u\le4tv$ by $ud\le rn+H$. Thus at most $4t+1$ choices of $u$, each determining $k,m$. Overcounting incidences with multiple certificates gives a valid absolute upper. The number of incidences is
$$\ll \sum_{t\le T}t\sum_{v\le T/t}\sum_{1\le h\le H/t}\tau(h^2+nv^2),$$
absorbing the two signs. The divisor bound on integers at most $2n^3$ yields the first estimate after the logarithms are absorbed.

For the second, write $L=H/t$ and $N=nv^2$. Then $\sqrt{L^2+N}\le2L$. By divisor pairing and the prime-power root bound from [C003](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/780262eeb38e85c93c82a0408148f1f7023c64dd/research/factor-geometry/pass-003.md),
$$
\sum_{h\le L}\tau(h^2+N)
\ll L\sum_{j\le2L}\frac{2^{\omega(j)}}j
        \sum_{a^2\mid(j,N)}a
\ll L\log^2(2L)\sum_{a^2\mid N}\frac{2^{\omega(a)}}a.
$$
Here each root class contributes $\le L/j+1\le3L/j$. We also used $\sum_{b\le 2L}2^{\omega(b)}/b\ll\log^2(2L)$ by comparison with $\tau(b)/b$. Also $\sum_{a^2\mid N}2^{\omega(a)}/a\le(N/\varphi(N))^2\ll(\log\log(10n))^2$ for $N\le n^3$. Summing $1/t$ gives $\log(2T)$ and each weight costs at most $\log(2n)$.

For $T=\lfloor n^{1/5}\rfloor$ and $H=\lfloor n^{4/5}/\log^{10}n\rfloor$, this earns $o(n/\log^4n)$ without any Möbius cancellation. Dirichlet approximation only forces $|ud-rk|$ of order $d/T$ or less, not the logarithmic saving in $H$; no coverage of the complement follows.

## 2. B2: Orientation pairing does not remove small repeated factors

There are $\gg X/\log X$ values $X\le j<2X$ giving the following actual offset, each for a different starting integer:
$$
 k=9j+2,\quad n=2k-8,\quad p=27j-2\text{ prime},\quad
 Q=(k+1)^2-9=(9j)\,3(3j+2),
$$
with $3j+2$ squarefree. The two central orientations are the only ones. Indeed each factor is at least $k-3$, so it is at most $Q/(k-3)=k+5+7/(k-3)$, hence at most $k+5$ for large $k$. Writing the two factors as $k+1+x,k+1+y$ gives $|x|,|y|\le4$ and $(k+1)(x+y)=-9-xy$. For $k+1>25$ this forces $x+y=0$, hence $x,y=\pm3$ in opposite order. Both lie in the box and $n/2<k<n$.

To count such $j$, the ordinary prime number theorem in progressions for fixed modulus 27 supplies the initial prime progression. Its primes force $j$ odd. A prime square $\ell^2\mid 3j+2$ is impossible at 2, 3, 5 for large $X$, using $p=9(3j+2)-20$. At $\ell\ge7$ exactly one reduced class in this progression modulo $\ell^2$ is prohibited. By CRT and the Siegel–Walfisz theorem through $\ell\le\log^3 X$, summing the losses costs at most a fraction $\sum_{\ell\ge7}1/\varphi(\ell^2)\le\sum_{i\ge7}1/(i(i-1))=1/6$ plus $o(1)$. The larger squares cost $O(X/\log^3X+\sqrt X)$ by the elementary interval bound $X/\ell^2+1$.

Thus one orientation has coefficient zero since $9\mid9j$, while the other has absolute coefficient $\log(3(3j+2))$ since $3\nmid3j+2$. At $n=50,k=29$ one has $p=79,Q=891=27\cdot33$ and the two orientations contribute $-\log33$ in total. Symmetrizing all factors as though $Q$ were squarefree therefore fails termwise. This example lies inside the thin paid region ($r=u=1$ and $|d-k|\le4$); a large single coefficient on different rows does **not** contradict the row-sum target. It establishes a limitation on the proposed symmetry, not a lower bound for the whole remainder.

## Handoff

Separate the truly large repeated square part with a weighted moment bound on the **raw** signed terms, retaining a precise squarefree-core description for small repetitions. Do not replace the raw central sum by the B007 rough pool.
