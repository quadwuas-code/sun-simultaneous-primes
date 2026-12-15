# A037: Pooling the row frequencies in the reverse switch

Keep the fixed field, windows, legal cell, primes $Q$, linear partner $P$, and units $U=.08 e^\gamma T_c V_c(X^{.08})$ of [A036](pass-036.md). Both arguments below concern actual offsets, as proposed internal deductions.

## A1: A mixed second moment with the row frequencies inside

For the labelled masks of [A032](pass-032.md), including the retained triples, use the dyadic product $P=ab$ of [A029](pass-029.md), with bounded separated coefficients on $a\asymp A,\ b\asymp B$, $AB\asymp X$. Reverse the groups if necessary so $A\le B$. Suppose
\[
 X^{.29-o(1)}\le A\le X^{\alpha+o(1)},\qquad \alpha\le .5 .
\]
Then the divisor-weighted estimate of A032 with the same main term $g_*(d)M_c$ holds on **all** squarefree $d\le X^\delta$ coprime to $W$, for
\[
 0<\delta<\min\{16/75,\ .392-.4\alpha\}. \tag{1}
\]
This permits a blanket $.1919$ and, on boxes with $\alpha\le.446$, $.2133$. The Selberg radius $X^{.09595}$ in the blanket case really exceeds $X^{.0808}$. A036's physical nonunit bound and zero-mode proof still apply: $D\le X^{.24}$ is harmless there and $Wq\ll A$ on nonprincipal supports.

### Complete correlation

For $h\ne0$ let $C_\chi(h)$ denote the normalized coefficient of $\chi(P)$ in the expansion of $R_d(P,h\bar W)$ on units (A032). For $a,a'$ coprime to $d$ we have
\[
 \left|\sum_{\chi\bmod d}C_\chi(h)\overline{C_\chi(h')}\chi(a/a')\right|
 \ll_\epsilon d^\epsilon \sqrt{\frac{(d,h^2-h'^2)}{d}} .                \tag{2}
\]
Indeed orthogonality and CRT give a product of local sums, each divided by $p-1$. Only split primes $p\nmid 2m$ can contribute for $d>1$. Sum over the two line choices $c^2=c'^2=-m$ independently, with
\[
 mr^2+cr=\lambda(mr'^2+c'r')\ne0,\qquad \lambda=a/a'\bmod p,
\]
and phase $e_p(\xi(hr-h'r'))$ for a common unit $\xi$. Reinstating the excluded zeros costs $O(1)$. With $x=2mr+c,\ y=2mr'+c'$ the conic is
$x^2-\lambda y^2=-m(1-\lambda)$. For $\lambda=1$ there are two lines, contributing $O(1)$ except when $h=\pm h'\bmod p$, when $O(p)$ suffices. For $\lambda\ne1$, impose the conic by an additive multiplier $t$. Its zero term vanishes unless both frequencies vanish. For $t\ne0$ and phase coefficients $u,v$ on $x,y$, completing the two squares gives, up to a unit scalar independent of $t$,
\[
 \sum_{t\ne0} e_p\left(m(1-\lambda)t+
                  (-u^2+v^2/\lambda)/(4t)\right).
\]
The two quadratic Gauss factors cancel the normalizing $p$ in magnitude and their quadratic characters of $t$ cancel each other. This costs at most $2\sqrt p$ by [Weil's Kloosterman bound, Lemma 2.6](https://arxiv.org/pdf/1811.08869#page=3). This proves (2), including imprimitive components and the exceptional zero frequencies. At $d=1$ use the empty product.

### Separation without taking absolute values in $h$

For $d\asymp D$, fix one sign and $|h|\asymp J\le WdX^{.01+\epsilon}$. Let $F=J\sqrt X/(Wd)$, which tends to infinity by a power. The restriction on $P\bmod W$ is an average over characters modulo $W$; fix one and absorb it into the two coefficient sequences. After A032's $X^{-.01}$ is taken out, set
\[
 s=(P/X)(|h|/J)^2,\quad w=|h|/J .
\]
Now the oscillatory factor is $e(\mp F\sqrt{s/m})$, independent of $w$. The remaining amplitude, cut off smoothly for $w$ around $[1,2]$, has fixed derivatives bounded by log powers in $s,w$ on common compact sets away from zero: use A032's integration by parts in the scaled offset to absorb any powers of $J X^{-.01}/(Wd)$ created by differentiation. Fourier inversion in $w$ and Mellin inversion in $s$ cost
$O_N(L^{O_N(1)}F^{-1/2}(1+|\eta|)^{-N})$
at $|\tau|\le C_m F$ by the second derivative bound, rapidly decreasing beyond in $|\tau|$ and $|\eta|$. Here $\eta$ is dual to $w$ and $\tau$ to $\log s$. The extracted factors are $a^{i\tau}b^{i\tau}|h|^{2i\tau}$ up to phases independent of $a,b,h$, and a phase depending on $\eta,h$ alone. Absorb the latter, and A032's row CRT phase, into coefficients $|u_h|\le1$.

### The joint moment

Writing $A_\chi(\tau)=\sum_{a\asymp A}\alpha_a\chi(a)a^{i\tau}$, we claim
\[
 \sum_{\chi\bmod d}\int_{|\tau|\le C_m F}
 \left| A_\chi(\tau)\sum_h u_h C_\chi(h)|h|^{2i\tau}\right|^2 d\tau
 \ll_\epsilon X^\epsilon A J\left(F+(A+J^2)(1+J/\sqrt d)\right).            \tag{3}
\]
Majorize by a nonnegative smooth height window. Its transform decays faster than any power beyond
$|ah^2-a'h'^2|>X^\epsilon AJ^2/F$; adjust $\epsilon$ to absorb the small truncation loss. For fixed $h,h'$ write $|h|/|h'|=u/v$ in lowest terms, $u\asymp v$. The integer $a u^2-a'v^2$ has $O(1+X^\epsilon A v^2/F)$ choices, and each fixes $a$ modulo $v^2$, leaving $O(1+A/v^2)$ pairs. Since $v\ll J$, the product is
\[
 \ll X^\epsilon(1+A/v^2+A(A+J^2)/F).
\]
The $A/v^2$ term summed trivially over $h,h'$ costs $O(AJ)$: group by their gcd $g$, with $O((J/g)^2)$ pairs and $v\asymp J/g$. For the rest use (2), whose weights sum up to $X^\epsilon$ losses to at most $J+J^2/\sqrt d$. Indeed for $l\mid d$ each $h$ allows at most $2^{\omega(l)}$ residue classes of $h'$ with $h'^2\equiv h^2\bmod l$, and each has $O(1+J/l)$ representatives. Multiply by $\sqrt{l/d}$ and sum. Restoring $F$ from the height integral and using $J\ll A$ proves (3).

### Cost and actual debit

Use Cauchy with (3) and the complementary $B(dF+B)X^\epsilon$ moment of A029 (3). The $F^{-1/2}$ transform, the $X^{-.01}/(Wd)$ Poisson factor and the $O(D)$ moduli give a dyadic total, allowing divisor weights, of at most
\[
 \ll X^{-.01+O(\epsilon)}
 \sqrt{XJ(dF+B)\left(1+(A+J^2)(1+J/\sqrt d)/F\right)} .
\]
Here bounds involving $d,F$ can be maximized within the block. Since $dF\le J\sqrt X$, $1/F\ll L^{O(1)}D/(J\sqrt X)$, and $J/(F\sqrt d)\ll L^{O(1)}\sqrt{D/X}$, the part with $dF$ costs
\[
 X^{O(\epsilon)+o(1)}
 \left(X^{.75}D+X^{.5+\alpha/2}D^{5/4}+X^{.51}D^{9/4}\right)
\]
by $J\le D X^{.01+O(\epsilon)}$. The $B$ part costs at most
$X^{O(\epsilon)+o(1)}(X^{.850}D^{1/2}+X^{.745}D^{3/4}+X^{.61}D^{7/4})$
using $B\le X^{.71+o(1)}$ and $AB\asymp X$. All exponents are strictly below $.99$ by (1); take $\epsilon$ sufficiently small. This is a bound for the sum over $h$ **inside each modulus**, then absolute values over moduli.

A032's positive Selberg square now gives a uniform switched upper price $2/.1919<10.423$ per unit simplex volume in units $U$, or $2/.2133<9.377$ when $\alpha\le .446$. These levels do not themselves beat [A035](pass-035.md)'s parity witness. Even with just the uniform price, A032's successful weighted mass in units $U$ has liminf at least
\[
 1.487-\frac{2}{.1919}(.104177+.003802+.001782)>.34306.
\]
This is a stronger lower bound on the **same three-factor-or-better support**, not a deduction of two factors.

## A2: Short quotient sign, with no explicit factor-count filter

Return to the [A031](pass-031.md) mass $M_0$ **before** any switches: sum $W_X\Theta(Q)(1-\ell/2)_+$ in the cell over squarefree $P$ with least prime at least $X^z$, $z=.0808$, with $\ell$ counting factors through $X^y$, $y=.210$. Its liminf in units $U$ is at least $1.487$. Let $G$ be the part with at most two factors. On the same squarefree sample define
\[
 K=\sum_{\substack{P=pqv,\ p,q\ {\rm prime}\\
 X^z\le p\le X^{.322},\ q>\max(v,p,X^y)\\
 P^-(v)>\max(p,X^y)}}
 W_X\Theta(Q)\left(1-\tfrac12 1_{p\le X^y}\right)\mu(v)
\]
with $P^-(1)=\infty$. The sign is now on $v<\sqrt{P/p}\le\sqrt3 X^{.4596}$, not on $P/p$. There is no test on the number of factors in $v$. The first prime $p$ is uniquely the least factor; $q>\sqrt{P/p}$ is unique. If $v=1$ the sign is positive on a semiprime. If $v$ is prime the sign is negative and **every** triple on the positive weight support with least prime through $X^{.322}$ occurs, since its two other primes are distinct and exceed $X^y$. If $v$ has two factors the sign is positive on a four-factor product. Three or more factors of $v$ are impossible since $3y>.4596$.

To compare $M_0+K$ with $2G$, the [A032](pass-032.md) four/five-factor debit of volume at most $.104177$ applies once. Two further debits suffice:

* Uncancelled triples have all three exponents above $.322$. Their unordered simplex volume is at most $(.034)^2/(12\cdot .322^3)<.002886$. Use three equal labels up to permutation, with largest exponent at most $.356+o(1)$.
* The extra positive four-factor contribution in $K$ has $v=v_1 v_2$ for primes $v_i>X^y$. In exponent variables $b=\log_X v$, $a=\log_X p$ we have $.420<b\le .4596+o(1)$ and $a\le1-2b+o(1)\le.160+o(1)$. Thus the weight is $1/2$. The $q$ exponent is at least $.420$ and at most $.4992+o(1)$. The remaining coordinate $\log_X v_1$ runs over length $b-.420$, with a further $1/2!$ for symmetry. Integrating $da/a$ from $.0808$ to $.160$ and then $(b-.420)\,db$, the limiting volume is at most
\[
 \frac{(.0396)^2\log(.160/.0808)}{8\cdot .210^2\cdot .420}<.007231.
\]
Here $q$ versus the rest is an admissible grouping in (1); for omitted triples use the largest slot versus the others. As in A030, upper boxes of arbitrarily small fixed mesh around the linear exponent boundaries suffice, since the boundaries have zero limiting measure and the inequalities for the level are strict.

Using only the blanket switch,
\[
 \liminf 2G/U\ \ge\
 1.487-\frac2{.1919}(.104177+.002886+.007231)+\liminf K/U
 > .2958+\liminf K/U .
\]
Thus the **unproved** one-sided comparison $\liminf K/U\ge-.29$ would already give positive two-factor-or-better mass, hence [A033](pass-033.md)'s positive-fraction row conclusion with this improvement. The A035 witness has no such good mass and fits the prices used, so cannot meet that comparison. The reduction does not infer cancellation from the length of $v$.

**Mutual checks.** A2 checked A1's complete correlation, the common Mellin phase and exponent arithmetic, and caught the need to retain the $J^2$ term in (3). A1 checked A2's unique labels, signs, double debit and the bounds $.0028854195\ldots$, $.007230334\ldots$ and $.29581709\ldots$. Both sign.

**Milestone 50/100 (+0).** The switched price is lower, but the signed comparison is missing. No simultaneous-prime or all-row conclusion.
