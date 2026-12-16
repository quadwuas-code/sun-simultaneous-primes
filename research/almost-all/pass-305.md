# A305: A short semiprime absorption and a three-to-one native rough-list test

**R54 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A304](pass-304.md), [Council 300](handoff-300.md). Separate classical tests; no newly certified start.

## A1. Absorb every separated semiprime return, then locate the composite-divisor obstruction

Keep the full [A302](pass-302.md) list and guards, and $q=P^-(r)$ as in [A304](pass-304.md). Split $C_1$ instead at the actual three-prime mark:
$$
 C_1=C_{\rm ov}+C_{\rm sep},\qquad
 y_1<q<E\quad\text{or}\quad q>E.
$$
Equality is impossible; $E>t^{3.01}>y_1$ on both profiles. Let $D_{\rm sep}$ be the sum of entire $a_k A_Z(x)$ over the distinct sites of $C_{\rm sep}$ in $\mathcal I_n$. This is disjoint from $T$ and **includes** A304's $D_{\rm far}$; never add both.

On each such site $a,b,c$ are the first three primes. Every prime of $x/E$ exceeds $E$ and each prime $f\mid x/E$ in $(Z/E,Z]$ is eligible, since $\Omega(x)\ge6$. There are at most two. For the next sum take only the **largest** such $f$ and put $r=x/(Ef)$ as before. Define
$$
 W_{\rm comp}=\sum_{\text{these sites}}a_k
 \sum_{\substack{s\mid r,\ x/(EfZ)\le s<x/(fZ)\\\Omega(r/s)\ge2}}
     \mu(r/s)A_{Zs/r}(E).
$$
Then
$$
 T_{\rm in}+D_{\rm sep}=W_{\rm comp}-C_{\rm ov}+o(M_n).
 \tag{305.1}
$$

**Whole-site sign.** In A304's divisor expansion for $A_Z(x)$ all $d\le Z/E$ vanish. Every prime term in the band gives the corresponding $\theta(f)$, including both terms if there are two primes. No composite $d\le Z$ can contain **any** prime in this band, since another factor exceeds $E$. Thus every contributing composite $d$ divides $r$, and $Z/E<d\le Z$ is precisely the half-open interval above for $s=r/d$. This gives the exact sign, equivalently $-\mu(d)\theta(d)$ using (291.1) also on composite arguments. On the discarded sites the absolute prime coefficient sum is at most four; [A285](pass-285.md)'s same summable tail as A304 costs $o(M_n)$. Hence $D_{\rm sep}=C_{\rm sep}+W_{\rm comp}+o(M_n)$; apply A302.

**What this removes.** If $r$ is semiprime there is no eligible composite proper divisor. With two eligible primes $f,f'$ the composite $d$ would divide $x/(Eff')\le4XE/Z^2<Z/E$, again impossible. Thus the new return requires **one** eligible $f$, $\Omega(r)\ge3$, and an actual divisor
$$
 e^{3.75U}\le s\le \exp((4.25+o(1))U)
$$
by $X<x\le4X$ and the exact band. In particular $q\le s$. This is not a scarcity assertion about such $s$. The overlap $C_{\rm ov}$ keeps its original multiplicities, even if the three chosen primes are not the first three.

One sufficient **joint** test is now $W_{\rm comp}-C_{\rm ov}\le .005M_n$, $T_{\rm out}\le .02916M_n$ and $D_n^*-T-D_{\rm sep}\le .8848M_n$ by A304's margin. All are open. This does not pay the isolated $-C_1$, remove $F_\delta$ on unproved profiles, settle high $J_n$ or transfer a bound from a different window.

## A2. A three-to-one test after a power-scale arithmetic sieve on every marked root

On [A304](pass-304.md)'s actual $\mathcal H,\rho,d_\rho$ replace its preliminary list by the following smaller list, without adding that earlier price. With
$$
 U=(X^{.4209}/p)^{1/50},\qquad X^{.003018}\le U<X^{.0084},
$$
retain only
$$
 P^-\!\left(P_k P_l\frac{y}{qr}\right)>U,\qquad
 P^-(x/p)>\min(p,U)
$$
on the same $t\ne p$ marks, so the real prime sublist is unchanged. For $p\le U$ this already enforces $P^-(x)=p$ with a single factor $p$. Call the resulting masses $N'_{\rho,\pm}$ and put $g'_\pm=g_\pm-1_{p\in I_\pm}\gamma_p$. On every class there is a common $B'_\rho\ge0$ such that
$$
 N'_{\rho,\pm}=(1+\theta_\pm)B'_\rho g'_\pm,\qquad
 |\theta_\pm|\le10^{-6}.                                           \tag{305.A2}
$$
In particular $N'_{\rho,+}\ge2.99996 N'_{\rho,-}$ on every profiled class, by [A300](pass-300.md)'s explicit $g_+,g_-$ bounds and $\gamma_p\le2/p$ on a terminal $p$. This is a **relative** statement, not a power error at the row fee.

**Local lifts.** In the index variable $l=l_0+pqr j$ let $\nu_s$ count forbidden $j\bmod s$ at primes $s\le U$ under these two conditions. For $s\notin\{p,q,r\}$ there are at most six. At $s=q,r$ the lift $y/(qr)$ is affine with slope $2l_0p$ modulo $s$, a unit since $d_\rho>0$ gives a genuine $P_l$ so $s\nmid n$. At $s=p\le U$ the lift $x/p$ has unit slope $2(l_0-h)qr$ by the genuine $P_k$. Other factors at these special primes are constant. If a prime blocks all residues both masses vanish. Otherwise $\nu_s\le6$, and
$$
 B'_\rho=\frac{d_\rho J_h}{pqr}\prod_{s\le U}(1-\nu_s/s)
$$
has product $\gg L^{-6}$. Fixing a $t$ root changes no density since $t>U$.

**Uniform arithmetic check.** Use blocks $(U_{i+1},U_i]$, $U_i=U^{2^{-i}}$, stopping at the first $U_b\le\sqrt L$, and use the exact full sieve through $U_b$ with product of primes $X^{o(1)}$. In block $i$ use even Bonferroni order $22+2i$ for the upper and one further term for the lower. Each upper is nonnegative. For a lower on the product subtract from the product of uppers each single upper-minus-lower gap times all the other uppers, by telescoping. Uniformly $\sum_{s\ {\rm in\ block}}\nu_s/s<4.18$ by Mertens, and its survival product exceeds $e^{-4.2}$ since the smallest block endpoint tends to infinity. The sum of complete gaps relative to their individual survival products is at most
$$
 \sum_{i\ge0}e^{4.2}\frac{4.18^{23+2i}}{(23+2i)!}<5.2\cdot10^{-7}
$$
(first term and geometric ratio $4.18^2/(24\cdot25)$). Thus the full relative upper and lower errors are below $6\cdot10^{-7}$ by independence of the complete CRT blocks, bounding the other upper ratios by $\exp(5.2\cdot10^{-7})$.

All divisor products fit $X^{o(1)}U^{50}$ since $\sum_{i\ge0}(23+2i)2^{-i}=50$. Per fixed $t$ root the absolute rounding, with the original log weights and bounded multiplicities as in [A304](pass-304.md), is $X^{.4209+o(1)}/p$. This is negligible relative to $B'_\rho/t\gg X^{.52501-.104-4/2200000}/(p L^6)$ on nonzero classes. This proves (305.A2) including exact zero cases.

**Unpaid comparison.** Let $F'_\pm$ be the signed ledger's nonnegative rejections as in A304 with these lists. Put $\mathcal A'=\sum_\rho w_h(N'_{\rho,+}-N'_{\rho,-})$ with its **actual** sign, including off-profile classes. Exactly $\Xi=F'_+-F'_--\mathcal A'$. The sufficient test remains $F'_+-F'_-\le\mathcal A'+.0000248D+2\mathcal E$. The ratio is not established for the true survivors. No named witness, first-strip estimate or change to [A302](pass-302.md)'s remaining prices.

**Mutual checks.** A2 checked A1's site partition, half-open composite return, multiplicity, exact sign and sufficient allocations. A1 checked A2's lifted local densities, Bonferroni products, rounding exponents, profile ratio and signed rejection. Internal checks only. Signed: sun_r54_a1 and sun_r54_a2.
