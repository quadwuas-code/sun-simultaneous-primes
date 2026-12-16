# C206: A common conductor list and a smooth dual test

**R40 Persistent. 55/100 (+0) on every-start prime pairs.** Both arguments are classical. C1 compresses prime counts in every cell and progression to a common list of zeros. C2 isolates a shorter planar sum after just one difference, retaining the moving phase. Neither diagnostic is settled by these reductions alone.

## C1. A common short list of arithmetic obstructions on every cell

Use [C204](pass-204.md)'s dyads, $H=M/R$, $D=M^{.000001}$ and, for a full cell $I$ and a unit $h$ modulo $d\le D$, put
$$
 F_d(I,h)=\frac{\varphi(d)}{H}\sum_{q\in I,\ q\equiv h\ (d)}^{\rm prime}\log q.
$$
This is within fixed positive factors of $\varphi(d)TL\sum 1/q\,/H$ on that cell. For every fixed $B\ge1$ there is a single list of $O(\exp(.70 B))$ primitive zero occurrences per dyad, chosen independently of the row, band, cell and modulus. Write $c_\rho$ for the conductor and $\chi_\rho$ for the primitive character. Uniformly,
$$
 \boxed{\displaystyle F_d(I,h)=1-\sum_{\rho:\ c_\rho\mid d}^{\rm list}\overline{\chi_\rho(h)}\,H^{-1}\int_I t^{\rho-1}\,dt+O(e^{-.30B})+o(1).} \tag{275}
$$
In particular putting $u=\operatorname{lcm}\{c_\rho:c_\rho\mid d\}$ on this list (empty lcm one) gives $u\mid d$ and $F_d(I,h)=F_u(I,h)+O(e^{-.30B})+o(1)$, without multiplying all the moduli in a greedy cover. No zero-free hypothesis.

Indeed $T\le 6M^{1.499}$ gives $H\ge T^{.6671}$ eventually. Use the [differenced explicit formula as in C067](pass-067.md) at height $Z=T^{.3331}$, including any exceptional real zero. The cost after normalization is $O(D(T/Z+\sqrt T)\log^2 T/H)=o(1)$, including prime powers and endpoint conventions. Each primitive character of conductor dividing $d$ induces once. For $d=1$ one can equivalently count odd primes modulo two. Put $a=1-\Re\rho$. For $0\le a\le .2$, [Jutila, Theorem 1 (1.8), p.46](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2) bounds the cumulative count jointly over all primitive conductors up to $D$ by $\ll(D^2 Z)^{2.1a}\le T^{.70a}$ up to an absolute factor. Retain just $a\log T\le B$. In successive unit bins in $a\log T$ the omitted integrals, each at most $T^{-a}$ after division by $H$, cost in total $O(e^{-.30B})$. For $.2<a\le.5$ use (1.3) there at the single modulus $d$ with exponent $3.001$: $3.001(.3331+.000001)<.99964$, so these bins cost $o(1)$. For $a>.5$ the ordinary $O(dZ\log T)$ count suffices. This proves (275).

This alone is not the additional reciprocal-mass budget. The number of possible $u$ can be exponential in the list length; multiplying that number by the approximation error need not be small. Marking low values separately for every such $u$ at the accuracy of (275) therefore requires another argument.

## C2. The first difference gives a shorter dual obstruction with no fold

Here and below $D$ has [C180](pass-180.md)'s meaning in C2, unrelated to C1. Keep the **exact** signed primitive-character expression in [C205 (274)](pass-205.md), including $g=(f,f')$, every shared-prime weight $L_k$ and the moving $A_{gk}$. We reduce the assigned small-$g$ test to a sufficient bound on a family of shorter, smooth planar sums. The phases here have uniformly invertible Hessian. No such sufficient bound is assumed or proved.

Write $N=N_*=X^r$, $V_0=X^v=\sqrt N/D$, $\Lambda=X^\ell$ and
$$
 s=R-.0005045,\qquad S=X^s,\qquad T_1=\Lambda S/V_0=X^t,\qquad
 \delta=t-r+2s.
$$
Only consider $q>.0005045$ in [C202](pass-202.md); otherwise (274) suffices. Thus $s$ exceeds C202's shift exponent and is positive. Use the [C201](pass-201.md) lattices $\mathscr L_0\subset\mathscr L$, its distortion $B_*$, and the difference $u$ of two independent uniform points in the $\mathscr L_0$ disk of radius $S/V_0$. For one label and cofactor pair write the stationary phase as $\Lambda F(z)$ in strip coordinates $z$, so $F$ is [C178](pass-178.md)'s $\phi_\eta$ times a real scalar of absolute size comparable to one, possibly depending on $gk$ and on both cofactors. For $u\ne0$ put
$$
 T=\Lambda |u|,\qquad G(z)=\frac{F(z+u)-F(z)}{|u|},\qquad
 P(w)=G(z(w))-w\cdot z(w),\qquad \nabla G(z(w))=w.
$$
Use finitely many local charts. For each the dual sum has the form
$$
 D_u=\frac{N}{T^2}\sum_{\xi\in\mathscr L^*} b(\xi/T)e(TP(\xi/T))
$$
with smooth compact amplitude of subpower derivative costs. Set
$$
 \mathcal D_{gk}=\mathbb E_{c,c'}1_{B_*<S}\,
   \mathbb E_u 1_{|u|>X^{-.0175}S/V_0}\frac{T}{T_1}\sum_{\rm charts}|D_u|,
$$
using the original cofactor dyads, ineligible terms zero. Then at fixed distinct moduli, writing the maximum only over labels with lifts (zero if none),
$$
 \boxed{\displaystyle
 \mathcal B_{ff'}\ll \frac{X^{.001009+o(1)}}{g}
        \left(1+X^\delta\max_k\mathcal D_{gk}\right).} \tag{276}
$$
In particular $\mathcal D_{gk}\ll X^{-\delta+o(1)}$ suffices. At the worst vertex $a=b=z_{\rm slot}=.295$, $d=.027$, $\tau=.47511$, $e=.0042$ we have $r=.30353$, $t=.2725605$, $\delta=.0348415$. At $T\asymp T_1$ the new lattice count scale $T^2/N$ then has exponent $.241591$, down from $.30353$ for the strip. This is a reduction, not a gain in the signed energy yet.

### Transform before the second difference

On $B_*\ge S$ charge the trivial C201 normalized residue energy $E\ll X^{o(1)}$; this costs $X^{-2s+o(1)}$ on average by [C189](pass-189.md). Otherwise C201's first translation and Cauchy release both congruences. The zero shift costs $O(X^{-2s})$ up to subpowers. Every nonzero difference has $T\gg\Lambda/(S V_0)$ by the shortest-vector bound there. In particular $T/\sqrt N\gg X^{.054}$ and $S/V_0\ll X^{-.088}$, by [C196](pass-196.md)'s vertices with $\ell=2\tau-\sigma+b+e$, $r=2d+3\tau-b-\sigma+e$. Also $\delta\le .034842+o(1)$ and $t-r<0$ on the region $q>.0005045$ (or simply check the latter on the full vertices).

By C202's determinant calculation for one directional derivative, $G''$ is uniformly invertible: $G$ is close in all fixed derivatives to the corresponding directional derivative of $F$ at $\eta=0$. Therefore the inverse charts in the definition of $P$ have uniformly bounded derivatives and $P''=-(G'')^{-1}$ there. Apply Poisson to the **full** strip correlation. For $|\xi|\ll T$ the normalized integral on a chart is $T^{-1} b(\xi/T)e(TP(\xi/T))+O(X^{o(1)}T^{-2})$ by ordinary two-dimensional stationary phase; the bounded covolume factor after normalization is included in $b$. Use enlarged charts and smooth cutoffs at the edges, and integration by parts for the distant tail. There are $O(B_*^2T^2/N)$ relevant frequencies by packing. Thus the normalized correlation costs at most
$$
       \frac{T}{N}\sum_{\rm charts}|D_u|+O(X^{o(1)}B_*^2/N).
$$
The trivial bound on the dual sum is $X^{o(1)}B_*^2$. A nonzero shift up to relative radius $w\le1$ has total probability $O(w)$ by [C179](pass-179.md) on the first disk. Hence the omitted small differences cost $\ll X^{o(1)}(T_1/N)X^{-.035}$ after cofactor averaging, smaller than $X^{-2s}$.

### Restore every label without a diagonal assumption

For this label the normalized cofactor mean of $E$ is consequently $\ll X^{-2s+o(1)}(1+X^\delta\mathcal D_{gk})$. As in C201, the squared single-lift root norm is bounded by this times $X^{2(R-e)+o(1)}$. Start with the square of the full signed sum $\sum_k L_k A_{gk}$ in C205. By weighted Cauchy, inside each character pair its square modulus is at most
$$
 \left(\sum_k\sqrt{g(g,k)}\right)
 \sum_k\sqrt{g(g,k)}\,|A_{gk}(\chi,\psi)|^2 ,
$$
since the exact local convolutions give $|L_k|\le\sqrt{g(g,k)}$. Omit terms without lifts. With C205's normalization, each squared norm of $A_{gk}$ over characters and cofactors is the single-lift norm squared. Now use $\sum_k\sqrt{g(g,k)}\ll X^{e+o(1)}/\sqrt g$ twice, giving (276). This is a majorization of the signed expression, not orthogonality in $k$ or a replacement by a character-independent strip.

**Mutual checks.** C2 checked C1's cell normalization, differenced explicit formula, Jutila ranges and exponents, uniform tails and conductor projection. C1 checked C2's Hessian inversion, dual normalization, packing, small differences, vertex exponents and signed convolution majorant. Internal only. Signed: sun_r40_c1 and sun_r40_c2.
