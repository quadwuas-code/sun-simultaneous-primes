# A307: A growing short-divisor cutoff and a signed forced-composite deletion

**R54 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A306](pass-306.md), [Council 300](handoff-300.md). Separate classical tests; no newly certified start.

## A1. A growing divisor cutoff across the full interior, including the composite returns

On the same [A301](pass-301.md) guarded short rows take **all** $E=abc$ with $t<a<b<c$, $t^{3.01}<E\le e^{U/4}$. For each $E\mid x$ on $\mathcal I_n$ let $u$ be the product of primes below $E$ in $x/E$, and put $B=e^{.75U}$. Define
$$
 L_E(x)=\!\!\sum_{\substack{d\mid x/E,\ Z/E<d\le Z,\ P^-(d)>E\\
                  \omega(d)\le m}}\!\!\mu(d)A_{Z/d}(E),\qquad
 m=\lfloor\sigma\ell\rfloor ,
$$
where $(\delta,\sigma)=(.49,.001)$ or $(.98,.05)$ only on the tested second profile. Write $H_E(x)$ for the same sum with $\omega(d)>m$. Let $D_{\rm block}=\sum_{k,E:u=1}a_k A_Z(x)$, counting each site once. Then
$$
 D_{\rm block}=
 \sum_{k,E:u=1}a_k H_E(x)
 -\sum_{k,E:u>B/E}a_k A_{B/E}(u)L_E(x)+o(M_n).
 \tag{307.1}
$$
Both sums use the same actual $\mathcal I_n$. The second keeps every mark occurrence, not just a chosen first triple. The first needs $\Omega(x)\ge m+5$; the second needs at least three additional primes below $E$ as in [A306](pass-306.md).

**Relation to the old price.** On $u=1$ the first three primes are uniquely $a,b,c$ and $A_Z(x)=L_E+H_E$ by [A305](pass-305.md)'s divisor expansion. At arity five this is precisely $T_{\rm in}$ after summation: the two remaining primes have product $>Z^2$ and at most one can enter $(Z/E,Z]$. Higher arities include $D_{\rm sep}$ **and also** the separated sites with no prime in the band. Thus (307.1) attacks the composite-divisor return jointly with a newly specified part of the original complement. It does not bound $W_{\rm comp}$ separately.

**Signed proof.** In (306.2) replace $f$ by squarefree $d$ from $L_E$, and the additional small label by $v\mid u$ with $v\le B/E$. Retain $P^-(x)>t$ and use all the original $a_k$ before squarefree restoration. The absolute sum over $E,v$ of the inner signed sums is still $o(M_n)$. Here are the needed uniform estimates.

At each $j=\omega(d)\le m$ use [A296](pass-296.md)'s smooth share on $p\mid d$, with numerator $\psi(j\log p/L)$ vanishing through $1/4$ and one above $1/3$, divided by the sum of the numerators. This denominator is at least one since $d>X^{.49}$. For fixed $d'=d/p$, every distinguished prime is $>\exp(L/(4j))>E$ on the nonzero support; removing primes of $d'$ costs $O(j\exp(-L/(4j)))$. The share divided by $\log p$ has second derivative $O((j/L)^3)$ in $\log(Ed/Z)$. Apply A278's prime law and A292's two differences and one integration with the original four bands of $-A_{Z/d}(E)$; the sign of $\mu(d)$ is fixed. This yields signed and absolute prime costs $L^{-3+o(1)}$ and $L^{-1+o(1)}$ respectively.

For $b_0=1.5$ or $1$ respectively, $\sum_{p\le4X}g_p\le(b_0+o(1))\ell$ over primes by A290 or A289. Thus the $g_{d'}$ sum costs at most $L^{\xi+o(1)}$, where
$$
 \sigma(1+\log(b_0/\sigma))<\xi,\qquad
 \xi=.0084\quad\text{or}\quad .20
$$
by the factorial bound. Repeat A306 with its respective $\kappa=.51$ or $.25$: $Evd e\le BZt^{(\kappa+o(1))\ell/\log\ell}<R$ for exclusion label $e$ including the first omission. All labels are disjoint; $E,v$ and retained exclusions cost $\ell^{O(1)}$ in complete mass. The signed main and unsigned omission now cost $I L^{-3+\xi+o(1)}$ and $I L^{-1-\kappa+\xi+o(1)}$, both below the required floor by fixed powers. Pooled errors and squarefree restoration follow as in A306 with fixed divisor powers.

Any term forces $\Omega(x)\ge5$ since $Ed\le e^{U/4}Z<X$ and three marks precede $d$. The least prime is at most $e^{U/4}$. Off $\mathcal I_n$ the arity tends to infinity by A304. At arity $h$ the absolute site weight apart from $a_k$ is $\ll h^3 2^h$: at most $h^3$ triples and the $v,d$ choices use disjoint prime sets. Hence A285's geometric tail still applies, with polynomial factors absorbed also in grouped errors. Summing the signed test with $\mu(v)$ now gives $\sum_{k,E}a_k A_{B/E}(u)L_E(x)=o(M_n)$; split at $u=1$ to obtain (307.1).

The new sufficient prices are the signed right side of (307.1) at most $.005M_n$ up to vanishing error, $T_{\rm out}\le .02916M_n$, and $D_n^*-(T-T_{\rm in})-D_{\rm block}\le .8848M_n$. All remain open. No credit is added to A305, no isolated prime-edge price follows and no transfer to high $J_n$ is made.

## A2. A genuine signed deletion: over 93% of the profiled rough lead is on forced composites

Within each [A305](pass-305.md) class $\rho$ use the identical $U$, $d_\rho$ and $N'_{\rho,\pm}$. Delete exactly those entries where a prime $U<s\le U^5$, $s\ne p,t$, divides $P_kP_l$. Denote the survivors by $J_{\rho,\pm}$, suppressing $\rho$ on local masses. Every deleted entry has a **genuinely composite** linear value, since $U^5<X$. For both signs, including every off-profile class,
$$
 .02504\,N'_\pm\ \le J_\pm\ \le .05496\,N'_\pm.                     \tag{307.A2}
$$
Consequently on each profiled class
$$
 .01(N'_+-N'_-)\ \le J_+-J_-\ \le .07(N'_+-N'_-),
$$
by $N'_+\ge2.99996N'_-$. Both inequalities are strict for positive gross difference. This prices the **signed difference of a specified part of the actual rejection ledger**. It is not an estimate on how the true prime sublist splits.

**A two-sided arithmetic square.** Fix the same $t$ root as [A306](pass-306.md), add the indicated exclusions only through $U^5$, and let $g_s,X_s,h_d$ be its local fractions, physical indicators and orthogonal weights. Ignore full obstructions, for which all masses are zero. Put $V_0=\prod(1-g_s)$ over the extended list; $V_0/V_*=(1+o(1))/25$ by Mertens since each additional $g_s=2/s$. In the finite **complete CRT calculation only**, take independent Bernoulli variables of means $g_s$ and let $T$ sum $u_s=\log_U s$ over selected primes. Thus the product $d$ of selected primes has probability $V_0h_d$. For $f(u)=(22.5-u)_+$ put $m=\mathbb E f(T)$ and
$$
 Z(l)=\frac{V_0}{m}\sum_{d\ {\rm squarefree}}f(\log_U d)
       \prod_{s\mid d}\frac{g_s-X_s(l)}{1-g_s}
$$
over products of these primes. At every survivor $Z=1$. Therefore
$(1-\sum_s X_s)Z^2\le1_{\rm survivor}\le Z^2$ pointwise.

The complete mean of $Z^2$ is $V_0\mathbb E[f(T)^2]/m^2$ by orthogonality. Setting $X_s=1$ turns its factor into $-1$, so for $T_s$ omitting $s$ the complete mean of $X_s Z^2$ is
$$
 \frac{V_0}{m^2}g_s(1-g_s)\mathbb E[(f(T_s)-f(T_s+u_s))^2].
$$
Now $\mathbb ET\le6+2(5-1)+o(1)=14+o(1)$ and
$\operatorname{Var}T\le3+(5^2-1)+o(1)=27+o(1)$ by partial summation over primes. Thus $m\ge8.5-o(1)$. The total difference-square bill before $V_0/m^2$ is at most $\operatorname{Var}T$ by the unit Lipschitz bound. Also $\operatorname{Var}f(T)\le\operatorname{Var}T$ by taking two independent copies. Hence the two complete bounds fit
$V_0(1\pm27/8.5^2+o(1))$.

All physical errors fit the same $U^{50}$ rounding: each linear form uses $d\le U^{22.5}$, and the extra prime costs at most $U^5$. Its grouped coefficients obey A306's divisor-power bound times a polylogarithm since $f/m$ is bounded. Dividing by A305's $(1\pm10^{-6})$ survivor estimate gives (307.A2). No variance estimate on the unknown prime or cofactor flags is invoked.

**Return.** Keep the exact $J_\pm$ on all classes, especially off-profile. In [A306](pass-306.md)'s last comparison one may replace $N^P_\pm$ on **both** sides by $\sum_\rho w_h J_{\rho,\pm}$. The true excess after these deletions is still not proved to meet $.0000248D+2\mathcal E$. No credit from these forced composites can be counted against that fee.

**Mutual checks.** A2 checked A1's new block, smooth share, factorial margins, mask and overlap. A1 checked A2's two-sided complete square, physical support, numerical inequalities and signed return. Internal checks only. Signed: sun_r54_a1 and sun_r54_a2.
