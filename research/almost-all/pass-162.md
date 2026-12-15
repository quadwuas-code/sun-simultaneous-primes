# A162: Stationary ordinary waves and signed packets in the short cofactor test

## A1. Square-root cancellation at the ordinary conductor

Retain [A160](pass-160.md)'s fixed ordinary primitive character, $q=cr$, $r$ squarefree and coprime to $c$, $c=u d_1$, $r=r'd_2$, and $H=u r'$ the active rational Gaussian conductor. For the actual numerator vector of scalar $a_q$, with neither #003 nor #384, improve A160 (1a) to
$$
 \boxed{\displaystyle \|b_q\|_\infty\ll Y^{o(1)}|a_q|\,u^{-1/2}(r')^{-1}d_1^{-1}d_2^{-3/2},\quad
 \|b_q\|_2\ll Y^{o(1)}|a_q|d_1^{-1}d_2^{-3/2}.} \tag{1}
$$
This uses the **ordinary character shape** rather than merely primitive additive support. Locally at $p^j\Vert c$ the inverse normalized vector evaluated at $y=P(z)=x+r_0^2$, $z=x+ir_0$, is, up to phase, $\sqrt{p^j/\varphi(p^j)}\,\chi(y)$ for a primitive ordinary character (Gauss identity; allow conjugation). We prove an $O((j+1)p^{-j/2})$ probability-mean bound against any Gaussian character $\psi(z)$ on the units, extending the ordinary character by zero. Level one follows from [A143 (1a)](pass-143.md)'s prime proof. Its inactive estimate, the same Parseval argument and [A157 (1a)](pass-157.md) on the Ramanujan primes then give (1) by CRT.

### Stationarity in two coordinates

For $j\ge2$ put $m=\lfloor j/2\rfloor$. Average over shifts of both coordinates by multiples of $p^{j-m}$. On $1+p^{j-m}v$ the two characters have additive parameters $\mathcal L(a+ib)=Aa+Bb$ and $C$ modulo $p^m$, with $C$ a unit by primitivity. Thus we need the linear form $D=\mathcal L(dz/z)+C\,dy/y$ zero modulo $p^m$, on units $z,y$. In the basis $dz=z,iz$ the equations are
$$
 A+C(1+r_0^2/y)=0,\qquad B+C(2x-1)r_0/y=0.
$$
At any level $l$ with $C$ a unit, these prescribe first $\alpha=r_0^2/y$, then $2(1-\alpha)r_0-r_0/y$. For fixed $r_0$, at most $(r_0,p^l)$ values of $y$ remain since $r_0/y$ is prescribed. Thus there are at most $(l+1)p^l$ stationary classes modulo $p^l$ by summing the gcd. At $l=m$ this suffices for even $j$, and also for $p=2$ with a constant loss.

For odd $p$ and $j=2m+1$ average instead over shifts $p^m w$. The map $1+p^m v\mapsto v-p^m v^2/2\pmod {p^{m+1}}$ is an additive parametrization by direct multiplication and bijectivity. Use the resulting parameters $\mathcal L,C$ modulo $p^{m+1}$. The phase increment in turns is
$$
 (D[w]+p^m D'[w,w]/2)/p^{m+1},
$$
where $D'$ is the symmetric derivative of the displayed rational one-form. This follows by inserting both multiplicative ratios, including the quadratic increment in $y$.

Averaging higher digits forces $D=0\bmod p^m$. If $D'$ has positive rank modulo $p$, the remaining two-variable quadratic mean gains at least $p^{-1/2}$ by diagonalization. If rank zero, we need $D=0\bmod p^{m+1}$, and then **all** $p^2$ first lifts of that class are stationary modulo $p^{m+1}$ by the vanishing derivative. The count at $l=m+1$ leaves at most $(m+2)p^{m-1}$ such classes modulo $p^m$. After division by $\gg p^{2m}$ this proves the asserted saving.

### Simultaneous additive flatness

Strip the common inactive mask at $d_1d_2$ by vertex compression for fixed divisors. Call the conductor-$H$ component on the active plane $J_q$, zero off its units, including the inactive scalar factors. Its probability-normalized additive coefficients satisfy
$$
 |\widehat J_q(h)|\ll Y^{o(1)}|a_q|\,d_1^{-1}d_2^{-3/2}/H,\qquad (h_1,h_2,H)=1 \text{ on the support}. \tag{1a}
$$
Indeed before the unit cut at each active $p^j$ the $x$ transform selects one primitive frequency with coefficient $1/\sqrt{\varphi(p^j)}$ in modulus. The remaining normalized quadratic sum in $r_0$ is $\le\sqrt{2/p^j}$ by squaring and differencing, also for a Ramanujan prime. The unit cut has bounded additive Fourier $\ell^1$ cost by [A152](pass-152.md). At level one subtract the inactive constant on the units, of size $O(1/p)$ or smaller. At higher levels no subtraction is needed by A143. Multiply by CRT and apply [A146](pass-146.md)'s support argument. No incomplete-grid bound follows from the local estimates alone.

## A2. Signed packets and the remaining frequency range for the actual short averages

Use the separate #384 premise, $D,M,K,h$ and all physical restrictions in [A161 (2)](pass-161.md). Put
$$
 J=X^{.625+\epsilon},\quad B=Kh,\quad
 0<\delta<.005,\quad R=B X^{-\delta},\qquad
 P_0=X^{.030-\epsilon+2\delta}.
$$
Choose complex weights $\lambda_s$ at integer shifts $|s|\le J$ with $\sum_s|\lambda_s|\le1$ and $\sum_{s\in U}|\lambda_s|\le 1/P_0$ in **every** interval $U$ of length $R$. Then
$$
 \boxed{\displaystyle
   \frac1N\sum_{n\in\mathcal N}\left|\sum_s\lambda_sD(n+s)\right|^2
             \ll X^{-\delta+o(1)}.}                                      \tag{2}
$$
For example, this permits arbitrary signs on $\lceil P_0\rceil$ translates separated by $R+1$, with equal absolute weights summing to one. The weights may depend on the data but not on the start within a packet average. Use the defining formula at translated starts, including near the shell endpoints.

### Freeze on the original rows, then work on a finite cycle

Partition $\mathcal N$ into intervals of lengths between $J/2$ and $2J$, up to rounding. For each interval embed it in the middle of $Q=\lceil 8J\rceil$ consecutive integers, viewed as a cycle; none of the tested translates wraps. Both $D$ and $M$ are $O(X^{o(1)})$ there, by the divisor bound and $G\ll L$. A161's freezing proof gives the same $O(X^{-.012+o(1)})$ normalized squared difference on the full cycle. This also bounds the squared difference after convolution by triangle in normalized $\ell^2$. With Fourier coefficients $\widehat M(j)=Q^{-1}\sum_n M(n)e(-jn/Q)$, $|j|\le Q/2$ using a single representative per class, we have
$$
 \sup_{|j|\le Q/(5K)}|\widehat M(j)|
                 \ll X^{-.125-\epsilon+o(1)}.
$$
Indeed in A161 use a single interval of length $Q$: $Q^2/(K X)\ll X^{-.07+2\epsilon}$ controls the variation and $X/Q\gg K$ gives the same translated geometric row bound. All these arguments need only $n\asymp X$.

For integers $0\le t\le R$, moving $n$ by $t$ changes $M$ off the wrap by at most $O(X^{o(1)}(1+t/K)/h)$ by the two endpoints of the cofactor average. A proportion $O(R/Q)$ of wraps costs negligibly. Thus for $T=\lceil 2Q/R\rceil$,
$$
                \sum_{|j|>T}|\widehat M(j)|^2\ll X^{-2\delta+o(1)}.
$$
Use Parseval on these differences and average over $t$: the mean of $|e(jt/Q)-1|^2$ is bounded below by an absolute positive constant in this range by the geometric formula. We have $T<Q/(5K)$ eventually.

### Shift mass, not the number of prescribed translates

Write $V(j)=\sum_s\lambda_s e(js/Q)$. Then
$$
 \sum_{|j|\le T}|V(j)|^2\ll T\log Q/P_0.
$$
Indeed after expansion each inner geometric sum costs $\ll\min(T,Q/|s-s'|)$ with the diagonal interpreted by $T$. For each fixed $s$, group $s'$ into intervals of length $R$ on both sides; each has mass at most $1/P_0$, and the remaining sum is harmonic. Here $|s-s'|\le2J<Q/2$. Using $|V|\le1$ on the tail gives the normalized squared convolution bound
$$
 X^{o(1)}\left(X^{-.012}+X^{-2\delta}
             +X^{-.25-2\epsilon} T/P_0\right)\ll X^{-\delta+o(1)}
$$
because $T\asymp X^{.28+\epsilon+\delta}$. This proves (2) after restriction and summation over the partition.

For the **unaveraged** cycle the same arguments pay every subset of at most $X^{.25+2\epsilon-\delta}$ Fourier modes, and every mode outside $[-T,T]$ collectively. In particular only
$$
            X^{.25+2\epsilon-\delta}/3<|j|\le T
$$
can remain after deleting the low modes, up to a power-saving error in normalized square. No bound of the requested size for that middle range, nor for a single translate, is asserted.

**Mutual checks.** A2 checked the two stationary equations, local higher lifts, rank-zero count, additive normalizations and conductor support. A1 checked the physical scales, cyclic embedding, shifted mean, high-mode energy and packet exponents. Signed: sun_r31_a1 and sun_r31_a2.

**Milestone 50/100 (+0).** A1 improves the local character bounds, not the full band. A2 pays dispersed packets, not individual starts.
