# C334: A linear-triple debit and arithmetic control of outer gap classes

**R57 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [C333](pass-333.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. A disjoint payment on the actual $(3,2)$ profiles

In [C333 (504)](pass-333.md)'s $\mathcal R'$ take $\mathcal T$ with three $P$ primes of logs $>A=.3331$ and exactly two $y$ primes. With **no extra restriction** on the smaller $y$ log $z$ we obtain uniformly eventually
\[
 0\le\sum_{\mathcal T}FC<.01547 B,\qquad
 N_+\le(.206239+.000036+.01893+.01547)B+
             D_{527}^F(\mathcal R'\setminus(\mathcal U^+\cup\mathcal T)).
                                                                    \tag{506}
\]
This adds a disjoint family, not a second price on $(2,3)$.

In [C317 (472)](pass-317.md) pair the smallest two $P$ logs, leaving $2c$ as the third. Then $C/J=[G(c-z)-G(c+z)]/\theta$ lies in $[0,\min(2/3,4z)]$: $G$ has height at most the smallest log $\le2\theta/3$, is 1-Lipschitz, even and decreasing away from zero, and $\theta\ge1/2$. At most one tag is present so $F\le1$ (indeed [C328](pass-328.md)'s mixed cut already removes the lone small tag here). Keep the sign on the arithmetic list before taking this upper.

Use (504)'s fractional cover now on the **linear** triple: $D=.0007+\log(3)/L$ since $P\le3X$, and each linear prime of log $x>A$ gets $(2/3-(x-A)/D)_+$. Mark $q$ and just one such prime $p\mid P$ at density $(1-1/q)a_q/p$, dropping restrictions on $Q$ at $p$. The covering sum is at least one. Use $R=.09022$.
* For $z>R$, apply the joint square through $X^R$ off $q,p$ with coefficient $2/3$.
* For $z\le R$, additionally mark the actual smaller $y$ prime with $P$ a unit, paying coefficient $4z$. Use radius exponent $R-z/2$ off these three distinct marks; every unmarked factor exceeds this radius since the remaining $y$ log exceeds $.519$. All radii stay on a fixed positive compact interval, as do the mark exponents since $z>\alpha$.

The [C289](pass-289.md) product triangle is unchanged up to $1+o(1)$. The total rounding exponent is $\le .011+A+2(.0007)/3+2R<.525007$; the extra mark of size $X^z$ cancels against the reduced square range and costs at most a harmonic sum. By #384 and the ordinary linear prime integral, using the chord for $1/t$ with $l=.01003,r=.011$, the limsup in $B$ units is at most
\[
 (1+10^{-1000})2\kappa\frac{2(.0007)}{9A}\frac{r-l}{2}(1/l+1/r)
 \left(\frac{2/3}{R^2}+\int_0^R\frac{4\,dz}{(R-z/2)^2}\right)
 <.015465 .
\]
The integral is $8/R$; extension down to zero is only in the positive upper. This proves (506) after the single common return on the remaining signed sites. Their $.01026B$ price and the separate $.72B$ complement are open.

## C2. A dispersion price on residue classes of the remaining large gaps

Keep [Council 330](handoff-330.md)'s entire signed kernel, without a cutoff on $d=U-R$. Fix $2\le r\le X^{.33}$ coprime to all left primes $p$. Insert $1_{d\bmod r\in\mathcal B}$ for a set of $b$ residues, yielding $K_{\mathcal B}$. Then
\[
 \iint |K_{\mathcal B}|^2\,d\nu\,d\nu
       \ll X^{.58501+\gamma+o(1)} b^2/r .                              \tag{507}
\]
In particular the largest power of two $r\le X^{.33}$ and **any** $b\le X^{.16496}$ such classes meet the strong trace price, even at full-scale differences. This is not a bound for all classes added together.

For each nonprincipal left label $i=(p,\chi)$ form $A_{i,j}(v,t)$ by inserting $e(jU/r)$ into [C326](pass-326.md)'s $A_i$, using all $j\bmod r$. Let $\mathcal L$ be [C327](pass-327.md)'s map for these rows with angular measure $\rho(v/V)dv$. Finite Fourier inversion writes the restricted kernel as that of
$\mathcal L^*\operatorname{diag}(c_j)\mathcal L$, where
$c_j=r^{-1}\sum_{h\in\mathcal B}e(jh/r)$ since the left factor is conjugated. Thus $|c_j|\le b/r$.

**Two orthogonalities.** For the trace, summation over $j$ turns the squared angular row into $r/\varphi(r)$ times the sum of squared rows with the insertions $\xi(U)$ over all characters modulo $r$, by unit Parseval. Every genuine prime slot is a unit modulo $r$. Every $\chi\xi$ is nonprincipal by coprimality, so C326 under #384 applies to the actual three slots at modulus $pr$. Hence
$\|\mathcal L\|_{\rm HS}^2\ll r S^2 V X^{o(1)}$.

For the operator norm, at fixed $j,p$ bound the squared sum over nonprincipal $\chi$ by the nonzero additive frequencies $a/p$ as in [C319](pass-319.md), with the phase $j/r$ retained. The fractions $j/r+a/p$ are distinct modulo one by reduction modulo $p$ (and $p'$ for different primes), and have spacing at least $1/(rS^2)$. The angular translates of width $O(V/X)$ are disjoint. Therefore period Parseval and [C291](pass-291.md)'s height sample give $\|\mathcal L\|_{\rm op}^2\ll M X^{o(1)}$ without an $r$ loss. The product of these two estimates times $(b/r)^2$ proves (507).

**Outer band alone.** To subtract [C333 (505)](pass-333.md)'s short interval with the residue mask still present, use its multiplier $m_I$ times $c_j$. On a shell of size $Y$ the shifted arcs now have multiplicity $O(1+r S^2Y/X)$ by the same spacing. The operator norm squared costs $M(1+r S^2Y/X)$, and the trace costs $r S^2Y$, both up to subpowers. The squared price is therefore at most
\[
      X^{o(1)} M S^2 V^2\frac{b^2}r\left(\frac1{Y_0}+\frac{rS^2}X\right)
       \ll X^{.58493+\gamma+o(1)}\frac{b^2}r .
\]
Here $Y_0=X^{\gamma+.00008}$ and $rS^2Y_0<X$. Thus (507) also holds on just the outer band by subtraction in norm and the rapid tail. [C332](pass-332.md)'s repetitions with this mask are independently cheaper than the strong threshold, not necessarily cheaper than (507). No change is made to the right labels or to [C330 (499)](pass-330.md)'s far interactions.

**Mutual checks.** C2 checked the paired sign, one-tag exclusion, two radii, harmonic rounding and integral in (506). C1 checked both Parseval steps, coprime arc spacing, shell overlap and outer subtraction in (507). No shared credit. Signed: sun_r57_c1 and sun_r57_c2.
