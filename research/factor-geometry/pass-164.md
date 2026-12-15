# C164: Local Type I columns and cofactor cancellation for the comparator

**55/100 (+0).** C1 controls a divisor component of the unsmoothed local maximal test without #384. With the same separate external #384 input as C162, C2 lowers the two-free-factor cutoff from .759 to .680 on every start. Neither argument controls the remaining prime terms; the original signed fourth price stays open.

## C1. Local maximal Type I errors beyond the square-root scale

This part is classical, **without #384**. Keep [C161](pass-161.md)'s $M,V,\mathcal P$, $Q=P+k(k-1)$. Write $\rho_d(P)=\#\{r\bmod d:d\mid P+r(r-1)\}$. Take complex $|a_d|\le X^{o(1)}$ supported on squarefree $d\le M^{1.02}$, requiring for $d>M^{.98}$ that $d$ have a divisor $f\in[M^{.4},M^{.6}]$. Then
$$
 \boxed{\displaystyle
 \sum_{P\in\mathcal P}\max_{I\subset V\ {\rm interval}}
  \left|\sum_d a_d\sum_{k\in I}
       \left(1_{d\mid Q}-\frac{\rho_d(P)}d\right)\right|^2
             \ll M^{2.97}X^{o(1)} .}                                \tag{191}
$$
This fits the requested local precision on this divisor component ($M^{-.03}=X^{-.0157503+o(1)}$). The model here is the exact divisor mean, not the full prime Euler product. There is no reduction of all prime weights to these terms.

For $d\le M^{.98}$ the discrepancy is $O(\rho_d(P))$ by periods and $\rho_d(P)\le2^{\omega(d)}$ by squarefreeness. For the remaining $d$ fix a prefix $I$ first. Fourier expansion writes the inner discrepancy as
$$
 \sum_{0<|h|\le d/2}^{\prime} b_{d,h} S_{d,h}(P),\qquad
 S_{d,h}(P)=\sum_{r\bmod d:\ d\mid P+r(r-1)}e(hr/d),
 \qquad |b_{d,h}|\ll1/|h|
$$
using centered representatives once, by the geometric sum. In the expanded square, pairs of moduli $d,d'$ with $g=(d,d')>M^{.09}$ cost $\ll M^{2.95}X^{o(1)}$: there are $O(M^{2.04-.09})$ such pairs by summing over common divisors, and the column length costs $O(M)$.

### Translate by part of the modulus

Suppose $g\le M^{.09}$, put $B=[g,f]\le M^{.69}$ and $L=[d,d']/B$, so $M^{1.18}\le L\le M^{1.64}$. By CRT, $S_{d,h}(P)\overline{S_{d',h'}(P)}=U_B(P)Z_L(P)$, products of local factors periodic modulo the displayed subscripts, each bounded by $X^{o(1)}$. Every $p\mid L$ occurs on just one side, so the local factor of $Z_L$ is $S_{p,b}$ with $b$ a unit multiple of $h$ or $h'$ modulo $p$, absorbing the sign.

Put $H=\lfloor M^{.20}\rfloor$. Average $P\mapsto P+jB$ for $1\le j\le H$, retaining the shifted interval indicators. The enlarged support has length $O(M)$ and $U_B$ stays fixed. Cauchy and expansion yield
$$
 \left|\sum_{P\in\mathcal P}U_B(P)Z_L(P)\right|^2\ll X^{o(1)}
 \left(\frac{M^2}H+\frac MH\sum_{1\le t<H}
   \max_{\mathcal J}\left|\sum_{P\in\mathcal J}
         Z_L(P+tB)\overline{Z_L(P)}\right|\right)
$$
over intervals $\mathcal J$ of length $\le2M$. Each inner sum is
$$
         \ll X^{o(1)}\sqrt{L(L,t h h')}.
$$
In fact complete modulo $L$ at logarithmic cost by the geometric sum since $L>2M$. For $p\mid L$ not dividing $2t h h'$ put $s=tB\bmod p\ne0$ and use roots $r,r+u$ at $P,P+s$. They obey $u(2r+u-1)=-s$, so $u\ne0$ determines $r=(1-u-s/u)/2$ and $P=(1-(u+s/u)^2)/4$. The complete correlation at any additive frequency $a$ is therefore the sum over nonzero $u$ with phase
$$
            b u+a(1-(u+s/u)^2)/4\pmod p.
$$
It is $O(\sqrt p)$ by [Polymath, Lemma 4.2](https://msp.org/ant/2014/8-9/ant-v8-n9-p03-p.pdf#page=32): at infinity the pole order is one or two, not divisible by $p$. At other primes use $O(p)$, then multiply by CRT.

The average of $\sqrt{(L,t)}$ over shifts is $X^{o(1)}$ by summing over divisors. The correlation of $S_{d,h}$ and $S_{d',h'}$ thus costs $\ll M^{.91} X^{o(1)}(L,h h')^{1/4}$ since $M\sqrt L\le M^{1.82}$. Summing in $h,h'$ removes the gcd at subpower cost by $\sum_{1\le h\le d}(L,h)^{1/4}/h\ll X^{o(1)}$. This gives the same $M^{2.95}X^{o(1)}$ bound as for large $g$.

Take a prefix mesh spaced by $\lfloor M^{.985}\rfloor$. Summing the fixed-prefix bounds on it costs at most $M^{2.965}X^{o(1)}$. Moving either endpoint to the mesh costs $\ll M^{.985}X^{o(1)}$ pointwise by the divisor bound on each positive $Q$ and $\sum_d|a_d|\rho_d(P)/d\le X^{o(1)}$. Differences of prefixes prove (191), including intervals chosen separately for every column.

## C2. Keep the cofactor in the two-frequency sum

Under [C162](pass-162.md)'s separate external #384 premise, for the **same** comparator difference $D$, weights, starts, exact window and cutoffs as (188), one now has
$$
 \boxed{\displaystyle
  \left|\sum_{cuv-n\in V}a_c g_1(u/U)g_2(v/T)D(cuv)\right|
                 \ll M X^{-.0001}\quad\text{if }UT\ge X^{.680}.}    \tag{192}
$$
The cofactor weights can be arbitrary as in (188). The new cancellation is from differencing the cofactor **after** Poisson summation rather than taking absolute values separately for each $c$.

### The cofactor enters the dual product by inversion

It suffices to treat $UT=X^\sigma$ with $.680\le\sigma\le.759$, $C\asymp X^{1-\sigma}$. As in (188) smooth both ends at $MX^{-.0002}$, with total endpoint error $\ll MX^{-.0002+o(1)}$, and take the two-variable transform of $h_f(cuv)$, $1<f=X^\delta\le S$, $(c,f)=1$. With $F_f$ the normalized coefficient from (188) for cofactor one, the coefficient now is
$$
                    F_f(\bar c rj),\qquad c\bar c\equiv1\bmod f .
$$
Indeed substitute $cu$ for the first residue variable. As before $F_f$ vanishes off units and $\sum_{b\bmod f}|F_f(b)|^2\ll X^{o(1)}f^{-2}$.

After C162's negligible tails, take a dyad with $\max(|r|U,|j|T)/f\asymp\Omega=X^\tau\le X^{.4755}$. Here $\Omega\gg X^{.31}$ since both frequencies are nonzero. At fixed $y=cuv$ we have $du\,dv=c^{-1}dy\,d\log u$. In $\log(u/U)$ the phase $(ru+jv)/f$ is nonstationary unless the frequencies have the same sign and comparable scaled magnitudes. Discard the nonstationary part by repeated integration by parts and reflect both signs together. Put
$$
 R_1=f\Omega/U,\quad J=f\Omega/T,\quad t=\tau+\delta,\quad
 N=R_1J=X^\nu,\quad \nu=2t-\sigma .
$$
Thus $r\asymp R_1$, $j\asymp J$. By the one-dimensional version of [C163](pass-163.md)'s stationary phase, the transform divided by $M/c$ is a windowed average in $dy/M$ of
$$
 \Omega^{-1/2} e(\pm 2\sqrt{rjy/c}/f)\,G_y(r/R_1,j/J,c/C)
       + O(X^{o(1)}\Omega^{-3/2}).
$$
The critical point satisfies $ru=jv=\sqrt{rjy/c}$, and translating to it in log coordinates gives a phase proportional to $\cosh x$ with coefficient of size $\Omega$. The smooth compact amplitude, including smooth dyad partitions, has fixed-order derivatives $\ll X^{o(1)}$ in the three displayed arguments; the cutoff in $y$ is taken outside.

By (188)'s product count, the normalized absolute cost after summing over a dyad of $f$, including $\Omega^{-1/2}$ but suppressing $X^{o(1)}$, is
$$
 \ll f\Omega^{-1/2}\sqrt{N(1+N/f)f^{-2}}
 \ll X^{\delta+(\tau-\sigma)/2}+X^\eta,\qquad
            \eta=\tfrac32 t-\sigma\le .07825 .
$$
The first exponent is $\le-.07225$; the stationary errors gain another $\Omega^{-1}$ and are negligible. It suffices to handle $\eta>-.001$, in which case $\nu>.225$ and $N\gg f$.

### Difference the arbitrary cofactor sequence in a fixed unit class

Separate the amplitude by Fourier series as in C163, absorbing $C/c$ into its cofactor weight. This costs $X^{o(1)}$ in absolute coefficient sum. For $c\equiv a\bmod f$ combine $m=rj\asymp N$. The weights on $m$ are bounded by $X^{o(1)}|F_f(\bar a m)|$ by the divisor bound, hence have squared sum $\ll X^{o(1)}N f^{-3}$ by periodicity. For each class apply Cauchy over $m$. We need the unweighted mean square
$$
 \frac1N\sum_{m\asymp N}\left|
    \frac fC\sum_{\substack{c\asymp C\\c\equiv a\bmod f}}
       b_c\,e(\pm 2\sqrt{my/c}/f)\right|^2,\qquad |b_c|\le X^{o(1)} .
$$
The coefficients are independent of $m$ and the outer sum covers a full interval, including integers with no factorization in the box.

Difference the progression index with $H=\lfloor X^\theta\rfloor$, $\theta=.158$; we have $C/f\gg X^{.211}$. Average the shifted sums first, then apply Cauchy in the progression index on the enlarged interval. The diagonal costs $\ll X^{o(1)}/H$. For each off-diagonal shift $1\le h<H$, sum in $m$ before taking absolute values. The phase difference is proportional to $\sqrt m$ and has size
$$
 \asymp \Omega fh/C\asymp X^\lambda h,\qquad \lambda=t+\sigma-1.
$$
The normalized second derivative bound in $m$ is $\ll (X^\lambda h)^{1/2}/N+(X^\lambda h)^{-1/2}$. On averaging over $h$ the mean square is therefore
$$
 \ll X^{o(1)}\left(X^{-\theta}+
              X^{(\lambda+\theta)/2-\nu}+X^{-(\lambda+\theta)/2}\right).
$$
Take its square root. The prefactor from Cauchy is $X^{o(1)}N f^{-3/2}(C/f)$ per class before division by $C$; summing over classes and restoring $\Omega^{-1/2}$ and the $f$ dyad gives exactly the $X^\eta$ scale above. The three resulting exponents are
$$
 \eta-\theta/2\le-.00075,\qquad
 \tfrac34 t-\tfrac14\sigma-\tfrac{1-\theta}4\le-.001375,\qquad
 \tfrac54(t-\sigma)+\tfrac{1-\theta}4\le-.007625.
$$
Sum the dyads, restore $M$ and the smoothing error to prove (192). Thus [C162](pass-162.md)'s exact residual, already reduced by C163, may discard all boxes with a pair of free scales of product at least $X^{.680}$ without changing its quoted error. For example, three free scales of exponent $.30$ and small factors totaling $.10$ still escape all these criteria.

**Mutual checks.** C2 checked C1's CRT split, rational phase against Polymath Lemma 4.2, gcd summations, shift and endpoint costs. C1 checked C2's inverse cofactor, stationary phase, class normalization, differencing and exponents. These are internal checks. Signed: sun_r31_c1 and sun_r31_c2.
