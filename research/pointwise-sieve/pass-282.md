# B282: Price thin label pairs and the true low survivor debit

**R52 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 280](handoff-280.md). The two scopes are distinct; no cross-credit.

## B1. Remove all rough coincidences and short rational ratios in the near-critical block

Continue [B281 (195)–(196)](pass-281.md), retaining the exact signed coefficients and all common blocks. The following prices apply to the intersection of that support with
\[
 X^{.6482}\le q\le X^{.6484+o(1)},\quad C_0\ge X^{.0613},\quad
 Z\ge X^{.3577}.                                                   \tag{197}
\]
These are exponent-scale tests, not a claim that any one name contributes here. B279 gives $X^{.007}\ll M\ll X^{.0074}$ on these bands. Write $V=M/d$ and use $dZ_d N_d^2$ as Gram unit throughout. Below we estimate thin pieces only, leaving the joint signed sum on the rest.

**Pay all collisions on $P$.** In (196) the nonzero frequencies together cost $\ll X^{o(1)}\sqrt R/d$ per pair before the $a$ factors. Indeed the interval transform is $O(R/|h|)$ and
$\sum_{0<h\le R} (h,D_{ii'})^{1/2}/h\le (1+\log R)\sum_{b\mid D_{ii'}} b^{-1/2}$.
This retains even coincidences at the small primes. Since $R\ll q M/d^2$, the cost per pair divided by $dZ_d$ is at most $X^{-.0298+o(1)}/d$. For a fixed $v,v',c$ each prime $p\mid P$ with $A_i\equiv A_{i'}\bmod p$ puts $c'$ in one residue class. Thus such pairs with distinct integer labels occupy at most $X^{o(1)}(X^{-.0464}+C_0^{-1})$ of the ambient $N_d^2$, and cost $\ll X^{-.0762+o(1)}$ in Gram units. This includes the small rough leftovers in a single-large-prime conductor. The earlier zero-frequency price is separate.

**Integer geometry on the rest.** For $(P,A_i-A_{i'})=1$ the full translated estimate of [B277](pass-277.md) can use period $f\,{\rm lcm}(v,v')$, with the $1/d$ outside as in B281. Thus for each such pair, after division by $dZ_d$, the cost is
\[
 \ll \frac{X^{o(1)}}{d^2}
 \left[\left(\frac{fV^2+\sqrt P}{Z_d}\right)^{1/2}+P^{-1/4}\right]
 \ll X^{-.05335+o(1)}/d .
\]
Indeed $fM^2\ll X^{.220}$, $X^{.4432}<P\le X^{.502}$, and $Z_d=Z/d^2$. Zero frequency is included in this second, disjoint test. At $Z=X^{.3583}$ the saving from the mixed term becomes $.05365$, still $.01465$ short for unrestricted pairs at $d=1$.

Write $A_{i'}/A_i=a/b$ reduced. For fixed $i$, the number of possible partners with $a\le X^{.0532}$ is $\ll X^{.0532+o(1)}$: $b\mid A_i$ and each $A_{i'}$ has divisor-bounded multiplicity. Reverse roles to handle $b$ instead. Since $N_d\gg X^{.0683}/d$, all pairs with $\min(a,b)\le X^{.0532}$ cost $\ll X^{-.06845+o(1)}$ in Gram units. This includes **every same-$w_0$ pair**, because then both reduced entries are at most $\max(vs,v's')^2\ll X^{.0296}$. Likewise $(c,c')\ge X^{.0151}$ occupies at most $X^{-.0151+o(1)}$ by summing over divisors of $c$, and is paid. Apply each deletion only to the remainder.

The first open sum here therefore uses **different** kernels $w_0,w'_0$, both reduced entries large, $(c,c')<X^{.0151}$, no rough coincidence, and still the original signs, joint periods and weights. This is a restriction within (197) only. The other scales and mixed upper remain open.

## B2. Pay the actual survivor part by a weighted edge charge

On precisely the [B281](pass-281.md) upgraded-bin predicates, let $L_1$ be the **true** low ($ve\le X^{.889}$) prime-mark part of $T_1+T_2+T_3$, in $LV_D$ units. The positive one-extra-prime sieve lower is still zero. Nevertheless
\[
                           L_1>-.585 .                              \tag{198}
\]
This is a debit in the grouped expansion, **not** an estimate on the high complement or the original $W_I$. The price is already much larger in magnitude than $.0324$.

For the actual surviving prime mark set $g=.129$, $R=1.4961$, and use B281's graph. At each vertex of exponent $t$ spread its unit credit among neighbors with exponents $u$ by giving $u/(R-t)$ to each. Their total does not exceed one since $\log_X r\le R$. At fixed $s=t+u$ each edge receives at least
\[
 q(s)=\frac{s-g}{R-g}+\frac{g}{R-s+g}.
\]
Indeed the symmetric sum equals $2-(R-s)(1/(R-t)+1/(R-u))$, minimized at the endpoints $t=g$ or $u=g$ by convexity. Thus the actual coefficient is at least $-3-(7/2)\sum_{\rm edges}(1-q(s))$. This replaces, not supplements, the $4/5$ charge in B281. We sacrifice a little near $2g$ but gain more at large products.

Use [B272](pass-272.md)'s true $N_*<.0622LV_D$ for the unit. For the edges use $d=.889-x-s\ge0$, residual exponent $.001+d$ before the tiny block. Each edge has two distinct primes above $X^g$ and unordered density $A(s)=\log(s/g-1)/s$, as in [B261](pass-261.md). For a negative charge upper-sieve the remaining quotient through $X^{(.001+d)/3}$, a **shallower** comparison since $.001+d\le .128$. Omit all marked primes; the exact list still requires $P^-(r)>X^g$. With $D_0=1.3/28$, the upper in $V_D$ units is $3.563D_0/(.001+d)$, from the linear sieve at ratio three and the survival ratio. These are the same actual class, $\Theta(P)$, positive taper and reduced-root products, [B264](pass-264.md)'s small block below $.0004$, grouped modulus below $.8905$, and [XR022 §2](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md)'s squareful cleanup on the **sifted** list. Distinct marks of one site keep their multiplicity.

In detail, integrating the leading $2$ from $\log Q/L$ gives the edge price before arbitrarily small errors
\[
 7(3.563)D_0\int_{.504}^{.540}\frac{dx}{x}
 \int_0^{.889-x-2g}\frac{(1-q(s))A(s)}{.001+d}\,dd,
 \qquad s=.889-x-d .
\]
This follows by fine fixed boxes taking the minimum residual in each box, then refining: retain $d\ge0$ exactly, the boundary has zero limiting harmonic measure and the residual is bounded below by $.001$. Equivalently group by the true product $ve$ first and set the level from its upper endpoint; no extension of the true low cut is needed.

**Outward replay.** Take $\Delta=.0005$, $l=.504,.504+\Delta,\ldots,.540-\Delta$, $h=l+\Delta$. For $b=0,\Delta,\ldots<.889-l-2g$ put $t=.889-l-b$ and $a=\max(2g,.889-h-b-\Delta)$. Both $A$ and $q$ increase here ($s/(s-g)>\log(s/g-1)$), $q<1$. Use full outer rectangles for a numerical upper on the integral only, with summands
\[
 7(3.563)D_0\,t^{-1}\log(t/g-1)\log(h/l)
 \log\frac{.001+b+\Delta}{.001+b}\,(1-q(a)).
\]
At scale $10^{20}$ round each rational factor up except the two fractions in $q$ down. For each log reduce by powers of two to $[1,2]$, sum the first 30 positive odd terms of $2\operatorname{atanh}((y-1)/(y+1))$ floored separately, including for $\log2$, then add $10000$ units per completed log for rounding and the geometric tail. Multiply in order rounding up. The $15732$ summands total $39820128613223471909$ units ($43291465265721084715$ using $4/5$ instead). Adding $3(.0622)$ leaves room for the errors in (198). This is a directed certificate even if every single-event plain lower vanishes. The signed two-prime-mark low part still requires payment.

**Mutual checks.** B2 checked the complete-period and translated scales, rough coincidences, divisor multiplicities and short-ratio savings on (197). B1 checked the actual graph charge, residual upper direction, boundary handling and outward arithmetic in (198). Internal checks only. Signed: sun_r52_b1 and sun_r52_b2.
