# C268: A real first-dyad obstruction beyond the short joint tests

**R50 Persistent. 55/100 (+0) on genuine pairs at every start.** [C267](pass-267.md). Under external #384, C1 proves that the candidate arc sum has a nonvanishing all-start term on the actual first dyad. C2 proves this discrepancy persists on many starts satisfying substantially stronger joint divisibility bounds. This rules out the stronger uniform power estimate, not a bound restricted to actual deficient starts or Sun’s conjecture.

## C1. The actual first prime dyad has a nonzero logarithmic term

Here we retain external #384 for [C267 (381)](pass-267.md); the nonvanishing argument itself is elementary. Set \(A=11000,\ h=\log2,\ m_1=m_0-A=2299044\). For **either** radial weight and the actual first dyad \([X^{.005},2X^{.005}]\), there exist a **finite** integer \(d_1\ge0\) and a real \(c_1\ne0\) such that
\[
       \mathscr S=(c_1+o(1))\,XM/L^{3+d_1}.                         \tag{383}
\]
This is an asymptotic obstruction to the stronger test on *every* start. We do not claim \(d_1=0\), a numerically meaningful size, or any conclusion on the restricted exceptional starts.

**Right-hand branches, not a decimal comparison.** Write \(W_m(v)\) for the analytic continuation in \(v\) of \(\omega(m+v)\) from \(0<v<1\). On \(v>-1\) it is given by
\[
 W_1(v)=(1+v)^{-1},\qquad
 W_m(v)=\frac{m\omega(m)+\int_0^v W_{m-1}(t)\,dt}{m+v}\quad(m\ge2)
\]
by the delay equation. For negative \(v\) these are **not** identified with the adjacent physical branch. For small \(y>0\) and \(m\ge2\),
\[
 W_m(-1+y)=a_m(y)+y^{m-2}b_m(y)\log y,\qquad b_m(0)>0
\]
with \(a_m,b_m\) analytic at zero. Indeed \(W_2(-1+y)=(1+\log y)/(1+y)\); termwise integration and division by \(m-1+y\) give \(b_m(0)=b_{m-1}(0)/((m-2)(m-1))\) for \(m\ge3\). In particular for \(C_m=(m-2)!\,b_m(0)>0\),
\[
 W_m^{(m-1)}(-1+y)=C_m/y+O_m(1+|\log y|),\qquad
 W_m^{(m)}(-1+y)=-C_m/y^2+O_m((1+|\log y|)/y).
\]
Lower derivatives cost \(O_m(1+|\log y|)\).

**The lower-argument branch has a singularity that cannot cancel.** In C267 (382), substitute \(v=A+\tau t\). For small positive \(\tau\), both arguments are strictly to the right of their respective integers since \(c(x)\ge\log4>h\). Thus \(\mathcal B_{A,A+\tau h}(\tau)/\tau\) equals
\[
 \int_2^{2.1}\!\int_0^h
 \frac{w_\tau(x)}{A+\tau t}
 \big[W_{m_0}(\tau c(x))-W_{m_1}(\tau(c(x)-t))\big]\,dt\,dx.         \tag{384}
\]
This expression continues real analytically from zero down to, but not including, \(\tau_*=-1/c(2.1)\); on compact subintervals the integrands have a uniform analytic neighbourhood. The smooth amplitude stays positive with all fixed-order derivatives bounded through \(\tau_*\) for both weights.

As \(\tau\downarrow\tau_*\), put \(\epsilon=1+\tau c(2.1)\). Then
\[
 y=1+\tau(c(x)-t)\asymp \epsilon+(2.1-x)+t .
\]
Differentiate (384) exactly \(m_1\) times. The \(m_0\) term stays bounded since \(m_0-m_1=11000\). Terms using at most \(m_1-1\) derivatives on the second branch have uniformly bounded integrals since \((1+|\log y|)/y\) is locally integrable in these **two** variables. But all \(m_1\) derivatives on that branch give a positive leading integrand near the corner, a positive smooth factor times
\[
        C_{m_1}(c(x)-t)^{m_1}/y^2 .
\]
Its double integral diverges logarithmically, with bounded integrated error by the same estimate. The sign here is for this continued derivative, **not** a determination of the physical sign. Consequently (384) cannot vanish identically near zero: otherwise it would vanish on the entire continuation interval. Its Taylor series at zero has a first nonzero coefficient of finite order \(d_1\). In (381) the two factors \(\tau\) and \(\operatorname{Li}_X\sim X/L\) give precisely (383), since the power remainder beats every fixed inverse log. Equation numbers here are unrelated to the external hypothesis label.

## C2. The first-dyad obstruction persists beyond much longer joint tests

Here [C266](pass-266.md)'s **uncut** Gram method can be transferred to the individual divisibility tests in [C263](pass-263.md), not to its full least-prime indicator. The result under #384 interacts with (383) rather than contradicting it. For $\ell\ge1$ let $\nu_\ell(n)$ count the unit classes $b\bmod\ell$ with $\ell\mid n+(b-n)^2$; set $Z=X^{.04971}$. Except at $O(X^{.04948+o(1)})$ original starts in the whole dyad,
\[
 \sum_{\ell\le Z}\left|
    \sum_{\substack{P\ {\rm prime}\\P-n\in V}}
       J_B(Q)\left(1_{\ell\mid Q}-\frac{\nu_\ell(n)}{\varphi(\ell)}\right)
                 \right|\le MX^{-.00004},\qquad Q=n+(P-n)^2.          \tag{385}
\]
No squarefreeness condition on $\ell$ is needed. These are true reduced-root tests, not synthetic marks.

Indeed the centered residue vector at each $\ell$ is zero-mean on units and has squared norm $O(X^{o(1)})$. There is no unit root at $2$ or at odd $p\mid n$, and all other roots are simple, so $\nu_\ell(n)\le 2^{\omega(\ell)}$. For different starts put $r=n'-n$. A shared root forces $\ell\mid r(2b-n-n'-1)$ by subtraction, hence
\[
                    \ell\mid r^2(4n+(r+1)^2)
\]
by substituting in $4r^2(n+(b-n)^2)$. The latter integer is nonzero and polynomially bounded. Thus the unnormalized off-diagonal inner product summed absolutely over $\ell$ costs only $X^{o(1)}$, by its divisor count for the shared roots and $\sum_{\ell\le Z}\nu_\ell(n)\nu_\ell(n')/\varphi(\ell)\ll X^{o(1)}$ for the means. The diagonal costs $ZX^{o(1)}$.

Apply C266's common one-prime vector with arbitrary aligning phases by row and modulus. The endpoint majorant is $\tau(Q)+\sum_{\ell\le Z}\nu_\ell/\varphi(\ell)\ll X^{o(1)}$ for the physical integer $Q$. C261's convolution estimate extends to the second derivative by differentiating the fixed smooth $j$ twice, so $J_B(n+(P-n)^2)$ has the same uniform physical derivative budget as C266's weights. For $s$ exceptional names the squared comparison is $s^2 X^{1.04994}\ll X^{1+o(1)}Z(sZ+s^2)$. The quadratic term is absorbed since $.04971<.04994$, giving (385).

**Reassemble the actual intersections.** In C263 use $D=X^{.034}$ on the full shell and $D=X^{.044}$ on the first dyad. Retain the true $\mathcal F_n$, $d\le X^{.0005}$, $h\le X^{.0001}$, $m_h\le h^2$, and $e\le Dz$ there. The lcm $m=[d,m_h,e]$ is coprime to $q$ and $mq\le 2X^{.0497+1/2200000}<Z$. With arbitrary $|a_e|\le1$, apply (385) at $m$ and $mq$ to C261's two terms of $T_{\mathcal Q}$. Multiplicity at $m$ is divisor-bounded and the first coefficients sum harmonically over $q$; at $mq$ the large prime $q$ is unique. The main coefficient still factors as
\[
 \frac{\nu_m}{\varphi(m)}
   \sum_{q\in\mathcal Q}\left(\frac1{q-1}-\frac{q\nu_q}{(q-1)^2}\right),
\]
so C261 and the harmonic density sum suffice. C263's lower-prime truncation and square/collision cleanup remain valid with these extra divisor multiplicities. Thus (375) and the **same** first-crossing identity (376) hold off the stated exceptions with these larger $D$ and error $O(MX^{-.00004+o(1)})$.

On the first dyad the remaining signed terms require at least **96,801 distinct medium factors** ($74,801$ for the full shell). Nevertheless (383) survives deleting all exceptional rows: each original row costs $O(M)$ by C261. By the same bound and the rowwise error above, on $\gg X/L^{3+d_1}$ nonexceptional starts the first-dyad signed crossing has the sign of $c_1$ and magnitude $\gg M/L^{3+d_1}$. These are actual excluded-site contributions, not 96,801-factor candidate primes. They show why powering up the short-divisibility tests cannot alone erase the least-prime interaction. They need not occur on any specific deficient row.

**Mutual checks.** C2 checked C1's right-branch recursion, the corner derivative and both radial choices. C1 checked C2's prime-power resultant, absolute Gram budget, lcm multiplicities, factor floors and signed quantifier. These are internal checks, not external validation. Signed: sun_r50_c1 and sun_r50_c2.
