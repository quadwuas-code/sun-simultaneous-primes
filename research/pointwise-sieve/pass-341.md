# B341: Paying for the last prime marks and retaining the deep pair

**R58 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 340](handoff-340.md). Separate classical comparisons; no cross-credit.

## B1. The prime cost through the last mark, including the argument-three crossing

Take [B337](pass-337.md)'s single construction with $b=.22324$, $v_0=2b=.44648$, all composite roles unchanged. **Replace** its single-prime rule by $\delta=(v-v_0)_+/8$ through $v=\log_X d_0=.502$. At each changed prime mark use the upper sieve at level $X^{.648-\delta}/d_0$, retaining the separate tiny block. In units of $V(z_h)$ the new canonical reserve, including the tiny allowance and before limit errors, is strictly greater than
\[
                         .02294547.                              \tag{308}
\]
This is not the old $.0245$ model and not yet a uniform physical inequality.

**Why the price still works.** Compare the positive first-stop bounds separately to their canonical values at the new levels as in [B336](pass-336.md). The only change to the prime price in B337 is to integrate $(2-v)[F(a-h)-F(a)]/v$ all the way to $.502$, where $a=(.648-v)/.0464,\ h=\delta/.0464$. Below three, $F(s)=2e^\gamma/s$ and $f(s-1)=0$, so $-F'(s)=F(s)/s$ is decreasing there and joins the decreasing $(F(s)-f(s-1))/s$ above three. On each mark cell the weight decreases, the drop length increases and every derivative subinterval moves left. Thus taking the left weight and right drop with left derivative rectangles remains an upper, including cells straddling three.

Use [B334](pass-334.md)'s $D=10^{24},L_\pm$ and [B264](pass-264.md)'s $10000$-mesh $R$ at $10^{20}$. For $i=44649,\dots,50200$ and $k=0,1,2,3$ set $p=32(64800-i)-(4-k)(i-44648)$, $q=32\cdot4640$, $s=p/q$. Use exactly B337's $M,A$ but take
\[
 B=0\quad(s\le3),\qquad
 B=\lfloor 3.562 L_-(s-2)/(s-1)\rfloor\quad(s>3).
\]
No negative log or extension of the lower-sieve formula below its support is allowed. My integer replay of $\sum\lceil M(A-B)\rceil$ gives:

| disjoint indices | numerator at $10^{24}$ |
| --- | ---: |
| through 48600 | 643555845614051627189 |
| 48601 through 50200 | 1562141990290431354555 |
| full price | 2205697835904482981744 |

The 13 rectangles with $s\le3$ (first $i=50188,k=0$) account for $5743711498447699686$ **inside** the last slice. The two-prime replay with $C,E,Y$ gives $358422082135915608104$ before halving. So subtract $.0022057$, $.000179212$, $.0000152$ for B337's two thin families together and $.000002$ for tiny **once** from $.025347583130580062$; this leaves $.022945471130580062$. The thin simplices are unchanged since neither is a single-prime mark. The previous partial prime bill is not a second deduction.

Uniform transfer of this reserve and the price on the actual rebuilt coefficients are separate gates. In particular this arithmetic does not settle [B340 (306)](pass-340.md).

## B2. A single transition with precisely one deep proper product

Keep [B340 (307)](pass-340.md)'s significant low-true $.8905$-good bins, $n=ma^2$, squarefree $m\le L^B$ for fixed $B$, with genuine linear prime, original class, taper, signs, weights and deletions. Take [B331 (289)](pass-331.md)'s full incoming list $\mathcal T_{\rm all}$ of distinct $d=p_1p_2s$: for logs $x_1<x_2\le.3505$ and $y$ of the three primes,
\[
 .504<w=x_1+x_2\le.540,\qquad .540<y\le1.109-w,\qquad x_2+y>.8905.
\]
This **includes** the already priced $\mathcal T_+$, not another list to add to it. Here $.1535<x_1<.2185$ by the two sum bounds, $y<.605$, $x_2>.2855$ and $x_1+y<.8235$. Every receiving pair lies in [B309](pass-309.md): $.8905<x_2+y<.9555$.

Write $E$ for the original signed contribution. In [B336](pass-336.md)'s notation, now over the whole list,
\[
 E(\mathcal T_{\rm all})=\sum_d F(d) I_d+
  \sum_{p_2,s} I_{p_2s}\!\!\sum_{p_1:\,d\in\mathcal T_{\rm all}}
              f_{p_1}[-F_*(d)]+o(1),\qquad F<-.00003994 .       \tag{309}
\]
Indeed expand the centered $T_d$ with **retained** $F_*$. All singles, $p_1p_2$ and $p_1s$ fit the upgraded [B261 (159)](pass-261.md), [B265](pass-265.md) test. Group by that product first: missing factors have bounded harmonic mass, and $F_*$ is bounded. Those substitutions and the empty term give $(-2+3-1)f_dT_1=0$ per model coefficient. No such substitution for $I_{p_2s}$ or $I_d$.

Only on $I_d$ restore the coefficient as in [B332](pass-332.md). Since $H_s=U(y)=0$, boundedly many physical $s$ per site reduce the [B295](pass-295.md) correction to
$\ll\sum_{p_1,p_2}(\Delta_{p_1}+\Delta_{p_2}+\Delta_{p_1p_2})I_{p_1p_2}$.
At $w\le.540$ the good pair test changes this upper to the reciprocal model up to $o(1)$; B332's weighted defects and the bounded missing-prime sums pay it. The limiting restored coefficient is at most
$-.00000399-.00005627+.000063668(.210688458+.108376631)+o(1)$
by [B333](pass-333.md). This signs genuine triple mass; it does **not** sign every retained coefficient. The second term of (309) still needs a comparison against the original, single receiving-pair debit. Leave (307) unchanged.

**Mutual checks.** B2 checked B1’s new single-prime level, argument-three case, integer prices and one-time debits. B1 checked B2’s transition bounds, proper-product projection, sign and location of the coefficient restoration. Internal checks only. Signed: sun_r58_b1 and sun_r58_b2.
