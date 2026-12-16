# A221: A compact smoothing law and zero-incidence separation

## A1. A classical compact smoothing law increases the three spacings

Keep [A220 (1)](pass-220.md)'s conditional test, exact match, moving strip and both original floors. In the remaining opposed four-entry case, the [A215 (1)](pass-215.md) lower follows unless
$$
 \boxed{U,V>280,\quad W-U>244,\quad U+V>860,\quad
           W>820,\quad W+V>1340.}                                   \tag{1}
$$
In fact $U>307$ when $s\le2$ and $U>303$ when $s\le6$. No zero hypothesis is invoked to derive these necessary conditions; the match itself is still hypothetical.

For $h>0$ take the normalized autocorrelation of $g(x)=\cos(\pi x/h)1_{|x|\le h/2}$. This is the characteristic function $\Phi(|v|/h)$ of a symmetric probability law, where
$$
 \Phi(x)=(1-x)\cos(\pi x)+\sin(\pi x)/\pi\quad(0\le x\le1),
 \qquad \Phi(x)=0\quad(x>1).
$$
Indeed multiply the cosines on the overlap, divide by $\int g^2=h/2$ and use Plancherel: with kernel $e^{iux}$ the density is $|\widehat g(u)|^2/(2\pi\int g^2)$. The nonnegative autocorrelation preserves the common Euler-coefficient sign in [A213 (1a)](pass-213.md). The discarded probability $|u|>\sqrt L$ tends to zero, enough by its $O_a(L)$ absolute Euler bound before scaling. The Laplace integral for each selected zero at distance $z$ from the chosen center becomes
$$
 K_h(d,z)=h\int_0^1 e^{-dhx}\cos(zhx)\Phi(x)\,dx.
$$
Take the same limits as A213. With $B=K_h(0,0)=4h/\pi^2$ and $c_0=\sqrt{1/2+.0015/B}$ the resulting budget is $\sum K_h\le .003+B c_0+o(1)$.

For $0\le |z|h\le3.4$, $K_h$ is decreasing in $d$ and $|z|$. In each derivative with sign reversed the integrand before damping has at most one sign change, positive then negative. Thus it suffices to prove positivity at $d=0$. With $v=h|z|$, use
$$
 \cos(vx)\ge 1-(vx)^2/2+(vx)^4/24-(vx)^6/720,
 \qquad \sin(vx)/v\ge x-v^2x^3/6.
$$
Both lower bounds decrease in $v$ up to $3.4$. Integrated against $x\Phi(x)$ at $3.4$ they exceed $.023$ and $.020$, respectively, using the limiting value at zero.

Center at the midpoint of the extreme frequencies. These are **excluded upper bounds** on spans for tuples in frequency order, with simultaneous upper bounds on their deficits:

| Deficits | Span | $h$ | Mass above | Budget below |
|---|---:|---:|---:|---:|
| 48,75 | 280 | .0143 | .008050 | .008049 |
| 48,50 | 307 | .0136 | .007849 | .007844 |
| 48,54 | 303 | .0137 | .007875 | .007873 |
| 75,75 | 244 | .0151 | .008290 | .008283 |
| 75,48,75 | 860 | .0074 | .006007 | .006000 |
| 75,75,75 | 820 | .0074 | .006002 | .006000 |
| 75,75,75,75 | 1340 | .0049 | .005234 | .005226 |

Use half the span for each extreme; for each interior entry subtract $280$ in the first triple and $244$ otherwise, by the pair rows. All $h|z|<3.4$. For reproduction replace each sine, cosine and exponential separately by its Maclaurin polynomial through degree $32$, use $3.141592653589793<\pi<3.141592653589794$, multiply polynomials and integrate $x^j$ as $1/(j+1)$. Individual Taylor errors are below $3.4^{33}/33!<10^{-18}$, and replacing $\pi$ by its lower endpoint changes the exact integrals by less than $10^{-13}$ by differentiation. Apply the pair rows with the best entry of deficit $D\le48$, and the last three rows to consecutive units of the remaining list. This proves (1), not an exhaustion of its interior.

## A2. Isolate the zero incidence frequency before averaging

Work classically with [A220 (2)](pass-220.md)'s shifted rows and arbitrary bounded prime marks. In [A218 (2b)](pass-218.md) keep its normalized thin count $N_q$ for $X^{-.00831}\le q\le1$, including the packet slope condition $|k+\alpha|\asymp P=UY/B$ from [A213](pass-213.md). Fix any one pair of modulation indices; all detector dyads $1\le J\le M$ are allowed. Uniformly in the window choices, for an absolute constant $C$ depending on fixed support constants,
$$
   \boxed{\displaystyle
   \int\big(N_q-Cq\delta J(P+H)/U\big)_+\,d\mu
                   \ll X^{-.02498}.}                               \tag{2}
$$
Here $\delta=W/U$, $W=HX^{.00001}$. The subtracted density is $\ll qX^{-.0008566\ldots+o(1)}$ since $P+H\ll UE$. This is a count, not the whole projected energy.

Apply A213's frozen-intercept Poisson argument at $\delta_*=q\delta$, $R=UX^{-.013}$ as justified in [A217](pass-217.md). Keep $n=0$ in that **incidence** sum; it is not the zero packet frequency or the zero detector harmonic. For each ratio cell, $|\theta-h_0|\ll1/H$ leaves $O(P(1+P/H))$ pairs of slopes. The zero term costs $O(R\delta_*J/P)$ per pair and prime block. Multiplying by $O(U/R)$ and the count normalization $H/U^2$ gives the pointwise density in (2), even for the maximizing intercept. Majorize all other terms in absolute value as in A213; this upper envelope is independent of that intercept.

For $1\le |n|\asymp Q\le P$ the aggregate count of $\|n\theta\|\le X^\nu/R$, $\nu=.00001$, over $n$, windows and slope pairs is $\ll X^{o(1)}TPQ$. Indeed use the **actual** nonzero $n$, not differences. Reduce its nearest numerator over $n$ to $d/a$ and put $|n|=ga$. There are $O(T)$ window pairs within $O(1/T)$ of $d/a$. In any such pair
$$
 |a(k'+\alpha')-d(k+\alpha)|\ll PX^\nu/(gR)=o(1),
$$
so the integer determinant is fixed if present. There are $O(P/a)$ index pairs since $a\ll Q\ll P$. Sum over $O(a)$ numerators, $g\ll Q/a$, $a\ll Q$. Each index pair meets only boundedly many ratio cells.

The integrated geometric weight in A213 is at most $X^{o(1)}(1+PTV^2/(Qx))/T$. Including the prime blocks, the Poisson prefactor, the count normalization and ratio mass, these dyads together cost
$$
  \ll X^{o(1)}(\delta_* P/U)(1+TV^2/x).
$$
For $|n|>P$ use A213's consecutive blocks of length $P$, at additional cost $\ll X^{o(1)}(\delta_*P/U)(X^\nu/\delta_*+TV^2/x)$. Since $P/U\ll X^{-.025+o(1)}$ and $\delta TV^2/x\ll X^{-.0011+o(1)}$, this proves (2). The large nonzero contribution allowed by charging the entire initial block at price $J$ has disappeared.

**Mutual checks.** A2 checked the compact smoothing law, monotonicity, pair and tuple margins. A1 checked the zero-incidence normalization, reduced ratio count and integrated dyadic prices. Internal checks only. Signed: sun_r43_a1 and sun_r43_a2.

**Milestone 50/100 (+0).** A1 narrows the conditional opposed region; A2 removes an overcharge in the adaptive projection argument. Neither proves simultaneous primes for every start.
