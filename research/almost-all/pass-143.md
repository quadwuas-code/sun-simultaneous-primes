# A143: Gaussian frequency cancellation and a direct twisted square transfer

## A1. Cancellation on a power range of rational frequencies of the actual linear test

Keep exactly [A140 (1)](pass-140.md)'s physical grid, annuli, norm floors and $L$. For a function $f$ supported in $I=(1.1Y,1.8Y]$ put
$$
 \widehat f(\xi)=\sum_n f(n)e(-n\xi),\quad
 f_{\mathfrak M}(n)=\int_{\mathfrak M}\widehat f(\xi)e(n\xi)\,d\xi,\quad
 \mathfrak M=\bigcup_{L^{100}\le q\le Y^{.0004}}\ \bigcup_{a\bmod q}^*
             \{\xi:\|\xi-a/q\|\le Y^{-.988}\}
$$
on the unit circle, $e(t)=\exp(2\pi i t)$. Denote by $\mathcal T_D(f)$ the fourth root of the normalized trace using $f(P)$ instead of $h(P)$, with complex conjugates on opposite signs in the rectangle (the normalized Schatten 4-norm). We obtain
$$
 \boxed{\qquad \mathcal T_D(f_{\mathfrak M})\ll L^{-2}
 \quad\text{uniformly for }\sum |f|^2\le Y.\qquad}                     \tag{1}
$$
In particular [A139](pass-139.md)'s actual $h1_I$ works. By the triangle inequality and A140, removing this whole part changes the sum of traces by $o(L)$. This is cancellation on broad arcs, **not** a proof of the complementary-frequency bound. We use the original norm restrictions as unit certificates here, not the alternative weights of A142.

### Complete Gaussian coefficient calculation

Write $G_q=(\mathbb Z[i]/q)^\times$. For $g_q$ on $\mathbb Z/q$ with only primitive additive frequencies let $b_q(\chi)$ be the normalized multiplicative Fourier coefficient on $G_q$ of $g_q(P(z))$, $P(k+ir)=k+r^2$. A character has conductor $c$ here meaning the least **rational** divisor of $q$ through which it factors. Then $b_q(\chi)=0$ unless $q=cd$ with $d$ squarefree and $(d,c)=1$. For every fixed $\epsilon>0$ in the remaining cases
$$
 |b_q(\chi)|\ll_\epsilon q^\epsilon c^{-1/9}d^{-1}\|g_q\|_2,\qquad
 \left(\sum_{\operatorname{cond}\chi=c}|b_q(\chi)|^2\right)^{1/2}
       \ll_\epsilon q^\epsilon d^{-1}\|g_q\|_2 ,                       \tag{1a}
$$
with normalized input norms. Here are the local checks.

* At $p^j$, $j\ge2$, a character factoring through $p^{j-1}$ gives zero by averaging the last digit of $k$. At $p$ a principal character gives operator norm $O(1/p)$ on zero-mean inputs: for fixed $u=P(z)$, at most four $r$ fail to give units, by $(u-r^2)^2+r^2=0$. The unit fraction is bounded below absolutely. Without character savings the map $g\mapsto g(P(z))$ to the unit-group square norm costs $O(1)$ by uniformity on the whole plane; this and Parseval give the second estimate by CRT.
* For a nonprincipal character at odd $p$, extended by zero, the fiber sum $\sum_{r\bmod p}\chi(u-r^2+ir)$ is $O(\sqrt p)$ except possibly for $u=0,1/4$. To justify this, use [A024](pass-024.md)'s function-field argument. The two polynomials $u-T^2\pm iT$ have four distinct roots away from the exceptions. In the split case apply the two components of $\chi$ to the products of $g(\lambda)$ over each polynomial's two roots, for $g\in\mathbb F_p[T]$. Each product maps onto $\mathbb F_p^\times$ on the corresponding units by CRT or the finite field norm. In the inert case take the product over the roots of $u-T^2+iT$ in $\overline{\mathbb F}_p$, landing in $\mathbb F_{p^2}$, and apply $\chi$. This product also maps onto the unit group: the roots are either in separate quadratic Frobenius orbits, or one orbit over $\mathbb F_{p^2}$ giving the norm from $\mathbb F_{p^4}$. Thus the resulting character modulo the product of the two polynomials over $\mathbb F_p$ is nonprincipal. Its values on $T-r$ give the summands up to a unit constant. Its $L$-polynomial has degree at most three, with reciprocal roots bounded by $\sqrt p$ by [the function-field RH bound](https://arxiv.org/pdf/1903.05491#page=20), also for induced characters by the removed Euler factors. This proves the fiber estimate. Trivial bounds on the two exceptional fibers still give $O(p^{-1/2})$ for the normalized coefficient by Cauchy in $u$. Absorb $p=2$ at level one into the constant.
* For primitive level $p^j$, $j\ge2$, put $s=\lfloor j/2\rfloor$. On $1+p^{j-s}(x+iy)$ the character is $e((A x+B y)/p^s)$ with at least one of $A,B$ a unit modulo $p$, by primitivity and the additive group law. Average the fiber over translations $r\mapsto r+p^{j-s}v$. On units the only surviving terms satisfy
$$
         A(2r^3+(1-2u)r)+B(u+r^2)=0\bmod p^s ,
$$
by multiplying the logarithmic derivative by the unit norm. This polynomial has a unit coefficient even at two. Its roots occupy at most three classes modulo $p^{\lceil s/3\rceil}$: four distinct classes would give four lifts whose Lagrange interpolation denominators have valuation at most $3(\lceil s/3\rceil-1)<s$, forcing every coefficient divisible by $p$. Thus the fiber average is $O(p^{-s/3})=O(p^{-j/9})$.

The first estimate now follows by taking tensor products of the local functionals on primitive additive subspaces, absorbing fixed constants per prime into $q^\epsilon$.

### Four edges on a complete period

Group $q$ in a dyad $Q\le q<2Q$ of the stated range. Extend each $g_q(P(z))$ by **zero off $G_q$**. On a full Gaussian residue period for the four vertices, expand the product of the four edge sums over $q$. For every choice of four moduli use their lcm. At each vertex the two incident characters must agree after lifting, since the product vanishes off the units of the incident lcm and the unit reductions are onto. Opposite signs are conjugated. Hence all four characters have the same primitive representative; unit fractions cost at most one. The absolute value of the complete rectangle average is at most
$$
 \sum_{\chi\ {\rm primitive}}\left(\sum_q|b_q(\chi)|\right)^4
         \ll_\epsilon Q^{-2/9+\epsilon}\left(\sum_q\|g_q\|_2^2\right)^2 .     \tag{1b}
$$
Indeed for fixed $c$ the maximum inner sum is $\ll Q^{-1/9+\epsilon}(\sum_q\|g_q\|_2^2)^{1/2}$ by (1a), $c^{-1/9}d^{-1}\ll Q^{-1/9}d^{-8/9}$ and Cauchy. Its square norm over characters of conductor $c$ is $\ll Q^\epsilon(\sum_{q:c\mid q}\|g_q\|_2^2)^{1/2}$ by the second bound and $\sum d^{-2}<\infty$. Sum the squared estimate over $c$ by the divisor bound, adjusting $\epsilon$. The same estimate with a product of four square norms holds for four different inputs by Hölder.

### Return to the physical box without paying the arc width

At real $T$ use
$$
 g_{q,T}(u)=\frac1Y\sum_{a\bmod q}^*e(au/q)
       \int_{|v|\le Y^{.012}}\widehat f(a/q+v/Y)e(vT)\,dv,\qquad
 A(T)^2=\sum_{q\sim Q}\|g_{q,T}\|_2^2 .
$$
Then $\int_\mathbb R A(T)^2\,dT\le1$ by Plancherel and disjointness. At $T=P(z)/Y$ this gives the actual dyad of the projection. Its zero extension off the units costs nothing on the original rows and columns since $q<Y^{.0005}$. After this extension compressing from the **unrestricted** annuli only decreases the Schatten norm, as in A142.

Scale the two vertex types by $\sqrt D,\sqrt{Y/D}$ respectively. On the resulting bounded domain replace the lattice average (divisor $Y^2$) by the integral of the complete residue average with the four actual $T$ values frozen at the real integration variables. To check the error, the lcm per tuple is $\ll Q^4$, and the scaled mesh per residue is $O(Q^4Y^{-.12})$. The box and annulus boundaries have neighborhoods of volume $O(\text{mesh})$: for a product constraint fix one nonzero factor, then use the other in product coordinates. The boundaries are lines, circles or graphs $r^2+k/\sqrt Y=\mathrm{const}$ with scaled $r$ bounded away from zero on the box. The sum of individual absolute coefficient suprema is $\ll QY^{.006}$ by Cauchy over the arcs and Parseval; one derivative costs at most another $O(Y^{.012})$. Thus the total Riemann error is
$$
         \ll Q^4Y^{-.12}(QY^{.006})^4Y^{.012}\ll Y^{-.08}.
$$
By (1b) the integral is bounded by $O_\epsilon(Q^{-2/9+\epsilon})$ times the integral of the product of the four $A(T)$ on their edges. The latter is bounded: split into the two disjoint-edge matchings and use Cauchy. Each single edge has bounded $A(T)^2$ integral by the same product change of variables and $\partial T/\partial r=2r$ in scaled coordinates. This is where the full width is paid. Taking fourth roots, multiplying by $L^2$ and summing dyads by the triangle inequality proves (1), for example with $\epsilon=.01$.

## A2. Direct twisted square transfer for arbitrary bounded output at the longer shift

The direction of the scale inequality helps: here $X>K$, so after separating the linear prime the entire square comparison admits an elementary Fourier route. We prove the estimate for every fixed $1/2<\theta<1$, $K=X^\theta$, $L=\log X$ (including $.99995$). Write
$$
 \kappa=\min(1-\theta,2\theta-1)/100,\qquad T=X^{8\kappa}.
$$
Let $|\gamma_n|\le1$ be supported on $X<n\le2X$, $|b(s)|\le1$ supported in $[K^2,5K^2]$. Let $\phi$ be smooth, supported in $[1,2]$, with fixed logarithmic derivative costs and $|\phi|\le1$. Put $W(s)=\phi(\sqrt s/K)/(2\sqrt s)$ on positive arguments, zero otherwise. For $\xi$ rational with reduced denominator $w\le X^\kappa$ we obtain
$$
 \boxed{\begin{aligned}
 &\sum_{n,k\ge1}\gamma_n \phi(k/K)e(\xi k)b(n+k^2)\\
 &\quad=\sum_{n,s}\gamma_n W(s)b(s)
      \sum_{q\le T}\sum_{a\bmod q}^{*}
        A_\xi(a,q)e_q(a(n-s))+O(XK X^{-3\kappa}),\\
 & A_\xi(a,q)=\mathbb E_{x\bmod[q,w]}e(\xi x)e_q(ax^2).
 \end{aligned}}                                                       \tag{2}
$$
The exponent and the output scope matter: the error survives summing $X^\kappa$ or fewer divisor tests with coefficients $X^{o(1)}$ by expanding each in its **normalized** additive characters of $P$. The bracket convention for $[q,w]$ is lcm. No assertion of [GMMP](https://arxiv.org/pdf/2610.41356v1#page=5) beyond its shift range is used.

### The whole collection of large denominators

With $e(x)=\exp(2\pi i x)$ use
$$
 F(\alpha)=\sum_k\phi(k/K)e(\alpha k^2+\xi k),\quad
 G(\alpha)=\sum_n\gamma_n e(\alpha n),\quad
 B(\alpha)=\sum_s b(s)e(-\alpha s).
$$
The left side is $\int_0^1 FGB$, with $\|B\|_2\ll K$, $\|G\|_2\ll\sqrt X$. Use Dirichlet covers $\alpha=a/q+\beta$, $(a,q)=1$, $q\le K$, $|\beta|\le2/(qK)$, and put $\lambda=K^2\beta$. For $\Phi_\lambda(y)=\phi(y)e(\lambda y^2)$ the finite Fourier expansion and Poisson summation give
$$
 F(a/q+\beta)=K\sum_{v\in\mathbb Z}
  \left(\frac1q\sum_{r\bmod q} e_q(ar^2+v r)\right)
         \widehat\Phi_\lambda(K(v/q-\xi)),
 \quad \widehat\Phi_\lambda(u)=\int\Phi_\lambda(y)e(-uy)\,dy.
$$
The coefficients have modulus $\le\sqrt{2/q}$ by squaring and summing the linear phase. The transform is $\ll L^{O(1)}(1+|\lambda|)^{-1/2}$ by splitting at $|2\lambda y-u|=\sqrt{|\lambda|}$ when $|\lambda|\ge1$ and integrating by parts on either side. For $|u|\ge10(1+|\lambda|)$ repeated integration by parts gives $\ll_j L^{O_j(1)}|u|^{-j}$. The spacing $K/q\ge1$ and $|\lambda|\le2K/q$ leave boundedly many indices in the central range, and the tail sum has the same or better bound. Hence
$$
                   |F|^2\ll L^{O(1)}\frac{K^2}{q(1+K^2|\beta|)} .
$$
For $U<q\le2U$, $T\le U\le K$, integrate $|FG|^2$ over the union of the cover arcs, allowing overlaps in the upper bound. At each fixed $\beta$ the [additive large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1) bounds the sum of $|G(a/q+\beta)|^2$ by $O((X+U^2)X)$. Integrating the last display over $|\beta|\le2/(UK)$ and using Cauchy with $B$ gives an absolute integral bound
$$
          \ll L^{O(1)}K X\left(U^{-1/2}+(U/X)^{1/2}\right).
$$
The dyadic sum is $O(KX X^{-3\kappa})$ because $K/X$ saves a power. This is precisely where the larger shift length is used.

### Small denominators away from the center

Keep as major arcs only $q\le T$, $|\lambda|\le T$, disjoint since $T^3=o(K^2)$. On a cover arc with $q\le T$, $|\lambda|>T$, distinguish two cases.

* If $|\lambda|\ge K/(20qw)$ the preceding pointwise bound gives $|F|^2\ll L^{O(1)}K w$. On the **union** use $\|G\|_2\|B\|_2$ once, saving $(K w/X)^{1/2}$ up to log powers.
* Otherwise all noncentral indices have $|K(v/q-\xi)|\ge K/(qw)>20|\lambda|$. Their transforms sum to less than any inverse power of $X$ by the tail estimate, using $q w\le X^{9\kappa}$. The possible central index $v=q\xi$ also gives rapid decay since $\widehat\Phi_\lambda(0)$ has no stationary point on $[1,2]$ and $|\lambda|>T$.

Thus narrow low-denominator tails cannot conceal a second main term. Cover overlaps do not matter in either absolute estimate.

### Recover the model

On the major arcs the same noncentral tail estimate applies since $K/(qw)\gg T$ by a power. The central term, zero unless $w\mid q$, is
$$
 A_\xi(a,q)\,K\widehat\Phi_\lambda(0)
       = A_\xi(a,q)\int W(v)e(\beta v)\,dv.
$$
Indeed translation by $q$ kills $A_\xi$ if $w\nmid q$. Extend the $\beta$ integral to the real line by rapid decay of this transform for $|\lambda|>T$, at a cost smaller than any prescribed inverse power even using trivial coefficient sums. Fourier inversion now gives $W(s-n)$. Replacing it by $W(s)$ costs
$$
 \ll X K^2 \frac{X}{K^3} T^{3/2} L^{O(1)}
       =XK\frac{X}{K^2}T^{3/2} L^{O(1)}
       \ll XK X^{-3\kappa},
$$
using $\|W'\|_\infty\ll L^{O(1)}K^{-3}$ and the Gauss bound. This proves (2), including at [A142](pass-142.md)'s single rough test or at the balanced debit itself. It does not by itself sieve the linear factor on that debit.

**Mutual checks.** A2 checked the unit lifts, split and inert character estimates, prime-power interpolation, conductor summation and the physical matching integral. A1 checked the Poisson sign, shifted large sieve, displaced tails, twist budget and final derivative cost. Signed: sun_r27_a1 and sun_r27_a2.

**Milestone 50/100 (+0).** A1 removes a power range of rational frequencies but not the full square-grid trace. A2 pays the twisted transfer for bounded outputs when the start shell is longer than the offset window. The prime-pair conclusion still needs the balanced composite subtraction.
