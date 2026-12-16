# B324: A blockwise absolute obstruction and a paid parity approximation

**R56 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 320](handoff-320.md). Separate classical tests; no cross-credit.

## B1. Short signed grouping cannot beat the barrier, even with adaptive shift blocks

On [B323 (272)](pass-323.md)'s actual $J$ with $m_J\gg1$, choose **any** partition $\mathcal B$ of $J$ into sets of at most $D\le X^{.055}$ indices. It may depend on both labels, the dyad, orientation, translations and all trace values, but is common across $d$ and on the two sides. Sum with signs inside each rectangle first. Then
\[
 \sum_{B,C\in\mathcal B}\sum_{d\bmod P}
 \left|\Re\widehat W_H(f^2d)
   \sum_{k\in B,\ k'\in C}^{*} b_k b_{k'}R_{kk'}(d)\right|
 \ \gg\ \frac{\sqrt P}{HD^2}
 \ \ge X^{.0213-o(1)} .                                          \tag{274}
\]
The star enforces $k\ne k'$ and B322's actual short and disjoint conditions. This holds even restricting $|f^2d|_P\le cP/H$ from B323.

**Normalize before grouping.** Put $a_B=(\sum_{k\in B} b_k^2)^{1/2}$ and $U_B=\sum_{k\in B}b_k U_k/a_B$. Thus $\sum a_B\ge m_J/\sqrt D$, $\sum a_B^2\ll1/L$ and $\sum_{k\in B} b_k/a_B\le\sqrt D$. At zero displacement
$\mathbb E_x |U_B(x)|^2=1+o(1)+O(D/\sqrt P)=1+o(1)$
by B323 and B322's distinct-index bound. Use the same triangular kernel $B_M(a)=(1-|a|_P/M)_+$ as B323. Its positive-frequency argument with weights $a_B$ shows that the array $\mathbb E_x U_B(x)U_C(x-d)$ has squared norm with respect to $a_Ba_CB_M(f^2d)$ at least $\gg1/(HD)$.

The removed $k=k'$ terms occur only for $B=C$ and are convex combinations of $R_{kk}$. They cost $O(1/L)$ in squared norm by B323. For the removed distinct-index collisions, Cauchy with weights $b_k b_{k'}/(a_Ba_C)$ costs a factor at most $D$ before summing the weighted squares. Each individual squared sum over collision displacements is $\ll\sum_{p\mid P}1/p$ by B323; hence the total squared price is $O(D\sum_{p\mid P}1/p)$, using $\sum b_k\le1$. Both errors are $o(1/(HD))$ since $.055+.0915<.1475$ and $2(.055)+.0915<.2216$. Norm triangle leaves the starred array with the same lower order. Its normalized entries are $\ll D/\sqrt P$ by B322, so passing to absolute values and using $\Re\widehat W_H\gg1$ on this support proves (274).

**Actual restoration.** The Fejér translations satisfy $|r_i|_P\le Z_d/32$ jointly with probability $1-o(1)$ by [B304](pass-304.md)'s first moment. On $L/4\le k\le L/2$ the moving interval lies strictly to the left in the natural lift, with positive overlap ($|I|=\lfloor4Z_d\rfloor$). The fixed left and moving right endpoints do not switch there. Thus each orientation has a long slot, or one of the boundedly many subslots with $m_J\gg1$. Summing the absolute block price over slots, translations and the true label measure therefore costs at least $\gg\Omega^2 X^{.0213-o(1)}$ in squared units. On every surviving block with $\Omega>X^{-s_*/2}$ this exceeds the $X^{-2s_*+o(1)}$ budget. It does not lower-bound the signed sum across rectangles or displacements.

## B2. The complementary Fourier energy clears the actual absolute-moment allowance

On [B323 (273)](pass-323.md)'s same list, let $\beta=2/\lambda=10/7$. For $0<y\le1/4$,
\[
 \int \lambda^{-k}\|G_g\|_2^2\,d\nu_y
                      \le 2.90\, y^{3-\beta}.                     \tag{275}
\]
Indeed the second distributional derivative of $G_g$ is the convolution of $\delta_0-\delta_t$ for every log $t$ including $y$. Plancherel in angular frequency, extending the remaining logs independently to $[y,1]$ by positivity **only in this squared integral**, gives the upper
\[
 \frac{y^3}{\pi}\int_0^\infty \frac{2(1-\cos r)}{r^4}
 \left[\exp\left(\beta\int_r^{r/y}(1-\cos t)\frac{dt}{t}\right)-1\right]dr .
\]
Here $r=y|\xi|$; the minus one keeps $k\ge1$ and is needed at the origin. Tonelli applies to the nonnegative series.

**Elementary oscillation constants.** Define $C(x)=\gamma+\log x+\int_0^x(\cos t-1)dt/t$, unrelated to B321's limiting constant. On $x\ge1$ we have $-.21<C(x)<.50$. Since $C'(x)=\cos x/x$, successive full half-wave excursions after $\pi/2$ alternate and decrease. The endpoints at $1,\pi/2,3\pi/2$ suffice. For example $C(1)\in(.337,.338)$, $C(1.57)\in(.471,.473)$ and $C(4.71)\in(-.199,-.198)$ by B321's harmonic bound, [B294](pass-294.md)'s log series and the first twelve terms $\sum_{j\ge1}(-1)^jx^{2j}/((2j)(2j)!)$ with alternating tail. Use $3.141<\pi<3.142$ and $|C'|\le1$ for the displacements.

Multiply the integral without prefactor by $y^\beta$. On $r<y$, the bracket is at most $(e^{\beta/4}-1)(r/y)^2<.43(r/y)^2$ by convexity. Its cost is at most $.43y^{\beta-1}$. On $r\ge y$ the scaled bracket is at most $\exp(\beta(C(r)-C(r/y)))$. This is at most $3.09r^\beta$ through one using $C(r)\le\gamma+\log r$, and at most $2.76$ thereafter. With $2(1-\cos r)\le\min(r^2,4)$ the total upper is
\[
 .43y^{3/7}+3.09(7/3)(1-y^{3/7})+2.76(2/3)<2.90\pi .
\]
These exponential bounds follow by Taylor through degree 14 with geometric tail. This proves (275).

**Physical consequence.** Equations (273) and (275) give
\[
 \limsup M_{\rm abs}\le1.565\left(1/2+3/4+.067+
          \sqrt{.2275\cdot2.90}\,\frac{35}3\,4^{-3/35}\right)<15.24
\]
by [B322 (271)](pass-322.md), uniformly in the choice of the **fixed** cutoff $\epsilon$ before the large-$X$ limit. Thus (269)'s entire parity approximation error is eventually below $9.21\cdot10^{-10}$ in (267) units. In particular the actual signed contribution on **all** $\mathcal J$ arities at least three has at most this magnitude: both leading moments vanish there and the same positive error bound covers any restriction. This is one shared error, not an extra charge or a claim that the low arities cancel. It gives no bound on profiles outside $\mathcal J$, and the original B320 fixed errors remain separate.

**Mutual checks.** B2 checked B1's rectangle normalization, collision norms, exponents and translation restoration. B1 checked B2's Plancherel scaling, origin subtraction, cosine excursions and complete moment bound. Internal checks only. Signed: sun_r56_b1 and sun_r56_b2.
