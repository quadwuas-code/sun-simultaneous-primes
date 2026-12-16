# B307: A paid six-trace diagonal and a second centered detector on the modulus

**R54 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 300](handoff-300.md). Separate classical comparisons; no cross-credit.

## B1. The real second-label average pays the complete six-trace diagonal

Use [B306 (238)](pass-306.md) after its cuts, but take the ambient mean over $c'\asymp C_0$ **before** testing the upper, fixing $v'$ and the first label. This suffices by the same two Cauchy steps, the first now over both $f,c'$ on the nonnegative brackets. Write $K_a(x),K_b(x)$ for the normalized real trace products in $g_*$ with the actual slope vectors $a,b$ of $i,i'$ respectively. $a$ is fixed; $b$ varies with $c'$. At each $p\mid P$, $b\ne a$, and two second slopes agree exactly when the corresponding integers $c'$ agree, by B292. Let $\ell=(f,k,h,c')$ range over the true list, $u=Wk\bar f$, $y=hf^2$ modulo $P$, and put
\[
 \lambda_\ell=\frac{2(L_f-k)C_{f,k}(h)}{FC_0L_f^2},\qquad
 J_\ell(x)= K_a(x+u)K_b(x+u)K_b(x)e_P(yx).
\]
We have $\sum|\lambda_\ell|\ll X^{o(1)}$ and $\max|\lambda_\ell|\ll W/(C_0P)$ since $F L_f T\asymp P/W$. The mean is the real part of $P^{-1/2}\sum_x K_a(x)\sum_\ell\lambda_\ell J_\ell(x)$. By Cauchy, a sufficient test is
\[
 \Re\sum_{\ell,\ell'}\lambda_\ell\overline{\lambda_{\ell'}}
            \sum_{x\bmod P} J_\ell(x)\overline{J_{\ell'}(x)}
           \ll X^{-.00260+o(1)} .                                 \tag{240}
\]
This stronger squared test is not a claim that the one-sided bound requires it.

**Pay all possible exceptional complete factors.** At $p\mid P$ the six maps occur with even multiplicities and zero twist only if $b=b'$, $u=u'$, $y=y'$ locally (primes on letters denote the second record). Indeed the two maps of slope $a$ must first match; $u\ne0$ locally. All other complete factors are $\ll\sqrt p$ by [FKM, Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18).

* On coincidence throughout $P$, the second record has the same $c'$. B306 gives $k/f=k'/f'$ over the rationals and $hk^2=h'k'^2$ over the integers. Since $h\ne0$, each first record has only $X^{o(1)}$ partners by the divisor bound. Even paying $P$ costs $\ll X^{o(1)}W/C_0\ll X^{-.0465+o(1)}$. **Without** the $c'$ average this argument gives $W$, insufficient.
* In a two-prime shape with coincidence only at $p$, take any second shift index $k'$. It determines at most one $f'$ by $u=u'\bmod p$ since $F<p/2$, then at most one $h'$ since $4K<p$; $c'$ is fixed. Thus the weighted cost is $\ll X^{o(1)}\sqrt{Pp}/(FC_0 T)$. Here $\log_X p\le.2244$, $T\ge X^{.086-o(1)}$, so the exponent is at most $.223+.1122-.1948-.0613-.086=-.0069$.

All exceptions therefore fit (240). The remaining normalized six-map correlations must still cancel in the joint sum; their individual square-root bounds do not give (240). We use neither an independent second-root sample nor an artificial extension of the physical cell.

## B2. A second centered detector on the modulus itself

Keep [B305 (237)](pass-305.md)'s $T_d$, $k_*$, $q_e$, and put $Q_*=n+k_*^2$, $v(d)=\prod_{p\mid d}(1-f_p)$, $\alpha_e=|A_e(q_e)|/\log q_e$. For an integer $z$ define $U_e[z]=\prod_{p\mid e}(1_{p\mid z}-f_p)$, so $T_d=\mathcal L_I^0[U_d[Q]]$. The **whole** high part in (237), for either profile, is exactly
\[
 -\frac1{LV_D}\sum_{d>D_{\rm AP}}\frac{\mu(d)T_d}{v(d)}
 \sum_{e:\ [e,d]<Q_*}\alpha_e U_e[d]\,
             v(t) W_t(Q_*/[e,d]),\qquad t=d/(d,e),                \tag{241}
\]
where $[e,d]$ denotes the lcm and $d$ is odd squarefree. Indeed $r=(e,d)$, $q_e/t=Q_*/[e,d]$ and $A_e/\log q_e=-\mu(e)\alpha_e$. The key exact coefficient identity is
\[
 \mu(e)\mu(t) f_{e/r}
       = \mu(d)\,U_e[d]/v(r),
\]
since $U_e[d]=v(r)\mu(e/r)f_{e/r}$. In particular, where the radial factor is positive, **all full incidences $e\mid d$ have the same sign at a fixed $d$**, even across the two original mark types. The opposite contributions in this basis have to come from missing primes, different moduli, or other terms in the ledger.

**An actual aggregate cut.** On [B306 (239)](pass-306.md)'s small-kernel predicates, restrict first to $D_{\rm AP}<d\le Z=X^{1.109}$. Then $q_e/t\gg X^{.0003}$ for every $e$. All $e$ enter, and $v(t)W_t$ may be replaced by $J_e$ at total cost $o(1)$. Put
\[
 F_*(d)=\sum_e\frac{\alpha_e J_e}{LV_D}U_e[d],
 \qquad V(Z)=\prod_{p\le Z}(1-f_p).
\]
Take independent Bernoulli variables of parameters $f_p$ on primes through $Z$ and let $d$ be the product of selected primes. Its law is $\nu(d)=V(Z)f_d/v(d)$ on this full finite space. We use this **only for summing the arithmetic coefficients**, not to model $Q$. Distinct labels are orthogonal, with all multiplicity of a label kept inside $\alpha_e$. Hence
\[
 \mathbb E_\nu F_*^2=\sum_e(\alpha_eJ_e/(LV_D))^2 f_e v(e)\ll1:
\]
use [B294](pass-294.md)'s bounded normalization and $\sum_{X^{.0464}<p\le X} f_p\ll1$ with at most three prime factors per label. No orthogonality on the restricted interval is asserted.

Thus for **any** selected subset $\mathcal D$ of this $d$ interval its normalized signed contribution, with the original finite weights up to $o(1)$, is
\[
 -V(Z)^{-1}\mathbb E_\nu[1_{\mathcal D}\mu(d) F_*(d) T_d/f_d].
\]
Set the ratio to zero when $f_d=0$: a zero-density prime dividing $Q$ would have to divide $P$, impossible here since $P$ is prime, $P>n+1$ and $Q\equiv n(n+1)\bmod P$. By Cauchy one can therefore delete any union with $\mathbb E_\nu[1_{\mathcal D}|T_d/f_d|^2]=o(V(Z)^2)$; for example all $|T_d|\le f_d L^{-2-\epsilon}$ by $V(Z)\gg L^{-2}$. This is a coefficient-sensitive cut, not a claim that the retained moduli are few. The joint signed contribution on the rest, the longer $d$ range (including finite terminal weights), and the unrestricted-profile test remain open.

**Mutual checks.** B2 checked the Cauchy order, actual slopes, complete coincidence counts and both prices. B1 checked the signed lcm identity, full incidences, kernel restriction, coefficient-only orthogonality and zero-density convention. Internal checks only. Signed: sun_r54_b1 and sun_r54_b2.
