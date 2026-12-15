# A053: Signed cancellation of quotient-frequency models and a conditional parity test

Continue [A052](pass-052.md) in the same legal residue cell and smooth windows: fixed squarefree $m>0$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$. These are proposed internal deductions.

## A1: Remove coherent neighboring phases in the Gram form

Use the [A050](pass-050.md) Gram kernel $W_j$ with nonnegative bandlimited spatial majorant $w_j$ as there, and A052's $J,Y,V,R,T,\rho$, $D=\sqrt V$. In the **full** Gram form, including all neighbors and extending $\overline{f_{j,q'}(a')}$ by zero off its primitive support, replace that second coefficient by any one model
\[
       M c_{j,q,q'} e(n_{j,q}\cdot a'/q'),\qquad
       M=J^{-3/2}\sqrt{Y/T},\quad
       |c_{j,q,q'}|\le1,\quad |n_{j,q}|\ll D.
\]
Here $n$ belongs to the primal lattice and the model is evaluated on **all** additive residues $a'\bmod q'$, not just primitive ones. It can depend on the first denominator and sector, but $n$ is common to all neighboring denominators and independent of the first numerator. The scalar $c$ can impose arbitrary cuts on the denominator pair, including the small-gcd condition.

The resulting signed aggregate is $O(X^{-.0032}YX/T^2)$. Thus one can subtract a sum of up to $X^{.003}$ such models per $j,q$ at power-saving cost. The scale $M$ is the root mean square envelope from [A048](pass-048.md). This is a cancellation theorem for the models, not an approximation theorem for the actual short coefficients.

### Sum the neighboring numerator exactly

By additive orthogonality in $a'$, for fixed $j,q,q',a$ the sum against the exponential in the model equals
\[
 q'^2\sum_{w} w_j(n+q'w)e((n+q'w)\cdot a/q),
\]
where $w$ runs over the primal lattice. The spatial bump is uniformly bounded, and $|w|\gg RX^\epsilon$ can be discarded at arbitrary power savings, since $|n|\ll D$ and $w_j$ has rapid decay beyond scale $D$.

For $w=0$ sum $f_{j,q}(a)e(n\cdot a/q)$ first over $a$. By inversion this is the physical kernel $F_{j,q}(n)$ of A048 including the modulus weight. It is zero if $n$ is a local nonunit; otherwise
\[
 |F_{j,q}(n)|\ll X^{O(\epsilon)}(\sqrt Y+Y/q).
\]
Indeed $|C_q(\beta n)|\le X^{o(1)}q^{-1}\sum_{d\mid q,\ d\mid P(\beta n)}d$, where the condition uses the local $k,r$ coordinates of the product. At every prime of $d$ the leading part of $k+mr^2$ as a polynomial in $\beta$ is a nonzero quadratic form since multiplication by $n$ is invertible. [A051](pass-051.md)'s parallel-line count therefore costs $\ll X^{o(1)}(\sqrt Y+Y/d)$ per divisor, including a possible factor 3 by a constant loss. Since $\sqrt Y\ll J$, summing this bound with $O(TJ)$ first sectors and moduli, $O(J)$ neighbors and $O(MJ^2)$ prefactor costs $\ll X^{O(\epsilon)}\rho\sqrt{T/J}$ after division by $YX/T^2$.

### Apply the affine restriction to nonzero spatial shifts

For fixed $j,q,w\ne0$, put
\[
 C_w(b)=J^{-1}\sum_{q'\asymp J} c_{j,q,q'}(q'/J)^2
                    w_j(n+q'w)e(q'b/q).
\]
Then $\sum_{b\bmod q}|C_w(b)|^2\ll1$ by Parseval, since a residue has bounded multiplicity among $q'\asymp J$. The nonzero part is bounded by
\[
  J^3\sum_{j,q,a,w\ne0}
             M |f_{j,q}(a)|\,|C_w(w\cdot a)|.
\]
Apply Cauchy with $M$ on one side. The sum of its squares is $\ll X^{O(\epsilon)}YR^2$ by the spatial truncation. On the other side apply A052's affine-line estimate **at each intercept** and sum using Parseval above. The same divisor average in $w$ gives
\[
 \sum_{j,q,a,w\ne0}|f_{j,q}(a)|^2|C_w(w\cdot a)|^2
 \ll X^{O(\epsilon)}YR^2
       \left(Y/J^{9/8}+\sqrt Y/J\right).
\]
This also holds for $R<1$, with the sum empty if $RX^\epsilon$ is too small. Dividing by $YX/T^2$, our estimate is at most
\[
 X^{O(\epsilon)}\rho R^2
      \left(\sqrt Y/J^{9/16}+Y^{1/4}/\sqrt J\right)
 \ll X^{O(\epsilon)}
 \left(J^{7/16}T^2/\sqrt Y+\sqrt J\,T^2/Y^{3/4}\right).
\]
The exponents before losses are bounded by $(7/16)(.3275)+.02-1/6<-.00338$ and $.3275/2+.02-1/4<-.066$. This proves the claim. The residual signed Gram term for the actual coefficients remains open.

## A2: Test parity on a new positive sample

Set $z=.0585$, $y=.240$, $\theta=.32665$, $\delta=.2399$. On squarefree $P$ with least factor $\ge X^z$ use $w(P)=(1-\ell/2)_+$ with $\ell$ counting factors through $X^y$, and zero elsewhere, as in [A050](pass-050.md) but at these new cutoffs. Define
\[
 M=\langle w(P)\Theta(Q)\rangle,\quad
 R=\frac{\langle\mu(P)w(P)\Theta(Q)\rangle}{M},
 \qquad R_0=\frac{\langle\mu(P)w(P)\rangle}{\langle w(P)\rangle}.
\]
The symbols $M,R$ here are local to A2. Since $z+4y>1$, there are at most four factors on the positive support. With $M_i$ the part of $M$ with $\Omega(P)=i$, we have the exact relation
\[
               2M_2=M(1+R)-2M_4.
\]
The lower sieve and marker integral of A050 give $\liminf M/U>1.266388$. The switched upper price is still $2/\delta$ for four factors by [A047](pass-047.md) grouping the least alone as in A050; in particular $.995-.0585/2<.99$, and the repeated-slot, nonunit and short zero-mode savings are still strict. With $\mathcal V_i$ denoting the unordered weighted volume for $i$ factors, $\mathcal V_4<.05809846$. Thus
\[
 \boxed{\liminf R\ge-.235}
 \quad\Longrightarrow\quad
 \liminf 2M_2/U\ge .765(1.266388)-4(.05809846)/.2399>.000075.
\]
This would give the [A033](pass-033.md) positive-fraction conclusion with $P$ a squarefree **semiprime** and $Q$ prime.

### A comparison without conditioning on prime $Q$

In contrast the actual unconditioned ratio in this cell satisfies
\[
 R_0=\frac{-1+\mathcal V_2-\mathcal V_3+\mathcal V_4}
            {1+\mathcal V_2+\mathcal V_3+\mathcal V_4}+o(1),
 \qquad \liminf R_0>.014.
\]
Indeed set $d=1$ in the switched count [A032](pass-032.md): its common normalization for these unconditioned shapes is $I_X/(LW\varphi(W))$. For two factors the larger slot has exponent $\le .9415+o(1)$, so take $\kappa=.942$; A032's exponent at $\delta=0$ is at most $.971<.99$. The three- and four-factor shapes also satisfy this bound, grouping the least factor alone. For a single prime use A047's genuine $\Theta(P)$ distribution at $d=1$, dividing by $\log P=L+O(1)$. Repeated factors are negligible as above. Consequently the one-sided comparison
\[
                  \boxed{\liminf(R-R_0)\ge-.249}
\]
would suffice. This is a test for how far the mean Möbius sign falls on imposing primality of $Q$. It does **not** follow from the unconditioned calculation.

### Outward replay

Use A050's delay lower sum and A052's volume bins, with $V_r$ the all-large volume at threshold $y$. For each $r=2,3,4$ add to $V_r(1)$ the contribution of one smaller factor, $\frac12\int_z^y V_{r-1}(1-a)\,da/a$, to get $\mathcal V_r$.

~~~python
N,S,t,z,y = 20000,10**12,6533,1170,4800
up = lambda a,b:(a+b-1)//b
l = [0]*(6*N+1)
h = l.copy()
L = [S]*(6*N+1)
H = L.copy()
for j in range(2*N+1,6*N+1):
    i = j-N
    l[j] = l[j-1]+L[i-1]//i
    h[j] = h[j-1]+up(H[i],i-1)
    if j>3*N:
        L[j] = L[j-1]+l[i-1]//i
        H[j] = H[j-1]+up(h[i],i-1)
M = 2*N*l[t*N//z]//t
M -= sum(up(N*H[up(N*(t-j),z)],j*(t-j-1)) for j in range(z,y))
def volumes(hi):
    q = up if hi else lambda a,b:a//b
    Z = [0]*(N+1)
    for j in range(y,N+1):
        Z[j] = q(N*S,j+1-hi)
    V = []
    for r in range(2,5):
        U = [0]*(N+1)
        B = 0
        for j in range(r*y,N+1):
            if hi: B += Z[j-y]
            U[j] = q(B,j+1-hi)
            if not hi: B += Z[j-y]
        V.append(U[N]+sum(q(Z[N-j-1],2*(j+1-hi))
                          for j in range(z,y)))
        Z = U
    return V
assert M == 1266388066240
assert volumes(False)==[1965229286072,965887841255,57982730612]
assert volumes(True)==[1965906064102,966632940853,58098451855]
~~~

**Mutual checks.** A2 checked the neighboring transform, physical polynomial bound, affine restriction, Cauchy normalization and exponents. A1 independently reproduced all seven integers, both comparison margins, and checked the unconditioned switch and parity identity. Both approve these proposed deductions.

**Milestone 50/100 (+0).** No new level, parity estimate conditioned on prime $Q$, or two-factor or simultaneous-prime theorem. These are fixed-kernel estimates, not estimates on [A011](pass-011.md)'s actual deficient set or an intersection with high-half routes.
