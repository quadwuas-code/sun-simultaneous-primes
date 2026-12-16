# C202: Arithmetic control on every dyad and an angular gain for all roots

**R39 Persistent. 55/100 (+0) on every-start prime pairs.** Both arguments are classical. C1 meets Council 200's larger-prime class test, including separate bands. C2 recovers the full bulk saving in the complete root energy by averaging which shifts can cause a cubic degeneracy. Neither proves a prime pair for every input.

## C1. Local form symmetry on the remaining dyads

Keep [C201 (265)](pass-201.md), now on **all** the dyads. For $T<M^{1.020}$ insert a multiplier
$$
   H(d,n)=2^{\omega_{\rm ar}((d,n)_{\rm odd})}
             \begin{cases}1&d\text{ odd},\\4&d\text{ even}\end{cases}
$$
on the **whole** summand in (265), where $\omega_{\rm ar}$ counts distinct prime factors. In particular $H=1$ on Council 200's assigned odd moduli coprime to the row, and zero deletions are permitted on any other dyad. This meets the requested test by taking identical intervals on every band: the interval penalty is even smaller by $R$. It does not eliminate semiprimes.

Indeed, on the remaining dyads, for any $X<n\le 2X$, unit $h\bmod d$, band $B_g$ and cell $I$ of length $M/R$, we claim
$$
 \boxed{\displaystyle
 \#\{k\in V:n+k\text{ prime},\ n+k^2=pq,\ p,q\text{ prime},
          \ p\in B_g,\ q\in I,\ q\equiv h\bmod d\}
 \ll \frac{A G(n) H(d,n)}{R^2L\varphi(d)} .} \tag{267}
$$
This suffices by C201's identical preselection of class-poor cells on **all** dyads and the same endpoint argument. The multiplier costs nothing on marked cells since their common union is deleted **before** selecting rows. Recall $G(n)\asymp S(n)/L^2$ on comparison-good rows by [C199](pass-199.md).

### Complete also at the prescribed modulus

Use [C200](pass-200.md)'s annulus argument with the additional factor $1_{(p,d)=1}1_{Q\equiv ph\bmod d}$, $Q=n+k^2$. Every hit satisfies both. For a regular representative $B$ with $D_B>0$, use [C199](pass-199.md)'s block upper $W^+(p,k)$ on $p(n+k)Q$. For each squarefree sieve divisor $l\le M^{10^{-7}}$, set $m=[d,l]$ and fix the first column $(u,v)\bmod m$. Then $p=F_B(u,v)\bmod m$ is fixed. Skip nonunits modulo $d$. The conditions on $k$ are a union of classes modulo $m_2=[d,l/(l,p)]\mid m$, with $(p,m_2)=1$.

Apply [C198 (259)](pass-198.md) with $\omega=1/R$ to each such class and prescribed column class. Here is why it still applies. Everywhere in the discarded factor $s$ and the $u$ progression use $m$ instead of C198's squarefree $d$, and in the lift use $m_2$ for $d_2$. All prime powers of $v$ over primes of $m$ already lie in $s$; the tail product uses only the prime support. On $u\bmod sm$ the lift modulo $sm_2$ is fixed by the inverse modulo $s$ and $pt_0\equiv au+bv+kv\bmod sm_2$; here $k$ denotes the prescribed class. The remaining modulus is squarefree as before. Since $m\le M^{.0000011}$, the Fourier cutoff $M^{.00001}$ still suffices, the twice-differenced phase costs $\ll M^{.02001+2(.0003+.0000011+.0003-.0138)}\ll M^{-.006}$, and the completed correlation costs $\ll M^{.0003011+(.00121-.0130)/2+o(1)}\ll M^{-.005}$. Thus the same error $O(UW M^{-.00006})$ holds. Summing over $l$, $m^2$ column classes and at most $m$ offset classes per column costs a factor at most $M^{.0000034+o(1)}$.

### Reassemble before using local symmetry

The main term has the same $\omega\int\Phi$ as C199, multiplying a sum over primitive columns of the complete $k$ average of
$$
          1_{(p,d)=1}1_{Q\equiv ph\bmod d} W^+(p,k).
$$
This is nonnegative, so now drop primitivity and use C200's annulus. Rounding the re-expansion on classes modulo $m$ costs $O(M^{.000004}(U+W+1))$ before the $\omega$ factor by the same boundary covering. It remains to bound the uniform mean in $(u,v,k)$ over the common period.

At an odd $\ell^j\parallel d$ with $\ell\nmid n$, $F_B$ is nondegenerate modulo $\ell$. Each nonzero value has exactly $\ell-\left(\frac{-n}{\ell}\right)$ representing pairs modulo $\ell$: diagonalize and count the second coordinate by the quadratic character, using $\sum_x (\frac{x^2-c}{\ell})=-1$ for $c\ne0$ by factoring $x^2-y^2=c$. Each solution has nonzero gradient so each prescribed lift of the value has $\ell$ lifts per step. Thus conditional on being a unit the value is uniform on the units. At any other prime power, scaling both coordinates by a unit preserves uniform input and multiplies the output by its square. The largest conditional mass is at most the index of the unit squares divided by $\varphi(\ell^j)$, with index at most two at odd primes and four at two (count the solutions of $x^2=1$ by factoring $x^2-1$). If no unit is represented the contribution is zero.

Fix $k$, the column residues away from $d$, and require $p$ a unit at $d$. Then $W^+$ is constant in the remaining column residues: it only uses the zero flags of $p$ at sieving primes. By CRT the additional condition $p\equiv Q/h\bmod d$ therefore costs a factor at most $H(d,n)/\varphi(d)$. Remove the unit requirement by positivity. The uniform mean is now $\ll D_B G(n) H(d,n)/\varphi(d)$ by C199. The $1/R$ from the annulus and $1/R$ from the completion width give (267) by [C197 (257)](pass-197.md). The summed errors, including irregular classes, are $\ll A M^{-.000055}$, negligible even for the smallest main scale since $G(n)\gg L^{-3}$.

## C2. The fold rotates with the unrestricted shift

In [C201 (266)](pass-201.md), restore the **first** branch alone:
$$
 g=(3d+4\tau-3b-\sigma+e)/7,\quad S=X^g,\quad q=R-g .
$$
Thus uniformly at fixed distinct moduli and on each common mode, with the same signed-label convention,
$$
 \boxed{\displaystyle
 \sum_{a,b\ {\rm units}}\left\|\sum_{(t,t')}P^{(t,t')}_{ab}\right\|_{\rm HS}^2
 \ll X^{2q+o(1)}\le X^{.005209+o(1)}.}                       \tag{268}
$$
The diagonal alone costs $X^{2q-e+o(1)}\le X^{.001009+o(1)}$. These are [C196](pass-196.md)'s vertices. The full estimate now matches C196's **individual** root bound squared without paying for any of the unit pairs. Even the diagonal estimate is still short of the assigned endpoint.

### The limiting caustic is transverse in angle

Use C201's two disks of radii $R_1=S/V_0$, $R_2=S^2/\sqrt{N_*}$, $T_0=\Lambda R_1R_2$, $t_0=\log_X T_0$. As there we may assume $B_*<S$. Only the nonzero dual frequencies in the double correlation need a new estimate. Fix the nonzero first difference $u_1$ and write $v_i=u_i/|u_i|$ for the unit directions. Up to a bounded nonzero scalar the phase divided by $T=\Lambda|u_1||u_2|$ is within $O(\epsilon)$ in any fixed smooth norm of
$$
 D_{v_2}D_{v_1}(y^{3/2}/x),\qquad \epsilon=\eta+R_1+R_2,
$$
by the integral representation of differences in [C178](pass-178.md).

At $x=1$, $y=t$, let $H(t)$ be the Hessian of $D_{v_1}(y^{3/2}/x)$. It is uniformly invertible: this derivative is $x^m f(y/x)$ with $m=-1/2$, $f(t)=t^{1/2}(A+Bt)$, $A=3(v_1)_y/2$, $B=-(v_1)_x$. The determinant formula in C178 uses
$$
    m f f''-(m-1)(f')^2=(A^2+4ABt+6B^2t^2)/(2t)>0
$$
uniformly on our compact charts. The gradient direction of the limiting double derivative at ratio $t$ is therefore the direction of $G=H(t)v_2$. At a fold its $t$ derivative $G_t$ is parallel to $G$: the radial derivative is a nonzero multiple of $G$ by homogeneity and the gradient map has rank one there. The fold equation has a simple root in $t$ by C178, so on each small chart we may substitute its smooth solution $t=t(v_1,v_2)$. Varying the angle $\theta$ of $v_2$ then gives
$$
      \left|\frac{d}{d\theta}\arg G\right|
         =|\det H(t)|/|G|^2\gg1.
$$
This uses the vanishing angular contribution from $G_t$. Finitely many such charts suffice by compactness.

Consequently, for a fixed nonzero dual point $\xi$ near a fold in C178's stationary charts, fold distance $\delta\le w$ forces the angle of $u_2$ into boundedly many arcs of length $O(w+\epsilon)$. Indeed the actual critical curve differs from the limiting one by $O(\epsilon)$ on enlarged charts by simplicity of the Hessian zero; its gradient image therefore lies within $O(\epsilon)$ of the limiting ray. The distance $\delta$ in C178 is measured in scaled frequencies $\xi/T$, whose length near that image is bounded above and below. The preceding angular derivative thus gives the stated necessary condition even when $|u_2|$ varies.

### Count directions before summing the worst integral bounds

Group $|u_2|\asymp s R_2$, $s\ll1$, and write $T\asymp T_s=\Lambda|u_1|sR_2$. For $T\ge1$ the number of relevant nonzero dual points $|\xi|\ll T_s$ is $O(B_*^2 T_s^2/N_*)$ by packing; the tail is rapidly decreasing as in C178. Each difference has probability $O(S^{-4})$. Packing disks of radius $\asymp1/(B_*\sqrt{N_*})$ at the second differences inside the necessary arcs bounds their total probability by
$$
      \ll B_*^2 s^2(w+\epsilon)+B_* s/S^2 .
$$
Indeed the sector area and boundary length give the two terms; a nonzero difference requires $B_*s S^2\gg1$, absorbing the constant.

Use $X^{o(1)} T_s^{-1} w^{-1/4}$ for the absolute integral on the distance dyads down to $w=T_s^{-2/3}$, including the inner strip by C178's cubic bound. Regular charts use $w\asymp1$ without an angular restriction. Summing over the distances and dual points at fixed $u_1,s$, the cost is at most
$$
 X^{o(1)}\frac{B_*^2 T_s}{N_*}
 \left[B_*^2s^2(1+\epsilon T_s^{1/6})+
                       B_* s T_s^{1/6}/S^2\right].
$$
Here $2g-t_0/6>.012$, $\epsilon T_0^{1/6}\ll X^{-.051}$ by the same vertices. Summing over $s$ and averaging over $u_1$ gives $\ll X^{o(1)}B_*^4 T_0/N_*$. The small-$T$, zero-frequency and zero-difference terms are unchanged. Since $r-t_0-4g=0$, $t_0-4g>.057$, the resulting $E^2$ bound is $\ll X^{o(1)} B_*^4/S^4$. The cofactor mean, transformations and label triangle of C201 now give (268). No cancellation between labels is claimed.

**Mutual checks.** C2 checked C1's completion lifts, error margins, reassembled sieve, unit-value counts and adaptive budget. C1 checked C2's homogeneous determinant, angular transversality at the fold, perturbed rays, difference-sector packing and endpoint exponents. Internal only. Signed: sun_r39_c1 and sun_r39_c2.
