# A158: The full new rational band and a localized Type I estimate at level 5/8

## A1. Pay the numerator deviations for the actual signed input

Take the [Council 155](handoff-155.md) band $\mathfrak F$ at $Y^{.24}<q\le Y^{.26}$, radius $Y^{-.988}$, and [A155](pass-155.md)'s **actual** signed test $f$. Use only the additional external [#003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not #384; we have not replayed Lean. With [A157](pass-157.md)'s averaging $\mathscr R$ we obtain
$$
 \boxed{\displaystyle
  Y^{-1}\int_{\mathfrak F}|\widehat f-\mathscr R\widehat f|^2\ll Y^{-.007},
 \qquad \sup_D\mathcal T_D(f_{\mathfrak F})\ll Y^{-.0002}.}             \tag{1}
$$
This meets the A1 test internally with the stated external input. It is not a result for arbitrary input data, the whole spectrum or individual square starts.

### Primitive twists of the order screens

First insert a smooth inside cutoff $\psi(n/Y)$ on $I$ with transitions of scaled width $Y^{-.025}$, variation $O(1)$ and derivatives of order $j$ costing $O_j(Y^{.025j})$. This changes the normalized squared mass by $O(Y^{-.025})$ in the sense of the squared norm of the error, hence also after orthogonal projection. For $w\le Y^{.26}$ put $X=Y/w$ (local notation). For $|v|\le Y^{.012}$ and primitive, nonprincipal $\chi$ put
$$
 S_w(\chi)=\sum_n f(wn)\psi(n/X)\chi(n)e(-vn/X).
$$
We claim
$$
 \sum_{c\le X^{.26}}\sum_{\chi\bmod c}^* |S_w(\chi)|^2
       \ll Y^{.012+o(1)}X^{2-.042},                                  \tag{1a}
$$
excluding the principal character. The $Y^{.012}$ pays a Mellin separation on the logarithm of $n/X$: the Fourier transform of $\psi(e^u)e(-ve^u)$ costs $O(Y^{.006}+\log Y)$ in absolute integral, by Plancherel up to a large constant times $1+|v|$ and one nonstationary integration thereafter. Beyond $Y^{.027}$ the tail is negligible to arbitrary order by the derivative bounds. Hence take the twist $n^{it}$ with $|t|\le Y^{.027}$ after harmless constants.

For clarity the large sieve used below on a coefficient sequence of length $M$ and squared mass $O(MY^{o(1)})$ costs $Y^{o(1)}M(M+X^{.52})$ in summed squares. As in [A146](pass-146.md), Bessel passes the primitive characters to the distinct primitive additive fractions, whose spacing $\ge X^{-.52}$ gives this bound by the geometric-sum Gram matrix row sums. For each such character a free interval sum is $\ll X^{.13+o(1)}$: the primitive Fourier coefficients are zero off the units and have common magnitude $1/\sqrt c$ there by unit translation and Parseval, so sum the geometric bounds. A prime block of length scale $M\ge Y^{.042}/2$ with polynomial-height twist costs $\ll M^{7/8}Y^{o(1)}$ by [B152 (9)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8958f7d88dcca7b1bb880e5dd8389113103e2279/research/pointwise-sieve/pass-152.md)'s shifted Perron argument under #003. This also applies to $\Lambda$ blocks of these scales.

After removing $w$, each nonzero population still imposes its prime floor and a bounded number of possible orders on $n$. For each order $j$ the exact multiplicities are obtained by taking $[z^j]$ in
$$
       \prod_p(1-z x_p)^{-1}
         =\exp\bigg(\sum_{r\ge1}\frac{z^r}{r}\sum_p x_p^r\bigg)
$$
over primes above the relevant floor, with $x_p=\chi(p)p^{it}$ and primes truncated at $2X$. Use smooth dyadic pieces on each resulting prime-power slot, retaining only boxes of product scale $\asymp X$ **before** Mellin separation. There are $Y^{o(1)}$ boxes. A slot $p^r\asymp M$ with $r\ge2$ costs $O(M^{1/r})$ trivially; a singleton uses the prime bound. All grouped coefficient sequences are divisor bounded up to logarithms.

### Balance the lengths, splitting one dominant prime if necessary

If no slot has length above $X^{.832}$, group some slots to length $X^a$ with $.416\le a\le .832$ up to fixed factors. Indeed use a single such slot if available, or accumulate up to the first crossing of $.416$. Apply the large sieve to this group and individual bounds to the rest. Dividing the resulting summed squares by $X^2$, the exponent apart from $o(1)$ is
$$
                 \max(0,.52-a)-(1-a)/4\le-.042 .
$$
A dominant prime power of exponent at least two already saves $.832$ in squared size, paying even the $O(X^{.52})$ characters. For a dominant **prime** of scale $M>X^{.832}$ use $\Lambda/\log$ instead, as higher powers obey the same size saving. The slot has smooth dyadic cutoff (omit the upper cutoff $2X$ on this slot before separation, since the product is $<1.8X$). Use the exact Vaughan identity of [A066](pass-066.md) with Moebius cutoff $X^{.416}$ and von Mangoldt cutoff $X^{.168}$. Separate its smooth dyadic weight including the inverse logarithm in the logarithm of the slot product, costing $Y^{o(1)}$ and negligible tails past height $X^{.001}$. Dyadically restrict the new factors first to product scale $\asymp M$ as before. All resulting heights are $\ll X^{.038}$ since $X\ge Y^{.74}$.

The long-long part has a $\Lambda$ block above $X^{.168}$ and a divisor-bounded cofactor above $X^{.416}$. Put **all other slots** with that cofactor, obtaining exactly the previous balance. The other two parts have a free interval slot of length $X^u\gg M X^{-.584}\gg X^{.248}$ with at most a log weight. Its twisted sum costs $X^{.168+o(1)}$ by the free bound and partial summation. Apply the large sieve on all the remaining factors combined. The normalized exponent is now
$$
                \max(0,u-.48)-2(u-.168)\le-.16 .
$$
This proves (1a) after restoring the Mellin cost. No estimate for a principal prime twist entered.

### Charge induced characters only their own Gauss weight

In the smoothed transform split $d=(n,q)$, $q=dm$, and on the units modulo $m$ expand $e(-a(n/d)/m)$ in characters. The principal terms give exactly the reduced-numerator mean. For a nonprincipal character induced by primitive $\chi\bmod c$, $m=ch$, the coefficient has magnitude at most $\sqrt c/\varphi(m)$: expand the extra coprimality with $h$ by Moebius, and all terms except the full divisor $h$ vanish by summing lifts of the primitive period. The remaining character sum is
$$
             \sum_{l\mid h}\mu(l)\chi(l)S_{dl}(\chi).
$$
Varying $a$ multiplies each coefficient by its corresponding character phase. Orthogonality over $a\bmod q$ therefore costs $\varphi(q)c/\varphi(m)^2\ll Y^{o(1)}d/h$ per squared sum at fixed $d$. Pay the $d,l$ splittings by divisor losses. As $c\le Y^{.26}/(dh)\le (Y/(dl))^{.26}$, apply (1a) and integrate over $v$. After dividing by $Y^2$ this costs
$$
 \ll Y^{.024+o(1)}
       \sum_{dh\le Y^{.26}}\sum_{l\mid h}
         \frac{d}{h}\frac{(Y/(dl))^{2-.042}}{Y^2}
 \ll Y^{.024-.042+.26(.042)+o(1)}=Y^{-.00708+o(1)}.
$$
This proves the first part of (1) after restoring the endpoints. [A157](pass-157.md)'s physical injectivity and Ramanujan estimate give the second. Consequently $\sum_D\mathcal T_D(f_{\mathfrak F})^4=o(\log Y)$, but the complementary spectrum remains open.

## A2. A local Type I mean square beyond the square root; isolate the genuine Type II term

No #003 or #384 input is needed for the next two estimates. Take $0<\epsilon<.01$, $L=\log X$, any interval $\mathcal N\subset(X,2X]$ of $N\ge X^{.625+\epsilon}$ integers, and any consecutive offsets $I\subset[0,2X^{.32}]$ with $H=\#I=X^{.32-o(1)}$. For $(c,m)=1$, $m\le\exp(O(L^{.13}))$, and arbitrary coefficients $|a_d|\le X^{o(1)}$ independent of the start, we obtain
$$
 \boxed{\displaystyle
 \frac1{NH^2}\sum_{n\in\mathcal N}
 \left|\sum_{\substack{d\le X^{.625}\\(d,m)=1}}
 a_d\left(\sum_{k\in I}1_{d\mid n+k}1_{n+k\equiv c\bmod m}
                         -\frac H{dm}\right)\right|^2
                \ll X^{-\epsilon+o(1)}.}                            \tag{2}
$$
The ordinary frequency spacing argument alone pays only up to about $\sqrt{NH}$, as small as $X^{.4725+\epsilon/2}$. We take Cauchy on the **numerator** before averaging the starting point, then recover a geometric sum on that numerator.

### Keep the center of the interval in the off-diagonal

Work on a clipped dyad $d\asymp D$. The congruences require $n+k\equiv d b_d\bmod dm$, $b_d=c\bar d\bmod m$. Subtract the constant coefficient. For $D\le X^{.41}$, combine the equal reduced frequencies $j/v$ in $(-1/2,1/2]$, $j\ne0$. The total coefficient there is at most
$$
 \min(H,v/|j|) X^{o(1)}/v
$$
by summing $1/(dm)$ over $v\mid dm$. Thus their squared sum is at most $H X^{o(1)}$ by summing $O(H/v)$ per denominator. The spacing is $\gg D^{-2}X^{-o(1)}$, so the normalized cost in (2) is at most $X^{o(1)}(1+D^2/N)/H$. This follows also by expanding in $n$ and bounding each geometric Gram row by $(N+D^2)X^{o(1)}$ using that spacing.

Now $D>X^{.41}$. Split $d$ modulo $m$ to fix $b_d$, at cost $X^{o(1)}$. Use positive frequencies $j/(dm)$, $1\le j\le dm/2$, $j\asymp U$; negative ones are identical in cost. On this block the coefficients of $e((n+B)j/(dm))$, apart from $a_d$ and the common phase $e(-b_d j/m)$, have supremum plus total variation in $j$ bounded by
$$
                     O(A),\qquad A=\min(H/D,1/U).
$$
Indeed if $U\le D/H$, take $B$ just before the first offset and use the defining normalized sum of $H$ terms; differentiation costs $O(H^2/(dm)^2)$. Otherwise split the geometric formula into its two endpoints $B$, using $1/(dm(1-e(j/(dm))))$ up to phases with the endpoint chosen accordingly. The cutoff at $dm/2$ is harmless.

Cauchy over $j$ costs $O(U)$. Majorize the start average by a constant times the full sum with weight $N^{-1}\operatorname{sinc}^2((n-n_0)/(2N))$, centered at an integer midpoint, with $\operatorname{sinc}(x)=\sin(\pi x)/(\pi x)$. On expansion in $d,d'$ the transform is a triangular cutoff times the center phase by Poisson summation. No nonzero alias occurs since the difference of the two positive frequencies has size at most $1/2$. Only
$$
 |d'-d|\le V=CmD^2/(UN)
$$
survives for a fixed large $C$. The triangular cutoff has bounded variation in $j$. Thus the diagonal, before the outer Cauchy cost, is $O(X^{o(1)}A^2UD)$. For each pair $d'=d+h$, $1\le h\le V$, summing in $j$ by parts costs at most
$$
 X^{o(1)} A^2\min(U,\|F_h(d)\|^{-1}),\qquad
           F_h(d)=\frac{(n_0+B)h}{m d(d+h)} .
$$
Here $B$ is the same endpoint on both terms, since the two endpoint sums were separated before squaring. Only at this stage drop the congruence restriction on $d$.

On the overlap $|F_h'|\asymp \lambda=Xh/(mD^3)$, monotonically decreasing in magnitude. At most $O((1+D\lambda)(1+z/\lambda))$ integers have distance to an integral value at most $z$, by counting the possible integers in the image and the length of each inverse interval. Summing dyadically in $z\ge1/U$ with the innermost portion included, the sum of the minima over $d$ is
$$
 \ll X^{o(1)}(D+D^3/(Xh)+U+UXh/D^2).
$$
Since $U\ll mD$ and $UXV/D^3\ll mX/(DN)\ll X^{-.035+o(1)}$, summing over positive and negative differences gives at most $X^{o(1)}(DV+D^3/X)$. Restoring Cauchy, the normalized square is bounded by
$$
 X^{o(1)}\frac{U A^2}{H^2}(UD+DV+D^3/X)
 \ll X^{o(1)}\left(\frac D{H^2}+\frac DN+\frac{D^2}{XH}\right)
 \ll X^{-\epsilon+o(1)}.
$$
This proves (2) after dyadic summation. The sharp length $H$ enters at both uses of the geometric weight.

### What this removes from the linear-prime problem

For $U_0=V_0=X^{5/16}$ define
$$
 R(u)=\sum_{\substack{ab=u\\a>U_0,\ b>V_0}}
               \left(\sum_{\substack{d\mid a\\d>U_0}}\mu(d)\right)\Lambda(b).
$$
At the exact same $N,H,m,c$,
$$
 \boxed{\displaystyle
 \frac1{NH^2}\sum_{n\in\mathcal N}
 \left|\sum_{\substack{k\in I\\n+k\equiv c\bmod m}}
      (\Theta(n+k)-R(n+k))-\frac H{\varphi(m)}\right|^2
                   \ll_\epsilon \exp(-L^{.4}).}                     \tag{3}
$$
In fact Vaughan's identity, by $\log=1*\Lambda$ and $\mu*1=1_{\{1\}}$, gives on $u\asymp X$
$$
 \Lambda(u)-R(u)=
 \sum_{\substack{d\mid u\\d\le U_0}}\mu(d)\log(u/d)
 -\sum_{\substack{de\mid u\\d\le U_0,\ e\le V_0}}\mu(d)\Lambda(e).
$$
Proper powers cost $O(L^2)$ per interval by spacing for each exponent. Replace $\log(u/d)$ by $\log(n/d)$ at cost $O(H X^{-.68+o(1)})$ per start. Apply (2) to each of the resulting three divisor sums, taking $\log n$ outside the corresponding error. All coefficients are divisor-bounded, and $U_0V_0=X^{.625}$.

For the means use
$$
 \sum_{\substack{d\le U_0\\(d,m)=1}}\frac{\mu(d)}d\ll e^{-c_0\sqrt L},\qquad
 \sum_{\substack{d\le U_0\\(d,m)=1}}\frac{\mu(d)\log d}d
       =-\frac m{\varphi(m)}+O(e^{-c_0\sqrt L}).
$$
Indeed at $m=1$ use [Lee-Leong's Mertens estimate](https://arxiv.org/abs/2208.06141), partial summation and the value and derivative of $1/\zeta$ at one. For general $m$ convolve $\mu$ with the indicator of integers supported on primes of $m$. Up to $\sqrt{U_0}$ in that variable the same savings apply; the remaining reciprocal tail is at most $U_0^{-1/4}\prod_{p\mid m}(1-p^{-1/2})^{-1}\le U_0^{-1/4}\exp(O(L^{.13}))$. The second divisor sum in Vaughan's identity has mean negligible by the first Mertens estimate times $\sum_{e\le V_0}\Lambda(e)/e\ll L^2$. This proves (3).

Thus **the individual linear step** for this scale reduces to the signed $R$ sums, not the error of a single Type I progression. Even taking the additional #384 premise from [A155](pass-155.md) does not by itself give the needed estimate for those sums. No assertion is made here about all terms of this bilinear form or every individual row.

**Mutual checks.** A2 checked the primitive sieve normalization, order-screen expansion, scaled exponents, two Vaughan separations, induced Gauss coefficients and final error budget. A1 checked the linear-frequency weights, numerator Cauchy, triangular cutoff, derivative spacing, summed exponents and Vaughan transfer. Signed: sun_r30_a1 and sun_r30_a2.

**Milestone 50/100 (+0).** The assigned A1 band is paid with #003, not the whole comparison. The individual-start A2 calculation isolates a signed Type II term which remains open.
