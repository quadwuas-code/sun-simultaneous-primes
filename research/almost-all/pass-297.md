# A297: A signed short return to many actual small factors and a reversal of native signed centers

**R53 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A296](pass-296.md), [Council 290](handoff-290.md). Classical, separate physical ledgers. No new prescribed start.

## A1. Shift the exact signed ledger to a growing multiplicity, with its full coefficient

Keep all [A291](pass-291.md) short tests, $t=t_\delta$ and either [A296](pass-296.md) value of $D$ on its stated profile. Let
$$
 s=s(x)=\#\{q\mid x:\ q\ {\rm prime},\ t<q\le D\},\quad
 T_D=\sum_{D<q\le4X,\ q\ {\rm prime}}g_q,\quad
 h=\left\lfloor\min(.002\ell/\log\ell,T_D)\right\rfloor.
$$
Here $h\to\infty$ by the A278 law above $\exp(L/\ell^2)$. For $i=2$ or $3$ separately put
$$
 P_i(s)=\sum_{j=i}^h(-1)^{j-i}\binom{j-1}{i-1}\binom sj .
$$
On $s\le h$ this equals $1_{s\ge i}$ by binomial inversion (the $j$th difference at zero is the alternating binomial tail). Then
$$
 \sum_{k\in\mathcal I_n,\ s\ge i} a_k A_Z(x)
 =\sum_{k\in\mathcal I_n,\ s>h} a_k(1-P_i(s))A_Z(x)+o(M_n).           \tag{297.1}
$$
The residual has its **actual multiplier**, which can be large. For $i=2$ this moves all five-factor terms with $b\le D$ jointly with the rest on this mask, without restricting $c$. In particular it includes every positive term with $m/Z\le D$ by (291.1). For $i=3$ the left side is exactly A296's third-prime sum. The two identities cannot be added as savings.

**Price the polynomial before restricting arity.** Each $\binom sj$ marks a squarefree $u\mid x$ with $j$ primes in $(t,D]$, hence $u\le D^h\le e^{.0024U}$. Replicate [A289](pass-289.md)'s signed $A_Z$ calculation on $P^-(x)>t$ with even exclusion order $k_0=2\lceil\kappa_0\ell/(2\log\ell)\rceil$, where $\kappa_0=2.02$ or $1.01$ respectively. Including the first omission all moduli fit
$$
 Z D^h t^{k_0+1}\le Z\exp((.9922+o(1))U)<R.
$$
The exclusion label $e$ and $u$ are coprime. For each retained pair use [A279](pass-279.md)'s harmonic estimate with $eu$ in place of $e$. In the first omission pair by a prime of $e$, stripping the common part of the near-$Z$ divisor with **all** of $eu$ as in A289. The additional cost in either complete main is bounded by
$$
 (1+h)^2\sum_{u}2^{\omega(u)}g_u\le\ell^{O(1)}
$$
since $\sum_{t<q\le D}g_q=O(1)$ over primes. Thus the omitted main in $I$ units is at most $L^{b_0-1-\kappa_0+o(1)}=o(G(z))$. All grouped errors have divisor-power multiplicity up to a polylog factor. On unexpanded rough sites the squarefree restoration follows by [A280](pass-280.md)'s second moment argument with a larger fixed divisor power.

On squarefree sites the low arities cost $O(E_n)$ by A280: at least two marked primes preclude $p\le Z$ there by $D^2 Z^2<X$, and a dominant prime with $1<m\le Z$ contributes zero. The least prime is below $X^{.1999}$ whenever a mark occurs. On the excluded large arities $r=\Omega(x)$ we have $h\le T_D\le T_n(x)\le .08r$, and $r\to\infty$. Consequently
$$
 |P_i(s)|\le r^2\sum_{j\le .08r}\binom rj\le r^2 e^{.279r}
$$
by the binomial entropy bound. [A285](pass-285.md)'s majorant for the $2^{r-1}$ weight is $1250 e^{-.299r}$ in $I G(z)$ units before the pooled errors. The product tail is summable, and its progression errors remain negligible after another fixed divisor power as in A285. This proves (297.1) with no reuse of its old tail credit. The weighted residual, the other $D_n^*$ terms including $F_\delta$, isolated $.05M_n$ edge and high-$J_n$ branch remain unpaid.

## A2. Forcing a second true small prime reverses the signed center

On [A291](pass-291.md)'s **original** $c(k)<0$ edges write $W=w_h|c(k)|\log x\log y$, $j=\#\{r\mid y:z<r\le z^2,\ r\ {\rm prime}\}$, and keep $j\ge1$. Work directly before [A294](pass-294.md)'s relaxations. Set $r=P^-(y)$; for $j\ge2$ take $t$ the largest of these $j$ primes. Keep both genuine prime labels and all original cofactor, least-prime, gcd and flag tests in $W$.

Use [A296](pass-296.md)'s $J_r$ on $j=1$. On $j\ge2$ fix both roots and set
$$
 J_{rt}=-\sum_{e\le Y,\ P^-(e)>z,\ (e,rt)=1}\mu(e)\gamma_e
 \big(1-1_{er\le Y}-1_{et\le Y}+1_{ert\le Y}\big).
$$
Replacing $\gamma_e$ by $1_{e\mid y}$ gives **exactly** $-a_Y(y)$: group divisors by intersection with $rt$. Thus this is the bare complete center on each progression modulo $rt$ with the real mask in the weight; for either one or two marks the same measured-mean rounding as A296 still fits since $.42089+.104+4/2200000<.5249$.

Put $A=228800$, $c_0=\rho(A-2)>0$. On [A293](pass-293.md)'s sufficiently refined fixed-mesh profile with A295's $\gamma$, uniformly
$$
 0<J_r\le1.0001c_0,\qquad
 J_{rt}\le-.9999c_0,\qquad
 J_{rt}\le-228750c_0\ \text{if }rt\ge z^3 .
$$
Indeed for $u=\log_z r$, $v=\log_z t$, the two-mark comparison is
$-\rho(A)+\rho(A-u)+\rho(A-v)-\rho(A-u-v)$.
Each middle term is at most $\rho(A-u-v)/(A-2)$ by the delay integral. The last magnitude is at least $c_0$, or $(A-2)c_0$ on the stated wider pair. The two removed prime masses cost $O(1/z)$; fixed endpoint bracketing as in A296 suffices for these strict margins.

Let $M_1,M_2,M_3$ sum $W$ on profiled edges with respectively $j=1$, $j\ge2$ and $rt<z^3$, $j\ge2$ and $rt\ge z^3$. Write $J^\dagger$ for the chosen one- or two-mark center and $B_{\rm ex}$ for $\sum WJ^\dagger$ on all remaining edges. A **necessary** compensation for the first-strip price is
$$
 \sum W(-a_Y(y)-J^\dagger)
 \ \ge\ c_0(.9999 M_2+228750 M_3-1.0001 M_1)-B_{\rm ex}-.00025D .
$$
The exact threshold is $-\sum WJ^\dagger-.00025D$. No occupancy is presumed; even every selected row might be exceptional. This sign change moves an equal and opposite amount into the actual discrepancy, not into $S_1$. The weighted inequality, signed complement and separate flag return are not removed.

**Mutual checks.** A2 checked A1's marked polynomial, complete and omitted costs, entropy tail and exact multiplier. A1 checked A2's two-prime intersection signs, delay inequalities, progression support and necessary compensation. Internal checks only. Signed: sun_r53_a1 and sun_r53_a2.
