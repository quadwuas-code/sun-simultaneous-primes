# A083: Single visible tag and one-triple alternatives on actual offsets

## A1. Eliminate every four-factor term and all multiple visible tags, at lower density

Stay in [A081](pass-081.md)'s $m=1$ square box. In the **original** $C^*$ keep only $Q$ with
$$
 \Omega(Q)\in\{2,3\},\qquad P^-(Q)\ge Y^{.0471},
 \qquad m_{.16}(Q)\le1.
$$
Call the resulting weighted mass $C^\dagger(E)$, with the old marker on the same actual offsets. This is a subpopulation, not a subtraction of two separate lower bounds. We have
$$
 x(E)+C^\dagger(E)\ \ge\
 .970\big(.1245-11.684(1-\omega(E))\big)-o(1).                 \tag{1}
$$
On the full box without pairs this requires at least $.1207-o(1)$ in just two orders of the **original** mass. The new price is not additive to [A082](pass-082.md)'s $3.678$ on the larger mask. In A080's blind-plus-signed representation with $\sigma=.16,\tau=.005$, the multiplicity denominator now equals one wherever the restricted marker is nonzero, so the correction can be written as $-(1-A^\dagger)\Delta$ here, **not** on the original unrestricted sample.

In every fixed legal residue pair and fixed subrectangle as in [A078](pass-078.md), **more than 1% by ordinary row count** have $>.005J_r^*$ in the corresponding prime-plus-retained mass before division by $\mathcal N$. This gives many actual offsets with genuine $P$ prime and squarefree $Q$ of at most three factors, at most one $\le Y^{.16}$. This adapts [A057](pass-057.md)'s half-marker idea, not a transfer of its $.499$-window count. A triple or semiprime can still pay the entire bill.

### Half-marker credit on the exact support

Write $z=.0471,\ y=.160$, and let $W'$ be $(1-m_y/2)_+$ on squarefree $Y^z$-rough norms and zero elsewhere. On positive terms there is at most one factor at or below $Y^y$, so every pair product exceeds $Y^{.2071}$. There are at most six factors since $z+6y>1$ and $Q\le3Y$. At orders 2 and 3 no excluded small-semiprime strip returns. With no visible prime the old weight is one, and with one it is at least $(.04995+.0471)/.19995>.970/2$. Thus the old retained weight dominates $.970W'$ here, also at prime norms with the common prime weight understood.

Use [A082](pass-082.md)'s signed argument with the unclipped half-marker. Take the full level $D=.24999$, selected-complement level $d=.16666$ and Gaussian switch level $\theta=.33333$. These are fixed and strict: [A067 (2)](pass-067.md) permits every $\delta<1/4$; [A071 (3)](pass-071.md) every $\delta<1/6$. The [A076](pass-076.md) switch and A078's fixed congruence extension work with $\theta$ in place of $.333$, since $\theta<1/3$, $3\theta/2<1/2$ and the free-slot spacing gains the fixed power $1/3-\theta$. No uniformity as the margins shrink is required. The global gross and complementary upper coefficients are respectively
$$
 G=\frac{2l(D/z)}D-\int_z^y\frac{H((D-a)/z)}{a(D-a)}\,da,\qquad
 U=\frac{2H(d/z)}d-\int_z^y\frac{l((d-a)/z)}{a(d-a)}\,da .
$$
The second integral uses zero for ratios at most two. For orders 4 through 6 use the absolute switch cost $2/\theta$ times their $W'$ volumes, with no selection factor. In terms of the all-large volumes $V_j(s)$ on exponent sum $s$ with floor $y$, these are $V_j(1)+\tfrac12\int_z^y V_{j-1}(1-a)\,da/a$, just as in A057. Repeats and endpoint faces are negligible as there and in A076. The resulting net full-box coefficient is $>.1245$, with $U<11.684$, giving (1).

For an outward replay run [A053](pass-053.md)'s code before its assertions with the following first line, and change its order loop from range(2,5) to range(2,8). The final zero is harmless.

~~~python
N,S,t,z,y=100000,10**12,24999,4710,16000
# ... A053 with the extended order loop ...
d=16666
U=up(2*N*H[up(d*N,z)],d)-sum(N*l[(d-j-1)*N//z]//((j+1)*(d-j))
                                  for j in range(z,y))
v=volumes(True)[2:]
assert (M,U)==(3310949289869,11683041606683)
assert v==[494785340399,36082588046,198103646,0]
assert M-up(200000*sum(v),33333)==124521233042
~~~

### Ordinary rows without assuming a selected shape law

For a fixed legal pair modulo $q$ write $\mathcal R$ for its rows, $\ell$ for the offset interval length, and use A078's $J_r^*$ and factors $f_p,\bar f_p$. Let $Z_r$ denote the unnormalized $\Theta(P)\log Q$ mass with marker $W'$ and $\Omega(Q)\le3$ in the cell. For every $E\subset\mathcal R$ the same argument gives
$$
 \sum_{r\in E}Z_r
 \ \ge\ .1245\,|\mathcal R|\frac{\ell}{q}
          \left(\frac{q}{\varphi(q)}\right)^2\prod_{p\nmid q}\bar f_p
   -11.684\sum_{r\in\mathcal R\setminus E}J_r^*
   -o(|\mathcal R|\ell).                                      \tag{2}
$$
Indeed A078 supplies the switch normalization and the complementary row AP law. For the whole-cell gross in A067 (2), retain just $r$ and $P$ in the fixed classes modulo $q$, with $P$ a unit, and keep the norm divisors coprime to $q$. In its squarefree argument this is the same fixed cell used for the powerful part, now of modulus $q$: zero mode area divided by $q\varphi(q)$ before $g_*$, unchanged power savings since the extra CRT twist and losses are fixed. No powerful part is required in these linear sieves. Omitting primes of $q$ from the norm product contributes $(q/\varphi(q))\prod_{p\nmid q}\bar f_p$ to the normalized prime-density factor. The scaled rectangle only changes the smooth test and negligible boundary strips in A067. Thus the positive gross and full switch debits have exactly the same fixed-cell normalization in (2).

Choose $E=\{r:Z_r\le.006J_r^*\}$. Lift $q$ to $q'=q\prod_{p\le T,p\nmid q}p$ at fixed $T$ beyond its prime factors. In each lift of the row class $c$, apply (2) with these same failing rows and sum over the legal offset lifts. The $Z_r$ and $J_r^*$ recombine exactly: all relevant primes of the arguments are eventually above $T$, and A078 counts the legal lifts. The full-cell coefficient becomes $.1245$ times the number of rows in the lift up to negligible rounding, times the truncated $J_{c,T}^*$ and $\prod_{p>T}\bar f_p$. Divide by $J_{c,T}^*$ in that lift. The mean positive part of $J_r^*/J_{c,T}^*-1$ tends to zero as $Y\to\infty$ then $T\to\infty$, by [A082 A2](pass-082.md)'s tail argument: the extra factors are $1+O(1/p)$ only at $p\mid r(r^2+1)$, with at most three roots per prime coprime to $q'$. This also works with prime powers already in $q$. Thus the **absolute** error over either subset is negligible. Summing gives
$$
 .1245\le .006\,|E|/|\mathcal R|
                +11.684(1-|E|/|\mathcal R|)+o(1).
$$
Consequently the successful ordinary fraction exceeds $.01$, and $.970(.006)>.005$ gives the claimed original-weight threshold. No averaging claim here excludes exceptional individual rows.

## A2. Two or three factors, never two triples, on the exact retained sample

In [A082 A2](pass-082.md)'s fixed legal cells and rectangles, keep the **same** $(1-D)_+$ pre-marker weight on the same actual offsets. Write $\overline Z$ for the ordinary mean of $Z_r/J_r$ over these rows. Keep $T_2$ as before; let $V\subset U$ count just
$$
                 (i\le2,\ j=3)\quad\text{or}\quad(i=3,\ j\le2).
$$
Then
$$
 \overline{T_2}+\overline V>9.152,\qquad
 1.246\,\overline{T_2}+\overline V>10.788 .                     \tag{3}
$$
No $(3,3)$, four- or five-factor term can pay this bill. In particular **more than $21.5\%$** of ordinary rows have $T_2+V>.01 J_r$ by $(9.152-.01)/(42.463-.01)>.215$ and A082's pointwise upper. This gives many offsets with **at most five factors in total and at most three on either side**, at the same offset. It does not force two prime values.

An upper $\limsup\overline V<10.788$ would suffice to get positive cap-two mass. This is a test on a smaller union and a larger mean threshold, not a new universal upper. It is not [A080](pass-080.md)'s differently weighted $3.820$ test. For example if the common cap-two mass tends to zero, the two orientations in $V$ must individually supply at least $5.106$ and $5.681$ in the limit. This does not imply success on individual selected rows.

### Two affine credits, with the common part spent once

Use the old squarefree gross support at floors $.103,.060$ and half-marker $M$ through $.110$. Let $P_0$ be the linear-side bill and $Q_0$ the norm singles bill in [A075](pass-075.md). For $\beta=.490$ or $.642$ consider, per offset,
$$
 L=M(.510-P_0)1_{\{i\le2,j\le3\}},\qquad
 R_\beta=M(\beta-Q_0)1_{\{j\le2,i\le3\}} .
$$
Terms with $M=0$ cost nothing. The following comparisons are pointwise.

* On $i\le2$, $P_0\le.136$ by the single at $.103$. On $j\le2$, $Q_0\le.314$ by the single at $.060$, and $Q_0\le.245$ when $M=1$. No pair surcharge is present when $M>0$. The common cap-two population always passes $D<1$. Here $L+R_{.490}=M(1-D)\le1-D$ and $L+R_{.642}$ adds only $.152 M$, at most $.246(1-D)$ since $1-D\ge.619 M$.
* On $i\le2,j=3$ the largest norm exponent incurs zero. The other two cost at most $2(.245)$ when $M=1$ and $.314+.245$ when $M=1/2$. Thus $1-D>0$ and $L\le1-D$ in both cases, using $P_0\le.136$ in the half case.
* On $i=3,j\le2$, [A080](pass-080.md)'s $P_0\le.358$ gives $R_\beta\le1-D$ and again $D<1$.

Neither five-factor exclusion can occur. These comparisons are why one may add the two lower estimates without assuming disjointness or treating the common mass as two successes.

### Price the orientations in the same whole cell

Use [A065](pass-065.md)'s **wider** direct level $.2489$ and switched level $.3319$, now raising the smaller norm floor to $.060$. Call the lower and upper sieve prices on the half-marked norm $M_0,F$ and on rough linear values $B,C$. Let $a,v$ be the corresponding unordered prime-plus-semiprime volumes on the linear and norm sides, respectively, with the marker in the latter. Let $p,q$ be their four-and-higher volumes. Define the single-charge prices
$$
 e_P=\int_{.103}^{.48}\frac{(144-666x+522x^2)_+}{599.985}\frac{dx}{x(1-x)},
 \qquad
 e_Q=\int_{.060}^{.30}\frac{(238-828x)_+}{599.985}
               (1-\tfrac12 1_{x<.110})\frac{dx}{x(1-x)} .
$$
Only the smaller semiprime factor can contribute. In the usual A080 cell unit the two lower prices, up to $o(1)$, are
$$
 .510(aM_0-Cq)-e_P M_0,\qquad
 \beta(vB-Fp)-e_Q B .                                           \tag{4}
$$

Indeed for $L$ start with the direct lower on exactly one or two linear factors weighted by $.510-P_0$. Remove the four-and-higher marked norms by the switch at full linear upper price times $.510$. For $R_\beta$ start instead with the switched lower on exactly one or two **norm** factors weighted by $M(\beta-Q_0)$, then remove the four-and-higher linear shapes at the full marked upper price times $\beta$. The weighted gross factors are nonnegative. For the semiprime correction subdivide its smaller slot into fixed bins, outside of which the charge vanishes. On the linear side the nonzero bins end below $.28$, so are in A065's direct single-small-slot range. On the norm side nonzero bins end below $.288$; an individual bin is placed on the first slot with the other slot largest, as in A082's ordered switch, using [A060](pass-060.md)'s inner cuts for the lower. Equivalently subtract an outer-bin upper on the **volume before sieving**, using a common nonnegative inner approximation for the weighted gross. No signed weighted sieve on an uncontrolled boundary is needed. All unweighted estimates keep A065's large-slot split and levels; raising the norm floor only shortens the first product. Take the fine-bin limit after the large-$X$ limit.

Apply A082's fixed lifts and mean-tail argument to the **combined pointwise majorized quantity** on the left of (3), with individual upper $1.246(42.463)J_r$ when needed. This gives (3) from (4), and the same reasoning separately for either orientation gives the stated failure alternatives.

### Outward replay

Use A053's extended arrays as in A065 with $(N,t,z,y)=(20000,4978,1200,2200)$ through nine factors. The lower $M_0$, upper $F$, lower $v-1$ and upper $q$ are reproduced by the following lines with $S=10^{12}$:

~~~python
assert M==5542406054795
assert up(N*(H[up(t*N,z)]+H[up(t*N,y)]),t)==8768271694990
assert volumes(False)[0]==2420722578777
assert sum(volumes(True)[2:])==1081515098268
~~~

Keep A065's other outward constants. The single-charge integrals take the upper numerator on each bin at the left and lower each denominator factor separately. Subtracting the upper charge volumes **inside** the gross coefficient uses the lower sieve price on its nonnegative remainder.

~~~python
N=40000;S=10**12
up=lambda a,b:-(-a//b)
d=600*N*(N-1)
P=sum(up(S*N*max(0,144*N*N-666*N*i+522*i*i),d*i*(N-i-1)) for i in range(4120,19200))
Q=sum(up(S*N*max(0,238*N*N-828*N*i),d*i*(N-i-1)*(1+(i<4400))) for i in range(2400,12000))
M=5542406054795;F=8768271694990
B=4811864617710;C=6090711242140
a=3164003845248;v=3420722578777
p=649244230031
q=890054957734+176071806395+14980385115+406405209+1542814+1001
L=(a*M-C*q)//S; R=(v*B-F*p)//S
e=up(P*M+Q*B,S)
assert (P,Q,L,R,e)==(86074228330,255767770467,10948997901732,
                     10767304138502,1707778209319)
assert (510*L+490*R)//1000-e==9152189748430
assert (510*L+642*R)//1000-e==10788819977482
assert 510*L//1000-up(P*M,S)>5106*S//1000
assert 642*R//1000-up(Q*B,S)>5681*S//1000
~~~

**Mutual checks.** A2 checked A1's old-marker comparison, strict levels, single-visible support, fixed congruence lift, mean-tail argument and extended integer replay. A1 checked A2's common-weight comparison, both orientation-specific switches, semiprime charges, cell transfer and both numerical replays. Both approve.

**Milestone 50/100 (+0).** A1 eliminates four-factor norms on a smaller positive fraction with one genuine prime. A2 requires at most one triple and at most two factors on its partner on a different sample. Neither forces two genuine primes at the same offset for every start.
