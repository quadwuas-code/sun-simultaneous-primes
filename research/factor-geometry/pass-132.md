# C132: Single-choice signed rows and the cost of removing the selector

**55/100 (+0).** In the original near-square draw all rows with multiple choices now cost less than the target, leaving a signed test without tie-breaking. For the all-start long window, C131's polynomial degree exponent is sharp for universal flagwise comparisons, but a positive denominator permits polylogarithmic degree. Neither result proves the required arithmetic bound.

## C1. Every row with more than one choice is negligible in the original test

Use the same [C130 (123)](pass-130.md) law as [C131 (125)](pass-131.md), including the original $r_m$, random nonzero slope, all arithmetic filters, bandwidth and signs. We prove
$$
 \boxed{\displaystyle
 \sum_{X<i,j<5X}|C_{ij}|\ll X^{1.03525+o(1)},\qquad
 \mathbb E\,d^2\!\!\sum_{\rm chosen,\ r_m\ge2}
      r_m |c_m\mu(a)w(ab) C_{m,ab}| \ll X^{.98235+o(1)} .}                 \tag{127}
$$
Thus one may test **only the single-choice rows** in the original median. In particular no tie-breaking randomness is needed to evaluate that equivalent score. Keep every nonempty row toward the original count cap. This is an error bound, not a replacement of the signed main term by magnitudes. It does not supersede C131's separate factorial-moment estimate.

### A restricted Hilbert-Schmidt estimate from one end of a walk

Write $T=T_0$, $G=X^{-1.44}T^3$ before the two filters, $P_U$ for the sum of [C120](pass-120.md)'s rational bumps at dyadic $U\le q<2U$, $q\le X^{.24}$, acting by multiplication. First use untruncated bumps. We claim
$$
 \int_{\operatorname{supp} P_U}|K_j(\xi)|^2\,d\xi
       \ll X^{o(1)}hU/H,\qquad
 \|T P_U\|_{\rm HS}^2\ll X^{1.22+o(1)}U .                                \tag{127a}
$$
The first bound holds for **each block**. At $\xi=a/q+\beta$, $|\beta|\le1/(Hq)$, expand the rational quadratic into its linear phases modulo $q$ with coefficients of modulus at most $\sqrt{2/q}$ as in [C095](pass-095.md). Since $|2\beta k|\ll1/q$, retain the bounded number of modes with residues within a sufficiently large fixed constant of zero modulo $q$. Each of these sums before the coefficient has integrated square $\ll h L/H$ on the $\beta$ interval: the frequencies $d_k=k(k-1)$ have gaps $\gg H$; integrate the diagonal directly and use harmonic summation off the diagonal. For the other modes first differences and the harmonic sum give total pointwise bound $O(\sqrt q L)$ after the coefficients. The integral per center is thus
$$
                 \ll hL/(Hq)+L^2/H\ll hL^2/(Hq)
$$
since $q\ll h$. There are $O(U^2)$ centers.

In [C110 (83c)](pass-110.md)'s physical matrix, the row at integer $x$ sums over $s,l$ with nonnegative weights $w_{s,l}(x)=\Phi((x-d_l-s^2-u_j)/h-3/2)$, where $l$ belongs to block $j$, then over $k$ in the same block. The Fourier transform of the row has summands $w_{s,l}(x)$ times a unit phase times $K_j$ or its conjugate. We have
$$
         \sup_x \sum_{s,l}w_{s,l}(x)\ll hX^{o(1)},\qquad
         \sum_{x,s,l}w_{s,l}(x)\ll H^2h .
$$
The first is C110's sum-of-two-squares count; the second follows by summing the tails in $x$ first. Apply weighted Cauchy in $s,l$ **before** integrating against $P_U^2$, then sum over $x$. The resulting bound is
$X^{o(1)}h(H^2h)(hU/H)$, proving (127a). This does not require roots or phases to be independent.

### Balance a restricted trace and a restricted operator norm

From $\|T\|\ll X^{.48+o(1)}$ and (127a),
$$
           \|G P_U\|_{\rm HS}^2\ll X^{.26+o(1)}U.
$$
Also [C126 (115)](pass-126.md)'s dyadic proof, or the unrestricted bound at bounded $U$, gives
$$
 \|G^{1/2}P_U\|^2
 \ll X^{o(1)}
      \min(1/U+U/h,\sqrt U/h+1/\sqrt U)
 \ll \frac{X^{o(1)}}{\min(U,X^{.08})}.
$$
Indeed use the first branch through $U=X^{.16}$ and the second above it. Multiply by $\|G^{1/2}\|_{\rm HS}^2=\operatorname{tr}G\ll X^{.400+o(1)}$ from [C125 (113)](pass-125.md). Taking the better bound with switch at $U=X^{.070}$ gives
$$
                       \|G P_U\|_{\rm HS}^2\ll X^{.330+o(1)} .
$$
Now $P=1-M_{\phi_0}$ is the sum of the bumps with Fourier truncation. That truncation has negligible operator error by C120 and $\|G\|_{\rm HS}^2\ll X^{.400+o(1)}$. The logarithmic dyadic sum and
$C-G=-PG-GP+PGP$ thus give $\|C-G\|_{\rm HS}^2\ll X^{.330+o(1)}$.

The difference has exact bandwidth $X^{.7405}$ by C120. Cauchy on its entries in the shell therefore costs $X^{(1+.7405+.330)/2+o(1)}$. For $G$ itself, use its nonnegative physical entries and row sums $\ll X^{o(1)}$ by C110 instead. This proves the first part of (127).

### Keep the original line and use its actual multiplicities

Summing over the final choice cancels $r_m$ in expectation. Given a triple survives both congruences at fixed $d$, each other candidate in its row shares the line with probability at most $1/(d-1)$ by [C125](pass-125.md). There are $\ll X^{.7405+o(1)}$ candidates before the line test. Summing over the two residues cancels $d^2$, and summing over factorizations loses only a divisor factor. This gives the second part of (127) since $1.03525+.7405-.7934=.98235$. Markov and C130 concentration prove the median equivalence as in C131, with the original threshold $-K X^{-.5933}$ for some fixed $K>0$. The sign on the remaining rows is open, as is the neighborhood conclusion.

## C2. The degree cost of removing the selector is sharp, even on binary flags

Here is a limitation on [C131 (126)](pass-131.md), together with a way past it if a positive denominator is retained. Both statements are rowwise. They leave the **base** [C120](pass-120.md) bill unchanged, with [$x'$ balance and the original filters](pass-115.md), $v_2\Theta$ also under the projection, the same composite training, prices, truncation and matched debit. In particular the tests below do not multiply a projected term by a new filter inside the bill.

Fix any fourth role and start of C131 and freeze its $q=q_n$ candidate positions. Put $a_i=(\log Q_i)/B$, $B=2L$, $r=X^{-.00002}/B$,
$$
 p(x)=q^{-1}\sum_{i=1}^q a_i x_i,\qquad F(x)=(r-p(x))_+^4,\qquad
 \epsilon=\frac{X^{.0001}N^2}{(Bq)^4}\qquad(x\in\{0,1\}^q).
$$
Here $1/2\le a_i\le 1$ and $q\gg N/L^3$, $q\ll N$, so $\epsilon=X^{-1.00022+o(1)}$. Paying $\epsilon$ per start before the factor $(Bq)^4$ fits the required sum. Suppose a real polynomial $P$ in these flags satisfies, with fixed $0<c<C$,
$$
       c F(x)-C\epsilon\le P(x)\le C F(x)+C\epsilon
                       \qquad\text{for every binary assignment}.
$$
Then
$$
    \boxed{\displaystyle
       \deg P\gg_{c,C}\sqrt r\,\epsilon^{-1/4}=X^{.250045+o(1)}.}        \tag{128}
$$
This matches C131's exponent after taking $d=\lceil X^{.250045} L\rceil$ there (the same error proof works). The lower bound is for **universal flagwise** approximation, even if the polynomial is nonsymmetric and the log weights differ. Only the actual prime assignment enters (126). Other assignments need not be arithmetically realizable or preserve the certificate. This is not a lower bound on what an arithmetic argument can prove.

### Average independent bits only in the obstruction argument

Put $\mu=q^{-1}\sum_i a_i$ and take independent Bernoulli bits of common parameter $z\in[0,1]$. After multilinearization $A(z)=\mathbb E P(x)$ is a polynomial of degree at most $\deg P$. Jensen gives $\mathbb EF(x)\ge(r-\mu z)_+^4$. For $z\le r/\mu$, expansion of the fourth centered moment gives
$$
       \mathbb E|p-\mu z|^4\ll z^2/q^2+z/q^3=o(\epsilon)
$$
by the singletons vanishing and $2(.50016)+.00004=1.00036>1.00022$. For $z>r/\mu$, monotonicity bounds $\mathbb EF$ by its value at $r/\mu$. Thus $A$ satisfies the same two inequalities with $F$ replaced by $(r-\mu z)_+^4$ and larger fixed constants.

### A fifth difference across the boundary

Suppose along a sequence that $D=\max(\deg P,\lceil r^{-1/2}\rceil)=o(\sqrt r\,\epsilon^{-1/4})$. Let $z(\theta)=\sin^2(\theta/2)$, $\theta_0=2\arcsin\sqrt{r/\mu}$, and
$$
        G(t)=D^4 r^{-2} A\big(z(\theta_0+t/D)\big).
$$
This is a trigonometric polynomial in $t/D$ of degree at most $D$. Since $D\sqrt r\ge1$ and $|z(\theta_0+t/D)-z(\theta_0)|\ll\sqrt r\,|t|/D+t^2/D^2$, we have $|G(t)|\ll(1+|t|)^8$ on the real line with a uniform constant. Also $|G^{(5)}(t)|\ll1$ on $|t|\le1$: take a fixed smooth $\psi$ supported in $[-2,2]$, equal to one on $[-1,1]$. Integrate $G(t-v)$ on $[-\pi D,\pi D]$ against
$$
       \frac{1}{2\pi D}\sum_j(ij/D)^5\psi(j/D)e^{ijv/D}\,dv .
$$
By orthogonality this gives the derivative. Twelve finite differences on the coefficients bound the kernel by $O((1+|v|)^{-12})$ there, since each difference costs $O(1/D)$ and $|1-e^{iv/D}|\gg|v|/D$. The integral is bounded as claimed.

For any sufficiently small fixed $h>0$, $G(0),G(h),\ldots,G(4h)$ are all $o(1)$ since $D^4\epsilon/r^2=o(1)$. But $G(-h)\gg h^4$ eventually because the sine-squared derivative on the left segment is $\gg\sqrt r$. The fifth forward difference at $-h$ thus has magnitude $\gg h^4$, contradicting its $O(h^5)$ derivative bound for small enough $h$. This proves (128).

### A polylogarithmic rational alternative, not a polynomial bound

Put $\delta=X^{-.25006}$, $J=\lceil\log_2(1/\delta)\rceil$, $m=\lceil L\rceil$, and
$$
      U(t)=\prod_{j=0}^J(t+2^{-j})^m,\qquad
      R(t)=\frac{t^4U(t)^2}{U(t)^2+U(-t)^2}.
$$
The denominator is strictly positive for real arguments. For $\delta\le t\le1$ one scale $2^{-j}$ lies between $t/2$ and $t$. Hence $|U(-t)/U(t)|\le3^{-m}$; the other factors can only reduce this ratio. Consequently
$$
            \sup_{|t|\le1}|R(t)-t_+^4|
                   \le\delta^4+3^{-2m}=o(\epsilon)
$$
by symmetry and the trivial bound near zero. Both numerator and denominator have degree $O(L^2)$. Thus on the **actual** flags the test
$$
          \sum_n(Bq_n)^4 R(r-p_n)\ll X^{1.0001}N^2
$$
is equivalent to [C131 (126)](pass-131.md) and hence to the original repriced fourth upper. The denominator is evaluated separately on each start; replacing it with an average or bounding the numerator alone is not licensed. No bound for this sum has been obtained.

**Mutual checks.** C2 checked the integrated quadratic sums, weighted kernel estimate, two norm regimes, bandwidth and absolute collision price. C1 checked the individual tolerance, Bernoulli symmetrization, localized fifth difference and rational suppression. These checks are internal.
