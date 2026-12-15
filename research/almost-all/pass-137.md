# A137: An unweighted composite table and a twisted comparison for both hard brackets

## A1. Read the signed $R$ with one unweighted table of composite counts

In [A132](pass-132.md)'s square box keep $E=\bigcup_{i=2}^5 E_i$, including its **linear** floor $.08325$. Let
$$
 C_{z,h}=\frac{L^2}{\mathcal N}\#
    \{(r,k):P\in E,\quad P^-(Q)\ge Y^z,\quad 2\le\Omega(Q)\le h\}.
$$
Here $P\in E$ means precisely the order and floor tests. Neither squarefreeness, root evaluation, donor query nor order-dependent weight is needed in this count. In particular for $h=7$ this uses $4\times6$ order cells; both integers must be composite. For **each** row of the table,
$$
 \boxed{\quad a-o(1)\le C_{z,h}-R\le b+o(1).\quad}                     \tag{1}
$$

| $z$ | $h$ | $a$ | $b$ | sufficient $\liminf C_{z,h}$ | product benchmark interval |
|---|---:|---:|---:|---:|---:|
| $.045$ | 7 | $65.4583$ | $65.61152$ | $65.4479$ | $(65.4949,65.5075)$ |
| $.042$ | 8 | $70.6461$ | $70.68641$ | $70.5228$ | $(70.6533,70.6674)$ |

Indeed either lower would give $\liminf R\ge-.1637$, hence [A136 (1)](pass-136.md) gives the requested $\liminf(.94R+.06W)\ge-.2757$. The two alternative tests overlap. The second reads $R$ up to a deterministic midpoint shift and absolute error $<.02016+o(1)$. This is an estimate **of the signed reading itself**, not just of $x$. The product benchmark multiplies the separate simplex prices; it shows the needed floors lie below that reference but does not prove either count. The auxiliary $Q$ floors here do not replace $M_5$, its two screens or its actual $.062475$ cutoff.

### Pay the seventh-order truncation in the other direction

Put $A=\sum_{i=2}^5w_i$, so $5.71406<A<5.71446$ by A132 and A136. By A132 (2), on $P\in E$ the genuine norm-prime mass is $A-R+o(1)$ in $dB$ units. The mass on these same $P$ with **all** $Y^z$-rough $Q$, including primes, lies between $A D_z-o(1)$ and $A U_z+o(1)$ by A132's divisor distribution to level $.2499$ and the two linear sieve functions there, now at ratio $.2499/z$. Thus the desired upper on $C_{z,h}-R$ is $A(U_z-1)+o(1)$. No estimate for the discarded orders is required in this direction.

For the lower, drop the order constraint on $P$ **only in the tail upper**, keeping its floor. On each $Q$ order $j>h$ the [A076](pass-076.md) fixed-bin Gaussian switch gives the linear-divisor law at level $.333$ before the upper sieve, as in [A095](pass-095.md). Both new floors exceed A076's $.04165$. The linear rough upper at ratio four on each such order costs $<6.646$ by A136. Thus
$$
   C_{z,h}-R\ge A(D_z-1)-6.646\sum_{j>h}v_j(z)-o(1).
$$
All upper masses are bounded, so replacing both logs by $L$ costs $o(1)$. Repeated prime factors above either fixed floor cost a power by injectivity in the linear coordinate and the divisor bound for representations in the norm coordinate as in A132. This justifies the raw count.

For the replay use [A095](pass-095.md)'s delay bracket through $6$ and the two directed simplex recurrences of A132 and A136. The benchmark is $A\sum_{j=2}^h v_j(z)$.

~~~python
from fractions import Fraction as F
N=200000;S=10**12
up=lambda a,b:-(-a//b)
l=[0]*(6*N+1);h=l.copy();A=[S]*len(l);H=A.copy()
for j in range(2*N+1,len(l)):
 i=j-N;l[j]=l[j-1]+A[i-1]//i;h[j]=h[j-1]+up(H[i],i-1)
 if j>3*N:A[j]=A[j-1]+l[i-1]//i;H[j]=H[j-1]+up(h[i],i-1)
t=49980
def mass(lower):
    r=[0]*z+[(N*S//(j+1) if lower else up(N*S,j)) for j in range(z,N+1)]
    v=[F(1)]
    for i in range(2,N//z+1):
        f=r;t=0;r=[0]*(N+1)
        for j in range(i*z,N+1):
            t+=f[j-z-int(lower)];r[j]=t//(j+1) if lower else up(t,j)
        v.append(F(r[-1],S))
    return v
a,b=F('5.71406'),F('5.71446')
for z,k in ((9000,7),(8400,8)):
    U=F(2*N*H[up(t*N,z)],t*S)
    D=F(2*N*l[t*N//z],t*S)
    V,W=mass(True),mass(False)
    q=sum(W[k:])*F('6.646')
    r=b*(U-1)
    s=a*(D-1)-q
    T=a*sum(V[1:k]); P=b*sum(W[1:k])
    c=(6545830,6561152,6549490,6550750) if k==7 else (7064610,7068641,7065330,7066740)
    assert s*100000>c[0] and r*100000<c[1]
    assert T*100000>c[2] and P*100000<c[3]
~~~

## A2. Transfer the two hard brackets through the twisted square model

In the exact last block of [A136](pass-136.md), use either of its $b_\Lambda$, $R_*=Y^{\eta/100}$, $e(t)=\exp(2\pi i t)$ and $\xi$ rational of reduced denominator $w=X^{o(1)}$. Let $\phi(k^2/Y)$ be supported on that block for $k>0$, smooth with fixed-power logarithmic derivative costs as in [B135](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1ff4ebd7f03f03274587599a11cb7cefe9cf3603/research/pointwise-sieve/pass-135.md). For $|\gamma_n|\le1$ on $X<n\le2X$ we get B135 (A1):
$$
 \sum_{n,k\ge1}\gamma_n\phi(k^2/Y)e(\xi k)b_\Lambda(n+k^2)
 =\sum_{n,s}\gamma_n W(s)b_\Lambda(s)
      \sum_{r\le R_*}\sum_{a\bmod r}^{*}
         \frac{G_\xi(a,r)}r e_r(a(n-s))
        +O(X^{2-\sigma_\eta}),                                      \tag{2}
$$
where $W(s)=\phi(s/Y)/(2\sqrt s)$, $G_\xi(a,r)=r\mathbb E_{x\bmod[w,r]} e(\xi x)e_r(ax^2)$, $\sigma_\eta>0$. This is an internal extension of the preprint [GMMP, Proposition 2.2 and Section 5](https://arxiv.org/pdf/2610.41356v1#page=12), **not** an invocation of a published twisted theorem.

### Split before twisting

Expand the roughness on $s/(pq)$ by odd squarefree divisors $d$ with primes $<Z$. For $d>Y^{2\eta}$ use [A131](pass-131.md)'s first descending prefix $u>Y^{2\eta}$, so $u\le Y^{.25-2\eta}$. Place the odd test on $s/u$; the separated least-prime test there and the sum over $p,q$ are divisor-bounded. This is B135's twisted Type II. For $d\le Y^{2\eta}$ write the odd test as $1-1_{2\mid s}$, and take the factors $d_1=q,\ d_2=pd$ or $2pd$ with A136's order separation. These are squarefree, coprime, and $p$ is recovered as the largest prime of $d_2$. With $\alpha=\log_Y p$, dyadic scales $D_1,D_2$ satisfy
$$
 D_1\ll Y^{(1-\alpha)/2},\quad D_2\ll Y^{\alpha+2\eta},\quad
 D_1^{5/2}D_2^3\ll Y^{11/6+6\eta},\qquad .25+10\eta\le\alpha<1/3 .
$$
Thus GMMP's constraints have fixed slack at $H=2X\asymp\sqrt Y$ (their scale variable is our $Y$). We detail the twist in this factorable case. Use $W(s-n)$ first on the model side, replacing it after recombination by $W(s)$ as in B135 since $b_\Lambda$ is bounded there.

### Centered dual frequencies and the coupled diagonal

For $D'=d_1d_2$ the positive root uses $\psi(x)=1_{x>0}\phi(x^2)$. In GMMP (5.2) keep the integer residue phase $e_{D'}(\kappa t)$ and change the transform to
$\widehat\psi((t-\xi D')\sqrt Y/D')$. The centered zero $t=\xi D'$ exists only if $w\mid D'$. Its root sum is the sum over $r\mid D'$ of
$$
   \frac1r\sum_{a\bmod r}^* G_\xi(a,r)e_r(an)
$$
by the finite Fourier identity of B135, including the case of no zero. The smooth model matches these terms through $R_*$ by completion since $D'R_*$ is shorter than $Y$ by a power. For the rest, $r$ is squarefree and must be divisible by $w$; if $w$ is not squarefree the sum vanishes. For $r=wv$ the displayed term is the corresponding factor at $w$, bounded by $w^{O(1)}$ and independent of $v$, times $1_{v\ {\rm odd}}(\frac{-n}{v})$ by CRT and GMMP Lemma 3.4. Thus their Lemma 3.3 on $v\asymp V>R_*/(2w)$ bounds the total tail by
$$
 \ll X^{o(1)}\sqrt Y\max_V(H/\sqrt V+\sqrt H),
$$
summing $1/D'$ over multiples first and absorbing divisor powers. This saves a power even for $D'>H$.

For the remaining $t\ne\xi D'$ use GMMP Lemma 5.2 with $d_2=gb,\ d'_2=gb'$. The excluded index and transform are independent of the root labels, so their common-root coupling and Poisson step in $n$ do not change. At frequency $\ell=0$, the congruence still forces $t=bj,\ t'=b'j'$ with $j\equiv j'\bmod d_1g$. Both lie within $Y^\delta d_1g/\sqrt Y$ of $\xi d_1g$ by rapid decay, for $\delta>0$ arbitrarily small. Hence $j=j'$, and **excluding the centered zero** leaves $O(wY^\delta d_1g/\sqrt Y)$ choices, also when the radius is below one by denominator spacing. This pays the same diagonal up to $Y^{o(1)}$ and the displayed slack.

### The phases that remain after reciprocity

For $\ell\ne0$ in Lemma 5.6 use
$$
 b't-bt'=b'(t-\xi d_1gb)-b(t'-\xi d_1gb').
$$
Consequently the reciprocity error there has the same bound: Taylor-expand using the centered sizes in the squared numerator. Here $D_1D_2/\sqrt Y\gg Y^{20\eta}$ so the required Schwartz sums on translated integer grids are uniform. In the main term (after the paper's renaming of $4\ell$ to $\ell$), put $T=d_1gb/\sqrt Y$, $a=2b'u/\ell$ for the Gauss variable $u$. The crucial Poisson step now reads
$$
 \sum_{t\ne\xi d_1gb}\widehat\psi((t-\xi d_1gb)/T)e(at)
 =e(a\xi d_1gb)\left[
 T\sum_{j\in\mathbb Z}\psi(T(a-j))e(-j\xi d_1gb)
 -1_{w\mid d_1gb}\widehat\psi(0)\right].
$$
Use the conjugate with $b,b'$ exchanged. The two outside phases **cancel**, even in the terms with just one transformed sum. Inside, with $m_1=2b'u-j\ell$ (and $m_2=2bu-j'\ell$ in the other factor), every new phase and indicator is periodic modulo $w$ in $d_1$. The old supports $|m_i|\asymp\sqrt Y|\ell|/(D_1D_2)$ and congruences are unchanged; in particular $m_i=0$ is absent when that sum occurs.

Expand these periodic factors in at most $w$ characters. Apply Lemma 5.5 to $d_1$ with modulus $w|\ell|$, then retain only the congruence modulo $|\ell|$. In (5.17), up to $Y^{o(1)}$ costs and fixed constant factors, the new conditions on the dual index $m$ are
$$
          |m|\ll Y^{2\delta}wg|\ell|/D_1,\qquad
                 m\equiv wg^2bb'u^2\bmod|\ell| .
$$
A sign change for negative $\ell$ is absorbed by negating $m$.

### Final counting check

In Lemma 5.9 the term $A_3$ uses the root bound with $wg^2bb'$ in place of $g^2bb'$; averaging the gcd and square part by (5.19)-(5.20) still costs only $Y^{o(1)}$ beyond the displayed powers of $Y^\delta$. In $B_3$ the divisibility becomes $\ell\mid wg^2 b m_1^2-4b'm$ and in $D_3$ it becomes $\ell\mid wg^2m_1m_2-4m$. The first terms dominate the second in absolute value whenever present: use $|m_i|\gg\sqrt Y|\ell|/(D_1D_2)$ for one factor and $\ge1$ for the other, and $D_2<Y^{.49}$. Thus the divisor bound still applies. In $B_3$ the gcd with $b'$ is absorbed by summing over $b'$ as before, and $C_3$ is symmetric. In $D_3$ the primitive congruence $bm_1\equiv b'm_2\bmod|\ell|$ and the at-most-two choices for $u$ are unchanged. The longer $m$ range costs at most $w$ in the final length bounds. This proves the same power saving by (5.4), (5.18), (5.21) and the strict margins above. Together with the Type II piece this gives (2). No assumption about distribution on a fixed exceptional start was made.

**Mutual checks.** A2 checked the raw normalization, directed sieve brackets, tail, replay and two thresholds. A1 checked the GMMP factor ranges, centered zero, root coupling, conjugated phases and final divisor and lattice counts. Signed: sun_r26_a1 and sun_r26_a2.

**Milestone 50/100 (+0).** The table floors remain open on actual square sites. The twisted comparison is an internal deduction using a preprint, not a pointwise conclusion.
