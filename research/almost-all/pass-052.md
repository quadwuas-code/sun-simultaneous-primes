# A052: Affine Fourier restrictions and a pooled enrichment test

Continue [A051](pass-051.md): $m>0$ fixed squarefree, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, same smooth windows, legal cell and $U$. These are proposed internal deductions.

## A1: Extend the homogeneous restriction to arbitrary intercepts

Keep A051's signed Gram setup, $X^{.3266}\le J\le X^{.3275}$, $X^{1/3}\ll Y\ll X^{1/2}$, $YV\asymp X$, $R=\sqrt V/J$, $T=X^{.01}$, and $\rho=J^3T^2/X$. For each $j,q$ and nonzero primal vector $|w|\ll R$ choose **arbitrarily** up to $X^{.007}$ intercepts $b\bmod q$. Delete every Gram edge touching a center with $w\cdot a=b\bmod q$ for one such choice. These edges together save a power in units $YX/T^2$, even in absolute value. This is not a bound for generic off-diagonal correlations.

### The local affine-line correlation

Use A051's notation at $p\mid q$, $p\ge5$, $w\ne0\bmod p$, with the possible CRT rescaling of $b$. Write the frequencies as $\lambda l+b l'$ with $l$ annihilating $w$ and $l'(w)=1$, $l\ne0$. For a short unit $\beta$ the projections of the parabola after multiplication by $\beta^{-1}$ have the form
\[
 Ar^2+Br,\quad Cr^2+Dr
\]
with $A=-mL_1(\beta)/N\beta$, $B=L_2(\beta)/N\beta$ as in A051 and $AD-BC\ne0$. Nonunits vanish. The normalized local Fourier coefficient at a nonzero frequency is $p^{-2}$ times the complete exponential sum on this parabola plus $O(p^{-2})$ as in A051. Correlate the coefficients for $\beta,\beta'$ by summing their product, the second conjugated, over the primitive frequencies on the line. We claim the absolute correlation is
\[
 \ll p^{-2-1/8}+p^{-2}1_{H_p(\beta')=0}
\]
with exactly A051's polynomial for the covector $l$. At $b=0$ this follows from A051 (the zero frequency is excluded). Otherwise all frequencies are nonzero and the total error from the local corrections costs $O(p^{-5/2})$ by quadratic Gauss bounds. Orthogonality in $\lambda$ leaves $p^{-3}$ times a sum over
\[
 Ar^2+Br=A'r'^2+B'r'
\]
with phase, up to a nonzero multiplier, $Cr^2+Dr-C'r'^2-D'r'$. The trivial estimate suffices for $H_p=0$, in particular when $A=A'=0$. If just one quadratic coefficient vanishes, substitute the resulting quadratic expression for the corresponding variable. Its own second projection has nonzero quadratic coefficient by invertibility. The new phase is genuinely quartic. Three differencings give $O(p^{7/8})$: in the normalized eighth power use Cauchy on the three shifts, for which only a zero shift allows a nonzero complete linear average since $p\ge5$.

Suppose now $AA'\ne0$ and $H_p\ne0$. Translating $r=x-B/(2A)$ and similarly $r'$ gives $x^2-(A'/A)y^2=c\ne0$, since $H_p\ne0$ excludes equality of the two vertex values. The new phase has linear terms with coefficients $D-BC/A\ne0$ and its negative primed counterpart. Take $z^2=A'/A$ in the quadratic extension if necessary and put $u=x+zy$, $v=x-zy=c/u$. In the split case $u$ ranges over the multiplicative group of the prime field, and otherwise over a coset of the norm-one group. The phase is constant plus a Laurent polynomial on $u$ of degrees $\pm1,\pm2$, with at least one nonzero linear or reciprocal-linear coefficient by the invertible change of variables.

### Elementary eighth moment on the conic

Parameterize the coset by multiplication by a fixed element times $t$ in the corresponding group $G$. In the split case use the four coordinates $t,t^2,t^{-1},t^{-2}$. In the nonsplit case use the two prime-field coordinates each of $t,t^2$ in the extension. The inverse powers are their conjugates, and the expression is a nonzero prime-field linear functional on these four coordinates up to a constant (in the nonsplit case the paired terms are traces). Summing eighth powers of the absolute character sums over all $p^4$ such functionals gives $p^4 E_4$, where $E_4$ counts equal coordinate sums of two ordered quadruples from $G$.

The first two power sums and their reciprocal counterparts determine the elementary symmetric quantities $e_1,e_2,e_3/e_4,e_2/e_4$, since 2 is invertible. If $e_2\ne0$ there are at most $24$ matching quadruples. There are only $O(p^3)$ quadruples with $e_2=0$: the last entry is determined linearly except when the first three sum to zero, giving $O(p^2)$ exceptional triples and a free last entry. In this case one can choose the matching product $e_4\in G$ in $O(p)$ ways and again have at most $24$ possibilities per product. Hence $E_4\ll p^4$. The orbit of any nonzero functional under multiplication of $t$ by $G$ has size $\gg p$, since the stabilizer has order at most two from the powers $1,2,-1,-2$. Every orbit member gives the same absolute sum. Thus each nontrivial sum is $O(p^{7/8})$, proving the local claim.

### Reassemble and delete

Let $h$ be the product of primes of $q$ other than $3$ at which $w$ is nonzero. For a given intercept discard the restrictions at the other primes before opening the square. As in A051 the cost per discarded prime is $O(p^{-1})$. At the retained primes open the square and apply the local claim. A051's simultaneous polynomial-root count still applies since the exceptional polynomial is unchanged. This gives
\[
 \begin{aligned}
 \sum_{a:\ a\cdot w=b\bmod q}|f_{j,q}(a)|^2
 &\ll X^{O(\epsilon)} J^{-1}(Y/T) h^{-9/8}
        \sum_{d\mid h}d^{1/8}(Y/d+\sqrt Y)\\
 &\ll X^{O(\epsilon)} J^{-1}(Y/T)
              (Y/h^{9/8}+\sqrt Y/h).
 \end{aligned}
\]
The summed cost uses $q/h\le3(w_1,w_2,q)$ and
\[
 \sum_{0<|w|\ll R}(w_1,w_2,q)^{9/8}\ll X^{o(1)}R^2 .
\]
Indeed the contribution for $d\mid q$ dividing both coordinates costs $O(d^{9/8}(R/d)^2)$ by lattice counting, and vanishes when $d$ is too large. Sum over $j,q$ and the chosen intercepts. The selected energy divided by $Y$ is bounded by
\[
 X^{.007+O(\epsilon)}
 \left(\frac{R^2Y}{J^{9/8}}+\frac{R^2\sqrt Y}{J}\right)
 \ll X^{.007+1-(25/8)(.3266)+O(\epsilon)}
 =X^{-.013625+O(\epsilon)}.
\]
After A051's previous deletions the absolute row and column norms in units $X/T^2$ are $\ll X^{o(1)}\rho\ll X^{.0025+o(1)}$. Cauchy with the selected energy on one end and [A048](pass-048.md)'s full energy on the other proves the claimed power saving. The initial flagged edges already save by A051.

## A2: Pool the actual three-through-nine-factor mass

[A050](pass-050.md) pays a substantial upper-sieve price on four and five factors before asking for a comparatively sharp estimate on triples. Here is a different test. It retains the **entire** rough bad population and can tolerate more than twice its modeled density. The new population and signed sum are **not** A050's.

Take $z=.103$, $\theta=.32665$, $\delta=.2399$, $U$ unchanged. On squarefree $P$ with $P^-(P)\ge X^z$ let $S$ be total $\Theta(Q)$ mass, $C$ its part with $\Omega(P)\ge3$, both in the original smooth cell. Write $\gamma(P)$ for the indicator of this latter factor shape, not including $\Theta(Q)$. Since $P\le 3X$, it has from three through nine factors. Define
\[
 V=\sum_{r=3}^9 V_r(1),\qquad
 E_C=-\sum_{d>X^\delta}\mu(d)\log d\,
         \langle\gamma(P)1_{d\mid Q}\rangle ,
\]
where [A049](pass-049.md)'s unordered simplex volumes now use minimum exponent $z$.

All nine-or-fewer shapes here with at least three factors permit the **same** signed distribution as A050. Group the least factor alone on the short side of [A047](pass-047.md), giving $\beta=.103,\alpha=1/3$ in limiting exponents. Each remaining group has bounded factorial multiplicity, and there are still only a fixed number of log-linear comparisons. The short zero-mode loss of A039 is at most $-.103/2+\delta\epsilon$, the $B/S$ term of A047 at most $.995-.103/2$ or its other smaller costs (here $S$ in that reference denotes conductor scale); the $SF$ terms are at most $\max(.75+\delta,.5+1/6+1.25\delta)<.99$. Nonunit, boundary and repeated-prime costs remain negligible by the arguments cited in A050. Thus [A038](pass-038.md)'s ordinary derivative evaluation, summed over these finite shapes, gives
\[
 C/U=V+E_C/U+o(1).
\]
In particular, the large-divisor remainder concerns precisely the offsets counted by the new mask.

By the untagged linear sieve at [A049](pass-049.md)'s genuine norm-prime level, with the A050 functions $l,u$,
\[
 \liminf S/U\ge 2l(\theta/z)/\theta>4.747194,\quad
 \limsup S/U\le 2u(\theta/z)/\theta<6.163101,\quad
 2.285786<V<2.287789.
\]
It follows that **either** of the following upper estimates suffices for $\liminf (S-C)/U>0$:
\[
 \boxed{\limsup C/(VU)\le 2.075}\qquad\text{or}\qquad
 \boxed{\limsup E_C/U\le 2.459}.
\]
Indeed $2.075(2.287789)<4.747194$ and $2.459+2.287789<4.747194$. This would give the positive fraction of rows in [A033](pass-033.md) with $\gg X^{.49}/L^2$ offsets in the unmasked windows, now with $\Omega(P)\le2$. Such successes also count at weight at least $1/2$ in A050, since two exponents through $.210$ cannot total $1+o(1)$. The converse inclusion is unnecessary and not asserted.

The **unconditional** estimates using $C\le S$ are still only
\[
 \limsup C/(VU)<2.697,\qquad \limsup E_C/U<3.878.
\]
Failure with $(S-C)/U\to0$ would require enrichment above $2.075$ on this aggregate. That is not a measured enrichment and not in itself contradictory.

### Outward replay

Use the same delay-equation bins as A050. For $V_r$ use $V_r(t)=t^{-1}\int_{(r-1)z}^{t-z}V_{r-1}(v)\,dv$ above threshold $rz$ and zero below. On bin $[j/N,(j+1)/N]$ use the right endpoint in the denominator and the left for the integral upper limit in lower bounds; interchange for upper bounds.

~~~python
N,S,t,z = 20000,10**12,6533,2060
up = lambda a,b:(a+b-1)//b
l = [0]*(4*N+1)
h = l.copy()
L = [S]*(4*N+1)
H = L.copy()
for j in range(2*N+1,4*N+1):
    i = j-N
    l[j] = l[j-1]+L[i-1]//i
    h[j] = h[j-1]+up(H[i],i-1)
    if j>3*N:
        L[j] = L[j-1]+l[i-1]//i
        H[j] = H[j-1]+up(h[i],i-1)
M = 2*N*l[t*N//z]//t
R = up(2*N*H[up(t*N,z)],t)
def bound(hi):
    q = up if hi else lambda a,b:a//b
    Z = [0]*(N+1)
    for j in range(z,N+1):
        Z[j] = q(N*S,j+1-hi)
    V = 0
    for r in range(2,10):
        U = [0]*(N+1)
        B = 0
        for j in range(r*z,N+1):
            if hi: B += Z[j-z]
            U[j] = q(B,j+1-hi)
            if not hi: B += Z[j-z]
        Z = U
        if r>=3: V += U[N]
    return V
assert (M,R,bound(False),bound(True)) == (
    4747194833007,6163100828735,2285786293537,2287788806104)
~~~

**Mutual checks.** A2 checked the affine conic cases, orbit moment, exceptional quadruple bound, CRT savings and Gram normalization. A1 independently reproduced all four integers and both sufficient inequalities and checked the switch on the enlarged factor support. Both approve these proposed internal deductions.

**Milestone 50/100 (+0).** No further prime level, two-factor or simultaneous-prime theorem. The tests concern the fixed-kernel family only; neither provides a bound on [A011](pass-011.md)'s actual deficient set or joint success with B or C.
