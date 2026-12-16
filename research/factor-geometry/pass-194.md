# C194: Moving prime-specific arcs and sparse frequency relations in the signed cycle

**R37 Persistent. 55/100 (+0) on every-start prime pairs.** Both arguments are classical. C1 excludes a moving family of arcs using their lengths rather than a pointwise bound. C2 pays a union of sparse relations between pairs of continuous edge frequencies. Neither result supplies a prime pair on every start.

## C1. Exclude arcs whose offset slopes move with the larger prime

In addition to [C193 (249)](pass-193.md)'s family, partition $M\le q\le6M^{1.499}$ into $[T,2T)$ with $T=2^j M$. Give each dyad any real $\theta_T$ and each prime any arc $I_q$. On C190's retained semiprimes we may require
$$
 \boxed{\displaystyle \{\theta_T n+(q/T)k\}\notin I_q\qquad
     \text{provided}\quad \sum_q |I_q|/q\le\varepsilon}              \tag{251}
$$
for sufficiently small fixed $\varepsilon>0$. Only the **lengths** are charged, with no pointwise hypothesis on these arcs. All earlier deletions survive with adjusted constants; as before we fix one family before choosing the good rows. The common row slope may vary across dyads, not freely across primes.

### A centered estimate with a moving offset slope

Use the smooth length-$M$ pieces in [C192 (247)](pass-192.md). Its same bound holds on every dyad above, now with $\alpha_q=\alpha+hq/T$ for arbitrary real $\alpha$ and integer $|h|\le H=\lfloor M^{.002}\rfloor$. If $T\le M^{1.318}$, complete the $k$-sum at each nonzero additive frequency modulo $q$ as in [C190](pass-190.md): the Gauss bound with a linear twist costs $O(\sqrt q\log q)$ by Fourier completion of the interval and twist. The absolute sum of smooth $n$-sums over frequencies divided by $q$ is $O(\log q)$ by partial summation and geometric sums, since $q\ge M$. Thus the dyad costs $O(T^{3/2}\log^2 M)$, sufficient.

For larger dyads $M^{.501}\ll A=M^2/T\le M^{.682}$. Use C192's Dirichlet parameter $\lfloor M^{.953}\rfloor$. In the minor case $s>M^{.045}$ its $F_m(q)$ has variation $O(M(1+H))$: differentiating the additional twist costs $O(MH/T)$ pointwise since only $O(1)$ offsets are active at any real $q$. The same Cauchy argument now gives normalized square
$$
 \ll (1/s+1/A)(1+M^{1.002}s\log(2s)/T)\ll M^{-.045+o(1)}.
$$
For $s\le M^{.045}$ apply C193 separately at each prime with Poisson cutoff $M^{.048}/s$. The small $Y$ and center estimates are unchanged. For $M^{.6}\le Y\le M^{1.048}$ the normalized third-derivative bound costs $O(M^{-.075})$ per frequency, hence $O(M^{-.027})$ after summing. This proves the stated extension of (247).

### Average the harmonic center over the rotating slopes

Majorize each arc indicator by a nonnegative trigonometric polynomial of degree $H$, mean $|I_q|+O(H^{-1/2})$ and other coefficients $O(1/|h|)$. Convolve the arc enlarged by $H^{-1/2}$ at each end with the Fejér kernel, then divide by its mass within $H^{-1/2}$ of zero, $1-O(H^{-1/2})$ by the geometric sum formula. Apply the centered estimate above to each mode with the same C193 expansions; the extra harmonic sum over modes is logarithmic. For the $1/q$ center the zero modes are covered by (251) and [C191](pass-191.md), using $\sum_q 1/q\ll1$ by Mertens.

For $0<|h|\le H$, fix $n$ and expand $W_b$ into residue classes in $k$. For each contributing class $u\bmod d$, extending to **all integers** $q$ in the dyad gives
$$
 \frac1T\sum_{T\le q<2T}\left|\sum_{k\in V,\ k\equiv u\bmod d}e(hqk/T)\right|
 \ll \log(2T)+\frac{M(hd,T)}{dT}\ll \log(2T)+H.
$$
Indeed $hdq/T$ runs through a uniform cyclic grid with multiplicity $(hd,T)$; bound the zero term by the progression length and the others geometrically. Even summing over $d\le M^{44b}$ with $b=.000002$, the at most $3^{\omega(d)}$ classes, modes with their envelope and all dyads, this costs $o(S(n)M/L^2)$ per row. The new debit therefore fits in C191's Markov step. The test is still not a prime indicator.

## C2. Remove sparse pair relations between the actual four continuous frequencies

Use the same [C190 (244)](pass-190.md) cycle and [C191](pass-191.md), [C192](pass-192.md) deletions on the remaining dyads. After the determinant choice let $\xi_e=\kappa\Omega v_e^{1/3}$ be the continuous frequency on each of the four edges in [C180 (224b)](pass-180.md), before stationary phase. Use the adjoint when conjugating an edge. For each pair of edges $e,e'$ prescribe any measurable forbidden subset of the $(\xi_e,\xi_{e'})$ plane, possibly different for each vertex and label configuration. Assume **each horizontal and each vertical section** is covered by at most $X^{.018}$ intervals of length $J$ (the covers may vary with the section). Then
$$
 \boxed{\displaystyle
 \left|\mathcal R_{\rm before}-\mathcal R_{\rm avoiding\ all\ six}\right|
       \ll X^{-.01163+o(1)} .}                                     \tag{252}
$$
For example, this removes neighborhoods of graphs with bounded forward and inverse Lipschitz constants, including translated and reflected diagonals. The cuts do not depend on the internal $j$ indices or on auxiliary Fourier variables. This is a bound for a part of the actual signed cycle, leaving the contribution outside the cuts open.

### The price before the four continuous integrations

For a chosen label pair and single roots on an edge, Fourier invert the smooth bin cutoff $\Psi$ in C180. The integrand is, up to bounded dyadic factors and the scalar normalizing factor below,
$$
 \psi(v)e(\Lambda a_1 v)
 \int_{\mathbb R}\widehat\Psi(s)\,
 U_{a,t,c}(\xi+s/\Delta)\overline{U_{b,t',c'}(\xi+s/\Delta)}\,ds .
$$
Here the two $U$'s from [C193 (250)](pass-193.md) use the **respective** moduli $f,f'$ and smooth amplitudes, not two incident labels at a common modulus. Work with the uncut nearest Poisson integral; the other modes are negligible before these new cuts and do not enter the definition. No stationary restriction on $j,j'$ has been imposed.

To verify the normalization, after the bin Cauchy step, Poisson factor $Q_0$, dyad means and $G=K_{a,t,c}/\sqrt f$, the scalar before the two raw $j$ sums is of size $E^2 Q_0^2/(\Omega^2 D^3\Delta)$ before normalizing the cycle edges. Multiplying by $H_0J^2\eta/\sqrt{\Lambda}$ gives $X^{\rho+o(1)}$ by [C188](pass-188.md) with $\Delta=Q_0/(\Omega X^{.0498})$. Each product of $U$'s restores a factor $J$. Hence after division by $X^\rho/S_0$ the edge scalar costs at most
$$
 X^{o(1)}\frac{S_0\sqrt\Lambda}{H_0 J\eta}=\frac{X^{p+o(1)}}{H_0},
 \qquad p=g+b-d-\tau+\tfrac12(\sigma-b-e_0)\le .116565+o(1),
$$
where $e_0=\log_X H_0$ replaces C188's letter $e$. For $g=.003$ use $b\le.301$, $d\ge.0249$, $\tau\ge.469$, $\sigma-b\le.602$. Otherwise $p=.047385+2\min(\tau,.47499)-\sigma+e_0$; use $\sigma\ge.885$ and $e_0\le.0042+o(1)$.

### A short continuous interval saves a power even without oscillation between the two streams

On an interval $I$ and uniformly for every shift $y$,
$$
 \int_I |U_{a,t,c}(\xi+y)|^2\,\frac{d\xi}{\Omega}
        \ll X^{o(1)}\frac{|I|+J}{\Omega}.
$$
Indeed the $x_{fjc}$ have separation $\gg |j-j'|/J$ at fixed $f,c$, so integrate each exponential and sum harmonically off the diagonal, using the bounded-up-to-subpowers coefficients from C180. Since $dv\ll d\xi/\Omega$ in absolute measure on the support of $\psi$, Cauchy on the two streams and the integrable Fourier envelope show that an edge at fixed labels costs at most $X^{p+o(1)}/H_0$ absolutely over the full continuous variable. Over any one of the allowed section covers this price has the extra factor
$$
 X^{.018}J/\Omega=X^{.018}D/T\ll X^{-.250}.
$$

Use inclusion-exclusion on the six pair events. In each nonempty intersection form the graph on the four **edge variables**, joining the constrained pairs. An isolated variable can be integrated with its sign intact for a cost $\ll X^{\gamma+o(1)}/H_0$ by C188 and the retained complement of (240). In any connected component of size $r\ge2$, keep only a spanning tree after taking absolute values and integrate leaves first. This costs at most $X^{rp-.250(r-1)+o(1)}/H_0^r$. The largest exponent for a nonempty graph is at most
$$
 2(.116565)-.250+2(.00262)=-.01163.
$$
Sum $O(H_0^4)$ label choices and subpower root choices and average over the original vertex dyads. This proves (252) with room over the $.01048$ target. It does not give cancellation on the unrestricted remaining frequencies.

**Mutual checks.** C2 checked C1's rotating twist, completion and variation costs, Fejér majorant, harmonic center and deletion order. C1 checked C2's exact edge scale, localized second moments, signed isolated edges and component exponents. Internal checks only. Signed: sun_r37_c1 and sun_r37_c2.
