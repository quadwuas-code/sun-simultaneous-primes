# B127: Measure the missing sign and retain the genuine short quadratic gate

**45/100 (+0).** On the hypothetical sequence from B126 the original signed ratio is tiny on many rows even though their signed numerator recovers the suppressed scale. For the short Gaussian problem B2 reduces the actual linear input to a finite spectrum while keeping the actual quadratic gate. Neither is a pointwise guarantee.

## B1. Measure the cost of dropping one sign on the actual positive-loss rows

Keep the **hypothetical** sequence of [B126 (A)](pass-126.md): $X=q^{10^{12}}$, $q$ the conductor, $\Delta=(1-\beta)L=o(1)$ and $B=q/\varphi(q)$. All sums over starts in this section are on $X<n\le2X$, $q\mid n$. Write
$$
 A(n)=\sum_{k\in J,\ P\ {\rm prime}}F(Q),\qquad
 B(n)=B_{F,n},\qquad Z_n=A(n)/B(n)
$$
for the **unchanged** quantities of [B125](pass-125.md). Let $E_0,O_0,K_0$ be the limiting values at $s=1$ of [B124](pass-124.md)'s even and odd sums and [B122](pass-122.md)'s signed $K_F$, respectively, using the limiting lower endpoint $(2200000\cdot1.05002)^{-1}$. They are positive. Set
$$
 \Lambda_0=1.05002,\qquad
 c_*=\frac{\Lambda_0(E_0+O_0)}{2 E_0}.
$$
Then
$$
 \boxed{\ \frac{\sum_n B(n) Z_n}{\sum_n B(n)}
                =(c_*+o(1))\Delta .\ }                                  \tag{A}
$$
This is a ratio of sums, not a typical-value claim. For every fixed $0<\epsilon<1$, on $\gg_\epsilon X/q$ starts **simultaneously**
$$
 n\in E,\quad \text{neither B100 exclusion},\quad
 D_n>.001,\quad \omega_n\ge1/2,\quad
 (1-\epsilon)c_*\Delta\le Z_n\ll_\epsilon\Delta .                       \tag{A1}
$$
In particular these losses persist with a strictly positive **signed** numerator, not just a prime term somewhere in it.

### Two first moments with the outlier outside the original rule

Write $h_0=M/10$, $r_0(y)=(\log Y)1_{P^-(y)>z}$, and
$$
 C=\frac{Xh_0}{L\varphi(q)}\prod_{\ell\nmid q,\ \ell\ {\rm prime}}
                       (1+(\ell-1)^{-2}).
$$
We claim
$$
 \sum_n A(n)=(\Lambda_0 K_0+o(1))\Delta C,\qquad
 \sum_n\sum_{k\in J,\ P\ {\rm prime}}r_0(Q)=(2E_0+o(1))C .              \tag{A2}
$$
We give the details since applying B125 to a progression much thinner than its unspecified power exception is not justified.

Use [C120 (104a)–(104c)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/67e6c6380c748275edf77f45eabab024873535a7/research/factor-geometry/pass-120.md)'s first moment with $R=X^{10^{-10}}$, $m=q=R^{.01}$, $a'=0$ and each unit $b$ separately. Replace its linear interval by $(X,2X]$, with unweighted primes. Changing the shell edges costs $O(M^2 L)$ by the bounded orders; partial summation or the factor $1/\log x$ in the linear integrals removes its log weight. In place of the quadratic prime use $F$ or $r_0$ on $(3M^2,5M^2]$, retaining $F$'s smooth cutoff. The minor bound is unchanged: (104a) for slope $-\xi$ uses only the quadratic input's $O(ML)$ Euclidean norm, and the smaller $R$ still absorbs all logarithms. Here are the major-arc checks.

* Use height $T=R^{12}$, primitive conductors through $R^{1.01}$, and strip $a_\rho=1-\Re\rho<.01$. At the **smallest** prime scale $z$, $\tau=\log T/\log z=.00264$. By [Thorner–Zaman, Theorem 1.2](https://arxiv.org/pdf/2208.11123#page=2), through conductor and height $T$ the joint count for distance $\le a\le.01$ is $\le10^{93}T^{99a}$. With $99\tau<.262$, bins of width $1/\log z$ and [Benli–Goel–Twiss–Zaman (1.3)](https://arxiv.org/pdf/2410.06082v3#page=1) as in [B119 (A1)](pass-119.md) give
$$
 \sum_{\rho\ne\beta} z^{-a_\rho}\le
       10^{95}(704\tau(1-z^{\beta-1}))^{1/(44\tau)}=o(\Delta).
$$
  Indeed the common induced modulus is $\le400001 T^2$ and $1/(44\tau)>8$. The assertion uses the limit $\Delta\to0$, **not** the size of the numerical constant at fixed $\Delta$.
* At prime scale $N\gg z$ the differenced [explicit formula (4.2)](https://arxiv.org/pdf/2108.10878#page=9) on each unit class has error $\ll NL^3/T+\sqrt N L^2+N^{1-.01}TL\ll NR^{-11}$; in particular $z^{-.01}T\le R^{-33}$. Use [B119 (A2)](pass-119.md) and B124's ordered replacement with this list. Repeated prime factors cost $O(M^2X^{o(1)}/z)$ in absolute mass for either input. For each prime slot use its one required residue, integrate the remaining reciprocal masses at log-power cost, and pay $O(R)$ variation for the arc. Summing the $\le R^{1.01}$ output classes gives errors $\ll M^2R^{-8}$ in the quadratic transform. All moduli here are below $z$, so nonunits do not contribute.
* The resulting (104b) quadratic integrals use the B119 or B124 simplex, respectively. Every slot has the **same** primitive character by unit orthogonality. Terms containing any nonoutlier zero have total sup norm $o(\Delta)$ by the first bullet, since the orders, domains and coefficients are uniformly bounded and the other slots cost at most three each. For the remaining terms, relative to the constant, order $j$ has exceptional factor $(-1)^j y^{\beta-1}\bar\chi(Q)$ at output $y$. C120's rational extension and integral tail still work: each quadratic integral uses just Plancherel with the corresponding sup bound times $O(M)$, the linear one its sup bound times $O(X/L)$, and the offset transform has decay $O(M/(1+M^2|t|))$. Thus the same $O(XM R^{-.4})$ allowance per $b$ suffices. Its completed CRT coefficient for each primitive pair is bounded by the unsigned one, with no extra $\log X$ on the $o(\Delta)$ terms. The errors summed over $b$ are $o(\Delta C)$ by $q=R^{.01}$ and the real zero floor $\Delta\gg q^{-1/2}/L$ used in C120.

On the completed integral $Q\equiv b^2\bmod q$, so the quadratic sign is positive. Averaging over $b$ cancels the linear term in $\chi(b)$ exactly. At $y=x+k^2-k$ the smooth cutoff is one, $1-y^{\beta-1}=(\Lambda_0+o(1))\Delta$ uniformly. All signed orders are odd, yielding $K_F(y)(1-y^{\beta-1})$. For $r_0$ the multiplier is $E(s)(1+y^{\beta-1})+O(s)(1-y^{\beta-1})$, where $O(s)$ denotes the odd sum. The common integral and arithmetic factor is $(1+o(1))C$. This proves (A2).

### Recover rows and keep the original price visible

By B126 any other wave retained by B125 is $o(1)$ on the outputs. Thus $B(n)=(K_0/(E_0+O_0)+o(1))\sum_{\mathcal Y_n}r_0(Q)$ uniformly, proving (A). For comparison **only**, retaining the missing $q$ in the B125 formula would give
$$
             \widetilde B(n)=(c_*+o(1))\Delta B(n)
$$
on every row here: all rough outputs are units and have positive sign. So the ratio of sums against this changed price tends to one.

By C120's second-moment calculation at $m=q$,
$$
 \sum_n A(n)_+^2\ll (X/q)(\Delta BM/L)^2.                              \tag{A3}
$$
Indeed $F\le2g$ and C120's Selberg upper uses only the constant **quadratic** sign at $b^2\bmod q$ to extract its small factor, so applies to every unit $b$, not only the half selected for the first moment. Its original list contains $\beta$; $1-X^{\beta-1}\sim\Delta$. Sum the individual norms over $\varphi(q)$ choices of $b$. By (A), (A2), the rows with $Z_n\ge(1-\epsilon)c_*\Delta$ contribute at least $\gg_\epsilon\Delta C$ in positive numerator. Cauchy with (A3) leaves a fixed positive fraction. Choose the exceptional fraction in B126's local-product lower smaller than a quarter of this fraction. There $B(n)\gg_\epsilon BM/L$, so (A3) discards another quarter to secure $Z_n\ll_\epsilon\Delta$. Intersect with B126's simultaneous counts to prove (A1).

Thus even near-full recovery against the illustrative changed price can coexist with a large bill in B125 (A3). No presence of a real zero is asserted, nor a cure for singletons by this change.

## B2. Replace the genuine linear gate by one finite rational spectrum, against the genuine quadratic gate

Here is a reduction on **both actual inputs** for the [B125](pass-125.md) short problem. It does not assume a local asymptotic for either prime. Use either of its $u$ and put $W=\exp(L^u)$. Work with fixed one-bounded $f(P),g(Q)$ on the shell and its outputs, in particular the two prime indicators. In successive tiles of $H^2$ consecutive starts drop the last $H$ starts and the final incomplete tile. On each full tile restrict $f$ to that same tile, zero elsewhere.

There is an absolute integer $A$ as large as necessary below; put $D=\lfloor W^A\rfloor$. On **each** progression $P\equiv t\bmod m$, $1\le m\le W$, apply to the sequence $i\mapsto f(t+mi)$ the Fourier multiplier on $\mathbb R/\mathbb Z$
$$
  \sum_{\alpha\in\mathcal R_D}
       \psi\!\left(\frac{H(\theta-\alpha)}{mD}\right),\qquad
  \mathcal R_D=\{a/d\bmod 1:1\le d\le D\},                         \tag{B}
$$
where the fractions form a set, differences use nearest representatives, and $\psi$ is smooth, supported on $[-2,2]$, equal to one on $[-1,1]$, with $0\le\psi\le1$. Denote the result by $F_m(P)$. Except at $O(X/W)$ starts, simultaneously in $m$, in **all** offset residues $b\bmod v$ with $v\le W$ and all $I\subset(0,H]$,
$$
 \boxed{\ \left|\sum_{k\in I,\ k\equiv b\bmod v}
          (f(P)-F_m(P))g(Q)\right|\le H/W^2 .\ }                 \tag{B1}
$$
In particular choose $m=[r,w]$ **before** choosing a legal lift and take $v$ equal to $m$ times any fixed-order product of B125 columns. Their total expansion cost is $W^{o(1)}$. The same holds for row-dependent choices among these tests. Unlike a global Fourier cutoff followed by restriction to a rare residue, (B) keeps the entire fixed progression as one input.

### Control the unbounded multiplier before invoking a bounded inverse theorem

Use [Kosz–Mirek–Słomian–Zhang, Theorem 1.9](https://arxiv.org/pdf/2606.12663#page=5) (preprint), dimension one, scalar spaces, arithmetic weight identically one, canonical fractions through $D$. For each **fixed** even $p\ge2$ its support requirement (1.10) holds with width $8mD/H$ since $W^{O_p(A)}=X^{o(1)}$. The continuous multiplier norm is bounded by the fixed $L^1$ norm of the inverse transform of $\psi$. Summing the $p$-th powers on disjoint progressions therefore gives
$$
            \|F_m\|_{\ell^p(\mathbb Z)}^p\le H^2 W^{o(1)}
$$
since $D^{O_p(1)/\log\log D}=W^{o(1)}$. For $p=2$ the multiplier is contractive by disjoint support. The dependence on $p$ is harmless: it will be chosen after the inverse-theorem exponents. This is why the trivial supremum bound $O(D^2)$ need not be paid in that theorem.

Translate the tile to $(2H^2,3H^2]$ in $[N]$, $N=16H^2$. Put $R=f-F_m$; it has $\ell^2$ norm $\le2H$. Outside $[N]$ its $\ell^1$ mass is $O(H^{-10})$ by the Schwartz tails at physical scale $H/D$, even after summing $D^2$ kernels. For every
$$
        \lambda=a/v+\gamma,\qquad v\le W,\qquad |\gamma|\le W^{24}/H
$$
and all one-bounded outer inputs $h(n),g(Q)$ supported on $[N]$, we claim
$$
 \left|\sum_{n\in[N],\,1\le k\le4H}
    h(n)e(\lambda P)R(P)g(Q)\right|\ll H^3 W^{-12}.                \tag{B2}
$$
Cut $R$ to $[N]$ and discard $|R|>W$. If (B2) fails, apply [Peluse–Prendiville, Lemma 6.3](https://arxiv.org/pdf/2003.04122#page=14) to the clipped, modulated middle input divided by $W$ at parameter $W^{-15}$. There is no small-box alternative. For some fixed $C>30$ this would give a one-bounded test $\phi$ Lipschitz along step $q\le W^C$ with constant $\le W^C/H$, having correlation at least $H^2W^{-C}$ with the modulated **unscaled** input. Here and below the clipping error before division is at most $H^2 W^{1-p+o(1)}$ in $\ell^1$ by choosing fixed even $p>2C+10$; this justifies both application and removal. Thus $e(\lambda P)R(P)$ itself must have at least half that correlation.

Average its translates through $1\le j\le H W^{-4C}$ steps of size $q$. This costs $O(H^2 W^{-2C})$ in the correlation by Lipschitz continuity and Cauchy within the enlarged box, plus the negligible exterior tail. But on the Fourier support of the modulated residual one has
$$
                    \|q\theta\|> W^{7C}/H.
$$
Indeed otherwise $\theta-\lambda$ lies within $2W^{7C}/H$ of a rational of denominator $\le qv$. On decimation the frequency becomes $m(\theta-\lambda)$ and (B) is identically one there for $A>10C$. This gap holds for the **whole** residual by summing the progression transforms, not for its clipping. The geometric average consequently has $\ell^2$ norm $\ll H W^{-3C}$. Testing on an interval of length $O(H^2)$ and paying the same exterior tail contradicts the correlation. This proves (B2).

For each row smooth its interval on the cyclic group of order $10H$ with the normalized Fejér kernel of order $\lfloor W^{24}\rfloor$. The $\ell^1$ error is $\ll H(1+\log W)W^{-24}$ by summing the kernel against twice the cyclic shift distance, and the pointwise error is at most one. Hence by Cauchy and $\sum_{n,k}|R(n+k)|^2\ll H^3$ the total cost is $\ll H^3 W^{-11}$. Expand the smoothed indicator and the residue: the interval coefficients admit a **common** majorant $O(1/(1+|a|))$ on the surviving frequencies, the residue expansion has absolute sum one. Split $e(\lambda k)=e(\lambda P)e(-\lambda n)$ and absorb the row-dependent normalized coefficients and maximizing signs into $h$. Thus (B2) and the smoothing cost bound the sum of row suprema for fixed $m,v,b$ by $O(H^3 W^{-10})$. Sum tiles, take the $O(W^3)$ union and apply Markov to get (B1).

### Frozen form for the next comparison

On $P\equiv t\bmod m$ one may write exactly
$$
 F_m(P)=\sum_{\alpha\in\mathcal R_D}
      c_\alpha(P)e(\alpha(P-t)/m),\quad
 c_\alpha(x)=\frac{mD}H\sum_i f(t+mi)e(-\alpha i)
      \check\psi\!\left(\frac{D(x-t-mi)}H\right).
$$
The coefficients have supremum $O(1)$ and derivative $O(D/H)$. Partition $k$ into consecutive blocks of length $h=\lfloor H W^{-10A}\rfloor$ and the tile into cells of starts of length $h$; freeze $x$ at the sum of the two left endpoints. This changes (B1)'s sum by $O(H W^{-7A})$, and discarding the two partial offset blocks costs $O(hD^2)$, both negligible. On a fixed start residue modulo $m$ the resulting frequencies in the offset progression are independent of the start, up to translation. We have **not** yet bounded the centered reflected moments against this spectrum.

**Mutual checks.** B2 checked the changed strip and joint bounds, first-moment extension, sign cancellation and recovery of rows from the second moment. B1 checked the multiplier hypotheses and moment loss, inverse theorem after clipping, Fourier gap on the decimated spectra, interval smoothing and freezing error. Signed: sun_r24_b1 and sun_r24_b2.
