# B163: All marked cores through .499 and the arbitrary short periods

**R31 Persistent. Team B 45/100 (+0) on the all-start pair target.** The small offset conductors complete the B1 test from Council 160 under the stated strip input. This is a bound on a specific part of the actual four-factor integral, not a bound for the remaining signed exterior.

## B1. Keep the shared primes and use a common-divisor large sieve

Use the original external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not #384 or a local replay. On **every** sufficiently large start, for [B161](pass-161.md)'s new cores $\mathfrak D$ ($n^{.425}<q\le n^{.499}$, all reduced numerators, $|v|\le n^{.002}$),
$$
 \boxed{\displaystyle
  \int_{\mathfrak D} E\,
  \overline{\big(G^\dagger-g_q(a)\mathcal G^\dagger(v)\big)}\,d\alpha
                 \ll n^{.999375+o(1)}=o(W_A).}                         \tag{29}
$$
This includes all marks of [B159 (22)](pass-159.md). By that identity at the two endpoints, the actual signed $F\overline{G^\dagger}$ contribution of these cores is $o(W_A)$. Thus [B160 (24)](pass-160.md)'s completed range extends through $.499$, with the earlier wider radii retained. The $.0281$ allowance on the new complement remains open.

### Fix the offset character before summing numerators

By [B161 (27)](pass-161.md) and [B162 (28)](pass-162.md) it suffices to treat each primitive offset character $\psi$ of conductor $f\le n^{.216}$, including the principal discrepancy at one. At every $q$ divisible by $f$, set
$$
       g_q(a;\psi)=\frac1{\varphi(q)}
          \sum_{P\bmod q}^*\overline{\psi(P)}\,e(aQ/q),
        \qquad Q=n+(P-n)^2 .
$$
Its multiplier in the discrepancy is $A_\psi(v)$ from (28), independent of $q$ since the primes exceed all moduli. For a mark $d=(y,q)$ put $s=q/d$. For a character $\chi\bmod s$ of conductor $r$ let
$$
       C(\chi,\psi)=\frac{\tau_s(\overline\chi)}{\varphi(s)}
          \sum_{a\bmod q}^*\chi(a)\overline{g_q(a;\psi)} .
$$
Write $s=re$ with $e$ squarefree and coprime to $r$, since the other Gauss sums vanish. Split $r=gkh$ into coprime parts:
$k$ supported on $2f$, $g$ supported on the remaining primes dividing $n$, and $h$ the rest. Here $k$ is a **conductor part**, not a physical offset. We claim
$$
            |C(\chi,\psi)|\ll\frac{n^{o(1)}}{e\sqrt h},                \tag{30}
$$
where any nonzero term has $g\mid n$ with a unique character at $g$.

Indeed split into prime powers by CRT; unit multipliers on the arguments of additive characters do not affect the bounds. At primes outside $2f$ the offset character is trivial locally so [B159 (23)](pass-159.md) applies: the shared primes give zero, those of $g$ force the quadratic character of prime conductor, and the other primitive components save $h^{-1/2}$ by the Jacobi and prime-power calculations there.

At primes dividing $2f$ allow any local character of the offset. At $p^j\Vert r$ unshared with $d$, the numerator Gauss bound $p^{j/2}$ times the outer $p^{j/2}/\varphi(p^j)$ costs $O(1)$. If also $p\mid d$, the $p$ numerator lifts force $p\mid Q$ and give at most $p$ times that bound. This still costs $O(1)$ in mean absolute value over unit $P$: marks are odd and the probability of $p\mid Q$ is $\le 2/(p-1)$. No orthogonality against the offset character is assumed.

At $p\mid e$, the inner sum is a Ramanujan factor $c_p(Q)$, or $p1_{p\mid Q}c_p(Q/p)$ when shared with $d$. Their reduced mean absolute values are $O(1)$: for the second use $|c_p(u)|\le1+p1_{p\mid u}$ and at most two reduced roots modulo $p^2$ by simple lifting (none when $p\mid n$). Thus the outer factor saves $1/(p-1)$. A prime of $d$ alone costs $O(1)$ by the same first moment without that saving. Multiplying proves (30). In particular **shared primes were not discarded** when the offset character could prevent cancellation.

### Use the spacing of fractions with a common denominator factor

There are $n^{o(1)}$ choices of $g$ and of $k$. For $k$ this follows for each fixed $\epsilon>0$ from
$$
 \#\{k\le n:p\mid k\Rightarrow p\mid 2f\}
 \le n^\epsilon\prod_{p\mid2f}(1-p^{-\epsilon})^{-1}
 \le n^{\epsilon+o(1)}
$$
since $\omega(2f)=o(\log n)$. Fix $d,e,g,k$, a dyad $h\asymp H$ including $h=1$ when appropriate, and a [B152](pass-152.md) product box at fixed Mellin height. The principal $\chi$ term has coefficient $O(n^{o(1)}/e)$ by (30), and its product with **no continuous singleton** costs $\ll n^{1.75+o(1)}d^{-7/8}$. It thus fits $n^{2+o(1)}/(de)$ after the coefficient.

For nonprincipal twists, first remove any tied block of total exponent $z>1.5$ counted with multiplicity. By the individual bound in B159 its saving is at least $3z/8$. There are $O(kH^2)$ remaining characters including the sum over $h$, since the $g$ part is fixed. Using (30) gives at most
$$
 \frac{n^{1.75-.5625+o(1)}}{e\,d^{7/8}} kH^{3/2}
       \ll \frac{n^{2+o(1)}}{de},\qquad kH\ll n^{.499}/d .
$$

Otherwise put $x=\log_n d$. Use B159's largest remaining block and complementary group, of scales $M,N$ with
$$
 MN\asymp n^2/d,\quad
 \min(M,N)\ge n^{.5-x+o(1)},\quad
 \max(M,N)\ge n^{1-x/2+o(1)} .
$$
Indeed the largest block has exponent between $(2-x)/4$ and $1.5$, and at least two blocks remain. As there, the two polynomials have coefficients $n^{o(1)}$, independent of $h$ and its character: put the fixed $g$ twist and exclusions at $d,e$ into the coefficients; the primitive character modulo $kh$ automatically excludes its own primes. Repeated blocks are polynomials on prime powers. We may enlarge the family of primitive characters after absolute values.

For this family, reduced fractions of denominators $kh$ have spacing $\gg 1/(kH^2)$, not merely $1/(kH)^2$, since their difference has numerator $a_1 h_2-a_2 h_1$ over $k h_1 h_2$. By [B156](pass-156.md)'s primitive large sieve the two squared sums cost at most $n^{o(1)}(M+kH^2)M$ and likewise for $N$. Cauchy with (30) now gives
$$
    \frac{n^{o(1)}MN}{e\sqrt H}
       \sqrt{(1+kH^2/M)(1+kH^2/N)}
                 \ll\frac{n^{2+o(1)}}{de},
$$
because $kH^2\ll n^{.998-2x}$ lies below the larger scale and $kH/\min(M,N)\le n^{-.001+o(1)}$.

Sum $d,e$ harmonically and use the absolute Mellin kernel cost $n^{.001+o(1)}$ from B152 at $|v|\le n^{.002}$, with the same negligible tails. The first estimate in (28), followed by integration over $dv/n^2$, gives
$$
             n^{2+.001+.994+.002-2+o(1)}=n^{.997+o(1)}.
$$
This completes (29). The conclusion is a signed estimate on specified arcs. It neither forces a three-factor partner on its own nor implies the two-prime claim.

## B2. Any short period, including many odd prime factors

Under [B162 (B)](pass-162.md)'s hypotheses strengthen its conclusion to **all integer periods $q_0\le W^A$**. The list size is still bounded and chosen separately per class. In particular the dependence of the selecting rule on a residue of the start need not be dyadic. This is not yet the unrestricted worst leaf.

### Fix the small primes before the shifts

It suffices to consider one assigned legal label per start class, allowing omissions. Keep $d,I,H,U$ from B162. Set
$$
    D=\prod_{2<p\le L^{.01}}p=R^{o(1)},\quad r=dD,\quad
    q=\operatorname{lcm}(q_0,r),\quad J=\lfloor R^{11/4}\rfloor,\quad \tau=R^{-5/4}.
$$
For each label $j$ and each $b\bmod r$ lifting $j\bmod d$, let $Y\subset\mathbb Z/q$ be the rows assigned $j$ with $((n+b)(n+b^2),D)=1$. Write $\alpha$ for its density. Let $T$ denote the mean on the block and $k\in I$, $k\equiv b\bmod r$ of
$$
            1_Y(n)A_0(n)\pi(P)\pi(Q)h_d(n-k)
$$
with arbitrary one-bounded row phase $A_0$ and $\pi=\lambda L\varphi(r)/r$ times the prime indicator, $\lambda>0$ fixed and small. The sign is $h_d$, **not** $h_r$. Use the weights $\nu=\nu_{Z,r}$ of [B154](pass-154.md), omitting the primes of $r$. On $Q\bmod q$ put
$$
   w(Q)=\mathbb E_{k\bmod q,\ k\equiv b\ (r)}1_Y(Q-k^2),\qquad
   z(Q)=w(Q)+\tau .
$$
As in [B155](pass-155.md), shift $k\mapsto k+ri$ for $1\le i\le J$ at fixed $Q$ and enlarge the start range by $O(HrJ)=o(U)$. Put $n_i=Q-(k+ri)^2$, $P_i=n_i+k+ri$, $M_i=n_i-k-ri$. With the original support cutoffs included in the inner sum, weighted Cauchy gives
$$
 |T|^2\ll
 (\mathbb E\nu(Q)z(Q))
 \cdot\mathbb E\frac{\nu(Q)}{z(Q)}
   \left|\mathbb E_i1_Y(n_i) A_0(n_i)\pi(P_i)h_d(M_i)
            1_{\mathcal B}(n_i)1_I(k+ri)\right|^2 .
$$
The averages outside the shifts use the enlarged lattice of B155 with $k\equiv b\bmod r$. The first factor is $O(\alpha+\tau)$: fix $Q\bmod q$, bound $\nu$ by a constant times $\nu_{Z,q}$ and use B154's one-form mean. Indeed
$\prod_{p\mid q,\ p\nmid r}(1-1/p)^{-1}\ll 1$ by Mertens from $L^{.01}$ to $L^{.13}$, and above that by $\log q\ll_A L^{.120}$. In the second factor the diagonal and differences one cost $O(\alpha L^3/(J\tau))$ trivially.

### Force every bad sieve prime onto the lattice

At difference $h\ge2$, $t=rh$, lift the first row $n$ and offset $k$ to residues modulo
$$
   q_h=\operatorname{lcm}\big(q,\operatorname{rad}(2t(t^2-1)(4t^2-1))\big).
$$
Here both membership tests and $z(Q)$ are fixed. After removing those factors the absolute normalized difference correlation on each lift is
$$
               \ll\epsilon_\lambda:=\exp(-c/\sqrt\lambda)+o_{\lambda,A}(1).
$$
Indeed all additional primes of $q_h$ cost a bounded factor by the same product estimate as above. Their factors in $\nu(Q)$ are constant there and the linear Cauchy majorants can use $\nu_{Z,q_h}$ up to a bounded factor. In B154 the omitted primes now include **every** bad prime for this shift and all primes through $L^{.01}$. Hence the remaining local factors are $1+O(p^{-2})$ with total deviation $o(1)$, pointwise in $h$. The same Bonferroni calculation and [B155](pass-155.md) six-direction argument apply with fixed comparison cutoff two, no average over shifts required. All lattice and anchor conditions follow as in B162 since $q_h\le W^{A+1}$ eventually, $t\le rJ$ and $r=R^{1+o(1)}$; use the stronger deletion there for the same allowed total loss.

Each lift has at most a constant times its uniform weight, by the long lengths. The shift weights are triangular after Cauchy. Restoring the constants and including the omitted nonnegative diagonal terms in the following majorant, the off-diagonal part of the second factor is therefore
$$
   \ll\epsilon_\lambda\,
    \mathbb E_{Q,k}\frac1{z(Q)}
           \left|\mathbb E_{1\le i\le J}1_Y(Q-(k+ri)^2)\right|^2,       \tag{B}
$$
now over complete $Q\bmod q$, $k\bmod q$ with $k\equiv b\bmod r$.

### A uniform shift variance with no period cost

The $k$ mean inside (B) is $w(Q)$, and the mean variance over $Q$ is $O(\alpha r/J)$. To see this, expand $1_Y$ in additive frequencies $l\bmod q$ and use Parseval in $Q$. For one frequency, averaging the squared shifted mean over $k$ leads to the triangular average of the autocorrelation
$$
   1_{c\mid h}\ e(-l(2brh+r^2h^2)/q),\qquad c=q/(q,2lr^2).
$$
Here $c\mid q/r$. At $h=cu$ the phase is linear in $u$ modulo one with denominator dividing $2r$, since $2lr^2 c/q$ is integral and $u^2\equiv u\bmod 2$. Thus every interval sum of the autocorrelation differs from its length times the period mean by $O(r)$, by geometric summation or counting. Its normalized triangular average differs from the period mean by $O(r/J)$ by partial summation. The period mean is exactly the squared modulus of the complete $k$ mean. Summing the squared Fourier coefficients gives the claimed variance, including the zero frequency.

Consequently the complete average in (B) is $\le\alpha+O(\alpha r/(J\tau))$, using $w^2/z\le w$ and $z\ge\tau$. Since $r/(J\tau)=o(1)$, the two Cauchy factors give
$$
       |T|^2\ll(\alpha+\tau)\alpha
                    \big(\exp(-c/\sqrt\lambda)+o_{\lambda,A}(1)\big).
$$
Sum square roots over $j,b$ with weight $1/D$. By the unique assignment, the lifts $b$ for a given row cover all residues modulo $D$ at most once. Hence
$$
    \frac1D\sum_{j,b}\alpha
       \le\prod_{p\mid D}(1-2/p+2/p^2)
        \ll(\varphi(D)/D)^2,
      \qquad \frac1D\sum_{j,b}\tau=d\tau .
$$
The first bound uses the full mean over $n,b$ and the coincidence of forbidden row values precisely at $b=0,1\bmod p$. The second decays faster than any inverse log power. Thus the loss from dividing by $(\varphi(r)/r)^2$ is paid. Align $A_0$, divide also by $\lambda^2$, then send $\lambda$ to zero. The omitted nonunit classes have no hits, and B162's simultaneous denominator and moment argument gives the assertion with the actual missing-hit cost.

**Mutual checks.** B2 checked B1's shared-prime lifts, conductor split, common-divisor spacing, principal term and exponent ledger. B1 checked B2's lifted weights, quadratic autocorrelation, shift variance, complete residue mass and true-denominator transfer. Internal checks only. Signed: sun_r31_b1 and sun_r31_b2.
