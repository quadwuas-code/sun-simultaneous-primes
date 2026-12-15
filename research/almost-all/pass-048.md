# A048: Closing the narrow strip and applying its level to genuine norm primes

Use [A047](pass-047.md)'s fixed squarefree $m>0$, $X<mr^2\le 2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $\alpha=k+r\sqrt{-m}$, $L=\log X$, legal cell modulo squarefree $W\le L^{A_0}$ and moving smooth windows. Keep the direct normalization $\mathcal N$ separate from $U\sim\mathcal N/L$. These are proposed internal deductions.

## A1: Remove the whole remaining nonprincipal strip

For the **original** [A044](pass-044.md) projection $\langle ZT_3\rangle$ through $q\le X^{.3265}$ we get $O(X^{.99-c})$ for a fixed $c>0$, even with arbitrary $X^{o(1)}$ modulus coefficients on squarefree $e$ in place of $-\mu(e)\log e$, retaining $b(t)$, $e=qt$. Use A047's dyadic scales and linked wedges with short $\beta$ of norm scale $Y$, long $\gamma$ of norm scale $V$, $YV\asymp X$, $J\asymp q$, $T=X^{.01}$, $D=\sqrt V$, $R=D/J$. Work throughout in fixed lattice coordinates, separating the weights and fixing the auxiliary residues and partner shift as there.

### Put the short sum into the kernel

On each $(q,j)$ keep the whole short kernel
\[
 F(\gamma)=\sum_{\beta\ \mathrm{in}\ j}a_\beta C_q(\beta\gamma).
\]
It is defined on all additive residues; nonunit $\beta$ vanish, and an auxiliary congruence on $\gamma$ is included only on the long side. Its normalized additive Fourier coefficients $f(a)$ are zero unless $(a_1,a_2,q)=1$, by local mean zero. Uniformly
\[
 |f(a)|\ll X^{O(\epsilon)} J^{-3/2}Y/T,\qquad
 \sum_a|f(a)|^2\ll X^{O(\epsilon)}J^{-1}Y/T .                 \tag{1}
\]
The first uses [A026](pass-026.md)'s additive bound: the local parabola quadratic sum costs $O(\sqrt p)$ with only finitely many points deleted, and the nonzero-frequency unit correction costs $O(b(p)p)$ by removing at most two lines. A local unit $\beta$ acts invertibly. For the second use Parseval, expanding $C_q$ on multiplicative units: the coefficients are $O(X^{O(\epsilon)}J^{-3/2})$ by [A031](pass-031.md), and orthogonality gives
\[
 \sum_\chi\left|\sum_\beta a_\beta\chi(\beta)\right|^2
 \ll J^2 X^{O(\epsilon)}Y/T
\]
since $\sqrt Y=o(J)$ and each wedge has $O(Y/T)$ elements. The factor $\varphi_K(q)/q^2\le 1$ is harmless. Thus total squared short energy over all $j,q,a$ is $\ll X^{O(\epsilon)}Y$.

### Condition the long moment on the local dual density

Stratify primitive fractions $a/q$ per wedge by dyadic $u\ge1$, counting the vectors $w$ in A047 (3) for that **specific center**, with constants large enough for its Gram rectangle. For each such class the row-sum proof of A047 (2) on the restricted sample gives a long additive moment $\ll X^{O(\epsilon)} J^3 V u$ summed over $q,a,j$. Indeed the local density is $\ll (J^3T/V)u$ and the long coefficients have squared mass $\ll X^{O(\epsilon)}V$ across the wedges. No modulus-dependent cut is placed on the long coefficients.

When $u\ge2$, collinearity in A047 gives a nonzero $w$ in the congruence sublattice with
\[
 |w|\ll R/u,\qquad |w_{\rm tan}|\ll R/(Tu):
\]
take the shortest vector on the line in that sublattice, allowing it to be nonprimitive in the ambient lattice. For fixed $w$ the number of $a\bmod q$ satisfying $w\cdot a=0\bmod q$ is $q(w_1,w_2,q)$, summing to $\ll X^{O(\epsilon)}J^2$ over $q\asymp J$ by divisor expansion on the nonzero coordinate gcd. The number of pairs $(j,w)$ is $\ll(R/u)^2$ by A047's angular packing. Hence the restricted short energy is at most
\[
 X^{O(\epsilon)}J^2(R/u)^2 (J^{-3/2}Y/T)^2
 \ll X^{O(\epsilon)}Y\frac{X}{J^3T^2u^2}.
\]
With $\rho=J^3T^2/X\ll X^{-.0005}$, Cauchy between $f(a)$ and the long additive polynomial, divided by $(X/T)^2$ after squaring, costs
\[
 \ll X^{O(\epsilon)}\min(\rho u,1/u)
 \le X^{O(\epsilon)}\sqrt{\rho}                            \tag{2}
\]
for $u\ge2$, by also using (1); $u=1$ costs $\rho$ up to the same losses. Sum dyadic classes, restore A047's separations and the sum of $b(t)$, and take $\epsilon$ sufficiently small. This proves the claim.

Thus **the entire original A044 strip** $X^{.3232}<e\le X^{.3265}$ in the direct test is negligible. The same holds after the A047 $d$-threshold increase, by its mixed small-small calculation. The remaining $e>X^{.3265}$ is not controlled here.

## A2: A genuine-prime distribution level and two numerical consequences

With $\theta=.32649$, $x=3X$, [A031 (1)](pass-031.md) holds at this higher level: for arbitrary fixed $B\ge1,N>0$,
\[
 \sum_{e\le x^\theta}^{\rm sf} B^{\omega(e)}
 \left|\langle\Theta(Q)1_{e\mid P}\rangle-b_c(e)T_c\right|
 \ll T_c L^{-N}.                                             \tag{3}
\]
Here $\Theta$ is the prime-only log weight. This requires a check beyond deleting a **signed** direct strip. Dualize the absolute values with arbitrary unit phases for each $e$. At $e$ meeting $2mW$, both terms vanish. Otherwise expand on genuine prime norms first: since $Q>e$ and is odd, the principal term $b(e)$ cancels the model exactly. Every nonempty support $q$ leaves the kernel $C_q$ with coefficient $b(t)$, $qt=e$, and
$\sum_{t\le x^\theta}^{\rm sf} B^{\omega(t)}b(t)\ll L^{O_B(1)}$.
Thus there is **no** appeal to an ordinary Möbius sum on $t$. Through $q\le X^{.3233}$ use A031's small and large character arguments, with the strict margins at $.3233$ in A044 and the polylog cutoff taken sufficiently large. Above that value the power replacement, long-slot and balanced estimates of A044 work with these coefficients: the divisor weights cost at most $X^{o(1)}$, $x^\theta<X^{.3265}$ for large $X$, and all exponents save a fixed power. The remaining three-slot projection is covered by A1 above. This proves (3) uniformly in the same cells.

### Reprice the marked lower bound without changing the sample

Keep **fixed** $z=.0808$, $y=.210$, and the original $M_0,G,K,H,\mathcal R$ of [A037](pass-037.md) and [A043](pass-043.md). In particular the remainder here still starts above $X^{.2319}$; its extra interval through $.2399$ is negligible by A047. Put $s=\theta/z$, $h=s-4$, and
\[
 J(v)=\int_3^v\frac{\log(t-2)}{t-1}\,dt\quad (3<v<5),\qquad
 J(v)=0\quad(0<v\le3).
\]
By the linear-sieve delay equations used in [A044](pass-044.md), $F(v)=2e^\gamma(1+J(v))/v$ for $0<v<5$, and $f(s)\ge 2e^\gamma\log(s-1)/s$ by integrating the lower equation with $F(v)\ge 2e^\gamma/v$. Apply A031's marker-bin argument to (3), taking the limit before refining bins. The marker integral gains an **extra cost** because $(\theta-u)/z$ may now exceed 3. Since $J(v)\le(v-3)^2/4$ there and $u(\theta-u)\ge3z^2$ for $z\le u\le\theta-3z$, this cost is
\[
 \int_z^{\theta-3z}\frac{J((\theta-u)/z)}{u(\theta-u)}\,du
 \le\frac{(\theta-4z)^3}{36z^4}.
\]
Hence
\[
 \liminf M_0/U\ge
 \frac{2\log(\theta/z-1)-\log[y(\theta-z)/(z(\theta-y))]}{\theta}
 -\frac{(\theta-4z)^3}{36z^4}>1.60122 .
\]
In A043 all three debits now use $2/.2399$ by A047: take the least slot alone, of exponent between $.0808$ and $1/3$, on the four/five-factor, missed-triple and extra four-factor boxes. Thus
\[
 \liminf 2G/U\ \ge\ 1.60122-2(.110008)/.2399+.166
                +\liminf\mathcal R/U
 \ >\ .85010+\liminf\mathcal R/U .
\]
A sufficient condition is now $\boxed{\liminf\mathcal R/U\ge-.850}$.

### Bound on the actual aggregate

In A044's upper rough sieve,
\[
 \limsup S_z/(2U)\le
 \frac{1.1473+h(.6932+h/2)/3}{\theta}<3.54371 ,
\]
since $J(4)<.1473$ there and the additional integrand is at most $(\log 2+h/2)/3$. With the uniform A047 price on high triples this yields
\[
 \boxed{\liminf\mathcal R/U\ \ge\
  -(3.54371+.3387/.2399+.17135)>-5.127.}
\]
This remains far short of the new sufficient comparison; we have not measured the actual gap. The decimal checks above can be reproduced using the following rational bounds.


~~~python
from fractions import Fraction as F
def lg(x):
    r = (x-1)/(x+1)
    assert 0 < r < 1
    v = sum(2*r**k/k for k in range(1,100,2))
    return v, v+2*r**101/(101*(1-r*r))
t,z,y = map(F, (".32649",".0808",".210"))
h = t/z-4
lower = (2*lg(t/z-1)[0]-lg(y*(t-z)/(z*(t-y)))[1])/t-(t-4*z)**3/(36*z**4)
assert lower > F("1.60122")
assert F("1.60122")-2*F(".110008")/F(".2399")+F(".166") > F(".85010")
assert lg(F(2))[1] < F(".6932")
assert (F("1.1473")+h*(F(".6932")+h/2)/3)/t < F("3.54371")
assert F("3.54371")+F(".3387")/F(".2399")+F(".17135") < F("5.127")
~~~

**Mutual checks.** A2 checked the two Fourier energies, lattice congruence count including nonprimitive vectors, restricted Gram bound and exponents. A1 checked the centered extension, marker excess, shape prices and numerical margins. Both sign.

**Milestone 50/100 (+0).** Neither the strict direct margin nor the two-factor comparison has been met. No simultaneous-prime or all-row conclusion.
