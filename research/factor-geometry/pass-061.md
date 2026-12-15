# C061: Genuine pairs in every translated interval of length $X^{17/30+\epsilon}$

**55/100 (+0).** Fix $0<\epsilon<13/30$. Write $L=\log X$, $Y=\lfloor X^{17/30+\epsilon}\rfloor$, $H=\lfloor\sqrt Y\rfloor$, $V=(H/2,H]$. For every sufficiently large $X$, every $r\le \exp(L^{.27})/24$ and every $a\bmod r$, at least
$$
 \gg_\epsilon Y/r
$$
different starts $n\equiv a\bmod r$ in $(X,X+Y]$ each have $\gg_\epsilon\eta_X C_r(a) H/L^2$ distinct offsets $k\in V$ with **both** $n+k,n+k^2$ prime. Here $C_r(a)=r|\mathcal B_r(a)|/\varphi(r)^2$ with [C059](pass-059.md)'s legal offset classes, and $\eta_X=1$ except for the possible fully suppressed case described below. This is a proposed internal deduction using a preprint, not independent external verification. It lowers [A015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/43fd0c6e439a13d97245f15c17618eb31da8aa3d/research/almost-all/pass-015.md)'s positive-proportion interval exponent from $5/8$ to $17/30$, **not** the almost-all interval threshold of A019. No claim of a prime pair at every individual start.

## C1. A common endpoint estimate and first moment

Let $K=\exp(L^{.29})$, $D=K\exp(L^{.27})$, $T=X^{13/30-\epsilon/2}$. Retain a possible primitive real Page character $\chi$ of conductor $w\le D$ with real zero $1-\beta<c_0/\log(10D)$ for sufficiently small fixed $c_0$, omitting the correction if absent. For every unit $u\bmod l$, $l\le D$, on **every** subinterval $I'\subseteq (X,X+3Y]$,
$$
 \sum_{p\in I',\ p\equiv u\ (l)}\log p=
 \frac1{\varphi(l)}\int_{I'}(1-1_{w\mid l}\chi(u)x^{\beta-1})\,dx
 + O_\epsilon(Y\exp(-c_\epsilon L^{.32})).
$$
This is absolute error relative to the **block**, not an asymptotic on tiny slices.

Here is the strengthened [A012](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/43fd0c6e439a13d97245f15c17618eb31da8aa3d/research/almost-all/pass-012.md) check. Difference [Thorner–Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) at both endpoints with the same $T$ (use modulus 2 for 1, and allow endpoint cost $O(L)$). Put any separately written real zero back before retaining the chosen one; the near-zero constants cancel. The remainder $O((1+X/T)L^2+\sqrt X)$ is power-saving relative to $Y$. Each other zero $\rho$ costs at most $3Y X^{\Re\rho-1}$ before character averaging by integrating $x^{\rho-1}$. Write $\tau=13/30-\epsilon/2$.

* Up to real part $1/2$ the normalized cost is $O(T L X^{-1/2})$ by the unit-height zero count per character. Between $1/2$ and $.9$, [Chen–Gupta–Li v2, Theorem 1.2](https://arxiv.org/pdf/2507.08296v2#page=3) gives total count above fixed $\sigma>1/2$ at modulus $l$ at most $(lT)^{(30/13)(1-\sigma)+o(1)}$ since $l<T$ is $T$-smooth. Use finitely many fixed bins of width $\le(1-30\tau/13)/40$ and bound at lower endpoints (at $1/2$ use $O(lTL)$). Even without the averaging divisor the resulting exponent in $X$ is at most $-(1-30\tau/13)(1-\sigma)+(1-30\tau/13)/40+o(1)$, strictly negative.
* Above $.9$, [Jutila, Theorem 1 (1.7)](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2) bounds the fixed-modulus count by $\ll(lT)^{2.1(1-\sigma)}$. Since $2.1\tau\le.91$ and $\log l=o(L)$, the cost per width-$1/L$ bin after multiplying by $X^{\Re\rho-1}$ is $\ll X^{-.08(1-\sigma)}$ for large $X$. [Khale, Theorem 1.1](https://arxiv.org/pdf/2210.06457#page=1) at heights at least 10 (ordinary zeta region for 2), and the classical strip plus Page uniqueness below 10, give for unremoved zeros
$$
 (1-\Re\rho)L\gg L/(\log(10D)+L^{2/3}(\log L)^{1/3})\gg L^{.32}.
$$
Thus even $O(L)$ bins are absorbed. Neither the larger conductor level nor the increased saving follows by just quoting A012's displayed exponents.

Apply [C058](pass-058.md)'s first moment to $I=(X+.1Y,X+.8Y]$, $J=(X,X+3Y]$, with $p\in I$, $q=p+k^2-k\in J$ and $n=p-k\in(X,X+Y]$. For any admissible cell $(a',b)$ modulo $m\le\exp(L^{.27})$, $d\le K$ gives $[m,d]\le D$. Partial summation of the prime phase $e(t(x-X))$ costs $O(1+K)$ at $|t|\le K/Y$; the constant phases cancel. The two integral tails still use $Y/(1+Y|t|)$ by variation. C058's minor bound uses only $\sum|\Theta|^2\ll Y L^2$ on each interval; all its arithmetic coefficient bounds are unchanged. Hence the log-weighted cell count is given by C058's double integral with translated domains and the same overall error $O_\epsilon(YH K^{-1/3})$, since $D^{O(1)}K^{O(1)}\exp(-c_\epsilon L^{.32})$ beats every fixed negative power of $K$. Keep the exceptional powers inside the integral. C058's sign and class-number floors apply with $x\ge X$, giving the required lower bounds even after division by $O(L^2)$ for the two logarithms.

## C2. Translated square with no cost in the fraction of starts

Apply [C059](pass-059.md)'s lift and sign selection at $m\in\{r,[r,w]\}$, $m\mid24r$. Thus at least $|\mathcal B_m(a')|/8$ legal cells at a selected lift satisfy the first-moment lower $\gg (Y/m)\eta_X M_m$ for counts $N_b(n)$ of genuine witnesses $k\in V$ with $k\equiv b\bmod m$ on the actual interval, where $M_m=Hm/(\varphi(m)^2 L^2)$. Here $\eta_X=1$ unless all lifts are fully suppressed as in C059; then $w\mid m$, $\chi(a'+b)=-1$, $\chi(B)=+1$ for $B=a'+b^2$, and $\eta_X=1-X^{\beta-1}\gg m^{-1/2}$. In **the same cell** we obtain
$$
 \sum_{X<n\le X+Y,\ n\equiv a'\ (m)} N_b(n)^2\ll (Y/m)(\eta_X M_m)^2.
$$
When $\eta_X=1$ use C059's four-shift sieve verbatim: the count in each CRT class still has main length $Y$ and endpoint error $O(1)$, collisions depend only on the offsets and $\log Y\asymp L$. Otherwise take [C060](pass-060.md)'s nonnegative sieve $W$ on $n+k$, retaining $Z=Y^{.005}$ and $D_0=Y^{.01}$, but replace its prime input by $T_*(x)=\Theta(x)1_{x\in J,\ x\equiv B\ (m)}$. Its resulting $F(n)$ majorizes $L N_b(n)$ on the interval. Parseval gives $\|\widehat T_*\|_2\ll\sqrt Y L$ even though the primes lie near $X$, so C060 (1) still bounds the discarded part by $O(\sqrt Y H K^{-1/3})$: differencing and completion only see $k,m$, and the shifted-output matrix still gains $\sqrt{v/d}$. The same disjoint arcs and powers of $Y$ apply since $H^2\asymp Y$.

On the retained prime frequencies $j/d+t$, $d\le K$, $|t|\le K/Y$, our endpoint formula at $[m,d]\le D$ yields C060's principal coefficient $C_{B,0}(-j/d)/\varphi(m)$ multiplying
$$
 I_X(t)=\int_J(1-x^{\beta-1})e(-tx)\,dx,\qquad |I_X(t)|\ll \eta_X Y/(1+Y|t|).
$$
Indeed $1-(X+3Y)^{\beta-1}\le(1+\log 4/L)\eta_X$ by concavity in $\log x$; integrate by parts. The endpoint error multiplied by $O(D(1+K))$ and summed even over $K^{O(1)}$ arcs and shifts contributes $o(\sqrt Y H/K)$ to the norm by arc length $2K/Y$. Grouping at the reduced **output** centers as in C060 is unchanged: after removing $H|I_X(t)|/(m\varphi(m))$, the bound at denominator $f$ coprime to $m$ is $\ll26^{\omega(f)}/(G_0 f^{3/2})$ with at most $m\varphi(f)$ centers, $G_0\gg L\varphi(m)/m$. Since $\int |I_X|^2\ll Y\eta_X^2$, the retained main square is $\ll (Y/m)(L\eta_X M_m)^2$. Both norm errors are negligible at this scale because $m^{O(1)}L^{O(1)}=K^{o(1)}$. This proves the asserted second moment with **two** suppression factors.

Discard starts below a small constant times $\eta_X M_m$ per selected cell and apply Cauchy, retaining $\gg Y/m$ starts for that cell. Double-count incidences as in C060 and use $m/r\mid24$ to get $\gg Y/r$ starts in the specified progression each with $\gg\eta_X C_r(a)H/L^2$ genuine offsets. This excludes wholly empty translated intervals of the stated length, not isolated failures.

**Mutual checks.** C2 independently checked all four endpoint inputs, the numerical gaps and the translated first moment. C1 checked shifted prime vs output frequencies, both suppression factors, Selberg support, Parseval and the cell-to-start normalization. Both approve.
