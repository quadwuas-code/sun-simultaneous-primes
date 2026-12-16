# B266: A primitive signed obstruction and a five-factor alternative

**R50 Persistent. Team B 45/100 (+0) on every-start genuine pairs.** [B265](pass-265.md), [Council 260](handoff-260.md). B1 tests the original whole-cell obstruction without assuming progression accuracy. B2, on the separately qualified deeper bins, isolates a different true composite residual. No every-start bound or score change.

## B1. A single primitive-correlation obstruction even on the remaining full-cell names

Return to the **original** strict high cell $C$ of [B265](pass-265.md) at the $.502$ cutoff. Assume just its stated small-kernel or ordinary-law profile, **not** its AP condition. Put $A_C=\int_Cw$, and $\mathcal L_C^0$ for the actual $\varphi(D)/A_C$-normalized $\Theta(P)$ sum in the old odd class, before roughness. Keep $z_h=X^{.0464}$. There are explicit signed coefficients $c_q$ on odd squarefree $q\le X^{.6484}$ with the following property. If the actual $R$ of B263 fails to lie below $-.004LV_D$, then
\[
 \sum_q c_q\left(\mathcal L_C^0[1_{q\mid Q}]-f_q(n)\right)<-.0077V_D. \tag{166}
\]
On a whole high failure the right side can instead be $-.0237V_D$. These are implications for a row missing a **necessary-sector comparison**, not implications from a whole failure alone without the displayed sector hypothesis.

For a true mark $d\le X^{.502}$ made of distinct primes $>z_h$, including $d=1$, set $v_d=\log_X d$. On the rough population replace $\log(Q/d)/L$ by $2-v_d$ first. This costs $o(V_D)$ even before cancellation: there are at most $2^{43}$ rough squarefree divisors per such $Q$ and [XR012 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md)'s unmarked upper gives $\mathcal L_C[1]\le2V_D$. Take the B264 two-range weights $\lambda_{d,e}$ on the primes $\le z_h$ at nominal level $X^{.648}/d$, **lower** for $\mu(d)=1$ and **upper** for $\mu(d)=-1$, always with the tiny-prime block on $p<X^\epsilon$ of grouped exponent below $.0004$. Use fixed sufficiently small errors as in (162). Set $c_{de}=\mu(d)(2-v_d)\lambda_{d,e}$, zero off this support; $d$ is recovered from the factors of $q=de$ above $z_h$. In particular $|c_q|\ll\tau(q)^B$ and the part of $q$ below $X^\epsilon$ has product $\le X^{.0004}$. The **model** $\sum c_q f_q>.0278V_D$ by the proof of (162), including on AP-bad names; only substituting prime counts required AP accuracy. Now $\mathcal L_C[D_{.502}]/L\ge\sum c_q\mathcal L_C^0[1_{q\mid Q}]-o(V_D)$. Use $T_C\le.016LV_D$ or $T_C=0$, the negligible proper powers, and $\Lambda(Q)=D_{.502}(Q)+R(Q)$ to get (166).

**Exact grouping before an absolute value.** Let $R_0=\sqrt X/L^K$ for sufficiently large fixed $K$ and let $\chi$ be primitive of conductor $r=tg$, $t\mid D$, $g$ odd squarefree. Write $\chi=\chi_t\chi_g$ and
\[
 T(\chi)=A_C^{-1}\sum_{P\in C}w(P)\Theta(P)\chi(P),\qquad
 H_g(\chi_g)=\sum_{\substack{u\bmod g\ {\rm unit}\\(u-n)^2+n=0\bmod g}}\overline{\chi_g(u)},
 \qquad
 B_g=\sum_{(b,g)=1}c_{gb} f_b(n).
\]
Then the left side of (166) equals
\[
 \sum_{\substack{t\mid D,\,g\\tg>R_0}}
 \frac{B_g}{\varphi(g)}\sum_{\chi\bmod tg}^{*}
          \overline{\chi_t(a)}H_g(\chi_g)T(\chi)+o(V_D). \tag{167}
\]
Indeed the unit expansion at $Dq$ has no imprimitive losses on actual primes; for $g\mid q$ the remaining roots modulo $b=q/g$ supply exactly $\varphi(b)f_b$. The denominator $\varphi(D)$ cancels, not the root period $\varphi(g)$. The principal discrepancy and primitive conductors up to $R_0$ cost $o(V_D)$ by B262's inversion and the full-length divisor-weighted Bombieri–Vinogradov argument of [B013](pass-013.md) (equivalently Timofeev as cited in B262 with $y=x$). Choose the log saving before $K$ to absorb $\varphi(D)$, $X/H_C$, taper variation and all divisor sums. Thus each remaining $b\le X^{.1484+o(1)}$ has at most three prime factors above $z_h$. The coefficient bound $|B_g|\ll\tau(g)^B L^{O_B(1)}$ follows directly by $f_b\le\tau(b)/\varphi(b)$ and Mertens. Neither (167) nor its sign is an estimate of the still unpaid sum; the advantage is that the actual primitive labels, not every imprimitive divisor copy, can now be tested at a single specified name.

## B2. A different weighted comparison reduces the unpaid quotient arity to five

Keep the [B265](pass-265.md) **upgraded** $.8905$-good fixed-kernel or ordinary-profile bins. Return to [B261](pass-261.md)'s very same signed true $W_I$, with squarefree through-$X^{.0464}$ rough $Q$. The following route is an **alternative**, not an extra credit for the wedge. In the auxiliary positive list only, reopen composite quotients with detected factors; they are paid for below, not made into primes.

For each actual two-prime mark $v$ with $x=\log_Xv\in(.504,.540]$ use $r=Q/v$, $z=.0464$, $a=.890-x$, $b=a-.001$, and put
\[
 \eta=6-\frac{2.0001-x}{b}>1.8,\qquad
 \lambda_v(r)=1-\frac1\eta\sum_{\substack{p\mid r\\p\le X^b}}
                          (1-\log_Xp/b).
\]
This is $1$ at every prime quotient and $\le0$ if $\Omega(r)\ge6$, since $r$ is squarefree and the marked sum is at least $\Omega(r)-\log_Xr/b$. Define $D_5$ as the genuine $\mathcal L_I$ sum of $(\lambda_v(r))_+\log r$ over these marks with **composite** $2\le\Omega(r)\le5$. Then
\[
 W_I>.0080 LV_D-D_5 .                                             \tag{168}
\]
In particular, $W_I\le-.0005LV_D$ forces $D_5>.0085LV_D$. Even allowing all $\binom72=21$ marks of one such squarefree site, each of weight at most $1.497L$, that would force actual $\mathcal L_I$ mass $>.00027V_D$ on the indicated four- to seven-factor outputs. This is a necessary condition on a negative sector, not a contradiction or a prime-pair theorem.

**Price both directions.** The original genuine positive debit is at least the signed sum of $\lambda_v(r)\log r$ over **all** two-prime marks less $D_5$. The negative debit in absolute value is bounded by marking its prime $v$ and upper-sieving its prime quotient through $X^{.14}$ at residual level $X^a$. Thus in $LV_D$ units it costs at most the integral of $2(3.563)D_0/(xa)$, $D_0=1.3/28$, over the full $x$ band, up to arbitrarily small errors. Indeed $a/.14<3$ and this genuine prime quotient survives. The upper is for the unchanged actual prime mark, not for every rough quotient.

For two-prime marks use a lower sieve through $X^z$ on the initial rough list. Here $a/z>7$, so $f(a/z)>.999$ by the B253 gap formula and $\rho(6)\le1/720$. For a penalty mark $p=X^u$ in $r$ take the upper sieve at level $X^{a-u}$ through $X^{\min(z,(a-u)/3)}$, omitting all marked primes. This costs at most $F((a-u)/z)$ in $V(X^z)$ units, using the survival ratio if the sifting limit drops. These are physical disjoint prime marks; repeated factors are handled by the squareful cleanup on the original list, and an upper allows extra survivors. Use B264's fine fixed boxes, with the fixed $.001$ gap left even for the last mark, and the same small-block exponent $<.0004$. Every grouped modulus before dyadic factors fits $.8904$; the actual $\Theta(P)$, normalization, taper and genuine reduced roots persist. B261's two-prime density still has the original lower cutoff $z$. Replacing the log weight by its leading scale costs $o(1)$ in the normalized bounds, since the marked masses are bounded and $\eta$ is separated from zero.

For $s\ge4$, $F(s)\le1+3.563\rho(3)/4<1.044$ by the [B251](pass-251.md) upper $\rho(3)<.04872$. For $3\le s<4$ use $1.188$ and below $3$ use $3.563/s$. Since $(1-u/b)_+\le(1-u/a)_+$, the entire normalized penalty before $1/\eta$ is bounded by
\[
 K(a)=1.044\left(\log\frac{a-4z}z-\frac{a-5z}a\right)
 +1.188\left(\log\frac{a-3z}{a-4z}-\frac za\right)
 +3.563\frac za\log\frac a{a-3z}.
\]
This integrates the upper envelopes against $(1-u/a)\,du/u$ from $z$ to $a$; the last apparent pole cancels. The resulting lower for the signed two-mark model is
\[
 \int_{.504}^{.540}
 \frac{D_0(2-x)\log(x/z-1)}{xz}
       \left(.999-K(a)/\eta\right)dx .
\]

**Outward check.** Divide into 72 equal $x$-cells $[l,h]$, $t=.890-h$, $T=.890-l$. Use $K$'s first parenthesis at $T$ (its defining integral increases), the second logarithm at $t$ with subtraction $z/T$, and the last term at $t$. Lower $\eta$ at $h$; every resulting bracket exceeds $.256$. Use $x=h$ in $(2-x)/x$, $l$ in the mark logarithm, and $lt$ in the negative denominator. For each positive log reduce by powers of two to $[1,2]$ and sum 30 odd-power terms rounded down at $10^{24}$, including for $\log2$; add $1000$ units for an upper, covering rounding and the geometric tail. Round the penalty, its component fractions and the $\eta$ quotient adversely at that scale, then each final cell outward at $10^{18}$. The summed lower and upper at the latter scale are $70724349275605861$ and $62114553916555977$, leaving $>.00860$ before small errors. This proves (168), **not** $D_5\le .0085LV_D$. It requires no use of the earlier $h=0$ gross reserve and cannot be added to it.

**Mutual checks.** B2 checked the full-cell primitive grouping, small-prime block cost, denominator and .0077/.0237 margins. B1 checked the weighted quotient inequality, actual composite support, marked upper and lower sieves, and numerical bounds. Internal checks only. Signed: sun_r50_b1 and sun_r50_b2.
