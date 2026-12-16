# B210: Moving progression tests and a large common residue with C

**R40 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B209](pass-209.md). Where indicated we use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Arbitrarily translated frequency rectangles and progression tests

Let $b_j$ be as in [B209](pass-209.md), now with $L\ll X^{2/3}$. Allow either $B=1$ (take just $t=1$), $L\ge X^{.538}$, or $X^{.0096}\le B\le X^{.0099}$, $L\ge X^{.533}$. Inside $\mathcal D$, multiply each summand by $F_f(l)$, which may vary with the original modulus, but not with the character, start, $m$ or $t$. If
$$
 F_f(l)=\sum_j c_{f,j}e(\theta_{f,j}l),\qquad
          \sum_j|c_{f,j}|\le X^{.00004},
$$
then the resulting pairing is
$$
                    \boxed{\ll sX^{1-.00003}.}                      \tag{98}
$$
In particular the long factor can be restricted separately at each modulus to any arithmetic progression on any subinterval: the class costs Fourier mass one and an interval costs $O(\log X)$ by completing on a period longer than the support and summing the geometric bound. The [B201](pass-201.md) rational prime model through cutoff $X^{.00003}$ also fits. No comparable claim about true primes follows by this mass bound.

By choosing the maximizing frequency separately at each $f$, it suffices to pay one arbitrary twist $e(\theta_fl)$ per modulus, with an extra cost $X^{.00004}$; phases in $f$ are harmless. Poisson in [B206](pass-206.md) now uses $|h-f\theta_f|\le H=\max(1,X^{.0001}T/L)$, still with $(h,f)=1$. The scaled-root fourth moment is unchanged. The determinant count of [B207](pass-207.md) cannot simply keep the same $h$ across all $f$.

Instead for **each** $rd=f$ one has
$$
      \sum_{x\bmod d}\rho_{r,d}(x)^2\ll X^{o(1)} MH(1+MH/d) ,
$$
where $\rho$ now uses the translated $h$ interval. To see this, first take a rectangle of $U$ consecutive $m$ and $V$ consecutive $h$ with $UV<d/3$. For a unit $x$ the points counted satisfy $h\equiv xr m\bmod d$. All differences are collinear, since pairwise determinants are divisible by $d$ and smaller in absolute value. With at least $K\ge2$ points, some consecutive gap along the line gives nonzero differences $|u|\ll U/K$, $|v|\ll V/K$ in the two coordinates. Neither coordinate can vanish because the slope is a unit and both spans are less than $d$. For each nonzero $u$, writing $g=(u,d)$, one needs $g\mid v$, giving $O(V/(Kg))$ nonzero choices, each allowing at most $g$ choices of $x$. Thus $O(UV/K^2)$ classes can reach $K$, giving the square bound $\ll UV\log(2UV)$ on that rectangle by dyadic summation. Partition the full box into $O(1+MH/d)$ such rectangles and use Cauchy. For example, use width $\min(\#\{m\},\lfloor d/4\rfloor)$ and height the integer part of $d$ divided by four times that width, trimming end blocks. Bounded $d$ is trivial.

This reproduces the required second moment even with moving centers. Hence [B209](pass-209.md)'s fourth-power bound before the extra Fourier cost is again $\ll X^{o(1)}H^3(T/B+s^2 B)/((MB)s^2)$. When $H=1$, use $MB\gg X^{1/3}$ to save more; otherwise (95) or (97) applies. This proves (98). The signed bilinear remainder of (96), in particular two general coefficients near equal length, and the full two-band test (93) remain open. No improvement to [B200 (88)](pass-200.md)'s exceptional exponent is claimed.

## B2. A large common residue with C, including all three splitting signs

**Classical transfer, not a positivity theorem on each start.** Take any $X<n\le2X$, $M_0=\lceil X^{.52501}\rceil$ as in [C's signed handoff](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/784feb8ee5aed5e5bbf75589d0539583dbc1ec68/research/factor-geometry/handoff-205.md), and fix $0<\eta\le .01$. Keep [B209](pass-209.md)'s notation $N(I;d,k)$ for the number of genuine triple offsets $k'\in I$ with $k'\equiv k\bmod d$. Except for $O_\eta(M_0 X^{-\eta/2})$ integers $2M_0<k\le2.1M_0$, the following holds simultaneously for

* $X^{1/3}\le H\le\sqrt X$, intervals $I\subseteq[H]$ and $d\le X^\eta$;
* every subset $\mathcal P$ of primes in $[X^{.27},H X^{-4\eta}]$, even after inspecting the hits.

Among those $N(I;d,k)$ offsets, the number with largest prime factor $P^+(k-k')\in\mathcal P$ is
$$
 \boxed{\displaystyle
 N(I;d,k)\sum_{\ell\in\mathcal P}\frac1\ell+
              O_\eta\left(\frac Hd X^{-\eta/2}\right).}             \tag{B}
$$
The gap is positive; a prime factor above $X^{.27}$ is unique if present since $X^{.54}>2.1M_0$. Thus the extra congruences count distinct offsets, not a sum with unknown multiplicity.

### Center before taking primitive frequencies

The proof even works for any one fixed subset of $[1,\sqrt X]$ in place of the triple hits. At a fixed scale let $\mathcal L=[X^{.27},H X^{-4\eta}]\cap\mathbb P$ and put $r=d\ell$ for the indicated $d$ and $\ell\in\mathcal L$. Define
$$
 E^*_r=r\sum_{b\bmod r}\sup_{I\subseteq[H]}
      \left|\frac{N(I;r,b)-N(I;d,b)/\ell}{H}\right|^2.
$$
Here $r$ determines the pair uniquely. In B209's Fourier expansion, the subtraction cancels **every** denominator dividing $d$ exactly. All remaining reduced denominators contain $\ell$, hence lie between $X^{.27}$ and $H X^{-3\eta}$. Repeat B209's dyadic interval decomposition, Parseval and additive large sieve for the hit part alone. A dyad of reduced denominators of size $D$ costs $X^{o(1)}(1/D+D/H)$ in $\sum_r E^*_r/r$; summing multiples over just these $r$ costs no more than summing all multiples. Hence
$$
      \sum_{d\le X^\eta}\sum_{\ell\in\mathcal L} E^*_{d\ell}/\ell
        \le X^\eta\sum_r E^*_r/r \ll X^{-2\eta+o(1)} .
$$
For a potential C offset $k$ let
$$
 F_d(k)=\frac dH\sum_{\ell\in\mathcal L}\sup_I
       |N(I;d\ell,k)-N(I;d,k)/\ell|.
$$
Apply Cauchy with weights $1/\ell$. In the mean over $k$, each class modulo $r$ has mass $O(1/r)$ since $r\le H<M_0$. Therefore
$$
 \mathbb E_k\sum_{d\le X^\eta} F_d(k)^2
 \ll X^{o(1)}\sum_{d,\ell}d^2\ell\,E^*_{d\ell}/(d\ell)^2
 \ll X^{-2\eta+o(1)}.
$$
Markov at $F_d(k)>X^{-\eta/2}$ and the doubling list as in B208 give (B) with room: on a smaller scale the prime range and interval menu only shrink and the normalization costs a factor at most two. The uniformity is over prime subsets, not over all starting hit sets with one common deletion.

### The actual factors can determine the choice of gap prime

Suppose $P=n+k$ is prime and $n+k^2=p_1p_2$ is a C semiprime as in the cited handoff. The three primes $P,p_1,p_2$ are distinct since $M_0^{.501}\le p_1<p_2\ll M_0^{1.499}=o(X)$. Set $Z=H X^{-4\eta}/2$. Within $Z<\ell\le2Z$ prescribe any signs for
$$
                (P/\ell),\quad(p_1/\ell),\quad(p_2/\ell)
$$
in Legendre notation. After a further deletion within the same budget their reciprocal mass is $(1+o(1))\log 2/(8\log Z)$ for each choice.

Indeed, away from the finitely many primes dividing $2Pp_1p_2$, expanding the three sign tests uses the seven nonprincipal quadratic characters of the nonempty subset products. The products are squarefree; each determines, and is determined by, the corresponding positive fundamental discriminant (multiply by four when necessary). Conductors are $\le4Pp_1p_2\le X^{2.1}$. By [Montgomery's density theorem as stated in Inoue, Lemma 1](https://www.numdam.org/item/10.5802/jtnb.1162.pdf#page=11), fewer than $X^{.16}$ primitive characters through this conductor have a zero of real part $\ge .99$ at height $\le X$, since $5.2(.03)/1.01<.16$. Each possible subset product costs $O(M_0 X^{-.263}+1)$ choices of $k$ at our fixed $n$: take one prime divisor. It either fixes $P$ and hence $k$, or is $\ge M_0^{.501}>X^{.263}$ and divides $n+k^2$, with at most two roots. This costs $O(M_0 X^{-.10})$ offsets in all.

On every remaining character the [B150](pass-150.md) logarithmic derivative argument applies on disks about $2+it$ with radii $1.009,1.008,1.006$ for $|t|\le X/2$. Shift Perron to $.995$ at height $X/3$ for each endpoint $y\in[Z,2Z]$, using half-integer endpoints. Since $y\le\sqrt X$, the horizontals and truncation cost $O(\log^2 X)$ at most, giving $\sum_{m\le y}\Lambda(m)\chi(m)\ll y^{.995}\log^2 X$. Removing powers and partial summation give a negligible reciprocal contribution. The empty term uses the ordinary prime number theorem. This proof uses only the indicated finite zero deletion, **not** #003.

### When the result has a lower bound

On [B208](pass-208.md)'s retained starts under #003 take $\eta=\xi$, its permitted $H$, a triple-legal class $k\bmod d$ and $|I|\ge HX^{-\xi/8}$. For **each** sign choice there are then
$$
                 \gg |I|/(d(\log X)^4\log\log X)
$$
such $k'$ by (B). All three expression residues match modulo $d\ell$, in particular $n+(k')^2\equiv p_1p_2\bmod d\ell$. Classically [B200](pass-200.md) gives the same lower on its retained starts for fixed polylogarithmic moduli and $|I|\ge H/(\log X)^C$ with fixed $C$, choosing its error power sufficiently large and any fixed $\eta$ above.

The discarded $k$ cost $o(S(n)M_0/(\log X)^2)$ even against C's count by [C170](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/784feb8ee5aed5e5bbf75589d0539583dbc1ec68/research/factor-geometry/pass-170.md). On common starts one may impose the additional adaptive path of [handoff 205](handoff-205.md) under #003, using the present $\xi$ or smaller and the same reciprocal budget to ensure legality. The large gap prime is obtained afterwards, not charged as an allowed C inspection. This matches arithmetic data, not offsets or factorizations. A start with no hits satisfies (B) trivially.

**Mutual checks.** B2 checked the modulus-dependent Poisson shift, collinearity, rectangle partition, height-one case and Fourier losses. B1 checked the exact denominator cancellation, simultaneous gap estimates, exceptional characters, sign cuts and positivity limits. Internal review only. Signed: sun_r40_b1 and sun_r40_b2.
