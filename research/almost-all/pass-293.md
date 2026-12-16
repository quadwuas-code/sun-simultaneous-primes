# A293: Short prime bands returned to their true higher arities and a favorable native center

**R53 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A292](pass-292.md), [Council 290](handoff-290.md). Classical, on separate populations. The [B290](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b06fbfbbf10cba5e3ae11953d87a468b65710f77/research/pointwise-sieve/pass-290.md) high least-prime return and [C290](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/01de5ed2d8887dfe06cfa80fb3f2e20018f66606/research/factor-geometry/pass-290.md) conditional native semiprime bill are not short-row estimates. No newly certified start.

## A1. Cancel the real five-factor term with a specified part of the actual higher-arity sum

Keep the entire [A291](pass-291.md) short test including $J_n\le M_n/4$. Put $D=\exp(1.90\ell^3\log\ell)$ and take the three smallest primes $t<a<b<c\le D$ of $x$; set $E=abc$. Let $T_{\le D}$ denote **only** the genuine $T_{5,e}$ on this third-prime cut. Then
$$
 T_{\le D}+
 \sum_{\substack{k\in\mathcal I_n,\ \Omega(x)\ge6\\t<a<b<c\le D}}
 a_k\!\sum_{\substack{f\mid x/E,\ f\ {\rm prime}\\ Z/E<f\le Z}}
            (-A_{Z/f}(E))=o(M_n).                                    \tag{293.1}
$$
This pays a joint signed part of the original $D_n^*$, on both profiles, not the two terms separately. Indeed decompose $A_Z(x)=\sum_{d\mid x/E,\ d\le Z}\mu(d)A_{Z/d}(E)$. The unit and all $d\le Z/E$ vanish. Each prime term equals [A291](pass-291.md)'s $\theta(f)=A_Z(Ef)$. For five factors, $r=x/(Ef)>X/R$ is prime, so this is precisely the four-band test. Conversely $f>Z$ costs zero there. For $\Omega(x)\ge6$ retain every uncharged composite $d$ and all other regions. With five factors on the stated third-prime cut, $p\le Z$ is impossible by $E Z^2<X$, and $p>Z$, $m\le Z$ has zero coefficient.

**Physical calculation.** First take all $t<a<b<c\le D$ and $Z/E<f\le Z$ prime, marking $Ef\mid x$, excluding every prime through $c$ outside $E$ and initially omitting squarefreeness. Truncate this exclusion by inclusion-exclusion at even order
$h=2\lceil .52\ell/(2\log\ell)\rceil$.
Including the first omitted label the support fits $Z D^{h+4}\le Z\exp((.988+o(1))U)<R$. All coefficients grouped at a final modulus are divisor-power bounded, so [A280](pass-280.md)'s extension of (277.1) pays the pooled errors. The signed main still uses [A292](pass-292.md)'s three differences in $f$: each exclusion label is independent of $f>X^{.49}$. Its absolute label sum in complete mean costs at most $\exp(\sum_{j\le D,\ j\ {\rm prime}}g_j)=\ell^{O(1)}$. Hence that center is $o(M_n)$.

The unsigned first omitted main divided by $I$ is at most
$$
 \ll\frac{\log D}{L}
 \left(\sum_{t<j\le D,\ j\ {\rm prime}}g_j\right)^3
 \frac{\left(\sum_{j\le D,\ j\ {\rm prime}}g_j\right)^{h+1}}{(h+1)!}
 \le L^{-1.52+o(1)}.
$$
Use $|\theta|\le2$, the large-prime law for $f$, Mertens and $\log D/\log t=O(1)$. This beats A290's floor. Restore squarefreeness on the unexpanded rough mask: even before restoration $a,b,c$ are the first three **distinct** prime divisors, at most two $f$ occur, and A280's bad-site estimate suffices.

Finally omit exactly the sites outside $\mathcal I_n$. Here $a<X^{.1999}$ and at least five factors occur. On the discarded tail [A285](pass-285.md)'s $T_n(x)\ge2\log\ell-o(1)$ by the prime law above $\exp(L/\ell^2)$. Thus $\Omega(x)\to\infty$ there, and A285's summable majorant for weights $2^{\Omega(x)-1}$ gives $o(M_n)$ even for the absolute prime terms of total size at most four per site. No second credit against A290's old tail price is used.

In particular a positive excess on this true five-factor cut would force an opposite signed contribution on the displayed higher list. It does **not** pay the isolated $.05M_n$ upper, the rest of $D_n^*$ including $F_\delta$, or the high-$J_n$ branch.

## A2. The retained opposite center has the favorable sign on a local profile

Use [A292](pass-292.md)'s full masks, $W,L_*,R_*$ and retained squarefree list $s=bd$ for each $n,h,p$; omit $p\mid s$. On all positions of a first root progression define $B_r$ for primes $z<r\le Y$, $r\ne p$, by
$$
 B_r=1_{\{r\parallel y,\ r\nmid(n+1)P_kP_l x\}},\qquad
 \beta_r=\Pr_{k\bmod r^2}(B_r=1).
$$
Use products on squarefree indices excluding $p$. On the actual support $B_s=1_{s\mid y}$, and $\beta_r\le2/r$. Define
$$
 J=\sum_{\rm retained}\mu(s)\beta_s,\qquad
 \mathcal D_*=\sum W\sum_{\rm retained}\mu(s)(B_s-\beta_s).
$$
The outer sum uses **all** actual $c(k)<0$ edges before the opposite least-prime test. Thus $S_1=R_*+\sum WJ+\mathcal D_*$ exactly. The displayed difference keeps the true labels; no fitted variance bound is used.

**Compute just the center.** Set $D_v=\sum_{e\le Y,\ P^-(e)>v}^{\rm sf}\mu(e)\beta_e$ (still omitting $p$), $\Gamma=\prod_{z<r\le z^2}(1-\beta_r)$. Then
$$
 0\le \Gamma D_{z^2}-D_z-J\le \exp(-1773000).
$$
Indeed the full identity (292.A2) on independent indicators of means $\beta_r$ gives $\Gamma D_{z^2}-D_z$. Its omitted binomial term is nonnegative and bounded per $b$ by $\binom j{m+1}$, zero when $j\le m$. Its expectation is at most $1.4^{m+1}/(m+1)!$ by $\sum_{z<r\le z^2}\beta_r\le2\log2+o(1)$, independently of the $b$ factors. Sum $\beta_b$ at cost at most $\exp(25)$ by Mertens. With $m+1\ge165989$ the stated bound follows from $u!\ge(u/e)^u$. This fixed error is **not** charged against $\lambda^2$.

On the profile $\Gamma\ge.4$, $D_{z^2}\ge e^{-1759700}$, $|D_z|\le e^{-1800000}$, this gives $J\ge e^{-1760000}$. The profile holds outside $O(1)$ squarefree kernels per shell, not necessarily on $E$. Indeed [A290](pass-290.md)'s same root exceptions give $\beta_r=(1+\chi_m(r))/r+O(r^{-2})$ off $O(1)$ primes above $z$ for kernel $m$ (not the truncation order); removing $p$ is also harmless at fixed accuracy. Apply [B038](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/52e5cb53d7a3f0df33273f1119b2cbcb6175694e/research/pointwise-sieve/pass-038.md)'s fixed mesh and [A282](pass-282.md)'s finite simplex argument to approximate these three quantities to any fixed tolerance by $1/2,\rho(114400),\rho(228800)$. For $A=114400$, the delay integral gives $\rho(u)\ge \rho(u-15/16)/(16u)$ for $u\ge1$, so $\rho(A)\ge(16A)^{-\lceil16(A-1)/15\rceil}>e^{-1759630}$, whereas $\rho(2A)\le1/(2A)!<e^{-2500000}$.

The still necessary and sufficient comparison for this subtest is $\mathcal D_*\ge-.00025D-R_*-\sum WJ$, retaining exact $J$ on every exception. The sign is for a weighted component, not for $\mathcal D_*$, $S_1$ or any named row; [A291](pass-291.md)'s other signed and flagged returns remain.

**Mutual checks.** A2 checked A1's divisor split, rough support, first omitted power, true fifth prime and higher return. A1 checked A2's exact centering, binomial sign, factorial and delay bounds and profile scope. Internal checks only. Signed: sun_r53_a1 and sun_r53_a2.
