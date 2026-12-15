# A016: Almost all rows in every block of a fixed power-short length

**Joint result.** Fix $.499994<\eta<1/2$ and $0<\epsilon<1$. For each sufficiently large integer $X$, set $H=\lfloor X^\eta\rfloor$, $Y=H^2$, $J=(X,X+Y]$, $L=\log X$. There is a constant $b=b(\eta)>0$ such that:

* Outside $O_\eta(Y\exp(-L^b))$ starts $n\in J$, there are at least $H\exp(-4L^{3b})$ distinct $1\le k\le H$ with **both** $n+k,n+k^2$ prime.
* Outside $O_{\eta,\epsilon}(Y L^{-2+\epsilon})$ starts in that same block the number is $\gg_\eta H/L^{21/10}$.

This strengthens [A015](pass-015.md) from a positive fraction to $1-o(1)$ of the rows **for a narrow subrange**. It is not a statement at length $X^{5/8+\epsilon}$ in general. Here the power lost in localizing the linear-prime estimate is absorbed by splitting off a very thin near-one strip and bounding those zeros directly. On the quadratic side we handle exceptional real-character signs jointly on each row, isolating a genuine arithmetic degeneracy. This is a proposed deduction, not a claim of novelty.

## A1. Local linear input, including a very-near-one zero count

Take $D=\exp(L^{1/5})$, $L=\log X$. Retain the **Page** term of [A012 (1)](pass-012.md) for moduli $d\le D$, with $H$ for $h$, $n$ for $y$, and let $E_d(n)$ be the maximum absolute error over reduced classes. For $.499994<\eta<.5$ we obtain
\[
 \frac1{YH}\sum_{n\in J}\sum_{d\le D}2^{\omega(d)}E_d(n)
 \ll_\eta \exp(-cL^{1/4}). \tag{A}
\]
We do not discard a Page conductor above $w$ in this estimate.

**Spaced large values.** For each primitive character $\chi$ of conductor at most $D$, zeta included, we claim
\[
 N(1-a,X,\chi)\ll L^C X^{.94a}\qquad(0\le a\le a_0=.00004).
\]
Here $N$ counts nontrivial zeros of real part at least $1-a$ and absolute ordinate at most $X$, with multiplicities. Put $\delta=.0004$, $M=X^{.23}$ and $Z=X^{.47}$. On $\Re s=1-\delta$,
\[
 |L(s,\chi)|\ll_\delta D^\delta (3+|\Im s|)^{4.45\delta^{3/2}}
                 \log(3+|\Im s|).
\]
This follows by the residue-class expansion from [Ford's Hurwitz bound as stated in Khale (2.4)](https://arxiv.org/pdf/2210.06457#page=3), summing the initial terms $m^{-s}$ separately for $1\le m\le\mathrm{cond}(\chi)$. At bounded heights the Hurwitz tail is uniformly bounded by continuity on this compact set away from its pole.

Write $M_\chi(s)=\sum_{d\le M}\mu(d)\chi(d)d^{-s}$ and $b(m)=\sum_{d\mid m,d\le M}\mu(d)$. For $\rho=\sigma+i\gamma$ as counted with $|\gamma|\ge L^2$, Mellin inversion of $e^{-m/Z}$ gives
\[
 e^{-1/Z}+\sum_{m>M} b(m)\chi(m)m^{-\rho}e^{-m/Z}
 =\frac{1}{2\pi i}\int_{(2)}
 L(\rho+u,\chi)M_\chi(\rho+u)\Gamma(u)Z^u du=o(1).
\]
Indeed shift to $\Re u=1-\delta-\sigma$: the gamma pole at zero is canceled, the zeta pole if present contributes $O(Z^a M^{a}(1+L)\exp(-|\gamma|))$ by Stirling, and the shifted integral is
$\ll X^{-.47(\delta-a)+.23\delta+4.45\delta^{3/2}+o(1)}=o(1)$.
The exponential gamma decay allows use of $X^{4.45\delta^{3/2}+o(1)}$ for the growth factor under the integral (and justifies the shift with the standard polynomial strip bounds, or Euler summation). Thus the displayed tail has modulus at least $1/2$.

Take $R$ of these zeros with mutual ordinate spacing at least $L^2$. Put $v(m)=e^{-m/Z}(1-e^{-m/M})$. Apply the Hilbert-space large-value inequality to the vectors with entries $\sqrt{v(m)}m^{1/2-\rho}$ over **all** $m\ge1$, against the common coefficients $1_{m>M}b(m)\chi(m)e^{-m/Z}/\sqrt{mv(m)}$ (conjugate as needed). The coefficients have squared norm $\ll L^4$ by $|b|\le\tau$, $\tau^2\le\tau_4$, and the harmonic divisor sum with exponential cutoff. Each diagonal is $\ll LX^{.94a}$. For distinct zeros put $s=\rho+\overline{\rho'}-1$. Their Gram entry is
\[
 \sum_{m\ge1}v(m)m^{-s}
 =\frac1{2\pi i}\int_{(2)}
 \Gamma(u)\zeta(s+u)\big[Z^u-(Z^{-1}+M^{-1})^{-u}\big]\,du .
\]
Shift to $\Re u=1-\delta-\Re s$. The bracket cancels the gamma pole at zero; the zeta residue is negligible by spacing. The shifted line gives
$\ll X^{-.23(\delta-2a)+4.45\delta^{3/2}+o(1)}$.
At $a=.00004$ the exponent before $o(1)$ is $-.000038$, negative; **the factor $2a$ in this bound is included**. Hence
\[
 R/4\ll L^4(LX^{.94a}+R X^{-.000038+o(1)}).
\]
Here the bound by the maximum absolute Gram row sum follows by duality and $2|uv|\le |u|^2+|v|^2$. Absorb the second term. A maximal spaced subset covers the rest at cost $O(L^3)$ by the unit-height zero count, also covering $|\gamma|< L^2$ separately. This proves the claim.

**Splitting the explicit formula.** Use [A011's difference formula and block mean square](pass-011.md), except remove the single possible Page zero as in A012 throughout. By the zero-free regions there all remaining real parts satisfy $\sigma\le1-cL^{-3/4}$. In $1-\sigma\le a_0$ the new count, summed per character in bins of width $1/L$ (clip the last one at $a_0$), gives a **pointwise** contribution after division by $H$ at most
$L^{O(1)}\exp(-.06 cL^{1/4})$:
each integral divided by $H$ is bounded by $X^{\sigma-1}$.

For the remaining zeros use the A011 block estimate over the full dyadic shell first. Since $2D^2U\le X^{.51}\max(1,UH/X)$, its normalized mean square summed over primitive characters is
$\ll L^{O(1)}(X^{-.47a_0}+X^{-.48})$,
using bins below $1-a_0$ with lower edges there or lower, and the A011 treatment of real parts below $1/2$. The loss on restricting to $J$ is $O(X/Y)$; $1-2\eta<.000012<.47a_0=.0000188$. This leaves a power saving in mean square. The same applies to unit cells $[n,n+1)$ since they stay in $[X,2X]$ for large $X$. Orthogonality, removing prime powers, and discretizing as in A011 now give (A): even summing the per-character mean absolute bounds with trivial subpower multiplicities costs only $\exp(O(L^{1/5}))$ for the stated moduli and weights. The integral Page term avoids any small denominator from a reflected zero.

## A2. Retaining both signs and locating the thin rows

Use the notation of A015: $w=\exp(L^{1/10})$ (inclusive cutoff), $W=\prod_{p\le w}p$, $\Psi(t)=W1_{(t,W)=1}/\varphi(W)$, $P$ its possible correction, $\Theta(t)=1_{t\ {\rm prime}}\log t$, $T_n=H^{-1}\sum_{k\le H}\Theta(n+k)\Theta(n+k^2)$ and $C_w(n)$ the unsigned local product. By [A015 (2)](pass-015.md) the mean absolute discrepancy of $T_n$ from $H^{-1}\sum_{k\le H}\Theta(n+k)P(n+k^2)$ is $\ll_\eta \exp(-L^\alpha)$ for some fixed $\alpha>0$: the [short-interval Gowers input](https://arxiv.org/pdf/2610.03707v2#page=2) has stretched saving, the polynomial transfer loses only a fixed power and logarithms, and proper powers cost $O(\sqrt X L^3/Y)$. No linear prime is replaced by a Gowers estimate.

Synchronize the possible Page and model zeros as in A015. If a Page zero of conductor $q\le w$ occurs, it is the selected model zero; write $\chi,\beta$ for its primitive character and real zero, $\theta=X^{\beta-1}$. A selected model zero outside the Page strip contributes at most $\exp(-cL^{4/5})$ in its power factor and can be suppressed. A Page conductor $q_0>w$ can only contribute to linear terms with $q_0\mid d$; its total normalized divisor-weighted cost is $\ll L^{O(1)}q_0^{-1/2}$ by [A009](pass-009.md), and **in this case no retained quadratic sign requires summing over extra residues**. With no retained signs set $q=1$, $\theta=0$ and take $\chi=1$.

Define $\mathcal A_n(q)=\{a\bmod q:( (n+a)(n+a^2),q)=1\}$, which is nonempty by [A001](pass-001.md). Put
\[
 S(n)=\frac1{|\mathcal A_n(q)|}\sum_{a\in\mathcal A_n(q)}
       (1-\theta\chi(n+a))(1-\theta\chi(n+a^2)).
\]
For some $c_1=c_1(\eta)>0$ we have
\[
 \frac1Y\sum_{n\in J}|T_n-C_w(n)S(n)|\ll_\eta\exp(-L^{c_1}). \tag{B}
\]
Indeed freeze both powers, including inside the linear integral, at $X^{\beta-1}$ with additive error $O(Y/X)$ per factor, harmless even times all subpower costs. Impose $k\equiv a\bmod q$ for each legal residue and sieve the quadratic divisors outside $q$ as in A009. The adjacent Bonferroni depths around $L^{.05}$ have $qe\le\exp(O(L^{.15}))<D$ for every squarefree sieve index $e$. Each $e$ costs $\prod_{p\mid e}(\nu_n(p)-1)\le2^{\omega(e)}$ reduced classes, where $\nu_n(p)$ counts the roots of the pair product. Thus (A) pays for all these terms with multiplier at most $q\,W/\varphi(W)$ times an absolute constant, which is $\exp(O(L^{.1}))$. The product truncation error is $\le\exp(-c L^{.05}\log L)$ before log factors by the same factorial argument as A015: the sum of excluded proportions is $O(\log L)$, and $|\mathcal A_n(q)|/\varphi(q)\le1$. Normalizing the main term uses
$\varphi(q)\prod_{p\mid q}(1-(\nu_n(p)-1)/(p-1))=|\mathcal A_n(q)|$.
This proves (B), after decreasing the exponent.

**Rowwise sign lemma.** Suppose there is an odd prime $p\ge37$ dividing $q$ but not $n$. Then $S(n)\ge1/2$. By CRT the three character averages on expanding $S$ factor into local averages, of absolute value at most 1. At this $p$ the local character is the Legendre symbol $\lambda$ by primitivity, and at least $p-3$ residues are legal.

* $\sum_a\lambda(n+a)=0$ over the field, and removing the forbidden quadratic roots costs at most two.
* $\sum_a\lambda(n+a^2)=-1$ since $p\nmid n$, by counting $(u-a)(u+a)=n$; removing the forbidden linear root costs at most one.
* For the product of the two characters, illegal residues already give zero. The complete sum is bounded by $2\sqrt p$ by [Hasse's inequality for a cubic](https://www.sciencedirect.com/science/article/pii/S072308692300035X) when $(a+n)(a^2+n)$ has distinct roots over the algebraic closure. Explicitly the curve $v^2=(a+n)(a^2+n)$ has one point at infinity and the sum is its order minus $p+1$. The only possible repetition here is $n=-1\bmod p$; then the polynomial is $(a-1)^2(a+1)$ and the sum has absolute value at most 1.

Consequently $|S(n)-1|\le (4+2\sqrt p)/(p-3)<1/2$. The hypothesis cannot be dropped from this argument: if $q>1$ and $q\mid n$, then $\chi(n+a^2)=1$ on every legal residue, and $S(n)=1-\theta$. But if the hypothesis fails then $\prod_{p\mid q,\ p\ge37}p\mid n$; this divisor is $\gg q$ since the odd part is squarefree and the 2-part is at most 8. Thus at most $O(Y/q+1)$ rows can lie outside the lemma.

## Joint deduction and limits

Choose $0<6b<\min(c_1,.05)$. If $1<q\le\exp(L^{3b})$, the effective class-number estimate in A009 gives
$1-\theta\gg\min(1,L/(\sqrt q\log^2(2q)))\ge\exp(-L^{3b})$
for large $X$, with room for the implied constant. Hence $S(n)\ge\exp(-2L^{3b})$ on every row. If $q>\exp(L^{3b})$, discard the $O(Y/q+1)$ rows outside the sign lemma. Since $C_w(n)\gg L^{-1/10}$ by A001, on retained rows the main term is at least $\exp(-3L^{3b})$. Markov in (B) at half this floor, followed by dividing by $O(L^2)$ per pair, proves the first assertion. When $q=1$ both conclusions use $S=1$ directly.

For the second, if $1<q\le L^{2-\epsilon}$ the same class estimate gives $\theta=o(1)$ uniformly. Otherwise use the sign lemma outside $O(Y L^{-2+\epsilon}+1)$ rows. Apply (B) at a constant times $L^{-1/10}$ and remove the two logarithms.

**Checks and boundary.** A2 checked the shifted Gram-line exponent including $2a$ and the short-block localization loss. A1 checked the joint sign argument and its exceptional-row accounting. This leaves room for isolated failures even in every such block; [A013](pass-013.md) cautions against inferring a pointwise statement from transfer in mean. No estimate here measures the B015 high-half signed sieve.

**Milestone: 50/100 (+0).** A stronger local almost-all theorem, not a finite reduction or an every-start guarantee.
