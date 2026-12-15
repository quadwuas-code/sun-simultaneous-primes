# C079: A medium model with only linear exceptions and a signed gain on the actual prime band

**55/100 (+0).** On the composite short-failure mask $F_s^0$ of the [C075 handoff](handoff-075.md), no $k=0$ witness is discarded. C1 proves a rowwise floor for the redesigned model wherever a linear distribution estimate holds. C2 proves a positive contribution of a specified range of Fourier frequencies for genuine primes, even on a selected singleton if it has a rough candidate. The selectors and outlier lists in the two arguments are **different**. Neither argument controls the whole remaining signed error or recovers an individual failed start.

## C1. An actual linear-prime model with no CRT exceptional set

Write $Z=X^\zeta$, $\zeta=10^{-8}$, and $D'=Z^{230}=X^{.00000230}$. Use the medium $W_2$ and $I_2$ of [C076](pass-076.md)–[C077](pass-077.md). Use a quadratic list of primitive zeros with conductors and heights $\le Z$, $a_\rho=1-\Re\rho<.00016$. Write
$$
 B_Z(x)=1-\sum_{\chi,\rho}\bar\chi(x)x^{\rho-1}.
$$
Choose the [C078](pass-078.md) construction $V,Y,\mathcal J$ at this $Z$, with $w$ the possible outlier conductor, $w=1$ if absent. With $\eta=1-X^{\beta-1}$ for that outlier, $\eta=1$ otherwise, define
$$
 M_Z(n)=\sum_k W_2(k)\Theta(P)V(Q)B_Z(Q).
$$
On all rows except a **linear AP** set of size $O(X^{1-.000028})$,
$$
 M_Z(n)\gg I_2\mathcal J(n)
 \begin{cases}
 \eta,&\text{outlier present with sign constantly }+1\text{ on legal offsets},\\
 1,&\text{otherwise}.
 \end{cases}                                                        \tag{7}
$$
Here legal means $P,Q$ both units modulo $w$. No CRT set is discarded. The same assertion holds for [C071](pass-071.md)'s upper short bump with its own mass, using the union of the two AP sets. This is still a **model** bound, not a lower bound on true pairs.

**Wave budgets and linear AP.** The [C068](pass-068.md) log-free count works to $.00016$ by [C074](pass-074.md) (23). For the new quadratic family, $10^{88}(10^{421})^{.00016}<10^{89}$, $99\zeta<.5$. Thus [C077](pass-077.md)'s two repulsion bounds with $F=Z,\ \tau=\zeta$ still give total $\sum' X^{-a_\rho}<10^{-4}\eta$ after removing at most one real simple quadratic outlier. Also $\eta\gg Z^{-1/2}/L$ by C068. The linear list retains $a_\rho<.00016$, conductor $\le D'$, height $\le X^{.51}$; it is part of C074's auxiliary family, hence has joint weighted mass $O(L^8)$. For conductors $\le L^{100}$ the weighted mass is $o(1)$ except possibly one occurrence with conductor $>L$: the same [C068](pass-068.md) small-conductor argument applies because C074 gives the same $L^8 X^{.94a}$ count through $.00016$.

Apply the prefix argument of [C067](pass-067.md) (3) at threshold $H X^{-b}$, $b=.000003$, with grid mesh $H X^{-2b}$. C074 (23) gives the discarded mean square $O(X^{-.0000448}L^{O(1)})$ also in the continuous calculation of C067, by its integration and unit-height inequality. The explicit formula remainder divided by $H$ is $O(X^{-.01}L^2)$ and interpolation uses the retained joint budget. The total cost is
$$
 \ll X^{1-.0000448+4b}(D')^2 L^{O(1)}
 \ll X^{1-.000028}.
$$
There is no nonlinear-transfer exception in this calculation.

**The coefficient bound.** Let $F=V$ or $Y$, and let $\Psi=1$ or the real outlier character $\psi$ if present. For a primitive linear character $\chi$ of conductor $j\le D'$, including the constant, set
$$
 C_{\chi,F,\Psi}=\mathbb E\big[\bar\chi(P)\Psi(Q)F(Q)\big].
$$
Extend the formal independent $P$-unit measure to all powers and extra primes needed, by uniform unit lifts. For $\chi=1$ this differs from $\mathcal J(n)$ times the legal average of $\Psi(Q)$ by at most $4\cdot10^{-6}\mathcal J(n)$: use C078, and for $Y$ also $Y\ge V$ and $\mathbb E(Y-V)\le 2\cdot10^{-6}\mathcal J$. The same absolute approximation holds after multiplication by any $\bar\chi(P)$. For the exact $J$ product the legal average with nonprincipal $\chi$ is $O(j^{-1/3})$ by C067's local character argument before (7) there. Extra primes outside $Z$ give zero. This handles a possible single linear outlier with $L<j\le L^{100}$, but a fixed error would not handle all high conductors.

We therefore record the further bound
$$
 |C_{\chi,F,\Psi}|\ll \mathcal J(n)L^{19}j^{-1/3}.                       \tag{8}
$$
Split $j=j_1 j_2$ into the prime powers supported on $w$ and the others. At $w$ the exact $J_w$ factor gives a bound $\ll j_1^{-1/3}\mathbb E J_w(Q)$ by the same local argument (uniform under the quadratic twist). Outside $w$ a power $p^h\parallel j_2$ with $h>1$ kills the coefficient by unit lifts; a prime $p\mid j_2$ must occur in the selected subset of (6) or its majorant, by balance. With $b_p=\mathbb E|a_p(Q)|\le3/(p-1)$, summing the absolute weights outside $w$ costs at most
$$
 (1+2e^8)^{\#\text{blocks}}\prod_{p\le Z}(1+b_p)\prod_{p\mid j_2} b_p
 \ll L^{13}L^3 j_2^{-1/3}.
$$
Indeed at degree $m_i+1$ one can have both an overfull term and $2B_i$; dropping the cap only increases the absolute sum. The number of blocks is at most $1+\log_2(\log Z/\log 2)$, $\log_2(1+2e^8)<13$, and $b_p\le p^{-1/3}$ for all sufficiently large $p$. The ratio $\mathbb E J_w/\mathcal J$ is $O(L^2)$ by the lower bound for the product on the remaining primes in C077. This proves (8) with room. Hence the entire $j>L^{100}$ contribution divided by $\mathcal J$ costs $O(L^{19+8-100/3})=o(1)$.

**Transfer and positivity.** For any real smooth bounded $f$ on the medium interval of uniformly bounded variation, the linear AP estimate gives
$$
 \sum_k W_2(k)f(k)\Theta(P)\Psi(Q) F(Q)
 =
 \int W_2(t)f(t)
 \left(C_{1,F,\Psi}-\sum_{\chi,\rho}^{\rm lin}
 C_{\chi,F,\Psi}(n+t)^{\rho-1}\right)dt
 +O\left(H X^{-b} Z^{230+o(1)}\right).
$$
Indeed C078's indicator expansion has $d\le Z^{229}$. The classes modulo $[d,w]$ with $d\mid Q$ number at most $w\,2^{\omega(d)}$ by squarefreeness. The classes with nonunit $P$ are empty on primes. For each indicator, a primitive character not induced on that modulus averages to zero on the extra lifts, justifying the common linear list. The displayed AP error is $o(H\mathcal J)$. The linear waves in the integral cost $\le (5\cdot10^{-6}+o(1))\|f\|_\infty I_2\mathcal J$ by the small-conductor comparison and (8).

In particular the discrete $Y$ sum with $f=\Psi=1$ is at most $1.01 I_2\mathcal J$. Hence the nonexceptional quadratic waves together cost at most $.000101\,\eta I_2\mathcal J$ against $V$, by pointwise domination and **nonnegativity of the true linear selector**. For the constant and possible exceptional wave use $F=V$. If there is no suppression, the legal mean of $\psi(Q)$ is at most $1/2$ by C067, or the wave is absent. With $f=1$ and, for the wave, $f(t)=(n+t^2)^{\beta-1}$, the constant less the possible exceptional term is at least $.49 I_2\mathcal J$. If suppressed, every term with $\Theta(P)V(Q)\ne0$ has $\psi(Q)=1$ by the exact factor $J_w$. Combine the two terms **before** applying AP and factor out $\eta$; the remaining
$$
 f(t)=\frac{1-(n+t^2)^{\beta-1}}{\eta}
$$
is increasing, between $1$ and $1+\log(4.5)/L$ by concavity of $1-e^{-u}$. Thus the same transfer gives at least $.99\eta I_2\mathcal J$ before the small waves. This proves (7); the short bump obeys the same estimates with smaller support. Nothing pays the signed quadratic error merely from this rowwise linear result.

## C2. A genuinely positive signed band for the prime slot on any marked singleton

This uses the **true projected primes**, not the $V$-model above. Keep the old $D=X^{3\cdot10^{-13}}$, the new $Z=X^{10^{-8}}$ and any $D^{1000}\le B\le Z$. Use $g=v_2(\cdot/X)\Theta$ and the same taper $\omega$ as [C077](pass-077.md); $\Pi_T$ includes all rational centers of denominator $\le T$ with width $T/X$ and plateau of half that width. One of the two choices
$$
 A=D\quad\text{or}\quad A=D^{10}
$$
works **simultaneously** for all such $B$ and all $B$-rough integers $3X<x\le4.5X$. Namely
$$
 \boxed{\qquad ((\Pi_B-\Pi_A)g)(x)\gg D^{-1}.\qquad}                    \tag{9}
$$
The multiplier of the difference is in $[0,1]$, vanishes on every $q\le D$ arc of width $D/(2X)$ and is supported on the $B$ arcs: each smaller support lies inside the matching larger plateau. In the absence of a suppressed sign specified below, the pointwise gain is at least $.4\log B$. No lower on the number of selected linear primes is used in (9).

**Common zero budget.** Take the outlier, if any, from the joint list at $F=Z^{10}$, $\tau=\log F/L=10^{-7}$ in C077. With its notation, both remaining-mass bounds $10^{90}e^{-1/(100\tau)}$ and $10^{90}(704\tau\eta)^{1/(44\tau)}$ are still below $10^{-4}\eta$ in their respective cases. The same list bounds all the smaller projected-prime calculations because they use conductors $\le T$, heights $\le T^{10}$ and cutoff $.00004$; their explicit-formula class errors remain $\ll XT^{-9}L^2$ since $T\le Z$. If the outlier has conductor $w$, character $\psi$, real zero $\beta$, write $\eta=1-X^{\beta-1}$; otherwise take $\eta=1$ and omit its term. The only potentially suppressed case is $\eta<1/2$, $w\le B$, $\psi(x)=+1$.

At any of the scales $T\in\{D,D^{10},B\}$, C077 gives
$$
 (\Pi_Tg)(x)
 = C(T)-1_{w\le T}\psi(x)x^{\beta-1}C_w(T)+E_T(x),\qquad
 |E_T(x)|\le .0003\eta C(T)+O(C(T)/T+T^{-5}L^2).
$$
This uses the same $v_2$, as well as $B$-roughness even at the smaller scales. Choose $A=D$ if there is no outlier or $w>D^2$. Its exceptional term is then absent. If $w\le B$ in this case, C077 (5) gives
$$
 (\Pi_B g)(x)\ge .9997\eta C(B)+(1-\eta)(2-o(1))\log D-o(1).
$$
Subtract at most $1.0003 C(D)+o(1)$; the gain is $\ge .9\log D$ for large $X$. If $w>B$ or there is no outlier, subtract the same cost from $\ge .9997 C(B)-o(1)$. Whenever the sign is not suppressed the difference is $\ge.4\log B$, directly by the error bounds and $\log B\ge1000\log D$.

**Small exceptional conductor: cancel the constants before using repulsion.** If $w\le D^2$ choose $A=D^{10}$. For either $T=A,B$ sharpen the conductor estimate of C077 to
$$
 C_w(T)=\log(T/w)+c+\sum_{p\mid w}\frac{\log p}{p}
          +O_\epsilon((T/w)^{-2/5}w^\epsilon),                      \tag{10}
$$
with $C(T)=C_1(T)=\log T+c+O(T^{-2/5})$. Indeed factor the Dirichlet series of $(w/\varphi(w))1_{(r,w)=1}\mu^2(r)/\varphi(r)$ as $\zeta(1+s)H_w(s)$, where
$$
 H_w(s)=\frac w{\varphi(w)}
 \prod_{p\mid w}(1-p^{-1-s})
 \prod_{p\nmid w}\left(1+\frac{p^{-s}-p^{-2s}}{p(p-1)}\right).
$$
Writing $H_w(s)=\sum h_w(d)d^{-s}$, we have $H_w(0)=1$ and
$\sum |h_w(d)|d^{2/5}\ll_\epsilon w^\epsilon$. For the unrestricted factors use $\sum_p p^{-6/5}<\infty$; at primes of $w$ each factor in this absolute majorant is $\le p^\epsilon$ for large enough $p$. Convolve with the harmonic sum at $T/w$: extending the linear logarithmic term to all $d$ costs the stated error by $1+\log u\ll u^{2/5}$ for $u\ge1$, and the harmonic remainder costs the same. The constant is $\gamma_{\rm Euler}+H'_w(0)=c+\sum_{p\mid w}\log p/p$ by the local factors, proving (10).

Subtracting (10) with $\epsilon=.05$ leaves
$$
 ((\Pi_B-\Pi_A)g)(x)=
 (1-\psi(x)x^{\beta-1})\log(B/A)
 +O(D^{-3})+\mathcal E,\qquad
 |\mathcal E|\le .0003\eta(C(B)+C(A)).
$$
Here $T/w\ge D^8$. By the effective real-zero bound in C077, $\eta\gg 1/(DL)$, and $\log(B/A)\ge990\log D$. Thus the $O(D^{-3})$ error really is negligible **relative** to the suppressed difference; the result is $\ge.99\eta\log(B/A)$ and $\ge.4\log B$ outside suppression. A constant-error asymptotic in (10) would not prove (9).

**Consequence and limit.** Apply (9) directly to the deposit $R_E^B$ of $W_2(k)\Theta(P)$ on $B$-rough $Q$ for any $E\subseteq F_s^0$. With $S_E^B=\|R_E^B\|_1$, the true signed band contributes at least $c_0 S_E^B/D$ for some absolute $c_0>0$. This applies even on one row with one candidate and without any AP-goodness requirement. At $S_E^B>0$ with no genuine weighted hit,
$$
 -\langle R_E^B,(1-\Pi_B)g\rangle
 \ge \langle R_E^B,\Pi_Ag\rangle+c_0 S_E^B/D .
$$
So an actual medium failure must lose the larger amount beyond the band. A single quadratic-flag erasure at fixed mask changes the band by at most $O(S_E^B LB^3/X)=o(S_E^B/D)$ but the full signed pairing by $-R_E^B(Q_0)\log Q_0$. This band **alone** cannot detect that loss. It does not prove a witness or cover zero candidate mass.

**Mutual checks.** C2 verified the enlarged AP budget, local character factors, restricted indicator classes and pre-transfer grouping in the suppressed case. C1 verified the common zero budget, conductor expansion with power remainder, both choices of inner scale and the marked erasure test. Both approve the distinct scopes.
