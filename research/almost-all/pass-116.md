# A116: One-sided square-tile tests and grouped character sums on the short blocks

## A1. A one-sided diagonal test with no reverse sieve loss on the omitted tail

Use [A115](pass-115.md)'s actual tiles and $B=10000$. First keep its **original** $h,d$, shifting the loss to the adverse side $h_-=(-h)_+$. Put $K=\mathbb E h_-^2/\mathbb E d$. Let $p_{6+}$ denote the true prime-$P$ mass among $.066$-rough squarefree $Q$ of order at least six, in [A095](pass-095.md)'s units. We get the joint test
$$
 \limsup K\le100\quad\Longrightarrow\quad
 \liminf(x+p_{6+})>.3341.
$$
Indeed if $p-v\ge.465$ in a limit then [A115 (3)](pass-115.md), Jensen on $h_-$ and $m\le29.404+o(1)$ force $K\ge10000(.465)^2/(29.404-7.40036-.465)>100$ in that limit. Use $p+x+p_{6+}\ge8.20115-o(1)$ from A095 and $v<7.402$. Thus with this test a failure $x\to0$ would force the actual high-order tail above **3.15 times** its volume ($v_{6+}<.106019$ by A095); a tail at most $2.5v_{6+}+o(1)$ would instead give $\liminf x>.069$.

### Change the omission set, not the tile size

For $z=.066,.052$ call a norm special if squarefree, composite and $Y^z$-rough, **all orders included**. Let $p_z$ be that full prime-$P$ mass and $v_z=\sum_{j\ge2}v_j(z)$. Use the same [A114](pass-114.md) one-site $U_z$ with just $b_0=2z$, so the norm labels stop at $\exp(2zR_0)<Y^z$. Keep the actual presieved sites except the prime-$P$ special-$Q$ sites, with no isolation, and use (1) of A115 there with $U_z,m_z,v_z$ to form $h_z,d_z$. Write $K_z=\mathbb E(h_z)_-^2/\mathbb E d_z$. Then
$$
 \boxed{\begin{array}{c|c|c}
 z& \limsup K_z\le &\text{then }\liminf x>\\\hline
 .066&200&.042\\
 .052&300&.093\\
 .052&360&.0115
 \end{array}}
$$
On $x\to0$, necessarily $\liminf K_{.066}>227$ and $\liminf K_{.052}>368$. These two are **new** tests. Neither estimates the original $\Gamma$ nor gives the centered $R_*$ goal. The gain is that adding the tail to the omission set debits its volume rather than a sixfold upper price. The $.052$ choice also changes the divisor weight.

### Only the one-position transfer is needed

Let $G_z$ be the A114 denominator on this support. Use A114 (3) on $1,U_z$ only. The linear and norm costs are unchanged; the transfer of $U_z,U_z^2$ uses at most $2R_0$ and has the same moving slack. In particular we do **not** need the old $Z^2$ to fit the new support. Every omitted site contributes exactly one to both one-position sums. The uniform tile count of A105 and $\log P,\log Q=L+O(1)$ thus give
$$
 \mathbb E h_z=v_z-p_z+o(1),\quad
 B\mathbb E d_z=m_z-p_z+o(1),\quad
 12-o(1)\le m_z=(LV_w)^2/G_z\le\frac{1.5}{1.781z(.5-z)}+o(1)
$$
by A114's denominator estimates and A115's unrestricted lower. No second moment of the isolated marks is used. The same A067/A095 direct sieve at $.2499$ gives $l_z-o(1)\le p_z+x\le u_z+o(1)$; repeats cost a power on this fixed floor. Use the following outward values:

|$z$|$l_z$|$u_z$|upper $v_z$|upper $m_z$ in the limit|
|---|---|---|---|---|
|.066|8.20115|8.805|7.50729|29.404|
|.052|10.76565|10.829|9.79782|36.154|

Hence the denominator stays positive. If $x$ tends to a value $\le t$ then $\liminf p_z\ge l_z-t$; Jensen on the negative part gives a limiting lower $B(l_z-t-\overline v_z)^2/(\overline m_z-l_z+t)$ whenever $l_z-t>\overline v_z$, with bars the two upper entries. Here is the replay using A095's $N=200000$ delay arrays $l,H$ through $6N$ with $S=10^{15}$; for the volume use A101's upper recursion through the last possible order. The tested lower ratios have strict slack.

~~~python
from fractions import Fraction as F
def check(z,a,b,v,m,tests):
 a,b,v,m=map(F,(a,b,v,m));t=49980
 assert F(2*N*l[t*N//z],t*S)>a and F(2*N*H[up(t*N,z)],t*S)<b<12
 assert F('1.5')/(F('1.781')*F(z,N)*(F('.5')-F(z,N)))<m
 Z=[0]*(N+1);V=0
 for j in range(z,N+1):Z[j]=up(N*S,j)
 for i in range(2,N//z+1):
  T=[0]*(N+1);s=0
  for j in range(i*z,N+1):s+=Z[j-z];T[j]=up(s,j)
  Z=T;V+=Z[N]
 assert F(V,S)<v
 for k,r in tests:
  p=a-F(r);assert p>v and 10000*(p-v)**2>k*(m-p)
check(13200,'8.20115','8.805','7.50729','29.404',[(200,'.042'),(227,0)])
check(10400,'10.76565','10.829','9.79782','36.154',[(300,'.093'),(360,'.0115'),(368,0)])
~~~

None of these adverse-side uppers is proved. The implication is for the square box in aggregate, not for an individual square.

## A2. Keep some characters together on the actual quadratic roots

We improve [A111](pass-111.md)'s upper with [A112](pass-112.md)'s overlap, on the **original** $.499$ cell, block units and prime-bearing votes:
$$
 \boxed{\begin{aligned}
 10.8028< e <14.1785 &\quad\text{off blocks of negligible weight},\\
 W_* &\le 7.96063-x-H_*+o(1),\\
 V_1 &\le 7.96844-x-H_*+o(1).
 \end{aligned}}                                                    \tag{A2.1}
$$
Here $H_*=\mathbb E\min(f_0-x_0,g)$ and $V_1$ is unchanged from [A114](pass-114.md). The last line uses the $.007810$ approximation; the desired $.24218$ does **not** follow. The new ingredient is a larger sampled AP range for the **specific** divisor tests on genuine $P$, not a theorem about arbitrary residue choices or a distribution law conditioned on prime $Q$.

### Precisely where the residue is used

Use [A108 (A2.2)](pass-108.md) with smooth $f$ and the same complete blocks of length $h=\lfloor X^{.45}\rfloor$. Replace the unrestricted moduli by $q=Wj\le X^{.1418}$ with $j$ squarefree, coprime to $W$, the part on primes through $w=L^{4000}$ of size $X^{o(1)}$ (a fixed subpower envelope), and all other primes split for $-m$ and at most $X^{.045}$. Replace the maximum by a **sum over the reduced roots**
$$
             P\equiv mr^2+b\bmod W,\qquad (P-mr^2)^2+mr^2\equiv0\bmod j ,
$$
where $k\equiv b\bmod W$. These are at most $2^{\omega(j)}$ classes for each $r$. The conclusion with any fixed divisor powers and arbitrary log savings still holds. In particular above $w$ each root on any subproduct $a\mid j$ has the form $F_\lambda(r)=mr^2+\lambda r$, $\lambda^2\equiv-m\bmod a$. Duplicate parametrizations are harmless in upper bounds. Inert primes above $w$ need not be sieved since a hit would divide $P$.

Use A108's smooth explicit formula, induction and prime-power errors, summing moduli to the new cutoff. Conductors $d\le X^{.14013}$ can be treated exactly as in [A111](pass-111.md): that argument bounds the contributions after summing absolute values over primitive characters, and the multiples still cost $O(L^2/d)$ unweighted. If treating the removed moduli instead, their trivial total has arbitrary log savings as there. To insert divisor weights and root multiplicities on this range one can first bound the **whole** AP discrepancy with a single maximum root, without divisor weights, then use Cauchy as in A108; the larger conductors below save a power even with these costs.

For the new primitive conductors $d\asymp X^\delta$, $.14013\le\delta\le.1418$, take $T=X^{.55001}$. Suppress fixed log powers, divisor factors and dyadic endpoints in $X^{o(1)}$. On a strip of real parts $\beta$ of width $1/L$ put $t=1-\inf\beta$ and $D=2\delta+.55001$. For $\beta\ge1/2$ the number of zeros in the dyadic family up to this height is at most $X^{n+o(1)}$, with
$$
 n=2.40001Dt,\qquad
 n\text{ replaceable by }3Dt/(1+t)\text{ if }\beta\le.7465 .
$$
Use [Koukoulopoulos (1.2)](https://arxiv.org/pdf/1405.6592#page=2) and [Montgomery's estimate as stated in Lemma 5.2 with divisor one](https://hub.hku.hk/bitstream/10722/75437/1/content.pdf#page=10). Split strips at the displayed cutoffs. The squared cost of A108's ordinary Cauchy and interval thickening on $\beta\le.7465$ has exponent at most
$$
 \max\big\{.001+D-1,\ .001+(3D/1.2535-2)\cdot.2535\big\}<-.00024,
$$
using trivial counts below $1/2$. On $\beta>.863$ A111's absolute sum costs exponent $\le(2.40001D-1).137-\delta<-.002$.

In the middle $\beta$ range put $\tau=.2255$. Remove **characters** with more than $X^\tau$ zeros on the strip by the ordinary Cauchy argument. There are at most $X^{n-\tau+o(1)}$ such characters. Hence their squared cost is at most
$$
 X^{2n-\tau-2\delta-2t+.001+o(1)} .
$$
Indeed sum the absolute contributions of each primitive character with factor $X^{-\delta+o(1)}$ after multiples, and use A108's thickening on the resulting individual second moments. The exponent without $o(1)$ is below $-.00075$; first maximize at $t=.2535$, then at $\delta=.1418$.

### The grouped moment for the remaining characters

For each $d$ choose a divisor $a$ supported on the split primes above $w$ with $X^{.004}\le a\le X^{.045}$. Take a single such prime if available, else accumulate the smaller ones until crossing the lower threshold. This is possible since the remaining small-prime part of $d$ is subpower. Write $d=ac$ with $(a,c)=1$ and group $a\asymp A$ dyadically. For each $\chi_c$ keep the sum over $\chi_a$ **inside** the absolute value, with conjugate root factor $\overline{\chi_a}(F_\lambda(r))$. The primitive character is $\chi_a\chi_c$, and only the retained characters and zeros occur. Drop the common factor of modulus at most one from $\chi_c$ and enlarge to all choices of $\lambda$ on $a$ before averaging the square; the restrictions of being a reduced root and of having a chosen lift on the other factors cannot increase that nonnegative bound. After summing multiples there is a factor $X^{-\delta+o(1)}$. Cauchy over $(d,\chi_c,\lambda)$ costs their count $\ll X^{2\delta+o(1)}/A$ in the **square**, leaving $X^{o(1)}/A$ times the sum of the grouped second moments.

For each group first use Cauchy inside the smooth zero integrals and sum the complete blocks. Because the root factor is fixed over **all** shifts on its row, this bounds the moment by a constant times
$$
 \frac1{RH}\sum_r \Psi(r/R)\int \Phi(u/H)
   \left|\sum_{\chi_a,\rho}\overline{\chi_a}(F_\lambda(r))
                       (mr^2+u)^{\rho-1}\right|^2 du ,
 \qquad R=\sqrt X,\quad H=X^{.499}.
$$
Here $\Psi,\Phi$ are nonnegative fixed smooth majorants on enlarged compact intervals, the first away from zero. Each shifted $f$ has bounded overlap and the original sampled area has order $RH$; one may drop the fixed row progression for this upper.

Take two terms, set $\Delta=|\gamma-\gamma'|$ and factor out $O(X^{-2t})$. For $\Delta>X^{.501+\epsilon}$ integrate in $u$ repeatedly to save arbitrary powers. Otherwise the row kernel is
$$
 \ll X^{O(\epsilon)+o(1)}
        \left(\frac{q_0^{-1/2}}{1+\Delta}+X^{-.227}\right),
 \qquad q_0=\operatorname{cond}(\overline{\chi_a}\chi'_a).
$$
Indeed expand the periodic product evaluated at $F_\lambda$ in its normalized finite additive Fourier series modulo $a$. Its zero coefficient is $\ll a^{o(1)}q_0^{-1/2}$: at each nonprincipal component the two distinct linear roots give a Jacobi sum of size $\le\sqrt\ell$ (by the Gauss sum identity, or size one for inverse characters); trivial components have average at most one. The continuous normalized zero-frequency integral is $O((1+\Delta)^{-1})$ by the first derivative. For nonzero Poisson indices truncate to $0<|j|\ll X^\epsilon a(1+\Delta)/R$ by smooth decay. Each normalized integral is $O((1+\Delta)^{-1/2})$ by the second derivative of $\log(mr^2+u)$ on scaled rows. The Fourier coefficients repeated modulo $a$ have squared sum $\le1$ per period by Parseval, so their absolute sum over these indices is
$$
 \ll X^{O(\epsilon)}
 \sqrt{a(1+\Delta)/R}\sqrt{1+(1+\Delta)/R}.
$$
Multiplying, the result is $\ll X^{O(\epsilon)}\sqrt{a/R}\sqrt{1+X^{.501}/R}\ll X^{-.227+O(\epsilon)}$. Thus no uniform pointwise bound on the nonzero Fourier coefficients is needed.

For each fixed first term, on the zero mode the unit-height count gives $O(L^2)$ after summing over zeros for each second character. The conductor factors sum to $\ll X^{o(1)}\sqrt A$, since each $q_0\mid a$ supports at most $q_0$ quotient characters. On the other modes there are at most $O(A X^\tau)$ second terms. Summing first terms by density and restoring Cauchy proves the squared cost bound
$$
 X^{n-2t+O(\epsilon)+o(1)}
                \left(A^{-1/2}+X^{\tau-.227}\right).
$$
Here $n-2t<.000171$, so both save a power for sufficiently small fixed $\epsilon$. This finishes the claimed AP estimate. The grouping relies on the specified polynomial roots; it would not justify a maximum over unrelated residues.

### Return to the actual hinge

Use the two norm sieves at $.14179$ in A108–A111 with smooth integral errors below $.00001$. The pre-sieve and $W$ fit the slack; the same main term and square deletion give the range in (A2.1). Use $(Z-12.50)_+\le (e-12.50)_++(f_0-x_0-g)_+$, then A111's convex interpolation and the **within-block** minimum of A112. Replay with A095's outward arrays at $N=200000,S=10^{12}$ through $4N$.

~~~python
from fractions import Fraction as F
t,z=28358,9000
a,b=2*N*l[t*N//z]//t,up(2*N*H[up(t*N,z)],t)
assert (a,b)==(10802989389505,14178275437761)
p,q=F('10.8028'),F('14.1785')
assert F(a,S)*F('.99999')>p and F(b,S)*F('1.00001')<q
assert F('7.125691')+(q-F('12.50'))*(F('12.481977')-p)/(q-p)<F('7.96063')
~~~

**Mutual checks.** A2 checked the one-site transfer, enlarged support of omissions, sign of Jensen's bound and both outward volume and ratio computations. A1 checked the sampled AP grouping, exceptional characters, Fourier kernel, exponent arithmetic and interpolation.

**Milestone 50/100 (+0).** The grouped estimate lowers an actual aggregate cap but does not control the required two-composite hinge. Neither the new square tests nor any individual-start guarantee is proved.
