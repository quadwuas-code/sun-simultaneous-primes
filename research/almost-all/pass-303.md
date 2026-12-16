# A303: Balanced short composite cofactors and a native fourth-factor switch

**R54 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A302](pass-302.md), [Council 300](handoff-300.md). Separate classical tests; no newly certified start.

## A1. A real upper on the new composite list: balanced cofactors through growing arity

Keep [A302](pass-302.md)'s exact $C_1$, all [A301](pass-301.md) short guards, squarefree outputs, multiplicities, $f$ prime, four signed weights and true composite $r$. Put $J=\log\ell$ locally (not $J_n$). For each $E$ take any set $\mathcal Q_E$ of primes with $\beta_q=\log_X q$ in $[1/J,.251]$, even selected from the actual row. Then the part $C_1[\mathcal Q]$ with $q=P^-(r)\in\mathcal Q_E$ satisfies
$$
 |C_1[\mathcal Q]|\le
 (3.563+o(1))I G(z)\sum_E g_E\sum_{q\in\mathcal Q_E}g_q/\beta_q+o(M_n),
 \qquad z=X^{.24995}.
 \tag{303.1}
$$
The bound holds even on replacing $\theta$ by $|\theta|$ on these sites. In particular, pay simultaneously for every
$$
 2\le h=\Omega(r)\le J/3,\qquad
 P^-(r)\ge X^{.5/h-J^{-7}}.
$$
This costs $o(M_n)$, not a fixed charge per arity. For the semiprime end alone the wider condition $P^-(r)\ge X^{.25-J^{-4}}$ also costs $o(M_n)$.

**Why a survivor upper counts the real marks.** For fixed $E,q$ mark $Eq\mid x$. Every actual remaining $x/(Eq)$ is free of primes through $\sqrt q$ since $f>X^{.49}$ and $q$ is the least prime in $r$. There is at most one such marked $f$ for this $E,q$: two of them would give $x\ge Eq(Z/E)^2=q Z^2/E>4X$ since $q\ge X^{1/J}$, $E\le e^{U/4}$. Thus the absolute coefficient is at most two per survivor. Without this uniqueness a multiplicity cost would be needed.

Use [A278](pass-278.md)'s two-stage upper, omitting primes of $E$, preliminary through $\exp(L/\ell^2)$ then second level and endpoint $\sqrt q$ with $F(1)=2e^\gamma<3.563$. The moving endpoint is above the preliminary cutoff. Omitting the three large marks above $t$ changes the product by $1+o(1)$. The whole support is $\le E q^{3/2}X^{O(1/\ell)}<X^{.49996}$ with divisor-power multiplicities, so [A277](pass-277.md) pays errors jointly for every allowed choice. The uniform prime law of A278 gives $G(\sqrt q)/G(z)=(1+o(1))\,2(.24995)/\beta_q$. Since $2\cdot 3.563\cdot 2(.24995)<3.563$, this proves (303.1).

**Arithmetic of the moving cut.** We have $\sum_E g_E\ll J^3$ by Mertens on $(t,e^{U/4}]$. Since $\log_X r=.5+O(U/L)$, the balanced events lie in the union of prime bands
$[.5/h-J^{-7},.5/h+O(U/L)]$ in exponent coordinates. These all lie in $[1/J,.251]$ eventually. By A278's prime law the $g_q/\beta_q$ cost per band is $O(h^2 J^{-7})$. Summing gives $O(J^{-4})$; for $h=2$ alone, widening as stated gives the same order. The resulting $O(I G(z)/J)+o(M_n)$ is negligible.

This is a true signed subpayment via an absolute upper, not an extension of [A295](pass-295.md)'s five-prime third-mark cut. All other $r$ still need the signed comparison $-C_1^{\rm rem}\le .005M_n$ up to vanishing error. It is not proved. $T_{\rm out}$, the separate complement with $F_\delta$ and the high-$J_n$ alternative remain.

## A2. A joint switch to a third genuine prime, with the entire power return paid

Use [A302 (302.A2)](pass-302.md)'s actual dense $\mathcal H$ and let $\mathcal B=\sum_{\mathcal H}(.5-\eta)M_{nqr}$. Combine both signed terms **before** estimating anything: $C_{\mathcal H}+\mathcal E-\mathcal B=(M_-^{\mathcal H}-M_+^{\mathcal H})/2$, by the exact masses, where $M_\pm^{\mathcal H}$ sum [A300](pass-300.md)'s original $M_\pm$ over these cells. This step uses the entire $\beta T^{>}$ return and $b-\beta I$, not a bound on either. Keep $\mathcal E$ with its [A302](pass-302.md) sign.

On the same $n,h,q,r$ roots before any terminal test put $A=|c(k)|$ on the true unflagged first candidate with $c(k)<0$, both linear primes, $(P_kx,P_l y)=1$ and $(y,n+1)=1$, zero otherwise. Use $\sigma_t=1$ on $I_-$ and $-1$ on $I_+$ for terminal primes. Put $m=qrt,\ v=y/m$ when $t\mid y$, and
$$
 \mathcal L=\left\langle A\sum_{t\mid y}\sigma_t\frac{\Lambda(v)}{\log v}\right\rangle,\qquad
 \mathcal P=\left\langle A\sum_{t\mid y}\sigma_t
    \left(\frac{\Lambda(v)}{\log v}-1_{\mathbb P}(v)\right)\right\rangle .
$$
Indeed $Yz<m\le Yz^4$, so $X^{.94602-4/2200000}\ll v\ll X^{.94602}/z$ and $v>Y$. For genuine prime $v$, $y=qrtv$ is squarefree and $z$-rough with exactly two small marks and just one terminal prime. The second flag is impossible by [A298](pass-298.md). This restores **all** original predicates, including the same genuine fourth factor. Therefore
$$
 2(C_{\mathcal H}-\mathcal B)=\mathcal L-\mathcal P-2\mathcal E .
 \tag{303.A2}
$$

**Uniform bound for the signed power correction.** In fact $|\mathcal P|\ll\#E\,H X^{.41935+o(1)}$ even charging absolute values. For each of at most $X^{.104+4/2200000}$ possible $m$ (unique ordering), powers $v=s^j$, $j\ge3$, give $\ll X^{.94602/3+o(1)}$ integer choices, each fixing $l>0$. For $v=s^2$ with $s$ prime, $s\nmid n$ since otherwise $s\mid l$ contradicts the true $P_l>s$. The class $l/s\bmod n$ squares to $m$, giving $\le 4^{\omega(n)}\sqrt{(m,n)}$ classes by prime powers. In one class two solutions satisfy
$$
 n\mid l_1s_2-l_2s_1,\quad
 |l_1s_2-l_2s_1|=\frac{n|s_1^2-s_2^2|}{l_1s_2+l_2s_1}
 \le \frac{n|s_1-s_2|}{2M}<n
$$
since $s_i=o(M)$. The ratios agree, hence the solutions coincide by $l_i^2+n=m s_i^2$. This costs only $X^{.156003+o(1)}$ per row and lag, using [A294](pass-294.md)'s determinant on this much smaller fixed multiplier. Weights are subpower throughout.

The sufficient $C_{\mathcal H}$ test is now $\mathcal L\le .0000248D+\mathcal P+2\mathcal E$. A fixed smaller $.0000247D$ on $\mathcal L$ suffices eventually. This remains a **signed third-prime** comparison on the real two-linear-prime edges, not an estimate for it. Neither [B301](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b895ffd7cf7f8ef8e6391d79ca7712056b34705b/research/pointwise-sieve/pass-301.md)'s radial returns on the longer strip nor [C301](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b3da3aa53e274568f28b39d5e8599299fb42aac5/research/factor-geometry/pass-301.md)'s conditional one-linear-prime slice gives it. No independent payment of the projected terms or change to the remaining [A302](pass-302.md) allocations.

**Mutual checks.** A2 checked A1's mark uniqueness, moving upper sieve, arity bands and costs. A1 checked A2's joint sign, exact prime restoration, square determinant and power exponents. Internal checks only. Signed: sun_r54_a1 and sun_r54_a2.
