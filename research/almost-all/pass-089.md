# A089: Pricing the high odd tail and filtering with fifth roots

## A1. Pay both odd tails from order 15, without a joint law

Use [A088](pass-088.md)'s **physical** square-box notation. Define $D_{13}$ to be its $D$ with both counts at most 13: the $7\times7$ odd-count table with only $(1,1)$ removed. Then
$$
 \limsup (D-D_{13})<.017701,\qquad
 \boxed{\liminf\rho\ge-.004,\quad\limsup D_{13}\le.231
         \quad\Longrightarrow\quad\liminf Z>.000299.}              \tag{1}
$$
The hypotheses are open. They are compatible with the product benchmark, where $\rho\to0$ and even the whole nuisance $D$ tends to less than $.22959$. The point is that **the remaining nuisance involves finitely many factor counts**; the joint sign $\rho$ here still uses all orders.

### Why a two-tag estimate fits

Bound $D-D_{13}$ by the two marginal odd tails from 15, with no independence. By A088 the physical marginal on each count event agrees to $o(1)$ with the corresponding single-integer law $dM_i=F_i^2\,d\nu_i/J_i$ of [A087](pass-087.md). Only now do we add tags. Their long combined level would **not** be available by simply tagging the full two-coordinate distribution.

Take $z=.205$ and $w_p=(1-\log_Y(p)/z)_+$. For an integer in the one-coordinate law with $k\ge15$ prime factors,
$$
 h=\sum_{p\mid n}w_p\ge k-\log_Y(n)/z\ge T-o(1),\quad T=15-1/z,
 \qquad B(n)=\sum_{p\ne q,\ p,q\mid n}w_pw_q\ge h(h-1).
$$
The last sum is ordered. On either side $B F_i^2$ expands as a divisor test of exponent $2z+2t<.744$ with divisor-bounded coefficients. Thus A087's signed divisor argument gives $\int\mu B\,dM_i=o(1)$: exactly half its limiting price lies on odd orders. Consequently
$$
 \int 1_{\Omega(n)\ {\rm odd},\ \Omega(n)\ge15}\,dM_i
       \le \frac{\int B\,dM_i}{2T(T-1)}+o(1).                      \tag{2}
$$

For evaluating this one-coordinate moment there is a small extension to A087's complete count. For squarefree $d$ the annulus estimate on the norm can use error
$O(3^{\omega(d)}(\sqrt{Y/d}+1))$. At each split prime take the union of the two Gaussian prime lattices by inclusion-exclusion, at inert primes the lattice of multiples of the rational prime, at 2 the ramified prime lattice. Each intersection over the distinct primes is a Gaussian ideal of norm at least $d$, a rotated square lattice. Counting boundary squares gives the asserted error; the density is still $g_Q(d)$. Thus after divisor weights and A069's pre-sieve the summed error is power saving through this larger level. Linear counts still cost $O(1)$ per modulus. The repeated-factor deletion still costs $o(1)$ since $B\ll L^2$. We may therefore compute $\int B\,dM_i$ by the A087 independent divisibility calculation on one side.

### A finite-difference bound

Put $A=z/t$ and $f(s)=1+b(1-2s)$ up to $s=1$, zero to its right. Use the affine continuation to all $s<0$ solely for an upper bound. For distinct tags with $x=\log_Y(p)/t\le y=\log_Y(q)/t\le A$, conditioning on both leaves the second difference
$\Delta_x\Delta_y f(s)$ on indices coprime to $pq$, with $\Delta_x f(s)=f(s)-f(s+x)$. By orthogonality, relative to the original second moment, the resulting cost is bounded by
$$
 \frac{\int_{\mathbb R}(\Delta_x\Delta_y f)^2\,ds}{1+b^2/3}
       +O((\log L)^{O(1)}/L)
 =\frac{2(1-b)^2 x+4b^2x^2y-\frac43b^2x^3}{1+b^2/3}
       +O((\log L)^{O(1)}/L).
$$
Indeed first integrate on $[0,1]$ by the uniform harmonic estimate and partial summation, dropping the coprimality restriction in the nonnegative numerator. Extending below zero can only increase it. The three nonzero intervals then have lengths $x,y-x,x$ with breakpoints $1-x-y,1-y,1-x,1$; the middle value is $2bx$. This also covers tags longer than the root radius.

The error sums to $o(1)$ against the two harmonic prime masses. Integrate the displayed main bound against
$2(1-x/A)(1-y/A)\,dx\,dy/(xy)$ on $0<x<y<A$. The prime harmonic limit is valid first away from zero, then at zero because the numerator is $O(x)$ for $x\le y$ (summing the smaller tag first gives $O(\delta(1+|\log\delta|))+o(1)$ for $x\le\delta$ by partial summation). It gives
$$
 \int B\,dM_i\le
 \frac{\frac53(1-b)^2 A+\frac{43}{270} b^2 A^3}{1+b^2/3}+o(1).
$$
For example the inner integration before the factor two gives $2(1-b)^2(y-y^2/(2A))+b^2(14y^3/9-y^4/A)$. Substitution into (2) gives (1) by A088's identity.

~~~python
from fractions import Fraction as F
z=F('.205'); T=15-1/z
def cost(t,b):
 A=z/F(t); b=F(b)
 return (F(5,3)*(1-b)**2*A+F(43,270)*b*b*A**3)/((1+b*b/3)*2*T*(T-1))
p=cost('.16666','.185')
q=cost('.12499','.164')
assert p<F('.00734516') and q<F('.01035516')
assert (1-F('.004'))/4-F('.231')-p-q>F('.000299')
~~~

## A2. Two frequencies pay all but the six-factor bill on the original marker

Use [A088 A2](pass-088.md)'s **original** $.499$ sample at $y=.1635$, with no change to the floor, marker, cell or ordinary row normalization. Let $D_1=x$, $D_j=D_j(y)$ for $2\le j\le6$, so the gross $G=\sum D_j$ and $v_j$ are as there. For $h=1,2$ put
$$
 c_h(j)=\cos(2\pi h(j-1)/5),\quad
 R_h=\sum_j c_h(j)D_j,\qquad r_h=\sum_j c_h(j)v_j,\qquad E_h=R_h-r_h .
$$
Either residual has the two-short-projection representation of A088 (2) with $U=W_y c_h(\Omega(P))$, $u=r_h$: its proof applies termwise on these six orders. The **separate** one-sided tests
$$
 \liminf E_1\ge-.816,\qquad \liminf E_2\ge-.816
 \quad\Longrightarrow\quad \liminf x>.000574
$$
would suffice. They are not proved. On any sequence with $x\to0$, at least one of the two residuals must be below $-.8167$ at each sufficiently large scale, not necessarily the same one throughout.

Indeed the real fifth-root filter gives
$$
          5(x+D_6)=G+2R_1+2R_2 .
$$
Here $D_6$ is the **only** remaining composite bill, and [A084](pass-084.md)'s direct switch gives $\limsup D_6\le (2/.2489)v_6<.00004489$. Use the original $G$ lower of $2.494819696238$ from A086. The replay below gives
$$
              \liminf\{5x-2E_1-2E_2\}>3.26687143.
$$
The sum of the two real modes is an exact rewriting of a prime-or-six count after the gross term. Thus it is the possibility of bounding the **individual** frequencies that matters, not an independent gain on that sum by Fourier orthogonality. Each mode includes genuine prime terms.

### Which mode carries parity bias?

For diagnosis only, on the six **shape volumes** make the nonnegative parity deformation $v_j\mapsto v_j(1+\lambda(-1)^{j-1})$, $|\lambda|\le1$, corresponding to the sign of a prime norm in [A087](pass-087.md)'s toy coupling. No physical distributional claim is being made. Then the two residuals are $\lambda A_h$ with
$$
         -.303193<A_1<-.302995,\qquad 2.80318<A_2<2.80334.
$$
The anti-parity endpoint kills prime pairs but **raises** the first mode. Only the second mode fails the proposed cut, by a large margin. Conversely even the endpoint doubling prime pairs passes both cuts. Thus progress on the first frequency alone is a poor test against this particular obstruction.

### Outward replay

Use [A088](pass-088.md)'s original $p,q,M,N,S$ (volumes of orders 2 through 7 at $y=16350$). The scaled cosines are rounded down using $2236067977<10^9\sqrt5<2236067978$, checked by squaring. When negating, use the opposite endpoint except for the exact constant.

~~~python
p=[S]+p[:5];q=[S]+q[:5]
c=[4000000000,1236067977,-3236067978,-3236067978,1236067977]
def lo(h,sgn,rev=0):
 s=0
 for j in range(6):
  a=c[j*h%5]
  if rev^(sgn and j%2):a=-c[j*h%5]-int(j%5!=0)
  s+=a*(p[j] if a>=0 else q[j])
 return s//4000000000
r,s=lo(1,False),lo(2,False)
C=up(2*N*q[5],24890)
assert (r,s,C,M+2*(r+s)-5*C)==(521379939188,-135241845181,44889788,3266871435312)
assert (lo(1,True),-lo(1,True,1),lo(2,True),-lo(2,True,1))==(
 -303192658628,-302995001997,2803181526776,2803330785863)
~~~

**Mutual checks.** A2 checked A1's extended annulus estimate, two-tag differences, parity cost and rational thresholds. A1 checked A2's six-order support, filter identity, projection inheritance and all rounded cosine and sign bounds. Both approve.

**Milestone 50/100 (+0).** The two finite-count reductions do not yet pay their joint sign or frequency errors. Neither a toy parity deformation nor a sum of Fourier modes is a genuine-pair theorem.
