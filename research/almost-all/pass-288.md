# A288: Individual short adverse terms and a native centered second moment

**R52 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A287](pass-287.md), [Council 280](handoff-280.md). The short kernel condition is explicit, not presumed on named starts. The independent native calculation retains the true graph. Neither delivers the every-start target.

## A1. Individual adverse five-factor terms below the first cutoff

Keep [A281](pass-281.md)'s actual short predicates and [A282](pass-282.md)'s $t=\exp(\ell^{5/2})$, $\ell=\log L$. Use [A287](pass-287.md)'s **specific** nonexception test $(\nu,a)=(9/2,84)$. Put $E_0=\exp(L/\ell^2)$. For $q=P^-(x)\le t,\ 5\le r=\Omega(x)\le79$, use exactly [A284](pass-284.md)'s terms
$$
             -\mu(d),\quad d\mid x/q,\quad Z/q<d\le Z .
$$
The sum of $a_k$ over **all these terms counted with multiplicity** for which $d$ has at most one prime factor $\le E_0$ is $o(M_n)$. This pays absolute values, not just their signed sum. In particular at $r=5$ every negative term is paid on this population, including $p,m>Z$: an adverse $d$ must have even arity, $1$ and $x/q$ are out, so $d$ is a pair and $E_0^2<Z/q$. For higher arities in the stated range any unpaid adverse term here has at least four factors in $d$, at least two through $E_0$ besides $q$.

**Price.** Write $d=fv$ with $f$ its largest prime. Then $f>X^{.006}$ eventually since $(Z/q)^{1/78}>X^{.006}$. Let $y'=\exp(.001U)$, $V=\exp(.4U)$. Mark $q,f,v$ and also the entire product $e$ of primes through $y'$ in $x/(qd)$, allowing $e=1$. Sift the remaining list through $y'$ except for the marked primes. These actual terms survive, and
$$
 qd e V^2\le t Z (y')^{79} V^2<R .
$$
Thus [A286](pass-286.md)'s physical upper square gives $\ll I G(y')g_q g_f g_v g_e$ per marked choice before the collectively negligible progression errors. Indeed the mean log divisor is $\le2\log y'+O(1)$, omitted marked primes change the product by $1+O(1/w)$ at bounded arity, and the entire tuple multiplicity at a final modulus is divisor-power bounded.

For fixed $q,v$, the possible $f$ lie in $(Z/(qv),Z/v]$ above $X^{.006}$, so A278's prime law gives $\sum_f g_f\ll\log q/L$. Also $\sum_{w<q\le t}g_q\log q\ll\log t$. The remaining prime slots in $v,e$ number at most $77$ since $q$ and $f$ were already marked. Each prime slot in $e$ costs $O(\log\ell)$ by Mertens through $y'$. The slots in $v$ above $E_0$ cost $O(\log\ell)$ each, and at most one other costs $O(\ell)$. Enlarging these nonnegative sums gives an upper
$$
 \ll I G(y')\,(\log t/L)\,\ell(\log\ell)^{77}+o(M_n).
$$
By A286's product ratio and (287.1), $G(y')/G(z)\ll L\log Y/(\log y')^2$ with $\log Y=\ell^{9/2}/(\log\ell)^{84}$. Hence the displayed upper is $o(M_n)$. This uses no new edge or prime-independence assumption. It cannot be added as a separate gain to the signed cancellation of this same population. Nothing here prices the analogous $q>t$ terms or disposes of the actual exceptional names.

## A2. Exact centered second moment with a physical upper sieve attached

Return to [A286](pass-286.md)'s **actual** $n\in E$, lag, least-prime $p$ and its root progression $\mathcal J$, and put $Z_p(k)=\sum_{p\nmid s}\mu(s)R_s(k)$ with the same $s\le Y$; omitted $p\mid s$ terms vanish there. The following is a second-moment test of the discrepancy in (286.A2), not a new signed credit against [A287](pass-287.md).

Put $T=X^{.00197}<p$ eventually. For primes $q\le T$ let $X_q$ indicate a forbidden class:
$$
 q\mid P_0P_1F_0 F_1 \quad(q\le z),\qquad q\mid P_0P_1F_0 \quad(z<q\le T).
$$
Use the integer Selberg upper square $B(k)^2$ of radius $X^{.0234}$ on these events, with $B=1$ on survivors, as constructed in A286's first section with local means the forbidden fractions $\gamma_q$. A full local obstruction makes the actual graph empty at this lag; otherwise write $V_h=\prod_{q\le T}(1-\gamma_q)$. In the complete product of residues modulo the respective prime squares, denoting expectation by $\mathbb E$, one has
$$
 V_h\le\mathbb E B^2\le V_h/.49.
$$
Indeed the complete mean log divisor is at most $6\log T+O(1)$ and $1-6(.00197)/.0234>.49$.

**The legal centering survives this square.** Condition on all $X_q$, writing $u_j$ for the conditional probability of A286's $U_j$. On $z<q\le T$, $U_q$ implies $X_q=0$; the conditional divisibility fraction on $U_q$ stays exactly $\pi_q$ whenever $U_q$ remains possible. Different primes remain independent in this *complete calculation*. Consequently for $p\nmid st$,
$$
 \mathbb E(R_s R_t\mid (X_q))=
 u_{[s,t]}(\pi_{[s,t]}-\pi_s\pi_t).
$$
This follows by expanding both centered terms on the intersection. The conditional second moment of $Z_p$ is therefore bounded above by
$\prod_{z<q\le Y}(1+3\pi_q)\le(1+o(1))228800^6$
using $\pi_q\le 2/q+O(q^{-2})$ and Mertens. It is also at least
$$
 \sum_{\substack{Y/z<q\le Y,\ q\ne p\\q\ {\rm prime}}}u_q\pi_q(1-\pi_q)
$$
because such primes occur in no other $s\le Y$ and their centered terms are orthogonal to the rest. There is no assertion of many split primes on an unknown selected row.

**Actual progression transfer.** Uniformly,
$$
 \sum_{k\in\mathcal J} B(k)^2 Z_p(k)^2
 =\#\mathcal J\ \mathbb E(B^2 Z_p^2)+O(X^{.2548+o(1)}).              \tag{288.A2}
$$
Indeed each of the two square factors before multiplication has divisor support through $X^{.0234}$ and divisor-bounded coefficients. Each pair $s,t$ costs only $X^{o(1)}$ congruence classes after A286's legal-lift expansion and the sieve congruences with at most six roots per prime. Even shared primes give intersections of classes, not independent copies. All resulting moduli are coprime to $p$, so rounding once per class proves the claim since $2(.0234)+2(.104)=.2548$. Over $p$ and roots the error is $O(X^{.5248+o(1)})$ per lag, below the row fee scale even with fixed log powers.

Every true site in the discrepancy has $B=1$, so (288.A2) gives an upper for its actual squared noise after restriction. The lower is only on the **majorant's** complete comparison, not a lower on the true prime graph. Neither a second moment nor removal of low products determines the sign of the original weighted covariance.

**Mutual checks.** A2 checked A1’s prime-slot count, marked product support, character cutoff and log powers. A1 checked A2’s legal conditioning, overlap Gram formula, terminal prime terms and physical Selberg rounding. Internal checks only. Signed: sun_r52_a1 and sun_r52_a2.
