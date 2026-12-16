# B326: Dilation positivity and an input-side Hilbert obstruction

**R56 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 320](handoff-320.md). Separate classical tests; no cross-credit.

## B1. A signed contrast bound on the surviving common array

Return to [B320 (266)](pass-320.md)'s **linear** array on the B310 cells. Keep its actual $B_{\chi,\psi}$, the common cuts and common largest-entry deletion $\mathcal R_*$, not B318's adaptive deletion. For any CRT units $r,s$ put
$S(r,s)=\sum_{\mathcal R_*} B_{\chi,\psi}\chi(r)\psi(s)$.
Then for any finitely supported complex coefficients $u_r$,
\[
 -\Re\sum_{r,s}u_r\overline{u_s}S(r,s)
              \ll X^{-.00130+o(1)}\Big(\sum_r|u_r|\Big)^2 .        \tag{278}
\]
In particular for any $r$ whose square is locally $\pm1$, on the **actual** retained array the real sum on $(\chi\psi)(r)=-1$ is at most the sum on $(\chi\psi)(r)=1$ plus this error for unit mass. Indeed contributing characters are locally even. This is a relative sign test, not an upper on $S(1,1)$.

**Restore with both twists.** Multiplying the two Fourier coefficients by $\chi(r),\psi(s)$ dilates the two real kernels independently to $\mathscr K(rx),\mathscr K(sx')$ in [B316](pass-316.md), **not** the reciprocal phase. The $X^{-.0014+o(1)}$ restorations hold uniformly: the common largest entries use unchanged magnitudes; [B319](pass-319.md) and [B317](pass-317.md) use unchanged polynomial coefficient norms and argument counts, B316 uses unchanged marginal norms, and the physical [B315](pass-315.md) exclusion uses the bounded complete kernels. No mask is refitted.

Use [B312 (250)](pass-312.md)'s $x_j=f(t+Q_0j)$, $D(t)$ and actual restricted $t$ interval. At the two actual slopes $a,b$ put
\[
 Z_r=\sum_{|j|<K,\ (x_j,P)=1} a_j^w \mathscr K(rx_j)
        \prod_{p\mid P} e_p(-(a+b)(P/p)W/x_j).
\]
Then $S(r,s)$ agrees to $O(X^{-.00130+o(1)})$ with the positive Gram
$\sum_{f,c'}\nu(f,c')P^{-1/2}\sum_t D(t)Z_r\overline{Z_s}$.
Indeed $j'=j-h$ gives precisely the original phase since $x_j-x_{j'}=f^2Wh$. The added $h=0$ costs $\ll X^{o(1)}\sqrt P/(L_f T)\le X^{-.0105+o(1)}$ by $\sum D=P/L_f$ and $\sum|a_j^w|^2\ll1/T$. For $0<|h|\le T X^{-.00130}$ use $\sum_j|a_j^w a_{j-h}^w|\ll1/T$ and the following uniform $O(\sqrt P\log P)$ bound in $t$.

**Why the displaced kernels complete.** Locally these are two factors $K_p(c/(t+A)^2)$ with unit numerators and distinct poles since $Q_0h$ is a unit. For $z\ne0$,
\[
 K_p(c/z^2)=p^{-1/2}\sum_v \chi_2(v^2-4c)e_p(v/z):
\]
count the roots of $u+c/u=v$ and drop the constant by orthogonality. [FKM, Proposition 3.9 and proof](https://arxiv.org/pdf/1405.2293#page=24) applies: quadratic character, two simple geometric roots with distinct nonzero ordered differences, $p>5$. The rank-two Fourier sheaf has geometric monodromy containing $\mathrm{SL}_2$, and two distinct wild characters at infinity. Pullback by $1/(t+A)$ preserves geometric irreducibility and moves this nonscalar inertia to $-A$; the other sheaf is lisse there. Thus no rank-one twist makes one geometrically dual to the other. By Schur's lemma there is no top compactly supported cohomology in the tensor product with the reciprocal and arbitrary linear additive twist. All conductors are bounded (two simple reciprocal poles, tame at the original zero, bounded wild breaks). [FKM, Proposition 1.1](https://arxiv.org/pdf/1405.2293#page=3) gives $O(\sqrt p)$; omitted poles cost $O(1)$. Multiply by CRT, complete the interval with logarithmic cost and use $D$'s nonnegative Fourier mass one. This proves the Gram comparison and (278). The units test the **same** common array; no average dilation replaces its required value at identity.

## B2. A floor on the actual whole-support Hilbert price

On [B325](pass-325.md)'s exact small-kernel bins use [B307 (241)](pass-307.md)'s notation $Z=X^{1.109}$, $V=V(Z)$, $\nu(d)=V f_d/v(d)$, $F_*(d)$ and $T_d$. Let $\mathcal D$ consist of odd squarefree $X^{.8905}<d\le Z$ excluding [B308](pass-308.md) and [B309](pass-309.md)'s two priced sectors and the [B312](pass-312.md) physical packet moduli. The terminal packet is already above $Z$. Omit $f_d=0$ throughout. The single Cauchy price on the remaining interval satisfies, eventually,
\[
 \frac1V\left(\mathbb E_\nu[1_{\mathcal D} F_*^2]\right)^{1/2}
 \left(\mathbb E_\nu[1_{\mathcal D}|T_d/f_d|^2]\right)^{1/2}
                         >.000129.                                \tag{279}
\]
This lower bound uses **different** subfamilies in the two norms. It rules out this global Cauchy estimate alone at the $.000007739$ scale, not a better grouping, compensation elsewhere, or the actual signed target.

**Real input floor.** Use all $d=ps$ with prime exponents $x\in(.39,.45]$, $y\in(.54,.65]$ respectively; $.93<x+y\le1.10$ places them in $\mathcal D$. The mass in $f_d$ is $\log(.45/.39)\log(.65/.54)+o(1)>.02653$ by [B306](pass-306.md). All products dividing some $Q$ in this actual bin together have $f_d$ mass $\ll X^{.90-.93+o(1)}$: each integer site gives boundedly many such divisors. On the rest, writing $I_p=\mathcal L_I^0[1_{p\mid Q}]$ as in B308,
\[
        T_{ps}/f_{ps}=T_1-I_p/f_p-I_s/f_s.
\]
The same [B261 (159)](pass-261.md) good prefix input through $.8905$ gives $\sum_p |I_p-f_pT_1|=o(1)$ on both bands by partial summation, with $T_1=1+o(1)$. Thus this ratio equals $-1$ up to $o(1)$ in $f_d$-weighted $L^1$ on the empty products. By Cauchy on this restriction the second expectation divided by $V$ exceeds $.02653$; we used $1/v(d)\ge1$. We have not bounded an occupied product or assumed the real roots behave randomly.

**Coefficient floor.** Now use $d=et$, with every retained two-prime label $e=pv$ and a prime $t$ of exponent in $(.02,.0464]$. These lie in $\mathcal D$, have unique such $e$ and $t$, and $t$ hits no mark. In $F_*(d)$ start at $-S$ of B308 and expand the two indicators for $p,v$. The joint increment is exactly $\alpha_e J_e/(LV_D)>.149$ eventually by [B294](pass-294.md); only this original label contains both. Negative single increments can come only from two-prime labels, since all three-prime increments at one factor have positive sign. Their total magnitude is bounded above by
\[
 .150\cdot .0002(1/.504+1/.3505)+o(1)<.000146 .
\]
Indeed at fixed $p$ or $v$ the other prime ranges over an exponent interval of length at most $.0002$, with respective lower edges $.504,.3505$. Apply B306's uniform harmonic law and extend the negative sums before estimating. As $S\le.00000404+o(1)$ we have $F_*(d)>.148$ uniformly.

By [B295](pass-295.md)'s negligible deleted mass, the two-prime $f_e$ sum is at least $.0002\cdot .036/(.54\cdot .3867)+o(1)>.00003447$ by the B294 bands. The $t$ sum exceeds $.8415$ by the same law. Consequently the first expectation divided by $V$ exceeds $.148^2\cdot.00003447\cdot.8415$. This proves (279). In particular the real $T_d/f_d$ cannot have $o(V^2)$ second moment on the whole remaining support. The direct signed price on products containing both large and small mark roles remains to be tested.

**Mutual checks.** B2 checked B1's primewise reciprocity sign, displaced poles, Fourier sheaf hypotheses and Gram orientation. B1 checked B2's empty-product argument, exact support, sign expansion and numerical lower. Internal checks only. Signed: sun_r56_b1 and sun_r56_b2.
