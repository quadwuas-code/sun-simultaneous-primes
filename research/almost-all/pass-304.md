# A304: A whole-site short cancellation and a signed native rough list

**R54 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A303](pass-303.md), [Council 300](handoff-300.md). Separate classical tests. No newly certified start.

## A1. Return a broad actual part of the interior to whole higher-arity sites

Keep [A302](pass-302.md)'s exact signed $C_1$, guards, true weights and multiplicities, without first removing [A303](pass-303.md)'s nested bands. Write $q=P^-(r)$ and split by the **moving** boundary
$$
 q\ge x/(fZ) \quad(\mathrm{far}),\qquad y_1<q<x/(fZ)\quad(\mathrm{near}).
$$
Thus $C_1=C_{\rm far}+C_{\rm near}$; both have **composite** $r$. Let $D_{\rm far}$ be the whole $a_k A_Z(x)$ on the sites of the far list belonging to [A290](pass-290.md)'s actual $\mathcal I_n$, counted once. Then
$$
 C_{\rm far}=D_{\rm far}+o(M_n),\qquad
 T_{\rm in}+D_{\rm far}=-C_{\rm near}+o(M_n).
 \tag{304.1}
$$
In particular this **joint** signed return needs only $q<4X E/Z^2\le\exp((4.25+o(1))U)$, not all composite cofactors. The isolated $-C_1$ still requires the far part with its actual sign.

**Exact site proof.** On the far list $q\ge x/(fZ)\ge X/Z^2>E$, hence $a,b,c$ are the unique three smallest primes. Also
$$
 r/q\le Z/E < f.
$$
Thus every proper divisor of $r$ is at most $Z/E$, including equality, and $r>Z$. Since $r$ is composite, $f$ is the unique prime in $(Z/E,Z]$ among $x/E$; no duplicate mark occurs. Every $fd$ with $d\mid r$, $d>1$, exceeds $Z$ since $d\ge q>E$. In
$$
 A_Z(x)=\sum_{\substack{d\mid x/E\\d\le Z}}\mu(d)A_{Z/d}(E)
$$
all $d\le Z/E$ vanish, and the sole surviving candidate $d=f$ gives $-A_{Z/f}(E)=\theta(f)$ **with all four original signs**, even at $f=Z$. In contrast to [A293](pass-293.md) the entire site is accounted for here, and $c$ need not be under its third-prime cap.

Now $x$ is squarefree, $t<a<X^{.1999}$, $\Omega(x)\ge6$. Sites outside $\mathcal I_n$ therefore lie in [A285](pass-285.md)'s high-arity tail. There $T_n(x)\ge2\log\ell-o(1)$ by [A278](pass-278.md)'s prime law above $\exp(L/\ell^2)$ since $a\le e^{U/4}$. Thus the discarded arity tends uniformly to infinity, and A285's summable geometric majorant gives $o(M_n)$ here. No part of its old $.0041M_n$ allowance is credited again. Apply A302 to finish (304.1).

**New joint price, not an isolated estimate.** One sufficient allocation now is
$$
 -C_{\rm near}\le .005M_n,\quad
 T_{\rm out}\le .02916M_n,\quad
 D_n^*-T-D_{\rm far}\le .8848M_n .
$$
Indeed adding [A300](pass-300.md)'s $.01583556M_n$ upper and vanishing errors gives $.93479556M_n+o(M_n)<.9348M_n$ eventually. This replaces, not augments, the old comparison. All three inequalities remain unproved. Keep $F_\delta$ on its required profile, the forced $(1.4349-o(1))M_n$ total on a surviving row and the separate high-$J_n$ case.

## A2. A signed comparison for the actual marked rough list, at the row fee

Use [A303](pass-303.md)'s original $\mathcal H$, and put $\Xi=\mathcal L-\mathcal P=M_-^{\mathcal H}-M_+^{\mathcal H}$, so $\Xi\le .0000248D+2\mathcal E$ is the sufficient test from (302.A2). Keep all exceptions. The following calculation prices a **joint** arithmetic piece, not a separate upper on either of A302's two terms.

For each $n,h,q,r$ take possible first primes $X^{.00198}\ll p<X^{.27}$ by [A286](pass-286.md). Fix one root class $\rho$ modulo $pqr$ of $p\mid x,\ qr\mid y$; there are at most eight. On it let $a_\rho(l)=A(l)1_{P^-(x)=p}$ with [A303](pass-303.md)'s real $A$, and $d_\rho=\max_l a_\rho(l)$, zero on empty classes. The maximum is taken **before** requiring $t$ or its prime cofactor. Suppress zero classes. These bounded nonnegative integers keep the actual net $c(k)$, not an unsigned count of its constituent marks.

Take $U=L^{3000}$, $\Psi=P_k P_l x y$, $W_l=\log x\log y$, and on the physical $l$ interval with $k=l-h\in V$ set
$$
 N_{\rho,\pm}=\sum_{\substack{t\in I_\pm\ {\rm prime}\\t\ne p}}
      \sum_{\substack{l\ {\rm in\ class}\ \rho\\ t\mid y}}
       W_l d_\rho\,1_{P^-(\Psi)>U}.
$$
The actual sublist replaces $d_\rho 1_{P^-(\Psi)>U}$ by $a_\rho(l)1_{\mathbb P}(y/(qrt))$. It lies inside since $U<z$ eventually and the original gcd excludes $p=t$. Its total over classes with $w_h$ is exactly $M_\pm^{\mathcal H}$. Let $F_\pm$ sum the nonnegative **difference** with $w_h$, keeping label multiplicity. Thus an individual rejected label is an actual failed arithmetic condition or a missing layer of $a_\rho$, not an independent prime draw.

**Exact sieve price.** Put $\nu_s=\#\{l\bmod s:s\mid\Psi\}$ at primes $s\le U$, $V_U=\prod_{s\le U}(1-\nu_s/s)$ and $J_h=\int_{l,l-h\in V}W_l\,dl$. Then
$$
 N_{\rho,\pm}=B_\rho g_\pm+e_{\rho,\pm},\qquad
 B_\rho=\frac{d_\rho J_h V_U}{pqr},\qquad
 \sum_{\rho,\pm}w_h |e_{\rho,\pm}|\ll\#E\,H X^{.52496+o(1)}.             \tag{304.A2}
$$
Here and below $\rho$ includes its row, lag and tags. Truncate the no-factor expansion at even order $j=2\lceil .00005 L/(2\log L)\rceil$, majorizing the unsigned error by the $j+1$ term. Every inclusion-exclusion divisor $b$ through this order is coprime to $pqrt$ and $\le X^{.15+o(1)}$. CRT on each fixed root gives density $\gamma_t\prod_{s\mid b}(\nu_s/s)/(pqr)$, with $O(2\cdot6^{\omega(b)}L^2)$ rounding by partial summation. Even summing errors absolutely over $p,q,r,t,b$ costs at most
$X^{.27+4/2200000+.104+.15+o(1)}$ per row and lag. The main tails in both the complete and the physical truncations cost at most
$$
 X^{.52501+o(1)}
 \frac{(\sum_{s\le U}\nu_s/s)^{j+1}}{(j+1)!}
 \le X^{.52496+o(1)}
$$
using harmonic sums over prime tags and $\nu_s\le6$. Restoring $p=t$ **only in the main** costs $O(X^{.52501-.104+2/2200000+o(1)})$ by $\gamma_p\le2/p$ for such $p$. This proves (304.A2) including all exceptional kernels.

Set $\mathcal A=\sum_\rho w_h B_\rho(g_+-g_-)$ and $e=\sum_\rho w_h(e_{\rho,-}-e_{\rho,+})$. Thus
$$
 \Xi=F_+-F_--\mathcal A+e.
$$
On the profiled cells the corresponding part of $\mathcal A$ contributes at least $.499996\sum w_h B_\rho(g_++g_-)$ by [A300](pass-300.md); keep the exact other signed terms. The open comparison is $F_+-F_-\le\mathcal A+.0000248D+2\mathcal E-e$. The rejected list can be much larger than the true mass. This is no estimate of its signed excess and no extra allowance against [A302](pass-302.md)'s open tests.

**Mutual checks.** A2 checked A1's moving boundary, unique remaining prime mark, whole-site sign, tail and joint allocation. A1 checked A2's real sublist, prime tags, absolute CRT price, factorial cutoff, signed restoration and gap. Internal checks only. Signed: sun_r54_a1 and sun_r54_a2.
