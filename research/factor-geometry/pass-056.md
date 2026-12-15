# C056: Split actual missing pairs into signed losses, without discarding a conductor range

**55/100 (+0).** This is an absolute exceptional-count improvement, not an estimate relative to the unknown failures. All deductions here are internal. Use [C055](pass-055.md)'s $Y,L,H,T,z,R_n$, and [A001](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ad0df4a4bb43b4c63f7525936d1bc6a43d4751e3/research/almost-all/pass-001.md)'s $\Theta,\Psi,C_z$. With $c_s$ the fixed stretched exponent in [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ad0df4a4bb43b4c63f7525936d1bc6a43d4751e3/research/almost-all/pass-011.md), put $\alpha=\min(1/4,c_s)$, so $\alpha>6b$. For some fixed $c>0$ we get
$$
 \#\{Y\le n<2Y:R_n=0\}\ll Y\exp(-c L^\alpha).
$$
There is no hypothetical-zero assumption. A failure on the full offset interval would be a member here, not conversely.

## Matched main and signed tests

Use precisely [Leng v5, §5 and Theorem 7](https://arxiv.org/pdf/2312.10772v5#page=32)'s quadratic model $M(x)=\Psi(x)(1-\chi(x)x^{\beta-1})$ with its possible conductor $w\le z$ and $\Psi$ on primes strictly below $z$; omit the character term if absent. Call it active in the **main term** if present with $1-\beta\le L^{-3/4}$. Otherwise put the main term $D_n=C_z(n)$. If active, adjoin the conductor primes to the sieving primes, writing $C_+(n)$ for the corresponding product. The only possible extra prime is $w=z$ when prime. Define
$$
 D_n=C_+(n)\mathbb E_{a\bmod w \ {\rm legal}}
 (1-\theta_n\chi(n+a))(1-\theta_n\chi(n+a^2)),\qquad \theta_n=n^{\beta-1}
$$
in this case. Legal means both forms are units modulo $w$. In all cases use the **unchanged** $M$ in
$$
 U_n=H^{-1}\sum_{k\le H}\Theta(n+k)M(n+k^2),\quad
 P_n=D_n-U_n,\qquad
 Q_n=H^{-1}\sum_{k\le H}\Theta(n+k)(M-\Lambda)(n+k^2).
$$
Here $P_n$ measures the actual linear-prime legal-cell shortfall; $Q_n$ measures quadratic replacement in the adverse direction with the real linear prime left in place.

## C2. Pay the AP shortfall through the whole conductor range

We claim
$$
 |P_n|\ll D_n/L+B_n,\quad B_n\ge0,\qquad Y^{-1}\sum_n B_n\ll\exp(-c_1L^{1/4}).
$$
Indeed use A011's primitive argument at level $D=\exp(L^{.23})$. [Khale's region](https://arxiv.org/pdf/2210.06457#page=1) still gives $1-\Re\rho\gg L^{-3/4}$ for height $10\le|\Im\rho|\le Y$, and $2D^2U\le Y^{.51}\max(1,UH/Y)$ on each height block $U$. At low heights the classical strip and Page uniqueness at $D$ leave at most one offending primitive conductor. If active, that character already occupies the Page strip and its zero is removed. If inactive, any offender with $1-\Re\rho<c_0L^{-3/4}$ for suitably small $c_0$ has conductor $q_0>z$ (otherwise the level-$z$ choice would be active); omit multiples of $q_0$ for now.

With $E^*$ as in A011 (correction only when active), its proof **before** adding back omitted moduli therefore gives
$$
 (YH)^{-1}\sum_n\sum_{d\le D}^{\rm kept} 2^{\omega(d)}E^*(n;d)\ll\exp(-c_2 L^{1/4}).
$$
Specifically the primitive normalized squared error is $\ll\exp(-c_3 L^{1/4})$ from $2-3(.51)>0$ and the surviving strip. Character orthogonality and restoring the divisor weights by Cauchy only change the fixed constant in the exponent. If any moduli were omitted, the inactive case has **no** class multiplier $w$, and trivially $E^*\ll HL/d$ gives for each individual row
$$
 H^{-1}\sum_{d\le D:q_0\mid d}2^{\omega(d)}E^*(n;d)
 \ll L^{O(1)}q_0^{-1/2}
$$
by [A009](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ad0df4a4bb43b4c63f7525936d1bc6a43d4751e3/research/almost-all/pass-009.md)'s divisor estimate. That cost is $o(D_n/L)$ even after normalization.

Use both adjacent Bonferroni depths near $L^{.12}$ in A009's legal cells, sieving primes away from the active conductor. All moduli are at most $\exp(O(L^{.22})+O(L^{.1}))<D$. The kept errors, summed over at most $w\le z$ legal residues if active and multiplied by $O(\log z)$, give $B_n$ up to absolute constants. The factorial tail $L^{O(1)}\exp(-c_4L^{.12}\log L)$ is negligible even relative to $D_n$ by the floor below. Both freezes of the nonnegative factors are relative $1+O(1/L)$ as in A009. If inactive the omitted quadratic character term is pointwise $O(L^{O(1)}\exp(-L^{1/4}))$ on the normalized row. In the active boundary case, inserting $w=z$ in the quadratic sieve costs $O(L^{1.1}(1/z+1/H))$ pointwise by at most two residue roots and the change in normalization. This too is $o(D_n/L)$. Thus $P_n>D_n/4$ can occur on at most $O(Y\exp(-c_5 L^{1/4}))$ inputs using the uniform floor $D_n\gg L^{-.1}z^{-1/2}$.

## C1. Actual quadratic loss and the zero-set count

By [MTW v3, Proposition 3.1](https://arxiv.org/pdf/2405.12190v3#page=6) with the sign of $Q_n$ as the starting weight, A001's normalization and Leng's corrected estimate give
$$
 Y^{-1}\sum_n |Q_n|\ll \exp(-c_6L^{c_s}).
$$
There is no endpoint sieve modification or discarded correction inside this estimate. On $R_n=0$, the remaining $\Theta\Lambda$ row has only quadratic proper powers. Squares have $(p-k)(p+k)=n$, hence at most $\tau(n)\ll Y^{1/3}$ choices. Higher powers have at most $O(Y^{1/3}L)$ base-exponent choices, each with at most one positive $k$. Thus for every such input
$$
 P_n+Q_n=D_n-O(L^3Y^{-1/6}).
$$
In particular if $P_n\le D_n/4$ then $Q_n\ge(3/4-o(1))D_n$, regardless of how sparse the actual zero set is.

For the floor, C055's sign proof applies to every active $w$ including the adjoined endpoint. Outside $A_w=1$ (or if inactive) $D_n\gg L^{-.1}$. On $A_w=1$,
$$
 w/(w,24)\mid n,\quad D_n=C_+(n)(1-\theta_n)\gg L^{-.1}w^{-1/2}
$$
by the effective class-number lower and $\log^2(2w)\ll L^{.2}$. The sign argument there uses a sufficiently large odd prime of $w$; bounded conductors cannot remain active as $Y$ tends to infinity. This proves the uniform floor used above.

For $P_n\le D_n/4$, Markov now pays for the ordinary rows. On the suppressed rows bound the number of failures simultaneously by the number of allowed multiples and by their quadratic-loss cost:
$$
 \ll Y\min(w^{-1},L^{.1}\sqrt{w}\exp(-c_6L^{c_s}))
 \ll Y\exp(-c_7L^{c_s}).
$$
The last inequality uses the geometric mean with exponents $1/3,2/3$. Adding the AP exceptions proves the claim. This improves the absolute allowance for **zero** short-pair counts in C055, not the size bound for its differently defined low-count set. No uniform AP or quadratic estimate on all actual failures follows. Joint C1/C2 check.
