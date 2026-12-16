# A302: A rougher composite return and the joint low-product cut

**R54 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A301](pass-301.md), [Council 300](handoff-300.md). Separate classical comparisons. No newly certified start.

## A1. Transfer the entire signed remainder, not individual sites, to a rougher unsquared list

Use every [A301](pass-301.md) short guard, actual mark, band and weight, with $t^{3.01}<E=abc\le e^{U/4}$. Define $y_1=\exp(1.46\ell^3\log\ell)$ and
$$
 C_1=\sum_{a,b,c,f}\theta(f)
   \sum_{\substack{k:Ef\mid x,\ x\ {\rm squarefree}\\
     r=x/(Ef)\ {\rm composite},\ P^-(r)>y_1}} a_k .
$$
Then on either tested profile
$$
 \mathcal H_>=C_1+O(I L^{-1.51+o(1)})=C_1+o(M_n).
 \tag{302.1}
$$
This is **not** a pointwise removal of $S_E$ or an assertion that its part below $y_1$ is small. In particular $a,b,c$ need not be the first three primes on the new composite list. Keep all its mark multiplicities.

**Two independent completions with the identical prime term.** Let $T_{\rm in}$ denote exactly the signed genuine five-factor interior of [A300](pass-300.md). By (292.1) and (301.1), $T_{\rm in}+\mathcal H_>=O(I L^{-1.52+o(1)})$. For the second completion allow **all** $r$ in $C_1$, including primes. Since $r>X/R>Z$, its prime part is exactly $T_{\rm in}$. First omit squarefreeness and sieve $r$ only by primes $\le y_1$ outside $E$; $f>X^{.49}>y_1$. The physical indicators equal $1_{q\mid x}$ on these primes. Truncate the no-factor expansion at even order $j=2\lceil .51\ell/(2\log\ell)\rceil$. Including the first omitted term, every modulus fits
$$
 Ef e\le Z\exp((.25+1.46\cdot.51+o(1))U)=Z\exp((.9946+o(1))U)<R.
$$
All labels divide the squarefree final modulus. Use [A280](pass-280.md)'s extension of (277.1). As in A301 the complete $e$ factor is independent of $f$ and has absolute sum at most $\prod_{q\le y_1}(1+g_q)=\ell^{O(1)}$ over primes. Two differences and one integration give signed center $O(I L^{-3+o(1)})$ before absolute values. The unsigned order $j+1$ main costs $O(I L^{-1.51+o(1)})$ by the factorial bound with $\sum_{q\le y_1}g_q=O(\log\ell)$ and $f$-mass $O(U/L)$.

**Restore only after recombination.** Every remaining prime of $x$ is $>w=e^{\ell^2}$ since $t>w$ and $y_1>t$. A repeated marked prime is among [A279](pass-279.md)'s bad offsets with [A280](pass-280.md)'s cutoff, as is every other square. The total absolute mark multiplicity per site is $\le2\cdot 2^{4\omega(x)}$. For any fixed $B$, $\sum_k a_k 2^{B\omega(x)}\ll H_s L^{O_B(1)}$: take the smallest $\lfloor\omega(x)/3\rfloor$ distinct primes, use their product $d\le (4X)^{1/3}$, then sum $2^{3B\omega(d)}$ by A277 as in A280. Cauchy with $O(H_s/w+X^{.35}+X^{.30+o(1)})$ bad sites restores squarefreeness for arbitrary log savings. On restored sites the $E$ exclusions are immaterial. Subtract the two completions to get (302.1).

The new first sufficient comparison is $-C_1\le .005M_n$ up to vanishing error, **not proved**. Keep $T_{\rm out}$ separate with the proposed $.02916M_n$ allowance and the original slack. Neither the remaining $D_n^*-T$ test including $F_\delta$ nor the separate high-$J_n$ case moves. This differs from [A293](pass-293.md)'s joint third-prime restriction, not an additive credit against it.

## A2. Remove the low joint products; locate the high return off the genuine pair sites

Keep [A301](pass-301.md)'s $E,\mathcal H,\langle\cdot\rangle,b,I,\beta,R_t,R,\mathcal E_{\rm leg}$ exactly, with both ordered lags, all $qr$ root classes, every zero site and all actual exceptional kernels. Only in $\beta I$ set
$$
 J=\frac{\Lambda(P_k)\Lambda(P_l)}{\log P_k\log P_l},\qquad
 T^{\le}_{qr,t}=\sum_{\substack{d\mid P_k,\ e\mid P_l\\ [qr,d,e]t\le X^{.5249}}}
 \mu(d)\mu(e)\frac{\log(P_k/d)\log(P_l/e)}{\log P_k\log P_l},
 \qquad T^{>}_{qr,t}=J-T^{\le}_{qr,t}.
$$
Brackets denote least common multiple; the last expression is precisely the complementary divisor sum by Möbius inversion. **No** first-prime modulus $p=P^-(x)$ is imposed in this separate projection. The actual $p$, both true prime indicators, net negative cofactor choice and four-prime support remain in $b$.

**Power and prefix checks.** In an interval of length $O(M)$ at height $\asymp X$, consecutive $m$th powers for each $m\ge2$ are separated by $\gg\sqrt X$, and $m\ll L$. Thus $I-J$ is supported on $O((1+M/\sqrt X)L)$ sites per lag and row. Even charging $z^4$ tags and $\sum_t|R_t|\ll\tau(y)+1$ gives
$\mathcal E_{\rm pow}=\langle\beta(I-J)R\rangle\ll\#E\,H X^{.025012+o(1)}$.

For $t\mid de$ the legal mask forces $R_t=0$. Otherwise $t$ is coprime to $[qr,d,e]$. On each compatible simultaneous class modulo this lcm the complete mean of $R_t$ vanishes. Its sum over **any** consecutive segment is $O(1)$: [A286](pass-286.md)'s legal exclusions and surviving simple lifts give boundedly many classes modulo $1,t,t^2$ with bounded coefficients, each rounded once. If $t\mid n$ the only $y$ root is already excluded by $P_l$; if $t\mid n+1$ no hit is allowed. Incompatible classes are empty; shared divisors of $d,e$ are not treated as independent. On the physical interval $\log x\log y$ has size and total variation $O(L^2)$, and each normalized log divisor factor lies in $[0,1]$ and is monotone on its nonempty feasible range. Thus partial summation costs $O(L^2)$ per tuple before $\beta$. For $m=[qr,d,e]t\le X^{.5249}$ all five indices divide $m$, giving at most $\tau(m)^5$ choices and four $qr$ roots. This proves
$$
 \mathcal E_{\rm low}=\Big\langle\beta\sum_t\xi_tR_t T^{\le}_{qr,t}\Big\rangle
 \ll\#E\,H X^{.5249+o(1)}.
$$
This includes all $de\le X^{.420898}$ since $.420898+.104+4/2200000<.5249$. It is not a distribution level on $b$.

**Exact joint stop.** With $\mathcal E=\mathcal E_{\rm leg}+\mathcal E_{\rm pow}+\mathcal E_{\rm low}$,
$$
 \mathcal D_{\mathcal H}=C_{\mathcal H}+\mathcal E,\qquad
 C_{\mathcal H}=\Big\langle (b-\beta I)R+\beta\sum_t\xi_t R_t T^{>}_{qr,t}\Big\rangle .
 \tag{302.A2}
$$
On $I=1$ only $d=e=1$ has nonzero coefficient and it is low, so $T^{>}_{qr,t}=0$ there. On $I=0$ the first term is zero. The two returns must be compared with their signs across these different sites, not canceled pointwise. For the retained test the exact upper is $\sum_{\mathcal H}(.5-\eta)M_{nqr}+.0000125D-\mathcal E$ on $C_{\mathcal H}$. Replacing $.0000125D-\mathcal E$ by $.0000124D$ suffices eventually by [A271](pass-271.md)'s $D\gg\#E\,H X^{.52497}/L^6$; empty $E$ is trivial.

This dense joint bound is **unproved**. Only if it pays $T\ge-.000025D$ do the sufficient remaining prices become $S_1-T\ge-.000225D$ and $S_{\rm marks}-S_1\ge K\lambda F-S_0-.00225D$. The full target is still $S_{\rm marks}\ge K\lambda F-S_0-.0025D$ with [A291](pass-291.md)'s factor four and separate flagged return. No C134 conclusion.

**Mutual checks.** A2 checked A1's identical prime completion, .9946 support, squarefree restoration and sign. A1 checked A2's legal prefix, joint lcm count, power return, zero on prime pairs and exact margin. Internal checks only. Signed: sun_r54_a1 and sun_r54_a2.
