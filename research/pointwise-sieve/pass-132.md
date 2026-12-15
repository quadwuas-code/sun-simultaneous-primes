# B132: Two lattices for Type II and two signed sums for the short Gaussian

**45/100 (+0).** B1 reduces a large high-half cofactor correlation to eight explicit directions, not a cancellation estimate. B2 pays the projected variance and exactly centers two signed sums whose smallness would finish the short reflected law. Neither result covers each start.

## B1. The cofactor barrier gives six directions on two different lattices

Here is a box-norm obstruction for the missing linear-gate Type II transfer in [B131](pass-131.md). It does **not** test a second independent transposed box. All sums in the statement are on the original coordinates. Let $X^\epsilon\le D\le X^{1/2-\epsilon}$, $M=X/D$, $L=\log X$. Call a normalized absolute value large if it is at least $L^{-O(1)}$ on the sequence considered; powers of this loss are harmless. Suppose
$$
 X^{-2}\left|\sum_{n,k} f(n)g(n+k)\sum_{d\sim D,\ d\mid n+k^2}
              \beta_d\alpha_{(n+k^2)/d}\right|
                        \quad\text{is large}.                          \tag{A}
$$
Here $f,g,\alpha,\beta$ are one-bounded, $f$ supported on $(X,2X]$, $g$ on $[1,5X]$, and $k$ runs in a fixed interval inside $[X/3,3X]$. The row mask is arbitrary. Fixed divisor-power bounds on the two convolution coefficients are also allowed: truncate at a sufficiently high log power by Cauchy, ordinary divisor moments and the $O(1)$ possible $k$ for any output $n+k^2$ (its square root is within $O(1)$ of $k$). The implication concerns a discrepancy **in $g$**, not in the row mask.

For a large fraction of $p,q\sim D$ (these are divisor indices, not primes), the following holds. Take $\lambda=L^{-C}$ with $C$ sufficiently large in terms of the loss, $\theta=\sqrt{q/p}$, and the symmetric integer sets
$$
 U=\{(a,s):|pa|\le\lambda X,\ |p\theta a-s|\le\lambda\},
 \qquad
 V=\{(b,v):|pb|\le\lambda X,\ |p\theta b-qv|\le\lambda\}.
$$
Use independent $h,r$, each the difference of two uniform draws from $U$. For $i=h,r,h+r$ and $e=0,1$, use the following **multisets**, retaining all multiplicities:
$$
   S_{i,e}=\{ q((1-e)v-2(pa_i b-s_i v)):(b,v)\in V\}.
$$
Write $S_0=q[\,\lceil100M\rceil\,]$. Extend $g$ by zero to the cyclic group of order $\lceil 10000X\rceil$. For a list of multisets let its box power be
$$
 \mathsf B(g;S_1,\ldots,S_j)=
  \mathbb E_{x}\mathbb E_{u_i,u_i'\in S_i}
          \Delta_{u_1-u_1'}\cdots\Delta_{u_j-u_j'}g(x),
 \qquad \Delta_t g(x)=g(x)\overline{g(x+t)}.
$$
Then
$$
 \boxed{\quad
    \mathbb E_{h,r}\mathsf B(g; S_0,S_0,(S_{i,e})_{i,e})
                         \quad\text{is large}.\quad}                  \tag{A1}
$$
In particular the shifts $h,r$ are taken from the wider set $U$, with **no** requirement $q\mid s$ there. Imposing that extra condition in both sets would weaken the conclusion.

### Two shifts before linearizing

Cauchy in the free cofactor $m\ll X^2/D$ gives, on a large fraction of pairs $p,q$,
$$
 \left|\sum_{m,k,l} f(n_1)g(n_1+k)F(n_2)G(n_2+l)\right|
                        \gg X M L^{-O(1)},
 \quad n_1=pm-k^2,\quad n_2=qm-l^2 ,
$$
with $F=\bar f,\ G=\bar g$ and both offsets in the given interval. We may keep $\tau(q)\le L^{O(1)}$ by the ordinary divisor moment bound. Indeed on the enlarged domain $\mathcal D$ of these offsets and $|n_j|\le 10X$, $|l-\theta k|\ll1$, giving $O(1)$ choices of $l$ per $k$ and $O(M)$ choices of $m$. Normalize by $XM$ throughout.

Use the following differencing rule eight times. Translate the domain by a uniformly chosen small shift preserving one bounded factor. Cauchy to remove it and open the square with two independent shifts. Translate one copy back. The other now has the difference shift, and all remaining factors are differenced. The squared normalized absolute value is bounded by a constant times the average of the new absolute values plus $O(\lambda+1/M)$. In detail, the shifts below are additive actions by bijections of integer triples, moving both offsets and both $n_j$ by $O(\lambda X)$ on $\mathcal D$, also for their inverses and differences. The boundary cost follows by counting the $O(\lambda X+1)$ offset endpoints with $O(1)$ partner choices, or $O(\lambda M+1)$ possible $m$ per offset pair near each $n_j$ endpoint. Hence moving the domain in either direction has the stated cost. Averaging over earlier shifts uses Jensen. Choose $C$ large enough to absorb all eight costs.

First translate by $(a,s)\in U$ via
$$
 k\mapsto k+pa,\qquad l\mapsto l+s,\qquad
 m\mapsto m+2ka+pa^2 .
$$
This preserves $n_1$. The change of $n_2$ is
$L_{(a,s)}=2qka-2ls+pqa^2-s^2=O(\lambda X)$ by the strip and $|l-\theta k|\ll1$. After differencing by $h$, the two linear factors on side one depend only on $n_1+k$ and the fixed displacement $pa_h$. For the second shift use the same rule with $-a$ added to the new $m$, preserving $n_1+k$. After the difference $r$, the remaining eight factors have arguments
$$
          n_2+ e l + L_i + C_{i,e},\qquad
          i=0,h,r,h+r,\quad e=0,1 ,
$$
where $L_0=0$ and the constants do not depend on $m,k,l$. This follows by composing the two translations; the extra $-a$ changes $n_2$ by $-qa$. The base pair has constants zero.

### Six shifts after linearizing

To remove the factor indexed by $i\ne0,e$, shift $k,l$ by $pb,qv$ for $(b,v)\in V$ and choose $m$ so that
$$
       \Delta n_2=-e qv-2q(pa_i b-s_i v)
$$
where $\Delta n_2$ denotes the ordinary change. This is integral at the $m$ level: add $2lv+qv^2+\Delta n_2/q$ to $m$. It preserves the chosen argument, defines an additive action, and moves both $n_j$ by $O(\lambda X)$: use the two strip conditions for the bilinear expression, and compare the update to $2kb+pb^2$. Every other argument changes by a constant in the triple, so all earlier differences of the chosen factor are removed together. On the base $G$ the change is precisely the displayed member of $S_{i,e}$. Thus the remaining correlation on $\mathcal D$ has factors $F_*(n_2)G_*(n_2+l)$, both one-bounded, the second the six indicated differences of $G$.

### Do not lose a sparse direction at the last pair

Fix the differences. Write $y=n_2$. For each $l$ there are $O(1)$ possible $k$ from the strip, and for each such pair the remaining constraints are $y\equiv-l^2\bmod q$ and an interval in $[-10X,10X]$ from the two $n_j$ bounds. Expand that interval in additive characters on the ambient cyclic group: the absolute coefficients are bounded by a **common** envelope of sum $O(L)$ by geometric summation. Absorb each frequency into $F_*$. For each frequency it remains to sum over $l$ with arbitrary bounded weights and the stated congruence.

Split $l=j+qt,\ y=u+qz$ with $0\le j,u<q$, $u\equiv-j^2\bmod q$. The output residue is $a\equiv j-j^2\bmod q$. The $t,z$ sums have lengths $O(M)$. By Fourier inversion and Cauchy on the other two transforms their contribution is
$$
 \ll M\sup_\xi\left|\sum_i G_*(a+qi)e(\xi i)\right|.
$$
Use integer representatives of $G_*$ on $[1,5X]$, zero elsewhere, and absorb the integer carry into a translation. After summing $j$ and dividing by $XM$, [B131](pass-131.md)'s collision bound and Cauchy imply a large average fourth power of the displayed supremum divided by $M$, averaged over uniform $a$ and the previous shifts. For even $q$ use $2q\tau(q)$ in that bound: the affine change $(u,v)\mapsto(u-v,u+v-1)$ has fibers of size at most two, so the same divisor count applies with factor two.

For each residue the normalized fourth power is bounded by a constant times the unweighted integer parallelogram sum on this progression divided by $M^3$: embed the length-$O(M)$ sequence, modulated at the maximizing frequency, in a cyclic interval of length $\lceil100M\rceil$ and use Fourier Parseval for $U^2$. There is no wrap on nonzero parallelograms and the modulation cancels. The two unrestricted integer differences can then be bounded by the two triangular difference laws from $S_0$, with a constant normalization cost: for fixed first difference the sum over the second and base is nonnegative, and after replacing the first, the same holds with roles reversed by the difference-law square identity. Each triangular density is $\gg1/M$ on the relevant index differences. Finally average $a$; the ambient group is long enough to avoid any wrap on the nonzero translated factors. This proves (A1).

This reduces a bilinear large correlation to a concrete arithmetic family of boxes. Controlling the six dependent directions, passing to a useful global prime norm, and evaluating the remaining model are **not** consequences of (A1) alone.

## B2. Reduce the quadratic-only problem to **signed**, exactly centered row sums

Use [B131](pass-131.md)'s notation, in particular $y=\exp((\log L)^2)$, the decimation for this $m$, the start cell with one good witness and a full block $J$. Let $\mathcal S=\{y<p\le T:p\nmid2m\}$. All averages in the next definitions are complete on the CRT coordinates of [B129](pass-129.md); evaluation at physical starts comes **after** these definitions. Write $F=\mathcal F$, $G=G_c$, $x=z+2bj+mj^2$, $\mathcal B=B_tB_c$ and
$$
                         M(z)=\mathbb E_j F(z+j)G(x).
$$

For $p\in\mathcal S$ define $H_p(z_{\ne p};s)$ by averaging
$(F-F_p)(z+j)G(x)$ as follows:

* average $j$ on all coordinates other than $p$;
* on the $p$-coordinate take $c+mx$ uniformly over the lifts of $s\bmod p$, independently of everything else. Here $F-F_p$ has no $p$-coordinate.

Use a common multiple of the frequency denominators and of the primes in $\mathcal S$, solely to define these means. For $v\ne0\bmod p$,
$$
 H_p(z_{\ne p};n+v^2)
      =\mathbb E_{j:\ b+mj=v\bmod p} (F-F_p)(z+j)G(x).                \tag{B}
$$
Indeed squaring maps lifts of $v$ bijectively to lifts of $v^2$ because $2v$ is invertible. This is **not** claimed at $v=0$.

Let $\rho_p(s)=1+(\frac{4s+1}p)-1_{s=0\bmod p}$, the number of nonzero $u\bmod p$ with $u+u^2=s$. For $f=1,\ \mathrm{id},\ |\cdot|^2$ put
$$
 h_{p,f}(z)=1_{p\nmid n}f(H_p(z_{\ne p};n+n^2))
       -\frac1{p-1}\sum_{v\ne0\bmod p}\rho_p(n+v^2)
                                  f(H_p(z_{\ne p};n+v^2)).
$$
For $f=1$ we mean the constant function. Then
$$
            \boxed{\mathbb E_{z_p}h_{p,f}(z)=0
                     \quad\text{for every fixed }z_{\ne p}.}         \tag{B1}
$$
Both terms average to $p^{-1}\sum_s\rho_p(s)f(H_p(z_{\ne p};s))$. This would be false in general for the unweighted second term. The zero-residue subtraction is deliberate: if $p\mid n$ the first term vanishes, so no physical bound at an inaccessible residue is needed.

### A sufficient two-sum estimate and a paid variance

For each of $f=\mathrm{id},|\cdot|^2$, of degree $e=1,2$ respectively, it now suffices to prove
$$
 \left|\sum_{p\in\mathcal S}\frac{h_{p,f}(z)}p\right|
       \ll_{C'} L^{-C'}\mathcal B^e                                 \tag{B2}
$$
for each fixed $C'$, simultaneously on B131's scope and exception scale. In the constant case the analogous estimate already holds pointwise: the sum over $v$ of the quadratic character of $4n+4v^2+1$ is $-1$ for $4n+1\ne0\bmod p$ (count the two factors of a difference of squares), while $n+v^2=0$ deletes at most two residues. Use the trivial bound at divisors of $n(4n+1)$. Thus the total absolute cost is $O(L/y)$.

Here is the variance calculation proving sufficiency. On good physical starts, write $M_p(v)=\mathbb E_{j:\, b+mj=v\bmod p}FG$ at the above arguments. Then
$$
 \begin{aligned}
 |M|&\ll L^{O(1)}\mathcal B,\\
 \sum_{p\in\mathcal S}\mathbb E_{v\bmod p}|M_p(v)-M|^2
      &\ll L^{O(1)}\mathcal B^2 .                                    \tag{B3}
 \end{aligned}
$$
Indeed the left variance is the squared projection norm of $FG$ on the disjoint nonconstant single-prime frequencies of $j$. Pair $FG$ against a norm-one polynomial $V$ there or against one. By B129 we can replace $G$ in this pairing by the physical quadratic prime gate: the tested denominators are $\le DT$, the absolute coefficient cost is $W^{O(A)}$ (in fact $\ll DT$ by Cauchy), and the accuracy more than suffices. Cauchy in that positive measure bounds the pairing by the geometric mean of its integrals of $|F|^2$ and $|V|^2$. [B128](pass-128.md)'s positive comparisons bound these by $L^{O(1)}B_c B_t^2$ and $L^{O(1)}B_c$, respectively. This proves (B3), including both sign factors.

Likewise for each $p$, replacing $F$ by $F_p$ and taking any norm-one test on $v\bmod p$ gives the analogous **uncentered** squared projection bound $L^{O(1)} B_c^2\|F_p\|_2^2+O(W^{-10A})$. Summing by B129's energy count and using (B) yields
$$
 \sum_{p\in\mathcal S}\frac1{p-1}\sum_{v\ne0}
   \rho_p(n+v^2)|H_p(z_{\ne p};n+v^2)-M|^2\ll L^{O(1)}\mathcal B^2.  \tag{B4}
$$
We used $0\le\rho_p\le2$; no independence of these projections is asserted.

Multiply the inner averages of (B4) by $1/p$ and sum over **all** $p\in\mathcal S$. Their cost gains $1/y$. Expanding the square with the **same** $M(z)$, (B2) and the constant case therefore give
$$
 \sum_{\substack{p\in\mathcal S\\p\nmid n}}
     \frac{|H_p(z_{\ne p};n+n^2)-M|^2}p
                       \ll_{C'} L^{-C'}\mathcal B^2 .
$$
Here and below start with larger $C'$ as necessary. Cauchy with $\sum1/p\ll\log L$ gives the analogous absolute first-moment bound. At $p\nmid n$, (B) identifies the first term with the conditional quadratic-only response. Its unconditional mean differs from $M$ by $\ll L^{O(1)}B_c\|F_p\|_2+O(W^{-10A})$, again by the positive-form argument. This costs $\ll L^{O(1)}\mathcal B/\sqrt y$ with weights $1/p$.

Together with B131 this pays B129's entire absolute trace for the eligible primes, **if** (B2) holds. B130's telescope then applies with the original interval lengths and exception rate, since the estimate after (B2) is pointwise, all fixed powers of $L$ are affordable, and the omitted low slice has mean $O(\log\log L)$ and negligible standardized second moment by [B125](pass-125.md)'s square upper. The reduction removes absolute values from the two hard sums without assuming a row-independent denominator. It does **not** treat (B1) as conditional independence: the other primes' terms can still read $z_p$.

**Mutual checks.** B2 checked the two strip actions, the six preserved differences, endpoint and carry costs, even-modulus collisions and the two triangular laws. B1 checked the missing-zero correction, lift bijection, disjoint projections, two sign savings and weighted variance telescope. Signed: sun_r25_b1 and sun_r25_b2.
