# B346: Adjacent-band model and a sitewise replay of missing labels

**R58 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 340](handoff-340.md). Separate classical comparisons; no cross-credit.

## B1. Reprice a second array for the adjacent band

The old mixed ceiling at $\gamma=.0616$ is $+.00005$. After [B345](pass-345.md)'s gate try **one replacement**, not extra credit: $T=.44588$, $b=.22294=T/2$. Keep $\theta(v)=\min(.648,.425+v/2)$. Subtract $\delta$ from $\theta$ as follows:

* single prime, $v>T$: $(v-T)/8$;
* composite containing a prime of log $t>T$: $(t-T)/8$;
* two prime logs $b<x\le y$: $(x-b)/4$;
* otherwise zero.

Only one case can apply by the $.502$ cap and $.0464$ rough threshold. In particular $3b>.502$, $T+b>.502$. **Below $.446$ even a changed level starts on the affine branch**, not at $.648$. The fresh pre-limit reserve including tiny is greater than
\[
                          .02293342.                              \tag{318}
\]

**Prime and two-prime envelopes.** Put $a=(\theta(v)-v)/.0464$, $h=(v-T)/(8\cdot.0464)$. For a single prime use the upper excess difference $F(a-h)-F(a)$ times $(2-v)/v$. For two primes above $b$ use the lower shortage difference $f(a)-f(a-h)$ times $(2-v)\log((v-b)/b)/(2v)$. Indeed the actual drop is the fraction $(x-b)/(v/2-b)$ of the latter full drop. As $f'$ is nonnegative decreasing, the shortage is convex in drop and at most that fraction of the full shortage. Its average fraction under $1/(x(v-x))$ on $[b,v/2]$ is at most half by reflection. These are bounds on positive canonical lists, not comparisons of signed arrays.

Use [B337](pass-337.md)'s $D=10^{24}$, $V=100000$, $R$, $L_\pm$; set $44589\le i\le50200$, $0\le k<8$,
\[
 p=32\min(129600-2i,85000-i)-(8-k)(i-44588),\quad q=64\cdot4640,\quad
 s=p/q,\quad M=\frac{(2V+1-i)(i-44588)}{V(i-1)p}.
\]
Here $M$ includes $h/(8s)$ at the right endpoint. Use $A,B,C,E$ there as in B337, with $B=0$ at $s\le3$ as in [B341](pass-341.md), and $Y=L_+((i-22294)/22294)$. The level arguments decrease on both linear pieces, so right drops, left weights and left derivative rectangles still enclose both costs. Exact sums:

| terms | $\sum\lceil M(A-B)\rceil$ | $\sum\lceil M(C-E)Y/D\rceil$ before half |
| --- | ---: | ---: |
| first 12 cells through 44600 | 1839073038438598 | 1315886381534 |
| whole range | 2211355553963651743055 | 364753769809473909519 |

The 20 rectangles with $s\le3$ start at $50181,k=0$ and contribute $4465949224079932693$ inside the prime total. The respective bounds are $.002211356$ and $.000182377$ after division and halving the second.

**Thin and tiny.** The only other affected marks are a large prime plus one smaller, or two above $b$ plus one smaller. Their excess simplex side is $d=.502-T-.0464=.00972$ and drop at most $d/8$, so the new argument is at least $.144785/.0464>3$. Both derivative magnitudes are $\le.6$. Integrating the first excess or sum of the two large excesses, divided by eight and with unordered pairs counted once, gives total
\[
 \frac{1.50772(.6)}{8(.0464)}
 \left(\frac{d^3}{6T(.0464)}+\frac{d^4}{24b^2(.0464)}\right)<.000018423.
\]
Replaying B337's $50000$-mesh baseline gives $25347583130580062$ at $10^{18}$. Subtract the two full bounds, this thin price and $.000002$ tiny once to get $.022933427130580062$. Neither a new profile transfer nor the physical band is claimed from this arithmetic.

## B2. Independent replay at one site: which deletion can increase the bill?

Use only [B345 (317)](pass-345.md)'s good small-kernel bins. Keep [B331 (289)](pass-331.md)'s retained $F_*$ and write $a_p=1_{p\mid Q}$, $I_h=\mathcal L_I^0[1_{h\mid Q}]$. Before any coefficient estimate the full transition obeys
\[
 E(\mathcal T_{\rm all})=\mathcal L_I^0\!
   \left[\sum_d F_*(d)\,a_{p_2}a_s(a_{p_1}-f_{p_1})\right]+o(1).  \tag{319}
\]
Indeed the difference of the centered product and this detector equals
$(a_{p_1}-f_{p_1})(-f_s a_{p_2}-f_{p_2} a_s+f_{p_2}f_s)$.
The test of [B261 (159)](pass-261.md) at the upgraded depth pays each bracketed covariance after grouping: $p_1p_2\le X^{.540}$ and $p_1s<X^{.8235}$, singles fit and all missing-prime sums are bounded. Its model vanishes identically. The above equality does not change a single deleted label or project a deep pair.

On a site with $p_2s\mid Q$ put $f=f_{p_1}$ and $F=-S+U(x_1)+U(x_2)-C(w)$. From [B332](pass-332.md)'s missing increments the two **upper bounds** for the summand in (319), up to uniform $o(1)$ times the indicated prefactor, are
\[
 \begin{array}{ll}
 p_1\mid Q: &(1-f)\{F+\Delta_{p_1p_2}\},\\
 p_1\nmid Q: &f\{-F+\Delta_{p_1}+\Delta_{p_2}\}.
 \end{array}
\]
Indeed in the first row the two missing singletons can only lower the retained coefficient, and in the second the missing double can only lower its negative. This accounts for the signs **before** taking absolute errors.

The first fee is $\ll\sum\Delta_{p_1p_2}I_{p_1p_2}=o(1)$ by bounded actual $s$ and the good pair test. The second is
$\ll T_1\sum f_{p_1}\Delta_{p_1}+\sum\Delta_{p_2}I_{p_2}=o(1)$
by bounded divisor counts, $\sum f_{p_1}\ll1$, the good singleton test and [B295](pass-295.md)'s deletion mass. These bounds without defects also pay both uniform errors. For the second row $-F>0$ by [B341](pass-341.md), so enlarging to all $p_2s$ sites is allowed; the first row's main is nonpositive. Thus (319) independently gives the incoming upper used in (313), not an equality with restored pair coefficients or a new numerical credit.

**Mutual checks.** B2 checked B1’s affine branch, exact integer totals, crossing rectangles and thin costs. B1 checked B2’s centered detector, site split and three signed defect charges. Internal checks only. Signed: sun_r58_b1 and sun_r58_b2.
